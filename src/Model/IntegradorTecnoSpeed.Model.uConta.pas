unit IntegradorTecnoSpeed.Model.uConta;

interface

type
  TConta = class
  private
    FaccountHash: String;
    Fagency: String;
    FconvenioAgency: Integer;
    FaccountPayment: Boolean;
    FaccountNumberDigit: String;
    Fpayercpfcnpj: String;
    FaccountNumber: String;
    FremessaSequential: Integer;
    FaccountType: Integer;
    FconvenioNumber: String;
    FaccountDac: String;
    FagencyDigit: String;
    FbankCode: String;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property accountHash: String read FaccountHash write FaccountHash;
    property bankCode: String read FbankCode write FbankCode;
    property agency: String read Fagency write Fagency;
    property agencyDigit: String read FagencyDigit write FagencyDigit;
    property accountNumber: String read FaccountNumber write FaccountNumber;
    property accountNumberDigit: String read FaccountNumberDigit write FaccountNumberDigit;
    property accountDac: String read FaccountDac write FaccountDac;
    property accountType: Integer read FaccountType write FaccountType;
    property accountPayment: Boolean read FaccountPayment write FaccountPayment;
    property convenioAgency: Integer read FconvenioAgency write FconvenioAgency;
    property convenioNumber: String read FconvenioNumber write FconvenioNumber;
    property remessaSequential: Integer read FremessaSequential write FremessaSequential;
  end;

implementation

end.
