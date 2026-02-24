unit easy.sigv.pesquisa.voluntarios;

interface

uses
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Variants, 
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  easy.sigv.frame.padrao, FMX.Layouts, FMX.Controls.Presentation, FMX.Objects,
  FMX.ListView.Types, FMX.ListView.Appearances, FMX.ListView.Adapters.Base,
  FMX.ListView, FMX.Edit, services.voluntarios, easy.sigv.cadastro.voluntarios;

type
  TeasySigvPesquisaVoluntarios = class(TFramePadrao)
    lstResultado: TListView;
    imgVisualizar: TImage;
    imgOpen: TImage;
    imgAlterar: TImage;
    imgExcluir: TImage;
    imgClose: TImage;
    ImageCelular: TImage;
    ImageDataNascimento: TImage;
    imageEmail: TImage;
    ImageNumeroMembro: TImage;
    ImageBusca: TImage;
    procedure lblFirstClick(Sender: TObject);
    procedure lblLastClick(Sender: TObject);
    procedure imgPesquisarClick(Sender: TObject);
    procedure lstResultadoUpdateObjects(const Sender: TObject;
      const AItem: TListViewItem);
    procedure lstResultadoItemClickEx(const Sender: TObject; ItemIndex: Integer;
      const LocalClickPos: TPointF; const ItemObject: TListItemDrawable);
    procedure lblNovoRegistroClick(Sender: TObject);
  private
    { Private declarations }
    procedure prc_AddVoluntario(const id: Integer; const strNome, strCelular, strEmail, strNumeroMembro, strCep, strEndereco,
                                      strBairro, strNumero, strCidade, strEstado, strComplemento: string;
                                      dtaDataNascimento: TDateTime);

    procedure prc_pesquisar(const AOffSet: Integer);


  public
    { Public declarations }

  protected
    {protected declarations}
    FServiceVoluntario: TSevicesVoluntarios;

  end;

var
  easySigvPesquisaVoluntarios: TeasySigvPesquisaVoluntarios;

implementation

uses
   Providers.Aguarde,
   uFunctions,
   ToastMessage, System.DateUtils, System.Math, Form.View.Mensagem;


{$R *.fmx}

{ TeasySigvPesquisaVoluntarios }

procedure TeasySigvPesquisaVoluntarios.imgPesquisarClick(Sender: TObject);
begin
  inherited;
   prc_pesquisar(0);

end;

procedure TeasySigvPesquisaVoluntarios.lblFirstClick(Sender: TObject);
begin
  inherited;
   if (FServiceVoluntario.OffSet > 0) then
      prc_pesquisar(FServiceVoluntario.OffSet - 6);

end;

procedure TeasySigvPesquisaVoluntarios.lblLastClick(Sender: TObject);
begin
  inherited;
   if ((FServiceVoluntario.OffSet + 6) < FServiceVoluntario.Recordcount) then
      prc_Pesquisar(FServiceVoluntario.OffSet + 6);

end;

procedure TeasySigvPesquisaVoluntarios.lblNovoRegistroClick(Sender: TObject);
var
   LScale: Single;

