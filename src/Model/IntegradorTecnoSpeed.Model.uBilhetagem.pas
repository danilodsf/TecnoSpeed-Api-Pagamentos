unit IntegradorTecnoSpeed.Model.uBilhetagem;

interface

type
  TBilhetagem = class
  private
    Flimit: Integer;
    Fdata_final: TDate;
    Fdata_inicial: TDate;
    Fpage: Integer;
  public
    property data_inicial: TDate read Fdata_inicial write Fdata_inicial;
    property data_final: TDate read Fdata_final write Fdata_final;
    property limit: Integer read Flimit write Flimit;
    property page: Integer read Fpage write Fpage;
  end;

implementation

end.
