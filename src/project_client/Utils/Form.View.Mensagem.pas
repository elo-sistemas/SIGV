unit Form.View.Mensagem;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Dialogs, FMX.StdCtrls,
  FMX.Controls.Presentation, FMX.Objects, FMX.Ani, FMX.Effects,
  FMX.Layouts, FMX.Edit;

type

  eAcao = (
           DeletarRegistro,
           CancelarAcao,
           FecharForm
           );

  TFormViewMensagem = class(TForm)
    MensagemConfirmation: TLayout;
    RecFundoMensagemConfirmation: TRectangle;
    RecMensagemConfirmation: TRectangle;
    SERecMensagemConfirmation: TShadowEffect;
    BtnNao: TRectangle;
    Label1: TLabel;
    ShadowEffect9: TShadowEffect;
    FloatAnimEntrada: TFloatAnimation;
    FloatAnimSaida: TFloatAnimation;
    Rectangle10: TRectangle;
    TextMensagem: TText;
    Rectangle11: TRectangle;
    ShadowEffect14: TShadowEffect;
    Label9: TLabel;
    Image25: TImage;
    ShadowEffect15: TShadowEffect;
    BtnSim: TRectangle;
    Label10: TLabel;
    ShadowEffect18: TShadowEffect;
    procedure BtnNaoClick(Sender: TObject);
    procedure BtnSimClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }

  var
    AcaoBotaoYesNo : String;
    Fcontrole: boolean;
    FTipoMensagem: integer;
  public
    { Public declarations }
    property Controle: boolean read FControle write FControle;
    property TipoMensagem: integer read FTipoMensagem write FTipoMensagem;
  end;

var
  FormViewMensagem: TFormViewMensagem;

implementation

uses
  System.TypInfo;

{$R *.fmx}

procedure TFormViewMensagem.BtnNaoClick(Sender: TObject);
begin
  FloatAnimSaida.Enabled       := false;
  FloatAnimEntrada.Enabled     := false;
  MensagemConfirmation.Visible := false;
  Controle                     := false;
  Self.Close;

end;

procedure TFormViewMensagem.BtnSimClick(Sender: TObject);
begin
    case eAcao(GetEnumValue(TypeInfo(eAcao), AcaoBotaoYesNo)) of
    DeletarRegistro:
        begin
            FloatAnimSaida.Enabled       := false;
            FloatAnimEntrada.Enabled     := false;
            MensagemConfirmation.Visible := false;
            Controle                     := true;
            Self.Close;
        end;
    CancelarAcao:
        begin
            FloatAnimSaida.Enabled       := false;
            FloatAnimEntrada.Enabled     := false;
            MensagemConfirmation.Visible := false;
            Controle                     := false;
            Self.Close;
        end;

    FecharForm:
        begin
            Close;
        end;
    end;
end;

procedure TFormViewMensagem.FormCreate(Sender: TObject);
begin
  Self.Top  := 330;
  Self.Left := 500;
end;

procedure TFormViewMensagem.FormShow(Sender: TObject);
begin
  AcaoBotaoYesNo               := 'DeletarRegistro';
  MensagemConfirmation.Visible := true ;
  FloatAnimEntrada.Enabled     := true ;
  FloatAnimSaida.Enabled       := false;

  if (TipoMensagem = 0) then
    TextMensagem.Text := 'Deseja realmente excluir este registro?' +#13+#10+
                         '  Esta ação não poderá ser desfeita!'

  else
  if (TipoMensagem = 1) then
  begin
    Self.Left := 680;

    TextMensagem.Text := 'Confirma o fechamento da O.S?' +#13+#10+
                         '  Este tipo de serviço não gera financeiro!';
  end

  else
  if (TipoMensagem = 2) then
  begin
    Self.Left := 680;

    TextMensagem.Text := 'Confirma o fechamento da O.S?' +#13+#10+
                         '  Esta ação não poderá ser desfeita!'
  end

  else
  begin
    if (TipoMensagem = 3) then
    TextMensagem.Text := 'Deseja realmente baixar essa parcela?' +#13+#10+
                         '  Esta ação não poderá ser desfeita!'
  end;

end;

end.


