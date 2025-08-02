object DM_Remessa: TDM_Remessa
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mterrors: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsResponse
    MasterFields = 'id2'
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
  object dsResponse: TDataSource
    DataSet = mtresponse
    Left = 56
    Top = 144
  end
  object mtpayments: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsResponse
    MasterFields = 'id2'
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
      Visible = False
    end
    object mtpaymentsuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtpaymentsaccountHash: TStringField
      FieldName = 'accountHash'
      Size = 100
    end
    object mtpaymentspaymentType: TIntegerField
      FieldName = 'paymentType'
    end
    object mtpaymentspaymentForm: TStringField
      FieldName = 'paymentForm'
      Size = 100
    end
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
    object mtresponseid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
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
    object mtresponseremittanceType: TStringField
      FieldName = 'remittanceType'
      Size = 100
    end
    object mtresponsecomplement: TIntegerField
      FieldName = 'complement'
    end
    object mtresponsecode: TIntegerField
      FieldName = 'code'
    end
    object mtresponsemessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtresponsecontent: TBlobField
      FieldName = 'content'
    end
  end
  object dspayments: TDataSource
    DataSet = mtpayments
    Left = 152
    Top = 144
  end
  object mtdata: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsResponse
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
    object IntegerField2: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object IntegerField3: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtdatauniqueid: TStringField
      FieldName = 'uniqueid'
      Size = 100
    end
    object mtdatacreatedAt: TStringField
      FieldName = 'createdAt'
      Size = 100
    end
  end
  object mtmeta: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsResponse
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
    Top = 152
    object IntegerField4: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object IntegerField5: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtmetacount: TIntegerField
      FieldName = 'count'
    end
    object mtmetapage: TIntegerField
      FieldName = 'page'
    end
    object mtmetatotalPages: TIntegerField
      FieldName = 'totalPages'
    end
  end
end
