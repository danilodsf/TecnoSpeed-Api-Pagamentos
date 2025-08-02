object DM_Bilhetagem: TDM_Bilhetagem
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
    Left = 424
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
    MasterSource = dspayers
    MasterFields = 'id2'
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
    object mtpaymentscreatedAt: TStringField
      FieldName = 'createdAt'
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
    object mtresponsecreatedAt: TStringField
      FieldName = 'createdAt'
      Size = 100
    end
    object mtresponseupdatedAt: TStringField
      FieldName = 'updatedAt'
      Size = 100
    end
    object mtresponsecode: TIntegerField
      FieldName = 'code'
    end
    object mtresponsemessage: TStringField
      FieldName = 'message'
      Size = 200
    end
    object mtresponsecnpjsh: TStringField
      FieldName = 'cnpjsh'
      Size = 100
    end
    object mtresponsetotalPayments: TIntegerField
      FieldName = 'totalPayments'
    end
    object mtresponsetotalVan: TIntegerField
      FieldName = 'totalVan'
    end
    object mtresponsepage: TIntegerField
      FieldName = 'page'
    end
    object mtresponsetotalPages: TIntegerField
      FieldName = 'totalPages'
    end
    object mtresponsetotalRecords: TIntegerField
      FieldName = 'totalRecords'
    end
  end
  object dspayments: TDataSource
    DataSet = mtpayments
    Left = 248
    Top = 144
  end
  object mtpayers: TFDMemTable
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
    Left = 144
    Top = 72
    object IntegerField6: TIntegerField
      FieldName = 'id'
      Visible = False
    end
    object IntegerField7: TIntegerField
      AutoGenerateValue = arAutoInc
      FieldName = 'id2'
      Visible = False
    end
    object mtpayersqtdePayments: TIntegerField
      FieldName = 'qtdePayments'
    end
    object mtpayersqtdeVan: TIntegerField
      FieldName = 'qtdeVan'
    end
    object mtpayerscpfCnpj: TStringField
      FieldName = 'cpfCnpj'
      Size = 100
    end
  end
  object dspayers: TDataSource
    DataSet = mtpayers
    Left = 144
    Top = 144
  end
end
