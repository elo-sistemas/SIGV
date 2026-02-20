inherited EasyDMSigvVoluntarios: TEasyDMSigvVoluntarios
  Height = 324
  Width = 164
  inherited qryPesquisa: TFDQuery
    Top = 101
  end
  inherited qryRecordCount: TFDQuery
    Left = 37
    Top = 173
  end
  inherited qryCadastro: TFDQuery
    SQL.Strings = (
      'SELECT'
      '  id,'
      '  voluntario_nome,'
      '  voluntario_data_cadastro,'
      '  voluntario_data_nascimento,'
      '  voluntario_data_batismo,  '
      '  voluntario_celular,'
      '  voluntario_status,'
      '  voluntario_excluido,'
      '  voluntario_cep,'
      '  voluntario_endereco,'
      '  voluntario_bairro,'
      '  voluntario_cidade,'
      '  voluntario_estado,'
      '  voluntario_numero,'
      '  voluntario_complemento'
      'FROM easy_voluntario')
    Top = 37
  end
  inherited qryAux: TFDQuery
    Left = 35
    Top = 245
  end
end
