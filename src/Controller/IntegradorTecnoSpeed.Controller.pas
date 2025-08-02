unit IntegradorTecnoSpeed.Controller;

interface

uses
  System.SysUtils,
  IntegradorTecnoSpeed.Config,
  IntegradorTecnoSpeed.Controller.Pagador,
  IntegradorTecnoSpeed.Controller.Conta,
  IntegradorTecnoSpeed.Controller.Pagamento,
  IntegradorTecnoSpeed.Controller.Remessa,
  IntegradorTecnoSpeed.Controller.Retorno,
  IntegradorTecnoSpeed.Controller.Comprovante,
  IntegradorTecnoSpeed.Controller.Bilhetagem,
  IntegradorTecnoSpeed.Controller.Webhooks;

type
  TTecnoSpeed = class
    private
      class var FInstance: TTecnoSpeed;
      class var FConfig: TConfig;
      class var FPagadores: TPagadores;
      class var FContas: TContas;
      class var FPagamentos: TPagamentos;
      class var FRemessas: TRemessas;
      class var FRetornos: TRetornos;
      class var FComprovantes: TComprovantes;
      class var FBilhetagens: TBilhetagens;
      class var FWebhooks: TWebhooks;
    protected
      class function GetDefaultInstance: TTecnoSpeed;
    public
      class property Config: TConfig read FConfig write FConfig;
      class property Pagadores: TPagadores read FPagadores write FPagadores;
      class property Contas: TContas read FContas write FContas;
      class property Pagamentos: TPagamentos read FPagamentos write FPagamentos;
      class property Remessas: TRemessas read FRemessas write FRemessas;
      class property Retornos: TRetornos read FRetornos write FRetornos;
      class property Comprovantes: TComprovantes read FComprovantes write FComprovantes;
      class property Bilhetagens: TBilhetagens read FBilhetagens write FBilhetagens;
      class property Webhooks: TWebhooks read FWebhooks write FWebhooks;
      class function GetInstance: TTecnoSpeed;
      class destructor UnInitialize;
    end;

implementation

{ TTecnoSpeed }

class function TTecnoSpeed.GetDefaultInstance: TTecnoSpeed;
begin
  if not Assigned(FInstance) then begin
    FInstance     := TTecnoSpeed.Create;
    FConfig       := TConfig.GetInstance;
    FPagadores    := TPagadores.GetInstance;
    FContas       := TContas.GetInstance;
    FPagamentos   := TPagamentos.GetInstance;
    FRemessas     := TRemessas.GetInstance;
    FRetornos     := TRetornos.GetInstance;
    FComprovantes := TComprovantes.GetInstance;
    FBilhetagens  := TBilhetagens.GetInstance;
    FWebHooks     := TWebhooks.GetInstance;
  end;

  Result := FInstance;
end;

class function TTecnoSpeed.GetInstance: TTecnoSpeed;
begin
  Result := TTecnoSpeed.GetDefaultInstance;
end;

class destructor TTecnoSpeed.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
end;

end.
