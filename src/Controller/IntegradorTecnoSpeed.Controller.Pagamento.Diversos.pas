unit IntegradorTecnoSpeed.Controller.Pagamento.Diversos;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.Diversos,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uDiversos;

type
  TPagamentosDiversos = class
  private
    class var FPagamento: TDiversos;
    class var FInstance: TPagamentosDiversos;
    class var FMsgErro: String;
    class var FDM_PagamentoDiversos: TDM_Diversos;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoDiversos: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosDiversos;
  public
    class property Pagamento: TDiversos read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoDiversos: Boolean;
    class function GetInstance: TPagamentosDiversos;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosDiversos }

class function TPagamentosDiversos.ValidarCamposObrigatoriosPagamentoDiversos: Boolean;
begin
  Result := True;
  FMsgErro := '';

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

  if Pagamento.paymentDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.amount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor do tributo.';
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

class function TPagamentosDiversos.CriarPagamentoDiversos(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoDiversos then
  begin
    with FDM_PagamentoDiversos do
    begin
      Result := Cadastrar(Pagamento, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagamento := mtResponse;
        FDts_Tag := mttags;
      end;
    end;
  end;
end;

class function TPagamentosDiversos.GetDefaultInstance: TPagamentosDiversos;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosDiversos.Create;
    FDM_PagamentoDiversos := TDM_Diversos.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosDiversos.GetInstance: TPagamentosDiversos;
begin
  Result := TPagamentosDiversos.GetDefaultInstance;
end;

class destructor TPagamentosDiversos.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoDiversos) then
    FreeAndNil(FDM_PagamentoDiversos);
end;

end.
