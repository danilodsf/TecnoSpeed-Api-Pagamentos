unit IntegradorTecnoSpeed.Model.uSalario;

interface

uses
  IntegradorTecnoSpeed.Model.uBeneficiario;

type
  TSalario = class
  private
    FaccountHash: String;
    FmovimentCode: String;
    FdiscountAmount: Currency;
    FBeneficiario: TBeneficiario;
    FtransferOptions: Integer;
    FtransmissionParam: Integer;
    Fpayercpfcnpj: String;
    FcompromiseType: Integer;
    FpaymentDate: TDate;
    FcomplementaryCode: String;
    FfineAmount: Currency;
    Famount: Currency;
    Ftag: String;
    FrebateAmount: Currency;
    Fdescription: String;
    FpaymentForm: String;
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
    property rebateAmount: Currency read FrebateAmount write FrebateAmount;
    property interestAmount: Currency read FinterestAmount write FinterestAmount;
    property discountAmount: Currency read FdiscountAmount write FdiscountAmount;
    property fineAmount: Currency read FfineAmount write FfineAmount;
    property movimentCode: String read FmovimentCode write FmovimentCode;
    property complementaryCode: String read FcomplementaryCode write FcomplementaryCode;
    property compromiseType: Integer read FcompromiseType write FcompromiseType;
    property transmissionParam: Integer read FtransmissionParam write FtransmissionParam;
    property transferOptions: Integer read FtransferOptions write FtransferOptions;
    property tag: String read Ftag write Ftag;
    property Beneficiario: TBeneficiario read FBeneficiario write FBeneficiario;

    constructor Create;
    destructor Destroy; override;
  end;

implementation


{ TSalario }

constructor TSalario.Create;
begin
  FBeneficiario := TBeneficiario.Create;
end;

destructor TSalario.Destroy;
begin
  FBeneficiario.Free;
  inherited;
end;

end.
