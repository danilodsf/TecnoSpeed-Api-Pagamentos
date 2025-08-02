unit IntegradorTecnoSpeed.Model.uTransferencia;

interface

uses
  IntegradorTecnoSpeed.Model.uBeneficiario;

type
  TTransferencia = class
  private
    FaccountHash: String;
    FmovimentCode: String;
    FdiscountAmount: Currency;
    FBeneficiario: TBeneficiario;
    FtransmissionParam: Integer;
    Fcompensation: Integer;
    Fpayercpfcnpj: String;
    FcompromiseType: Integer;
    FpaymentDate: TDate;
    FcomplementaryCode: String;
    FinstallmentForm: Integer;
    FfineAmount: Currency;
    Famount: Currency;
    Ftag: String;
    FrebateAmount: Currency;
    FnominalAmount: Currency;
    Fdescription: String;
    FpaymentForm: String;
    FperiodicDueDate: Integer;
    FdueDate: TDate;
    FinterestAmount: Currency;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property description: String read Fdescription write Fdescription;
    property paymentForm: String read FpaymentForm write FpaymentForm;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property dueDate: TDate read FdueDate write FdueDate;
    property amount: Currency read Famount write Famount;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property rebateAmount: Currency read FrebateAmount write FrebateAmount;
    property interestAmount: Currency read FinterestAmount write FinterestAmount;
    property discountAmount: Currency read FdiscountAmount write FdiscountAmount;
    property fineAmount: Currency read FfineAmount write FfineAmount;
    property compensation: Integer read Fcompensation write Fcompensation;
    property movimentCode: String read FmovimentCode write FmovimentCode;
    property complementaryCode: String read FcomplementaryCode write FcomplementaryCode;
    property installmentForm: Integer read FinstallmentForm write FinstallmentForm;
    property periodicDueDate: Integer read FperiodicDueDate write FperiodicDueDate;
    property compromiseType: Integer read FcompromiseType write FcompromiseType;
    property transmissionParam: Integer read FtransmissionParam write FtransmissionParam;
    property tag: String read Ftag write Ftag;
    property Beneficiario: TBeneficiario read FBeneficiario write FBeneficiario;

    constructor Create;
    destructor Destroy; override;
  end;

implementation


{ TTransferencia }

constructor TTransferencia.Create;
begin
  FBeneficiario := TBeneficiario.Create;
end;

destructor TTransferencia.Destroy;
begin
  FBeneficiario.Free;
  inherited;
end;

end.
