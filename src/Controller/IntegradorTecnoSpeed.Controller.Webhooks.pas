unit IntegradorTecnoSpeed.Controller.Webhooks;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Webhooks,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uWebhook;

type
  TWebhooks = class
  private
    class var FWebhook: TWebhook;
    class var FInstance: TWebhooks;
    class var FMsgErro: String;
    class var FDM_Webhooks: TDM_Webhooks;
    class var FDts_Webhooks: TFDMemTable;
    class var FDts_Headers: TFDMemTable;
    class var FDts_Happen: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatorios: Boolean;
  protected
    class function GetDefaultInstance: TWebhooks;
  public
    class property Webhook: TWebhook read FWebhook write FWebhook;
    class property Dts_Webhooks: TFDMemTable read FDts_Webhooks write FDts_Webhooks;
    class property Dts_Headers: TFDMemTable read FDts_Headers write FDts_Headers;
    class property Dts_Happen: TFDMemTable read FDts_Happen write FDts_Happen;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Cadastrar: Boolean;
    class function Atualizar(): Boolean;
    class function Excluir(): Boolean;
    class function Listar(): Boolean;
    class function GetInstance: TWebhooks;
    class destructor UnInitialize;
  end;

implementation

{ TPagador }

class function TWebhooks.ValidarCamposObrigatorios: Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Webhook._type = '' then
  begin
    FMsgErro := 'É necessário informar o valor "webhook" no campo Tipo de notificação.';
    Result := False;
    Exit;
  end;
end;

class function TWebhooks.Atualizar(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Webhooks do
    begin
      Result := Atualizar(Webhook, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Webhooks := mtnotification;
        FDts_Headers := mtheaders;
        FDts_Happen := mthappen;
      end;
    end;
  end;
end;

class function TWebhooks.Cadastrar: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Webhooks do
    begin
      Result := Cadastrar(Webhook, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Webhooks := mtnotification;
        FDts_Headers := mtheaders;
        FDts_Happen := mthappen;
      end;
    end;
  end;
end;

class function TWebhooks.Listar(): Boolean;
begin
  with FDM_Webhooks do
  begin
    Result := Listar(Webhook, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Webhooks := mtnotification;
      FDts_Headers := mtheaders;
      FDts_Happen := mthappen;
    end;
  end;
end;

class function TWebhooks.Excluir(): Boolean;
begin
  with FDM_Webhooks do
  begin
    Result := Excluir(Webhook, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Webhooks := mtnotification;
      FDts_Headers := mtheaders;
      FDts_Happen := mthappen;
    end;
  end;
end;

class function TWebhooks.GetDefaultInstance: TWebhooks;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TWebhooks.Create;
    FDM_Webhooks := TDM_Webhooks.Create(nil);
  end;

  Result := FInstance;
end;

class function TWebhooks.GetInstance: TWebhooks;
begin
  Result := TWebhooks.GetDefaultInstance;
end;

class destructor TWebhooks.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Webhooks) then
    FreeAndNil(FDM_Webhooks);
end;

end.
