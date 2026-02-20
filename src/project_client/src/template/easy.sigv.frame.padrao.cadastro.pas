unit easy.sigv.frame.padrao.cadastro;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Edit, FMX.Controls.Presentation, FMX.Objects, FMX.TabControl, FMX.Layouts;

type
  TFramePadraoCadastro = class(TFrame)
    recTopo: TRectangle;
    imgLogoTopo: TImage;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    LineControle: TLine;
    lblDados: TLabel;
    lblDados_I: TLabel;
    recDados: TRectangle;
    recDados_I: TRectangle;
    recPadrao: TRectangle;
    recNovo: TRectangle;
    imgNovo: TImage;
    recGravar: TRectangle;
    imgGravar: TImage;
    recSair: TRectangle;
    imgSair: TImage;
    TabControl: TTabControl;
    TabItemDados: TTabItem;
    TabItemDados_I: TTabItem;
    LayoutPosicao: TLayout;
    procedure recDadosClick(Sender: TObject);
    procedure recDados_IClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    procedure prc_Ajustar_Layout;
  end;

implementation

uses
  uFunctions, System.Math;

{$R *.fmx}

procedure TFramePadraoCadastro.prc_Ajustar_Layout;
var
   LScale: Single;

begin
   LScale := TFunctions.GetCurrentScale(Self);

   if SameValue(LScale, 1.0, 0.01) then
   begin
     // Ajusta propriedades aqui
      Self.Height                   := 816;
      Self.Width                    := 1476;
      Self.LayoutPosicao.Position.x := 1125;
      Self.LayoutPosicao.Position.y := 465;
      Self.recSair.Position.X       := 1060;
      Self.recSair.Position.y       := 12;

   end

   else
   begin
      Self.Height                   := 600;
      Self.Width                    := 1120;
      Self.LayoutPosicao.Position.x := 870;
      Self.LayoutPosicao.Position.y := 280;
      Self.recSair.Position.X       := 810;
      Self.recSair.Position.y       := 10;

   end;

   Self.Visible             := True;
   Self.Align               := TAlignLayout.Center;
   //Self.BringToFront;


end;

procedure TFramePadraoCadastro.recDadosClick(Sender: TObject);
begin
   tabControl.GotoVisibleTab(0, TTabTransition.None);

end;

procedure TFramePadraoCadastro.recDados_IClick(Sender: TObject);
begin
   tabControl.GotoVisibleTab(1, TTabTransition.None);

end;

end.
