object MADLoc: TMADLoc
  OldCreateOrder = False
  Height = 225
  Width = 346
  object LOC: TCtnHecloc50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetLOC
    CtnParentList = LLOC
    ReadWrite = True
    _01_IdInformation = 0
    _02_IdObjLoc = 0
    _03_IdRecord = 0
    _06_IdProprietaire = 0
    _08_IdLocalisation = 0
    _10_Internet = False
    _11_IdAuteur = 0
    _12_IdObjLigne = 0
    _13_IdObjColonne = 0
    _14_IdObjBloc = 0
    _15_IdObjFacteur = 0
    _16_IdObjNiveau = 0
    _17_IdObjPlacette = 0
    _18_IdObjIndividu = 0
    _19_IdObjOrgane = 0
    _32_IdTypeAcces = 0
    _45_Valide = False
    PrepareDictionary = True
    Left = 66
    Top = 32
  end
  object SLOC: TDataSource
    DataSet = SetLOC
    Left = 136
    Top = 32
  end
  object LLOC: TCtnObjectList
    CtnDetail = LOC
    ReadWrite = True
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 32
    Top = 32
  end
  object SetLOC: TCtnDataSet
    CtnObject = LOC
    Active = True
    Left = 101
    Top = 32
  end
end
