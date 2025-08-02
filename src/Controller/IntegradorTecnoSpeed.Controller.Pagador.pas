unit IntegradorTecnoSpeed.Controller.Pagador;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagador,
  FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uPagador;

type
  TPagadores = class
  private
    class var FPagador: TPagador;
    class var FInstance: TPagadores;
    class var FMsgErro: String;
    class var FDM_Pagador: TDM_Pagador;
    class var FDts_Pagadores: TFDMemTable;
    class var FDts_Contas: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatorios: Boolean;
  protected
    class function GetDefaultInstance: TPagadores;
  public
    class property Pagador: TPagador read FPagador write FPagador;
    class property Dts_Pagadores: TFDMemTable read FDts_Pagadores write FDts_Pagadores;
    class property Dts_Contas: TFDMemTable read FDts_Contas write FDts_Contas;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Cadastrar: Boolean;
    class function Atualizar: Boolean;
    class function Consultar(): Boolean;
    class function Listar(): Boolean;
    class function GetInstance: TPagadores;
    class destructor UnInitialize;
  end;

implementation

{ TPagador }

class function TPagadores.ValidarCamposObrigatorios: Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Pagador.name = '' then
  begin
    FMsgErro := 'É necessário informar o nome do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.cpfCnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.neighborhood = '' then
  begin
    FMsgErro := 'É necessário informar o bairro do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.city = '' then
  begin
    FMsgErro := 'É necessário informar a cidade do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.addressNumber = '' then
  begin
    FMsgErro :=
      'É necessário informar o número do logradouro do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.state = '' then
  begin
    FMsgErro := 'É necessário informar o estado do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;

  if Pagador.zipcode = '' then
  begin
    FMsgErro := 'É necessário informar o cep do pagador que você deseja cadastrar.';
    Result := False;
    Exit;
  end;
end;

class function TPagadores.Atualizar: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Pagador do
    begin
      Result := Atualizar(Pagador, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagadores := mtpayers;
        FDts_Contas := mtaccounts;
      end;
    end;
  end;
end;

class function TPagadores.Cadastrar: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatorios then
  begin
    with FDM_Pagador do
    begin
      Result := Cadastrar(Pagador, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagadores := mtpayers;
        FDts_Contas := mtaccounts;
      end;
    end;
  end;
end;

class function TPagadores.Listar: Boolean;
begin
  with FDM_Pagador do
  begin
    Result := Listar(FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Pagadores := mtpayers;
      FDts_Contas := mtaccounts;
    end;
  end;
end;

class function TPagadores.Consultar(): Boolean;
begin
  with FDM_Pagador do
  begin
    Result := Consultar(Pagador, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Pagadores := mtpayers;
      FDts_Contas := mtaccounts;
    end;
  end;
end;

class function TPagadores.GetDefaultInstance: TPagadores;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagadores.Create;
    FDM_Pagador := TDM_Pagador.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagadores.GetInstance: TPagadores;
begin
  Result := TPagadores.GetDefaultInstance;
end;

class destructor TPagadores.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Pagador) then
    FreeAndNil(FDM_Pagador);
end;

end.
