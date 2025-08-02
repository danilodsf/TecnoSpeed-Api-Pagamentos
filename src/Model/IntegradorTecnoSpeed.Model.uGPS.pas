unit IntegradorTecnoSpeed.Model.uGPS;

interface

type
  TGPS = class
  private
    FaccountHash: String;
    FrevenueCode: String;
    FmonetaryAdjustment: Currency;
    Fpayercpfcnpj: String;
    FtaxAmount: Currency;
    FpaymentDate: TDate;
    FreferencePeriod: TDate;
    FcontributorDocument: String;
    Famount: Currency;
    Ftag: String;
    Fdescription: String;
    FnominalAmount: Currency;
    FpaymentForm: String;
    FotherAmount: Currency;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property paymentForm: String read FpaymentForm write FpaymentForm;
    property revenueCode: String read FrevenueCode write FrevenueCode;
    property contributorDocument: String read FcontributorDocument write FcontributorDocument;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property amount: Currency read Famount write Famount;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property description: String read Fdescription write Fdescription;
    property referencePeriod: TDate read FreferencePeriod write FreferencePeriod;
    property taxAmount: Currency read FtaxAmount write FtaxAmount;
    property otherAmount: Currency read FotherAmount write FotherAmount;
    property monetaryAdjustment: Currency read FmonetaryAdjustment write FmonetaryAdjustment;
    property tag: String read Ftag write Ftag;
  end;

implementation


end.
