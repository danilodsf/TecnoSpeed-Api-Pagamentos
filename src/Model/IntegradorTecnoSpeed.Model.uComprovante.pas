unit IntegradorTecnoSpeed.Model.uComprovante;

interface

uses
  System.Classes;

type
  TComprovante = class
  private
    Fpayments: TStrings;
    Fpayercpfcnpj: String;
    FuniqueId: String;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property payments: TStrings read Fpayments write Fpayments;
    property uniqueId: String read FuniqueId write FuniqueId;
  end;

implementation


end.
