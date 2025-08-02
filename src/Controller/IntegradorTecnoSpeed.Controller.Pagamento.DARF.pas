unit IntegradorTecnoSpeed.Controller.Pagamento.DARF;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos.DARF,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uDARF;

type
  TPagamentosDARF = class
  private
    class var FPagamento: TDARF;
    class var FInstance: TPagamentosDARF;
    class var FMsgErro: String;
    class var FDM_PagamentoDARF: TDM_DARF;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosPagamentoDARF: Boolean;
  protected
    class function GetDefaultInstance: TPagamentosDARF;
  public
    class property Pagamento: TDARF read FPagamento write FPagamento;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarPagamentoDARF: Boolean;
    class function GetInstance: TPagamentosDARF;
    class destructor UnInitialize;
  end;

implementation

{ TPagamentosDARF }

class function TPagamentosDARF.ValidarCamposObrigatoriosPagamentoDARF: Boolean;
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

  if Pagamento.dueDate = 0 then
  begin
    FMsgErro := 'É necessário informar a data do vencimento.';
    Result := False;
    Exit;
  end;

end;

class function TPagamentosDARF.CriarPagamentoDARF(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosPagamentoDARF then
  begin
    with FDM_PagamentoDARF do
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

class function TPagamentosDARF.GetDefaultInstance: TPagamentosDARF;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentosDARF.Create;
    FDM_PagamentoDARF := TDM_DARF.Create(nil);
  end;

  Result := FInstance;
end;

class function TPagamentosDARF.GetInstance: TPagamentosDARF;
begin
  Result := TPagamentosDARF.GetDefaultInstance;
end;

class destructor TPagamentosDARF.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_PagamentoDARF) then
    FreeAndNil(FDM_PagamentoDARF);
end;

end.
