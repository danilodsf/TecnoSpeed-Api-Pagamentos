object DM_Pagador: TDM_Pagador
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mtpayers: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsResponse
    MasterFields = 'id'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 144
    Top = 72
    object mtpayersid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtpayersid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtpayersname: TStringField
      FieldName = 'name'
      Size = 250
    end
    object mtpayersemail: TStringField
      FieldName = 'email'
      Size = 250
    end
    object mtpayerscpfCnpj: TStringField
      FieldName = 'cpfCnpj'
      Size = 18
    end
    object mtpayersstreet: TStringField
      FieldName = 'street'
      Size = 250
    end
    object mtpayersneighborhood: TStringField
      FieldName = 'neighborhood'
      Size = 250
    end
    object mtpayersaddressNumber: TStringField
      FieldName = 'addressNumber'
      Size = 10
    end
    object mtpayersaddressComplement: TStringField
      FieldName = 'addressComplement'
      Size = 250
    end
    object mtpayerscity: TStringField
      FieldName = 'city'
      Size = 250
    end
    object mtpayersstate: TStringField
      FieldName = 'state'
      Size = 2
    end
    object mtpayerszipcode: TStringField
      FieldName = 'zipcode'
      Size = 10
    end
    object mtpayerstoken: TStringField
      FieldName = 'token'
      Size = 250
    end
    object mtpayerscode: TIntegerField
      FieldName = 'code'
      Visible = False
    end
    object mtpayersmessage: TStringField
      FieldName = 'message'
      Visible = False
      Size = 300
    end
  end
  object mtaccounts: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsPayers
    MasterFields = 'id'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 256
    Top = 72
    object mtaccountsid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtaccountsid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtaccountsbankCode: TStringField
      FieldName = 'bankCode'
      Size = 10
    end
    object mtaccountsaccountHash: TStringField
      FieldName = 'accountHash'
      Size = 50
    end
    object mtaccountsagency: TStringField
      FieldName = 'agency'
      Size = 50
    end
    object mtaccountsagencyDigit: TStringField
      FieldName = 'agencyDigit'
      Size = 10
    end
    object mtaccountsaccountNumber: TStringField
      FieldName = 'accountNumber'
      Size = 50
    end
    object mtaccountsaccountNumberDigit: TStringField
      FieldName = 'accountNumberDigit'
      Size = 10
    end
    object mtaccountsaccountDac: TStringField
      FieldName = 'accountDac'
      Size = 10
    end
    object mtaccountsconvenioNumber: TStringField
      FieldName = 'convenioNumber'
      Size = 50
    end
    object mtaccountsremessaSequential: TIntegerField
      FieldName = 'remessaSequential'
    end
  end
  object dsPayers: TDataSource
    DataSet = mtpayers
    Left = 144
    Top = 144
  end
  object mterrors: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsPayers
    MasterFields = 'id'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 352
    Top = 72
    object mterrorsid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mterrorsid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mterrorsmessage: TStringField
      FieldName = 'message'
      Size = 300
    end
    object mterrorsinternalCode: TIntegerField
      FieldName = 'internalCode'
    end
  end
  object mtResponse: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 56
    Top = 72
    object IntegerField1: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtResponsecode: TIntegerField
      FieldName = 'code'
    end
    object mtResponsemessage: TStringField
      FieldName = 'message'
      Size = 200
    end
  end
  object dsResponse: TDataSource
    DataSet = mtResponse
    Left = 56
    Top = 144
  end
end
