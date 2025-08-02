unit IntegradorTecnoSpeed.Controller.Conta;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Conta,
  FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uConta;

type

  TContas = class
  private
    class var FConta: TConta;
    class var FInstance: TContas;
    class var FMsgErro: String;
    class var FDM_Conta: TDM_Conta;
    class var FDts_Contas: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatorios: Boolean;
  protected
    class function GetDefaultInstance: TContas;
  public
    class property Conta: TConta read FConta write FConta;
    class property Dts_Contas: TFDMemTable read FDts_Contas write FDts_Contas;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Cadastrar: Boolean;
    class function Atualizar(): Boolean;
    class function Excluir(): Boolean;
    class function Consultar(): Boolean;
    class function Listar(): Boolean;
    class function GetInstance: TContas;
    class destructor UnInitialize;
  end;

implementation

{ TPagador }

class function TContas.ValidarCamposObrigatorios: Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Conta.bankCode = '' then
  begin
    FMsgErro := 'É necessário informar o código do banco que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Conta.agency = '' then
  begin
    FMsgErro := 'É necessário informar a agência que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Conta.accountNumber = '' then
  begin
    FMsgErro := 'É necessário informar a conta que você deseja cadastrar.';
    Result := False;
    Exit;
  end;
end;

class function TContas.Atualizar(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Conta do
    begin
      Result := Atualizar(Conta, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
        FDts_Contas := mtaccounts;
    end;
  end;
end;

class function TContas.Cadastrar: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Conta do
    begin
      Result := Cadastrar(Conta, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
        FDts_Contas := mtaccounts;
    end;
  end;
end;

class function TContas.Listar(): Boolean;
begin
  with FDM_Conta do
  begin
    Result := Listar(Conta, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
      FDts_Contas := mtaccounts;
  end;
end;

class function TContas.Consultar(): Boolean;
begin
  with FDM_Conta do
  begin
    Result := Consultar(Conta, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
      FDts_Contas := mtaccounts;
  end;
end;

class function TContas.Excluir(): Boolean;
begin
  with FDM_Conta do
  begin
    Result := Excluir(Conta, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
      FDts_Contas := mtaccounts;
  end;
end;

class function TContas.GetDefaultInstance: TContas;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TContas.Create;
    FDM_Conta := TDM_Conta.Create(nil);
  end;

  Result := FInstance;
end;

class function TContas.GetInstance: TContas;
begin
  Result := TContas.GetDefaultInstance;
end;

class destructor TContas.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Conta) then
    FreeAndNil(FDM_Conta);
end;

end.
