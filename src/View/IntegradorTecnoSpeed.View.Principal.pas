unit IntegradorTecnoSpeed.View.Principal;

interface

uses
  Winapi.Windows,
  Winapi.Messages,
  System.SysUtils,
  System.Variants,
  System.Classes,
  Vcl.Graphics,
  Vcl.Controls,
  Vcl.Forms,
  Vcl.Dialogs,
  Vcl.ComCtrls,
  Vcl.StdCtrls,
  IniFiles,
  Vcl.ExtCtrls,
  StrUtils,
  Data.DB,
  Vcl.Grids,
  Vcl.DBGrids,
  FireDAC.Stan.Intf,
  FireDAC.Stan.Option,
  FireDAC.Stan.Param,
  FireDAC.Stan.Error,
  FireDAC.DatS,
  FireDAC.Phys.Intf,
  FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet,
  FireDAC.Comp.Client,
  Vcl.Buttons,
  IntegradorTecnoSpeed.Controller;

type
  TFormPrincipal = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    Label3: TLabel;
    Label2: TLabel;
    Label1: TLabel;
    edtTOKENSH: TEdit;
    edtCNPJSH: TEdit;
    edtCNPJCEDENTE: TEdit;
    rgAmbiente: TRadioGroup;
    TabSheet2: TTabSheet;
    Panel1: TPanel;
    rgmetodoPagador: TRadioGroup;
    GroupBox1: TGroupBox;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    edtPagadorNome: TEdit;
    edtPagadorEmail: TEdit;
    edtPagadorCPFCNPJ: TEdit;
    edtPagadorLogradouro: TEdit;
    edtPagadorBairro: TEdit;
    edtPagadorNumeroLogradouro: TEdit;
    edtPagadorComplementoLogradouro: TEdit;
    edtPagadorCidade: TEdit;
    cboPagadorEstado: TComboBox;
    edtPagadorCEP: TEdit;
    btnCadastrarAlterarPagador: TButton;
    Panel2: TPanel;
    Panel3: TPanel;
    Button1: TButton;
    Label14: TLabel;
    edtConsultarPagador: TEdit;
    Panel4: TPanel;
    dsPagador: TDataSource;
    Panel6: TPanel;
    grdPagador: TDBGrid;
    Panel7: TPanel;
    Label16: TLabel;
    MemoResultPagador: TMemo;
    TabSheet3: TTabSheet;
    Panel9: TPanel;
    rgmetodoContas: TRadioGroup;
    GroupBox2: TGroupBox;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    edtContasAgencia: TEdit;
    edtContasCNPJPagador: TEdit;
    edtContasConta: TEdit;
    edtContasDAC: TEdit;
    edtContasOperacaoConta: TEdit;
    edtContasConvenioAgencia: TEdit;
    edtContasNroSequencialRemessa: TEdit;
    btnCadastrarAlterarConta: TButton;
    cboContasBanco: TComboBox;
    Label27: TLabel;
    edtContasAgenciaDigito: TEdit;
    edtContasContaDigito: TEdit;
    Label28: TLabel;
    rgContasContaPagamento: TRadioGroup;
    edtContasNumeroConvenio: TEdit;
    Panel10: TPanel;
    Panel11: TPanel;
    Label29: TLabel;
    Button2: TButton;
    edtConsultarConta: TEdit;
    Panel12: TPanel;
    MemoResultContas: TMemo;
    Panel14: TPanel;
    DBGrid1: TDBGrid;
    Panel15: TPanel;
    Label31: TLabel;
    lblContasAccountHash: TLabel;
    edtContasAccountHash: TEdit;
    dsContas: TDataSource;
    TabSheet4: TTabSheet;
    PageControl2: TPageControl;
    TabSheet5: TTabSheet;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    TabSheet8: TTabSheet;
    TabSheet9: TTabSheet;
    TabSheet10: TTabSheet;
    TabSheet11: TTabSheet;
    TabSheet12: TTabSheet;
    TabSheet13: TTabSheet;
    TabSheet14: TTabSheet;
    Panel5: TPanel;
    rgMetodoPagamentos: TRadioGroup;
    GroupBox3: TGroupBox;
    Label15: TLabel;
    edtPagamentosCNPJPagador: TEdit;
    Label30: TLabel;
    edtPagamentosUniqueID: TEdit;
    btnConsultarExcluirPagamento: TButton;
    Panel8: TPanel;
    Panel16: TPanel;
    MemoResultPagamentos: TMemo;
    Panel17: TPanel;
    DBGrid2: TDBGrid;
    Panel18: TPanel;
    Label33: TLabel;
    dsPagamentosTituloPagamento: TDataSource;
    TabSheet15: TTabSheet;
    Label32: TLabel;
    Panel13: TPanel;
    Label34: TLabel;
    DBGrid3: TDBGrid;
    Panel19: TPanel;
    Label35: TLabel;
    DBGrid4: TDBGrid;
    dsPagamentosGeralBeneficiario: TDataSource;
    dsPagamentosGeralOcorrencias: TDataSource;
    Panel20: TPanel;
    GroupBox4: TGroupBox;
    ScrollBox1: TScrollBox;
    Label36: TLabel;
    Label37: TLabel;
    Label38: TLabel;
    Label39: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label48: TLabel;
    edtPagamentosTituloDescricaoPgto: TEdit;
    edtPagamentosTituloCNPJPagador: TEdit;
    edtPagamentosTituloBarrasPgto: TEdit;
    cboPagamentosTituloFormaPgto: TComboBox;
    edtPagamentosTituloAccountHash: TEdit;
    edtPagamentosTituloVencimento: TDateTimePicker;
    Label46: TLabel;
    edtPagamentosTituloPagamento: TDateTimePicker;
    edtPagamentosTituloValorNominal: TEdit;
    Label47: TLabel;
    edtPagamentosTituloValorDesconto: TEdit;
    Label43: TLabel;
    edtPagamentosTituloValorJuros: TEdit;
    Label44: TLabel;
    edtPagamentosTituloValorLiquido: TEdit;
    Label45: TLabel;
    edtPagamentosTituloCodigoInstrucao: TEdit;
    Label49: TLabel;
    edtPagamentosTituloNomeAvalista: TEdit;
    Label50: TLabel;
    edtPagamentosTituloCPFCNPJAvalista: TEdit;
    Label51: TLabel;
    cboPagamentosTituloTipoCompromisso: TComboBox;
    Label52: TLabel;
    edtPagamentosTituloParametroTransmissao: TEdit;
    GroupBox5: TGroupBox;
    Label40: TLabel;
    edtPagamentosTituloBeneficiarioNome: TEdit;
    Label53: TLabel;
    edtPagamentosTituloBeneficiarioCPFCNPJ: TEdit;
    Label54: TLabel;
    cboPagamentosTituloBeneficiarioCodBanco: TComboBox;
    Label55: TLabel;
    edtPagamentosTituloBeneficiarioAgencia: TEdit;
    Label56: TLabel;
    edtPagamentosTituloBeneficiarioAgenciaDigito: TEdit;
    Label57: TLabel;
    edtPagamentosTituloBeneficiarioConta: TEdit;
    Label58: TLabel;
    edtPagamentosTituloBeneficiarioContaDigito: TEdit;
    Label59: TLabel;
    edtPagamentosTituloBeneficiarioRua: TEdit;
    Label60: TLabel;
    edtPagamentosTituloBeneficiarioDAC: TEdit;
    Label61: TLabel;
    edtPagamentosTituloBeneficiarioRuaNumero: TEdit;
    Label62: TLabel;
    edtPagamentosTituloBeneficiarioComplemento: TEdit;
    Label63: TLabel;
    edtPagamentosTituloBeneficiarioBairro: TEdit;
    Label64: TLabel;
    edtPagamentosTituloBeneficiarioCidade: TEdit;
    Label65: TLabel;
    edtPagamentosTituloBeneficiarioUF: TEdit;
    Label66: TLabel;
    edtPagamentosTituloBeneficiarioCEP: TEdit;
    Panel21: TPanel;
    Panel22: TPanel;
    MemoResultPagamentoTitulo: TMemo;
    Panel23: TPanel;
    Label67: TLabel;
    DBGrid5: TDBGrid;
    Panel24: TPanel;
    Label68: TLabel;
    Panel25: TPanel;
    Label69: TLabel;
    DBGrid6: TDBGrid;
    btnCriarPagamentoTitulo: TButton;
    dsPagamentosGeralPagamento: TDataSource;
    dsPagamentosTituloBeneficiario: TDataSource;
    Label101: TLabel;
    edtPagamentosTituloTAG: TEdit;
    Panel26: TPanel;
    Label70: TLabel;
    DBGrid7: TDBGrid;
    dsPagamentosTituloTAG: TDataSource;
    Panel27: TPanel;
    Label71: TLabel;
    DBGrid8: TDBGrid;
    dsPagamentosGeralTAG: TDataSource;
    Panel28: TPanel;
    GroupBox6: TGroupBox;
    ScrollBox2: TScrollBox;
    Label72: TLabel;
    Label73: TLabel;
    Label74: TLabel;
    Label76: TLabel;
    Label77: TLabel;
    Label78: TLabel;
    Label79: TLabel;
    Label80: TLabel;
    Label81: TLabel;
    Label82: TLabel;
    Label83: TLabel;
    Label84: TLabel;
    Label86: TLabel;
    Label87: TLabel;
    Label88: TLabel;
    edtPagamentosTransferenciaDescricaoPgto: TEdit;
    edtPagamentosTransferenciaCNPJPagador: TEdit;
    cboPagamentosTransferenciaFormaPgto: TComboBox;
    edtPagamentosTransferenciaAccountHash: TEdit;
    edtPagamentosTransferenciaVencimento: TDateTimePicker;
    edtPagamentosTransferenciaPagamento: TDateTimePicker;
    edtPagamentosTransferenciaValorTransferencia: TEdit;
    edtPagamentosTransferenciaValorDesconto: TEdit;
    edtPagamentosTransferenciaValorJuros: TEdit;
    edtPagamentosTransferenciaValorNominal: TEdit;
    edtPagamentosTransferenciaCodigoInstrucao: TEdit;
    edtPagamentosTransferenciaPeriodoDiaVenc: TEdit;
    cboPagamentosTransferenciaTipoCompromisso: TComboBox;
    edtPagamentosTransferenciaParametroTransmissao: TEdit;
    GroupBox7: TGroupBox;
    Label89: TLabel;
    Label90: TLabel;
    Label91: TLabel;
    Label92: TLabel;
    Label93: TLabel;
    Label94: TLabel;
    Label95: TLabel;
    Label96: TLabel;
    Label98: TLabel;
    Label99: TLabel;
    Label100: TLabel;
    Label102: TLabel;
    Label103: TLabel;
    Label104: TLabel;
    edtPagamentosTransferenciaBeneficiarioNome: TEdit;
    edtPagamentosTransferenciaBeneficiarioCPFCNPJ: TEdit;
    cboPagamentosTransferenciaBeneficiarioCodBanco: TComboBox;
    edtPagamentosTransferenciaBeneficiarioAgencia: TEdit;
    edtPagamentosTransferenciaBeneficiarioAgenciaDigito: TEdit;
    edtPagamentosTransferenciaBeneficiarioConta: TEdit;
    edtPagamentosTransferenciaBeneficiarioContaDigito: TEdit;
    edtPagamentosTransferenciaBeneficiarioRua: TEdit;
    edtPagamentosTransferenciaBeneficiarioRuaNumero: TEdit;
    edtPagamentosTransferenciaBeneficiarioComplemento: TEdit;
    edtPagamentosTransferenciaBeneficiarioBairro: TEdit;
    edtPagamentosTransferenciaBeneficiarioCidade: TEdit;
    edtPagamentosTransferenciaBeneficiarioUF: TEdit;
    edtPagamentosTransferenciaBeneficiarioCEP: TEdit;
    edtPagamentosTransferenciaTAG: TEdit;
    btnCriarPagamentoTransferencia: TButton;
    Panel29: TPanel;
    Panel30: TPanel;
    MemoResultPagamentoTransferencia: TMemo;
    Panel31: TPanel;
    Label105: TLabel;
    DBGrid9: TDBGrid;
    Panel32: TPanel;
    Label106: TLabel;
    Panel33: TPanel;
    Label107: TLabel;
    DBGrid10: TDBGrid;
    Panel34: TPanel;
    Label108: TLabel;
    DBGrid11: TDBGrid;
    Label109: TLabel;
    edtPagamentosTransferenciaValorAbatimento: TEdit;
    Label110: TLabel;
    edtPagamentosTransferenciaValorMulta: TEdit;
    cboPagamentosTransferenciaCodCamara: TComboBox;
    Label111: TLabel;
    Label112: TLabel;
    cboPagamentosTransferenciaCodFinalidadeComplementar: TComboBox;
    Label113: TLabel;
    cboPagamentosTransferenciaCodIndicadorFormaPag: TComboBox;
    Label85: TLabel;
    edtPagamentosTransferenciaBeneficiarioOperacaoContaBenef: TEdit;
    Label97: TLabel;
    cboPagamentosTransferenciaBeneficiarioCodTipoContaBenef: TComboBox;
    Label114: TLabel;
    cboPagamentosTransferenciaBeneficiarioCodOpTransf: TComboBox;
    dsPagamentosTransferenciaPagamento: TDataSource;
    dsPagamentosTransferenciaBeneficiario: TDataSource;
    dsPagamentosTransferenciaTAG: TDataSource;
    Panel35: TPanel;
    GroupBox8: TGroupBox;
    ScrollBox3: TScrollBox;
    Label75: TLabel;
    Label115: TLabel;
    Label116: TLabel;
    Label117: TLabel;
    Label118: TLabel;
    Label119: TLabel;
    Label120: TLabel;
    Label121: TLabel;
    Label122: TLabel;
    Label123: TLabel;
    Label124: TLabel;
    Label125: TLabel;
    Label126: TLabel;
    Label127: TLabel;
    Label128: TLabel;
    Label129: TLabel;
    Label130: TLabel;
    Label131: TLabel;
    Label132: TLabel;
    Label133: TLabel;
    edtPagamentosSalarioDescricaoPgto: TEdit;
    edtPagamentosSalarioCNPJPagador: TEdit;
    cboPagamentosSalarioFormaPgto: TComboBox;
    edtPagamentosSalarioAccountHash: TEdit;
    edtPagamentosSalarioVencimento: TDateTimePicker;
    edtPagamentosSalarioPagamento: TDateTimePicker;
    edtPagamentosSalarioValorTransferencia: TEdit;
    edtPagamentosSalarioValorDesconto: TEdit;
    edtPagamentosSalarioValorJuros: TEdit;
    edtPagamentosSalarioValorNominal: TEdit;
    edtPagamentosSalarioCodigoInstrucao: TEdit;
    edtPagamentosSalarioPeriodoDiaVenc: TEdit;
    cboPagamentosSalarioTipoCompromisso: TComboBox;
    edtPagamentosSalarioParametroTransmissao: TEdit;
    GroupBox9: TGroupBox;
    Label134: TLabel;
    Label135: TLabel;
    Label136: TLabel;
    Label137: TLabel;
    Label138: TLabel;
    Label139: TLabel;
    Label140: TLabel;
    Label141: TLabel;
    Label142: TLabel;
    Label143: TLabel;
    Label144: TLabel;
    Label145: TLabel;
    Label146: TLabel;
    Label147: TLabel;
    Label148: TLabel;
    Label149: TLabel;
    edtPagamentosSalarioBeneficiarioNome: TEdit;
    edtPagamentosSalarioBeneficiarioCPFCNPJ: TEdit;
    cboPagamentosSalarioBeneficiarioCodBanco: TComboBox;
    edtPagamentosSalarioBeneficiarioAgencia: TEdit;
    edtPagamentosSalarioBeneficiarioAgenciaDigito: TEdit;
    edtPagamentosSalarioBeneficiarioConta: TEdit;
    edtPagamentosSalarioBeneficiarioContaDigito: TEdit;
    edtPagamentosSalarioBeneficiarioRua: TEdit;
    edtPagamentosSalarioBeneficiarioRuaNumero: TEdit;
    edtPagamentosSalarioBeneficiarioComplemento: TEdit;
    edtPagamentosSalarioBeneficiarioBairro: TEdit;
    edtPagamentosSalarioBeneficiarioCidade: TEdit;
    edtPagamentosSalarioBeneficiarioUF: TEdit;
    edtPagamentosSalarioBeneficiarioCEP: TEdit;
    edtPagamentosSalarioBeneficiarioOperacaoContaBenef: TEdit;
    cboPagamentosSalarioBeneficiarioCodTipoContaBenef: TComboBox;
    edtPagamentosSalarioTAG: TEdit;
    edtPagamentosSalarioValorAbatimento: TEdit;
    edtPagamentosSalarioValorMulta: TEdit;
    cboPagamentosSalarioCodCamara: TComboBox;
    cboPagamentosSalarioCodFinalidadeComplementar: TComboBox;
    cboPagamentosSalarioCodIndicadorFormaPag: TComboBox;
    btnCriarPagamentoSalario: TButton;
    Panel36: TPanel;
    Panel37: TPanel;
    MemoResultPagamentoSalarios: TMemo;
    Panel38: TPanel;
    Label151: TLabel;
    DBGrid12: TDBGrid;
    Panel39: TPanel;
    Label152: TLabel;
    Panel40: TPanel;
    Label153: TLabel;
    DBGrid13: TDBGrid;
    Panel41: TPanel;
    Label154: TLabel;
    DBGrid14: TDBGrid;
    dsPagamentosSalarioBeneficiario: TDataSource;
    dsPagamentosSalarioPagamento: TDataSource;
    dsPagamentosSalarioTAG: TDataSource;
    Label150: TLabel;
    cboPagamentosSalarioBeneficiarioCodOpTransf: TComboBox;
    Panel42: TPanel;
    GroupBox10: TGroupBox;
    ScrollBox4: TScrollBox;
    Label156: TLabel;
    Label157: TLabel;
    Label158: TLabel;
    Label159: TLabel;
    Label160: TLabel;
    Label161: TLabel;
    Label163: TLabel;
    Label164: TLabel;
    Label169: TLabel;
    Label170: TLabel;
    Label171: TLabel;
    edtPagamentosGAREDescricaoPgto: TEdit;
    edtPagamentosGARECNPJPagador: TEdit;
    edtPagamentosGAREAccountHash: TEdit;
    edtPagamentosGAREVencimento: TDateTimePicker;
    edtPagamentosGAREPagamento: TDateTimePicker;
    edtPagamentosGAREValorTransferencia: TEdit;
    edtPagamentosGAREValorHonorarios: TEdit;
    edtPagamentosGAREValorNominal: TEdit;
    edtPagamentosGARETAG: TEdit;
    edtPagamentosGAREValorAcrescimo: TEdit;
    edtPagamentosGAREValorMulta: TEdit;
    btnCriarPagamentoGARE: TButton;
    Label155: TLabel;
    edtPagamentosGAREValorJuros: TEdit;
    Label162: TLabel;
    edtPagamentosGAREIdentContribuinte: TEdit;
    Label165: TLabel;
    edtPagamentosGAREInscrEstadual: TEdit;
    Label172: TLabel;
    edtPagamentosGARECodDividaAtiva: TEdit;
    Label173: TLabel;
    edtPagamentosGAREReferencia: TDateTimePicker;
    Label176: TLabel;
    edtPagamentosGAREParcela: TEdit;
    Panel43: TPanel;
    Panel44: TPanel;
    MemoResultPagamentoGARE: TMemo;
    Panel45: TPanel;
    Label166: TLabel;
    DBGrid15: TDBGrid;
    Panel46: TPanel;
    Label167: TLabel;
    Panel48: TPanel;
    Label174: TLabel;
    DBGrid17: TDBGrid;
    dsPagamentosGAREPagamento: TDataSource;
    dsPagamentosGARETAG: TDataSource;
    Label168: TLabel;
    edtPagamentosGARECodPagamento: TEdit;
    Panel47: TPanel;
    GroupBox11: TGroupBox;
    ScrollBox5: TScrollBox;
    Label175: TLabel;
    Label177: TLabel;
    Label178: TLabel;
    Label179: TLabel;
    Label180: TLabel;
    Label181: TLabel;
    Label182: TLabel;
    Label183: TLabel;
    Label184: TLabel;
    Label188: TLabel;
    Label193: TLabel;
    edtPagamentosIPVADescricaoPgto: TEdit;
    edtPagamentosIPVACNPJPagador: TEdit;
    edtPagamentosIPVAAccountHash: TEdit;
    edtPagamentosIPVAVencimento: TDateTimePicker;
    edtPagamentosIPVAPagamento: TDateTimePicker;
    edtPagamentosIPVAValorTransferencia: TEdit;
    edtPagamentosIPVAValorDesconto: TEdit;
    edtPagamentosIPVAValorNominal: TEdit;
    edtPagamentosIPVATAG: TEdit;
    edtPagamentosIPVAIdentContribuinte: TEdit;
    edtPagamentosIPVACodPagamento: TEdit;
    btnCriarPagamentoIPVA: TButton;
    Panel49: TPanel;
    Panel50: TPanel;
    MemoResultPagamentoIPVA: TMemo;
    Panel51: TPanel;
    Label194: TLabel;
    DBGrid16: TDBGrid;
    Panel52: TPanel;
    Label195: TLabel;
    Panel53: TPanel;
    Label196: TLabel;
    DBGrid18: TDBGrid;
    dsPagamentosIPVAPagamento: TDataSource;
    dsPagamentosIPVATAG: TDataSource;
    Label197: TLabel;
    edtPagamentosIPVANomeContribuinte: TEdit;
    Label189: TLabel;
    edtPagamentosIPVAAnoCalculo: TEdit;
    Label190: TLabel;
    edtPagamentosIPVACodMunicipio: TEdit;
    Label191: TLabel;
    edtPagamentosIPVAUF: TEdit;
    Label192: TLabel;
    edtPagamentosIPVAPlacaVeiculo: TEdit;
    Label198: TLabel;
    cboPagamentosIPVAOpPgto: TComboBox;
    Label199: TLabel;
    edtPagamentosIPVARenavam: TEdit;
    Label200: TLabel;
    cboPagamentosIPVAOpRetirada: TComboBox;
    Panel54: TPanel;
    GroupBox12: TGroupBox;
    ScrollBox6: TScrollBox;
    Label185: TLabel;
    Label186: TLabel;
    Label187: TLabel;
    Label201: TLabel;
    Label202: TLabel;
    Label203: TLabel;
    Label204: TLabel;
    Label205: TLabel;
    Label206: TLabel;
    Label207: TLabel;
    Label208: TLabel;
    Label209: TLabel;
    Label210: TLabel;
    Label211: TLabel;
    Label212: TLabel;
    Label213: TLabel;
    Label214: TLabel;
    Label215: TLabel;
    Label216: TLabel;
    edtPagamentosDPVATDescricaoPgto: TEdit;
    edtPagamentosDPVATCNPJPagador: TEdit;
    edtPagamentosDPVATAccountHash: TEdit;
    edtPagamentosDPVATVencimento: TDateTimePicker;
    edtPagamentosDPVATPagamento: TDateTimePicker;
    edtPagamentosDPVATValorTransferencia: TEdit;
    edtPagamentosDPVATValorDesconto: TEdit;
    edtPagamentosDPVATValorNominal: TEdit;
    edtPagamentosDPVATTAG: TEdit;
    edtPagamentosDPVATIdentContribuinte: TEdit;
    edtPagamentosDPVATCodPagamento: TEdit;
    edtPagamentosDPVATNomeContribuinte: TEdit;
    edtPagamentosDPVATAnoCalculo: TEdit;
    edtPagamentosDPVATCodMunicipio: TEdit;
    edtPagamentosDPVATUF: TEdit;
    edtPagamentosDPVATPlacaVeiculo: TEdit;
    cboPagamentosDPVATOpPgto: TComboBox;
    edtPagamentosDPVATRenavam: TEdit;
    cboPagamentosDPVATOpRetirada: TComboBox;
    btnCriarPagamentoDPVAT: TButton;
    Panel55: TPanel;
    Panel56: TPanel;
    MemoResultPagamentoDPVAT: TMemo;
    Panel57: TPanel;
    Label217: TLabel;
    DBGrid19: TDBGrid;
    Panel58: TPanel;
    Label218: TLabel;
    Panel59: TPanel;
    Label219: TLabel;
    DBGrid20: TDBGrid;
    dsPagamentosDPVATPagamento: TDataSource;
    dsPagamentosDPVATTAG: TDataSource;
    Label220: TLabel;
    edtPagamentosDPVATCidade: TEdit;
    Panel60: TPanel;
    GroupBox13: TGroupBox;
    ScrollBox7: TScrollBox;
    Label221: TLabel;
    Label222: TLabel;
    Label223: TLabel;
    Label224: TLabel;
    Label225: TLabel;
    Label226: TLabel;
    Label227: TLabel;
    Label228: TLabel;
    Label229: TLabel;
    Label230: TLabel;
    Label231: TLabel;
    Label232: TLabel;
    edtPagamentosDARFDescricaoPgto: TEdit;
    edtPagamentosDARFCNPJPagador: TEdit;
    edtPagamentosDARFAccountHash: TEdit;
    edtPagamentosDARFVencimento: TDateTimePicker;
    edtPagamentosDARFPagamento: TDateTimePicker;
    edtPagamentosDARFValorTransferencia: TEdit;
    edtPagamentosDARFValorTaxa: TEdit;
    edtPagamentosDARFValorNominal: TEdit;
    edtPagamentosDARFTAG: TEdit;
    edtPagamentosDARFIdentContribuinte: TEdit;
    edtPagamentosDARFCodPagamento: TEdit;
    edtPagamentosDARFNomeContribuinte: TEdit;
    btnCriarPagamentoDARF: TButton;
    Panel61: TPanel;
    Panel62: TPanel;
    MemoResultPagamentoDARF: TMemo;
    Panel63: TPanel;
    Label241: TLabel;
    DBGrid21: TDBGrid;
    Panel64: TPanel;
    Label242: TLabel;
    Panel65: TPanel;
    Label243: TLabel;
    DBGrid22: TDBGrid;
    dsPagamentosDARFPagamento: TDataSource;
    dsPagamentosDARFTAG: TDataSource;
    Label244: TLabel;
    edtPagamentosDARFPeriodoReferencia: TDateTimePicker;
    Label245: TLabel;
    edtPagamentosDARFPeriodoApuracao: TDateTimePicker;
    Label246: TLabel;
    edtPagamentosDARFNumeroReferencia: TEdit;
    Label247: TLabel;
    edtPagamentosDARFValorJuros: TEdit;
    Label248: TLabel;
    edtPagamentosDARFValorMulta: TEdit;
    Label249: TLabel;
    edtPagamentosDARFOutrosValores: TEdit;
    Label250: TLabel;
    edtPagamentosDARFCodInstrucao: TEdit;
    Panel66: TPanel;
    GroupBox14: TGroupBox;
    ScrollBox8: TScrollBox;
    Label233: TLabel;
    Label234: TLabel;
    Label236: TLabel;
    Label237: TLabel;
    Label238: TLabel;
    Label239: TLabel;
    Label251: TLabel;
    Label252: TLabel;
    Label253: TLabel;
    Label255: TLabel;
    Label260: TLabel;
    edtPagamentosGPSDescricaoPgto: TEdit;
    edtPagamentosGPSCNPJPagador: TEdit;
    edtPagamentosGPSAccountHash: TEdit;
    edtPagamentosGPSPagamento: TDateTimePicker;
    edtPagamentosGPSValorTributo: TEdit;
    edtPagamentosGPSValorOutrasEntidades: TEdit;
    edtPagamentosGPSTAG: TEdit;
    edtPagamentosGPSIdentContribuinte: TEdit;
    edtPagamentosGPSCodPagamento: TEdit;
    edtPagamentosGPSPeriodoReferencia: TDateTimePicker;
    edtPagamentosGPSOutrosValores: TEdit;
    btnCriarPagamentoGPS: TButton;
    Panel67: TPanel;
    Panel68: TPanel;
    MemoResultPagamentoGPS: TMemo;
    Panel69: TPanel;
    Label262: TLabel;
    DBGrid23: TDBGrid;
    Panel70: TPanel;
    Label263: TLabel;
    Panel71: TPanel;
    Label264: TLabel;
    DBGrid24: TDBGrid;
    dsPagamentosGPSPagamento: TDataSource;
    dsPagamentosGPSTAG: TDataSource;
    Label254: TLabel;
    edtPagamentosGPSValorAtuMonetaria: TEdit;
    Label235: TLabel;
    cboPagamentosGPSFormaPgto: TComboBox;
    Label240: TLabel;
    edtPagamentosGPSValorNominal: TEdit;
    Panel72: TPanel;
    GroupBox15: TGroupBox;
    ScrollBox9: TScrollBox;
    Label256: TLabel;
    Label257: TLabel;
    Label258: TLabel;
    Label259: TLabel;
    Label261: TLabel;
    Label266: TLabel;
    Label267: TLabel;
    Label268: TLabel;
    Label269: TLabel;
    Label272: TLabel;
    edtPagamentosFGTSDescricaoPgto: TEdit;
    edtPagamentosFGTSCNPJPagador: TEdit;
    edtPagamentosFGTSAccountHash: TEdit;
    edtPagamentosFGTSPagamento: TDateTimePicker;
    edtPagamentosFGTSValorLiquido: TEdit;
    edtPagamentosFGTSTAG: TEdit;
    edtPagamentosFGTSIdentContribuinte: TEdit;
    edtPagamentosFGTSCodPagamento: TEdit;
    edtPagamentosFGTSVencimento: TDateTimePicker;
    cboPagamentosFGTSFormaPgto: TComboBox;
    btnCriarPagamentoFGTS: TButton;
    Panel73: TPanel;
    Panel74: TPanel;
    MemoResultPagamentoFGTS: TMemo;
    Panel75: TPanel;
    Label274: TLabel;
    DBGrid25: TDBGrid;
    Panel76: TPanel;
    Label275: TLabel;
    Panel77: TPanel;
    Label276: TLabel;
    DBGrid26: TDBGrid;
    dsPagamentosFGTSPagamento: TDataSource;
    dsPagamentosFGTSTAG: TDataSource;
    Label277: TLabel;
    edtPagamentosFGTSBarrasPgto: TEdit;
    Label278: TLabel;
    edtPagamentosFGTSNomeContribuinte: TEdit;
    Label265: TLabel;
    edtPagamentosFGTSIdentificadorFGTS: TEdit;
    Label270: TLabel;
    edtPagamentosFGTSLacre: TEdit;
    Label271: TLabel;
    edtPagamentosFGTSLacreDigito: TEdit;
    Panel78: TPanel;
    GroupBox16: TGroupBox;
    ScrollBox10: TScrollBox;
    Label273: TLabel;
    Label279: TLabel;
    Label280: TLabel;
    Label281: TLabel;
    Label282: TLabel;
    Label283: TLabel;
    Label284: TLabel;
    Label286: TLabel;
    Label287: TLabel;
    Label289: TLabel;
    Label290: TLabel;
    edtPagamentosDiversosDescricaoPgto: TEdit;
    edtPagamentosDiversosCNPJPagador: TEdit;
    edtPagamentosDiversosAccountHash: TEdit;
    edtPagamentosDiversosPagamento: TDateTimePicker;
    edtPagamentosDiversosValorLiquido: TEdit;
    edtPagamentosDiversosTAG: TEdit;
    edtPagamentosDiversosIdentContribuinte: TEdit;
    edtPagamentosDiversosVencimento: TDateTimePicker;
    cboPagamentosDiversosFormaPgto: TComboBox;
    edtPagamentosDiversosNomeContribuinte: TEdit;
    edtPagamentosDiversosIdentificadorDiversos: TEdit;
    btnCriarPagamentoDiversos: TButton;
    Panel79: TPanel;
    Panel80: TPanel;
    MemoResultPagamentoDiversos: TMemo;
    Panel81: TPanel;
    Label293: TLabel;
    DBGrid27: TDBGrid;
    Panel82: TPanel;
    Label294: TLabel;
    Panel83: TPanel;
    Label295: TLabel;
    DBGrid28: TDBGrid;
    dsPagamentosDiversosPagamento: TDataSource;
    dsPagamentosDiversosTAG: TDataSource;
    GroupBox17: TGroupBox;
    Label296: TLabel;
    Label297: TLabel;
    Label298: TLabel;
    Label299: TLabel;
    Label300: TLabel;
    Label301: TLabel;
    Label302: TLabel;
    Label303: TLabel;
    Label304: TLabel;
    Label305: TLabel;
    Label306: TLabel;
    Label307: TLabel;
    Label308: TLabel;
    Label309: TLabel;
    Label310: TLabel;
    Label311: TLabel;
    edtPagamentosDiversosBeneficiarioNome: TEdit;
    edtPagamentosDiversosBeneficiarioCPFCNPJ: TEdit;
    cboPagamentosDiversosBeneficiarioCodBanco: TComboBox;
    edtPagamentosDiversosBeneficiarioAgencia: TEdit;
    edtPagamentosDiversosBeneficiarioAgenciaDigito: TEdit;
    edtPagamentosDiversosBeneficiarioConta: TEdit;
    edtPagamentosDiversosBeneficiarioContaDigito: TEdit;
    edtPagamentosDiversosBeneficiarioRua: TEdit;
    edtPagamentosDiversosBeneficiarioRuaNumero: TEdit;
    edtPagamentosDiversosBeneficiarioComplemento: TEdit;
    edtPagamentosDiversosBeneficiarioBairro: TEdit;
    edtPagamentosDiversosBeneficiarioCidade: TEdit;
    edtPagamentosDiversosBeneficiarioUF: TEdit;
    edtPagamentosDiversosBeneficiarioCEP: TEdit;
    edtPagamentosDiversosBeneficiarioOperacaoContaBenef: TEdit;
    cboPagamentosDiversosBeneficiarioCodTipoContaBenef: TComboBox;
    Label285: TLabel;
    edtPagamentosDiversosTipoPagamentoPIX: TEdit;
    Label288: TLabel;
    edtPagamentosDiversosValorAbatimento: TEdit;
    Label312: TLabel;
    edtPagamentosDiversosValorJuros: TEdit;
    edtPagamentosDiversosValorDesconto: TEdit;
    Label313: TLabel;
    Label314: TLabel;
    edtPagamentosDiversosValorMulta: TEdit;
    Label315: TLabel;
    edtPagamentosDiversosCodigoInstrucao: TEdit;
    Label291: TLabel;
    cboPagamentosDiversosCodFinalidadeComplementar: TComboBox;
    Label292: TLabel;
    cboPagamentosDiversosTipoCompromisso: TComboBox;
    Label316: TLabel;
    edtPagamentosDiversosParametroTransmissao: TEdit;
    Label317: TLabel;
    cboPagamentosDiversosTipoChavePix: TComboBox;
    Label318: TLabel;
    edtPagamentosDiversosChavePIX: TEdit;
    Label319: TLabel;
    edtPagamentosDiversosCodISPB: TEdit;
    Label320: TLabel;
    cboPagamentosDiversosComplementoRegistro: TComboBox;
    Label321: TLabel;
    edtPagamentosDiversosURLPSP: TEdit;
    Label322: TLabel;
    edtPagamentosDiversosCodIdentificacaoQR: TEdit;
    TabSheet16: TTabSheet;
    PageControl3: TPageControl;
    TabSheet17: TTabSheet;
    Panel84: TPanel;
    GroupBox18: TGroupBox;
    ScrollBox11: TScrollBox;
    Label323: TLabel;
    Label324: TLabel;
    Label325: TLabel;
    Label326: TLabel;
    Label327: TLabel;
    Label328: TLabel;
    Label329: TLabel;
    Label330: TLabel;
    Label331: TLabel;
    Label332: TLabel;
    Label333: TLabel;
    Label334: TLabel;
    Label335: TLabel;
    Label336: TLabel;
    Label337: TLabel;
    Label338: TLabel;
    Label339: TLabel;
    Label340: TLabel;
    Label341: TLabel;
    Label342: TLabel;
    Label343: TLabel;
    edtPagamentosSalarioLoteDescricaoPgto: TEdit;
    edtPagamentosSalarioLoteCNPJPagador: TEdit;
    cboPagamentosSalarioLoteFormaPgto: TComboBox;
    edtPagamentosSalarioLoteAccountHash: TEdit;
    edtPagamentosSalarioLoteVencimento: TDateTimePicker;
    edtPagamentosSalarioLotePagamento: TDateTimePicker;
    edtPagamentosSalarioLoteValorTransferencia: TEdit;
    edtPagamentosSalarioLoteValorDesconto: TEdit;
    edtPagamentosSalarioLoteValorJuros: TEdit;
    edtPagamentosSalarioLoteValorNominal: TEdit;
    edtPagamentosSalarioLoteCodigoInstrucao: TEdit;
    edtPagamentosSalarioLotePeriodoDiaVenc: TEdit;
    cboPagamentosSalarioLoteTipoCompromisso: TComboBox;
    edtPagamentosSalarioLoteParametroTransmissao: TEdit;
    GroupBox19: TGroupBox;
    Label344: TLabel;
    Label345: TLabel;
    Label346: TLabel;
    Label347: TLabel;
    Label348: TLabel;
    Label349: TLabel;
    Label350: TLabel;
    Label351: TLabel;
    Label352: TLabel;
    Label353: TLabel;
    Label354: TLabel;
    Label355: TLabel;
    Label356: TLabel;
    Label357: TLabel;
    Label358: TLabel;
    Label359: TLabel;
    edtPagamentosSalarioLoteBeneficiarioNome: TEdit;
    edtPagamentosSalarioLoteBeneficiarioCPFCNPJ: TEdit;
    cboPagamentosSalarioLoteBeneficiarioCodBanco: TComboBox;
    edtPagamentosSalarioLoteBeneficiarioAgencia: TEdit;
    edtPagamentosSalarioLoteBeneficiarioAgenciaDigito: TEdit;
    edtPagamentosSalarioLoteBeneficiarioConta: TEdit;
    edtPagamentosSalarioLoteBeneficiarioContaDigito: TEdit;
    edtPagamentosSalarioLoteBeneficiarioRua: TEdit;
    edtPagamentosSalarioLoteBeneficiarioRuaNumero: TEdit;
    edtPagamentosSalarioLoteBeneficiarioComplemento: TEdit;
    edtPagamentosSalarioLoteBeneficiarioBairro: TEdit;
    edtPagamentosSalarioLoteBeneficiarioCidade: TEdit;
    edtPagamentosSalarioLoteBeneficiarioUF: TEdit;
    edtPagamentosSalarioLoteBeneficiarioCEP: TEdit;
    edtPagamentosSalarioLoteBeneficiarioOperacaoContaBenef: TEdit;
    cboPagamentosSalarioLoteBeneficiarioCodTipoContaBenef: TComboBox;
    edtPagamentosSalarioLoteTAG: TEdit;
    edtPagamentosSalarioLoteValorAbatimento: TEdit;
    edtPagamentosSalarioLoteValorMulta: TEdit;
    cboPagamentosSalarioLoteCodCamara: TComboBox;
    cboPagamentosSalarioLoteCodFinalidadeComplementar: TComboBox;
    cboPagamentosSalarioLoteCodIndicadorFormaPag: TComboBox;
    cboPagamentosSalarioLoteBeneficiarioCodOpTransf: TComboBox;
    btnCriarPagamentoSalarioLote: TButton;
    Panel85: TPanel;
    Panel86: TPanel;
    MemoResultPagamentoSalariosLote: TMemo;
    Panel87: TPanel;
    Label360: TLabel;
    DBGrid29: TDBGrid;
    Panel88: TPanel;
    Label361: TLabel;
    Panel89: TPanel;
    Label362: TLabel;
    DBGrid30: TDBGrid;
    Panel90: TPanel;
    Label363: TLabel;
    DBGrid31: TDBGrid;
    dsPagamentosSalarioLotePagamento: TDataSource;
    dsPagamentosSalarioLoteBeneficiario: TDataSource;
    dsPagamentosSalarioLoteTAG: TDataSource;
    TabSheet18: TTabSheet;
    Panel91: TPanel;
    GroupBox20: TGroupBox;
    ScrollBox12: TScrollBox;
    Label364: TLabel;
    Label365: TLabel;
    Label366: TLabel;
    Label367: TLabel;
    Label368: TLabel;
    Label369: TLabel;
    Label370: TLabel;
    Label371: TLabel;
    Label372: TLabel;
    Label373: TLabel;
    Label374: TLabel;
    Label375: TLabel;
    Label376: TLabel;
    Label377: TLabel;
    Label378: TLabel;
    Label379: TLabel;
    Label380: TLabel;
    Label381: TLabel;
    Label382: TLabel;
    Label383: TLabel;
    edtPagamentosTransferenciaLoteDescricaoPgto: TEdit;
    edtPagamentosTransferenciaLoteCNPJPagador: TEdit;
    cboPagamentosTransferenciaLoteFormaPgto: TComboBox;
    edtPagamentosTransferenciaLoteAccountHash: TEdit;
    edtPagamentosTransferenciaLoteVencimento: TDateTimePicker;
    edtPagamentosTransferenciaLotePagamento: TDateTimePicker;
    edtPagamentosTransferenciaLoteValorTransferenciaLote: TEdit;
    edtPagamentosTransferenciaLoteValorDesconto: TEdit;
    edtPagamentosTransferenciaLoteValorJuros: TEdit;
    edtPagamentosTransferenciaLoteValorNominal: TEdit;
    edtPagamentosTransferenciaLoteCodigoInstrucao: TEdit;
    edtPagamentosTransferenciaLotePeriodoDiaVenc: TEdit;
    cboPagamentosTransferenciaLoteTipoCompromisso: TComboBox;
    edtPagamentosTransferenciaLoteParametroTransmissao: TEdit;
    GroupBox21: TGroupBox;
    Label384: TLabel;
    Label385: TLabel;
    Label386: TLabel;
    Label387: TLabel;
    Label388: TLabel;
    Label389: TLabel;
    Label390: TLabel;
    Label391: TLabel;
    Label392: TLabel;
    Label393: TLabel;
    Label394: TLabel;
    Label395: TLabel;
    Label396: TLabel;
    Label397: TLabel;
    Label398: TLabel;
    Label399: TLabel;
    Label400: TLabel;
    edtPagamentosTransferenciaLoteBeneficiarioNome: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioCPFCNPJ: TEdit;
    cboPagamentosTransferenciaLoteBeneficiarioCodBanco: TComboBox;
    edtPagamentosTransferenciaLoteBeneficiarioAgencia: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioAgenciaDigito: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioConta: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioContaDigito: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioRua: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioRuaNumero: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioComplemento: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioBairro: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioCidade: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioUF: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioCEP: TEdit;
    edtPagamentosTransferenciaLoteBeneficiarioOperacaoContaBenef: TEdit;
    cboPagamentosTransferenciaLoteBeneficiarioCodTipoContaBenef: TComboBox;
    cboPagamentosTransferenciaLoteBeneficiarioCodOpTransf: TComboBox;
    edtPagamentosTransferenciaLoteTAG: TEdit;
    edtPagamentosTransferenciaLoteValorAbatimento: TEdit;
    edtPagamentosTransferenciaLoteValorMulta: TEdit;
    cboPagamentosTransferenciaLoteCodCamara: TComboBox;
    cboPagamentosTransferenciaLoteCodFinalidadeComplementar: TComboBox;
    cboPagamentosTransferenciaLoteCodIndicadorFormaPag: TComboBox;
    btnCriarPagamentoTransferenciaLote: TButton;
    Panel92: TPanel;
    Panel93: TPanel;
    MemoResultPagamentoTransferenciaLote: TMemo;
    Panel94: TPanel;
    Label401: TLabel;
    DBGrid32: TDBGrid;
    Panel95: TPanel;
    Label402: TLabel;
    Panel96: TPanel;
    Label403: TLabel;
    DBGrid33: TDBGrid;
    Panel97: TPanel;
    Label404: TLabel;
    DBGrid34: TDBGrid;
    dsPagamentosTransferenciaLotePagamento: TDataSource;
    dsPagamentosTransferenciaLoteBeneficiario: TDataSource;
    dsPagamentosTransferenciaLoteTAG: TDataSource;
    TabSheet19: TTabSheet;
    Panel98: TPanel;
    GroupBox22: TGroupBox;
    Label405: TLabel;
    edtPagamentosLoteCNPJPagador: TEdit;
    btnConsultarPagamentoLote: TButton;
    Panel99: TPanel;
    Panel100: TPanel;
    MemoResultPagamentoConsultaLote: TMemo;
    Panel101: TPanel;
    Label407: TLabel;
    DBGrid35: TDBGrid;
    Panel102: TPanel;
    Label408: TLabel;
    Panel103: TPanel;
    Label409: TLabel;
    DBGrid36: TDBGrid;
    Panel104: TPanel;
    Label410: TLabel;
    DBGrid37: TDBGrid;
    Panel105: TPanel;
    Label411: TLabel;
    DBGrid38: TDBGrid;
    dsPagamentosConsultaLotePagamento: TDataSource;
    dsPagamentosConsultaLoteBeneficiario: TDataSource;
    dsPagamentosConsultaLoteOcorrencias: TDataSource;
    dsPagamentosConsultaLoteTAG: TDataSource;
    Label406: TLabel;
    edtPagamentosLoteUniqueID: TEdit;
    Panel106: TPanel;
    Label412: TLabel;
    DBGrid39: TDBGrid;
    Panel107: TPanel;
    Label413: TLabel;
    DBGrid40: TDBGrid;
    dsPagamentosTransferenciaLoteResposta: TDataSource;
    dsPagamentosSalarioLoteResposta: TDataSource;
    TabSheet20: TTabSheet;
    PageControl4: TPageControl;
    TabSheet21: TTabSheet;
    TabSheet22: TTabSheet;
    TabSheet23: TTabSheet;
    TabSheet24: TTabSheet;
    Panel108: TPanel;
    Label414: TLabel;
    edtRemessaCNPJPagador: TEdit;
    Label415: TLabel;
    mmoRemessaUniqueIDs: TMemo;
    Label416: TLabel;
    edtRemessaComplemento: TEdit;
    btnCadastrarRemessa: TButton;
    Panel109: TPanel;
    Panel110: TPanel;
    MemoResultRemessa: TMemo;
    Panel111: TPanel;
    Label417: TLabel;
    DBGrid41: TDBGrid;
    Panel112: TPanel;
    Label418: TLabel;
    Panel115: TPanel;
    Label421: TLabel;
    DBGrid44: TDBGrid;
    dsRemessaResposta: TDataSource;
    dsRemessaPagamento: TDataSource;
    Panel113: TPanel;
    Label419: TLabel;
    edtConsultaRemessaCNPJPagador: TEdit;
    btnConsultarRemessa: TButton;
    pcTipoConsultaRemessa: TPageControl;
    TabSheet25: TTabSheet;
    TabSheet26: TTabSheet;
    Label420: TLabel;
    edtConsultaRemessaINI: TDateTimePicker;
    edtConsultaRemessaFIM: TDateTimePicker;
    Label422: TLabel;
    Label423: TLabel;
    edtConsultaRemessaPagina: TEdit;
    edtConsultaRemessaLimite: TEdit;
    Label424: TLabel;
    Label425: TLabel;
    edtConsultaRemessaUniqueID: TEdit;
    Panel114: TPanel;
    Panel116: TPanel;
    MemoConsultarResultRemessa: TMemo;
    Panel117: TPanel;
    Label426: TLabel;
    DBGrid42: TDBGrid;
    Panel118: TPanel;
    Label427: TLabel;
    Panel119: TPanel;
    Label428: TLabel;
    DBGrid43: TDBGrid;
    dsConsultarRemessaResposta: TDataSource;
    dsConsultarRemessaPagamento: TDataSource;
    Panel120: TPanel;
    Label429: TLabel;
    edtDownloadRemessaCNPJPagador: TEdit;
    btnDownloadRemessa: TButton;
    Label430: TLabel;
    edtDownloadRemessaUniqueID: TEdit;
    SaveDialog1: TSaveDialog;
    Panel121: TPanel;
    Panel122: TPanel;
    MemoBaixarResultRemessa: TMemo;
    Panel124: TPanel;
    Label432: TLabel;
    Panel123: TPanel;
    Label431: TLabel;
    Label433: TLabel;
    edtCancelarRemessaCNPJPagador: TEdit;
    mmoRemessaCancelarUniqueIDs: TMemo;
    btnCancelarRemessa: TButton;
    Panel125: TPanel;
    Panel126: TPanel;
    MemoCancelarResultRemessa: TMemo;
    Panel127: TPanel;
    Label434: TLabel;
    DBGrid45: TDBGrid;
    Panel128: TPanel;
    Label435: TLabel;
    Panel129: TPanel;
    Label436: TLabel;
    DBGrid46: TDBGrid;
    dsCancelarRemessaResposta: TDataSource;
    dsCancelarRemessaPagamento: TDataSource;
    TabSheet27: TTabSheet;
    PageControl5: TPageControl;
    TabSheet28: TTabSheet;
    TabSheet29: TTabSheet;
    TabSheet30: TTabSheet;
    Panel130: TPanel;
    Label437: TLabel;
    edtEnviarRetornoCNPJPagador: TEdit;
    btnEnviarRetorno: TButton;
    Label438: TLabel;
    edtArquivoRetorno: TEdit;
    btnAbrirArquivoRetorno: TSpeedButton;
    OpenDialog1: TOpenDialog;
    Panel131: TPanel;
    Panel132: TPanel;
    MemoResultEnviarRetorno: TMemo;
    Panel134: TPanel;
    Label440: TLabel;
    Panel135: TPanel;
    Label441: TLabel;
    DBGrid48: TDBGrid;
    dsEnviarRetornoResposta: TDataSource;
    Panel133: TPanel;
    Label439: TLabel;
    edtConsultaRetornoCNPJPagador: TEdit;
    btnConsultarRetorno: TButton;
    pcTipoConsultaRetorno: TPageControl;
    TabSheet31: TTabSheet;
    Label442: TLabel;
    edtConsultaRetornoUniqueID: TEdit;
    TabSheet32: TTabSheet;
    Label443: TLabel;
    Label444: TLabel;
    Label445: TLabel;
    Label446: TLabel;
    edtConsultaRetornoINI: TDateTimePicker;
    edtConsultaRetornoFIM: TDateTimePicker;
    edtConsultaRetornoPagina: TEdit;
    edtConsultaRetornoLimite: TEdit;
    Panel136: TPanel;
    Panel137: TPanel;
    MemoConsultarResultRetorno: TMemo;
    Panel138: TPanel;
    Label447: TLabel;
    DBGrid47: TDBGrid;
    Panel139: TPanel;
    Label448: TLabel;
    Panel140: TPanel;
    Label449: TLabel;
    DBGrid49: TDBGrid;
    dsConsultarRetornoResposta: TDataSource;
    dsConsultarRetornoPagamento: TDataSource;
    Panel141: TPanel;
    Label450: TLabel;
    Label451: TLabel;
    edtDownloadRetornoCNPJPagador: TEdit;
    btnDownloadRetorno: TButton;
    edtDownloadRetornoUniqueID: TEdit;
    Panel142: TPanel;
    Panel143: TPanel;
    MemoBaixarResultRetorno: TMemo;
    Panel144: TPanel;
    Label452: TLabel;
    TabSheet33: TTabSheet;
    Panel145: TPanel;
    Label453: TLabel;
    Label454: TLabel;
    edtComprovanteCNPJPagador: TEdit;
    mmoComprovanteUniqueIDs: TMemo;
    btnSolicitarComprovante: TButton;
    Panel146: TPanel;
    Panel147: TPanel;
    btnConsultarComprovante: TButton;
    Panel148: TPanel;
    MemoResultConsultarComprovante: TMemo;
    Panel149: TPanel;
    DBGrid50: TDBGrid;
    Panel150: TPanel;
    Label456: TLabel;
    dsConsultarComprovanteResposta: TDataSource;
    Label457: TLabel;
    Panel151: TPanel;
    Label458: TLabel;
    DBGrid51: TDBGrid;
    dsConsultarComprovantePagamento: TDataSource;
    Label455: TLabel;
    edtComprovanteUniqueIDSolicitado: TEdit;
    TabSheet34: TTabSheet;
    Panel152: TPanel;
    btnConsultarBilhetagem: TButton;
    chkSemDataBilhetagem: TCheckBox;
    pnlDadosBilhetagem: TPanel;
    Label459: TLabel;
    edtConsultaBilhetagemINI: TDateTimePicker;
    Label460: TLabel;
    edtConsultaBilhetagemFIM: TDateTimePicker;
    pnlDadosDataBilhetage: TPanel;
    pnlDadosPageLimitBilhetagem: TPanel;
    Label461: TLabel;
    edtConsultaBilhetagemPagina: TEdit;
    Label462: TLabel;
    edtConsultaBilhetagemLimite: TEdit;
    Panel153: TPanel;
    Panel155: TPanel;
    MemoResultConsultarBilhetagem: TMemo;
    Panel157: TPanel;
    Label465: TLabel;
    Panel154: TPanel;
    Label463: TLabel;
    DBGrid52: TDBGrid;
    Panel156: TPanel;
    Label464: TLabel;
    DBGrid53: TDBGrid;
    Panel158: TPanel;
    Label466: TLabel;
    DBGrid54: TDBGrid;
    dsConsultarBilhetagemResposta: TDataSource;
    dsConsultarBilhetagemPagadores: TDataSource;
    dsConsultarBilhetagemPagamentos: TDataSource;
    TabSheet35: TTabSheet;
    Panel159: TPanel;
    rgmetodoWebhooks: TRadioGroup;
    GroupBox23: TGroupBox;
    Label468: TLabel;
    Label469: TLabel;
    Label470: TLabel;
    Label471: TLabel;
    lblWebhooksAccountHash: TLabel;
    edtWebhooksTipoNotificacao: TEdit;
    edtWebhooksCNPJPagador: TEdit;
    edtWebhooksEmail: TEdit;
    btnCadastrarAlterarWebhook: TButton;
    edtWebhooksAccountHash: TEdit;
    Label467: TLabel;
    edtWebhooksEmailCC: TEdit;
    Label473: TLabel;
    edtWebhookURL: TEdit;
    Label474: TLabel;
    edtWebhookTelefoneSH: TEdit;
    Label475: TLabel;
    mmoWebhookEventos: TMemo;
    GroupBox24: TGroupBox;
    Label472: TLabel;
    edtWebhookHeaderUser: TEdit;
    Label476: TLabel;
    edtWebhookHeaderPassword: TEdit;
    Panel160: TPanel;
    Panel161: TPanel;
    MemoResultWebhooks: TMemo;
    Panel162: TPanel;
    Label477: TLabel;
    Panel163: TPanel;
    Label478: TLabel;
    DBGrid55: TDBGrid;
    Panel164: TPanel;
    Label480: TLabel;
    DBGrid56: TDBGrid;
    Panel165: TPanel;
    Label481: TLabel;
    DBGrid57: TDBGrid;
    dsWebhookResposta: TDataSource;
    dsWebhookHeaders: TDataSource;
    dsWebhookHappen: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure GravarConfig(Sender: TObject);
    procedure rgmetodoPagadorClick(Sender: TObject);
    procedure btnCadastrarAlterarPagadorClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure btnCadastrarAlterarContaClick(Sender: TObject);
    procedure rgmetodoContasClick(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure rgMetodoPagamentosClick(Sender: TObject);
    procedure btnConsultarExcluirPagamentoClick(Sender: TObject);
    procedure btnCriarPagamentoTituloClick(Sender: TObject);
    procedure btnCriarPagamentoTransferenciaClick(Sender: TObject);
    procedure btnCriarPagamentoSalarioClick(Sender: TObject);
    procedure btnCriarPagamentoGAREClick(Sender: TObject);
    procedure btnCriarPagamentoIPVAClick(Sender: TObject);
    procedure btnCriarPagamentoDPVATClick(Sender: TObject);
    procedure btnCriarPagamentoDARFClick(Sender: TObject);
    procedure btnCriarPagamentoGPSClick(Sender: TObject);
    procedure btnCriarPagamentoFGTSClick(Sender: TObject);
    procedure btnCriarPagamentoDiversosClick(Sender: TObject);
    procedure btnCriarPagamentoSalarioLoteClick(Sender: TObject);
    procedure btnCriarPagamentoTransferenciaLoteClick(Sender: TObject);
    procedure btnConsultarPagamentoLoteClick(Sender: TObject);
    procedure btnCadastrarRemessaClick(Sender: TObject);
    procedure btnConsultarRemessaClick(Sender: TObject);
    procedure btnDownloadRemessaClick(Sender: TObject);
    procedure btnCancelarRemessaClick(Sender: TObject);
    procedure btnAbrirArquivoRetornoClick(Sender: TObject);
    procedure btnEnviarRetornoClick(Sender: TObject);
    procedure btnConsultarRetornoClick(Sender: TObject);
    procedure btnDownloadRetornoClick(Sender: TObject);
    procedure btnSolicitarComprovanteClick(Sender: TObject);
    procedure btnConsultarComprovanteClick(Sender: TObject);
    procedure chkSemDataBilhetagemClick(Sender: TObject);
    procedure btnConsultarBilhetagemClick(Sender: TObject);
    procedure rgmetodoWebhooksClick(Sender: TObject);
    procedure btnCadastrarAlterarWebhookClick(Sender: TObject);
  private
    TecnoSpeed: TTecnoSpeed;
    procedure CarregarConfig;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  FormPrincipal: TFormPrincipal;

implementation

uses
  IntegradorTecnoSpeed.Model.uConta, IntegradorTecnoSpeed.Model.uPagador,
  IntegradorTecnoSpeed.Model.uWebhook, IntegradorTecnoSpeed.Model.uComprovante,
  IntegradorTecnoSpeed.Model.uRemessa, IntegradorTecnoSpeed.Model.uRetorno,
  IntegradorTecnoSpeed.Model.uDARF, IntegradorTecnoSpeed.Model.uDiversos,
  IntegradorTecnoSpeed.Model.uDPVAT, IntegradorTecnoSpeed.Model.uFGTS,
  IntegradorTecnoSpeed.Model.uGare, IntegradorTecnoSpeed.Model.uGPS,
  IntegradorTecnoSpeed.Model.uIPVA, IntegradorTecnoSpeed.Model.uSalario,
  IntegradorTecnoSpeed.Model.uTitulo,
  IntegradorTecnoSpeed.Model.uTransferencia,
  IntegradorTecnoSpeed.Model.uBilhetagem;

{$R *.dfm}

procedure TFormPrincipal.FormCreate(Sender: TObject);
begin
  TecnoSpeed := TTecnoSpeed.GetInstance;

  CarregarConfig();

  PageControl1.ActivePageIndex := 0;
  PageControl2.ActivePageIndex := 0;
  PageControl3.ActivePageIndex := 0;
  PageControl4.ActivePageIndex := 0;
  PageControl5.ActivePageIndex := 0;

  pcTipoConsultaRemessa.ActivePageIndex := 0;
  pcTipoConsultaRetorno.ActivePageIndex := 0;

  ScrollBox1.VertScrollBar.Position := 0;
  ScrollBox2.VertScrollBar.Position := 0;
  ScrollBox3.VertScrollBar.Position := 0;
  ScrollBox4.VertScrollBar.Position := 0;
  ScrollBox5.VertScrollBar.Position := 0;
  ScrollBox6.VertScrollBar.Position := 0;
  ScrollBox7.VertScrollBar.Position := 0;
  ScrollBox8.VertScrollBar.Position := 0;
  ScrollBox9.VertScrollBar.Position := 0;
  ScrollBox10.VertScrollBar.Position := 0;
  ScrollBox11.VertScrollBar.Position := 0;
  ScrollBox12.VertScrollBar.Position := 0;

  edtPagamentosTituloVencimento.DateTime := now;
  edtPagamentosTituloPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosTransferenciaVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosTransferenciaPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosSalarioVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosSalarioPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosGAREReferencia.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosGAREVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosGAREPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosIPVAVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosIPVAPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosDPVATVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosDPVATPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosDARFVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosDARFPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosGPSPeriodoReferencia.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosGPSPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosFGTSVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosFGTSPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosDiversosVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosDiversosPagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosSalarioLoteVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosSalarioLotePagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtPagamentosTransferenciaLoteVencimento.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtPagamentosTransferenciaLotePagamento.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtConsultaRemessaINI.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtConsultaRemessaFIM.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtConsultaRetornoINI.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtConsultaRetornoFIM.DateTime := edtPagamentosTituloVencimento.DateTime;

  edtConsultaBilhetagemINI.DateTime := edtPagamentosTituloVencimento.DateTime;
  edtConsultaBilhetagemFIM.DateTime := edtPagamentosTituloVencimento.DateTime;
end;

procedure TFormPrincipal.btnAbrirArquivoRetornoClick(Sender: TObject);
begin
  if OpenDialog1.Execute then
    edtArquivoRetorno.Text := OpenDialog1.FileName;
end;

procedure TFormPrincipal.btnCadastrarAlterarContaClick(Sender: TObject);
var
  Conta: TConta;
begin
  Conta := TConta.Create;
  try
    Conta.payercpfcnpj := edtContasCNPJPagador.Text;
    Conta.accountHash := edtContasAccountHash.Text;
    Conta.bankCode := Copy(cboContasBanco.Text, 1, 3);
    Conta.agency := edtContasAgencia.Text;
    Conta.agencyDigit := edtContasAgenciaDigito.Text;
    Conta.accountNumber := edtContasConta.Text;
    Conta.accountNumberDigit := edtContasContaDigito.Text;
    Conta.accountDac := edtContasDAC.Text;
    Conta.accountType := StrToIntDef(edtContasOperacaoConta.Text, -1);
    Conta.accountPayment := (rgContasContaPagamento.ItemIndex = 1);
    Conta.convenioAgency := StrToIntDef(edtContasConvenioAgencia.Text, -1);
    Conta.convenioNumber := edtContasNumeroConvenio.Text;
    Conta.remessaSequential := StrToIntDef(edtContasNroSequencialRemessa.Text, -1);

    TecnoSpeed.Contas.Conta := Conta;

    case rgmetodoContas.ItemIndex of
      0:
        begin
          if TecnoSpeed.Contas.Cadastrar then
          begin
            dsContas.DataSet := TecnoSpeed.Contas.Dts_Contas;
            ShowMessage('Conta cadastrada com sucesso!')
          end
          else
            ShowMessage(TecnoSpeed.Contas.MsgErro);

          MemoResultContas.Text := TecnoSpeed.Contas.JSONResult;
        end;
      1:
        begin
          if TecnoSpeed.Contas.Atualizar() then
          begin
            dsContas.DataSet := TecnoSpeed.Contas.Dts_Contas;
            ShowMessage('Conta atualizada com sucesso!');
          end
          else
            ShowMessage(TecnoSpeed.Contas.MsgErro);

          MemoResultContas.Text := TecnoSpeed.Contas.JSONResult;
        end;
      2:
        begin
          if TecnoSpeed.Contas.Excluir() then
          begin
            dsContas.DataSet := TecnoSpeed.Contas.Dts_Contas;
            ShowMessage('Conta excluída com sucesso!');
          end
          else
            ShowMessage(TecnoSpeed.Contas.MsgErro);

          MemoResultContas.Text := TecnoSpeed.Contas.JSONResult;
        end;
    end;
  finally
    Conta.Free;
  end;
end;

procedure TFormPrincipal.btnCadastrarAlterarPagadorClick(Sender: TObject);
var
  Pagador: TPagador;
begin
  Pagador := TPagador.Create;
  try
    Pagador.name := edtPagadorNome.Text;
    Pagador.email := edtPagadorEmail.Text;
    Pagador.cpfCnpj := edtPagadorCPFCNPJ.Text;
    Pagador.street := edtPagadorLogradouro.Text;
    Pagador.addressNumber := edtPagadorNumeroLogradouro.Text;
    Pagador.addressComplement := edtPagadorComplementoLogradouro.Text;
    Pagador.neighborhood := edtPagadorBairro.Text;
    Pagador.city := edtPagadorCidade.Text;
    Pagador.state := Trim(cboPagadorEstado.Text);
    Pagador.zipcode := edtPagadorCEP.Text;

    TecnoSpeed.Pagadores.Pagador := Pagador;

    if rgmetodoPagador.ItemIndex = 0 then
    begin
      if TecnoSpeed.Pagadores.Cadastrar then
      begin
        dsPagador.DataSet := TecnoSpeed.Pagadores.Dts_Pagadores;
        ShowMessage('Pagador cadastrado com sucesso!')
      end
      else
        ShowMessage(TecnoSpeed.Pagadores.MsgErro);

      MemoResultPagador.Text := TecnoSpeed.Pagadores.JSONResult;
    end
    else
    begin
      if TecnoSpeed.Pagadores.Atualizar then
      begin
        dsPagador.DataSet := TecnoSpeed.Pagadores.Dts_Pagadores;
        ShowMessage('Pagador atualizado com sucesso!');
      end
      else
        ShowMessage(TecnoSpeed.Pagadores.MsgErro);

      MemoResultPagador.Text := TecnoSpeed.Pagadores.JSONResult;
    end;
  finally
    Pagador.Free;
  end;
end;

procedure TFormPrincipal.btnCadastrarAlterarWebhookClick(Sender: TObject);
var
  WebHook: TWebhook;
begin
  WebHook := TWebhook.Create;
  try
    WebHook.payercpfcnpj := edtWebhooksCNPJPagador.Text;
    WebHook.uniqueId := edtWebhooksAccountHash.Text;
    WebHook._type := edtWebhooksTipoNotificacao.Text;
    WebHook.email := edtWebhooksEmail.Text;
    WebHook.cc := edtWebhooksEmailCC.Text;
    WebHook.header_user := edtWebhookHeaderUser.Text;
    WebHook.header_pass := edtWebhookHeaderPassword.Text;
    WebHook.url := edtWebhookURL.Text;
    WebHook.mobile := edtWebhookTelefoneSH.Text;

    if rgmetodoWebhooks.ItemIndex < 2 then
    begin
      WebHook.happen := TStringList.Create;
      WebHook.happen.Text := mmoWebhookEventos.Text;
    end;

    TecnoSpeed.WebHooks.WebHook := WebHook;

    case rgmetodoWebhooks.ItemIndex of
      0:
        begin
          if TecnoSpeed.WebHooks.Cadastrar then
          begin
            dsWebhookResposta.DataSet := TecnoSpeed.WebHooks.Dts_Webhooks;
            dsWebhookHeaders.DataSet := TecnoSpeed.WebHooks.Dts_Headers;
            dsWebhookHappen.DataSet := TecnoSpeed.WebHooks.Dts_Happen;
            ShowMessage('Webhook cadastrado com sucesso!')
          end
          else
            ShowMessage(TecnoSpeed.WebHooks.MsgErro);

          MemoResultWebhooks.Text := TecnoSpeed.WebHooks.JSONResult;
        end;
      1:
        begin
          if TecnoSpeed.WebHooks.Atualizar() then
          begin
            dsWebhookResposta.DataSet := TecnoSpeed.WebHooks.Dts_Webhooks;
            dsWebhookHeaders.DataSet := TecnoSpeed.WebHooks.Dts_Headers;
            dsWebhookHappen.DataSet := TecnoSpeed.WebHooks.Dts_Happen;
            ShowMessage('Webhook atualizado com sucesso!');
          end
          else
            ShowMessage(TecnoSpeed.WebHooks.MsgErro);

          MemoResultWebhooks.Text := TecnoSpeed.WebHooks.JSONResult;
        end;
      2:
        begin
          if TecnoSpeed.WebHooks.Excluir() then
          begin
            dsWebhookResposta.DataSet := TecnoSpeed.WebHooks.Dts_Webhooks;
            dsWebhookHeaders.DataSet := TecnoSpeed.WebHooks.Dts_Headers;
            dsWebhookHappen.DataSet := TecnoSpeed.WebHooks.Dts_Happen;
            ShowMessage('Webhook excluído com sucesso!');
          end
          else
            ShowMessage(TecnoSpeed.WebHooks.MsgErro);

          MemoResultWebhooks.Text := TecnoSpeed.WebHooks.JSONResult;
        end;
    end;
  finally
    WebHook.Free;
  end;
end;

procedure TFormPrincipal.btnSolicitarComprovanteClick(Sender: TObject);
var
  Comprovante: TComprovante;
begin
  Comprovante := TComprovante.Create;
  try
    Comprovante.payercpfcnpj := edtComprovanteCNPJPagador.Text;

    Comprovante.payments := TStringList.Create;
    Comprovante.payments.Text := mmoComprovanteUniqueIDs.Text;

    TecnoSpeed.Comprovantes.Comprovante := Comprovante;

    if TecnoSpeed.Comprovantes.SolicitarComprovante then
    begin
      dsConsultarComprovanteResposta.DataSet := TecnoSpeed.Comprovantes.Dts_Resposta;
      dsConsultarComprovantePagamento.DataSet := TecnoSpeed.Comprovantes.Dts_Pagamento;
    end
    else
      ShowMessage(TecnoSpeed.Comprovantes.MsgErro);

    MemoResultConsultarComprovante.Text := TecnoSpeed.Comprovantes.JSONResult;
  finally
    Comprovante.Free;
  end;
end;

procedure TFormPrincipal.btnCadastrarRemessaClick(Sender: TObject);
var
  Remessa: TRemessa;
begin
  Remessa := TRemessa.Create;
  try
    Remessa.payercpfcnpj := edtRemessaCNPJPagador.Text;

    Remessa.payments := TStringList.Create;
    Remessa.payments.Text := mmoRemessaUniqueIDs.Text;

    Remessa.complement := StrToIntDef(edtRemessaComplemento.Text, 0);

    TecnoSpeed.Remessas.Remessa := Remessa;

    if TecnoSpeed.Remessas.CriarRemessa then
    begin
      dsRemessaResposta.DataSet := TecnoSpeed.Remessas.Dts_Resposta;
      dsRemessaPagamento.DataSet := TecnoSpeed.Remessas.Dts_Pagamento;
    end
    else
      ShowMessage(TecnoSpeed.Remessas.MsgErro);

    MemoResultRemessa.Text := TecnoSpeed.Remessas.JSONResult;
  finally
    Remessa.Free;
  end;
end;

procedure TFormPrincipal.btnCancelarRemessaClick(Sender: TObject);
var
  Remessa: TRemessa;
begin
  Remessa := TRemessa.Create;
  try
    Remessa.payercpfcnpj := edtCancelarRemessaCNPJPagador.Text;

    Remessa.payments := TStringList.Create;
    Remessa.payments.Text := mmoRemessaCancelarUniqueIDs.Text;

    TecnoSpeed.Remessas.Remessa := Remessa;

    if TecnoSpeed.Remessas.CancelarRemessa then
    begin
      dsCancelarRemessaResposta.DataSet := TecnoSpeed.Remessas.Dts_Resposta;
      dsCancelarRemessaPagamento.DataSet := TecnoSpeed.Remessas.Dts_Pagamento;
    end
    else
      ShowMessage(TecnoSpeed.Remessas.MsgErro);

    MemoCancelarResultRemessa.Text := TecnoSpeed.Remessas.JSONResult;
  finally
    Remessa.Free;
  end;
end;

procedure TFormPrincipal.btnConsultarExcluirPagamentoClick(Sender: TObject);
begin
  TecnoSpeed.Pagamentos.payercpfcnpj := edtPagamentosCNPJPagador.Text;
  TecnoSpeed.Pagamentos.uniqueId := edtPagamentosUniqueID.Text;

  if rgMetodoPagamentos.ItemIndex = 0 then
  begin
    if TecnoSpeed.Pagamentos.Consultar() then
    begin
      dsPagamentosGeralPagamento.DataSet := TecnoSpeed.Pagamentos.Dts_Pagamento;
      dsPagamentosGeralBeneficiario.DataSet := TecnoSpeed.Pagamentos.Dts_Beneficiario;
      dsPagamentosGeralOcorrencias.DataSet := TecnoSpeed.Pagamentos.Dts_Ocorrencia;
      dsPagamentosGeralTAG.DataSet := TecnoSpeed.Pagamentos.Dts_Tag;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.MsgErro);

    MemoResultPagamentos.Text := TecnoSpeed.Pagamentos.JSONResult;
  end
  else
  begin
    if TecnoSpeed.Pagamentos.Excluir() then
    begin
      dsPagamentosGeralPagamento.DataSet := TecnoSpeed.Pagamentos.Dts_Pagamento;
      dsPagamentosGeralBeneficiario.DataSet := TecnoSpeed.Pagamentos.Dts_Beneficiario;
      dsPagamentosGeralOcorrencias.DataSet := TecnoSpeed.Pagamentos.Dts_Ocorrencia;
      dsPagamentosGeralTAG.DataSet := TecnoSpeed.Pagamentos.Dts_Tag;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.MsgErro);

    MemoResultPagamentos.Text := TecnoSpeed.Pagamentos.JSONResult;
  end;
