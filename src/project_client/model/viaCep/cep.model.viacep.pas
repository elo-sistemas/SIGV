{
   Autor: Márcio Camilo
   Data: 06/09/2024
   Motivo: Retornar um cep via viacep
 }

unit cep.model.viacep;

interface

uses
  cep.model.interfaces,
  FireDAC.Comp.Client,
  System.SysUtils;

type
  TModelViaCep = class(TInterfacedObject, iViaCep)
  private

  public
     constructor create;
     destructor destroy; override;
     class function New: iViaCep;
     function fnc_ViaCep(Value: String; aDataSet: TFDMemTable): String;

  end;

implementation

uses
   RESTRequest4D,
   DataSet.Serialize.Adapter.RESTRequest4D;

{ TModelPessoa }

constructor TModelViaCep.create;
begin

end;

destructor TModelViaCep.destroy;
begin

  inherited;
end;

class function TModelViaCep.New: iViaCep;
begin
   Result := Self.Create;
end;

function TModelViaCep.fnc_ViaCep(Value: String; aDataSet: TFDMemTable): String;
var
   Resp : IResponse;
begin
   {$REGION 'fnc_ViaCep'}
   if Value.Length <> 8 then
   begin
      Result := 'CEP inválido';
      exit;
   end;

   Resp := TRequest.New.BaseURL('viacep.com.br/ws')
              .Resource(Value + '/json')
              .Accept('application/json')
              .Adapters(TDataSetSerializeAdapter.New(aDataSet))
              .Get;

   if ( (Resp.StatusCode = 503) or (Resp.StatusCode = 403)) then //site fora do ar Service Unavailable ou não autorizado
   begin
      Result := 'viacep';
      Exit
   end

   else
   begin
      if Resp.StatusCode = 200 then
      begin
         if Resp.Content.IndexOf('erro') > 0 then
            Result := 'CEP não encontrado'
         else
         begin
            Result := aDataSet.FieldByName('cep').AsString +
                      aDataSet.FieldByName('logradouro').AsString +
                      aDataSet.FieldByName('complemento').AsString +
                      aDataSet.FieldByName('bairro').AsString +
                      aDataSet.FieldByName('localidade').AsString +
                      aDataSet.FieldByName('uf').AsString;
         end;

      end;

   end;
   {$endregion}

end;

end.
