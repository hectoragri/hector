object MADFiltre: TMADFiltre
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 367
  Width = 389
  object filtre: TCtnHecFiltre
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setFiltre
    CtnParentList = LFiltre
    ReadWrite = True
    _01_IdUtilisateur = 0
    _02_IdFiltre = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    CtnMasterSource = MFiltre
    CtnMasterFields = 'IdUtilisateur;IdFiltre;'
    PrepareDictionary = True
    Left = 128
    Top = 88
  end
  object MFiltre: TMasterCtnHecFiltre
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdUtilisateur = 0
    _01_IdFiltre = 0
    Left = 128
    Top = 32
  end
  object dsfiltre: TDataSource
    DataSet = setFiltre
    Left = 224
    Top = 88
  end
  object fbUser: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT UTILISATEUR,IDUTILISATEUR FROM HECUTI50 '
      'WHERE APPLI='#39'HECTOR'#39
      'ORDER BY UTILISATEUR')
    AfterScroll = fbUserAfterScroll
    OnCalcFields = fbUserCalcFields
    AutoCommit = True
    Left = 176
    Top = 168
    object fbUserUTILISATEUR: TFIBStringField
      FieldName = 'UTILISATEUR'
      EmptyStrToNull = True
    end
    object fbUserIDUTILISATEUR: TFIBIntegerField
      FieldName = 'IDUTILISATEUR'
    end
    object fbUseridfiltre: TIntegerField
      FieldKind = fkCalculated
      FieldName = 'idfiltre'
      Calculated = True
    end
  end
  object dsFiltre2: TDataSource
    DataSet = fbUser
    Left = 224
    Top = 168
  end
  object LFiltre: TCtnObjectList
    CtnMaster = MFiltre
    CtnDetail = filtre
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 80
    Top = 64
  end
  object setFiltre: TCtnDataSet
    CtnObject = filtre
    Active = True
    Left = 176
    Top = 88
  end
end
