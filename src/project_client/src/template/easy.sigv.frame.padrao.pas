unit easy.sigv.frame.padrao;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  FMX.Objects, FMX.Controls.Presentation, FMX.Layouts, FMX.Edit;

type
   TOnVoltarMenu = procedure of object;
   TOnAbrirCadastro = procedure of object;

  TFramePadrao = class(TFrame)
    recTopo: TRectangle;
    imgLogoTopo: TImage;
    Label2: TLabel;
    Label1: TLabel;
    Label3: TLabel;
    recBottom: TRectangle;
    lblNovoRegistro: TLabel;
    lblFirst: TLabel;
    lytNavegar: TLayout;
    lblLast: TLabel;
    recPrincipal: TRectangle;
    imgSair: TImage;
    recPesquisar: TRectangle;
    edtPesquisar: TEdit;
    imgPesquisar: TImage;
    RecFooter: TRectangle;
    lblPaginas: TLabel;
    procedure imgSairClick(Sender: TObject);
  private
    FOnAbrirCadastro: TOnAbrirCadastro;
    FOnVoltarMenu: TOnVoltarMenu;
    { Private declarations }
  public
    { Public declarations }
    property OnVoltarMenu: TOnVoltarMenu read FOnVoltarMenu write FOnVoltarMenu;
    property OnAbrirCadastro: TOnAbrirCadastro read FOnAbrirCadastro write FOnAbrirCadastro;

  end;

implementation

{$R *.fmx}

procedure TFramePadrao.imgSairClick(Sender: TObject);
begin
   if Assigned(FOnVoltarMenu) then
      FOnVoltarMenu;

end;

end.
