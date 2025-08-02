object DM_Pagamentos: TDM_Pagamentos
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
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
    Left = 328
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
    object mtResponsepaymentType: TStringField
      FieldName = 'paymentType'
      Size = 100
    end
    object mtResponsedescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object mtResponsepaymentForm: TStringField
      FieldName = 'paymentForm'
      Size = 100
    end
    object mtResponsecompensation: TStringField
      FieldName = 'compensation'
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
    object mtResponsecompromiseType: TStringField
      FieldName = 'compromiseType'
      Size = 100
    end
    object mtResponsetransmissionParam: TStringField
      FieldName = 'transmissionParam'
      Size = 100
    end
    object mtResponseinstallmentForm: TStringField
      FieldName = 'installmentForm'
      Size = 100
    end
    object mtResponseperiodicDueDate: TStringField
      FieldName = 'periodicDueDate'
      Size = 100
    end
    object mtResponsepaymentDate: TStringField
      FieldName = 'paymentDate'
      Size = 100
    end
    object mtResponsedueDate: TStringField
      FieldName = 'dueDate'
      Size = 100
    end
    object mtResponseeffectiveDate: TStringField
      FieldName = 'effectiveDate'
      Size = 100
    end
    object mtResponsefeeAmount: TFloatField
      FieldName = 'feeAmount'
    end
    object mtResponseamount: TFloatField
      FieldName = 'amount'
    end
    object mtResponsenominalAmount: TFloatField
      FieldName = 'nominalAmount'
    end
    object mtResponsefineAmount: TFloatField
      FieldName = 'fineAmount'
    end
    object mtResponseinterestAmount: TFloatField
      FieldName = 'interestAmount'
    end
    object mtResponseourNumber: TStringField
      FieldName = 'ourNumber'
      Size = 100
    end
    object mtResponsebarcode: TStringField
      FieldName = 'barcode'
      Size = 100
    end
    object mtResponsedigitableLine: TStringField
      FieldName = 'digitableLine'
      Size = 100
    end
    object mtResponsediscountAmount: TFloatField
      FieldName = 'discountAmount'
    end
    object mtResponsecontributorDocument: TStringField
      FieldName = 'contributorDocument'
      Size = 100
    end
    object mtResponsecontributorName: TStringField
      FieldName = 'contributorName'
      Size = 100
    end
    object mtResponsestateRegistration: TStringField
      FieldName = 'stateRegistration'
      Size = 100
    end
    object mtResponseactiveDebit: TStringField
      FieldName = 'activeDebit'
      Size = 100
    end
    object mtResponserevenueCode: TStringField
      FieldName = 'revenueCode'
      Size = 100
    end
    object mtResponsereferencePeriod: TStringField
      FieldName = 'referencePeriod'
      Size = 100
    end
    object mtResponsepaymentCode: TStringField
      FieldName = 'paymentCode'
      Size = 100
    end
    object mtResponseinstallment: TStringField
      FieldName = 'installment'
      Size = 100
    end
    object mtResponsetaxAmount: TFloatField
      FieldName = 'taxAmount'
    end
    object mtResponseotherAmount: TFloatField
      FieldName = 'otherAmount'
    end
    object mtResponsemonetaryAdjustment: TFloatField
      FieldName = 'monetaryAdjustment'
    end
    object mtResponsereportingPeriod: TStringField
      FieldName = 'reportingPeriod'
      Size = 100
    end
    object mtResponsereferenceNumber: TStringField
      FieldName = 'referenceNumber'
      Size = 100
    end
    object mtResponseassessmentPeriod: TStringField
      FieldName = 'assessmentPeriod'
      Size = 100
    end
    object mtResponsecalculationYear: TStringField
      FieldName = 'calculationYear'
      Size = 100
    end
    object mtResponsevehicleRenavam: TStringField
      FieldName = 'vehicleRenavam'
      Size = 100
    end
    object mtResponsestate: TStringField
      FieldName = 'state'
      Size = 100
    end
    object mtResponsemunicipalCode: TStringField
      FieldName = 'municipalCode'
      Size = 100
    end
    object mtResponsevehiclePlates: TStringField
      FieldName = 'vehiclePlates'
      Size = 100
    end
    object mtResponsepaymentOption: TFloatField
      FieldName = 'paymentOption'
    end
    object mtResponseCRVLWithdrawalOption: TFloatField
      FieldName = 'CRVLWithdrawalOption'
    end
    object mtResponsemovimentCode: TStringField
      FieldName = 'movimentCode'
      Size = 100
    end
    object mtResponsecomplementaryCode: TStringField
      FieldName = 'complementaryCode'
      Size = 100
    end
    object mtResponseauthenticationRegister: TStringField
      FieldName = 'authenticationRegister'
      Size = 100
    end
    object mtResponsecreatedAt: TStringField
      FieldName = 'createdAt'
      Size = 100
    end
    object mtResponseupdatedAt: TStringField
      FieldName = 'updatedAt'
      Size = 100
    end
    object mtResponsemessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtResponsecode: TIntegerField
      FieldName = 'code'
    end
    object mtResponsetags: TDataSetField
      FieldName = 'tags'
    end
  end
  object dsResponse: TDataSource
    DataSet = mtResponse
    Left = 56
    Top = 144
  end
  object mtoccurrences: TFDMemTable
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
    Left = 240
    Top = 72
    object mtoccurrencesid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtoccurrencesid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtoccurrencescode: TStringField
      FieldName = 'code'
      Size = 100
    end
    object mtoccurrencesoccurrenceDate: TStringField
      FieldName = 'occurrenceDate'
      Size = 100
    end
    object mtoccurrencesmessage: TStringField
      FieldName = 'message'
      Size = 200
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
