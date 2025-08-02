unit IntegradorTecnoSpeed.Services.Pagador;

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
  IntegradorTecnoSpeed.Model.uPagador, DataSet.Serialize.Adapter.RESTRequest4D;

type
  TDM_Pagador = class(TDataModule)
    mtpayers: TFDMemTable;
    mtaccounts: TFDMemTable;
    dsPayers: TDataSource;
    mtpayersid: TIntegerField;
    mtpayersname: TStringField;
    mtpayersemail: TStringField;
    mtpayerscpfCnpj: TStringField;
    mtpayersstreet: TStringField;
    mtpayersneighborhood: TStringField;
    mtpayersaddressNumber: TStringField;
    mtpayersaddressComplement: TStringField;
    mtpayerscity: TStringField;
    mtpayersstate: TStringField;
    mtpayerszipcode: TStringField;
    mtpayerstoken: TStringField;
    mtaccountsid: TIntegerField;
    mtaccountsid2: TIntegerField;
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    mtpayerscode: TIntegerField;
    mtpayersmessage: TStringField;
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
    mtpayersid2: TIntegerField;
    mtResponsecode: TIntegerField;
    mtResponsemessage: TStringField;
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
    function Cadastrar(Pagador: TPagador; var MsgErro: String): Boolean;
    function Atualizar(Pagador: TPagador; var MsgErro: String): Boolean;
    function Consultar(Pagador: TPagador; var MsgErro: String): Boolean; overload;
    function Listar(var MsgErro: String): Boolean; overload;
  end;

var
  DM_Pagador: TDM_Pagador;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

procedure TDM_Pagador.CloseDataSets;
begin
  mtResponse.Close;
  mtpayers.Close;
  mtaccounts.Close;
  mterrors.Close;

  FJSONResult := '';
end;

function TDM_Pagador.Listar(var MsgErro: String): Boolean;
var LResponse: IResponse;
begin
  Result := False;

  mterrors.MasterSource := dsResponse;

  CloseDataSets;
  MsgErro := '';
  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payer')
                 .ResourceSuffix('list')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .ContentType('application/json')
                 .Adapters(TDataSetSerializeAdapter.New(mtResponse))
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
      else if mtpayersmessage.AsString <> '' then
        MsgErro := mtpayersmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function TDM_Pagador.Consultar(Pagador: TPagador; var MsgErro: String): Boolean;
var LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  mterrors.MasterSource := dsPayers;

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payer')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Pagador.cpfCnpj)
                 .ContentType('application/json')
                 .Adapters(TDataSetSerializeAdapter.New(mtpayers))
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
      else if mtpayersmessage.AsString <> '' then
        MsgErro := mtpayersmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

procedure TDM_Pagador.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig      := TConfig.GetInstance;
  FBaseURL     := FConfig.BaseURL;
  FCNPJSH      := FConfig.CNPJSH;
  FTokenSH     := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function RetornarJSONPagador(Pagador: TPagador): TJSONObject;

begin
  Result := TJSONObject.Create;
  Result.AddPair('name',TJSONString.Create(Pagador.name));
  if Pagador.email <> '' then
    Result.AddPair('email',TJSONString.Create(Pagador.email));
  Result.AddPair('cpfCnpj',TJSONString.Create(Pagador.cpfCnpj));

  if Pagador.street <> '' then
    Result.AddPair('street',TJSONString.Create(Pagador.street));

  if Pagador.neighborhood <> '' then
    Result.AddPair('neighborhood',TJSONString.Create(Pagador.neighborhood));

  Result.AddPair('addressNumber',TJSONString.Create(Pagador.addressNumber));

  if Pagador.addressComplement <> '' then
    Result.AddPair('addressComplement',TJSONString.Create(Pagador.addressComplement));

  Result.AddPair('city',TJSONString.Create(Pagador.city));
  Result.AddPair('state',TJSONString.Create(Pagador.state));
  Result.AddPair('zipcode',TJSONString.Create(Pagador.zipcode));
end;

function TDM_Pagador.Cadastrar(Pagador: TPagador; var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  mterrors.MasterSource := dsPayers;

  jOBJ := RetornarJSONPagador(Pagador);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payer')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .ContentType('application/json')
                 .AddBody(jOBJ)
                 .Adapters(TDataSetSerializeAdapter.New(mtpayers))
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
      else if mtpayersmessage.AsString <> '' then
        MsgErro := mtpayersmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function TDM_Pagador.Atualizar(Pagador: TPagador; var MsgErro: String): Boolean;
var LResponse: IResponse;
    jOBJ: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  mterrors.MasterSource := dsPayers;

  jOBJ := RetornarJSONPagador(Pagador);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL)
                 .Resource('payer')
                 .AddHeader('cnpjsh',FCNPJSH)
                 .AddHeader('tokensh',FTokenSH)
                 .AddHeader('payercpfcnpj',Pagador.cpfCnpj)
                 .ContentType('application/json')
                 .AddBody(jOBJ)
                 .Adapters(TDataSetSerializeAdapter.New(mtpayers))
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
      else if mtpayersmessage.AsString <> '' then
        MsgErro := mtpayersmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
