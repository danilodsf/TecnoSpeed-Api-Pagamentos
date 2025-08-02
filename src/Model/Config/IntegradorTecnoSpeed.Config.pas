unit IntegradorTecnoSpeed.Config;

interface

uses System.SysUtils, IniFiles;

type
  TConfig = class
  private
    class var FBaseURL: string;
    class var FAppDir: string;
    class var FAmbiente: Integer;
    class var FCNPJSH: String;
    class var FTokenSH: String;
    class var FCNPJCedente: String;
    class var FInstance: TConfig;
  protected
    class function GetDefaultInstance: TConfig;
  public
    class property BaseURL: String read FBaseURL write FBaseURL;
    class property AppDir: string read FAppDir write FAppDir;
    class property Ambiente: Integer read FAmbiente write FAmbiente;
    class property CNPJSH: String read FCNPJSH write FCNPJSH;
    class property TokenSH: String read FTokenSH write FTokenSH;
    class property CNPJCedente: String read FCNPJCedente write FCNPJCedente;
    class function GetInstance: TConfig;
    class destructor UnInitialize;
  end;

implementation

{ TConfig }

class function TConfig.GetDefaultInstance: TConfig;
var
  INI: TIniFile;
  IniName: String;
begin
  if not Assigned(FInstance) then
  begin
    FInstance := TConfig.Create;
    FAppDir := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));

    IniName := FAppDir + 'config.ini';
    INI := TIniFile.Create(IniName);
    try
      FAmbiente := INI.ReadInteger('APIPagamentos', 'AMBIENTE', 0);
      FCNPJSH := INI.ReadString('APIPagamentos', 'CNPJSH', '');
      FTokenSH := INI.ReadString('APIPagamentos', 'TOKENSH', '');
      FCNPJCedente := INI.ReadString('APIPagamentos', 'CNPJCEDENTE', '');
    finally
      INI.Free;
    end;

    if FAmbiente = 0 then
      FBaseURL := 'https://staging.pagamentobancario.com.br/api/v1/'
    else
      FBaseURL := 'https://api.pagamentobancario.com.br/api/v1/';
  end;
  Result := FInstance;
end;

class function TConfig.GetInstance: TConfig;
begin
  Result := TConfig.GetDefaultInstance;
end;

class destructor TConfig.UnInitialize;
begin
  if Assigned(FInstance) then
    FreeAndNil(FInstance);
end;

end.
