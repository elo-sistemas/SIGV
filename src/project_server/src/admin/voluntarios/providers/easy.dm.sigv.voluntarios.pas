unit easy.dm.sigv.voluntarios;

interface

uses
  System.SysUtils, System.Classes, Providers.Cadastro, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, easy.sigv.interfaces.voluntarios,
  System.JSON, System.Generics.Collections, FireDAC.Phys.PGDef, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.Phys.PG,
  FireDAC.VCLUI.Wait, System.DateUtils;

type
  TEasyDMSigvVoluntarios = class(TProvidersCadastro, IVoluntarios)
  private
    { Private declarations }
  protected
    function QueryInterface(const IID: TGUID; out Obj): HResult; stdcall;
    function _AddRef: Integer; stdcall;
    function _Release: Integer; stdcall;

  public
    function Append(const AJson: TJSONObject): Boolean; override;
    function Update(const AJson: TJSONObject): Boolean; override;
    function Delete: Boolean; override;
    function ListAll(const AParams: TDictionary<string, string>): TFDQuery; override;
    function GetById(const AId: string): TFDQuery; override;
    function GetRecordCount: Int64; override;

    function fnc_GetVoluntarios: IVoluntarios;

  end;

implementation

{%CLASSGROUP 'Vcl.Controls.TControl'}

{$R *.dfm}

{ TEasyDMSigvVoluntarios }

{ TEasyDMSigvVoluntarios }

function TEasyDMSigvVoluntarios.Append(const AJson: TJSONObject): Boolean;
begin
   Result := inherited Append(AJson);

end;

function TEasyDMSigvVoluntarios.Delete: Boolean;
begin

end;

function TEasyDMSigvVoluntarios.fnc_GetVoluntarios: IVoluntarios;
begin
   Result := Self;

end;

function TEasyDMSigvVoluntarios.GetById(const AId: string): TFDQuery;
begin

end;

function TEasyDMSigvVoluntarios.GetRecordCount: Int64;
begin

end;

function TEasyDMSigvVoluntarios.ListAll(
  const AParams: TDictionary<string, string>): TFDQuery;
begin

end;

function TEasyDMSigvVoluntarios.QueryInterface(const IID: TGUID;
  out Obj): HResult;
begin

end;

function TEasyDMSigvVoluntarios.Update(const AJson: TJSONObject): Boolean;
begin

end;

function TEasyDMSigvVoluntarios._AddRef: Integer;
begin

end;

function TEasyDMSigvVoluntarios._Release: Integer;
begin

end;

end.
