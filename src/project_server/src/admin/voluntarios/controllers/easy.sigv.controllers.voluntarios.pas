unit easy.sigv.controllers.voluntarios;

interface

uses
   System.SysUtils,
   Horse,
   easy.sigv.dao.voluntarios,
   DataSet.Serialize,
   Data.DB,
   System.Classes,
   System.JSON;

procedure Registry;


implementation

uses
  FireDAC.Comp.Client;

procedure CadastrarVoluntarios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LProjeto: TJSONObject;
   LService: TDaoVoluntarios;
begin
   {$REGION 'CadastrarVoluntarios'}
   LService := TDaoVoluntarios.Create;
   try
      LProjeto := Req.Body<TJSONObject>;
      if LService.Append(LProjeto) then
         Res.Send(LService.aQRYCadastro.ToJSONObject()).Status(THTTPStatus.Created);

   finally
    //  LService.Free;

   end;
   {$ENDREGION}

end;

procedure ListarVoluntarios(Req: THorseRequest; Res: THorseResponse; Next: TProc);

var
   LRetorno: TJSONObject;
   LService: TDaoVoluntarios;

begin
   {$REGION 'ListarVoluntarios'}
   LService := TDaoVoluntarios.Create;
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

procedure AlterarVoluntarios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LIdVoluntario: integer;
   LService: TDaoVoluntarios;
   LAtividade: TJSONObject;

begin
   {$REGION 'AlterarVoluntarios'}
   LService := TDaoVoluntarios.Create;
   try
      LIdVoluntario := Req.Params['id'].ToInteger;
      if (LService.GetById(LIdVoluntario)) then
         raise EHorseException.New.Error('Voluntário(a) não cadastrado(a)').Status(THTTPStatus.BadRequest);

      LAtividade := Req.Body<TJSONObject>;

      if LService.Update(LAtividade, LIdVoluntario) then
         Res.Status(THTTPStatus.NoContent);

   finally

      //LService.Free;
   end;
   {$ENDREGION}

end;

procedure ExcluirVoluntarios(Req: THorseRequest; Res: THorseResponse; Next: TProc);
var
   LIdVoluntario: integer;
   LService: TDaoVoluntarios;

begin
   {$REGION 'ExcluirVoluntarios'}
   LService := TDaoVoluntarios.Create;
   try
      LIdVoluntario := Req.Params['id'].ToInteger;
      if (LService.GetById(LIdVoluntario)) then
         raise EHorseException.New.Error('Voluntário(a) não cadastrado(a)').Status(THTTPStatus.BadRequest);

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
     .Post('/voluntarios', CadastrarVoluntarios);
   THorse
     .Get('/voluntarios/', ListarVoluntarios);
   THorse
     .Put('/voluntarios/:id', AlterarVoluntarios);
   THorse
     .Put('/voluntarios/:id/excluir', ExcluirVoluntarios);

end;

end.
