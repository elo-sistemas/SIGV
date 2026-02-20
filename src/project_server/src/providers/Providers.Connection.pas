
unit Providers.Connection;

interface

uses
  System.SysUtils, System.Classes, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.ConsoleUI.Wait, Data.DB, FireDAC.Comp.Client,
  FireDAC.Phys.FB, FireDAC.Phys.FBDef, FireDAC.Phys.IBBase, FireDAC.Phys.PG,
  FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait, eaasy.model.conexao,
  easy.model.conexao.interfaces;

type
  TProvidersConnection = class(TDataModule)
  private
    { Private declarations }
     FConexao: iConexao;
  public
    { Public declarations }
     function Connection: TFDConnection;
     constructor Create(AOwner: TComponent);
  end;

var
  ProvidersConnection: TProvidersConnection;

implementation


{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

function TProvidersConnection.Connection: TFDConnection;
begin

   if FConexao = nil then
      raise Exception.Create('FConexao NIL');

   if FConexao.Connection = nil then
      raise Exception.Create('Connection interna NIL');

   Result := FConexao.Connection;

end;

constructor TProvidersConnection.Create(AOwner: TComponent);
begin
 inherited Create(AOwner);
   FConexao := TModelConexao.New;

end;

end.
