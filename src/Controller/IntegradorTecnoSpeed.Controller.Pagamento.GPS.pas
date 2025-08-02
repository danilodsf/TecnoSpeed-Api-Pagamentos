unit IntegradorTecnoSpeed.Controller.Pagamento.GPS;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.GPS,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uGPS;

type
  TPagamentosGPS = class
  private
    class var FPagamento: TGPS;
    class var FInstance: TPagamentosGPS;
    class var FMsgErro: String;
    class var FDM_PagamentoGPS: TDM_GPS;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoGPS: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosGPS;
  public
    class property Pagamento: TGPS read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoGPS: Boolean;
    class function GetInstance: TPagamentosGPS;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosGPS }

class function TPagamentosGPS.ValidarCamposObrigatoriosPagamentoGPS: Boolean;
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

  if Pagamento.contributorDocument = '' then
  begin
    FMsgErro := 'É necessário informar a identificação do contribuinte.';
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

  if Pagamento.nominalAmount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor nominal.';
    Result := False;
    Exit;
  end;

  if Pagamento.referencePeriod = 0 then
  begin
    FMsgErro := 'É necessário informar o período de referência.';
    Result := False;
    Exit;
  end;

  if Pagamento.taxAmount = 0 then
  begin
    FMsgErro := 'É necessário informar o valor de outras entidades.';
    Result := False;
    Exit;
  end;

  if Pagamento.monetaryAdjustment = 0 then
  begin
    FMsgErro := 'É necessário informar o valor da atualização monetária.';
    Result := False;
    Exit;
  end;
end;

class function TPagamentosGPS.CriarPagamentoGPS(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoGPS then
  begin
    with FDM_PagamentoGPS do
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

class function TPagamentosGPS.GetDefaultInstance: TPagamentosGPS;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosGPS.Create;
    FDM_PagamentoGPS := TDM_GPS.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosGPS.GetInstance: TPagamentosGPS;
begin
  Result := TPagamentosGPS.GetDefaultInstance;
end;

class destructor TPagamentosGPS.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoGPS) then
    FreeAndNil(FDM_PagamentoGPS);
end;

end.
