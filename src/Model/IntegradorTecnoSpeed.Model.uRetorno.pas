unit IntegradorTecnoSpeed.Model.uRetorno;

interface

type
  TRetorno = class
  private
    FdateEnd: TDate;
    Fretfile: String;
    Fpayercpfcnpj: String;
    Flimit: Integer;
    FdateStart: TDate;
    FuniqueId: String;
    Fpage: Integer;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property retfile: String read Fretfile write Fretfile;
    property dateStart: TDate read FdateStart write FdateStart;
    property dateEnd: TDate read FdateEnd write FdateEnd;
    property page: Integer read Fpage write Fpage;
    property limit: Integer read Flimit write Flimit;
    property uniqueId: String read FuniqueId write FuniqueId;
  end;

implementation

end.
