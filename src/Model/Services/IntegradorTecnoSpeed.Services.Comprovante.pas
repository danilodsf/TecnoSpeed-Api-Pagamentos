unit IntegradorTecnoSpeed.Services.Comprovante;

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
  IntegradorTecnoSpeed.Model.uComprovante, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Comprovante = class(TDataModule)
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
    function Solicitar(Comprovante: TComprovante; var MsgErro: String): Boolean;
    function Consultar(Comprovante: TComprovante; var ArquivoComprovante: String;
      var MsgErro: String): Boolean;
  end;

var
  DM_Comprovante: TDM_Comprovante;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Comprovante.CloseDataSets;
begin
  mtresponse.Close;
  mtpayments.Close;
  mterrors.Close;
  mtmeta.Close;
  mtdata.Close;

  FJSONResult := '';
end;

procedure TDM_Comprovante.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Comprovante.Solicitar(Comprovante: TComprovante; var MsgErro: String): Boolean;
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

  for i := 0 to Pred(Comprovante.payments.Count) do
    jArray.Add(Comprovante.payments[i]);

  Comprovante.payments.Free;

  jOBJ.AddPair('payments', jArray);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('voucher').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', Comprovante.payercpfcnpj)
      .AddBody(jOBJ).Adapters(TDataSetSerializeAdapter.New(mtresponse))
      .ContentType('application/json').Post;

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

function TDM_Comprovante.Consultar(Comprovante: TComprovante; var ArquivoComprovante: String;
  var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  tmpComprovante: TMemoryStream;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('voucher/' + Comprovante.uniqueId)
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Comprovante.payercpfcnpj)
      .Adapters(TDataSetSerializeAdapter.New(mtresponse)).ContentType('application/json').Get;

    Result := ((LResponse.StatusCode = 200) or (LResponse.StatusCode = 202));
    if LResponse.StatusCode = 202 then
      FJSONResult := LResponse.Content
    else
    begin
      ArquivoComprovante := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) +
        FormatDateTime('yyyymmddhhnnsszzz', now) + '_Comprovante.pdf';
      tmpComprovante := TMemoryStream.Create;
      try
        try
          tmpComprovante.WriteBuffer(LResponse.RawBytes[0], Length(LResponse.RawBytes));
          tmpComprovante.SaveToFile(ArquivoComprovante)
        except
          ArquivoComprovante := '';
        end;
      finally
        tmpComprovante.Free;
      end;
    end;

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
