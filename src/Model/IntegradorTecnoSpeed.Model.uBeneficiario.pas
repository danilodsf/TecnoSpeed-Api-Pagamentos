unit IntegradorTecnoSpeed.Model.uBeneficiario;

interface

type
  TBeneficiario = class
  private
    Fagency: String;
    Fname: String;
    FtransferOptions: Integer;
    Fstreet: String;
    FaccountNumberDigit: String;
    Fstate: String;
    FaddressComplement: String;
    FaddressNumber: String;
    FaccountOperation: String;
    FaccountNumber: String;
    FcpfCnpj: String;
    Fzipcode: String;
    FaccountType: Integer;
    Fneighborhood: String;
    Fcity: String;
    FaccountDac: String;
    FagencyDigit: String;
    FbankCode: String;
  public
    property name: String read Fname write Fname;
    property cpfCnpj: String read FcpfCnpj write FcpfCnpj;
    property bankCode: String read FbankCode write FbankCode;
    property agency: String read Fagency write Fagency;
    property agencyDigit: String read FagencyDigit write FagencyDigit;
    property accountNumber: String read FaccountNumber write FaccountNumber;
    property street: String read Fstreet write Fstreet;
    property accountNumberDigit: String read FaccountNumberDigit write FaccountNumberDigit;
    property accountDac: String read FaccountDac write FaccountDac;
    property neighborhood: String read Fneighborhood write Fneighborhood;
    property addressNumber: String read FaddressNumber write FaddressNumber;
    property addressComplement: String read FaddressComplement write FaddressComplement;
    property city: String read Fcity write Fcity;
    property state: String read Fstate write Fstate;
    property zipcode: String read Fzipcode write Fzipcode;
    property accountOperation: String read FaccountOperation write FaccountOperation;
    property accountType: Integer read FaccountType write FaccountType;
    property transferOptions: Integer read FtransferOptions write FtransferOptions;
  end;

implementation


end.
