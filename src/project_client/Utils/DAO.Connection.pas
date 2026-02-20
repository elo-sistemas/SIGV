unit DAO.Connection;

interface
uses
  System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys,
  Data.DB, FireDAC.Comp.Client, System.IniFiles, FireDAC.Phys.FBDef,
  FireDAC.Phys.IBBase, FireDAC.Phys.FB,   FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.Comp.DataSet, FireDAC.ConsoleUI.Wait,
  FireDAC.DApt, System.Generics.Collections {$IFDEF MSWINDOWS}, FireDAC.VCLUI.Wait,
  VCL.Forms, Vcl.Dialogs, FireDAC.Phys.PG {$ENDIF};

type
    TConnection = class
    private

    conn: TFDConnection;

    public
      class procedure CarregarConfig(Connection: TFDConnection);
      class function CreateConnection: TFDConnection;
      class function GetGenID(strCampo: String; strTabela: String): Integer;
      class function Numero(S: String): Boolean;
      class function LerIni(Chave1, Chave2: String; ValorPadrao: String = ''): String;
      class function fnc_BaseUrl: String;
      class function fnc_BaseUrlLogin: String;

    end;

implementation

uses
  FMX.Forms,
  System.SysUtils,
  Providers.Session,
  uSessionBase;

{ TConnection }

class procedure TConnection.CarregarConfig(Connection: TFDConnection);
var
   LParametro, LArq_ini: String;
   LIni: TIniFile;
   Def: IFDStanConnectionDef;

begin
   FDManager.Active := True;

   //Arquivo de configuração
   LArq_ini := ExtractFilePath(ParamStr(0)) + 'conexao.ini';
   if not FileExists(LArq_ini) then
      raise Exception.Create('Arquivo de configuração não encontrado: ' + LArq_ini);

   LIni := TIniFile.Create(LArq_ini);
   try
      // Verifica se já existe a definição
      if FDManager.ConnectionDefs.FindConnectionDef('PG_Pooled') = nil then
      begin
         // Cria uma definição de conexão no FDManager
         Def := FDManager.ConnectionDefs.AddConnectionDef;
         Def.Name := 'PG_Pooled';
         Def.Params.Values['DriverID'] := 'PG';
         Def.Params.Values['Port'] := LIni.ReadString('banco', 'Port', '');
         Def.Params.Values['Database'] := LIni.ReadString('banco', 'Database', '');
         Def.Params.Values['User_Name'] := LIni.ReadString('banco', 'User_Name', '');

         LParametro := LIni.ReadString('banco', 'Parametro', '1');
         if LParametro = '0' then
         begin
           Def.Params.Values['Server'] := LIni.ReadString('banco', 'Local', 'localhost');
           Def.Params.Values['Password'] := LIni.ReadString('banco', 'Password', '');
         end
         else
         begin
           Def.Params.Values['Server'] := LIni.ReadString('banco', 'Server', '');
           Def.Params.Values['Password'] := LIni.ReadString('banco', 'PasswordServer', '');
         end;

         // Ativa Pooling
         Def.Params.Values['Pooled'] := 'True';
         Def.Params.Values['POOL_MaximumItems'] := '50';
         Def.Params.Values['POOL_ExpireTimeout'] := '30000';

      end;

    // Sempre aponta a FDConnection para a definição
    Connection.ConnectionDefName := 'PG_Pooled';
    Connection.LoginPrompt := False;
   finally
      LIni.Free;

   end;

