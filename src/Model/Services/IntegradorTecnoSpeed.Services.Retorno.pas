unit IntegradorTecnoSpeed.Services.Retorno;

interface

uses
  DataSet.Serialize,
  DataSet.Serialize.Config,
  IntegradorTecnoSpeed.Config,
  RestRequest4D,
  System.JSON,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uRetorno, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Retorno = class(TDataModule)
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    dsResponse: TDataSource;
    mtpayments: TFDMemTable;
    IntegerField1: TIntegerField;
    mtpaymentsid2: TIntegerField;
    mtpaymentsuniqueId: TStringField;
    mtpaymentsaccountHash: TStringField;
    mtpaymentspaymentForm: TStringField;
    mtresponse: TFDMemTable;
    mtresponseid: TIntegerField;
    mtresponseuniqueId: TStringField;
    mtresponsestatus: TStringField;
    dspayments: TDataSource;
    mtpaymentspaymentType: TIntegerField;
    mtresponsecode: TIntegerField;
    mtresponsemessage: TStringField;
    mtresponseid2: TIntegerField;
    mtdata: TFDMemTable;
    IntegerField2: TIntegerField;
    IntegerField3: TIntegerField;
    mtdatauniqueid: TStringField;
    mtdatacreatedAt: TStringField;
    mtmeta: TFDMemTable;
    IntegerField4: TIntegerField;
    IntegerField5: TIntegerField;
    mtmetacount: TIntegerField;
    mtmetapage: TIntegerField;
    mtmetatotalPages: TIntegerField;
    mtresponsecreatedAt: TStringField;
    mtresponseupdatedAt: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    FConfig: TConfig;
    FBaseURL: String;
    FCNPJSH: String;
    FTokenSH: String;
    FCNPJCedente: String;
    FJSONResult: String;
    procedure CloseDataSets;
  public
    property JSONResult: String read FJSONResult write FJSONResult;
    function ConsultarPorUniqueID(Retorno: TRetorno; var MsgErro: String): Boolean;
    function ConsultarPorPeriodo(Retorno: TRetorno; var MsgErro: String): Boolean;
    function Download(Retorno: TRetorno; var MsgErro: String): Boolean;
    function Enviar(Retorno: TRetorno; var MsgErro: String): Boolean;
  end;

var
  DM_Retorno: TDM_Retorno;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Retorno.CloseDataSets;
begin
  mtresponse.Close;
  mtpayments.Close;
  mterrors.Close;
  mtmeta.Close;
  mtdata.Close;

  FJSONResult := '';
end;

function TDM_Retorno.Enviar(Retorno: TRetorno; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  arqRet: TFileStream;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  arqRet := TFileStream.Create(Retorno.retfile, fmOpenRead);
  try
    try
      LResponse := TRequest.New.BaseURL(FBaseURL).Resource('reconciliation')
        .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
        .AddHeader('payercpfcnpj', Retorno.payercpfcnpj).AddFile('file', arqRet)
        .Adapters(TDataSetSerializeAdapter.New(mtresponse)).Post;

      Result := (LResponse.StatusCode = 200);
      FJSONResult := LResponse.Content;
      if not Result then
      begin
        if not mterrors.IsEmpty then
        begin
          mterrors.First;
          while not mterrors.Eof do
          begin
            MsgErro := MsgErro + mterrorsmessage.AsString + #13#10;
            mterrors.Next;
          end;
        end
        else if mtresponsemessage.AsString <> '' then
          MsgErro := mtresponsemessage.AsString
      end;
    except
      on E: Exception do
        MsgErro := E.Message;
    end;
  finally
    if Assigned(arqRet) then
      arqRet.Free;
  end;
end;

function TDM_Retorno.ConsultarPorUniqueID(Retorno: TRetorno; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('reconciliation/' + Retorno.uniqueId)
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Retorno.payercpfcnpj).ContentType('application/json')
      .Adapters(TDataSetSerializeAdapter.New(mtresponse)).Get;

    Result := ((LResponse.StatusCode = 200) or (LResponse.StatusCode = 202));
    FJSONResult := LResponse.Content;
    if not Result then
    begin
      if not mterrors.IsEmpty then
      begin
        mterrors.First;
        while not mterrors.Eof do
        begin
          MsgErro := MsgErro + mterrorsmessage.AsString + #13#10;
          mterrors.Next;
        end;
      end
      else if mtresponsemessage.AsString <> '' then
        MsgErro := mtresponsemessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function TDM_Retorno.ConsultarPorPeriodo(Retorno: TRetorno; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  LRequest: IRequest;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LRequest := TRequest.New.BaseURL(FBaseURL);
    LRequest.AddParam('dateStart', FormatDateTime('yyyy-mm-dd', Retorno.dateStart));
    LRequest.AddParam('dateEnd', FormatDateTime('yyyy-mm-dd', Retorno.dateEnd));

    if Retorno.page > 0 then
      LRequest.AddParam('page', Retorno.page.ToString);

    if Retorno.limit > 0 then
      LRequest.AddParam('limit', Retorno.limit.ToString);

    LResponse := LRequest.Resource('reconciliation').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', Retorno.payercpfcnpj)
      .ContentType('application/json').Adapters(TDataSetSerializeAdapter.New(mtresponse)).Get;

    Result := (LResponse.StatusCode = 200);
    FJSONResult := LResponse.Content;
    if not Result then
    begin
      if not mterrors.IsEmpty then
      begin
        mterrors.First;
        while not mterrors.Eof do
        begin
          MsgErro := MsgErro + mterrorsmessage.AsString + #13#10;
          mterrors.Next;
        end;
      end
      else if mtresponsemessage.AsString <> '' then
        MsgErro := mtresponsemessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

procedure TDM_Retorno.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Retorno.Download(Retorno: TRetorno; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
begin
  Result := False;
  MsgErro := '';

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('reconciliation/' + Retorno.uniqueId +
      '/download').AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Retorno.payercpfcnpj).ContentType('application/json').Get;

    Result := LResponse.StatusCode = 200;
    FJSONResult := StringOf(LResponse.RawBytes);
    if not Result then
    begin
      if not mterrors.IsEmpty then
      begin
        mterrors.First;
        while not mterrors.Eof do
        begin
          MsgErro := MsgErro + mterrorsmessage.AsString + #13#10;
          mterrors.Next;
        end;
      end
      else if mtresponsemessage.AsString <> '' then
        MsgErro := mtresponsemessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
