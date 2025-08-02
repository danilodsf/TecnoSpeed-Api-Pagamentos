unit IntegradorTecnoSpeed.Services.Pagamentos.DPVAT;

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
  IntegradorTecnoSpeed.Model.uDPVAT, DataSet.Serialize.Adapter.RestRequest4D;


type
  TDM_DPVAT = class(TDataModule)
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
    mtResponsedueDate: TStringField;
    mtResponseamount: TFloatField;
    mtResponsenominalAmount: TFloatField;
    mtResponsediscountAmount: TFloatField;
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
    mtResponsepaymentType: TIntegerField;
    mtResponserevenueCode: TStringField;
    mtResponsecontributorDocument: TStringField;
    mtResponsecontributorName: TStringField;
    mtResponsecalculationYear: TStringField;
    mtResponsemunicipalCode: TStringField;
    mtResponsestate: TStringField;
    mtResponsevehiclePlates: TStringField;
    mtResponsepaymentOption: TIntegerField;
    mtResponsevehicleRenavam: TStringField;
    mtResponseCRVLWithdrawalOption: TIntegerField;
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
    function Cadastrar(Pagamento: TDPVAT; var MsgErro: String): Boolean;
  end;

var
  DM_DPVAT: TDM_DPVAT;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM_DPVAT.CloseDataSets;
begin
  mtResponse.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_DPVAT.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig      := TConfig.GetInstance;
  FBaseURL     := FConfig.BaseURL;
  FCNPJSH      := FConfig.CNPJSH;
  FTokenSH     := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoDPVAT(Pagamento: TDPVAT): TJSONObject;
begin
  Result := TJSONObject.Create;

  Result.AddPair('accountHash',TJSONString.Create(Pagamento.accountHash));

  if Pagamento.revenueCode<>'' then
    Result.AddPair('revenueCode',TJSONString.Create(Pagamento.revenueCode));

  Result.AddPair('paymentDate',TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.paymentDate)));

  if Pagamento.description<>'' then
    Result.AddPair('description',TJSONString.Create(Pagamento.description));

  Result.AddPair('contributorDocument',TJSONString.Create(Pagamento.contributorDocument));

  Result.AddPair('nominalAmount',TJSONNumber.Create(Pagamento.nominalAmount));
  Result.AddPair('contributorName',TJSONString.Create(Pagamento.contributorName));
  Result.AddPair('calculationYear',TJSONString.Create(Pagamento.calculationYear));
  Result.AddPair('amount',TJSONNumber.Create(Pagamento.amount));
  Result.AddPair('dueDate',TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));
  Result.AddPair('municipalCode',TJSONNumber.Create(Pagamento.municipalCode));
  Result.AddPair('discountAmount',TJSONNumber.Create(Pagamento.discountAmount));
  Result.AddPair('city',TJSONString.Create(Pagamento.city));
  Result.AddPair('state',TJSONString.Create(Pagamento.state));
  Result.AddPair('vehiclePlates',TJSONString.Create(Pagamento.vehiclePlates));
  Result.AddPair('paymentOption',TJSONNumber.Create(Pagamento.paymentOption));
  Result.AddPair('vehicleRenavam',TJSONString.Create(Pagamento.vehicleRenavam));
  Result.AddPair('CRVLWithdrawalOption',TJSONNumber.Create(Pagamento.CRVLWithdrawalOption));

  if Pagamento.tag<>'' then
    Result.AddPair('tags',TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_DPVAT.Cadastrar(Pagamento: TDPVAT;
                            var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoDPVAT(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payment')
                 .ResourceSuffix('taxes/dpvat')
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
