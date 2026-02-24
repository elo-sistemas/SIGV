unit easy.sigv.dao.ministerios;

interface

uses
  FireDAC.Comp.Client, System.SysUtils, System.Classes, System.JSON, DateUtils,
  easy.sigv.interfaces.ministerios, System.Generics.Collections;

type
  TDaoMinisterios = class (TInterfacedObject, IMinisterios)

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

      function fnc_GetMinisterios: IMinisterios;

end;

implementation

uses
  DataSet.Serialize,
  DAO.Connection;

{ TDaoMinisterios }

function TDaoMinisterios.Append(const AJson: TJSONObject): boolean;
const
  LSelect = 'SELECT id_ministerio, id_voluntario, ministerio_nome, ministerio_qtde_ideal, '+
            '       ministerio_status, ministerio_excluido                                '+
            'FROM easy_ministerio                                                         ';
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

constructor TDaoMinisterios.Create;
begin
   fConn := TConnection.CreateConnection;

end;

function TDaoMinisterios.Delete(const AId: Integer): boolean;
const
  LSelect = 'UPDATE easy_ministerio                '+
            'SET ministerio_excluido =:parExcluido '+
            '  WHERE id_ministerio =:parId         ';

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

destructor TDaoMinisterios.Destroy;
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

function TDaoMinisterios.fnc_GetMinisterios: IMinisterios;
begin
   Result := Self;

end;

function TDaoMinisterios.GetById(const AId: integer): boolean;
const
  LSelect = 'SELECT COUNT(*) AS count          '+
            'FROM easy_ministerio              '+
            'WHERE ministerio_excluido = ''N'' '+
            '  AND id_ministerio =:parId       ';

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

function TDaoMinisterios.GetRecordCount: Int64;

var
   LSelect,
   LSelectAux: string;

begin
   {$REGION 'GetRecordCount'}
   LSelect    := EmptyStr;
   LSelectAux := EmptyStr;

  LSelect := 'SELECT COUNT (em.id_ministerio) as count                             '+
             'FROM easy_ministerio em                                              '+
             'INNER JOIN easy_voluntario ev ON ev.id_voluntario = em.id_voluntario '+
             'WHERE em.ministerio_excluido = ''N''                                 ';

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
            LSelectAux := ' AND em.id_ministerio =:parId';
            aQryRecordCount.
              SQL.
                Add(LSelect + LSelectAux);

            aQryRecordCount.ParamByName('parId').AsInteger := AValue.ToInteger;

         end

        else
        if (intControle = 2) then
        begin
            LSelectAux := ' AND LOWER(em.ministerio_nome) LIKE :nome';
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

function TDaoMinisterios.ListAll(
  const AParams: TDictionary<string, string>): TJSONArray;

const
  LSelect = 'SELECT em.id_ministerio, em.id_voluntario, em.ministerio_nome, ev.voluntario_nome, ev.voluntario_celular,  '+
            '       em.ministerio_qtde_ideal, em.ministerio_status                                                      '+
            'FROM easy_ministerio em                                                                                    '+
            'INNER JOIN easy_voluntario ev ON ev.id_voluntario = em.id_voluntario                                       '+
            'WHERE em.ministerio_excluido = ''N''                                                                       ';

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
            aQryPesquisa.SQL.Add('AND em.id_ministerio = :id');
            aQryPesquisa.ParamByName('id').AsLargeInt := AParams.Items['id'].ToInt64;

            intControle := 1;
            AValue      := AParams.Items['id'];

         end;

         if AParams.ContainsKey('nome') then
         begin
            aQryPesquisa.SQL.Add('AND LOWER(em.ministerio_nome) LIKE :nome');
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

procedure TDaoMinisterios.prc_CriarConexao;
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

function TDaoMinisterios.Update(const AJson: TJSONObject;
  AId: Integer): boolean;

const
  LSelect = 'SELECT id_ministerio, id_voluntario, ministerio_nome, ministerio_qtde_ideal, '+
            '       ministerio_status, ministerio_excluido                                '+
            'FROM easy_ministerio                                                         '+
            'WHERE ministerio_excluido = ''N''                                            '+
            '  AND id_ministerio =:parId                                                  ';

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
