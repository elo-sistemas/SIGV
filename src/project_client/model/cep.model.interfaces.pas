unit cep.model.interfaces;

interface

uses
   FireDAC.Comp.Client;

type
   iViaCep = interface
      ['{4F06B64F-8B25-4D75-BCB7-2E185B211504}']
      function fnc_ViaCep(Value: String; aDataSet: TFDMemTable): String;

   end;
   iFactory = interface
      ['{9D4E87F4-9448-4DF5-BEDB-B338DEC67B7B}']
     function ViaCep: iViaCep;

   end;

implementation

end.
