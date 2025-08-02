unit IntegradorTecnoSpeed.Controller.Comprovante;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Comprovante,
  FireDAC.Comp.Client, IntegradorTecnoSpeed.Model.uComprovante;

type
  TComprovantes = class
  private
    class var FComprovante: TComprovante;
    class var FInstance: TComprovantes;
    class var FMsgErro: String;
    class var FDM_Comprovante: TDM_Comprovante;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FDts_Data: TFDMemTable;
    class var FDts_Meta: TFDMemTable;
    class var FJSONResult: String;
    class var FArqComprovante: String;
    class function ValidarCamposObrigatoriosSolicitarComprovante(): Boolean;
    class function ValidarCamposObrigatoriosConsultarComprovante(): Boolean;
  protected
    class function GetDefaultInstance: TComprovantes;
  public
    class property Comprovante: TComprovante read FComprovante write FComprovante;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property Dts_Data: TFDMemTable read FDts_Data write FDts_Data;
    class property Dts_Meta: TFDMemTable read FDts_Meta write FDts_Meta;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class property ArqComprovante: String read FArqComprovante write FArqComprovante;
    class function SolicitarComprovante: Boolean;
    class function BaixarComprovante: Boolean;
    class function GetInstance: TComprovantes;
    class destructor UnInitialize;
  end;

implementation

{ TComprovantes }

class function TComprovantes.ValidarCamposObrigatoriosSolicitarComprovante(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Comprovante.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Comprovante.payments.Count = 0 then
  begin
    FMsgErro := 'É necessário preencher os uniqueIDs que serão cancelados.';
    Result := False;
    Exit;
  end;
end;

class function TComprovantes.ValidarCamposObrigatoriosConsultarComprovante(): Boolean;
begin
  Result := True;
  FMsgErro := '';

  if Comprovante.payercpfcnpj = '' then
  begin
    FMsgErro := 'É necessário informar o CPF ou CNPJ do pagador.';
    Result := False;
    Exit;
  end;

  if Comprovante.uniqueId = '' then
  begin
    FMsgErro := 'É necessário informar o uniqueID da Comprovante.';
    Result := False;
    Exit;
  end;
end;

class function TComprovantes.SolicitarComprovante: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosSolicitarComprovante then
  begin
    with FDM_Comprovante do
    begin
      Result := Solicitar(Comprovante, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TComprovantes.BaixarComprovante: Boolean;
begin
  Result := False;
  if ValidarCamposObrigatoriosConsultarComprovante then
  begin
    with FDM_Comprovante do
    begin
      Result := Consultar(Comprovante, FArqComprovante, FMsgErro);

      FJSONResult := JSONResult;
      if Result then
      begin
        FDts_Resposta := mtresponse;
        FDts_Pagamento := mtpayments;
      end;
    end;
  end;
end;

class function TComprovantes.GetDefaultInstance: TComprovantes;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TComprovantes.Create;
    FDM_Comprovante := TDM_Comprovante.Create(nil);
  end;

  Result := FInstance;
end;

class function TComprovantes.GetInstance: TComprovantes;
begin
  Result := TComprovantes.GetDefaultInstance;
end;

class destructor TComprovantes.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Comprovante) then
    FreeAndNil(FDM_Comprovante);
end;

end.