end;

procedure TFormPrincipal.btnConsultarPagamentoLoteClick(Sender: TObject);
begin
  TecnoSpeed.Pagamentos.payercpfcnpj := edtPagamentosLoteCNPJPagador.Text;
  TecnoSpeed.Pagamentos.uniqueId := edtPagamentosLoteUniqueID.Text;

  if TecnoSpeed.Pagamentos.ConsultarLote() then
  begin
    dsPagamentosConsultaLotePagamento.DataSet := TecnoSpeed.Pagamentos.Dts_Pagamento;
    dsPagamentosConsultaLoteBeneficiario.DataSet := TecnoSpeed.Pagamentos.Dts_Beneficiario;
    dsPagamentosConsultaLoteOcorrencias.DataSet := TecnoSpeed.Pagamentos.Dts_Ocorrencia;
    dsPagamentosConsultaLoteTAG.DataSet := TecnoSpeed.Pagamentos.Dts_Tag;
  end
  else
    ShowMessage(TecnoSpeed.Pagamentos.MsgErro);

  MemoResultPagamentoConsultaLote.Text := TecnoSpeed.Pagamentos.JSONResult;
end;

procedure TFormPrincipal.btnConsultarRemessaClick(Sender: TObject);
var
  Remessa: TRemessa;
begin
  Remessa := TRemessa.Create;
  try
    Remessa.payercpfcnpj := edtRemessaCNPJPagador.Text;

    Remessa.uniqueId := edtConsultaRemessaUniqueID.Text;
    Remessa.dateStart := edtConsultaRemessaINI.DateTime;
    Remessa.dateEnd := edtConsultaRemessaFIM.DateTime;
    Remessa.page := StrToIntDef(edtConsultaRemessaPagina.Text, 0);
    Remessa.limit := StrToIntDef(edtConsultaRemessaLimite.Text, 0);

    TecnoSpeed.Remessas.Remessa := Remessa;

    if pcTipoConsultaRemessa.ActivePageIndex = 0 then
    begin
      if TecnoSpeed.Remessas.ConsultarPorUniqueID then
      begin
        dsConsultarRemessaResposta.DataSet := TecnoSpeed.Remessas.Dts_Resposta;
        dsConsultarRemessaPagamento.DataSet := TecnoSpeed.Remessas.Dts_Pagamento;
      end
      else
        ShowMessage(TecnoSpeed.Remessas.MsgErro);
    end
    else
    begin
      if TecnoSpeed.Remessas.ConsultarPorPeriodo then
      begin
        dsConsultarRemessaResposta.DataSet := TecnoSpeed.Remessas.Dts_Data;
        dsConsultarRemessaPagamento.DataSet := TecnoSpeed.Remessas.Dts_Meta;
      end
      else
        ShowMessage(TecnoSpeed.Remessas.MsgErro);
    end;
    MemoConsultarResultRemessa.Text := TecnoSpeed.Remessas.JSONResult;
  finally
    Remessa.Free;
  end;
