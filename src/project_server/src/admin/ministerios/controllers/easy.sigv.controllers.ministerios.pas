unit easy.sigv.controllers.ministerios;

interface

uses
   System.SysUtils,
   Horse,
   easy.sigv.dao.ministerios,
   DataSet.Serialize,
   Data.DB,
   System.Classes,
   System.JSON;

procedure Registry;


implementation

uses
  FireDAC.Comp.Client;

procedure CadastrarMinisterios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LProjeto: TJSONObject;
   LService: TDaoMinisterios;
begin
   {$REGION 'CadastrarMinisterios'}
   LService := TDaoMinisterios.Create;
   try
      LProjeto := Req.Body<TJSONObject>;
      if LService.Append(LProjeto) then
         Res.Send(LService.aQRYCadastro.ToJSONObject()).Status(THTTPStatus.Created);

   finally
    //  LService.Free;

   end;
   {$ENDREGION}

end;

procedure ListarMinisterios(Req: THorseRequest; Res: THorseResponse; Next: TProc);

var
   LRetorno: TJSONObject;
   LService: TDaoMinisterios;

begin
   {$REGION 'ListarMinisterios'}
   LService := TDaoMinisterios.Create;
   try
      LRetorno := TJSONObject.Create;
      LRetorno.AddPair('data', LService.ListAll(Req.Query.Dictionary));
      LRetorno.AddPair('records', TJSONNumber.Create(LService.GetRecordCount));

      Res.Send(LRetorno);
   finally
     // LService.Free;

   end;
   {$ENDREGION'}

end;

procedure AlterarMinisterios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LIdVoluntario: integer;
   LService: TDaoMinisterios;
   LAtividade: TJSONObject;

begin
   {$REGION 'AlterarMinisterios'}
   LService := TDaoMinisterios.Create;
   try
      LIdVoluntario := Req.Params['id'].ToInteger;
      if (LService.GetById(LIdVoluntario)) then
         raise EHorseException.New.Error('Ministério não cadastrado').Status(THTTPStatus.BadRequest);

      LAtividade := Req.Body<TJSONObject>;

      if LService.Update(LAtividade, LIdVoluntario) then
         Res.Status(THTTPStatus.NoContent);

   finally

      //LService.Free;
   end;
   {$ENDREGION}

end;

procedure ExcluirMinisterios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LIdVoluntario: integer;
   LService: TDaoMinisterios;

begin
   {$REGION 'ExcluirMinisterios'}
   LService := TDaoMinisterios.Create;
   try
      LIdVoluntario := Req.Params['id'].ToInteger;
      if (LService.GetById(LIdVoluntario)) then
         raise EHorseException.New.Error('Ministério não cadastrado').Status(THTTPStatus.BadRequest);

      if LService.Delete(LIdVoluntario) then
         Res.Status(THTTPStatus.NoContent);

   finally

      //LService.Free;
   end;
   {$ENDREGION}

end;

procedure Registry;
begin
   THorse
     .Post('/ministerios', CadastrarMinisterios);
   THorse
     .Get('/ministerios/', ListarMinisterios);
   THorse
     .Put('/ministerios/:id', AlterarMinisterios);
   THorse
     .Put('/ministerios/:id/excluir', ExcluirMinisterios);

end;



end.
