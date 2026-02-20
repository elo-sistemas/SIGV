unit uSessionBase;

interface

uses
   RESTRequest4D, System.Math, Providers.Session, DataSet.Serialize.Config;

type
  TSessionBase = class
  private
    class var Ftoken: string;
    class var Flogin: string;
    class var Fnome: string;
    class var Fid_usuario: integer;
    class var Fservidor: string;
    class var FRequest: IRequest;
    class var FOffSet: Integer;
    class var FRecordCount: Integer;
    class var FservidorLogin: string;
  public
    constructor Create;
    destructor Destroy; override;

    class property id_usuario: integer read Fid_usuario write Fid_usuario;
    class property nome: string read Fnome write Fnome;
    class property login: string read Flogin write Flogin;
    class property token: string read Ftoken write Ftoken;
    class property servidor: string read Fservidor write Fservidor;
    class property servidorLogin: string read FservidorLogin write FservidorLogin;

    class property Request: IRequest read FRequest write FRequest;
    class property OffSet: Integer read FOffSet write FOffSet;
    class property RecordCount: Integer read FRecordCount write FRecordCount;
    class function GetPaginas: Integer;
    class function GetPaginaCorrente: Integer;
    class function Session: TSession;

  end;

implementation

{ TSessionBase }

constructor TSessionBase.Create;
begin
   FRequest := TRequest.New;

   TDataSetSerializeConfig.GetInstance.CaseNameDefinition      := cndLower;
   TDataSetSerializeConfig.GetInstance.Import.DecimalSeparator := '.';

end;

destructor TSessionBase.Destroy;
begin
   FRequest := nil;

   inherited;
end;

class function TSessionBase.GetPaginaCorrente: Integer;
begin
   Result := Ceil((FOffSet + 6) / 6);

end;

class function TSessionBase.GetPaginas: Integer;
begin
   if (FRecordCount = 0) then
      Result := 1
   else
      Result := Ceil(FRecordCount / 6);

end;

class function TSessionBase.Session: TSession;
begin
   Result := TSession.GetInstance;

end;

end.
