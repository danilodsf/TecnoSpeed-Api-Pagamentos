unit IntegradorTecnoSpeed.Controller.Pagamento.GARE;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.GARE,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uGare;

type
  TPagamentosGARE = class
  private
    class var FPagamento: TGARE;
    class var FInstance: TPagamentosGARE;
    class var FMsgErro: String;
    class var FDM_PagamentoGARE: TDM_GARE;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoGARE: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosGARE;
  public
    class property Pagamento: TGARE read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoGARE: Boolean;
    class function GetInstance: TPagamentosGARE;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosGARE }

class function TPagamentosGARE.ValidarCamposObrigatoriosPagamentoGARE: Boolean;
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

  if Pagamento.dueDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do vencimento.';
    Result := False;
    Exit;
  end;

  if Pagamento.amount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.contributorDocument = '' then
  begin
    FMsgErro := 'É necessário informar a identificação do contribuinte.';
    Result := False;
    Exit;
  end;

  if Pagamento.stateRegistration = '' then
  begin
    FMsgErro :=
      'É necessário informar o Número da Inscrição Estadual / Código do Município / Número Declaração.';
    Result := False;
    Exit;
  end;

  if Pagamento.activeDebit = '' then
  begin
    FMsgErro := 'É necessário informar o Código da Dívida Ativa / Número da Etiqueta do Tributo.';
    Result := False;
    Exit;
  end;

  if Pagamento.referencePeriod = 0 then
  begin
    FMsgErro := 'É necessário informar o Período de referência.';
    Result := False;
    Exit;
  end;

  if Pagamento.installment = '' then
  begin
    FMsgErro := 'É necessário informar o Número da Parcela / Notificação do Tributo.';
    Result := False;
    Exit;
  end;

  if Pagamento.nominalAmount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor nominal do pagamento.';
    Result := False;
    Exit;
  end;
end;

class function TPagamentosGARE.CriarPagamentoGARE(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoGARE then
  begin
    with FDM_PagamentoGARE do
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

class function TPagamentosGARE.GetDefaultInstance: TPagamentosGARE;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosGARE.Create;
    FDM_PagamentoGARE := TDM_GARE.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosGARE.GetInstance: TPagamentosGARE;
begin
  Result := TPagamentosGARE.GetDefaultInstance;
end;

class destructor TPagamentosGARE.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoGARE) then
    FreeAndNil(FDM_PagamentoGARE);
end;

end.
