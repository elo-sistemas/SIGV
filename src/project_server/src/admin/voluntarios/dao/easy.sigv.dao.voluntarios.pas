unit easy.sigv.dao.voluntarios;

interface

uses
  FireDAC.Comp.Client, System.SysUtils, System.Classes, System.JSON, DateUtils,
  easy.sigv.interfaces.voluntarios, System.Generics.Collections;

type
  TDaoVoluntarios = class (TInterfacedObject, IVoluntarios)
  private
    {private declarations}

    fConn: TFDConnection;

    procedure prc_CriarConexao;

    public
      {public declarations}
      aQRYCadastro,
      aQryRecordCount,
      aQryPesquisa: TFDQuery;

      intControle: integer;
      AValue: string;

      constructor Create;
      destructor Destroy; override;

      function Append(const AJson: TJSONObject): boolean;
      function Update(const AJson: TJSONObject; AId: Integer): boolean;
      function Delete(const AId: Integer): boolean;
      function ListAll(const AParams: TDictionary<string, string>): TJSONArray;
      function GetById(const AId: integer): boolean;
      function GetRecordCount: Int64;

      function fnc_GetVoluntarios: IVoluntarios;

end;

implementation

uses
  DataSet.Serialize,
  DAO.Connection;


{ TDaoVoluntarios }

function TDaoVoluntarios.Append(const AJson: TJSONObject): boolean;
const
  LSelect = 'SELECT id_voluntario, voluntario_nome, voluntario_data_cadastro, voluntario_data_nascimento,         '+
            '       voluntario_data_batismo, voluntario_excluido, voluntario_celular, voluntario_status,          '+
            '       voluntario_cep, voluntario_endereco, voluntario_bairro, voluntario_cidade, voluntario_estado, '+
            '       voluntario_numero, voluntario_complemento, voluntario_numero_membro, voluntario_email         '+
            'FROM easy_voluntario                                                                                 ';
