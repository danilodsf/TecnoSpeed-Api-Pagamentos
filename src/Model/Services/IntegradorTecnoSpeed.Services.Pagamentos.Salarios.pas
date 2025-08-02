unit IntegradorTecnoSpeed.Services.Pagamentos.Salarios;

interface

uses
  DataSet.Serialize,
  DataSet.Serialize.Config,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Config,
  RestRequest4D,
  System.JSON,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uSalario, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Salarios = class(TDataModule)
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    dsResponse: TDataSource;
    mtbeneficiary: TFDMemTable;
    mtbeneficiaryid: TIntegerField;
    mtbeneficiaryid2: TIntegerField;
    mtbeneficiaryname: TStringField;
    mtbeneficiarycpfCnpj: TStringField;
    mtbeneficiarybankCode: TStringField;
    mtbeneficiaryagency: TStringField;
    mtbeneficiaryagencyDigit: TStringField;
    mtbeneficiaryaccountOperation: TStringField;
    mtbeneficiaryaccountNumber: TStringField;
    mtbeneficiarystreet: TStringField;
    mtbeneficiaryaccountNumberDigit: TStringField;
    mtbeneficiaryneighborhood: TStringField;
    mtbeneficiaryaddressNumber: TStringField;
    mtbeneficiaryaddressComplement: TStringField;
    mtbeneficiarycity: TStringField;
    mtbeneficiarystate: TStringField;
    mtbeneficiaryzipcode: TStringField;
    mtpayments: TFDMemTable;
    IntegerField1: TIntegerField;
    mtpaymentscode: TIntegerField;
    mtpaymentsmessage: TStringField;
    mtpaymentsuniqueId: TStringField;
    mtpaymentsstatus: TStringField;
    mtpaymentsaccountHash: TStringField;
    mtpaymentsdescription: TStringField;
    mtpaymentspaymentForm: TStringField;
    mtpaymentstransmissionParam: TStringField;
    mtpaymentspaymentDate: TStringField;
    mtpaymentsamount: TFloatField;
    mtpaymentsdiscountAmount: TFloatField;
    mtpaymentsmovimentCode: TStringField;
    mtpaymentsrebateAmount: TFloatField;
    mtpaymentsfineAmount: TFloatField;
    mtpaymentscomplementaryCode: TStringField;
    mtpaymentscompromiseType: TIntegerField;
    mtbeneficiaryaccountType: TIntegerField;
    mtbeneficiarytransferOptions: TIntegerField;
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtpaymentstags: TDataSetField;
    mtpaymentstransferOptions: TIntegerField;
    mtpaymentsinterestAmount: TFloatField;
    mtresponse: TFDMemTable;
    mtresponseid: TIntegerField;
    mtresponseuniqueId: TStringField;
    mtresponsestatus: TStringField;
    dspayments: TDataSource;
    mtpaymentsid2: TIntegerField;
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
    function Cadastrar(Pagamento: TSalario; var MsgErro: String): Boolean;
    function CadastrarLista(Lista: TDictionary<Integer, TSalario>; var MsgErro: String): Boolean;
  end;

var
  DM_Salarios: TDM_Salarios;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Salarios.CloseDataSets;
begin
  mtresponse.Close;
  mtpayments.Close;
  mtbeneficiary.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_Salarios.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoSalario(Pagamento: TSalario): TJSONObject;
var
  jBenef: TJSONObject;