end;

procedure TFormPrincipal.btnConsultarRetornoClick(Sender: TObject);
var
  Retorno: TRetorno;
begin
  Retorno := TRetorno.Create;
  try
    Retorno.payercpfcnpj := edtConsultaRetornoCNPJPagador.Text;

    Retorno.uniqueId := edtConsultaRetornoUniqueID.Text;
    Retorno.dateStart := edtConsultaRetornoINI.DateTime;
    Retorno.dateEnd := edtConsultaRetornoFIM.DateTime;
    Retorno.page := StrToIntDef(edtConsultaRetornoPagina.Text, 0);
    Retorno.limit := StrToIntDef(edtConsultaRetornoLimite.Text, 0);

    TecnoSpeed.Retornos.Retorno := Retorno;

    if pcTipoConsultaRetorno.ActivePageIndex = 0 then
    begin
      if TecnoSpeed.Retornos.ConsultarPorUniqueID then
      begin
        dsConsultarRetornoResposta.DataSet := TecnoSpeed.Retornos.Dts_Resposta;
        dsConsultarRetornoPagamento.DataSet := TecnoSpeed.Retornos.Dts_Pagamento;
      end
      else
        ShowMessage(TecnoSpeed.Retornos.MsgErro);
    end
    else
    begin
      if TecnoSpeed.Retornos.ConsultarPorPeriodo then
      begin
        dsConsultarRetornoResposta.DataSet := TecnoSpeed.Retornos.Dts_Data;
        dsConsultarRetornoPagamento.DataSet := TecnoSpeed.Retornos.Dts_Meta;
      end
      else
        ShowMessage(TecnoSpeed.Retornos.MsgErro);
    end;
    MemoConsultarResultRetorno.Text := TecnoSpeed.Retornos.JSONResult;
  finally
    Retorno.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoDARFClick(Sender: TObject);
