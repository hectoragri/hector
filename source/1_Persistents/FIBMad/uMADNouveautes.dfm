object MadNouveautes: TMadNouveautes
  OldCreateOrder = False
  Height = 218
  Width = 297
  object SBNouveautes: TDataSource
    DataSet = BNouveautes
    Left = 96
    Top = 16
  end
  object BNouveautes: TMemoryDataset
    OnCalcFields = BNouveautesCalcFields
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      'select * from hecnouveautes order by  daterealisation desc')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 24
    Top = 16
    object BNouveautesDate: TDateField
      FieldKind = fkCalculated
      FieldName = 'Date'
      Calculated = True
    end
    object BNouveautesType: TStringField
      FieldKind = fkCalculated
      FieldName = 'Type'
      Size = 30
      Calculated = True
    end
    object BNouveautesRegion: TStringField
      FieldKind = fkCalculated
      FieldName = 'Region'
      Size = 1
      Calculated = True
    end
    object BNouveautesEssai: TStringField
      FieldKind = fkCalculated
      FieldName = 'Essai'
      Size = 5
      Calculated = True
    end
  end
end
