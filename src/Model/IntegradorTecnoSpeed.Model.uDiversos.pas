unit IntegradorTecnoSpeed.Model.uDiversos;

interface

uses
  IntegradorTecnoSpeed.Model.uBeneficiario;

type
  TDiversos = class
  private
    FaccountHash: String;
    FregistrationComplement: Integer;
    FispbCode: String;
    FpixType: String;
    FmovimentCode: String;
    FdiscountAmount: Currency;
    FBeneficiario: TBeneficiario;
    FtransmissionParam: Integer;
    FpixUrl: String;
    FpixTxid: String;
    Fpayercpfcnpj: String;
    FcompromiseType: Integer;
    FpaymentDate: TDate;
    FpixKey: String;
    FcomplementaryCode: String;
    FfineAmount: Currency;
    Famount: Currency;
    Ftag: String;
    FrebateAmount: Currency;
    Fdescription: String;
    FpaymentForm: String;
    FdueDate: TDate;
    FinterestAmount: Currency;
    FpaymentType: String;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property description: String read Fdescription write Fdescription;
    property paymentForm: String read FpaymentForm write FpaymentForm;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property paymentType: String read FpaymentType write FpaymentType;
    property dueDate: TDate read FdueDate write FdueDate;
    property amount: Currency read Famount write Famount;
    property rebateAmount: Currency read FrebateAmount write FrebateAmount;
    property interestAmount: Currency read FinterestAmount write FinterestAmount;
    property discountAmount: Currency read FdiscountAmount write FdiscountAmount;
    property fineAmount: Currency read FfineAmount write FfineAmount;
    property movimentCode: String read FmovimentCode write FmovimentCode;
    property complementaryCode: String read FcomplementaryCode write FcomplementaryCode;
    property compromiseType: Integer read FcompromiseType write FcompromiseType;
    property transmissionParam: Integer read FtransmissionParam write FtransmissionParam;
    property pixType: String read FpixType write FpixType;
    property pixKey: String read FpixKey write FpixKey;
    property ispbCode: String read FispbCode write FispbCode;
    property registrationComplement: Integer read FregistrationComplement
      write FregistrationComplement;
    property pixUrl: String read FpixUrl write FpixUrl;
    property pixTxid: String read FpixTxid write FpixTxid;
    property Beneficiario: TBeneficiario read FBeneficiario write FBeneficiario;
    property tag: String read Ftag write Ftag;

    constructor Create;
    destructor Destroy; override;
  end;

implementation

{ TDiversos }

constructor TDiversos.Create;
begin
  FBeneficiario := TBeneficiario.Create;
end;

destructor TDiversos.Destroy;
begin
  FBeneficiario.Free;
  inherited;
end;

end.
