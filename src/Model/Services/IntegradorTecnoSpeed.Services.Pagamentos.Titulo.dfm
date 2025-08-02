object DM_Titulo: TDM_Titulo
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mterrors: TFDMemTable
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
  object dsResponse: TDataSource
    DataSet = mtResponse
    Left = 56
    Top = 144
  end
  object mtbeneficiary: TFDMemTable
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
    object mtbeneficiaryid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtbeneficiaryid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtbeneficiaryname: TStringField
      FieldName = 'name'
      Size = 100
    end
    object mtbeneficiarycpfCnpj: TStringField
      FieldName = 'cpfCnpj'
      Size = 100
    end
    object mtbeneficiarybankCode: TStringField
      FieldName = 'bankCode'
      Size = 100
    end
    object mtbeneficiaryagency: TStringField
      FieldName = 'agency'
      Size = 100
    end
    object mtbeneficiaryagencyDigit: TStringField
      FieldName = 'agencyDigit'
      Size = 100
    end
    object mtbeneficiaryaccountOperation: TStringField
      FieldName = 'accountOperation'
      Size = 100
    end
    object mtbeneficiaryaccountNumber: TStringField
      FieldName = 'accountNumber'
      Size = 100
    end
    object mtbeneficiarystreet: TStringField
      FieldName = 'street'
      Size = 200
    end
    object mtbeneficiaryaccountNumberDigit: TStringField
      FieldName = 'accountNumberDigit'
      Size = 100
    end
    object mtbeneficiaryaccountDac: TStringField
      FieldName = 'accountDac'
      Size = 100
    end
    object mtbeneficiaryneighborhood: TStringField
      FieldName = 'neighborhood'
      Size = 200
    end
    object mtbeneficiaryaddressNumber: TStringField
      FieldName = 'addressNumber'
      Size = 100
    end
    object mtbeneficiaryaddressComplement: TStringField
      FieldName = 'addressComplement'
      Size = 200
    end
    object mtbeneficiarycity: TStringField
      FieldName = 'city'
      Size = 200
    end
    object mtbeneficiarystate: TStringField
      FieldName = 'state'
      Size = 100
    end
    object mtbeneficiaryzipcode: TStringField
      FieldName = 'zipcode'
      Size = 100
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
    object mtResponseuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtResponsestatus: TStringField
      FieldName = 'status'
      Size = 100
    end
    object mtResponseaccountHash: TStringField
      FieldName = 'accountHash'
      Size = 100
    end
    object mtResponsedescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object mtResponsepaymentType: TStringField
      FieldName = 'paymentType'
      Size = 100
    end
    object mtResponsepaymentForm: TStringField
      FieldName = 'paymentForm'
      Size = 100
    end
    object mtResponsebarcode: TStringField
      FieldName = 'barcode'
      Size = 100
    end
    object mtResponsedueDate: TStringField
      FieldName = 'dueDate'
      Size = 100
    end
    object mtResponsepaymentDate: TStringField
      FieldName = 'paymentDate'
      Size = 100
    end
    object mtResponsenominalAmount: TFloatField
      FieldName = 'nominalAmount'
    end
    object mtResponsediscountAmount: TFloatField
      FieldName = 'discountAmount'
    end
    object mtResponsefeeAmount: TFloatField
      FieldName = 'feeAmount'
    end
    object mtResponseamount: TFloatField
      FieldName = 'amount'
    end
    object mtResponsemovimentCode: TStringField
      FieldName = 'movimentCode'
      Size = 100
    end
    object mtResponseavalistaName: TStringField
      FieldName = 'avalistaName'
      Size = 100
    end
    object mtResponseavalistaCpfCnpj: TStringField
      FieldName = 'avalistaCpfCnpj'
      Size = 100
    end
    object mtResponsecompromiseType: TIntegerField
      FieldName = 'compromiseType'
    end
    object mtResponsetransmissionParam: TStringField
      FieldName = 'transmissionParam'
      Size = 100
    end
    object mtResponsecode: TIntegerField
      FieldName = 'code'
    end
    object mtResponsemessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtResponsetags: TDataSetField
      FieldName = 'tags'
    end
  end
  object mttags: TFDMemTable
    DataSetField = mtResponsetags
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 408
    Top = 72
    object mttagsVALUE: TStringField
      FieldName = 'VALUE'
      Size = 100
    end
  end
end