var
  Pagamento: TDARF;
begin
  Pagamento := TDARF.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosDARFCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosDARFAccountHash.Text;
    Pagamento.revenueCode := edtPagamentosDARFCodPagamento.Text;
    Pagamento.paymentDate := edtPagamentosDARFPagamento.Date;
    Pagamento.contributorDocument := edtPagamentosDARFIdentContribuinte.Text;
    Pagamento.description := edtPagamentosDARFDescricaoPgto.Text;
    Pagamento.reportingPeriod := edtPagamentosDARFPeriodoApuracao.Date;
    Pagamento.referencePeriod := edtPagamentosDARFPeriodoReferencia.Date;
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosDARFValorJuros.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosDARFValorMulta.Text, 0);
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosDARFValorNominal.Text, 0);
    Pagamento.dueDate := edtPagamentosDARFVencimento.Date;
    Pagamento.feeAmount := StrToFloatDef(edtPagamentosDARFValorTaxa.Text, 0);
    Pagamento.otherAmount := StrToFloatDef(edtPagamentosDARFOutrosValores.Text, 0);
    Pagamento.contributorName := edtPagamentosDARFNomeContribuinte.Text;
    Pagamento.movimentCode := edtPagamentosDARFCodInstrucao.Text;

    Pagamento.tag := edtPagamentosDARFTAG.Text;

    TecnoSpeed.Pagamentos.DARF.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.DARF.CriarPagamentoDARF then
    begin
      dsPagamentosDARFPagamento.DataSet := TecnoSpeed.Pagamentos.DARF.Dts_Pagamento;
      dsPagamentosDARFTAG.DataSet := TecnoSpeed.Pagamentos.DARF.Dts_Tag;
      MemoResultPagamentoDARF.Text := TecnoSpeed.Pagamentos.DARF.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.DARF.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoDiversosClick(Sender: TObject);
