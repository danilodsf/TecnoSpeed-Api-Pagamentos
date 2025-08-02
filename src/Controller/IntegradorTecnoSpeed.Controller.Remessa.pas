unit IntegradorTecnoSpeed.Controller.Remessa;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Remessa,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uRemessa;

type
  TRemessas = class
  private
    class var FRemessa: TRemessa;
    class var FInstance: TRemessas;
    class var FMsgErro: String;
    class var FDM_Remessa: TDM_Remessa;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FDts_Data: TFDMemTable;
    class var FDts_Meta: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosCriarCancelarRemessa(): Boolean;
    class function ValidarCamposObrigatoriosConsultarRemessaPorUniqueID(): Boolean;
    class function ValidarCamposObrigatoriosConsultarRemessaPorPeriodo(): Boolean;
  protected
    class function GetDefaultInstance: TRemessas;
  public
    class property Remessa: TRemessa read FRemessa write FRemessa;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property Dts_Data: TFDMemTable read FDts_Data write FDts_Data;
    class property Dts_Meta: TFDMemTable read FDts_Meta write FDts_Meta;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function CriarRemessa(): Boolean;
    class function CancelarRemessa(): Boolean;
    class function Download(): Boolean;
    class function ConsultarPorUniqueID(): Boolean;
    class function ConsultarPorPeriodo(): Boolean;
    class function GetInstance: TRemessas;
    class destructor UnInitialize;
  end;

implementation

{ TRemessas }

class function TRemessas.ValidarCamposObrigatoriosCriarCancelarRemessa(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Remessa.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Remessa.payments.Count = 0 then
  begin
    FMsgErro := 'É necessário preencher os uniqueIDs que serão cancelados.';
    Result := False;
    Exit;
  end;
end;

class function TRemessas.ValidarCamposObrigatoriosConsultarRemessaPorUniqueID(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Remessa.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Remessa.uniqueId = '' then
  begin
    FMsgErro := 'É necessário informar o uniqueID da remessa.';
    Result := False;
    Exit;
  end;
end;

class function TRemessas.ValidarCamposObrigatoriosConsultarRemessaPorPeriodo(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Remessa.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Remessa.dateStart = 0 then
  begin
    FMsgErro := 'É necessário informar a data inicial.';
    Result := False;
    Exit;
  end;

  if Remessa.dateEnd = 0 then
  begin
    FMsgErro := 'É necessário informar a data final.';
    Result := False;
    Exit;
  end;
end;

class function TRemessas.ConsultarPorUniqueID: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRemessaPorUniqueID then
  begin
    with FDM_Remessa do
    begin
      Result := ConsultarPorUniqueID(Remessa, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TRemessas.ConsultarPorPeriodo: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRemessaPorPeriodo then
  begin
    with FDM_Remessa do
    begin
      Result := ConsultarPorPeriodo(Remessa, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
        FDts_Data := mtdata;
        FDts_Meta := mtmeta;
      end;
    end;
  end;
end;

class function TRemessas.CriarRemessa(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosCriarCancelarRemessa then
  begin
    with FDM_Remessa do
    begin
      Result := Cadastrar(Remessa, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TRemessas.CancelarRemessa(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosCriarCancelarRemessa then
  begin
    with FDM_Remessa do
    begin
      Result := Cancelar(Remessa, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TRemessas.Download(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRemessaPorUniqueID then
  begin
    with FDM_Remessa do
    begin
      Result := Download(Remessa, FMsgErro);

      FJSONResult := JSONResult;
    end;
  end;
end;

class function TRemessas.GetDefaultInstance: TRemessas;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TRemessas.Create;
    FDM_Remessa := TDM_Remessa.Create(nil);
  end;

  Result := FInstance;
end;

class function TRemessas.GetInstance: TRemessas;
begin
  Result := TRemessas.GetDefaultInstance;
end;

class destructor TRemessas.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Remessa) then
    FreeAndNil(FDM_Remessa);
end;

end.
