unit easy.sigv.cadastro.voluntarios;

interface

uses
  System.Types, System.UITypes, System.Classes, System.Variants,
  FMX.Types, FMX.Graphics, FMX.Controls, FMX.Forms, FMX.Dialogs, FMX.StdCtrls,
  easy.sigv.frame.padrao.cadastro, FMX.Objects, FMX.Controls.Presentation,
  FMX.TabControl, FMX.DateTimeCtrls, FMX.Edit, services.voluntarios, FMX.Layouts,
  uFunctions, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, System.SysUtils;

type
  TeasySigvCadastroVoluntarios = class(TFramePadraoCadastro)
    Label4: TLabel;
    edtid_voluntario: TEdit;
    edtvoluntario_nome: TEdit;
    Label5: TLabel;
    edtvoluntario_email: TEdit;
    Label6: TLabel;
    edtvoluntario_data_cadastro: TDateEdit;
    Label7: TLabel;
    Label8: TLabel;
    edtvoluntario_data_nascimento: TDateEdit;
    Label9: TLabel;
    edtvoluntario_data_batismo: TDateEdit;
    Switch_voluntario_status: TSwitch;
    lblStatus: TLabel;
    Label10: TLabel;
    edtvoluntario_cep: TEdit;
    Label11: TLabel;
    edtvoluntario_endereco: TEdit;
    edtvoluntario_bairro: TEdit;
    Label12: TLabel;
    edtvoluntario_numero: TEdit;
    Label13: TLabel;
    Label14: TLabel;
    edtvoluntario_cidade: TEdit;
    Label15: TLabel;
    edtvoluntario_estado: TEdit;
    Label16: TLabel;
    edtvoluntario_complemento: TEdit;
    Label17: TLabel;
    edtvoluntario_numero_membro: TEdit;
    Label18: TLabel;
    edtvoluntario_celular: TEdit;
    imgPesquisar: TImage;
    memTablePadrao: TFDMemTable;
    procedure imgSairClick(Sender: TObject);
    procedure recGravarClick(Sender: TObject);
    procedure imgPesquisarClick(Sender: TObject);
    procedure edtvoluntario_celularTyping(Sender: TObject);
  private
    Fid: integer;
    { Private declarations }
    procedure prc_GravarAlterar;

  public
    { Public declarations }
    procedure prc_Configuracao_Inicial(const intControle: integer);
    property id: integer read Fid write Fid;

  protected
    {protected declarations}
    FServiceVoluntario: TSevicesVoluntarios;

  end;

var
  easySigvCadastroVoluntarios: TeasySigvCadastroVoluntarios;

implementation

uses
  ToastMessage,
  cep.model.factory,
  uFormat;

{$R *.fmx}

procedure TeasySigvCadastroVoluntarios.edtvoluntario_celularTyping(
  Sender: TObject);
begin
  inherited;
   if (edtvoluntario_celular.Text <> EmptyStr) then
      Formatar(edtvoluntario_celular, TFormato.Celular);

end;

procedure TeasySigvCadastroVoluntarios.imgPesquisarClick(Sender: TObject);
var
   LEndereco: String;

