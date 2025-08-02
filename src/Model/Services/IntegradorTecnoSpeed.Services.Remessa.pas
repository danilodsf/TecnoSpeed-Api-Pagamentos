unit IntegradorTecnoSpeed.Services.Remessa;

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
  IntegradorTecnoSpeed.Model.uRemessa, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Remessa = class(TDataModule)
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
    mtresponseremittanceType: TStringField;
    mtresponsecomplement: TIntegerField;
    mtpaymentspaymentType: TIntegerField;
    mtresponsecode: TIntegerField;
    mtresponsemessage: TStringField;
    mtresponseid2: TIntegerField;
    mtresponsecontent: TBlobField;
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
    function Cadastrar(Remessa: TRemessa; var MsgErro: String): Boolean;
    function Cancelar(Remessa: TRemessa; var MsgErro: String): Boolean;
    function ConsultarPorUniqueID(Remessa: TRemessa; var MsgErro: String): Boolean;
    function ConsultarPorPeriodo(Remessa: TRemessa; var MsgErro: String): Boolean;
    function Download(Remessa: TRemessa; var MsgErro: String): Boolean;
  end;

var
  DM_Remessa: TDM_Remessa;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Remessa.CloseDataSets;
begin
  mtresponse.Close;
  mtpayments.Close;
  mterrors.Close;
  mtmeta.Close;
  mtdata.Close;

  FJSONResult := '';
end;

function TDM_Remessa.ConsultarPorUniqueID(Remessa: TRemessa; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('remittance/' + Remessa.uniqueId)
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Remessa.payercpfcnpj).ContentType('application/json')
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

function TDM_Remessa.ConsultarPorPeriodo(Remessa: TRemessa; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  LRequest: IRequest;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LRequest := TRequest.New.BaseURL(FBaseURL);
    LRequest.AddParam('dateStart', FormatDateTime('yyyy-mm-dd', Remessa.dateStart));
    LRequest.AddParam('dateEnd', FormatDateTime('yyyy-mm-dd', Remessa.dateEnd));

    if Remessa.page > 0 then
      LRequest.AddParam('page', Remessa.page.ToString);

    if Remessa.limit > 0 then
      LRequest.AddParam('limit', Remessa.limit.ToString);

    LResponse := LRequest.Resource('remittance').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', Remessa.payercpfcnpj)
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

procedure TDM_Remessa.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Remessa.Cadastrar(Remessa: TRemessa; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
  jArray: TJSONArray;
  i: Integer;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  jOBJ := TJSONObject.Create;
  jArray := TJSONArray.Create;

  for i := 0 to Pred(Remessa.payments.Count) do
    jArray.Add(Remessa.payments[i]);

  Remessa.payments.Free;

  jOBJ.AddPair('payments', jArray);
  jOBJ.AddPair('complement', TJSONNumber.Create(Remessa.complement));

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('remittance').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', Remessa.payercpfcnpj)
      .ContentType('application/json').AddBody(jOBJ).Adapters(TDataSetSerializeAdapter.New(mtresponse)).Post;

    Result := LResponse.StatusCode = 201;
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

function TDM_Remessa.Cancelar(Remessa: TRemessa; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
  jArray: TJSONArray;
  i: Integer;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  jOBJ := TJSONObject.Create;
  jArray := TJSONArray.Create;

  for i := 0 to Pred(Remessa.payments.Count) do
    jArray.Add(Remessa.payments[i]);

  Remessa.payments.Free;

  jOBJ.AddPair('payments', jArray);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('remittance').ResourceSuffix('cancel')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Remessa.payercpfcnpj).ContentType('application/json').AddBody(jOBJ)
      .Adapters(TDataSetSerializeAdapter.New(mtresponse)).Post;

    Result := LResponse.StatusCode = 201;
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

function TDM_Remessa.Download(Remessa: TRemessa; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
begin
  Result := False;
  MsgErro := '';

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
      .Resource('remittance/' + Remessa.uniqueId + '/download').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', Remessa.payercpfcnpj)
      .ContentType('application/json').Get;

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
