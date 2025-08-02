unit IntegradorTecnoSpeed.Controller.Pagamento.Titulo;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.Titulo,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uTitulo;

type
  TPagamentosTitulo = class
  private
    class var FPagamento: TTitulo;
    class var FInstance: TPagamentosTitulo;
    class var FMsgErro: String;
    class var FDM_PagamentoTitulo: TDM_Titulo;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Beneficiario: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoTitulo: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosTitulo;
  public
    class property Pagamento: TTitulo read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Beneficiario: TFDMemTable read FDts_Beneficiario write FDts_Beneficiario;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoTitulo: Boolean;
    class function GetInstance: TPagamentosTitulo;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosTitulo }

class function TPagamentosTitulo.ValidarCamposObrigatoriosPagamentoTitulo: Boolean;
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

  if Pagamento.barcode = '' then
  begin
    FMsgErro := 'É necessário informar o código de barras.';
    Result := False;
    Exit;
  end;

  if Pagamento.dueDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do vencimento.';
    Result := False;
    Exit;
  end;

  if Pagamento.nominalAmount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor nominal do boleto.';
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
end;

class function TPagamentosTitulo.CriarPagamentoTitulo(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoTitulo then
  begin
    with FDM_PagamentoTitulo do
    begin
      Result := Cadastrar(Pagamento, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Pagamento := mtResponse;
        FDts_Beneficiario := mtbeneficiary;
        FDts_Tag := mttags;
      end;
    end;
  end;
end;

class function TPagamentosTitulo.GetDefaultInstance: TPagamentosTitulo;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosTitulo.Create;
    FDM_PagamentoTitulo := TDM_Titulo.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosTitulo.GetInstance: TPagamentosTitulo;
begin
  Result := TPagamentosTitulo.GetDefaultInstance;
end;

class destructor TPagamentosTitulo.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoTitulo) then
    FreeAndNil(FDM_PagamentoTitulo);
end;

end.
