unit Services.Base.Cadastro;

interface

uses
  System.SysUtils, System.Classes, Services.Base, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TSevicesBaseCadastro = class(TServiceBase)
    mtCadastro: TFDMemTable;
    mtPesquisa: TFDMemTable;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  SevicesBaseCadastro: TSevicesBaseCadastro;

implementation

uses
  DataSet.Serialize.Config;

{%CLASSGROUP 'FMX.Controls.TControl'}

{$R *.dfm}

procedure TSevicesBaseCadastro.DataModuleCreate(Sender: TObject);
begin
  inherited;
   with TDataSetSerializeConfig.GetInstance do
   begin
     CaseNameDefinition      := cndLower;
     Import.DecimalSeparator := '.';

     // 👇 IMPORTANTE: use DateTime
     Import.FormatDateTime := 'yyyy-mm-dd"T"hh:nn:ss.zzz"Z"';

     Export.ExportNullAsEmptyString := True;

     // Padronize a saída sem o T e o Z
     Export.FormatDate     := 'yyyy-mm-dd';
     Export.FormatDateTime := 'yyyy-mm-dd';

   end;

end;

end.
