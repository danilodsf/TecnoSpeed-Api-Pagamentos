unit IntegradorTecnoSpeed.Model.uFGTS;

interface

type
  TFGTS = class
  private
    FaccountHash: String;
    FcontributorName: String;
    FrevenueCode: String;
    Fpayercpfcnpj: String;
    FpaymentDate: TDate;
    FcontributorDocument: String;
    Fbarcode: String;
    Famount: Currency;
    Ftag: String;
    Fdescription: String;
    FpaymentForm: String;
    FsealSocialConnectivityDigit: Currency;
    FdueDate: TDate;
    FsealSocialConnectivity: Currency;
    FfgtsIdentifier: String;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property paymentForm: String read FpaymentForm write FpaymentForm;
    property description: String read Fdescription write Fdescription;
    property barcode: String read Fbarcode write Fbarcode;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property dueDate: TDate read FdueDate write FdueDate;
    property amount: Currency read Famount write Famount;
    property contributorDocument: String read FcontributorDocument write FcontributorDocument;
    property contributorName: String read FcontributorName write FcontributorName;
    property revenueCode: String read FrevenueCode write FrevenueCode;
    property fgtsIdentifier: String read FfgtsIdentifier write FfgtsIdentifier;
    property sealSocialConnectivity: Currency read FsealSocialConnectivity write FsealSocialConnectivity;
    property sealSocialConnectivityDigit: Currency read FsealSocialConnectivityDigit write FsealSocialConnectivityDigit;
    property tag: String read Ftag write Ftag;
  end;

implementation


end.
