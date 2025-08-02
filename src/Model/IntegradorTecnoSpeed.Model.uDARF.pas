unit IntegradorTecnoSpeed.Model.uDARF;

interface

type
  TDARF = class
  private
    FaccountHash: String;
    FmovimentCode: String;
    FcontributorName: String;
    FrevenueCode: String;
    Fpayercpfcnpj: String;
    FpaymentDate: TDate;
    FreferencePeriod: TDate;
    FcontributorDocument: String;
    FreferenceNumber: String;
    FfineAmount: Currency;
    Ftag: String;
    FnominalAmount: Currency;
    Fdescription: String;
    FreportingPeriod: TDate;
    FotherAmount: Currency;
    FfeeAmount: Currency;
    FdueDate: TDate;
    FinterestAmount: Currency;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property revenueCode: String read FrevenueCode write FrevenueCode;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property contributorDocument: String read FcontributorDocument write FcontributorDocument;
    property description: String read Fdescription write Fdescription;
    property reportingPeriod: TDate read FreportingPeriod write FreportingPeriod;
    property referencePeriod: TDate read FreferencePeriod write FreferencePeriod;
    property referenceNumber: String read FreferenceNumber write FreferenceNumber;
    property interestAmount: Currency read FinterestAmount write FinterestAmount;
    property fineAmount: Currency read FfineAmount write FfineAmount;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property dueDate: TDate read FdueDate write FdueDate;
    property feeAmount: Currency read FfeeAmount write FfeeAmount;
    property otherAmount: Currency read FotherAmount write FotherAmount;
    property contributorName: String read FcontributorName write FcontributorName;
    property movimentCode: String read FmovimentCode write FmovimentCode;
    property tag: String read Ftag write Ftag;
  end;

implementation


end.
