unit IntegradorTecnoSpeed.Services.Webhooks;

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
  IntegradorTecnoSpeed.Model.uWebhook, DataSet.Serialize.Adapter.RESTRequest4D;

type
  TDM_Webhooks = class(TDataModule)
    mtheaders: TFDMemTable;
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    mtnotification: TFDMemTable;
    IntegerField1: TIntegerField;
    dsNotification: TDataSource;
    mtnotificationcode: TIntegerField;
    mtnotificationmessage: TStringField;
    mtnotificationtype: TStringField;
    mtnotificationhappen: TDataSetField;
    mtnotificationurl: TStringField;
    mtnotificationuniqueId: TStringField;
    mtnotificationemail: TStringField;
    mtnotificationcc: TStringField;
    mtnotificationmobile: TStringField;
    mtnotificationid2: TIntegerField;
    mthappen: TFDMemTable;
    mtheadersid: TIntegerField;
    mtheaderslogin: TStringField;
    mtheaderstoken: TStringField;
    mthappenVALUE: TStringField;
    mtResponse: TFDMemTable;
    dsResponse: TDataSource;
    mtResponseid: TIntegerField;
    mtResponseid2: TIntegerField;
    mtResponseuniqueId: TStringField;
    mtResponsetype: TStringField;
    mtResponseemail: TStringField;
    mtResponsecc: TStringField;
    mtResponseurl: TStringField;
    mtResponsehappen: TDataSetField;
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
    function Cadastrar(Webhook: TWebhook; var MsgErro: String): Boolean;
    function Listar(Webhook: TWebhook; var MsgErro: String): Boolean;
    function Excluir(Webhook: TWebhook; var MsgErro: String): Boolean;
    function Atualizar(Webhook: TWebhook; var MsgErro: String): Boolean;

  end;

var
  DM_Webhooks: TDM_Webhooks;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Webhooks.CloseDataSets;
begin
  mtResponse.Close;
  mtnotification.Close;
  mtheaders.Close;
  mterrors.Close;
  mthappen.Close;

  FJSONResult := '';
end;

function TDM_Webhooks.Listar(Webhook: TWebhook; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('notification')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Webhook.payercpfcnpj).ContentType('application/json')
      .Adapters(TDataSetSerializeAdapter.New(mtnotification)).Get;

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
      else if mtnotificationmessage.AsString <> '' then
        MsgErro := mtnotificationmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

procedure TDM_Webhooks.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Webhooks.Excluir(Webhook: TWebhook; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jObj: TJSONObject;
  jArray: TJSONArray;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  jObj := TJSONObject.Create;
  jArray := TJSONArray.Create;
  jArray.Add(Webhook.uniqueId);
  jObj.AddPair('uniqueId', jArray);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('notification')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Webhook.payercpfcnpj).ContentType('application/json').AddBody(jObj)
      .Adapters(TDataSetSerializeAdapter.New(mtnotification)).Delete;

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
      else if mtnotificationmessage.AsString <> '' then
        MsgErro := mtnotificationmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function RetornarJSONWebhooks(Webhook: TWebhook): TJSONObject;
var
  jArray: TJSONArray;
  I: Integer;
begin
  Result := TJSONObject.Create;
  Result.AddPair('type', TJSONString.Create(Webhook._type));

  Result.AddPair('uniqueId', TJSONString.Create(Webhook.uniqueId));

  if Webhook.email <> '' then
    Result.AddPair('email', TJSONString.Create(Webhook.email));

  if Webhook.cc <> '' then
    Result.AddPair('cc', TJSONString.Create(Webhook.cc));

  if ((Webhook.header_user <> '') or (Webhook.header_pass <> '')) then
  begin
    Result.AddPair('headers', TJSONObject.Create.AddPair('login',
      TJSONString.Create(Webhook.header_user)).AddPair('token',
      TJSONString.Create(Webhook.header_pass)));
  end;

  if Webhook.url <> '' then
    Result.AddPair('url', TJSONString.Create(Webhook.url));

  if Webhook.mobile <> '' then
    Result.AddPair('mobile', TJSONString.Create(Webhook.mobile));

  if Assigned(Webhook.happen) then
  begin
    jArray := TJSONArray.Create;
    for I := 0 to Pred(Webhook.happen.Count) do
      jArray.Add(Webhook.happen[I]);
    Result.AddPair('happen', jArray);

    Webhook.happen.Free;
  end;
end;

function TDM_Webhooks.Cadastrar(Webhook: TWebhook; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jObj: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  jObj := RetornarJSONWebhooks(Webhook);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('notification')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Webhook.payercpfcnpj).ContentType('application/json').AddBody(jObj)
      .Adapters(TDataSetSerializeAdapter.New(mtnotification)).Post;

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
      else if mtnotificationmessage.AsString <> '' then
        MsgErro := mtnotificationmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

function TDM_Webhooks.Atualizar(Webhook: TWebhook; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  jObj: TJSONObject;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';
  jObj := RetornarJSONWebhooks(Webhook);

  try
    LResponse := TRequest.New.BaseURL(FBaseURL).Resource('notification')
      .AddHeader('cnpjsh', FCNPJSH).AddHeader('tokensh', FTokenSH)
      .AddHeader('payercpfcnpj', Webhook.payercpfcnpj).ContentType('application/json').AddBody(jObj)
      .Adapters(TDataSetSerializeAdapter.New(mtResponse)).Put;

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
      else if mtnotificationmessage.AsString <> '' then
        MsgErro := mtnotificationmessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
