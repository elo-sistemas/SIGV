inherited SevicesVoluntarios: TSevicesVoluntarios
  inherited mtCadastro: TFDMemTable
    object mtCadastroid_voluntario: TStringField
      FieldName = 'id_voluntario'
      Size = 100
    end
    object mtCadastrovoluntario_nome: TStringField
      FieldName = 'voluntario_nome'
      Size = 100
    end
    object mtCadastrovoluntario_celular: TStringField
      FieldName = 'voluntario_celular'
      Size = 100
    end
    object mtCadastrovoluntario_email: TStringField
      FieldName = 'voluntario_email'
      Size = 100
    end
    object mtCadastrovoluntario_numero_membro: TStringField
      FieldName = 'voluntario_numero_membro'
      Size = 100
    end
    object mtCadastrovoluntario_cep: TStringField
      FieldName = 'voluntario_cep'
      Size = 100
    end
    object mtCadastrovoluntario_endereco: TStringField
      FieldName = 'voluntario_endereco'
      Size = 100
    end
    object mtCadastrovoluntario_bairro: TStringField
      FieldName = 'voluntario_bairro'
      Size = 100
    end
    object mtCadastrovoluntario_numero: TStringField
      FieldName = 'voluntario_numero'
      Size = 100
    end
    object mtCadastrovoluntario_cidade: TStringField
      FieldName = 'voluntario_cidade'
      Size = 100
    end
    object mtCadastrovoluntario_estado: TStringField
      FieldName = 'voluntario_estado'
      Size = 100
    end
    object mtCadastrovoluntario_complemento: TStringField
      FieldName = 'voluntario_complemento'
      Size = 100
    end
    object mtCadastrovoluntario_data_cadastro: TDateTimeField
      FieldName = 'voluntario_data_cadastro'
    end
    object mtCadastrovoluntario_data_nascimento: TDateTimeField
      FieldName = 'voluntario_data_nascimento'
    end
    object mtCadastrovoluntario_data_batismo: TDateTimeField
      FieldName = 'voluntario_data_batismo'
    end
    object mtCadastrovoluntario_excluido: TStringField
      FieldName = 'voluntario_excluido'
      Size = 1
    end
    object mtCadastrovoluntario_status: TStringField
      FieldName = 'voluntario_status'
      Size = 1
    end
  end
  inherited mtPesquisa: TFDMemTable
    object mtPesquisaid_voluntario: TStringField
      FieldName = 'id_voluntario'
      Size = 100
    end
    object mtPesquisavoluntario_nome: TStringField
      FieldName = 'voluntario_nome'
      Size = 100
    end
    object mtPesquisavoluntario_celular: TStringField
      FieldName = 'voluntario_celular'
      Size = 100
    end
    object mtPesquisavoluntario_email: TStringField
      FieldName = 'voluntario_email'
      Size = 100
    end
    object mtPesquisavoluntario_numero_membro: TStringField
      FieldName = 'voluntario_numero_membro'
      Size = 100
    end
    object mtPesquisavoluntario_cep: TStringField
      FieldName = 'voluntario_cep'
      Size = 100
    end
    object mtPesquisavoluntario_endereco: TStringField
      FieldName = 'voluntario_endereco'
      Size = 100
    end
    object mtPesquisavoluntario_bairro: TStringField
      FieldName = 'voluntario_bairro'
      Size = 100
    end
    object mtPesquisavoluntario_numero: TStringField
      FieldName = 'voluntario_numero'
      Size = 100
    end
    object mtPesquisavoluntario_cidade: TStringField
      FieldName = 'voluntario_cidade'
      Size = 100
    end
    object mtPesquisavoluntario_estado: TStringField
      FieldName = 'voluntario_estado'
      Size = 100
    end
    object mtPesquisavoluntario_complemento: TStringField
      FieldName = 'voluntario_complemento'
      Size = 100
    end
    object mtPesquisavoluntario_data_cadastro: TDateTimeField
      FieldName = 'voluntario_data_cadastro'
    end
    object mtPesquisavoluntario_data_nascimento: TDateTimeField
      FieldName = 'voluntario_data_nascimento'
    end
    object mtPesquisavoluntario_data_batismo: TDateTimeField
      FieldName = 'voluntario_data_batismo'
    end
    object mtPesquisavoluntario_excluido: TStringField
      FieldName = 'voluntario_excluido'
      Size = 1
    end
    object mtPesquisavoluntario_status: TStringField
      FieldName = 'voluntario_status'
      Size = 1
    end
  end
end
