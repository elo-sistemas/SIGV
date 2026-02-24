unit easy.sigv.interfaces.ministerios;

interface

uses
  System.JSON,
  FireDAC.Comp.Client,
  System.Generics.Collections;

type
  IMinisterios = interface
  ['{C50750B9-8F89-4B92-9FE6-B687CAB1E9F2}']
    function Append(const AJson: TJSONObject): boolean;
    function Update(const AJson: TJSONObject; AId: Integer): boolean;
    function Delete(const AId: Integer): boolean;
    function ListAll(const AParams: TDictionary<string, string>): TJSONArray;
    function GetById(const AId: integer): boolean;
    function GetRecordCount: Int64;

    function fnc_GetMinisterios: IMinisterios;

  end;

implementation

end.
