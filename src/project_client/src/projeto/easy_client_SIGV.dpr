program easy_client_SIGV;

uses
  System.StartUpCopy,
  FMX.Forms,
  easy.sigv.menu.principal in '..\admin\easy.sigv.menu.principal.pas' {easySigvMenuPrincipal},
  easy.sigv.cadastros in '..\admin\cadastros\easy.sigv.cadastros.pas' {easySigvCadastros},
  easy.sigv.frame.padrao in '..\template\easy.sigv.frame.padrao.pas' {FramePadrao: TFrame},
  uFrameManager in '..\..\..\..\comun\uFrameManager.pas',
  easy.sigv.pesquisa.ministerios in '..\admin\cadastros\ministerios\easy.sigv.pesquisa.ministerios.pas' {easySigvPesquisaMinisterios: TFrame},
  uSessionBase in '..\..\Utils\uSessionBase.pas',
  Providers.Frames.Base in '..\template\Providers.Frames.Base.pas' {FrameBase: TFrame},
  Providers.Frames.Base.View in '..\template\Providers.Frames.Base.View.pas' {FrameBaseView: TFrame},
  Providers.Models.Token in '..\..\Utils\providers\models\Providers.Models.Token.pas',
  Providers.Session in '..\..\Utils\providers\Providers.Session.pas',
  Providers.Aguarde.Frame in '..\..\..\..\comun\aguarde\Providers.Aguarde.Frame.pas' {FrameAguarde: TFrame},
  Providers.Aguarde in '..\..\..\..\comun\aguarde\Providers.Aguarde.pas',
  Services.Base in '..\..\Utils\services\Services.Base.pas' {ServiceBase: TDataModule},
  services.utils in '..\..\Utils\services\services.utils.pas',
  Services.Base.Cadastro in '..\..\Utils\services\Services.Base.Cadastro.pas' {SevicesBaseCadastro: TDataModule},
  services.voluntarios in '..\admin\cadastros\voluntarios\services\services.voluntarios.pas' {SevicesVoluntarios: TDataModule},
  DAO.Connection in '..\..\Utils\DAO.Connection.pas',
  uFunctions in '..\..\Utils\uFunctions.pas',
  ToastMessage in '..\..\..\..\comun\ToastMessage.pas',
  easy.sigv.frame.padrao.cadastro in '..\template\easy.sigv.frame.padrao.cadastro.pas' {FramePadraoCadastro: TFrame},
  easy.sigv.cadastro.voluntarios in '..\admin\cadastros\voluntarios\easy.sigv.cadastro.voluntarios.pas' {easySigvCadastroVoluntarios: TFrame},
  cep.model.viacep in '..\..\model\viaCep\cep.model.viacep.pas',
  cep.model.factory in '..\..\model\cep.model.factory.pas',
  cep.model.interfaces in '..\..\model\cep.model.interfaces.pas',
  uFormat in '..\..\..\..\comun\uFormat.pas',
  Form.View.Mensagem in '..\..\Utils\Form.View.Mensagem.pas' {FormViewMensagem},
  services.ministerios in '..\admin\cadastros\ministerios\services\services.ministerios.pas' {SevicesMinisterios: TDataModule},
  easy.sigv.pesquisa.voluntarios in '..\admin\cadastros\voluntarios\easy.sigv.pesquisa.voluntarios.pas' {easySigvPesquisaVoluntarios: TFrame};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TeasySigvMenuPrincipal, easySigvMenuPrincipal);
  Application.Run;
end.
