unit easy.sigv.pesquisa.ministerios;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  easy.sigv.frame.padrao, FMX.Layouts, FMX.Controls.Presentation, FMX.Objects,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.ListView, FMX.Edit, services.ministerios, easy.sigv.cadastro.voluntarios;

type
  TeasySigvPesquisaMinisterios = class(TFramePadrao)
    lstResultado: TListView;
    imgAlterar: TImage;
    imgExcluir: TImage;
    ImageCelular: TImage;
    ImageLider: TImage;
    ImageBusca: TImage;
    procedure lblFirstClick(Sender: TObject);
    procedure lblLastClick(Sender: TObject);
    procedure imgPesquisarClick(Sender: TObject);
    procedure lstResultadoItemClickEx(const Sender: TObject; ItemIndex: Integer;
      const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);
    procedure lblNovoRegistroClick(Sender: TObject);
  private
    { Private declarations }
    procedure prc_AddMinisterio(const id: Integer; const strNome, strLider, strCelular, strStatus: string);

    procedure prc_pesquisar(const AOffSet: Integer);


  public
    { Public declarations }

  protected
    {protected declarations}
    FServiceMinisterio: TSevicesMinisterios;

  end;

var
  easySigvPesquisaMinisterios: TeasySigvPesquisaMinisterios;

implementation

uses
   Providers.Aguarde,
   uFunctions,
   ToastMessage, System.DateUtils, System.Math, Form.View.Mensagem;


{$R *.fmx}

{ TeasySigvPesquisaVoluntarios }

procedure TeasySigvPesquisaMinisterios.imgPesquisarClick(Sender: TObject);
begin
  inherited;
   prc_pesquisar(0);

end;

procedure TeasySigvPesquisaMinisterios.lblFirstClick(Sender: TObject);
begin
  inherited;
   if (FServiceMinisterio.OffSet > 0) then
      prc_pesquisar(FServiceMinisterio.OffSet - 6);

end;

procedure TeasySigvPesquisaMinisterios.lblLastClick(Sender: TObject);
begin
  inherited;
   if ((FServiceMinisterio.OffSet + 6) < FServiceMinisterio.Recordcount) then
      prc_Pesquisar(FServiceMinisterio.OffSet + 6);

end;

procedure TeasySigvPesquisaMinisterios.lblNovoRegistroClick(Sender: TObject);
var
   LScale: Single;

