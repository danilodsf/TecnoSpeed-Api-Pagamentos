unit IntegradorTecnoSpeed.Services.Conta;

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
  IntegradorTecnoSpeed.Model.uConta, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Conta = class(TDataModule)
    mtaccounts: TFDMemTable;
    mtaccountsid: TIntegerField;
    mtaccountsid2: TIntegerField;
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    mtaccountsbankCode: TStringField;
    mtaccountsaccountHash: TStringField;
    mtaccountsagency: TStringField;
    mtaccountsagencyDigit: TStringField;
    mtaccountsaccountNumber: TStringField;
    mtaccountsaccountNumberDigit: TStringField;
    mtaccountsaccountDac: TStringField;
    mtaccountsconvenioNumber: TStringField;
    mtaccountsremessaSequential: TIntegerField;
    mtResponse: TFDMemTable;
    IntegerField1: TIntegerField;
    dsResponse: TDataSource;
    mtResponsecode: TIntegerField;
    mtResponsemessage: TStringField;
    mtaccountsconvenioAgency: TStringField;
    mtaccountsaccountPayment: TBooleanField;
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
    function Cadastrar(Conta: TConta; var MsgErro: String): Boolean;
    function Atualizar(Conta: TConta; var MsgErro: String): Boolean;
    function Consultar(Conta: TConta; var MsgErro: String): Boolean;
    function Excluir(Conta: TConta; var MsgErro: String): Boolean;
    function Listar(Conta: TConta; var MsgErro: String): Boolean;
  end;

var
  DM_Conta: TDM_Conta;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM_Conta.CloseDataSets;
begin
  mtResponse.Close;
  mtaccounts.Close;
  mterrors.Close;

  FJSONResult := '';
end;

function TDM_Conta.Listar(Conta: TConta; var MsgErro: String): Boolean;
var LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('account')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Conta.payercpfcnpj)
                 .ContentType('application/json')
                 .Adapters(TDataSetSerializeAdapter.New(mtresponse))
                 .Get;

    Result      := LResponse.StatusCode=200;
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

function TDM_Conta.Consultar(Conta: TConta; var MsgErro: String): Boolean;
var LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('account')
                 .ResourceSuffix(Conta.accountHash)
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Conta.payercpfcnpj)
                 .ContentType('application/json')
                 .Adapters(TDataSetSerializeAdapter.New(mtresponse))
                 .Get;

    Result      := LResponse.StatusCode=200;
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

procedure TDM_Conta.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig      := TConfig.GetInstance;
  FBaseURL     := FConfig.BaseURL;
  FCNPJSH      := FConfig.CNPJSH;
  FTokenSH     := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Conta.Excluir(Conta: TConta; var MsgErro: String): Boolean;
var LResponse: IResponse;
    jArray: TJSONArray;
    jObj: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  jArray := TJSONArray.Create;
  jArray.Add(Conta.accountHash);

  jObj := TJSONObject.Create;
  jObj.AddPair('accountHash',jArray);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('account')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Conta.payercpfcnpj)
                 .ContentType('application/json')
                 .AddBody(jOBJ)
                 .Adapters(TDataSetSerializeAdapter.New(mtresponse))
                 .Delete;

    Result      := LResponse.StatusCode=200;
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

function RetornarJSONConta(Conta: TConta): TJSONObject;

begin
  Result := TJSONObject.Create;
  Result.AddPair('bankCode',TJSONString.Create(Conta.bankCode));
  Result.AddPair('agency',TJSONString.Create(Conta.agency));

  if Conta.agencyDigit<>'' then
    Result.AddPair('agencyDigit',TJSONString.Create(Conta.agencyDigit));

  Result.AddPair('accountNumber',TJSONString.Create(Conta.accountNumber));

  if Conta.accountNumberDigit<>'' then
    Result.AddPair('accountNumberDigit',TJSONString.Create(Conta.accountNumberDigit));

  if Conta.accountDac<>'' then
    Result.AddPair('accountDac',TJSONString.Create(Conta.accountDac));

  if Conta.bankCode = '104' then begin
    if Conta.accountType>0 then
      Result.AddPair('accountType',TJSONNumber.Create(Conta.accountType));
  end;

  if Conta.bankCode = '033' then
    Result.AddPair('accountPayment',TJSONBool.Create(Conta.accountPayment));

  if Conta.convenioAgency>=0 then
    Result.AddPair('convenioAgency',TJSONNumber.Create(Conta.convenioAgency));

  if Conta.convenioNumber<>'' then
    Result.AddPair('convenioNumber',TJSONString.Create(Conta.convenioNumber));

  if Conta.remessaSequential>=0 then
    Result.AddPair('remessaSequential',TJSONNumber.Create(Conta.remessaSequential));

end;

function TDM_Conta.Cadastrar(Conta: TConta; var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
    jArray: TJSONArray;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  jOBJ := RetornarJSONConta(Conta);
  jArray := TJSONArray.Create;
  jArray.AddElement(jOBJ);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('account')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Conta.payercpfcnpj)
                 .ContentType('application/json')
                 .AddBody(jArray)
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

function TDM_Conta.Atualizar(Conta: TConta; var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  jOBJ := RetornarJSONConta(Conta);


  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('account')
                 .ResourceSuffix(Conta.accountHash)
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Conta.payercpfcnpj)
                 .ContentType('application/json')
                 .AddBody(jOBJ)
                 .Adapters(TDataSetSerializeAdapter.New(mtaccounts))
                 .Put;

    Result      := LResponse.StatusCode=200;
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
