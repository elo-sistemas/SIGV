inherited SevicesMinisterios: TSevicesMinisterios
  inherited mtCadastro: TFDMemTable
    object mtCadastroid_ministerio: TStringField
      FieldName = 'id_ministerio'
      Size = 100
    end
    object mtCadastroid_voluntario: TStringField
      FieldName = 'id_voluntario'
      Size = 100
    end
    object mtCadastroministerio_nome: TStringField
      FieldName = 'ministerio_nome'
      Size = 100
    end
    object mtCadastroministerio_qtde_ideal: TStringField
      FieldName = 'ministerio_qtde_ideal'
      Size = 100
    end
    object mtCadastroministerio_status: TStringField
      FieldName = 'ministerio_status'
      Size = 1
    end
    object mtCadastroministerio_excluido: TStringField
      FieldName = 'ministerio_excluido'
      Size = 1
    end
  end
  inherited mtPesquisa: TFDMemTable
    Left = 64
    object mtPesquisaid_ministerio: TStringField
      FieldName = 'id_ministerio'
      Size = 100
    end
    object mtPesquisaid_voluntario: TStringField
      FieldName = 'id_voluntario'
      Size = 100
    end
    object mtPesquisaministerio_nome: TStringField
      FieldName = 'ministerio_nome'
      Size = 100
    end
    object mtPesquisaministerio_status: TStringField
      FieldName = 'ministerio_status'
      Size = 1
    end
    object mtPesquisavoluntario_nome: TStringField
      FieldName = 'voluntario_nome'
      Size = 100
    end
    object mtPesquisavoluntario_celular: TStringField
      FieldName = 'voluntario_celular'
      Size = 100
    end
  end
end
