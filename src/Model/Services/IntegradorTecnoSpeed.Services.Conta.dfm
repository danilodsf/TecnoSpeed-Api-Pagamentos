object DM_Conta: TDM_Conta
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mtaccounts: TFDMemTable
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
    Left = 152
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
    object mtaccountsconvenioAgency: TStringField
      FieldName = 'convenioAgency'
    end
    object mtaccountsconvenioNumber: TStringField
      FieldName = 'convenioNumber'
      Size = 50
    end
    object mtaccountsremessaSequential: TIntegerField
      FieldName = 'remessaSequential'
    end
    object mtaccountsaccountPayment: TBooleanField
      FieldName = 'accountPayment'
    end
  end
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
    Left = 248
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
