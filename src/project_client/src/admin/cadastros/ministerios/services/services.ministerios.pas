unit services.ministerios;

interface

uses
  System.SysUtils, System.Classes, Services.Base.Cadastro, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TSevicesMinisterios = class(TSevicesBaseCadastro)
    mtPesquisaid_ministerio: TStringField;
    mtPesquisaid_voluntario: TStringField;
    mtPesquisaministerio_nome: TStringField;
    mtPesquisaministerio_status: TStringField;
    mtCadastroid_ministerio: TStringField;
    mtCadastroid_voluntario: TStringField;
    mtCadastroministerio_nome: TStringField;
    mtCadastroministerio_qtde_ideal: TStringField;
    mtCadastroministerio_status: TStringField;
    mtCadastroministerio_excluido: TStringField;
    mtPesquisavoluntario_nome: TStringField;
    mtPesquisavoluntario_celular: TStringField;
  private
    { Private declarations }
  public
    { Public declarations }
     procedure prc_ListarRegistro; virtual;
     procedure prc_Gravar(AControle: Integer); virtual;
     procedure prc_Excluir(AId: integer); virtual;

  end;

var
  SevicesMinisterios: TSevicesMinisterios;

implementation


uses
  RESTRequest4D,
  DataSet.Serialize,
  System.JSON,
  DAO.Connection,
  Providers.Session;

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

{ TSevicesMinisterios }

procedure TSevicesMinisterios.prc_Excluir(AId: integer);

var
   LResponse: IResponse;

begin
   {$region  'prc_Excluir'}
   LResponse := Request
     .Token('bearer ' + TSession.GetInstance.Token.Access)
     .ClearBody
     .BaseURL(TConnection.fnc_BaseUrl)
     .Resource('ministerios')
     .ResourceSuffix(AId.ToString + '/excluir')
     .Put;

   if not (LResponse.StatusCode in [200, 204]) then
      raise Exception.Create(LResponse.Content);
   {$endregion'}

end;

procedure TSevicesMinisterios.prc_Gravar(AControle: Integer);

var
   LResponse: IResponse;

begin
   {$region  'prc_Gravar'}
   Request
     .Token('bearer ' + TSession.GetInstance.Token.Access)
     .ClearBody
     .BaseURL(TConnection.fnc_BaseUrl)
     .Resource('ministerios')
     .AddBody(mtCadastro.ToJSONObject);

   if (AControle = 1) then
     LResponse := Request.ResourceSuffix(mtCadastro.FieldByName('id_ministerio').AsString)
     .Put

   else
     LResponse := Request.ResourceSuffix(EmptyStr)
     .Post;

   if not (LResponse.StatusCode in [201, 204]) then
      raise Exception.Create(LResponse.Content);
   {$endregion'}

end;
procedure TSevicesMinisterios.prc_ListarRegistro;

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
       .Resource('ministerios')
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
