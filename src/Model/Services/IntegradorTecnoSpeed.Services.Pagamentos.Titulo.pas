unit IntegradorTecnoSpeed.Services.Pagamentos.Titulo;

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
  IntegradorTecnoSpeed.Model.uTitulo, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Titulo = class(TDataModule)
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
    mtbeneficiaryaccountDac: TStringField;
    mtbeneficiaryneighborhood: TStringField;
    mtbeneficiaryaddressNumber: TStringField;
    mtbeneficiaryaddressComplement: TStringField;
    mtbeneficiarycity: TStringField;
    mtbeneficiarystate: TStringField;
    mtbeneficiaryzipcode: TStringField;
    mtResponse: TFDMemTable;
    IntegerField1: TIntegerField;
    mtResponsecode: TIntegerField;
    mtResponsemessage: TStringField;
    mtResponseuniqueId: TStringField;
    mtResponsestatus: TStringField;
    mtResponseaccountHash: TStringField;
    mtResponsepaymentType: TStringField;
    mtResponsedescription: TStringField;
    mtResponsepaymentForm: TStringField;
    mtResponseavalistaName: TStringField;
    mtResponseavalistaCpfCnpj: TStringField;
    mtResponsetransmissionParam: TStringField;
    mtResponsepaymentDate: TStringField;
    mtResponsedueDate: TStringField;
    mtResponsefeeAmount: TFloatField;
    mtResponseamount: TFloatField;
    mtResponsenominalAmount: TFloatField;
    mtResponsebarcode: TStringField;
    mtResponsediscountAmount: TFloatField;
    mtResponsemovimentCode: TStringField;
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
    mtResponsecompromiseType: TIntegerField;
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
    function Cadastrar(Pagamento: TTitulo; var MsgErro: String): Boolean;
  end;

var
  DM_Titulo: TDM_Titulo;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Titulo.CloseDataSets;
begin
  mtResponse.Close;
  mtbeneficiary.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_Titulo.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamento(Pagamento: TTitulo): TJSONObject;

var
  jBenef: TJSONObject;
begin
  Result := TJSONObject.Create;
  jBenef := TJSONObject.Create;

  jBenef.AddPair('name', TJSONString.Create(Pagamento.Beneficiario.name));
  jBenef.AddPair('cpfCnpj', TJSONString.Create(Pagamento.Beneficiario.cpfCnpj));

  if Pagamento.Beneficiario.bankCode <> '' then
    jBenef.AddPair('bankCode', TJSONString.Create(Pagamento.Beneficiario.bankCode));

  if Pagamento.Beneficiario.agency <> '' then
    jBenef.AddPair('agency', TJSONString.Create(Pagamento.Beneficiario.agency));

  if Pagamento.Beneficiario.agencyDigit <> '' then
    jBenef.AddPair('agencyDigit', TJSONString.Create(Pagamento.Beneficiario.agencyDigit));

  if Pagamento.Beneficiario.accountNumber <> '' then
    jBenef.AddPair('accountNumber', TJSONString.Create(Pagamento.Beneficiario.accountNumber));

  if Pagamento.Beneficiario.street <> '' then
    jBenef.AddPair('street', TJSONString.Create(Pagamento.Beneficiario.street));

  if Pagamento.Beneficiario.accountNumberDigit <> '' then
    jBenef.AddPair('accountNumberDigit',
      TJSONString.Create(Pagamento.Beneficiario.accountNumberDigit));

  if Pagamento.Beneficiario.accountDac <> '' then
    jBenef.AddPair('accountDac', TJSONString.Create(Pagamento.Beneficiario.accountDac));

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

  Result.AddPair('barcode', TJSONString.Create(Pagamento.barcode));
  Result.AddPair('dueDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));

  if Pagamento.paymentDate > 0 then
    Result.AddPair('paymentDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
      Pagamento.paymentDate)));

  Result.AddPair('nominalAmount', TJSONNumber.Create(Pagamento.nominalAmount));

  if Pagamento.discountAmount > 0 then
    Result.AddPair('nominalAmount', TJSONNumber.Create(Pagamento.nominalAmount));

  if Pagamento.feeAmount > 0 then
    Result.AddPair('feeAmount', TJSONNumber.Create(Pagamento.feeAmount));

  if Pagamento.amount > 0 then
    Result.AddPair('amount', TJSONNumber.Create(Pagamento.amount));

  if Pagamento.movimentCode <> '' then
    Result.AddPair('movimentCode', TJSONString.Create(Pagamento.movimentCode));

  if Pagamento.avalistaName <> '' then
    Result.AddPair('avalistaName', TJSONString.Create(Pagamento.avalistaName));

  if Pagamento.avalistaCpfCnpj <> '' then
    Result.AddPair('avalistaCpfCnpj', TJSONString.Create(Pagamento.avalistaCpfCnpj));

  if Pagamento.compromiseType > 0 then
    Result.AddPair('compromiseType', TJSONNumber.Create(Pagamento.compromiseType));

  if Pagamento.transmissionParam > 0 then
    Result.AddPair('transmissionParam', TJSONNumber.Create(Pagamento.transmissionParam));

  Result.AddPair('beneficiary', jBenef);

  if Pagamento.tag <> '' then
    Result.AddPair('tags', TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_Titulo.Cadastrar(Pagamento: TTitulo; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamento(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('billet')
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
