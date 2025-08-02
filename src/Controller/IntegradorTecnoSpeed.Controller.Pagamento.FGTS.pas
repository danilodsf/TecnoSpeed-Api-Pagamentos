unit IntegradorTecnoSpeed.Controller.Pagamento.FGTS;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.FGTS,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uFGTS;

type
  TPagamentosFGTS = class
  private
    class var FPagamento: TFGTS;
    class var FInstance: TPagamentosFGTS;
    class var FMsgErro: String;
    class var FDM_PagamentoFGTS: TDM_FGTS;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoFGTS: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosFGTS;
  public
    class property Pagamento: TFGTS read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoFGTS: Boolean;
    class function GetInstance: TPagamentosFGTS;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosFGTS }

class function TPagamentosFGTS.ValidarCamposObrigatoriosPagamentoFGTS: Boolean;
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
    FMsgErro := 'É necessário informar o código de barras ou linha digitável do boleto.';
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

  if Pagamento.contributorDocument = '' then
  begin
    FMsgErro := 'É necessário informar a identificação do contribuinte.';
    Result := False;
    Exit;
  end;

  if Pagamento.contributorName = '' then
  begin
    FMsgErro := 'É necessário informar o nome do contribuinte.';
    Result := False;
    Exit;
  end;

  if Pagamento.revenueCode = '' then
  begin
    FMsgErro := 'É necessário informar o código do pagamento.';
    Result := False;
    Exit;
  end;

  if Pagamento.fgtsIdentifier = '' then
  begin
    FMsgErro := 'É necessário informar o identificador do FGTS.';
    Result := False;
    Exit;
  end;

  if Pagamento.sealSocialConnectivity = 0 then
  begin
    FMsgErro := 'É necessário informar o lacre de conectividade social do FGTS.';
    Result := False;
    Exit;
  end;

  if Pagamento.sealSocialConnectivityDigit = 0 then
  begin
    FMsgErro := 'É necessário informar o dígito do lacre de conectividade social do FGTS.';
    Result := False;
    Exit;
  end;
end;

class function TPagamentosFGTS.CriarPagamentoFGTS(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoFGTS then
  begin
    with FDM_PagamentoFGTS do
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

class function TPagamentosFGTS.GetDefaultInstance: TPagamentosFGTS;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosFGTS.Create;
    FDM_PagamentoFGTS := TDM_FGTS.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosFGTS.GetInstance: TPagamentosFGTS;
begin
  Result := TPagamentosFGTS.GetDefaultInstance;
end;

class destructor TPagamentosFGTS.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoFGTS) then
    FreeAndNil(FDM_PagamentoFGTS);
end;

end.
