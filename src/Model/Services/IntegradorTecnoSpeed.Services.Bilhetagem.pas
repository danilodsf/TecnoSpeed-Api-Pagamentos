unit IntegradorTecnoSpeed.Services.Bilhetagem;

interface

uses
  DataSet.Serialize,
  DataSet.Serialize.Config,
  IntegradorTecnoSpeed.Config,
  RestRequest4D,
  System.JSON,
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  IntegradorTecnoSpeed.Model.uBilhetagem, DataSet.Serialize.Adapter.RestRequest4D;

type
  TDM_Bilhetagem = class(TDataModule)
    mterrors: TFDMemTable;
    mterrorsid: TIntegerField;
    mterrorsid2: TIntegerField;
    mterrorsmessage: TStringField;
    mterrorsinternalCode: TIntegerField;
    dsResponse: TDataSource;
    mtpayments: TFDMemTable;
    IntegerField1: TIntegerField;
    mtpaymentsid2: TIntegerField;
    mtpaymentsuniqueId: TStringField;
    mtpaymentsaccountHash: TStringField;
    mtresponse: TFDMemTable;
    mtresponseid: TIntegerField;
    mtresponseuniqueId: TStringField;
    mtresponsestatus: TStringField;
    dspayments: TDataSource;
    mtresponsecode: TIntegerField;
    mtresponsemessage: TStringField;
    mtresponseid2: TIntegerField;
    mtresponsecreatedAt: TStringField;
    mtresponseupdatedAt: TStringField;
    mtresponsecnpjsh: TStringField;
    mtresponsetotalPayments: TIntegerField;
    mtresponsetotalVan: TIntegerField;
    mtresponsepage: TIntegerField;
    mtresponsetotalPages: TIntegerField;
    mtresponsetotalRecords: TIntegerField;
    mtpayers: TFDMemTable;
    IntegerField6: TIntegerField;
    IntegerField7: TIntegerField;
    dspayers: TDataSource;
    mtpayersqtdePayments: TIntegerField;
    mtpayersqtdeVan: TIntegerField;
    mtpayerscpfCnpj: TStringField;
    mtpaymentscreatedAt: TStringField;
    procedure DataModuleCreate(Sender: TObject);
  private
    FConfig: TConfig;
    FBaseURL: String;
    FCNPJSH: String;
    FTokenSH: String;
    FCNPJCedente: String;
    FJSONResult: String;
    procedure CloseDataSets;
  public
    property JSONResult: String read FJSONResult write FJSONResult;
    function Consultar(Bilhetagem: TBilhetagem; var MsgErro: String): Boolean;
  end;

var
  DM_Bilhetagem: TDM_Bilhetagem;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}
{$R *.dfm}

procedure TDM_Bilhetagem.CloseDataSets;
begin
  mtresponse.Close;
  mtpayers.Close;
  mtpayments.Close;
  mterrors.Close;

  FJSONResult := '';
end;

procedure TDM_Bilhetagem.DataModuleCreate(Sender: TObject);
begin
  TDataSetSerializeConfig.GetInstance.CaseNameDefinition := cndLower;

  FConfig := TConfig.GetInstance;
  FBaseURL := FConfig.BaseURL;
  FCNPJSH := FConfig.CNPJSH;
  FTokenSH := FConfig.TokenSH;
  FCNPJCedente := FConfig.CNPJCedente;
end;

function TDM_Bilhetagem.Consultar(Bilhetagem: TBilhetagem; var MsgErro: String): Boolean;
var
  LResponse: IResponse;
  LRequest: IRequest;
begin
  Result := False;
  CloseDataSets;
  MsgErro := '';

  try
    LRequest := TRequest.New.BaseURL(FBaseURL);

    if Bilhetagem.data_inicial > 0 then
      LRequest.AddParam('data_inicial', FormatDateTime('yyyy-mm-dd', Bilhetagem.data_inicial));

    if Bilhetagem.data_final > 0 then
      LRequest.AddParam('data_final', FormatDateTime('yyyy-mm-dd', Bilhetagem.data_final));

    if Bilhetagem.page > 0 then
      LRequest.AddParam('page', Bilhetagem.page.ToString);

    if Bilhetagem.limit > 0 then
      LRequest.AddParam('limit', Bilhetagem.limit.ToString);

    LResponse := LRequest.Resource('report').AddHeader('cnpjsh', FCNPJSH)
      .AddHeader('tokensh', FTokenSH).Adapters(TDataSetSerializeAdapter.New(mtresponse))
      .ContentType('application/json').Get;

    Result := (LResponse.StatusCode = 200);
    FJSONResult := LResponse.Content;

    if not Result then
    begin
      if not mterrors.IsEmpty then
      begin
        mterrors.First;
        while not mterrors.Eof do
        begin
          MsgErro := MsgErro + mterrorsmessage.AsString + #13#10;
          mterrors.Next;
        end;
      end
      else if mtresponsemessage.AsString <> '' then
        MsgErro := mtresponsemessage.AsString
    end;
  except
    on E: Exception do
      MsgErro := E.Message;
  end;
end;

end.
