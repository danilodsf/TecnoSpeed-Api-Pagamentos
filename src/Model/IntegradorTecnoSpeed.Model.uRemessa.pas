unit IntegradorTecnoSpeed.Model.uRemessa;

interface

uses
  System.Classes;

type
  TRemessa = class
  private
    FdateEnd: TDate;
    Fpayments: TStrings;
    Fpayercpfcnpj: String;
    Flimit: Integer;
    Fcomplement: Integer;
    FdateStart: TDate;
    FuniqueId: String;
    Fpage: Integer;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property dateStart: TDate read FdateStart write FdateStart;
    property dateEnd: TDate read FdateEnd write FdateEnd;
    property page: Integer read Fpage write Fpage;
    property limit: Integer read Flimit write Flimit;
    property uniqueId: String read FuniqueId write FuniqueId;
    property payments: TStrings read Fpayments write Fpayments;
    property complement: Integer read Fcomplement write Fcomplement;
  end;

implementation


end.