var
  Pagamento: TDiversos;
begin
  Pagamento := TDiversos.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosDiversosCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosDiversosAccountHash.Text;
    Pagamento.description := edtPagamentosDiversosDescricaoPgto.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosDiversosFormaPgto.Text, 1, 2)));
    Pagamento.paymentDate := edtPagamentosDiversosPagamento.Date;
    Pagamento.dueDate := edtPagamentosDiversosVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosDiversosValorLiquido.Text, 0);
    Pagamento.rebateAmount := StrToFloatDef(edtPagamentosDiversosValorAbatimento.Text, 0);
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosDiversosValorJuros.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosDiversosValorDesconto.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosDiversosValorMulta.Text, 0);
    Pagamento.movimentCode := edtPagamentosDiversosCodigoInstrucao.Text;
    Pagamento.complementaryCode := cboPagamentosSalarioCodFinalidadeComplementar.Text;
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosDiversosTipoCompromisso.Text,
      1, 2), 0);
    Pagamento.transmissionParam := StrToIntDef(edtPagamentosDiversosParametroTransmissao.Text, 0);
    if cboPagamentosDiversosTipoChavePix.Text <> '' then
      Pagamento.pixType := Copy(cboPagamentosDiversosTipoChavePix.Text, 1, 2);
    Pagamento.pixKey := edtPagamentosDiversosChavePIX.Text;
    Pagamento.ispbCode := edtPagamentosDiversosCodISPB.Text;

    if cboPagamentosDiversosComplementoRegistro.Text <> '' then
      Pagamento.registrationComplement :=
        StrToInt(Copy(cboPagamentosDiversosComplementoRegistro.Text, 1, 2));
    Pagamento.pixUrl := edtPagamentosDiversosURLPSP.Text;
    Pagamento.pixTxid := edtPagamentosDiversosCodIdentificacaoQR.Text;
    Pagamento.tag := edtPagamentosDiversosTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosDiversosBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosDiversosBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosDiversosBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosDiversosBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosDiversosBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountOperation :=
      edtPagamentosDiversosBeneficiarioOperacaoContaBenef.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosDiversosBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit := edtPagamentosDiversosBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.street := edtPagamentosDiversosBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosDiversosBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosDiversosBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement := edtPagamentosDiversosBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosDiversosBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosDiversosBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosDiversosBeneficiarioCEP.Text;
    Pagamento.Beneficiario.accountType :=
      StrToIntDef(Copy(cboPagamentosDiversosBeneficiarioCodTipoContaBenef.Text, 1, 2), -1);

    TecnoSpeed.Pagamentos.Diversos.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.Diversos.CriarPagamentoDiversos then
    begin
      dsPagamentosDiversosPagamento.DataSet := TecnoSpeed.Pagamentos.Diversos.Dts_Pagamento;
      dsPagamentosDiversosTAG.DataSet := TecnoSpeed.Pagamentos.Diversos.Dts_Tag;
      MemoResultPagamentoDiversos.Text := TecnoSpeed.Pagamentos.Diversos.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Diversos.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoDPVATClick(Sender: TObject);