begin
  inherited;
   {$region 'btnNovoRegistroClick'}
   {
   if not Assigned(easySigvCadastroVoluntarios) then
      easySigvCadastroVoluntarios := TeasySigvCadastroVoluntarios.Create(Self);

   easySigvCadastroVoluntarios.Parent := Self.Parent; //mesmo parent
   easySigvCadastroVoluntarios.BringToFront;
   easySigvCadastroVoluntarios.prc_Ajustar_Layout;
   easySigvCadastroVoluntarios.TabControl.TabIndex := 0;
   easySigvCadastroVoluntarios.prc_Configuracao_Inicial(0);
   }
   {$endregion'}

end;

procedure TeasySigvPesquisaMinisterios.lstResultadoItemClickEx(
  const Sender: TObject; ItemIndex: Integer; const LocalClickPos: TPointF;
  const ItemObject: TListItemDrawable);

var
   Litem : TListViewItem;
   Lcodigo: String;

begin
   {$region 'lstResultadoItemClickEx'}
   inherited;
   {
   if not Assigned(easySigvCadastroVoluntarios) then
      easySigvCadastroVoluntarios := TeasySigvCadastroVoluntarios.Create(Self);

   if ( (ItemObject <> nil) and (ItemObject.Name = 'imgAlterar') ) then
   begin
      if (TListItemText(lstResultado.Items[ItemIndex].Objects.FindDrawable('txtNome')).Text <> EmptyStr) then
      begin
         Lcodigo := (Copy (TListItemText(lstResultado.Items[ItemIndex].Objects.FindDrawable('txtID')).Text, 4,50));
         easySigvCadastroVoluntarios.id                  := LCodigo.ToInteger;      //'ID: 000097'
         easySigvCadastroVoluntarios.Visible             := True;
         easySigvCadastroVoluntarios.Align               := TAlignLayout.Center;
         easySigvCadastroVoluntarios.Parent              := Self.Parent; //mesmo parent
         easySigvCadastroVoluntarios.prc_Ajustar_Layout;
         easySigvCadastroVoluntarios.TabControl.TabIndex := 0;
         easySigvCadastroVoluntarios.prc_Configuracao_Inicial(1);

      end;

   end;
   }

   if (ItemObject <> nil) and (ItemObject.Name = 'imgExcluir') then
   begin
      Application.CreateForm(TFormViewMensagem, FormViewMensagem);
      FormViewMensagem.ShowModal;

      if (Not(FormViewMensagem.Controle) ) then
         Exit

      else
      begin
         if (TListItemText(lstResultado.Items[ItemIndex].Objects.FindDrawable('txtNome')).Text <> EmptyStr) then
         begin
            FServiceMinisterio := TSevicesMinisterios.Create(Self);
            try
               Lcodigo := (Copy (TListItemText(lstResultado.Items[ItemIndex].Objects.FindDrawable('txtID')).Text, 4,50));
               FServiceMinisterio.prc_Excluir(Lcodigo.ToInteger);
               edtPesquisar.Text := EmptyStr;
               TToastMessage.show('Registro excluído com sucesso!', 4, 40, TToastPosition.tpTop, 0)
            finally
               FreeAndNil(FServiceMinisterio);

            end;

            imgPesquisarClick(imgPesquisar);

         end;

      end;

   end;
   {$endregion}

end;

procedure TeasySigvPesquisaMinisterios.prc_AddMinisterio(const id: Integer; const strNome, strLider, strCelular, strStatus: string);

var
  LItem : TListViewItem;
  LTxt : TListItemText;

  strCel: String;

begin
   {$region  'prc_AddMinisterio'}
   LItem        := lstResultado.Items.Add;
   LItem.Height := 70;
   LItem.Tag    := 0; // Fechado...

   with LItem do
   begin
      LTxt                                                             := TListItemText(Objects.FindDrawable('txtID'));
      LTxt.Text                                                        :='ID: ' +  ID.ToString.PadLeft(6, '0');
      TListItemText(Objects.FindDrawable('txtNome')).Text              := strNome;
      strCel := '(' + Copy(strCelular, 1, 2) + ') ' + Copy(strCelular, 3, 4) + '-' + Copy(strCelular, 7, 4);
      TListItemText(Objects.FindDrawable('txtCelular')).Text           := strCel;

      TListItemText(Objects.FindDrawable('txtStatus')).Text    := 'Ativo';
      if (strStatus = 'I') then
         TListItemText(Objects.FindDrawable('txtStatus')).Text := 'Inativo';

      TListItemText(Objects.FindDrawable('txtLider')).Text             := strLider;

      TListItemImage(Objects.FindDrawable('imgAlterar')).Bitmap        := imgAlterar.Bitmap;
      TListItemImage(Objects.FindDrawable('imgExcluir')).Bitmap        := imgExcluir.Bitmap;
      TListItemImage(Objects.FindDrawable('imgCelular')).Bitmap        := ImageCelular.Bitmap;
      TListItemImage(Objects.FindDrawable('imgLider')).Bitmap          := ImageLider.Bitmap;
   end;
   {$endregion'}

end;

procedure TeasySigvPesquisaMinisterios.prc_pesquisar(const AOffSet: Integer);
begin
   {$region  'prc_pesquisar'}
   inherited;
   FServiceMinisterio := TSevicesMinisterios.Create(Self);

   lstResultado.Items.Clear;
   lstResultado.BeginUpdate;

   FServiceMinisterio.OffSet := AOffSet;

   TAguarde.Aguardar(
   procedure
   begin
      if (edtPesquisar.Text <> EmptyStr) then
      begin
         if (TFunctions.Numero(edtPesquisar.Text) ) then
         begin
            FServiceMinisterio.Request
              .AddParam('id', edtPesquisar.Text);
         end

         else
         begin
            FServiceMinisterio.Request
               .AddParam('nome', edtPesquisar.Text);
         end

      end;

      try
         FServiceMinisterio.prc_ListarRegistro;
         TThread.Synchronize(TThread.Current,
         procedure
         begin
            ImageBusca.Visible := False;
            if (FServiceMinisterio.mtPesquisa.RecordCount > 0) then
            begin
               FServiceMinisterio.mtPesquisa.First;
               While (Not(FServiceMinisterio.mtPesquisa.Eof)) do
               begin
                  prc_AddMinisterio(FServiceMinisterio.mtPesquisa.FieldByName('id_ministerio').AsInteger,
                                    FServiceMinisterio.mtPesquisa.FieldByName('ministerio_nome').AsString,
                                    FServiceMinisterio.mtPesquisa.FieldByName('voluntario_nome').AsString,
                                    FServiceMinisterio.mtPesquisa.FieldByName('voluntario_celular').AsString,
                                    FServiceMinisterio.mtPesquisa.FieldByName('ministerio_status').AsString);

                  FServiceMinisterio.mtPesquisa.Next;
               end;

            end

            else
              ImageBusca.Visible := True;

         end);

      except on
         e: exception do
         begin

         end;


      end;

      recFooter.Visible := (FServiceMinisterio.GetPaginas > 1);
      if recFooter.Visible then
         lblPaginas.Text := Format('%d de %d', [FServiceMinisterio.GetPaginaCorrente, FServiceMinisterio.GetPaginas]);

   end);
   lstResultado.EndUpdate;
   {$endregion'}

end;

end.
