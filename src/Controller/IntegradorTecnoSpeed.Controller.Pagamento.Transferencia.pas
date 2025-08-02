unit IntegradorTecnoSpeed.Controller.Pagamento.Transferencia;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.Transferencia,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uTransferencia;

type
  TPagamentosTransferencia = class
  private
    class var FPagamento: TTransferencia;
    class var FLista: TDictionary<Integer, TTransferencia>;
    class var FInstance: TPagamentosTransferencia;
    class var FMsgErro: String;
    class var FDM_PagamentoTransferencia: TDM_Transferencia;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Beneficiario: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoTransferencia
      (Lista: TDictionary<Integer, TTransferencia> = nil): Boolean;
  protected
    class function GetDefaultInstance: TPagamentosTransferencia;
  public
    class property Lista: TDictionary<Integer, TTransferencia> read FLista write FLista;
    class property Pagamento: TTransferencia read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Beneficiario: TFDMemTable read FDts_Beneficiario write FDts_Beneficiario;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoTransferencia: Boolean;
    class function CriarListaPagamentosTransferencia(): Boolean;
    class function GetInstance: TPagamentosTransferencia;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosTransferencia }

class function TPagamentosTransferencia.ValidarCamposObrigatoriosPagamentoTransferencia
  (Lista: TDictionary<Integer, TTransferencia> = nil): Boolean;
var
  Pagamento: TTransferencia;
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

class function TPagamentosTransferencia.CriarPagamentoTransferencia(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoTransferencia then
  begin
    with FDM_PagamentoTransferencia do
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

class function TPagamentosTransferencia.CriarListaPagamentosTransferencia(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoTransferencia(Lista) then
  begin
    with FDM_PagamentoTransferencia do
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

class function TPagamentosTransferencia.GetDefaultInstance: TPagamentosTransferencia;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosTransferencia.Create;
    FDM_PagamentoTransferencia := TDM_Transferencia.Create(nil);
    FLista := TDictionary<Integer, TTransferencia>.Create;
  end;

  Result := FInstance;
end;

class function TPagamentosTransferencia.GetInstance: TPagamentosTransferencia;
begin
  Result := TPagamentosTransferencia.GetDefaultInstance;
end;

class destructor TPagamentosTransferencia.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoTransferencia) then
    FreeAndNil(FDM_PagamentoTransferencia);
  if Assigned(Lista) then
    Lista.Free;
end;

end.
