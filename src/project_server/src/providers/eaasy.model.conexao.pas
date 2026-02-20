unit eaasy.model.conexao;

interface

uses
   easy.model.conexao.interfaces, FireDAC.Stan.Intf, FireDAC.Stan.Option,
   FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
   FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.VCLUI.Wait,
   Data.DB, FireDAC.Comp.Client, FireDAC.Phys.PG, System.SysUtils, System.IniFiles;

type
   TModelConexao = class(TInterfacedObject, iConexao)
     private
       FConnection: TFDConnection;
       procedure CarregarConfig;

      public
         constructor Create;
         destructor Destroy; override;

         Class function New: iConexao;
         function Connection: TFDConnection;

      end;

implementation

{ TModelConexao }

procedure TModelConexao.CarregarConfig;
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

function TModelConexao.Connection: TFDConnection;
begin
   Result := FConnection;

end;

constructor TModelConexao.create;
var
   LConn: TFDConnection;
   {$IFDEF MSWINDOWS}
   FDPhysPgDriverLink: TFDPhysPgDriverLink;
   {$ENDIF}

begin
   {$IFDEF MSWINDOWS}
   FDPhysPgDriverLink := TFDPhysPgDriverLink.Create(nil);
   FDPhysPgDriverLink.VendorLib := ExtractFileDir(GetCurrentDir)+'\bin\lib\libpq.dll';
   {$ENDIF}

   FConnection := TFDConnection.Create(nil);
   CarregarConfig;
end;

destructor TModelConexao.Destroy;
begin
   FConnection.Free;

   inherited;
end;

class function TModelConexao.New: iConexao;
begin
   Result := Self.Create;

end;

end.

