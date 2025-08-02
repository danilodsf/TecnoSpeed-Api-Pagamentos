object DM_Transferencia: TDM_Transferencia
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mterrors: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dspayments
    MasterFields = 'id2'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 320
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
  object dspayments: TDataSource
    DataSet = mtpayments
    Left = 152
    Top = 144
  end
  object mtbeneficiary: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dspayments
    MasterFields = 'id2'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 240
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
    object mtbeneficiaryaccountNumberDigit: TStringField
      FieldName = 'accountNumberDigit'
      Size = 100
    end
    object mtbeneficiarystreet: TStringField
      FieldName = 'street'
      Size = 200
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
    object mtbeneficiaryaccountType: TIntegerField
      FieldName = 'accountType'
    end
    object mtbeneficiarytransferOptions: TIntegerField
      FieldName = 'transferOptions'
    end
  end
  object mtpayments: TFDMemTable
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
    object IntegerField1: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtpaymentsid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
    end
    object mtpaymentsuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtpaymentsstatus: TStringField
      FieldName = 'status'
      Size = 100
    end
    object mtpaymentsaccountHash: TStringField
      FieldName = 'accountHash'
      Size = 100
    end
    object mtpaymentsdescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object mtpaymentspaymentForm: TStringField
      FieldName = 'paymentForm'
      Size = 100
    end
    object mtpaymentspaymentDate: TStringField
      FieldName = 'paymentDate'
      Size = 100
    end
    object mtpaymentsdueDate: TStringField
      FieldName = 'dueDate'
      Size = 100
    end
    object mtpaymentsamount: TFloatField
      FieldName = 'amount'
    end
    object mtpaymentsnominalAmount: TFloatField
      FieldName = 'nominalAmount'
    end
    object mtpaymentsrebateAmount: TFloatField
      FieldName = 'rebateAmount'
    end
    object mtpaymentsinterestAmount: TFloatField
      FieldName = 'interestAmount'
    end
    object mtpaymentsdiscountAmount: TFloatField
      FieldName = 'discountAmount'
    end
    object mtpaymentsfineAmount: TFloatField
      FieldName = 'fineAmount'
    end
    object mtpaymentscompensation: TIntegerField
      FieldName = 'compensation'
    end
    object mtpaymentsmovimentCode: TStringField
      FieldName = 'movimentCode'
      Size = 100
    end
    object mtpaymentscomplementaryCode: TStringField
      FieldName = 'complementaryCode'
      Size = 10
    end
    object mtpaymentsinstallmentForm: TIntegerField
      FieldName = 'installmentForm'
    end
    object mtpaymentsperiodicDueDate: TIntegerField
      FieldName = 'periodicDueDate'
    end
    object mtpaymentscompromiseType: TIntegerField
      FieldName = 'compromiseType'
    end
    object mtpaymentstransmissionParam: TStringField
      FieldName = 'transmissionParam'
      Size = 100
    end
    object mtpaymentscode: TIntegerField
      FieldName = 'code'
    end
    object mtpaymentsmessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtpaymentstags: TDataSetField
      FieldName = 'tags'
    end
  end
  object mttags: TFDMemTable
    DataSetField = mtpaymentstags
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 376
    Top = 72
    object mttagsVALUE: TStringField
      FieldName = 'VALUE'
      Size = 100
    end
  end
  object dsResponse: TDataSource
    DataSet = mtresponse
    Left = 56
    Top = 144
  end
  object mtresponse: TFDMemTable
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 56
    Top = 72
    object mtresponseid: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id'
      Visible = False
    end
    object mtresponseuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtresponsestatus: TStringField
      FieldName = 'status'
      Size = 100
    end
  end
end