begin
  Result := TJSONObject.Create;
  jBenef := TJSONObject.Create;

  jBenef.AddPair('name', TJSONString.Create(Pagamento.Beneficiario.name));
  jBenef.AddPair('cpfCnpj', TJSONString.Create(Pagamento.Beneficiario.cpfCnpj));
  jBenef.AddPair('bankCode', TJSONString.Create(Pagamento.Beneficiario.bankCode));
  jBenef.AddPair('agency', TJSONString.Create(Pagamento.Beneficiario.agency));

  if Pagamento.Beneficiario.agencyDigit <> '' then
    jBenef.AddPair('agencyDigit', TJSONString.Create(Pagamento.Beneficiario.agencyDigit));

  jBenef.AddPair('accountNumber', TJSONString.Create(Pagamento.Beneficiario.accountNumber));

  if Pagamento.Beneficiario.accountNumberDigit <> '' then
    jBenef.AddPair('accountNumberDigit',
      TJSONString.Create(Pagamento.Beneficiario.accountNumberDigit));

  if Pagamento.Beneficiario.street <> '' then
    jBenef.AddPair('street', TJSONString.Create(Pagamento.Beneficiario.street));

  if Pagamento.Beneficiario.neighborhood <> '' then
    jBenef.AddPair('neighborhood', TJSONString.Create(Pagamento.Beneficiario.neighborhood));

  if Pagamento.Beneficiario.addressNumber <> '' then
    jBenef.AddPair('addressNumber', TJSONString.Create(Pagamento.Beneficiario.addressNumber));

  if Pagamento.Beneficiario.addressComplement <> '' then
    jBenef.AddPair('addressComplement',
      TJSONString.Create(Pagamento.Beneficiario.addressComplement));

  if Pagamento.Beneficiario.city <> '' then
    jBenef.AddPair('city', TJSONString.Create(Pagamento.Beneficiario.city));

  if Pagamento.Beneficiario.state <> '' then
    jBenef.AddPair('state', TJSONString.Create(Pagamento.Beneficiario.state));

  if Pagamento.Beneficiario.zipcode <> '' then
    jBenef.AddPair('zipcode', TJSONString.Create(Pagamento.Beneficiario.zipcode));

  Result.AddPair('accountHash', TJSONString.Create(Pagamento.accountHash));
  Result.AddPair('paymentForm', TJSONString.Create(Pagamento.paymentForm));

  if Pagamento.description <> '' then
    Result.AddPair('description', TJSONString.Create(Pagamento.description));

  Result.AddPair('paymentDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
    Pagamento.paymentDate)));
  Result.AddPair('dueDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));
  Result.AddPair('amount', TJSONNumber.Create(Pagamento.amount));

  if Pagamento.rebateAmount > 0 then
    Result.AddPair('rebateAmount', TJSONNumber.Create(Pagamento.rebateAmount));

  if Pagamento.interestAmount > 0 then
    Result.AddPair('interestAmount', TJSONNumber.Create(Pagamento.interestAmount));

  if Pagamento.discountAmount > 0 then
    Result.AddPair('discountAmount', TJSONNumber.Create(Pagamento.discountAmount));

  if Pagamento.fineAmount > 0 then
    Result.AddPair('fineAmount', TJSONNumber.Create(Pagamento.fineAmount));

  if Pagamento.movimentCode <> '' then
    Result.AddPair('movimentCode', TJSONString.Create(Pagamento.movimentCode));

  if Pagamento.complementaryCode <> '' then
    Result.AddPair('complementaryCode', TJSONString.Create(Pagamento.complementaryCode));

  if Pagamento.compromiseType > 0 then
    Result.AddPair('compromiseType', TJSONNumber.Create(Pagamento.compromiseType));

  if Pagamento.transmissionParam > 0 then
    Result.AddPair('transmissionParam', TJSONNumber.Create(Pagamento.transmissionParam));

  if Pagamento.transferOptions > 0 then
    jBenef.AddPair('transferOptions', TJSONNumber.Create(Pagamento.transferOptions));

  Result.AddPair('beneficiary', jBenef);

  if Pagamento.tag <> '' then
    Result.AddPair('tags', TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_Salarios.Cadastrar(Pagamento: TSalario; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoSalario(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('paycheck')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Pagamento.payercpfcnpj).ContentType('application/json')
      .AddBody(jOBJ).Adapters(TDataSetSerializeAdapter.New(mtpayments)).Post;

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
      else if mtpaymentsmessage.AsString <> '' then
        MsgErro := mtpaymentsmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function TDM_Salarios.CadastrarLista(Lista: TDictionary<Integer, TSalario>;
  var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
  jArray: TJSONArray;
  i: Integer;
begin
  Result := False;
  CloseDataSets;

  jArray := TJSONArray.Create;
  for i := 0 to Pred(Lista.Count) do
  begin
    jOBJ := RetornarJSONPagamentoSalario(Lista[i]);
    jArray.AddElement(jOBJ);
  end;

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('paycheck/batch')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Lista[0].payercpfcnpj).ContentType('application/json')
      .AddBody(jArray).Adapters(TDataSetSerializeAdapter.New(mtresponse)).Post;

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
      else if mtpaymentsmessage.AsString <> '' then
        MsgErro := mtpaymentsmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
