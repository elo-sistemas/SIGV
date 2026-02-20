unit easy.sigv.menu.principal;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.Objects,
  FMX.Controls.Presentation, FMX.StdCtrls, FMX.Layouts;

type
  TeasySigvMenuPrincipal = class(TForm)
    recTopo: TRectangle;
    Label1: TLabel;
    Label2: TLabel;
    recLeft: TRectangle;
    Label3: TLabel;
    LayoutSair: TLayout;
    imgSair: TImage;
    Layout: TLayout;
    imgLogo: TImage;
    recCenter: TRectangle;
    imgLogoCenter: TImage;
    recCadastro: TRectangle;
    Label4: TLabel;
    imgCadastro: TImage;
    recAgenda: TRectangle;
    Label5: TLabel;
    imgAgendas: TImage;
    recRelatorio: TRectangle;
    Label6: TLabel;
    imgRelatorios: TImage;
    LayoutControle: TLayout;
    LayoutCadastro: TLayout;
    LayoutAgendas: TLayout;
    LayoutRelatorios: TLayout;
    procedure imgSairClick(Sender: TObject);
    procedure recCadastroClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  easySigvMenuPrincipal: TeasySigvMenuPrincipal;

implementation

{$R *.fmx}

uses easy.sigv.cadastros;

procedure TeasySigvMenuPrincipal.imgSairClick(Sender: TObject);
begin
   Application.Terminate;

end;

procedure TeasySigvMenuPrincipal.recCadastroClick(Sender: TObject);
begin
   if (Not(Assigned(easySigvCadastros)) ) then
      Application.CreateForm(TeasySigvCadastros, easySigvCadastros);

//   Application.MainForm := easySigvCadastros;
   easySigvCadastros.Show;
//   easySigvMenuPrincipal.Close;

end;

end.
