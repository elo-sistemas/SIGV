program easy_server_SIGV;

{$APPTYPE CONSOLE}

{$R *.res}

uses
  System.SysUtils,
  System.Json,
  Horse.CORS,
  REST.Json,
  Horse,
  Horse.Jhonson,
  Horse.Paginate,
  Horse.HandleException,
  Dataset.Serialize,
  Dataset.Serialize.Config,
  RESTRequest4D,
  Horse.OctetStream,
  easy.sigv.dao.voluntarios in '..\admin\voluntarios\dao\easy.sigv.dao.voluntarios.pas',
  easy.sigv.interfaces.voluntarios in '..\admin\voluntarios\interfaces\easy.sigv.interfaces.voluntarios.pas',
  DAO.Connection in '..\..\..\..\comun\DAO.Connection.pas',
  easy.sigv.controllers.voluntarios in '..\admin\voluntarios\controllers\easy.sigv.controllers.voluntarios.pas',
  easy.sigv.interfaces.ministerios in '..\admin\ministerios\interfaces\easy.sigv.interfaces.ministerios.pas',
  easy.sigv.dao.ministerios in '..\admin\ministerios\dao\easy.sigv.dao.ministerios.pas',
  easy.sigv.controllers.ministerios in '..\admin\ministerios\controllers\easy.sigv.controllers.ministerios.pas';

begin
   ReportMemoryLeaksOnShutdown := True;

   THorse
     .Use(Paginate)
     .Use(Jhonson)
     .Use(CORS)
     .Use(HandleException)
     .Use(OctetStream);

   with TDataSetSerializeConfig.GetInstance do
   begin
     // JSON
     CaseNameDefinition := cndLower;
     Export.ExportNullValues := True;
     Export.FormatCurrency   := '0.00##';

     // Importação
     Import.DecimalSeparator := '.';
     Import.FormatDate       := 'yyyy-mm-dd';
     Import.FormatTime       := 'hh:nn:ss';

   end;

   //Para fins de testes de funcionamento
   THorse
     .Get('/healthcheck',
   procedure (Req: THorseRequest; Res: THorseResponse; Next: TProc)
   begin
      Res.Send('Em execução...');

   end);

   easy.sigv.controllers.voluntarios.Registry;
   easy.sigv.controllers.ministerios.Registry;

   THorse.Listen(8000,
   procedure
   begin
      Writeln(Format('Servidor de produção rondando na porta %d', [THorse.Port]));

   end);

end.
