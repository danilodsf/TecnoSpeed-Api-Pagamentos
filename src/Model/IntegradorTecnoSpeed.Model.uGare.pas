unit IntegradorTecnoSpeed.Model.uGare;

interface

type
  TGARE = class
  private
    FaccountHash: String;
    Finstallment: String;
    FrevenueCode: String;
    FhonoraryAmount: Currency;
    Fpayercpfcnpj: String;
    FpaymentDate: TDate;
    FreferencePeriod: TDate;
    FcontributorDocument: String;
    FfineAmount: Currency;
    Famount: Currency;
    Ftag: String;
    FnominalAmount: Currency;
    Fdescription: String;
    FincreaseAmount: Currency;
    FstateRegistration: String;
    FactiveDebit: String;
    FdueDate: TDate;
    FinterestAmount: Currency;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property revenueCode: String read FrevenueCode write FrevenueCode;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property dueDate: TDate read FdueDate write FdueDate;
    property amount: Currency read Famount write Famount;
    property description: String read Fdescription write Fdescription;
    property contributorDocument: String read FcontributorDocument write FcontributorDocument;
    property stateRegistration: String read FstateRegistration write FstateRegistration;
    property activeDebit: String read FactiveDebit write FactiveDebit;
    property referencePeriod: TDate read FreferencePeriod write FreferencePeriod;
    property installment: String read Finstallment write Finstallment;
    property interestAmount: Currency read FinterestAmount write FinterestAmount;
    property fineAmount: Currency read FfineAmount write FfineAmount;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property increaseAmount: Currency read FincreaseAmount write FincreaseAmount;
    property honoraryAmount: Currency read FhonoraryAmount write FhonoraryAmount;
    property tag: String read Ftag write Ftag;
  end;

implementation


end.
