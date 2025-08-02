unit IntegradorTecnoSpeed.Services.Pagamentos.DARF;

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
  IntegradorTecnoSpeed.Model.uDARF, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_DARF = class(TDataModule)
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
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
    mtResponsepaymentType: TIntegerField;
    mtResponserevenueCode: TStringField;
    mtResponsecontributorDocument: TStringField;
    mtResponsereportingPeriod: TStringField;
    mtResponsereferencePeriod: TStringField;
    mtResponsereferenceNumber: TStringField;
    mtResponseinterestAmount: TFloatField;
    mtResponsefineAmount: TFloatField;
    mtResponsenominalAmount: TFloatField;
    mtResponsedueDate: TStringField;
    mtResponsefeeAmount: TFloatField;
    mtResponseotherAmount: TFloatField;
    mtResponsecontributorName: TStringField;
    mtResponsemovimentCode: TStringField;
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
    function Cadastrar(Pagamento: TDARF; var MsgErro: String): Boolean;
  end;

var
  DM_DARF: TDM_DARF;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_DARF.CloseDataSets;
begin
  mtResponse.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_DARF.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagamentoDARF(Pagamento: TDARF): TJSONObject;
begin
  Result := TJSONObject.Create;

  Result.AddPair('accountHash', TJSONString.Create(Pagamento.accountHash));

  if Pagamento.revenueCode <> '' then
    Result.AddPair('revenueCode', TJSONString.Create(Pagamento.revenueCode));

  Result.AddPair('paymentDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
    Pagamento.paymentDate)));
  Result.AddPair('contributorDocument', TJSONString.Create(Pagamento.contributorDocument));

  if Pagamento.description <> '' then
    Result.AddPair('description', TJSONString.Create(Pagamento.description));

  if Pagamento.reportingPeriod > 0 then
    Result.AddPair('reportingPeriod', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
      Pagamento.reportingPeriod)));

  if Pagamento.referencePeriod > 0 then
    Result.AddPair('referencePeriod', TJSONString.Create(FormatDateTime('yyyy-mm-dd',
      Pagamento.referencePeriod)));

  if Pagamento.referenceNumber <> '' then
    Result.AddPair('referenceNumber', TJSONString.Create(Pagamento.referenceNumber));

  if Pagamento.interestAmount > 0 then
    Result.AddPair('interestAmount', TJSONNumber.Create(Pagamento.interestAmount));

  if Pagamento.fineAmount > 0 then
    Result.AddPair('fineAmount', TJSONNumber.Create(Pagamento.fineAmount));

  Result.AddPair('nominalAmount', TJSONNumber.Create(Pagamento.nominalAmount));
  Result.AddPair('dueDate', TJSONString.Create(FormatDateTime('yyyy-mm-dd', Pagamento.dueDate)));

  if Pagamento.feeAmount > 0 then
    Result.AddPair('feeAmount', TJSONNumber.Create(Pagamento.feeAmount));

  if Pagamento.otherAmount > 0 then
    Result.AddPair('otherAmount', TJSONNumber.Create(Pagamento.otherAmount));

  Result.AddPair('contributorName', TJSONString.Create(Pagamento.contributorName));

  if Pagamento.movimentCode <> '' then
    Result.AddPair('movimentCode', TJSONNumber.Create(Pagamento.movimentCode));

  if Pagamento.tag <> '' then
    Result.AddPair('tags', TJSONArray.Create.Add(Pagamento.tag));
end;

function TDM_DARF.Cadastrar(Pagamento: TDARF; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;

  jOBJ := RetornarJSONPagamentoDARF(Pagamento);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').ResourceSuffix('taxes/darf')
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
