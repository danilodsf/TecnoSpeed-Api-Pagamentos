unit IntegradorTecnoSpeed.Services.Pagamentos.GARE;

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
  IntegradorTecnoSpeed.Model.uGare, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_GARE = class(TDataModule)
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
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
    mtResponsepaymentType: TIntegerField;
    mtResponserevenueCode: TStringField;
    mtResponsecontributorDocument: TStringField;
    mtResponsestateRegistration: TStringField;
    mtResponseactiveDebit: TStringField;
    mtResponsereferencePeriod: TStringField;
    mtResponseinstallment: TStringField;
    mtResponseinterestAmount: TFloatField;
    mtResponsefineAmount: TFloatField;
    mtResponsenominalAmount: TFloatField;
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
    function Cadastrar(Pagamento: TGARE; var MsgErro: String): Boolean;
  end;

var
  DM_GARE: TDM_GARE;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_GARE.CloseDataSets;
begin
  mtResponse.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_GARE.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoGARE(Pagamento: TGARE): TJSONObject;
begin
  Result := TJSONObject.Create;

  Result.AddPair('accountHash', TJSONString.Create(Pagamento.accountHash));

  if Pagamento.revenueCode <> '' then
    Result.AddPair('revenueCode', TJSONString.Create(Pagamento.revenueCode));

  Result.AddPair('paymentDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
    Pagamento.paymentDate)));
  Result.AddPair('dueDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));

  if Pagamento.description <> '' then
    Result.AddPair('description', TJSONString.Create(Pagamento.description));

  Result.AddPair('contributorDocument', TJSONString.Create(Pagamento.contributorDocument));
  Result.AddPair('stateRegistration', TJSONString.Create(Pagamento.stateRegistration));
  Result.AddPair('activeDebit', TJSONString.Create(Pagamento.activeDebit));
  Result.AddPair('referencePeriod', TJSONString.Create(FormatDateTime('yyyy-mm',
    Pagamento.referencePeriod)));
  Result.AddPair('installment', TJSONString.Create(Pagamento.installment));

  if Pagamento.interestAmount > 0 then
    Result.AddPair('interestAmount', TJSONNumber.Create(Pagamento.interestAmount));

  if Pagamento.fineAmount > 0 then
    Result.AddPair('fineAmount', TJSONNumber.Create(Pagamento.fineAmount));

  Result.AddPair('nominalAmount', TJSONNumber.Create(Pagamento.nominalAmount));

  if Pagamento.increaseAmount > 0 then
    Result.AddPair('increaseAmount', TJSONNumber.Create(Pagamento.increaseAmount));

  if Pagamento.honoraryAmount > 0 then
    Result.AddPair('honoraryAmount', TJSONNumber.Create(Pagamento.honoraryAmount));

  Result.AddPair('amount', TJSONNumber.Create(Pagamento.amount));

  if Pagamento.tag <> '' then
    Result.AddPair('tags', TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_GARE.Cadastrar(Pagamento: TGARE; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoGARE(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('taxes/gare')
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
