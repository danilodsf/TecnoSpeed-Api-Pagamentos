unit IntegradorTecnoSpeed.Controller.Pagamento;

interface

uses
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Pagamentos,
  IntegradorTecnoSpeed.Controller.Pagamento.Titulo,
  IntegradorTecnoSpeed.Controller.Pagamento.Transferencia,
  IntegradorTecnoSpeed.Controller.Pagamento.Salarios,
  IntegradorTecnoSpeed.Controller.Pagamento.GARE,
  IntegradorTecnoSpeed.Controller.Pagamento.IPVA,
  IntegradorTecnoSpeed.Controller.Pagamento.DPVAT,
  IntegradorTecnoSpeed.Controller.Pagamento.DARF,
  IntegradorTecnoSpeed.Controller.Pagamento.GPS,
  IntegradorTecnoSpeed.Controller.Pagamento.FGTS,
  IntegradorTecnoSpeed.Controller.Pagamento.Diversos,
  FireDAC.Comp.Client;

type
  TPagamentos = class
  private
    class var Fpayercpfcnpj: String;
    class var FuniqueId: String;

    class var FInstance: TPagamentos;
    class var FTitulo: TPagamentosTitulo;
    class var FTransferencia: TPagamentosTransferencia;
    class var FSalario: TPagamentosSalario;
    class var FGARE: TPagamentosGARE;
    class var FIPVA: TPagamentosIPVA;
    class var FDPVAT: TPagamentosDPVAT;
    class var FDARF: TPagamentosDARF;
    class var FGPS: TPagamentosGPS;
    class var FFGTS: TPagamentosFGTS;
    class var FDiversos: TPagamentosDiversos;
    class var FMsgErro: String;
    class var FDM_Pagamento: TDM_Pagamentos;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Beneficiario: TFDMemTable;
    class var FDts_Ocorrencias: TFDMemTable;
    class var FDts_Tag: TFDMemTable;
    class var FJSONResult: String;
  protected
    class function GetDefaultInstance: TPagamentos;
  public
    class property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    class property uniqueId: String read FuniqueId write FuniqueId;
    class property Titulo: TPagamentosTitulo read FTitulo write FTitulo;
    class property Transferencia: TPagamentosTransferencia read FTransferencia write FTransferencia;
    class property Salario: TPagamentosSalario read FSalario write FSalario;
    class property GARE: TPagamentosGARE read FGARE write FGARE;
    class property IPVA: TPagamentosIPVA read FIPVA write FIPVA;
    class property DPVAT: TPagamentosDPVAT read FDPVAT write FDPVAT;
    class property DARF: TPagamentosDARF read FDARF write FDARF;
    class property GPS: TPagamentosGPS read FGPS write FGPS;
    class property FGTS: TPagamentosFGTS read FFGTS write FFGTS;
    class property Diversos: TPagamentosDiversos read FDiversos write FDiversos;

    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Beneficiario: TFDMemTable read FDts_Beneficiario write FDts_Beneficiario;
    class property Dts_Ocorrencia: TFDMemTable read FDts_Ocorrencias write FDts_Ocorrencias;
    class property Dts_Tag: TFDMemTable read FDts_Tag write FDts_Tag;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Consultar(): Boolean;
    class function ConsultarLote(): Boolean;
    class function Excluir(): Boolean;
    class function GetInstance: TPagamentos;
    class destructor UnInitialize;
  end;

implementation

{ TPagador }

class function TPagamentos.Consultar(): Boolean;
begin
  FMsgErro := '';
  with FDM_Pagamento do
  begin
    Result := Consultar(uniqueId, Fpayercpfcnpj, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Pagamento := mtResponse;
      FDts_Beneficiario := mtbeneficiary;
      FDts_Ocorrencias := mtoccurrences;
      FDts_Tag := mttags;
    end;
  end;
end;

class function TPagamentos.ConsultarLote(): Boolean;
begin
  FMsgErro := '';
  with FDM_Pagamento do
  begin
    Result := ConsultarLote(uniqueId, Fpayercpfcnpj, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Pagamento := mtResponse;
      FDts_Beneficiario := mtbeneficiary;
      FDts_Ocorrencias := mtoccurrences;
      FDts_Tag := mttags;
    end;
  end;
end;

class function TPagamentos.Excluir(): Boolean;
begin
  FMsgErro := '';
  with FDM_Pagamento do
  begin
    Result := Excluir(uniqueId, Fpayercpfcnpj, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Pagamento := mtResponse;
      FDts_Beneficiario := mtbeneficiary;
      FDts_Ocorrencias := mtoccurrences;
      FDts_Tag := mttags;
    end;
  end;
end;

class function TPagamentos.GetDefaultInstance: TPagamentos;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TPagamentos.Create;
    FDM_Pagamento := TDM_Pagamentos.Create(nil);
    Titulo := TPagamentosTitulo.GetInstance;
    Transferencia := TPagamentosTransferencia.GetInstance;
    Salario := TPagamentosSalario.GetInstance;
    GARE := TPagamentosGARE.GetInstance;
    IPVA := TPagamentosIPVA.GetInstance;
    DPVAT := TPagamentosDPVAT.GetInstance;
    DARF := TPagamentosDARF.GetInstance;
    GPS := TPagamentosGPS.GetInstance;
    FGTS := TPagamentosFGTS.GetInstance;
    Diversos := TPagamentosDiversos.GetInstance;
  end;

  Result := FInstance;
end;

class function TPagamentos.GetInstance: TPagamentos;
begin
  Result := TPagamentos.GetDefaultInstance;
end;

class destructor TPagamentos.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Pagamento) then
    FreeAndNil(FDM_Pagamento);
end;

end.
