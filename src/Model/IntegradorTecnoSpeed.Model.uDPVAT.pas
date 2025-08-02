unit IntegradorTecnoSpeed.Model.uDPVAT;

interface

type
  TDPVAT = class
  private
    FaccountHash: String;
    FmunicipalCode: String;
    FdiscountAmount: Currency;
    FcontributorName: String;
    FvehicleRenavam: String;
    FrevenueCode: String;
    Fpayercpfcnpj: String;
    Fstate: String;
    FpaymentDate: TDate;
    FpaymentOption: Integer;
    FcontributorDocument: String;
    FvehiclePlates: String;
    Famount: Currency;
    Ftag: String;
    FcalculationYear: String;
    FnominalAmount: Currency;
    Fdescription: String;
    FCRVLWithdrawalOption: Integer;
    Fcity: String;
    FdueDate: TDate;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property revenueCode: String read FrevenueCode write FrevenueCode;
    property paymentDate: TDate read FpaymentDate write FpaymentDate;
    property description: String read Fdescription write Fdescription;
    property contributorDocument: String read FcontributorDocument write FcontributorDocument;
    property nominalAmount: Currency read FnominalAmount write FnominalAmount;
    property contributorName: String read FcontributorName write FcontributorName;
    property calculationYear: String read FcalculationYear write FcalculationYear;
    property amount: Currency read Famount write Famount;
    property dueDate: TDate read FdueDate write FdueDate;
    property municipalCode: String read FmunicipalCode write FmunicipalCode;
    property discountAmount: Currency read FdiscountAmount write FdiscountAmount;
    property city: String read Fcity write Fcity;
    property state: String read Fstate write Fstate;
    property vehiclePlates: String read FvehiclePlates write FvehiclePlates;
    property paymentOption: Integer read FpaymentOption write FpaymentOption;
    property vehicleRenavam: String read FvehicleRenavam write FvehicleRenavam;
    property CRVLWithdrawalOption: Integer read FCRVLWithdrawalOption write FCRVLWithdrawalOption;
    property tag: String read Ftag write Ftag;
  end;

implementation


end.
