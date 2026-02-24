unit services.voluntarios;

interface

uses
  System.SysUtils, System.Classes, Services.Base.Cadastro, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TSevicesVoluntarios = class(TSevicesBaseCadastro)
    mtCadastroid_voluntario: TStringField;
    mtCadastrovoluntario_nome: TStringField;
    mtCadastrovoluntario_celular: TStringField;
    mtCadastrovoluntario_email: TStringField;
    mtCadastrovoluntario_numero_membro: TStringField;
    mtCadastrovoluntario_cep: TStringField;
    mtCadastrovoluntario_endereco: TStringField;
    mtCadastrovoluntario_bairro: TStringField;
    mtCadastrovoluntario_numero: TStringField;
    mtCadastrovoluntario_cidade: TStringField;
    mtCadastrovoluntario_estado: TStringField;
    mtCadastrovoluntario_complemento: TStringField;
    mtCadastrovoluntario_data_cadastro: TDateTimeField;
    mtCadastrovoluntario_data_nascimento: TDateTimeField;
    mtCadastrovoluntario_data_batismo: TDateTimeField;
    mtCadastrovoluntario_excluido: TStringField;
    mtCadastrovoluntario_status: TStringField;
    mtPesquisaid_voluntario: TStringField;
    mtPesquisavoluntario_nome: TStringField;
    mtPesquisavoluntario_celular: TStringField;
    mtPesquisavoluntario_email: TStringField;
    mtPesquisavoluntario_numero_membro: TStringField;
    mtPesquisavoluntario_cep: TStringField;
    mtPesquisavoluntario_endereco: TStringField;
    mtPesquisavoluntario_bairro: TStringField;
    mtPesquisavoluntario_numero: TStringField;
    mtPesquisavoluntario_cidade: TStringField;
    mtPesquisavoluntario_estado: TStringField;
    mtPesquisavoluntario_complemento: TStringField;
    mtPesquisavoluntario_data_cadastro: TDateTimeField;
    mtPesquisavoluntario_data_nascimento: TDateTimeField;
    mtPesquisavoluntario_data_batismo: TDateTimeField;
    mtPesquisavoluntario_excluido: TStringField;
    mtPesquisavoluntario_status: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
     procedure prc_ListarRegistro; virtual;
     procedure prc_Gravar(AControle: Integer); virtual;
     procedure prc_Excluir(AId: integer); virtual;

  end;

var
  SevicesVoluntarios: TSevicesVoluntarios;

implementation

uses
  RESTRequest4D,
  DataSet.Serialize,
  System.JSON,
  DAO.Connection,
  Providers.Session;

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

{ TSevicesVoluntarios }

procedure TSevicesVoluntarios.prc_Excluir(AId: integer);

var
   LResponse: IResponse;

begin
   {$region  'prc_Excluir'}
   LResponse := Request
     .Token('bearer ' + TSession.GetInstance.Token.Access)
     .ClearBody
     .BaseURL(TConnection.fnc_BaseUrl)
     .Resource('voluntarios')
     .ResourceSuffix(AId.ToString + '/excluir')
     .Put;

   if not (LResponse.StatusCode in [200, 204]) then
      raise Exception.Create(LResponse.Content);
   {$endregion'}

end;

procedure TSevicesVoluntarios.prc_Gravar(AControle: Integer);

var
   LResponse: IResponse;

begin
   {$region  'prc_Gravar'}
   Request
     .Token('bearer ' + TSession.GetInstance.Token.Access)
     .ClearBody
     .BaseURL(TConnection.fnc_BaseUrl)
     .Resource('voluntarios')
     .AddBody(mtCadastro.ToJSONObject);

   if (AControle = 1) then
     LResponse := Request.ResourceSuffix(mtCadastro.FieldByName('id_voluntario').AsString)
     .Put

   else
     LResponse := Request.ResourceSuffix(EmptyStr)
     .Post;

   if not (LResponse.StatusCode in [201, 204]) then
      raise Exception.Create(LResponse.Content);
   {$endregion'}

end;

procedure TSevicesVoluntarios.prc_ListarRegistro;

var
   LResponse: IResponse;

begin
   {$region  'prc_ListarRegistro'}
   mtPesquisa.DisableControls;
   try
      LResponse := Request
       .Token('bearer ' + TSession.GetInstance.Token.Access)
       .ResourceSuffix(EmptyStr)
       .BaseURL(TConnection.fnc_BaseUrl)
       .Resource('voluntarios')
       .AddParam('limit', '6')
       .AddParam('offset', Self.OffSet.ToString)
       .Get;

      if (LResponse.StatusCode <> 200) then
         raise Exception.Create(LResponse.JSONValue.GetValue<string>('error'));

      if (mtPesquisa.Active) then
        mtPesquisa.EmptyDataSet;

      mtPesquisa.LoadFromJSON(LResponse.JSONValue.GetValue<TJSONArray>('data'), False);
      Self.RecordCount := LResponse.JSONValue.GetValue<Integer>('records', 0);

      Request
        .ClearParams
        .AddParam('0', EmptyStr);

   finally
      mtPesquisa.EnableControls;

   end;
   {$endregion'}

end;

end.