var
  Pagamento: TDPVAT;
begin
  Pagamento := TDPVAT.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosDPVATCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosDPVATAccountHash.Text;
    Pagamento.revenueCode := edtPagamentosDPVATCodPagamento.Text;
    Pagamento.paymentDate := edtPagamentosDPVATPagamento.Date;
    Pagamento.contributorDocument := edtPagamentosDPVATIdentContribuinte.Text;
    Pagamento.description := edtPagamentosDPVATDescricaoPgto.Text;
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosDPVATValorNominal.Text, 0);
    Pagamento.contributorName := edtPagamentosDPVATNomeContribuinte.Text;
    Pagamento.calculationYear := edtPagamentosDPVATAnoCalculo.Text;
    Pagamento.amount := StrToFloatDef(edtPagamentosDPVATValorTransferencia.Text, 0);
    Pagamento.dueDate := edtPagamentosDPVATVencimento.Date;
    Pagamento.municipalCode := edtPagamentosDPVATCodMunicipio.Text;
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosDPVATValorDesconto.Text, 0);
    Pagamento.city := edtPagamentosDPVATCidade.Text;
    Pagamento.state := edtPagamentosDPVATUF.Text;
    Pagamento.vehiclePlates := edtPagamentosDPVATPlacaVeiculo.Text;
    Pagamento.paymentOption := StrToInt(Copy(cboPagamentosDPVATOpPgto.Text, 1, 1));
    Pagamento.vehicleRenavam := edtPagamentosDPVATRenavam.Text;
    Pagamento.CRVLWithdrawalOption := StrToInt(Copy(cboPagamentosDPVATOpRetirada.Text, 1, 1));

    Pagamento.tag := edtPagamentosDPVATTAG.Text;

    TecnoSpeed.Pagamentos.DPVAT.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.DPVAT.CriarPagamentoDPVAT then
    begin
      dsPagamentosDPVATPagamento.DataSet := TecnoSpeed.Pagamentos.DPVAT.Dts_Pagamento;
      dsPagamentosDPVATTAG.DataSet := TecnoSpeed.Pagamentos.DPVAT.Dts_Tag;
      MemoResultPagamentoDPVAT.Text := TecnoSpeed.Pagamentos.DPVAT.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.DPVAT.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoFGTSClick(Sender: TObject);
var
  Pagamento: TFGTS;
begin
  Pagamento := TFGTS.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosFGTSCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosFGTSAccountHash.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosFGTSFormaPgto.Text, 1, 2)));
    Pagamento.description := edtPagamentosFGTSDescricaoPgto.Text;
    Pagamento.barcode := edtPagamentosFGTSBarrasPgto.Text;
    Pagamento.paymentDate := edtPagamentosFGTSPagamento.Date;
    Pagamento.dueDate := edtPagamentosFGTSVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosFGTSValorLiquido.Text, 0);
    Pagamento.contributorDocument := edtPagamentosFGTSIdentContribuinte.Text;
    Pagamento.contributorName := edtPagamentosFGTSNomeContribuinte.Text;
    Pagamento.revenueCode := edtPagamentosFGTSCodPagamento.Text;
    Pagamento.fgtsIdentifier := edtPagamentosFGTSIdentificadorFGTS.Text;
    Pagamento.sealSocialConnectivity := StrToIntDef(edtPagamentosFGTSLacre.Text, -1);
    Pagamento.sealSocialConnectivityDigit := StrToIntDef(edtPagamentosFGTSLacreDigito.Text, -1);

    Pagamento.tag := edtPagamentosFGTSTAG.Text;

    TecnoSpeed.Pagamentos.FGTS.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.FGTS.CriarPagamentoFGTS then
    begin
      dsPagamentosFGTSPagamento.DataSet := TecnoSpeed.Pagamentos.FGTS.Dts_Pagamento;
      dsPagamentosFGTSTAG.DataSet := TecnoSpeed.Pagamentos.FGTS.Dts_Tag;
      MemoResultPagamentoFGTS.Text := TecnoSpeed.Pagamentos.FGTS.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.FGTS.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoGAREClick(Sender: TObject);
var
  Pagamento: TGARE;
begin
  Pagamento := TGARE.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosGARECNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosGAREAccountHash.Text;
    Pagamento.revenueCode := edtPagamentosGARECodPagamento.Text;
    Pagamento.paymentDate := edtPagamentosGAREPagamento.Date;
    Pagamento.dueDate := edtPagamentosGAREVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosGAREValorTransferencia.Text, 0);
    Pagamento.description := edtPagamentosGAREDescricaoPgto.Text;
    Pagamento.contributorDocument := edtPagamentosGAREIdentContribuinte.Text;
    Pagamento.stateRegistration := edtPagamentosGAREInscrEstadual.Text;
    Pagamento.activeDebit := edtPagamentosGARECodDividaAtiva.Text;
    Pagamento.referencePeriod := edtPagamentosGAREReferencia.Date;
    Pagamento.installment := edtPagamentosGAREParcela.Text;
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosGAREValorJuros.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosGAREValorMulta.Text, 0);
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosGAREValorNominal.Text, 0);
    Pagamento.increaseAmount := StrToFloatDef(edtPagamentosGAREValorAcrescimo.Text, 0);
    Pagamento.honoraryAmount := StrToFloatDef(edtPagamentosGAREValorHonorarios.Text, 0);

    Pagamento.tag := edtPagamentosGARETAG.Text;

    TecnoSpeed.Pagamentos.GARE.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.GARE.CriarPagamentoGARE then
    begin
      dsPagamentosGAREPagamento.DataSet := TecnoSpeed.Pagamentos.GARE.Dts_Pagamento;
      dsPagamentosGARETAG.DataSet := TecnoSpeed.Pagamentos.GARE.Dts_Tag;
      MemoResultPagamentoGARE.Text := TecnoSpeed.Pagamentos.GARE.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.GARE.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoGPSClick(Sender: TObject);
var
  Pagamento: TGPS;
begin
  Pagamento := TGPS.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosGPSCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosGPSAccountHash.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosGPSFormaPgto.Text, 1, 2)));
    Pagamento.revenueCode := edtPagamentosGPSCodPagamento.Text;
    Pagamento.contributorDocument := edtPagamentosGPSIdentContribuinte.Text;
    Pagamento.paymentDate := edtPagamentosGPSPagamento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosGPSValorTributo.Text, 0);
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosGPSValorNominal.Text, 0);
    Pagamento.description := edtPagamentosGPSDescricaoPgto.Text;
    Pagamento.referencePeriod := edtPagamentosGPSPeriodoReferencia.Date;
    Pagamento.taxAmount := StrToFloatDef(edtPagamentosGPSValorOutrasEntidades.Text, 0);
    Pagamento.otherAmount := StrToFloatDef(edtPagamentosGPSOutrosValores.Text, 0);
    Pagamento.monetaryAdjustment := StrToFloatDef(edtPagamentosGPSValorAtuMonetaria.Text, 0);

    Pagamento.tag := edtPagamentosGPSTAG.Text;

    TecnoSpeed.Pagamentos.GPS.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.GPS.CriarPagamentoGPS then
    begin
      dsPagamentosGPSPagamento.DataSet := TecnoSpeed.Pagamentos.GPS.Dts_Pagamento;
      dsPagamentosGPSTAG.DataSet := TecnoSpeed.Pagamentos.GPS.Dts_Tag;
      MemoResultPagamentoGPS.Text := TecnoSpeed.Pagamentos.GPS.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.GPS.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoIPVAClick(Sender: TObject);
var
  Pagamento: TIPVA;
