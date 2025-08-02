unit IntegradorTecnoSpeed.Controller.Bilhetagem;

interface

uses
  System.Classes,
  System.SysUtils,
  System.Generics.Collections,
  IntegradorTecnoSpeed.Services.Bilhetagem,
  FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uBilhetagem;

type
  TBilhetagens = class
  private
    class var FBilhetagem: TBilhetagem;
    class var FInstance: TBilhetagens;
    class var FMsgErro: String;
    class var FDM_Bilhetagem: TDM_Bilhetagem;
    class var FDts_Pagamento: TFDMemTable;
    class var FDts_Resposta: TFDMemTable;
    class var FDts_Pagadores: TFDMemTable;
    class var FJSONResult: String;
  protected
    class function GetDefaultInstance: TBilhetagens;
  public
    class property Bilhetagem: TBilhetagem read FBilhetagem write FBilhetagem;
    class property Dts_Pagamento: TFDMemTable read FDts_Pagamento write FDts_Pagamento;
    class property Dts_Resposta: TFDMemTable read FDts_Resposta write FDts_Resposta;
    class property Dts_Pagadores: TFDMemTable read FDts_Pagadores write FDts_Pagadores;
    class property MsgErro: String read FMsgErro write FMsgErro;
    class property JSONResult: String read FJSONResult write FJSONResult;
    class function Consultar(): Boolean;
    class function GetInstance: TBilhetagens;
    class destructor UnInitialize;
  end;

implementation

{ TBilhetagens }

class function TBilhetagens.Consultar: Boolean;
begin
  with FDM_Bilhetagem do
  begin
    Result := Consultar(Bilhetagem, FMsgErro);

    FJSONResult := JSONResult;
    if Result then
    begin
      FDts_Resposta := mtresponse;
      FDts_Pagamento := mtpayments;
      FDts_Pagadores := mtpayers;
    end;
  end;
end;

class function TBilhetagens.GetDefaultInstance: TBilhetagens;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TBilhetagens.Create;
    FDM_Bilhetagem := TDM_Bilhetagem.Create(nil);
  end;

  Result := FInstance;
end;

class function TBilhetagens.GetInstance: TBilhetagens;
begin
  Result := TBilhetagens.GetDefaultInstance;
end;

class destructor TBilhetagens.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
  if Assigned(FDM_Bilhetagem) then
    FreeAndNil(FDM_Bilhetagem);
end;

end.