end;



    {
      Connection.Params.Clear;
      Connection.Params.Values['DriverID']  := 'PG';
      Connection.Params.Values['Port']      := LerIni('banco','Port');
      Connection.Params.Values['Database']  := LerIni('banco','Database');
      Connection.Params.Values['User_name'] := LerIni('banco','User_Name');

      LParametro := LerIni('banco','Parametro');

      if (LParametro = '0') then
      begin
         Connection.Params.Values['Local']    := LerIni('banco','Local');
         Connection.Params.Values['Password'] := LerIni('banco','Password');

      end
      else
      begin
         Connection.Params.Values['Server']   := LerIni('banco','Server');
         Connection.Params.Values['Password'] := LerIni('banco','PasswordServer');

      end;

      //Ativa Pooling
      Connection.Params.Values['Pooled']             := 'True';
      Connection.Params.Values['POOL_MaximumItems']  := '50';       // Máximo de conexões no pool
      Connection.Params.Values['POOL_ExpireTimeout'] := '30000';   // Tempo para expirar (ms)

      //Desativa prompt de login
      Connection.LoginPrompt := False;
      }

 // except on
 //    e: Exception do
  //     raise Exception.Create('Ocorreu uma Falha na configuração no Banco' + e.Message);

  // end;



class function TConnection.CreateConnection: TFDConnection;

var
   Conn: TFDConnection;
   {$IFDEF MSWINDOWS}
   FDPhysPgDriverLink: TFDPhysPgDriverLink;
   {$ENDIF}

begin
   {$IFDEF MSWINDOWS}
   FDPhysPgDriverLink := TFDPhysPgDriverLink.Create(nil);
   FDPhysPgDriverLink.VendorLib := ExtractFileDir(GetCurrentDir)+'\bin\lib\libpq.dll';
   {$ENDIF}

   Conn := TFDConnection.Create(nil);
   CarregarConfig(Conn);
   Result := Conn;
end;

class function TConnection.fnc_BaseUrl: String;
var
   LParametro: String;

   a: string;
begin
   LParametro := LerIni('banco','Parametro');

   if (LParametro = '0') then
      Result := 'http://'+ LerIni('banco','Local')+':8000/'

   else
   if (LParametro = '1') then
      Result := 'http://'+ LerIni('banco','Server')+':8000/';

   TSessionBase.servidor := Result;

end;

class function TConnection.fnc_BaseUrlLogin: String;
var
   LParametro: String;

begin
   LParametro := LerIni('banco','Parametro');
   if (LParametro = '0') then
      Result := 'http://'+ LerIni('banco','local')+':8002'   //http://localhost:3002/usuarios/login

   else
   if (LParametro = '1') then
      Result := 'http://'+ LerIni('banco','Server')+':8000';

   TSessionBase.servidorLogin := Result;

end;

class function TConnection.GetGenID(strCampo: String; strTabela: String): Integer;
var
  vTempClient: TFDQuery;

Begin
  Result                 := -1;
  vTempClient            := TFDQuery.Create(nil);
  vTempClient.Connection := CreateConnection;

  try

    try
      vTempClient.SQL.Clear;
      vTempClient.SQL.Add('Select COALESCE(Max(' + strCampo + '),0) As Total From ' + strTabela);
      vTempClient.Open;

      Result := vTempClient.FieldByName('Total').AsInteger;

      if (Result = 0) then
        Result := 1
      else
        Result := Result + 1;

      vTempClient.Close;

    except On
    e: Exception do
      raise Exception.Create('Erro ao retornar o registro. Verifique!' +e.Message);
  end;

  finally
    vTempClient.DisposeOf;
  end;

end;

class function TConnection.LerIni(Chave1, Chave2, ValorPadrao: String): String;
var
  Arquivo: String;
  FileIni: TIniFile;
begin
   Arquivo := ExtractFileDir(GetCurrentDir)+'\bin\' + 'conexao.ini';
   result  := ValorPadrao;
   try
      FileIni := TIniFile.Create(Arquivo);
      if FileExists(Arquivo) then
         result := FileIni.ReadString(Chave1, Chave2, ValorPadrao);
   finally
      FreeAndNil(FileIni)
   end;

end;

class function TConnection.Numero(S: String): Boolean;
var
   LContador: Integer;

begin
   Result := True;
   for LContador := 1 to Length(S) do
   begin
      if (NOT (S[LContador] in ['0'..'9']) ) then
      begin
         Result := False;
         Break;
      end;

   end;

end;

end.