begin
  Pagamento := TIPVA.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosIPVACNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosIPVAAccountHash.Text;
    Pagamento.revenueCode := edtPagamentosIPVACodPagamento.Text;
    Pagamento.paymentDate := edtPagamentosIPVAPagamento.Date;
    Pagamento.contributorDocument := edtPagamentosIPVAIdentContribuinte.Text;
    Pagamento.description := edtPagamentosIPVADescricaoPgto.Text;
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosIPVAValorNominal.Text, 0);
    Pagamento.contributorName := edtPagamentosIPVANomeContribuinte.Text;
    Pagamento.calculationYear := edtPagamentosIPVAAnoCalculo.Text;
    Pagamento.amount := StrToFloatDef(edtPagamentosIPVAValorTransferencia.Text, 0);
    Pagamento.dueDate := edtPagamentosIPVAVencimento.Date;
    Pagamento.municipalCode := edtPagamentosIPVACodMunicipio.Text;
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosIPVAValorDesconto.Text, 0);
    Pagamento.state := edtPagamentosIPVAUF.Text;
    Pagamento.vehiclePlates := edtPagamentosIPVAPlacaVeiculo.Text;
    Pagamento.paymentOption := StrToInt(Copy(cboPagamentosIPVAOpPgto.Text, 1, 1));
    Pagamento.vehicleRenavam := edtPagamentosIPVARenavam.Text;
    Pagamento.CRVLWithdrawalOption := StrToInt(Copy(cboPagamentosIPVAOpRetirada.Text, 1, 1));

    Pagamento.tag := edtPagamentosIPVATAG.Text;

    TecnoSpeed.Pagamentos.IPVA.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.IPVA.CriarPagamentoIPVA then
    begin
      dsPagamentosIPVAPagamento.DataSet := TecnoSpeed.Pagamentos.IPVA.Dts_Pagamento;
      dsPagamentosIPVATAG.DataSet := TecnoSpeed.Pagamentos.IPVA.Dts_Tag;
      MemoResultPagamentoIPVA.Text := TecnoSpeed.Pagamentos.IPVA.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.IPVA.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoSalarioClick(Sender: TObject);
var
  Pagamento: TSalario;
begin
  Pagamento := TSalario.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosSalarioCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosSalarioAccountHash.Text;
    Pagamento.description := edtPagamentosSalarioDescricaoPgto.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosSalarioFormaPgto.Text, 1, 2)));
    Pagamento.paymentDate := edtPagamentosSalarioPagamento.Date;
    Pagamento.dueDate := edtPagamentosSalarioVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosSalarioValorTransferencia.Text, 0);
    Pagamento.rebateAmount := StrToFloatDef(edtPagamentosSalarioValorAbatimento.Text, 0);
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosSalarioValorJuros.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosSalarioValorDesconto.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosSalarioValorMulta.Text, 0);
    Pagamento.movimentCode := edtPagamentosSalarioCodigoInstrucao.Text;
    Pagamento.complementaryCode := cboPagamentosSalarioCodFinalidadeComplementar.Text;
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosSalarioTipoCompromisso.Text,
      1, 2), 0);
    Pagamento.transmissionParam := StrToIntDef(edtPagamentosSalarioParametroTransmissao.Text, 0);
    Pagamento.transferOptions := StrToIntDef(Copy(cboPagamentosSalarioBeneficiarioCodOpTransf.Text,
      1, 2), -1);
    Pagamento.tag := edtPagamentosSalarioTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosSalarioBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosSalarioBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosSalarioBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosSalarioBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosSalarioBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountOperation :=
      edtPagamentosSalarioBeneficiarioOperacaoContaBenef.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosSalarioBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit := edtPagamentosSalarioBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.street := edtPagamentosSalarioBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosSalarioBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosSalarioBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement := edtPagamentosSalarioBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosSalarioBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosSalarioBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosSalarioBeneficiarioCEP.Text;
    Pagamento.Beneficiario.accountType :=
      StrToIntDef(Copy(cboPagamentosSalarioBeneficiarioCodTipoContaBenef.Text, 1, 2), -1);

    TecnoSpeed.Pagamentos.Salario.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.Salario.CriarPagamentoSalario then
    begin
      dsPagamentosSalarioPagamento.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Pagamento;
      dsPagamentosSalarioBeneficiario.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Beneficiario;
      dsPagamentosSalarioTAG.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Tag;
      MemoResultPagamentoSalarios.Text := TecnoSpeed.Pagamentos.Salario.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Salario.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoSalarioLoteClick(Sender: TObject);
var
  Pagamento: TSalario;
begin
  Pagamento := TSalario.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosSalarioCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosSalarioAccountHash.Text;
    Pagamento.description := edtPagamentosSalarioDescricaoPgto.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosSalarioFormaPgto.Text, 1, 2)));
    Pagamento.paymentDate := edtPagamentosSalarioPagamento.Date;
    Pagamento.dueDate := edtPagamentosSalarioVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosSalarioValorTransferencia.Text, 0);
    Pagamento.rebateAmount := StrToFloatDef(edtPagamentosSalarioValorAbatimento.Text, 0);
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosSalarioValorJuros.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosSalarioValorDesconto.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosSalarioValorMulta.Text, 0);
    Pagamento.movimentCode := edtPagamentosSalarioCodigoInstrucao.Text;
    Pagamento.complementaryCode := cboPagamentosSalarioCodFinalidadeComplementar.Text;
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosSalarioTipoCompromisso.Text,
      1, 2), 0);
    Pagamento.transmissionParam := StrToIntDef(edtPagamentosSalarioParametroTransmissao.Text, 0);
    Pagamento.transferOptions := StrToIntDef(Copy(cboPagamentosSalarioBeneficiarioCodOpTransf.Text,
      1, 2), -1);
    Pagamento.tag := edtPagamentosSalarioTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosSalarioBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosSalarioBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosSalarioBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosSalarioBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosSalarioBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountOperation :=
      edtPagamentosSalarioBeneficiarioOperacaoContaBenef.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosSalarioBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit := edtPagamentosSalarioBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.street := edtPagamentosSalarioBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosSalarioBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosSalarioBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement := edtPagamentosSalarioBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosSalarioBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosSalarioBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosSalarioBeneficiarioCEP.Text;
    Pagamento.Beneficiario.accountType :=
      StrToIntDef(Copy(cboPagamentosSalarioBeneficiarioCodTipoContaBenef.Text, 1, 2), -1);

    TecnoSpeed.Pagamentos.Salario.Pagamento := Pagamento;

    TecnoSpeed.Pagamentos.Salario.Lista.Clear;
    TecnoSpeed.Pagamentos.Salario.Lista.Add(0, Pagamento);
    TecnoSpeed.Pagamentos.Salario.Lista.Add(1, Pagamento);
    TecnoSpeed.Pagamentos.Salario.Lista.Add(2, Pagamento);

    if TecnoSpeed.Pagamentos.Salario.CriarListaPagamentosSalario then
    begin
      dsPagamentosSalarioLotePagamento.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Pagamento;
      dsPagamentosSalarioLoteBeneficiario.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Beneficiario;
      dsPagamentosSalarioLoteTAG.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Tag;
      dsPagamentosSalarioLoteResposta.DataSet := TecnoSpeed.Pagamentos.Salario.Dts_Resposta;
      MemoResultPagamentoSalariosLote.Text := TecnoSpeed.Pagamentos.Salario.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Salario.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoTituloClick(Sender: TObject);
var
  Pagamento: TTitulo;
begin
  Pagamento := TTitulo.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosTituloCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosTituloAccountHash.Text;
    Pagamento.paymentForm := IntToStr(StrToInt(Copy(cboPagamentosTituloFormaPgto.Text, 1, 2)));
    Pagamento.description := edtPagamentosTituloDescricaoPgto.Text;
    Pagamento.barcode := edtPagamentosTituloBarrasPgto.Text;
    Pagamento.dueDate := edtPagamentosTituloVencimento.Date;
    Pagamento.paymentDate := edtPagamentosTituloPagamento.Date;
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosTituloValorNominal.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosTituloValorDesconto.Text, 0);
    Pagamento.feeAmount := StrToFloatDef(edtPagamentosTituloValorJuros.Text, 0);
    Pagamento.amount := StrToFloatDef(edtPagamentosTituloValorLiquido.Text, 0);
    Pagamento.movimentCode := edtPagamentosTituloCodigoInstrucao.Text;
    Pagamento.avalistaName := edtPagamentosTituloNomeAvalista.Text;
    Pagamento.avalistaCpfCnpj := edtPagamentosTituloCPFCNPJAvalista.Text;
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosTituloTipoCompromisso.Text, 1, 2), 0);
    Pagamento.transmissionParam := StrToIntDef(edtPagamentosTituloParametroTransmissao.Text, 0);
    Pagamento.tag := edtPagamentosTituloTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosTituloBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosTituloBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosTituloBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosTituloBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosTituloBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosTituloBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit := edtPagamentosTituloBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.accountDac := edtPagamentosTituloBeneficiarioDAC.Text;
    Pagamento.Beneficiario.street := edtPagamentosTituloBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosTituloBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosTituloBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement := edtPagamentosTituloBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosTituloBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosTituloBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosTituloBeneficiarioCEP.Text;

    TecnoSpeed.Pagamentos.Titulo.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.Titulo.CriarPagamentoTitulo then
    begin
      dsPagamentosTituloPagamento.DataSet := TecnoSpeed.Pagamentos.Titulo.Dts_Pagamento;
      dsPagamentosTituloBeneficiario.DataSet := TecnoSpeed.Pagamentos.Titulo.Dts_Beneficiario;
      dsPagamentosTituloTAG.DataSet := TecnoSpeed.Pagamentos.Titulo.Dts_Tag;
      MemoResultPagamentoTitulo.Text := TecnoSpeed.Pagamentos.Titulo.JSONResult;

    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Titulo.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoTransferenciaClick(Sender: TObject);
var
  Pagamento: TTransferencia;
begin
  Pagamento := TTransferencia.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosTransferenciaCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosTransferenciaAccountHash.Text;
    Pagamento.description := edtPagamentosTransferenciaDescricaoPgto.Text;
    Pagamento.paymentForm :=
      IntToStr(StrToInt(Copy(cboPagamentosTransferenciaFormaPgto.Text, 1, 2)));
    Pagamento.paymentDate := edtPagamentosTransferenciaPagamento.Date;
    Pagamento.dueDate := edtPagamentosTransferenciaVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosTransferenciaValorTransferencia.Text, 0);
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosTransferenciaValorNominal.Text, 0);
    Pagamento.rebateAmount := StrToFloatDef(edtPagamentosTransferenciaValorAbatimento.Text, 0);
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosTransferenciaValorJuros.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosTransferenciaValorDesconto.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosTransferenciaValorMulta.Text, 0);
    Pagamento.compensation := StrToIntDef(Copy(cboPagamentosTransferenciaCodCamara.Text, 1, 1), -1);
    Pagamento.movimentCode := edtPagamentosTransferenciaCodigoInstrucao.Text;
    Pagamento.complementaryCode := cboPagamentosTransferenciaCodFinalidadeComplementar.Text;
    Pagamento.installmentForm :=
      StrToIntDef(Copy(cboPagamentosTransferenciaCodIndicadorFormaPag.Text, 1, 1), 0);
    Pagamento.periodicDueDate := StrToIntDef(edtPagamentosTransferenciaPeriodoDiaVenc.Text, 0);
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosTransferenciaTipoCompromisso.Text,
      1, 2), 0);
    Pagamento.transmissionParam :=
      StrToIntDef(edtPagamentosTransferenciaParametroTransmissao.Text, 0);
    Pagamento.tag := edtPagamentosTransferenciaTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosTransferenciaBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosTransferenciaBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosTransferenciaBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosTransferenciaBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosTransferenciaBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountOperation :=
      edtPagamentosTransferenciaBeneficiarioOperacaoContaBenef.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosTransferenciaBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit :=
      edtPagamentosTransferenciaBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.street := edtPagamentosTransferenciaBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosTransferenciaBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosTransferenciaBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement :=
      edtPagamentosTransferenciaBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosTransferenciaBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosTransferenciaBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosTransferenciaBeneficiarioCEP.Text;
    Pagamento.Beneficiario.accountType :=
      StrToIntDef(Copy(cboPagamentosTransferenciaBeneficiarioCodTipoContaBenef.Text, 1, 2), -1);
    Pagamento.Beneficiario.transferOptions :=
      StrToIntDef(Copy(cboPagamentosTransferenciaBeneficiarioCodOpTransf.Text, 1, 2), -1);
    TecnoSpeed.Pagamentos.Transferencia.Pagamento := Pagamento;

    if TecnoSpeed.Pagamentos.Transferencia.CriarPagamentoTransferencia then
    begin
      dsPagamentosTransferenciaPagamento.DataSet :=
        TecnoSpeed.Pagamentos.Transferencia.Dts_Pagamento;
      dsPagamentosTransferenciaBeneficiario.DataSet :=
        TecnoSpeed.Pagamentos.Transferencia.Dts_Beneficiario;
      dsPagamentosTransferenciaTAG.DataSet := TecnoSpeed.Pagamentos.Transferencia.Dts_Tag;
      MemoResultPagamentoTransferencia.Text := TecnoSpeed.Pagamentos.Transferencia.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Transferencia.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.btnCriarPagamentoTransferenciaLoteClick(Sender: TObject);
var
  Pagamento: TTransferencia;
