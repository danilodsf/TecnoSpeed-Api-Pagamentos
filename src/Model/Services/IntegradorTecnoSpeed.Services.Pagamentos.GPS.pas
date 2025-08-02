unit IntegradorTecnoSpeed.Services.Pagamentos.GPS;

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
  IntegradorTecnoSpeed.Model.uGPS, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_GPS = class(TDataModule)
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    dsResponse: TDataSource;
    mtResponse: TFDMemTable;
    IntegerField1: TIntegerField;
    mtResponsecode: TIntegerField;
    mtResponsemessage: TStringField;
    mtResponseuniqueId: TStringField;
    mtResponsestatus: TStringField;
    mtResponseaccountHash: TStringField;
    mtResponsedescription: TStringField;
    mtResponsepaymentDate: TStringField;
    mtResponseamount: TFloatField;
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
    mtResponsepaymentType: TIntegerField;
    mtResponserevenueCode: TStringField;
    mtResponsecontributorDocument: TStringField;
    mtResponsepaymentForm: TStringField;
    mtResponsereferencePeriod: TStringField;
    mtResponsetaxAmount: TFloatField;
    mtResponseotherAmount: TFloatField;
    mtResponsemonetaryAdjustment: TFloatField;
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
    function Cadastrar(Pagamento: TGPS; var MsgErro: String): Boolean;
  end;

var
  DM_GPS: TDM_GPS;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_GPS.CloseDataSets;
begin
  mtResponse.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_GPS.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoGPS(Pagamento: TGPS): TJSONObject;
begin
  Result := TJSONObject.Create;

  Result.AddPair('accountHash', TJSONString.Create(Pagamento.accountHash));

  Result.AddPair('paymentForm', TJSONString.Create(Pagamento.paymentForm));

  if Pagamento.revenueCode <> '' then
    Result.AddPair('revenueCode', TJSONString.Create(Pagamento.revenueCode));

  Result.AddPair('contributorDocument', TJSONString.Create(Pagamento.contributorDocument));

  Result.AddPair('paymentDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
    Pagamento.paymentDate)));
  Result.AddPair('nominalAmount', TJSONNumber.Create(Pagamento.nominalAmount));
  Result.AddPair('amount', TJSONNumber.Create(Pagamento.amount));

  if Pagamento.description <> '' then
    Result.AddPair('description', TJSONString.Create(Pagamento.description));

  Result.AddPair('referencePeriod', TJSONString.Create(FormatDateTime('yyyy-mm',
    Pagamento.referencePeriod)));
  Result.AddPair('taxAmount', TJSONNumber.Create(Pagamento.taxAmount));

  if Pagamento.otherAmount > 0 then
    Result.AddPair('otherAmount', TJSONNumber.Create(Pagamento.otherAmount));

  Result.AddPair('monetaryAdjustment', TJSONNumber.Create(Pagamento.monetaryAdjustment));

  if Pagamento.tag <> '' then
    Result.AddPair('tags', TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_GPS.Cadastrar(Pagamento: TGPS; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoGPS(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('taxes/gps')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Pagamento.payercpfcnpj).ContentType('application/json')
      .AddBody(jOBJ).Adapters(TDataSetSerializeAdapter.New(mtresponse)).Post;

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
      else if mtResponsemessage.AsString <> '' then
        MsgErro := mtResponsemessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
