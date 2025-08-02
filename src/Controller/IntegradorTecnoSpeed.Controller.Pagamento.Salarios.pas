unit IntegradorTecnoSpeed.Controller.Pagamento.Salarios;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.Salarios,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uSalario;

type
  TPagamentosSalario = class
  private
    class var FPagamento: TSalario;
    class var FLista: TDictionary<Integer, TSalario>;
    class var FInstance: TPagamentosSalario;
    class var FMsgErro: String;
    class var FDM_PagamentoSalario: TDM_Salarios;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Beneficiario: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoSalario
      (Lista: TDictionary<Integer, TSalario> = nil): Boolean;
  protected
    class function GetDefaultInstance: TPagamentosSalario;
  public
    class property Lista: TDictionary<Integer, TSalario> read FLista write FLista;
    class property Pagamento: TSalario read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Beneficiario: TFDMemTable read FDts_Beneficiario write FDts_Beneficiario;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoSalario: Boolean;
    class function CriarListaPagamentosSalario(): Boolean;
    class function GetInstance: TPagamentosSalario;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosSalario }

class function TPagamentosSalario.ValidarCamposObrigatoriosPagamentoSalario
  (Lista: TDictionary<Integer, TSalario> = nil): Boolean;
var
  Pagamento: TSalario;
  procedure Validar;
  begin
    if Pagamento.payercpfcnpj = '' then
    begin
      FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
      Result := False;
      Exit;
    end;

    if Pagamento.accountHash = '' then
    begin
      FMsgErro := 'É necessário informar o código hash da conta bancária.';
      Result := False;
      Exit;
    end;

    if Pagamento.paymentForm = '' then
    begin
      FMsgErro := 'É necessário informar a forma de pagamento.';
      Result := False;
      Exit;
    end;

    if Pagamento.dueDate = 0 then
    begin
      FMsgErro := 'É necessário informar a data do vencimento.';
      Result := False;
      Exit;
    end;

    if Pagamento.paymentDate = 0 then
    begin
      FMsgErro := 'É necessário informar a data do pagamento.';
      Result := False;
      Exit;
    end;

    if Pagamento.amount = 0 then
    begin
      FMsgErro := 'É necessário informar o valor da transferência.';
      Result := False;
      Exit;
    end;

    if Pagamento.Beneficiario.name = '' then
    begin
      FMsgErro := 'É necessário informar o Nome/Razão Social do beneficiário.';
      Result := False;
      Exit;
    end;

    if Pagamento.Beneficiario.cpfCnpj = '' then
    begin
      FMsgErro := 'É necessário informar o CPF ou CNPJ do beneficiário.';
      Result := False;
      Exit;
    end;

    if Pagamento.Beneficiario.bankCode = '' then
    begin
      FMsgErro := 'É necessário informar o código do banco do beneficiário.';
      Result := False;
      Exit;
    end;

    if Pagamento.Beneficiario.agency = '' then
    begin
      FMsgErro := 'É necessário informar o número da agência do beneficiário.';
      Result := False;
      Exit;
    end;

    if Pagamento.Beneficiario.accountNumber = '' then
    begin
      FMsgErro := 'É necessário informar o número da conta do beneficiário.';
      Result := False;
      Exit;
    end;
  end;

begin
  Result := True;
  FMsgErro := '';

  if Assigned(Lista) then
  begin
    for Pagamento in Lista.Values do
      Validar;
  end
  else
  begin
    Pagamento := Self.Pagamento;
    Validar;
  end
end;

class function TPagamentosSalario.CriarPagamentoSalario(): Boolean;
begin
  Result := False;
  Lista.Clear;
  if ValidarCamposObrigatoriosPagamentoSalario then
  begin
    with FDM_PagamentoSalario do
    begin
      Result := Cadastrar(Pagamento, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagamento := mtpayments;
        FDts_Beneficiario := mtbeneficiary;
        FDts_Tag := mttags;
      end;
    end;
  end;
end;

class function TPagamentosSalario.CriarListaPagamentosSalario(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoSalario(Lista) then
  begin
    with FDM_PagamentoSalario do
    begin
      Result := CadastrarLista(Lista, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagamento := mtpayments;
        FDts_Beneficiario := mtbeneficiary;
        FDts_Tag := mttags;
        FDts_Resposta := mtresponse;
      end;
    end;
  end;
end;

class function TPagamentosSalario.GetDefaultInstance: TPagamentosSalario;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosSalario.Create;
    FDM_PagamentoSalario := TDM_Salarios.Create(nil);
    FLista := TDictionary<Integer, TSalario>.Create;
  end;

  Result := FInstance;
end;

class function TPagamentosSalario.GetInstance: TPagamentosSalario;
begin
  Result := TPagamentosSalario.GetDefaultInstance;
end;

class destructor TPagamentosSalario.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoSalario) then
    FreeAndNil(FDM_PagamentoSalario);
  if Assigned(Lista) then
    Lista.Free;
end;

end.
