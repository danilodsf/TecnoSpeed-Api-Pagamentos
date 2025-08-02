object DM_DPVAT: TDM_DPVAT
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
    object mtResponsepaymentType: TIntegerField
      FieldName = 'paymentType'
    end
    object mtResponseaccountHash: TStringField
      FieldName = 'accountHash'
      Size = 100
    end
    object mtResponserevenueCode: TStringField
      FieldName = 'revenueCode'
      Size = 100
    end
    object mtResponsepaymentDate: TStringField
      FieldName = 'paymentDate'
      Size = 100
    end
    object mtResponsecontributorDocument: TStringField
      FieldName = 'contributorDocument'
      Size = 200
    end
    object mtResponsedescription: TStringField
      FieldName = 'description'
      Size = 100
    end
    object mtResponsenominalAmount: TFloatField
      FieldName = 'nominalAmount'
    end
    object mtResponsecontributorName: TStringField
      FieldName = 'contributorName'
      Size = 200
    end
    object mtResponsecalculationYear: TStringField
      FieldName = 'calculationYear'
      Size = 100
    end
    object mtResponseamount: TFloatField
      FieldName = 'amount'
    end
    object mtResponsedueDate: TStringField
      FieldName = 'dueDate'
      Size = 100
    end
    object mtResponsemunicipalCode: TStringField
      FieldName = 'municipalCode'
      Size = 100
    end
    object mtResponsediscountAmount: TFloatField
      FieldName = 'discountAmount'
    end
    object mtResponsestate: TStringField
      FieldName = 'state'
      Size = 100
    end
    object mtResponsevehiclePlates: TStringField
      FieldName = 'vehiclePlates'
      Size = 100
    end
    object mtResponsepaymentOption: TIntegerField
      FieldName = 'paymentOption'
    end
    object mtResponsevehicleRenavam: TStringField
      FieldName = 'vehicleRenavam'
      Size = 100
    end
    object mtResponseCRVLWithdrawalOption: TIntegerField
      FieldName = 'CRVLWithdrawalOption'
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
