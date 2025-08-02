object DM_Webhooks: TDM_Webhooks
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 265
  Width = 512
  object mtheaders: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsNotification
    MasterFields = 'id2'
    DetailFields = 'id'
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 232
    Top = 72
    object mtheadersid: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtheaderslogin: TStringField
      FieldName = 'login'
      Size = 100
    end
    object mtheaderstoken: TStringField
      FieldName = 'token'
      Size = 100
    end
  end
  object mterrors: TFDMemTable
    IndexFieldNames = 'id'
    MasterSource = dsNotification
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
  object mtnotification: TFDMemTable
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
    Left = 136
    Top = 72
    object IntegerField1: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object mtnotificationid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtnotificationuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtnotificationtype: TStringField
      FieldName = 'type'
      Size = 100
    end
    object mtnotificationemail: TStringField
      FieldName = 'email'
      Size = 100
    end
    object mtnotificationcc: TStringField
      FieldName = 'cc'
      Size = 100
    end
    object mtnotificationurl: TStringField
      FieldName = 'url'
      Size = 100
    end
    object mtnotificationmobile: TStringField
      FieldName = 'mobile'
      Size = 100
    end
    object mtnotificationhappen: TDataSetField
      FieldName = 'happen'
    end
    object mtnotificationmessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtnotificationcode: TIntegerField
      FieldName = 'code'
    end
  end
  object dsNotification: TDataSource
    DataSet = mtnotification
    Left = 136
    Top = 144
  end
  object mthappen: TFDMemTable
    DataSetField = mtnotificationhappen
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    Left = 440
    Top = 72
    object mthappenVALUE: TStringField
      FieldName = 'VALUE'
      Size = 200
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
    Left = 40
    Top = 72
    object mtResponseid: TIntegerField
      FieldName = 'id'
    end
    object mtResponseid2: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
    end
    object mtResponseuniqueId: TStringField
      FieldName = 'uniqueId'
      Size = 100
    end
    object mtResponsetype: TStringField
      FieldName = 'type'
      Size = 100
    end
    object mtResponseemail: TStringField
      FieldName = 'email'
      Size = 100
    end
    object mtResponsecc: TStringField
      FieldName = 'cc'
      Size = 100
    end
    object mtResponseurl: TStringField
      FieldName = 'url'
      Size = 100
    end
    object mtResponsehappen: TDataSetField
      AutoGenerateValue = arAutoInc
      FieldName = 'happen'
    end
  end
  object dsResponse: TDataSource
    DataSet = mtResponse
    Left = 40
    Top = 144
  end
end
