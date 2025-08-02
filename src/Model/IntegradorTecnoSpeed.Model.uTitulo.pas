unit IntegradorTecnoSpeed.Model.uTitulo;

interface

uses
  IntegradorTecnoSpeed.Model.uBeneficiario;

type
  TTitulo = class
  private
    FaccountHash: String;
    FmovimentCode: String;
    FdiscountAmount: Currency;
    FBeneficiario: TBeneficiario;
    FtransmissionParam: Integer;
    FavalistaCpfCnpj: String;
    Fpayercpfcnpj: String;
    FcompromiseType: Integer;
    FpaymentDate: TDate;
    Fbarcode: String;
    Famount: Currency;
    Ftag: String;
    FnominalAmount: Currency;
    Fdescription: String;
    FpaymentForm: String;
    FavalistaName: String;
    FfeeAmount: Currency;
    FdueDate: TDate;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property paymentForm: String read FpaymentForm write FpaymentForm;
    property description: String read Fdescription write Fdescription;
    property barcode: String read Fbarcode write Fbarcode;
    property dueDate: TDate read FdueDate write FdueDate;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property discountAmount: Currency read FdiscountAmount write FdiscountAmount;
    property feeAmount: Currency read FfeeAmount write FfeeAmount;
    property amount: Currency read Famount write Famount;
    property movimentCode: String read FmovimentCode write FmovimentCode;
    property avalistaName: String read FavalistaName write FavalistaName;
    property avalistaCpfCnpj: String read FavalistaCpfCnpj write FavalistaCpfCnpj;
    property compromiseType: Integer read FcompromiseType write FcompromiseType;
    property transmissionParam: Integer read FtransmissionParam write FtransmissionParam;
    property tag: String read Ftag write Ftag;
    property Beneficiario: TBeneficiario read FBeneficiario write FBeneficiario;

    constructor Create;
    destructor Destroy; override;
  end;

implementation


{ TTitulo }

constructor TTitulo.Create;
begin
  FBeneficiario := TBeneficiario.Create;
end;

destructor TTitulo.Destroy;
begin
  FBeneficiario.Free;
  inherited;
end;

end.
