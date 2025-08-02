program IntegradorTecnoSpeed;

uses
  Vcl.Forms,
  Vcl.Themes,
  Vcl.Styles,
  IntegradorTecnoSpeed.View.Principal in 'src\View\IntegradorTecnoSpeed.View.Principal.pas' {FormPrincipal},
  IntegradorTecnoSpeed.Model.uPagador in 'src\Model\IntegradorTecnoSpeed.Model.uPagador.pas',
  IntegradorTecnoSpeed.Model.uConta in 'src\Model\IntegradorTecnoSpeed.Model.uConta.pas',
  IntegradorTecnoSpeed.Model.uBeneficiario in 'src\Model\IntegradorTecnoSpeed.Model.uBeneficiario.pas',
  IntegradorTecnoSpeed.Model.uTitulo in 'src\Model\IntegradorTecnoSpeed.Model.uTitulo.pas',
  IntegradorTecnoSpeed.Model.uTransferencia in 'src\Model\IntegradorTecnoSpeed.Model.uTransferencia.pas',
  IntegradorTecnoSpeed.Model.uSalario in 'src\Model\IntegradorTecnoSpeed.Model.uSalario.pas',
  IntegradorTecnoSpeed.Model.uGare in 'src\Model\IntegradorTecnoSpeed.Model.uGare.pas',
  IntegradorTecnoSpeed.Model.uIPVA in 'src\Model\IntegradorTecnoSpeed.Model.uIPVA.pas',
  IntegradorTecnoSpeed.Model.uDPVAT in 'src\Model\IntegradorTecnoSpeed.Model.uDPVAT.pas',
  IntegradorTecnoSpeed.Model.uDARF in 'src\Model\IntegradorTecnoSpeed.Model.uDARF.pas',
  IntegradorTecnoSpeed.Model.uGPS in 'src\Model\IntegradorTecnoSpeed.Model.uGPS.pas',
  IntegradorTecnoSpeed.Model.uFGTS in 'src\Model\IntegradorTecnoSpeed.Model.uFGTS.pas',
  IntegradorTecnoSpeed.Model.uDiversos in 'src\Model\IntegradorTecnoSpeed.Model.uDiversos.pas',
  IntegradorTecnoSpeed.Model.uRemessa in 'src\Model\IntegradorTecnoSpeed.Model.uRemessa.pas',
  IntegradorTecnoSpeed.Model.uRetorno in 'src\Model\IntegradorTecnoSpeed.Model.uRetorno.pas',
  IntegradorTecnoSpeed.Model.uComprovante in 'src\Model\IntegradorTecnoSpeed.Model.uComprovante.pas',
  IntegradorTecnoSpeed.Model.uBilhetagem in 'src\Model\IntegradorTecnoSpeed.Model.uBilhetagem.pas',
  IntegradorTecnoSpeed.Model.uWebhook in 'src\Model\IntegradorTecnoSpeed.Model.uWebhook.pas',
  IntegradorTecnoSpeed.Controller.Bilhetagem in 'src\Controller\IntegradorTecnoSpeed.Controller.Bilhetagem.pas',
  IntegradorTecnoSpeed.Controller.Comprovante in 'src\Controller\IntegradorTecnoSpeed.Controller.Comprovante.pas',
  IntegradorTecnoSpeed.Controller.Conta in 'src\Controller\IntegradorTecnoSpeed.Controller.Conta.pas',
  IntegradorTecnoSpeed.Controller.Pagador in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagador.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.DARF in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.DARF.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.Diversos in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.Diversos.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.DPVAT in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.DPVAT.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.FGTS in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.FGTS.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.GARE in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.GARE.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.GPS in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.GPS.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.IPVA in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.IPVA.pas',
  IntegradorTecnoSpeed.Controller.Pagamento in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.Salarios in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.Salarios.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.Titulo in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.Titulo.pas',
  IntegradorTecnoSpeed.Controller.Pagamento.Transferencia in 'src\Controller\IntegradorTecnoSpeed.Controller.Pagamento.Transferencia.pas',
  IntegradorTecnoSpeed.Controller in 'src\Controller\IntegradorTecnoSpeed.Controller.pas',
  IntegradorTecnoSpeed.Controller.Remessa in 'src\Controller\IntegradorTecnoSpeed.Controller.Remessa.pas',
  IntegradorTecnoSpeed.Controller.Retorno in 'src\Controller\IntegradorTecnoSpeed.Controller.Retorno.pas',
  IntegradorTecnoSpeed.Controller.Webhooks in 'src\Controller\IntegradorTecnoSpeed.Controller.Webhooks.pas',
  IntegradorTecnoSpeed.Services.Conta in 'src\Model\Services\IntegradorTecnoSpeed.Services.Conta.pas' {DM_Conta: TDataModule},
  IntegradorTecnoSpeed.Services.Pagador in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagador.pas' {DM_Pagador: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.DARF in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.DARF.pas' {DM_DARF: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.Diversos in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.Diversos.pas' {DM_Diversos: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.DPVAT in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.DPVAT.pas' {DM_DPVAT: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.FGTS in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.FGTS.pas' {DM_FGTS: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.GARE in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.GARE.pas' {DM_GARE: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.GPS in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.GPS.pas' {DM_GPS: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.IPVA in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.IPVA.pas' {DM_IPVA: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.pas' {DM_Pagamentos: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.Salarios in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.Salarios.pas' {DM_Salarios: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.Titulo in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.Titulo.pas' {DM_Titulo: TDataModule},
  IntegradorTecnoSpeed.Services.Pagamentos.Transferencia in 'src\Model\Services\IntegradorTecnoSpeed.Services.Pagamentos.Transferencia.pas' {DM_Transferencia: TDataModule},
  IntegradorTecnoSpeed.Services.Remessa in 'src\Model\Services\IntegradorTecnoSpeed.Services.Remessa.pas' {DM_Remessa: TDataModule},
  IntegradorTecnoSpeed.Services.Retorno in 'src\Model\Services\IntegradorTecnoSpeed.Services.Retorno.pas' {DM_Retorno: TDataModule},
  IntegradorTecnoSpeed.Services.Webhooks in 'src\Model\Services\IntegradorTecnoSpeed.Services.Webhooks.pas' {DM_Webhooks: TDataModule},
  IntegradorTecnoSpeed.Services.Bilhetagem in 'src\Model\Services\IntegradorTecnoSpeed.Services.Bilhetagem.pas' {DM_Bilhetagem: TDataModule},
  IntegradorTecnoSpeed.Services.Comprovante in 'src\Model\Services\IntegradorTecnoSpeed.Services.Comprovante.pas' {DM_Comprovante: TDataModule},
  IntegradorTecnoSpeed.Config in 'src\Model\Config\IntegradorTecnoSpeed.Config.pas';

{$R *.res}

begin
  ReportMemoryLeaksOnShutdown := True;

  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFormPrincipal, FormPrincipal);
  Application.CreateForm(TDM_Conta, DM_Conta);
  Application.CreateForm(TDM_Pagador, DM_Pagador);
  Application.CreateForm(TDM_DARF, DM_DARF);
  Application.CreateForm(TDM_Diversos, DM_Diversos);
  Application.CreateForm(TDM_DPVAT, DM_DPVAT);
  Application.CreateForm(TDM_FGTS, DM_FGTS);
  Application.CreateForm(TDM_GARE, DM_GARE);
  Application.CreateForm(TDM_GPS, DM_GPS);
  Application.CreateForm(TDM_IPVA, DM_IPVA);
  Application.CreateForm(TDM_Pagamentos, DM_Pagamentos);
  Application.CreateForm(TDM_Salarios, DM_Salarios);
  Application.CreateForm(TDM_Titulo, DM_Titulo);
  Application.CreateForm(TDM_Transferencia, DM_Transferencia);
  Application.CreateForm(TDM_Remessa, DM_Remessa);
  Application.CreateForm(TDM_Retorno, DM_Retorno);
  Application.CreateForm(TDM_Webhooks, DM_Webhooks);
  Application.CreateForm(TDM_Conta, DM_Conta);
  Application.CreateForm(TDM_Pagador, DM_Pagador);
  Application.CreateForm(TDM_DARF, DM_DARF);
  Application.CreateForm(TDM_Diversos, DM_Diversos);
  Application.CreateForm(TDM_DPVAT, DM_DPVAT);
  Application.CreateForm(TDM_FGTS, DM_FGTS);
  Application.CreateForm(TDM_GARE, DM_GARE);
  Application.CreateForm(TDM_GPS, DM_GPS);
  Application.CreateForm(TDM_IPVA, DM_IPVA);
  Application.CreateForm(TDM_Pagamentos, DM_Pagamentos);
  Application.CreateForm(TDM_Salarios, DM_Salarios);
  Application.CreateForm(TDM_Titulo, DM_Titulo);
  Application.CreateForm(TDM_Transferencia, DM_Transferencia);
  Application.CreateForm(TDM_Remessa, DM_Remessa);
  Application.CreateForm(TDM_Retorno, DM_Retorno);
  Application.CreateForm(TDM_Webhooks, DM_Webhooks);
  Application.CreateForm(TDM_Bilhetagem, DM_Bilhetagem);
  Application.CreateForm(TDM_Comprovante, DM_Comprovante);
  Application.Run;
end.
