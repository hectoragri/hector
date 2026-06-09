object MadOutils: TMadOutils
  OldCreateOrder = False
  Height = 329
  Width = 595
  object SBOutils: TDataSource
    DataSet = BOutils
    Left = 64
    Top = 24
  end
  object BOutils: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update communes'
      'set'
      '  codepostal = :codepostal,'
      '  nom = :nom'
      'where'
      '  codeinsee = :codeinsee'
      '')
    InsertSQL.Strings = (
      'insert into communes'
      '  (codeinsee,codepostal,nom)'
      'values'
      '  (:codeinsee, :codepostal,:nom)')
    SelectSQL.Strings = (
      'select * from hecout50'
      ' where identobj='#39'REFERENC'#39
      'order by idtypeoutil,nom_modele')
    AfterScroll = BOutilsAfterScroll
    Left = 32
    Top = 24
  end
  object OUTILS: TCtnHECOUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setOutils
    CtnList = loutils
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _05_IdTypeOutil = 0
    _06_IdMarque = 0
    _07_IdModele = 0
    _09_Internet = False
    PrepareDictionary = True
    Left = 168
    Top = 104
  end
  object DetailOutils: TCtnHECDUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setDetailOutils
    CtnParentList = loutils
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdMachine = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOptionMachine = 0
    _06_IdOption = 0
    _08_Valide = False
    _09_IdUniteValeur = 0
    _10_IdUniteValeur = 0
    _11_IdTypeValeur = 0
    _14_Valeur_Boolean = False
    PrepareDictionary = True
    CtnMasterSource = OUTILS
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj;'
    Left = 168
    Top = 168
  end
  object MasterCtnHECOUT501: TMasterCtnHECOUT50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 464
    Top = 208
  end
  object loutils: TCtnObjectList
    CtnMaster = OUTILS
    CtnDetail = DetailOutils
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 112
    Top = 128
  end
  object setOutils: TCtnDataSet
    CtnObject = OUTILS
    Active = True
    Left = 232
    Top = 104
  end
  object sOutils: TDataSource
    DataSet = setOutils
    Left = 288
    Top = 104
  end
  object setDetailOutils: TCtnDataSet
    CtnObject = DetailOutils
    Active = True
    Left = 232
    Top = 168
  end
  object sDetailOutils: TDataSource
    DataSet = setDetailOutils
    Left = 288
    Top = 168
  end
end