begin
  Pagamento := TTransferencia.Create;
  try
    Pagamento.payercpfcnpj := edtPagamentosTransferenciaCNPJPagador.Text;
    Pagamento.accountHash := edtPagamentosTransferenciaAccountHash.Text;
    Pagamento.description := edtPagamentosTransferenciaDescricaoPgto.Text;
    Pagamento.paymentForm :=
      IntToStr(StrToInt(Copy(cboPagamentosTransferenciaFormaPgto.Text, 1, 2)));
    Pagamento.paymentDate := edtPagamentosTransferenciaPagamento.Date;
    Pagamento.dueDate := edtPagamentosTransferenciaVencimento.Date;
    Pagamento.amount := StrToFloatDef(edtPagamentosTransferenciaValorTransferencia.Text, 0);
    Pagamento.nominalAmount := StrToFloatDef(edtPagamentosTransferenciaValorNominal.Text, 0);
    Pagamento.rebateAmount := StrToFloatDef(edtPagamentosTransferenciaValorAbatimento.Text, 0);
    Pagamento.interestAmount := StrToFloatDef(edtPagamentosTransferenciaValorJuros.Text, 0);
    Pagamento.discountAmount := StrToFloatDef(edtPagamentosTransferenciaValorDesconto.Text, 0);
    Pagamento.fineAmount := StrToFloatDef(edtPagamentosTransferenciaValorMulta.Text, 0);
    Pagamento.compensation := StrToIntDef(Copy(cboPagamentosTransferenciaCodCamara.Text, 1, 1), -1);
    Pagamento.movimentCode := edtPagamentosTransferenciaCodigoInstrucao.Text;
    Pagamento.complementaryCode := cboPagamentosTransferenciaCodFinalidadeComplementar.Text;
    Pagamento.installmentForm :=
      StrToIntDef(Copy(cboPagamentosTransferenciaCodIndicadorFormaPag.Text, 1, 1), 0);
    Pagamento.periodicDueDate := StrToIntDef(edtPagamentosTransferenciaPeriodoDiaVenc.Text, 0);
    Pagamento.compromiseType := StrToIntDef(Copy(cboPagamentosTransferenciaTipoCompromisso.Text,
      1, 2), 0);
    Pagamento.transmissionParam :=
      StrToIntDef(edtPagamentosTransferenciaParametroTransmissao.Text, 0);
    Pagamento.tag := edtPagamentosTransferenciaTAG.Text;
    Pagamento.Beneficiario.name := edtPagamentosTransferenciaBeneficiarioNome.Text;
    Pagamento.Beneficiario.cpfCnpj := edtPagamentosTransferenciaBeneficiarioCPFCNPJ.Text;
    Pagamento.Beneficiario.bankCode :=
      IntToStr(StrToInt(Copy(cboPagamentosTransferenciaBeneficiarioCodBanco.Text, 1, 2)));
    Pagamento.Beneficiario.agency := edtPagamentosTransferenciaBeneficiarioAgencia.Text;
    Pagamento.Beneficiario.agencyDigit := edtPagamentosTransferenciaBeneficiarioAgenciaDigito.Text;
    Pagamento.Beneficiario.accountOperation :=
      edtPagamentosTransferenciaBeneficiarioOperacaoContaBenef.Text;
    Pagamento.Beneficiario.accountNumber := edtPagamentosTransferenciaBeneficiarioConta.Text;
    Pagamento.Beneficiario.accountNumberDigit :=
      edtPagamentosTransferenciaBeneficiarioContaDigito.Text;
    Pagamento.Beneficiario.street := edtPagamentosTransferenciaBeneficiarioRua.Text;
    Pagamento.Beneficiario.addressNumber := edtPagamentosTransferenciaBeneficiarioRuaNumero.Text;
    Pagamento.Beneficiario.neighborhood := edtPagamentosTransferenciaBeneficiarioBairro.Text;
    Pagamento.Beneficiario.addressComplement :=
      edtPagamentosTransferenciaBeneficiarioComplemento.Text;
    Pagamento.Beneficiario.city := edtPagamentosTransferenciaBeneficiarioCidade.Text;
    Pagamento.Beneficiario.state := edtPagamentosTransferenciaBeneficiarioUF.Text;
    Pagamento.Beneficiario.zipcode := edtPagamentosTransferenciaBeneficiarioCEP.Text;
    Pagamento.Beneficiario.accountType :=
      StrToIntDef(Copy(cboPagamentosTransferenciaBeneficiarioCodTipoContaBenef.Text, 1, 2), -1);
    Pagamento.Beneficiario.transferOptions :=
      StrToIntDef(Copy(cboPagamentosTransferenciaBeneficiarioCodOpTransf.Text, 1, 2), -1);
    TecnoSpeed.Pagamentos.Transferencia.Pagamento := Pagamento;

    TecnoSpeed.Pagamentos.Transferencia.Lista.Clear;
    TecnoSpeed.Pagamentos.Transferencia.Lista.Add(0, Pagamento);
    TecnoSpeed.Pagamentos.Transferencia.Lista.Add(1, Pagamento);
    TecnoSpeed.Pagamentos.Transferencia.Lista.Add(2, Pagamento);

    if TecnoSpeed.Pagamentos.Transferencia.CriarListaPagamentosTransferencia then
    begin
      dsPagamentosTransferenciaLotePagamento.DataSet :=
        TecnoSpeed.Pagamentos.Transferencia.Dts_Pagamento;
      dsPagamentosTransferenciaLoteBeneficiario.DataSet :=
        TecnoSpeed.Pagamentos.Transferencia.Dts_Beneficiario;
      dsPagamentosTransferenciaLoteTAG.DataSet := TecnoSpeed.Pagamentos.Transferencia.Dts_Tag;
      dsPagamentosTransferenciaLoteResposta.DataSet :=
        TecnoSpeed.Pagamentos.Transferencia.Dts_Resposta;
      MemoResultPagamentoTransferenciaLote.Text := TecnoSpeed.Pagamentos.Transferencia.JSONResult;
    end
    else
      ShowMessage(TecnoSpeed.Pagamentos.Transferencia.MsgErro);
  finally
    Pagamento.Free;
  end;
end;

procedure TFormPrincipal.Button1Click(Sender: TObject);
var
  Pagador: TPagador;
begin
  Pagador := TPagador.Create;
  try
    Pagador.cpfCnpj := edtConsultarPagador.Text;

    TecnoSpeed.Pagadores.Pagador := Pagador;
    if edtConsultarPagador.Text <> '' then
    begin
      if TecnoSpeed.Pagadores.Consultar() then
      begin
        dsPagador.DataSet := TecnoSpeed.Pagadores.Dts_Pagadores;
        MemoResultPagador.Text := TecnoSpeed.Pagadores.JSONResult;
      end
      else
        ShowMessage(TecnoSpeed.Pagadores.MsgErro);
    end
    else
    begin
      if TecnoSpeed.Pagadores.Listar then
      begin
        dsPagador.DataSet := TecnoSpeed.Pagadores.Dts_Pagadores;
        MemoResultPagador.Text := TecnoSpeed.Pagadores.JSONResult;
      end
      else
        ShowMessage(TecnoSpeed.Pagadores.MsgErro);
    end;
  finally
    Pagador.Free;
  end;
end;

procedure TFormPrincipal.Button2Click(Sender: TObject);
var
  Conta: TConta;
begin
  Conta := TConta.Create;
  try
    Conta.payercpfcnpj := edtContasCNPJPagador.Text;
    Conta.accountHash := edtConsultarConta.Text;

    TecnoSpeed.Contas.Conta := Conta;
    if edtConsultarConta.Text <> '' then
    begin
      if TecnoSpeed.Contas.Consultar() then
      begin
        dsContas.DataSet := TecnoSpeed.Contas.Dts_Contas;
        MemoResultContas.Text := TecnoSpeed.Contas.JSONResult;
      end
      else
        ShowMessage(TecnoSpeed.Contas.MsgErro);
    end
    else
    begin
      if TecnoSpeed.Contas.Listar() then
      begin
        dsContas.DataSet := TecnoSpeed.Contas.Dts_Contas;
        MemoResultContas.Text := TecnoSpeed.Contas.JSONResult;
      end
      else
        ShowMessage(TecnoSpeed.Contas.MsgErro);
    end;
  finally
    Conta.Free;
  end;
end;

procedure TFormPrincipal.btnDownloadRemessaClick(Sender: TObject);
var
  Remessa: TRemessa;
  ArqRemessa: TStrings;
begin
  Remessa := TRemessa.Create;
  try
    Remessa.payercpfcnpj := edtDownloadRemessaCNPJPagador.Text;
    Remessa.uniqueId := edtDownloadRemessaUniqueID.Text;
    TecnoSpeed.Remessas.Remessa := Remessa;

    if TecnoSpeed.Remessas.Download then
    begin
      SaveDialog1.FileName := FormatDateTime('yyyymmddhhnnsszzz', now) + '_Remessa.rem';
      if SaveDialog1.Execute then
      begin
        ArqRemessa := TStringList.Create;
        try
          try
            ArqRemessa.Text := TecnoSpeed.Remessas.JSONResult;
            ArqRemessa.SaveToFile(SaveDialog1.FileName);
            ShowMessage('Arquivo salvo com sucesso em: ' + ExtractFilePath(SaveDialog1.FileName));
          except
            on E: Exception do
              ShowMessage(E.Message);
          end;
        finally
          FreeAndNil(ArqRemessa);
        end;
      end;
    end
    else
      ShowMessage(TecnoSpeed.Remessas.MsgErro);

    MemoBaixarResultRemessa.Text := TecnoSpeed.Remessas.JSONResult;
  finally
    Remessa.Free;
  end;
end;

procedure TFormPrincipal.btnDownloadRetornoClick(Sender: TObject);
var
  Retorno: TRetorno;
  ArqRetorno: TStrings;
begin
  Retorno := TRetorno.Create;
  try
    Retorno.payercpfcnpj := edtDownloadRetornoCNPJPagador.Text;
    Retorno.uniqueId := edtDownloadRetornoUniqueID.Text;
    TecnoSpeed.Retornos.Retorno := Retorno;

    if TecnoSpeed.Retornos.Download then
    begin
      SaveDialog1.FileName := FormatDateTime('yyyymmddhhnnsszzz', now) + '_Retorno.ret';
      if SaveDialog1.Execute then
      begin
        ArqRetorno := TStringList.Create;
        try
          try
            ArqRetorno.Text := TecnoSpeed.Retornos.JSONResult;
            ArqRetorno.SaveToFile(SaveDialog1.FileName);
            ShowMessage('Arquivo salvo com sucesso em: ' + ExtractFilePath(SaveDialog1.FileName));
          except
            on E: Exception do
              ShowMessage(E.Message);
          end;
        finally
          FreeAndNil(ArqRetorno);
        end;
      end;
    end
    else
      ShowMessage(TecnoSpeed.Retornos.MsgErro);

    MemoBaixarResultRetorno.Text := TecnoSpeed.Retornos.JSONResult;
  finally
    Retorno.Free;
  end;
end;

procedure TFormPrincipal.btnEnviarRetornoClick(Sender: TObject);
var
  Retorno: TRetorno;
begin
  Retorno := TRetorno.Create;
  try
    Retorno.payercpfcnpj := edtEnviarRetornoCNPJPagador.Text;
    Retorno.retfile := edtArquivoRetorno.Text;

    TecnoSpeed.Retornos.Retorno := Retorno;

    if TecnoSpeed.Retornos.Enviar then
    begin
      dsEnviarRetornoResposta.DataSet := TecnoSpeed.Retornos.Dts_Resposta;
    end
    else
      ShowMessage(TecnoSpeed.Retornos.MsgErro);

    MemoResultEnviarRetorno.Text := TecnoSpeed.Retornos.JSONResult;
  finally
    Retorno.Free;
  end;
end;

procedure TFormPrincipal.btnConsultarBilhetagemClick(Sender: TObject);
var
  Bilhetagem: TBilhetagem;
begin
  Bilhetagem := TBilhetagem.Create;
  try
    if chkSemDataBilhetagem.Checked then
    begin
      Bilhetagem.data_inicial := 0;
      Bilhetagem.data_final := 0;
    end
    else
    begin
      Bilhetagem.data_inicial := edtConsultaBilhetagemINI.Date;
      Bilhetagem.data_final := edtConsultaBilhetagemFIM.Date;
    end;

    Bilhetagem.limit := StrToIntDef(edtConsultaBilhetagemLimite.Text, 0);
    Bilhetagem.page := StrToIntDef(edtConsultaBilhetagemPagina.Text, 0);

    TecnoSpeed.Bilhetagens.Bilhetagem := Bilhetagem;

    if TecnoSpeed.Bilhetagens.Consultar then
    begin
      dsConsultarBilhetagemResposta.DataSet := TecnoSpeed.Bilhetagens.Dts_Resposta;
      dsConsultarBilhetagemPagadores.DataSet := TecnoSpeed.Bilhetagens.Dts_Pagadores;
      dsConsultarBilhetagemPagamentos.DataSet := TecnoSpeed.Bilhetagens.Dts_Pagamento;
    end
    else
      ShowMessage(TecnoSpeed.Bilhetagens.MsgErro);

    MemoResultConsultarBilhetagem.Text := TecnoSpeed.Bilhetagens.JSONResult;
  finally
    Bilhetagem.Free;
  end;
end;

procedure TFormPrincipal.btnConsultarComprovanteClick(Sender: TObject);
var
  Comprovante: TComprovante;
begin
  Comprovante := TComprovante.Create;
  try
    Comprovante.payercpfcnpj := edtComprovanteCNPJPagador.Text;
    Comprovante.uniqueId := edtComprovanteUniqueIDSolicitado.Text;

    TecnoSpeed.Comprovantes.Comprovante := Comprovante;

    if TecnoSpeed.Comprovantes.BaixarComprovante then
    begin
      dsConsultarComprovanteResposta.DataSet := TecnoSpeed.Comprovantes.Dts_Resposta;
      dsConsultarComprovantePagamento.DataSet := TecnoSpeed.Comprovantes.Dts_Pagamento;

      if TecnoSpeed.Comprovantes.ArqComprovante <> '' then
        ShowMessage('O Comprovante foi salvo em: ' + TecnoSpeed.Comprovantes.ArqComprovante)
    end
    else
      ShowMessage(TecnoSpeed.Comprovantes.MsgErro);

    MemoResultConsultarComprovante.Text := TecnoSpeed.Comprovantes.JSONResult;
  finally
    Comprovante.Free;
  end;
end;

procedure TFormPrincipal.CarregarConfig();
begin
  rgAmbiente.ItemIndex := TecnoSpeed.Config.Ambiente;
  edtCNPJSH.Text := TecnoSpeed.Config.CNPJSH;
  edtTOKENSH.Text := TecnoSpeed.Config.TokenSH;
  edtCNPJCEDENTE.Text := TecnoSpeed.Config.CNPJCedente;
end;

procedure TFormPrincipal.chkSemDataBilhetagemClick(Sender: TObject);
begin
  if chkSemDataBilhetagem.Checked then
    pnlDadosDataBilhetage.Height := 0
  else
    pnlDadosDataBilhetage.Height := 108;
end;

procedure TFormPrincipal.GravarConfig(Sender: TObject);
var
  INI: TIniFile;
  IniName: String;
begin
  IniName := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0))) + 'config.ini';
  INI := TIniFile.Create(IniName);
  try
    if Sender is TEdit then
      INI.WriteString('APIPagamentos', UpperCase(Copy(TEdit(Sender).name, 4,
        Length(TEdit(Sender).name))), TEdit(Sender).Text)
    else
      INI.WriteInteger('APIPagamentos', UpperCase(Copy(TRadioGroup(Sender).name, 3,
        Length(TRadioGroup(Sender).name))), TRadioGroup(Sender).ItemIndex);
  finally
    INI.Free;
  end;
end;

procedure TFormPrincipal.rgmetodoContasClick(Sender: TObject);
begin
  lblContasAccountHash.Visible := rgmetodoContas.ItemIndex > 0;
  edtContasAccountHash.Visible := lblContasAccountHash.Visible;

  case rgmetodoContas.ItemIndex of
    0:
      begin
        btnCadastrarAlterarConta.Caption := 'Cadastrar';
      end;
    1:
      begin
        btnCadastrarAlterarConta.Caption := 'Atualizar'
      end;
    2:
      begin
        btnCadastrarAlterarConta.Caption := 'Excluir'
      end;
  end;
end;

procedure TFormPrincipal.rgmetodoPagadorClick(Sender: TObject);
begin
  case rgmetodoPagador.ItemIndex of
    0:
      begin
        btnCadastrarAlterarPagador.Caption := 'Cadastrar';
      end;
    1:
      begin
        btnCadastrarAlterarPagador.Caption := 'Atualizar'
      end;
  end;
end;

procedure TFormPrincipal.rgMetodoPagamentosClick(Sender: TObject);
begin
  case rgMetodoPagamentos.ItemIndex of
    0:
      begin
        btnConsultarExcluirPagamento.Caption := 'Consultar';
      end;
    1:
      begin
        btnConsultarExcluirPagamento.Caption := 'Excluir'
      end;
  end;
end;

procedure TFormPrincipal.rgmetodoWebhooksClick(Sender: TObject);
begin
  lblWebhooksAccountHash.Visible := rgmetodoWebhooks.ItemIndex > 0;
  edtWebhooksAccountHash.Visible := lblWebhooksAccountHash.Visible;

  case rgmetodoWebhooks.ItemIndex of
    0:
      begin
        btnCadastrarAlterarWebhook.Caption := 'Cadastrar';
      end;
    1:
      begin
        btnCadastrarAlterarWebhook.Caption := 'Atualizar'
      end;
    2:
      begin
        btnCadastrarAlterarWebhook.Caption := 'Excluir'
      end;
  end;
end;

end.
