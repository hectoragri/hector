object MADTemp: TMADTemp
  OldCreateOrder = False
  OnCreate = TempoDonCreate
  Height = 377
  Width = 309
  object LCEss: TCtnDefEssai
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    Left = 64
    Top = 192
  end
  object SBIBTemp: TDataSource
    DataSet = BIBTmp
    Left = 64
    Top = 72
  end
  object SBIBREG: TDataSource
    DataSet = BIBREG
    Left = 64
    Top = 128
  end
  object REGExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select * From HECREG50'
      'Where IdentObj=:IdentObj')
    Left = 16
    Top = 192
  end
  object BIBREG: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecbib50 where  '
      ' identobjtoc=:identobjtoc')
    Left = 16
    Top = 128
  end
  object BIBTmp: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecbib50')
    Left = 16
    Top = 72
  end
end