begin
   {$REGION 'Append'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         aQRYCadastro.
           Close;
         aQRYCadastro.
           SQL.
             Clear;
         aQRYCadastro.
           SQL.
             Add(LSelect);

         aQRYCadastro.Open();
         aQRYCadastro.LoadFromJSON(AJson, false);
         Result := aQRYCadastro.ApplyUpdates(0)=0;

         fConn.Commit;
      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao gravar o registro. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRYCadastro);

   end;
   {$ENDREGION'}

end;

constructor TDaoVoluntarios.Create;
begin
   fConn := TConnection.CreateConnection;

end;

destructor TDaoVoluntarios.Destroy;
begin
   if (Assigned(fConn) ) then
   begin
      FreeAndNil(fConn);
      aQRYCadastro.CachedUpdates := False;
      aQRYPesquisa.CachedUpdates := False;
      aQRYRecordCount.CachedUpdates := False;

   end;

   inherited;

end;

function TDaoVoluntarios.Delete(const AId: Integer): boolean;
const
  LSelect = 'UPDATE easy_voluntario               '+
            'SET voluntario_excluido =:parExcluido '+
            '  WHERE id_voluntario =:parId        ';
begin
   {$REGION 'Delete'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         aQryPesquisa.
           Close;
         aQryPesquisa.
           SQL.
             Clear;
         aQryPesquisa.
           SQL.
             Add(LSelect);
         aQryPesquisa.ParamByName('parExcluido').AsString := 'S';
         aQryPesquisa.ParamByName('parId').AsInteger      := AId;

         aQryPesquisa.ExecSQL;
         fConn.Commit;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao excluir o registro. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQryPesquisa);

   end;
   {$ENDREGION'}

end;

function TDaoVoluntarios.fnc_GetVoluntarios: IVoluntarios;
begin
   Result := Self;

end;

function TDaoVoluntarios.GetById(const AId: integer): boolean;
const
  LSelect = 'SELECT COUNT(*) AS count          '+
            'FROM easy_voluntario              '+
            'WHERE voluntario_excluido = ''N'' '+
            '  AND id_voluntario =:parId       ';

begin
   {$REGION 'GetById'}
   try
      prc_CriarConexao;
      try
         aQryPesquisa.
           Close;
         aQryPesquisa.
           SQL.
             Clear;
         aQryPesquisa.
           SQL.
             Add(LSelect);
         aQryPesquisa.ParamByName('parId').AsInteger := AId;
         aQryPesquisa.Open;

         Result := aQryPesquisa.FieldByName('count').AsInteger = 0;

      Except on
         E: Exception do
            raise Exception.Create('Erro ao pesquisar o registro. Verifique!' + e.Message);
      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRYCadastro);

   end;
   {$ENDREGION'}

end;

function TDaoVoluntarios.GetRecordCount: Int64;

var
   LSelect,
   LSelectAux: string;

begin
   {$REGION 'GetRecordCount'}
   LSelect    := EmptyStr;
   LSelectAux := EmptyStr;

   LSelect := 'SELECT COUNT(*) AS count          '+
              'FROM easy_voluntario              '+
              'WHERE voluntario_excluido = ''N'' ';

   try
      prc_CriarConexao;
      try
         aQryRecordCount.
           Close;
         aQryRecordCount.
           SQL.
             Clear;

         if (intControle = 1) then
         begin
            LSelectAux := ' AND id_voluntario =:parId';
            aQryRecordCount.
              SQL.
                Add(LSelect + LSelectAux);

            aQryRecordCount.ParamByName('parId').AsInteger := AValue.ToInteger;

         end

        else
        if (intControle = 2) then
        begin
            LSelectAux := ' AND LOWER(voluntario_nome) LIKE :nome';
            aQryRecordCount.
              SQL.
                Add(LSelect + LSelectAux);

            aQryRecordCount.ParamByName('nome').AsString := AValue;

        end

        else
        begin
           aQryRecordCount.
             SQL.
               Add(LSelect);

        end;

         aQryRecordCount.Open();
         Result := aQryRecordCount.FieldByName('count').AsLargeInt;

      Except on
         E: Exception do
            raise Exception.Create('Erro ao gravar o registro. Verifique!' + e.Message);

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQryRecordCount);

   end;
   {$ENDREGION'}

end;

function TDaoVoluntarios.ListAll(
  const AParams: TDictionary<string, string>): TJSONArray;

const
   LSelect = 'SELECT id_voluntario, voluntario_nome, voluntario_data_cadastro, voluntario_data_nascimento,         '+
             '       voluntario_data_batismo, voluntario_excluido, voluntario_celular, voluntario_status,          '+
             '       voluntario_cep, voluntario_endereco, voluntario_bairro, voluntario_cidade, voluntario_estado, '+
             '       voluntario_numero, voluntario_complemento, voluntario_numero_membro, voluntario_email         '+
             'FROM easy_voluntario                                                                                 '+
             'WHERE voluntario_excluido = ''N''                                                                    ';

begin
   {$REGION 'ListAll'}
   intControle := 0;
   AValue      := EmptyStr;

   try
      prc_CriarConexao;
      try
         aQryPesquisa.
           Close;
         aQryPesquisa.
           SQL.
             Clear;
         aQryPesquisa.
           SQL.
             Add(LSelect);

         if AParams.ContainsKey('id') then
         begin
            aQryPesquisa.SQL.Add('AND id_voluntario = :id');
            aQryPesquisa.ParamByName('id').AsLargeInt := AParams.Items['id'].ToInt64;

            intControle := 1;
            AValue      := AParams.Items['id'];

         end;

         if AParams.ContainsKey('nome') then
         begin
            aQryPesquisa.SQL.Add('AND LOWER(voluntario_nome) LIKE :nome');
            aQryPesquisa.ParamByName('nome').AsString := '%' + AParams.Items['nome'].ToLower + '%';

            intControle := 2;
            AValue      := '%' + AParams.Items['nome'].ToLower + '%';

         end;

         if AParams.ContainsKey('limit') then
         begin
            aQryPesquisa.FetchOptions.RecsMax    := StrToIntDef(AParams.Items['limit'], 50);
            aQryPesquisa.FetchOptions.RowsetSize := StrToIntDef(AParams.Items['limit'], 50);

         end;

         if AParams.ContainsKey('offset') then
            aQryPesquisa.FetchOptions.RecsSkip := StrToIntDef(AParams.Items['offset'], 0);

         aQryPesquisa.Open;
         Result := aQryPesquisa.ToJSONArray;

      Except on
         E: Exception do
            raise Exception.Create('Erro ao pesquisar o registro. Verifique!' + e.Message);
      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQryPesquisa);

   end;
   {$ENDREGION'}

end;

procedure TDaoVoluntarios.prc_CriarConexao;
begin
   aQRYCadastro                  := TFDQuery.Create(nil);
   aQRYCadastro.Connection       := FConn;
   aQRYCadastro.CachedUpdates    := True;

   aQRYPesquisa                  := TFDQuery.Create(nil);
   aQRYPesquisa.Connection       := FConn;
   aQRYPesquisa.CachedUpdates    := True;

   aQRYRecordCount               := TFDQuery.Create(nil);
   aQRYRecordCount.Connection    := FConn;
   aQRYRecordCount.CachedUpdates := True;

   fConn.Connected               := True;

end;

function TDaoVoluntarios.Update(const AJson: TJSONObject; AId: Integer): boolean;

const
   LSelect = 'SELECT id_voluntario, voluntario_nome, voluntario_data_cadastro, voluntario_data_nascimento,         '+
             '       voluntario_data_batismo, voluntario_excluido, voluntario_celular, voluntario_status,          '+
             '       voluntario_cep, voluntario_endereco, voluntario_bairro, voluntario_cidade, voluntario_estado, '+
             '       voluntario_numero, voluntario_complemento, voluntario_numero_membro, voluntario_email         '+
             'FROM easy_voluntario                                                                                 '+
             'WHERE voluntario_excluido = ''N''                                                                    '+
             '  AND id_voluntario =:parId                                                                          ';

begin
   {$REGION 'Update'}
   try
      prc_CriarConexao;
      fConn.StartTransaction;
      try
         aQRYCadastro.
           Close;
         aQRYCadastro.
           SQL.
             Clear;
         aQRYCadastro.
           SQL.
             Add(LSelect);
         aQRYCadastro.ParamByName('parId').AsInteger := AId;
         aQRYCadastro.Open;

         aQRYCadastro.MergeFromJSONObject(AJson, false);
         Result := aQRYCadastro.ApplyUpdates(0)=0;
         fConn.Commit;

      Except on
         E: Exception do
         begin
            fConn.Rollback;
            raise Exception.Create('Erro ao gravar o registro. Verifique!' + e.Message);

         end;

      end;

   finally
      fConn.Connected := False;
      FreeAndNil(aQRYCadastro);

   end;
   {$ENDREGION'}

end;

end.
