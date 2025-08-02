unit IntegradorTecnoSpeed.Model.uPagador;

interface

type
  TPagador = class
  private
    Fname: String;
    Fstreet: String;
    Femail: String;
    Fstate: String;
    FaddressComplement: String;
    FaddressNumber: String;
    FcpfCnpj: String;
    Fzipcode: String;
    Fneighborhood: String;
    Fcity: String;
  public
    property name: String read Fname write Fname;
    property email: String read Femail write Femail;
    property cpfCnpj: String read FcpfCnpj write FcpfCnpj;
    property street: String read Fstreet write Fstreet;
    property neighborhood: String read Fneighborhood write Fneighborhood;
    property addressNumber: String read FaddressNumber write FaddressNumber;
    property addressComplement: String read FaddressComplement write FaddressComplement;
    property city: String read Fcity write Fcity;
    property state: String read Fstate write Fstate;
    property zipcode: String read Fzipcode write Fzipcode;
  end;

implementation

end.