begin
  inherited;
   {$region 'btnNovoRegistroClick'}
   if not Assigned(easySigvCadastroVoluntarios) then
      easySigvCadastroVoluntarios := TeasySigvCadastroVoluntarios.Create(Self);

   easySigvCadastroVoluntarios.Parent := Self.Parent; //mesmo parent
   easySigvCadastroVoluntarios.BringToFront;
   easySigvCadastroVoluntarios.prc_Ajustar_Layout;
   easySigvCadastroVoluntarios.TabControl.TabIndex := 0;
   easySigvCadastroVoluntarios.prc_Configuracao_Inicial(0);
   {$endregion'}

end;

procedure TeasySigvPesquisaVoluntarios.lstResultadoItemClickEx(
  const Sender: TObject; ItemIndex: Integer; const LocalClickPos: TPointF;
  const ItemObject: TListItemDrawable);

var
   Litem : TListViewItem;
   Lcodigo: String;

begin
   {$region 'lstResultadoItemClickEx'}
   inherited;
   if ItemObject <> nil then
   begin
      if ItemObject.Name = 'Image1' then
      begin
         Litem := lstResultado.Items[ItemIndex];
         if Litem.Tag = 0 then
            Litem.Tag := 1
         else
            Litem.Tag := 0;

        lstResultado.RecalcSize;
      end;

   end;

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
            FServiceVoluntario := TSevicesVoluntarios.Create(Self);
            try
               Lcodigo := (Copy (TListItemText(lstResultado.Items[ItemIndex].Objects.FindDrawable('txtID')).Text, 4,50));
               FServiceVoluntario.prc_Excluir(Lcodigo.ToInteger);
               edtPesquisar.Text := EmptyStr;
               TToastMessage.show('Registro excluído com sucesso!', 4, 40, TToastPosition.tpTop, 0)
            finally
               FreeAndNil(FServiceVoluntario);

            end;

            imgPesquisarClick(imgPesquisar);

         end;

      end;

   end;
   {$endregion}

end;

procedure TeasySigvPesquisaVoluntarios.lstResultadoUpdateObjects(
  const Sender: TObject; const AItem: TListViewItem);
begin
  inherited;
   {$region  'lstResultadoUpdateObjects'}
   if AItem.Tag = 0 then
   begin
      Aitem.Height := 70;
      TListItemImage(Aitem.Objects.FindDrawable('Image1')).Bitmap         := imgOpen.Bitmap;
      TListItemText(Aitem.Objects.FindDrawable('txtCep')).Visible         := False;
      TListItemText(Aitem.Objects.FindDrawable('txtEndereco')).Visible    := False;
      TListItemText(Aitem.Objects.FindDrawable('txtBairro')).Visible      := False;
      TListItemText(Aitem.Objects.FindDrawable('txtCidade')).Visible      := False;
      TListItemText(Aitem.Objects.FindDrawable('txtComplemento')).Visible := False;

   end

   else
   begin
      Aitem.Height := 240;
      TListItemImage(Aitem.Objects.FindDrawable('Image1')).Bitmap         := imgClose.Bitmap;
      TListItemText(Aitem.Objects.FindDrawable('txtCep')).Visible         := True;
      TListItemText(Aitem.Objects.FindDrawable('txtEndereco')).Visible    := True;
      TListItemText(Aitem.Objects.FindDrawable('txtBairro')).Visible      := True;
      TListItemText(Aitem.Objects.FindDrawable('txtCidade')).Visible      := True;
      TListItemText(Aitem.Objects.FindDrawable('txtComplemento')).Visible := True;
   end;
   {$endregion'}

end;

procedure TeasySigvPesquisaVoluntarios.prc_AddVoluntario(const id: Integer; const strNome, strCelular, strEmail, strNumeroMembro, strCep, strEndereco,
                                                               strBairro, strNumero, strCidade, strEstado, strComplemento: string;
                                                               dtaDataNascimento: TDateTime);

var
  LItem : TListViewItem;
  LTxt : TListItemText;

  strCel: String;

  LDataNascimento: TDateTime;
  LScale: Single;

begin
   {$region  'prc_AddVoluntario'}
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
      TListItemText(Objects.FindDrawable('txtEmail')).Text             := strEmail;

      LDataNascimento := dtaDataNascimento;
      TListItemText(Objects.FindDrawable('txtDataNascimento')).Text    := FormatDateTime('dd/MM/yyyy', LDataNascimento);
      TListItemText(Objects.FindDrawable('txtNumeroMembro')).Text      := strNumeroMembro;

      TListItemText(Objects.FindDrawable('txtCep')).Text               :='CEP: ' + strCep;
      TListItemText(Objects.FindDrawable('txtEndereco')).Text          := strEndereco + ' , ' + strNumero;
      TListItemText(Objects.FindDrawable('txtBairro')).Text            := strBairro;
      TListItemText(Objects.FindDrawable('txtCidade')).Text            := strCidade + ' - ' + strEstado;
      TListItemText(Objects.FindDrawable('txtComplemento')).Text       := strComplemento;

      TListItemImage(Objects.FindDrawable('Image1')).Bitmap            := imgOpen.Bitmap;
  //    TListItemImage(Objects.FindDrawable('imgVisualizar')).Bitmap     := imgVisualizar.Bitmap;
      TListItemImage(Objects.FindDrawable('imgAlterar')).Bitmap        := imgAlterar.Bitmap;
      TListItemImage(Objects.FindDrawable('imgExcluir')).Bitmap        := imgExcluir.Bitmap;

      TListItemImage(Objects.FindDrawable('imgCelular')).Bitmap        := ImageCelular.Bitmap;
      TListItemImage(Objects.FindDrawable('imgDataNascimento')).Bitmap := ImageDataNascimento.Bitmap;
      TListItemImage(Objects.FindDrawable('imgEmail')).Bitmap          := ImageEmail.Bitmap;
      TListItemImage(Objects.FindDrawable('imgNumeroMembro')).Bitmap   := ImageNumeroMembro.Bitmap;

   end;
   {$endregion'}

end;

procedure TeasySigvPesquisaVoluntarios.prc_pesquisar(const AOffSet: Integer);
begin
   {$region  'prc_pesquisar'}
   inherited;
   FServiceVoluntario := TSevicesVoluntarios.Create(Self);

   lstResultado.Items.Clear;
   lstResultado.BeginUpdate;

   FServiceVoluntario.OffSet := AOffSet;

   TAguarde.Aguardar(
   procedure
   begin
      if (edtPesquisar.Text <> EmptyStr) then
      begin
         if (TFunctions.Numero(edtPesquisar.Text) ) then
         begin
            FServiceVoluntario.Request
              .AddParam('id', edtPesquisar.Text);
         end

         else
         begin
            FServiceVoluntario.Request
               .AddParam('nome', edtPesquisar.Text);
         end

      end;

      try
         FServiceVoluntario.prc_ListarRegistro;
         TThread.Synchronize(TThread.Current,
         procedure
         begin
            ImageBusca.Visible := False;
            if (FServiceVoluntario.mtPesquisa.RecordCount > 0) then
            begin
               FServiceVoluntario.mtPesquisa.First;
               While (Not(FServiceVoluntario.mtPesquisa.Eof)) do
               begin
                  prc_AddVoluntario(FServiceVoluntario.mtPesquisa.FieldByName('id_voluntario').AsInteger,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_nome').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_celular').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_email').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_numero_membro').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_cep').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_endereco').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_bairro').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_numero').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_cidade').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_estado').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_complemento').AsString,
                                    FServiceVoluntario.mtPesquisa.FieldByName('voluntario_data_nascimento').AsDateTime);

                  FServiceVoluntario.mtPesquisa.Next;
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

      recFooter.Visible := (FServiceVoluntario.GetPaginas > 1);
      if recFooter.Visible then
         lblPaginas.Text := Format('%d de %d', [FServiceVoluntario.GetPaginaCorrente, FServiceVoluntario.GetPaginas]);

   end);
   lstResultado.EndUpdate;
   {$endregion'}

end;

end.
