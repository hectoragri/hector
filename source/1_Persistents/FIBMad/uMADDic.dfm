object MADDic: TMADDic
  OldCreateOrder = False
  Height = 330
  Width = 564
  object SBDID: TDataSource
    DataSet = BDID
    Left = 64
    Top = 24
  end
  object BDID: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecdid50'
      'set'
      '  IDOBJ = :IDOBJ,'
      '  IDRECORD = :IDRECORD,'
      'famille=:famille,'
      'sousfamille=:sousfamille,'
      'description=:description'
      'where'
      '  IDOBJ = :OLD_IDOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecDID50'
      '  (IDOBJ, IDRECORD,famille,sousfamille,description)'
      'values'
      '  (:IDOBJ, :IDRECORD,:famille,:sousfamille,:description)')
    SelectSQL.Strings = (
      'select * from hecdid50 where actif='#39'T'#39
      'order by famille,sousfamille,idobj,lcid,idculture')
    AfterScroll = BDIDAfterScroll
    Left = 32
    Top = 24
  end
  object LDic: TCtnObjectList
    CtnMaster = DID
    CtnDetail = DIC
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 176
    Top = 48
  end
  object DID: TCtnHECDID501
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdObj = 0
    _01_LcId = 0
    _03_IdCulture = 0
    _07_OrdreAlpha = False
    _12_IdObjSource = 0
    _14_SaufDetail = False
    _15_Actif = False
    OnAfterLoad = DIDAfterLoad
    PrepareDictionary = True
    _09_IdRecord = 0
    Left = 216
    Top = 24
  end
  object DIC: TCtnHECDIC501
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCId = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    _06_IdOrdre = 0
    _10_IdRecord = 0
    _16_IdUnite = 0
    _17_Visible = False
    _18_IdSousDictionnaire = 0
    _19_IdSociete = 0
    PrepareDictionary = True
    CtnMasterSource = DID
    CtnMasterFields = 'IdObj;lcid;idculture;'
    Left = 216
    Top = 80
  end
  object setDID: TCtnDataSet
    CtnObject = DID
    Active = True
    Left = 256
    Top = 24
  end
  object sDID: TDataSource
    DataSet = setDID
    Left = 296
    Top = 24
  end
  object setDIC: TCtnDataSet
    CtnObject = DIC
    Active = True
    AfterInsert = setDICAfterInsert
    BeforeScroll = setDICBeforeScroll
    AfterScroll = setDICAfterScroll
    Left = 256
    Top = 80
  end
  object sDIC: TDataSource
    DataSet = setDIC
    Left = 296
    Top = 80
  end
  object Synonymes: TCtnHecdicmemodetail
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCID = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    _06_IdRecord = 0
    PrepareDictionary = True
    CtnMasterSource = DIC
    CtnMasterFields = 'IdDictionnaire;lcid;idculture;IdElement;'
    Left = 184
    Top = 160
  end
  object setSyno: TCtnDataSet
    CtnObject = Synonymes
    Active = True
    Left = 240
    Top = 160
  end
  object sSyno: TDataSource
    DataSet = setSyno
    Left = 288
    Top = 160
  end
  object MSYN: TMasterCtnHecDicsyn
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCID = 0
    _03_IdCulture = 0
    _05_IdElement = 0
    PrepareDictionary = True
    CtnMasterSource = DIC
    CtnMasterFields = 'IdDictionnaire;lcid;idculture;IdElement;'
    Left = 416
    Top = 24
  end
  object SYN: TCtnHecDicsyn
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire_p = 0
    _01_LCID_p = 0
    _02_IdElement_p = 0
    _03_IdCulture_p = 0
    _03_Idobj = 0
    _04_IdRecord = 0
    _10_IdDictionnaire_f = 0
    _11_IdElement_f = 0
    _12_LCID_f = 0
    _14_IdCulture_f = 0
    PrepareDictionary = True
    CtnMasterSource = MSYN
    CtnMasterFields = 
      'IdDictionnaire:IdDictionnaire_p;lcid:lcid_p;idculture:idculture_' +
      'p;IdElement:IdElement_p;'
    Left = 416
    Top = 72
  end
  object LSYN: TCtnObjectList
    CtnMaster = MSYN
    CtnDetail = SYN
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 376
    Top = 48
  end
  object MAgroEdi: TMasterCtnHecDicAgroEdi
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCID = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    PrepareDictionary = True
    CtnMasterSource = DIC
    CtnMasterFields = 'IdDictionnaire;lcid;idculture;IdElement;'
    Left = 416
    Top = 128
  end
  object AgroEdi: TCtnHecDicAgroEdi
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCID = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    _06_Idobj = 0
    _08_IdRecord = 0
    _10_IdUnite = 0
    PrepareDictionary = True
    CtnMasterSource = MAgroEdi
    CtnMasterFields = 'IdDictionnaire;lcid;idculture;IdElement;'
    Left = 416
    Top = 176
  end
  object lAgroEdi: TCtnObjectList
    CtnMaster = MAgroEdi
    CtnDetail = AgroEdi
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 376
    Top = 152
  end
  object sAgroEdi: TDataSource
    DataSet = setAgroEdi
    Left = 504
    Top = 176
  end
  object setAgroEdi: TCtnDataSet
    CtnObject = AgroEdi
    Active = True
    Left = 464
    Top = 176
  end
  object ds: TJvCsvDataSet
    Separator = #9
    AutoBackupCount = 0
    Left = 72
    Top = 240
  end
  object FDGUIxWaitCursor1: TFDGUIxWaitCursor
    Provider = 'Console'
    Left = 272
    Top = 240
  end
  object PGBetadigitis: TFDConnection
    Params.Strings = (
      
        'Server=betadigitis-shayofae.cbgbewyv585i.eu-west-3.rds.amazonaws' +
        '.com'
      'User_Name=betadigitis'
      'Password=coclicot'
      'Database=betadigitis_shayofae'
      'DriverID=PG'
      'ApplicationName=betadigitis_server')
    ResourceOptions.AssignedValues = [rvAutoConnect, rvAutoReconnect]
    ResourceOptions.AutoReconnect = True
    LoginPrompt = False
    Left = 184
    Top = 240
  end
end
