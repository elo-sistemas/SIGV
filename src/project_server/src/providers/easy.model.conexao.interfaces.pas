unit easy.model.conexao.interfaces;

interface

uses
  Data.DB,
  System.JSON,
  FireDAC.Comp.Client;

type
  iConexao = interface
     ['{817611CE-13CD-4792-B94D-99F49B22683E}']
     function Connection: TFDConnection;

  end;

implementation

end.
