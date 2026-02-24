unit easy.sigv.cadastros;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs,
  FMX.Controls.Presentation, FMX.MultiView, FMX.Objects, FMX.Layouts,
  FMX.StdCtrls,  easy.sigv.pesquisa.voluntarios, uFrameManager,
  easy.sigv.pesquisa.ministerios;

type
  TeasySigvCadastros = class(TForm)
    recTopo: TRectangle;
    Layout: TLayout;
    imgLogo: TImage;
    MultiView: TMultiView;
    ImageControle: TImage;
    LayoutTopo: TLayout;
    StyleBook1: TStyleBook;
    imgVoluntario: TImage;
    imgMinisterios: TImage;
    Label2: TLabel;
    Label1: TLabel;
    LayoutVoluntarios: TLayout;
    LayoutMinisterios: TLayout;
    Layout1: TLayout;
    Layout2: TLayout;
    LayoutSair: TLayout;
    imgSair: TImage;
    lytAbrirFechar: TLayout;
    lytContainer: TLayout;
    Image1: TImage;
    Rectangle1: TRectangle;
    procedure ImageControleClick(Sender: TObject);
    procedure imgSairClick(Sender: TObject);
    procedure imgVoluntarioClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure imgMinisteriosClick(Sender: TObject);
  private
    { Private declarations }
    FFrameManager: TFrameManager;
    FFramepesquisaVoluntarios: TeasySigvPesquisaVoluntarios;
    FFramepesquisaMinisterios: TeasySigvPesquisaMinisterios;

    procedure prc_Voltar_Ao_Menu_Principal;

  public
    { Public declarations }
  end;

var
  easySigvCadastros: TeasySigvCadastros;

implementation

{$R *.fmx}

procedure TeasySigvCadastros.FormCreate(Sender: TObject);
begin
   FFrameManager             := TFrameManager.Create(lytContainer);
   FFramepesquisaVoluntarios := TeasySigvPesquisaVoluntarios.Create(Self);
   FFramepesquisaMinisterios := TeasySigvPesquisaMinisterios.Create(Self);

end;

procedure TeasySigvCadastros.ImageControleClick(Sender: TObject);
begin
   if MultiView.IsShowed then
      MultiView.HideMaster

   else
      MultiView.ShowMaster;

end;

procedure TeasySigvCadastros.imgMinisteriosClick(Sender: TObject);
begin
   FFrameManager.Abrir(FFramepesquisaMinisterios);
   FFramepesquisaMinisterios.Parent       := lytContainer;
   Image1.Visible                         := False;
   FFramepesquisaMinisterios.OnVoltarMenu := prc_Voltar_Ao_Menu_Principal;

end;

procedure TeasySigvCadastros.imgSairClick(Sender: TObject);
begin
   Close;

end;

procedure TeasySigvCadastros.imgVoluntarioClick(Sender: TObject);
begin
   FFrameManager.Abrir(FFramepesquisaVoluntarios);
   FFramepesquisaVoluntarios.Parent       := lytContainer;
   Image1.Visible                         := False;
   FFramepesquisaVoluntarios.OnVoltarMenu := prc_Voltar_Ao_Menu_Principal;

end;

procedure TeasySigvCadastros.prc_Voltar_Ao_Menu_Principal;
begin
   FFrameManager.Voltar;
   Image1.Visible := True;

end;

end.
