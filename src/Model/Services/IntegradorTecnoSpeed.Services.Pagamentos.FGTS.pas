unit IntegradorTecnoSpeed.Services.Pagamentos.FGTS;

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
  IntegradorTecnoSpeed.Model.uFGTS, DataSet.Serialize.Adapter.RestRequest4D;


type
  TDM_FGTS = class(TDataModule)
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
    mtResponsebarcode: TStringField;
    mtResponsedueDate: TStringField;
    mtResponsecontributorName: TStringField;
    mtResponsefgtsIdentifier: TStringField;
    mtResponsesealSocialConnectivity: TIntegerField;
    mtResponsesealSocialConnectivityDigit: TIntegerField;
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
    function Cadastrar(Pagamento: TFGTS; var MsgErro: String): Boolean;
  end;

var
  DM_FGTS: TDM_FGTS;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM_FGTS.CloseDataSets;
begin
  mtResponse.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_FGTS.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig      := TConfig.GetInstance;
  FBaseURL     := FConfig.BaseURL;
  FCNPJSH      := FConfig.CNPJSH;
  FTokenSH     := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoFGTS(Pagamento: TFGTS): TJSONObject;
begin
  Result := TJSONObject.Create;

  Result.AddPair('accountHash',TJSONString.Create(Pagamento.accountHash));

  Result.AddPair('paymentForm',TJSONString.Create(Pagamento.paymentForm));

  if Pagamento.description<>'' then
    Result.AddPair('description',TJSONString.Create(Pagamento.description));

  Result.AddPair('barcode',TJSONString.Create(Pagamento.barcode));
  Result.AddPair('paymentDate',TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.paymentDate)));

  if Pagamento.dueDate > 0 then
    Result.AddPair('dueDate',TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));

  Result.AddPair('amount',TJSONNumber.Create(Pagamento.amount));
  Result.AddPair('contributorDocument',TJSONString.Create(Pagamento.contributorDocument));
  Result.AddPair('contributorName',TJSONString.Create(Pagamento.contributorName));
  Result.AddPair('revenueCode',TJSONString.Create(Pagamento.revenueCode));
  Result.AddPair('fgtsIdentifier',TJSONString.Create(Pagamento.fgtsIdentifier));
  Result.AddPair('sealSocialConnectivity',TJSONNumber.Create(Pagamento.sealSocialConnectivity));
  Result.AddPair('sealSocialConnectivityDigit',TJSONNumber.Create(Pagamento.sealSocialConnectivityDigit));

  if Pagamento.tag<>'' then
    Result.AddPair('tags',TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_FGTS.Cadastrar(Pagamento: TFGTS;
                           var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoFGTS(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payment')
                 .ResourceSuffix('taxes/fgts')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Pagamento.payercpfcnpj)
                 .ContentType('application/json')
                 .AddBody(jOBJ)
                 .Adapters(TDataSetSerializeAdapter.New(mtresponse))
                 .Post;

    Result      := LResponse.StatusCode=201;
    FJSONResult := LResponse.Content;
    if not Result then begin
      if not mterrors.IsEmpty then begin
        mterrors.First;
        while not mterrors.Eof do begin
          MsgErro := MsgErro + mterrorsmessage.AsString+#13#10;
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
