unit IntegradorTecnoSpeed.Services.Pagamentos;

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
  DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Pagamentos = class(TDataModule)
    mtbeneficiary: TFDMemTable;
    mtbeneficiaryid: TIntegerField;
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    mtResponse: TFDMemTable;
    IntegerField1: TIntegerField;
    dsResponse: TDataSource;
    mtbeneficiaryid2: TIntegerField;
    mtResponsecode: TIntegerField;
    mtResponsemessage: TStringField;
    mtResponseuniqueId: TStringField;
    mtResponsestatus: TStringField;
    mtResponseaccountHash: TStringField;
    mtResponsepaymentType: TStringField;
    mtResponsedescription: TStringField;
    mtResponsepaymentForm: TStringField;
    mtResponsecompensation: TStringField;
    mtResponseavalistaName: TStringField;
    mtResponseavalistaCpfCnpj: TStringField;
    mtResponsecompromiseType: TStringField;
    mtResponsetransmissionParam: TStringField;
    mtResponseinstallmentForm: TStringField;
    mtResponseperiodicDueDate: TStringField;
    mtResponsepaymentDate: TStringField;
    mtResponsedueDate: TStringField;
    mtResponseeffectiveDate: TStringField;
    mtResponsefeeAmount: TFloatField;
    mtResponseamount: TFloatField;
    mtResponsenominalAmount: TFloatField;
    mtResponsefineAmount: TFloatField;
    mtResponseinterestAmount: TFloatField;
    mtResponseourNumber: TStringField;
    mtResponsebarcode: TStringField;
    mtResponsedigitableLine: TStringField;
    mtResponsediscountAmount: TFloatField;
    mtResponsecontributorDocument: TStringField;
    mtResponsecontributorName: TStringField;
    mtResponsestateRegistration: TStringField;
    mtResponseactiveDebit: TStringField;
    mtResponserevenueCode: TStringField;
    mtResponsereferencePeriod: TStringField;
    mtResponsepaymentCode: TStringField;
    mtResponseinstallment: TStringField;
    mtResponsetaxAmount: TFloatField;
    mtResponseotherAmount: TFloatField;
    mtResponsemonetaryAdjustment: TFloatField;
    mtResponsereportingPeriod: TStringField;
    mtResponsereferenceNumber: TStringField;
    mtResponseassessmentPeriod: TStringField;
    mtResponsecalculationYear: TStringField;
    mtResponsevehicleRenavam: TStringField;
    mtResponsestate: TStringField;
    mtResponsemunicipalCode: TStringField;
    mtResponsevehiclePlates: TStringField;
    mtResponsepaymentOption: TFloatField;
    mtResponseCRVLWithdrawalOption: TFloatField;
    mtResponsemovimentCode: TStringField;
    mtResponsecomplementaryCode: TStringField;
    mtResponseauthenticationRegister: TStringField;
    mtResponsecreatedAt: TStringField;
    mtResponseupdatedAt: TStringField;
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
    mtoccurrences: TFDMemTable;
    mtoccurrencesid: TIntegerField;
    mtoccurrencesid2: TIntegerField;
    mtoccurrencescode: TStringField;
    mtoccurrencesoccurrenceDate: TStringField;
    mtoccurrencesmessage: TStringField;
    mttags: TFDMemTable;
    mttagsVALUE: TStringField;
    mtResponsetags: TDataSetField;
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
    function Consultar(uniqueId, cpfCnpj: String; var MsgErro: String): Boolean;
    function ConsultarLote(batchId, cpfCnpj: String; var MsgErro: String): Boolean;
    function Excluir(uniqueId, cpfCnpj: String; var MsgErro: String): Boolean;
  end;

var
  DM_Pagamentos: TDM_Pagamentos;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Pagamentos.CloseDataSets;
begin
  mtResponse.Close;
  mtbeneficiary.Close;
  mtoccurrences.Close;
  mterrors.Close;

  FJSONResult := '';
end;

function TDM_Pagamentos.Consultar(uniqueId, cpfCnpj: String; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  LRequest: IRequest;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LRequest := TRequest.New.BaseURL(FBaseURL);

    if uniqueId <> '' then
      LRequest.AddParam('uniqueId', uniqueId, pkQUERY);

    LResponse := LRequest.Resource('payment').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', cpfCnpj)
      .ContentType('application/json').Adapters(TDataSetSerializeAdapter.New(mtresponse)).Get;

    Result := LResponse.StatusCode = 200;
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

function TDM_Pagamentos.ConsultarLote(batchId, cpfCnpj: String; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  LRequest: IRequest;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LRequest := TRequest.New.BaseURL(FBaseURL);

    LResponse := LRequest.Resource('payment').ResourceSuffix('batch/' + batchId)
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', cpfCnpj).ContentType('application/json')
      .Adapters(TDataSetSerializeAdapter.New(mtresponse)).Get;

    Result := LResponse.StatusCode = 200;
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

procedure TDM_Pagamentos.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Pagamentos.Excluir(uniqueId, cpfCnpj: String; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jOBJ: TJSONObject;
  jArray: TJSONArray;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  jArray := TJSONArray.Create;
  jArray.Add(uniqueId);

  jOBJ := TJSONObject.Create;
  jOBJ.AddPair('payments', jArray);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('payment').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).AddHeader('payercpfcnpj', cpfCnpj)
      .ContentType('application/json').AddBody(jOBJ).Adapters(TDataSetSerializeAdapter.New(mtresponse)).Delete;

    Result := LResponse.StatusCode = 200;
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
