unit IntegradorTecnoSpeed.Controller.Retorno;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Retorno,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uRetorno;

type
  TRetornos = class
  private
    class var FRetorno: TRetorno;
    class var FInstance: TRetornos;
    class var FMsgErro: String;
    class var FDM_Retorno: TDM_Retorno;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FDts_Data: TFDMemTable;
    class var FDts_Meta: TFDMemTable;
    class var FJSONResult: String;
    class function ValidarCamposObrigatoriosEnviarRetorno(): Boolean;
    class function ValidarCamposObrigatoriosConsultarRetornoPorUniqueID(): Boolean;
    class function ValidarCamposObrigatoriosConsultarRetornoPorPeriodo(): Boolean;
  protected
    class function GetDefaultInstance: TRetornos;
  public
    class property Retorno: TRetorno read FRetorno write FRetorno;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property Dts_Data: TFDMemTable read FDts_Data write FDts_Data;
    class property Dts_Meta: TFDMemTable read FDts_Meta write FDts_Meta;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Enviar(): Boolean;
    class function Download(): Boolean;
    class function ConsultarPorUniqueID(): Boolean;
    class function ConsultarPorPeriodo(): Boolean;
    class function GetInstance: TRetornos;
    class destructor UnInitialize;
  end;

implementation

{ TRetornos }

class function TRetornos.ValidarCamposObrigatoriosEnviarRetorno(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Retorno.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Retorno.retfile = '' then
  begin
    FMsgErro := 'É necessário selecionar o arquivo de retorno.';
    Result := False;
    Exit;
  end;
end;

class function TRetornos.ValidarCamposObrigatoriosConsultarRetornoPorUniqueID(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Retorno.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Retorno.uniqueId = '' then
  begin
    FMsgErro := 'É necessário informar o uniqueID da Retorno.';
    Result := False;
    Exit;
  end;
end;

class function TRetornos.ValidarCamposObrigatoriosConsultarRetornoPorPeriodo(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Retorno.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Retorno.dateStart = 0 then
  begin
    FMsgErro := 'É necessário informar a data inicial.';
    Result := False;
    Exit;
  end;

  if Retorno.dateEnd = 0 then
  begin
    FMsgErro := 'É necessário informar a data final.';
    Result := False;
    Exit;
  end;
end;

class function TRetornos.ConsultarPorUniqueID: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRetornoPorUniqueID then
  begin
    with FDM_Retorno do
    begin
      Result := ConsultarPorUniqueID(Retorno, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TRetornos.ConsultarPorPeriodo: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRetornoPorPeriodo then
  begin
    with FDM_Retorno do
    begin
      Result := ConsultarPorPeriodo(Retorno, FMsgErro);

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

class function TRetornos.Download(): Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarRetornoPorUniqueID then
  begin
    with FDM_Retorno do
    begin
      Result := Download(Retorno, FMsgErro);

      FJSONResult := JSONResult;
    end;
  end;
end;

class function TRetornos.Enviar: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosEnviarRetorno then
  begin
    with FDM_Retorno do
    begin
      Result := Enviar(Retorno, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
      end;
    end;
  end;
end;

class function TRetornos.GetDefaultInstance: TRetornos;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TRetornos.Create;
    FDM_Retorno := TDM_Retorno.Create(nil);
  end;

  Result := FInstance;
end;

class function TRetornos.GetInstance: TRetornos;
begin
  Result := TRetornos.GetDefaultInstance;
end;

class destructor TRetornos.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Retorno) then
    FreeAndNil(FDM_Retorno);
end;

end.