begin
  inherited;

   {$region  'ViaCep'}
   if (edtvoluntario_cep.Text <> EmptyStr) then
   begin
      LEndereco := TModelFactory
                        .New
                        .ViaCep
                        .fnc_ViaCep(SomenteNumero(edtvoluntario_cep.Text), memTablePadrao);

      edtvoluntario_cep.Text         := StringReplace(memTablePadrao.FieldByName('cep').AsString,'-','', [rfReplaceAll, rfIgnoreCase]);
      edtvoluntario_endereco.Text    := memTablePadrao.FieldByName('logradouro').AsString;
      edtvoluntario_complemento.Text := memTablePadrao.FieldByName('complemento').AsString;
      edtvoluntario_bairro.Text      := memTablePadrao.FieldByName('bairro').AsString;
      edtvoluntario_cidade.Text      := memTablePadrao.FieldByName('localidade').AsString;
      edtvoluntario_estado.Text      := memTablePadrao.FieldByName('uf').AsString;

      edtvoluntario_numero.SetFocus;
   end;
   {$endregion'}

end;

procedure TeasySigvCadastroVoluntarios.imgSairClick(Sender: TObject);
begin
  inherited;
   easySigvCadastroVoluntarios.Visible := false;

end;

procedure TeasySigvCadastroVoluntarios.prc_Configuracao_Inicial(
  const intControle: integer);
begin
   {$REGION 'prc_Configuracao_Inicial'}
   edtvoluntario_data_cadastro.DateTime := Date;
   if (intControle = 0) then
   begin
      edtvoluntario_data_batismo.IsEmpty    := True;
      edtvoluntario_data_nascimento.IsEmpty := True;

   end

   else
   begin
      FServiceVoluntario := TSevicesVoluntarios.Create(Self);
      try
         FServiceVoluntario.Request
              .AddParam('id', id.ToString);

         FServiceVoluntario.prc_ListarRegistro;
         if (FServiceVoluntario.mtPesquisa.RecordCount > 0) then
         begin
            edtid_voluntario.Text                  := FServiceVoluntario.mtPesquisa.FieldByName('id_voluntario').AsString;
            edtvoluntario_data_cadastro.DateTime   := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_data_cadastro').AsDateTime;
            edtvoluntario_data_nascimento.DateTime := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_data_nascimento').AsDateTime;
            edtvoluntario_data_batismo.DateTime    := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_data_batismo').AsDateTime;
            edtvoluntario_nome.Text                := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_nome').AsString;
            edtvoluntario_email.Text               := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_email').AsString;
            edtvoluntario_numero_membro.Text       := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_numero_membro').AsString;

            edtvoluntario_celular.Text             :=  '(' + Copy(FServiceVoluntario.mtPesquisa.FieldByName('voluntario_celular').AsString, 1, 2) + ') ' +
                                                             Copy(FServiceVoluntario.mtPesquisa.FieldByName('voluntario_celular').AsString, 3,4) + '-' +
                                                             Copy(FServiceVoluntario.mtPesquisa.FieldByName('voluntario_celular').AsString, 7,4);

            edtvoluntario_cep.Text                 := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_cep').AsString;
            edtvoluntario_endereco.Text            := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_endereco').AsString;
            edtvoluntario_bairro.Text              := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_bairro').AsString;
            edtvoluntario_numero.Text              := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_numero').AsString;
            edtvoluntario_cidade.Text              := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_cidade').AsString;
            edtvoluntario_estado.Text              := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_estado').AsString;
            edtvoluntario_complemento.Text         := FServiceVoluntario.mtPesquisa.FieldByName('voluntario_complemento').AsString;

         end;

      finally
         FreeAndNil (FServiceVoluntario);

      end;

   end;
   {$ENDREGION'}

end;

procedure TeasySigvCadastroVoluntarios.prc_GravarAlterar;
var
   Lcelular: String;

begin
   {$region  'prc_GravarAlterar'}
   FServiceVoluntario := TSevicesVoluntarios.Create(Self);
   try
      FServiceVoluntario.mtCadastro.Open;
      FServiceVoluntario.mtCadastro.Edit;
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_nome').AsString              := Trim(edtvoluntario_nome.Text);

      {$region 'celular'}
      Lcelular := StringReplace(edtvoluntario_celular.Text,'(','',[rfReplaceAll, rfIgnoreCase]);
      Lcelular := StringReplace(Lcelular,')','',[rfReplaceAll, rfIgnoreCase]);
      Lcelular := StringReplace(Lcelular,'-','',[rfReplaceAll, rfIgnoreCase]);
      Lcelular := StringReplace(Lcelular,' ','',[rfReplaceAll, rfIgnoreCase]);
      {$endregion}
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_celular').AsString           := Trim(Lcelular);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_email').AsString             := Trim(edtvoluntario_email.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_data_cadastro').AsDateTime   := edtvoluntario_data_cadastro.DateTime;
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_data_nascimento').AsDateTime := edtvoluntario_data_nascimento.DateTime;
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_data_batismo').AsDateTime    := edtvoluntario_data_batismo.DateTime;
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_numero_membro').AsString     := Trim(edtvoluntario_numero_membro.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_cep').AsString               := Trim(edtvoluntario_cep.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_endereco').AsString          := Trim(edtvoluntario_endereco.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_bairro').AsString            := Trim(edtvoluntario_bairro.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_numero').AsString            := Trim(edtvoluntario_numero.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_cidade').AsString            := Trim(edtvoluntario_cidade.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_estado').AsString            := Trim(edtvoluntario_estado.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_complemento').AsString       := Trim(edtvoluntario_complemento.Text);
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_excluido').AsString          := 'N';//não excluído
      FServiceVoluntario.mtCadastro.FieldByName('voluntario_status').AsString            := 'A'; //ativo
      if (NOT(Switch_voluntario_status.IsChecked))  then
         FServiceVoluntario.mtCadastro.FieldByName('voluntario_status').AsString         := 'I';//inativo

      if (edtid_voluntario.Text = EmptyStr) then
      begin
         FServiceVoluntario.prc_Gravar(0);
         edtid_voluntario.Text := FServiceVoluntario.mtCadastro.FieldByName('id_voluntario').AsString;
      end

      else
      begin
         FServiceVoluntario.mtCadastro.FieldByName('id_voluntario').AsString := edtid_voluntario.Text;
         FServiceVoluntario.prc_Gravar(1); //verbo PUT
      end;

      TToastMessage.show('Registro gravado com sucesso!', 4, 40, TToastPosition.tpTop, 0);
   finally
      FreeAndNil (FServiceVoluntario);

   end;
   {$endregion'}

end;

procedure TeasySigvCadastroVoluntarios.recGravarClick(Sender: TObject);
begin
   {$region  'prc_GravarAlterar'}
   if (edtvoluntario_data_nascimento.IsEmpty) then
   begin
      TToastMessage.show('O campo Data nascimento é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_data_nascimento.SetFocus;
      Exit;
   end;

   if (edtvoluntario_data_batismo.IsEmpty) then
   begin
      TToastMessage.show('O campo Data batismo é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_data_batismo.SetFocus;
      Exit;
   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_nome.Text)) ) then
   begin
      TToastMessage.show('O campo Nome é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_nome.SetFocus;
      Exit;
   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_email.Text)) ) then
   begin
      TToastMessage.show('O campo E-mail é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_email.SetFocus;
      Exit;
   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_celular.Text)) ) then
   begin
      TToastMessage.show('O campo Celular é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_celular.SetFocus;
      Exit;

   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_endereco.Text)) ) then
   begin
      TToastMessage.show('O campo Endereço é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_endereco.SetFocus;
      Exit;

   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_bairro.Text)) ) then
   begin
      TToastMessage.show('O campo Bairro é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_bairro.SetFocus;
      Exit;

   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_numero.Text)) ) then
   begin
      TToastMessage.show('O campo Nº é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_numero.SetFocus;
      Exit;

   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_cidade.Text)) ) then
   begin
      TToastMessage.show('O campo Cidade é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_cidade.SetFocus;
      Exit;

   end;

   if (Not(TFunctions.VerficarGravacaoAux(edtvoluntario_estado.Text)) ) then
   begin
      TToastMessage.show('O campo UF é de preenchimento obrigatório. Verifique!', 4, 40, TToastPosition.tpTop, 1);
      edtvoluntario_estado.SetFocus;
      Exit;

   end;
   {$endregion}

   prc_GravarAlterar;

  inherited;

end;

end.
