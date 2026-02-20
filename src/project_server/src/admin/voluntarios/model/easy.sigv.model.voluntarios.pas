unit easy.sigv.model.voluntarios;

interface

type
   TVoluntarios = class

   private
    Fid_voluntario: integer;
    Fvoluntario_nome: string;
    Fvoluntario_data_cadastro: TDateTime;
    Fvoluntario_celular: string;
    Fvoluntario_data_nascimento: TDateTime;
    Fvoluntario_data_batismo: TDateTime;
    Fvoluntario_status: string;
    Fvoluntario_excluido: string;
    Fvoluntario_cep: string;
    Fvoluntario_endereco: string;
    Fvoluntario_bairro: string;
    Fvoluntario_cidade: string;
    Fvoluntario_estado: string;
    Fvoluntario_numero: string;
    Fvoluntario_complemento: string;
        {private declarations}

   public
        {public declarations}
      property id_voluntario: integer read Fid_voluntario write Fid_voluntario;
      property voluntario_nome: string read Fvoluntario_nome write Fvoluntario_nome;
      property voluntario_data_cadastro: TDateTime read Fvoluntario_data_cadastro write Fvoluntario_data_cadastro;
      property voluntario_celular: string read Fvoluntario_celular write Fvoluntario_celular;
      property voluntario_data_nascimento: TDateTime read Fvoluntario_data_nascimento write Fvoluntario_data_nascimento;
      property voluntario_data_batismo: TDateTime read Fvoluntario_data_batismo write Fvoluntario_data_batismo;
      property voluntario_status: string read Fvoluntario_status write Fvoluntario_status;
      property voluntario_excluido: string read Fvoluntario_excluido write Fvoluntario_excluido;
      property voluntario_cep: string read Fvoluntario_cep write Fvoluntario_cep;
      property voluntario_endereco: string read Fvoluntario_endereco write Fvoluntario_endereco;
      property voluntario_bairro: string read Fvoluntario_bairro write Fvoluntario_bairro;
      property voluntario_cidade: string read Fvoluntario_cidade write Fvoluntario_cidade;
      property voluntario_estado: string read Fvoluntario_estado write Fvoluntario_estado;
      property voluntario_numero: string read Fvoluntario_numero write Fvoluntario_numero;
      property voluntario_complemento: string read Fvoluntario_complemento write Fvoluntario_complemento;

   end;

implementation

end.
