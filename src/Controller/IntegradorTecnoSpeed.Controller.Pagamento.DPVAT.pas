unit IntegradorTecnoSpeed.Controller.Pagamento.DPVAT;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.DPVAT,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uDPVAT;

type
  TPagamentosDPVAT = class
  private
    class var FPagamento: TDPVAT;
    class var FInstance: TPagamentosDPVAT;
    class var FMsgErro: String;
    class var FDM_PagamentoDPVAT: TDM_DPVAT;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoDPVAT: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosDPVAT;
  public
    class property Pagamento: TDPVAT read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoDPVAT: Boolean;
    class function GetInstance: TPagamentosDPVAT;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosDPVAT }

class function TPagamentosDPVAT.ValidarCamposObrigatoriosPagamentoDPVAT: Boolean;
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

  if Pagamento.paymentDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.contributorDocument = '' then
  begin
    FMsgErro := 'É necessário informar a identificação do contribuinte.';
    Result := False;
    Exit;
  end;

  if Pagamento.nominalAmount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor nominal do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.contributorName = '' then
  begin
    FMsgErro := 'É necessário informar o nome do contribuinte.';
    Result := False;
    Exit;
  end;

  if Pagamento.calculationYear = '' then
  begin
    FMsgErro := 'É necessário informar o ano de cálculo.';
    Result := False;
    Exit;
  end;

  if Pagamento.amount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.dueDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do vencimento.';
    Result := False;
    Exit;
  end;

  if Pagamento.municipalCode = '' then
  begin
    FMsgErro := 'É necessário informar o código do município.';
    Result := False;
    Exit;
  end;

  if Pagamento.discountAmount = -1 then
  begin
    FMsgErro := 'É necessário informar o valor do desconto.';
    Result := False;
    Exit;
  end;

  if Pagamento.city = '' then
  begin
    FMsgErro := 'É necessário informar a cidade.';
    Result := False;
    Exit;
  end;

  if Pagamento.state = '' then
  begin
    FMsgErro := 'É necessário informar a sigla da UF.';
    Result := False;
    Exit;
  end;

  if Pagamento.vehiclePlates = '' then
  begin
    FMsgErro := 'É necessário informar a placa do veículo.';
    Result := False;
    Exit;
  end;

  if Pagamento.paymentOption = 0 then
  begin
    FMsgErro := 'É necessário informar a opção do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.vehicleRenavam = '' then
  begin
    FMsgErro := 'É necessário informar o renavam do veículo.';
    Result := False;
    Exit;
  end;
end;

class function TPagamentosDPVAT.CriarPagamentoDPVAT(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoDPVAT then
  begin
    with FDM_PagamentoDPVAT do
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

class function TPagamentosDPVAT.GetDefaultInstance: TPagamentosDPVAT;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosDPVAT.Create;
    FDM_PagamentoDPVAT := TDM_DPVAT.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosDPVAT.GetInstance: TPagamentosDPVAT;
begin
  Result := TPagamentosDPVAT.GetDefaultInstance;
end;

class destructor TPagamentosDPVAT.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoDPVAT) then
    FreeAndNil(FDM_PagamentoDPVAT);
end;

end.
