unit IntegradorTecnoSpeed.Model.uWebhook;

interface

uses
  System.Classes;

type
  TWebhook = class
  private
    Femail: String;
    Fmobile: String;
    Fpayercpfcnpj: String;
    F_type: String;
    Fhappen: TStrings;
    Fcc: String;
    Fheader_pass: String;
    FuniqueId: String;
    Furl: String;
    Fheader_user: String;
  public
    property payercpfcnpj: String read Fpayercpfcnpj write Fpayercpfcnpj;
    property uniqueId: String read FuniqueId write FuniqueId;
    property _type: String read F_type write F_type;
    property email: String read Femail write Femail;
    property cc: String read Fcc write Fcc;
    property header_user: String read Fheader_user write Fheader_user;
    property header_pass: String read Fheader_pass write Fheader_pass;
    property url: String read Furl write Furl;
    property mobile: String read Fmobile write Fmobile;
    property happen: TStrings read Fhappen write Fhappen;
  end;

implementation


end.
