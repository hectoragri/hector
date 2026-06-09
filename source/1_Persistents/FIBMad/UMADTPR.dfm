object MADTPR: TMADTPR
  OldCreateOrder = False
  OnDestroy = DataModuleDestroy
  Height = 492
  Width = 567
  object BMAT: TpFIBDataSet
    UpdateSQL.Strings = (
      'update hecmat50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  DATECREATION = :DATECREATION,'
      '  NOM = :NOM,'
      '  DESCRIPTION = :DESCRIPTION'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    DeleteSQL.Strings = (
      'delete from hecmat50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    InsertSQL.Strings = (
      'insert into hecmat50'
      '  (IDENTOBJ, IDRECORD, DATECREATION, NOM, DESCRIPTION)'
      'values'
      '  (:IDENTOBJ, :IDRECORD, :DATECREATION, :NOM, :DESCRIPTION)')
    SelectSQL.Strings = (
      'select * from HECMAT50 order by nom')
    AfterScroll = BMATAfterScroll
    Left = 24
    Top = 16
  end
  object SBMAT: TDataSource
    DataSet = BMAT
    Left = 64
    Top = 16
  end
  object MAT: TCtnHECMAT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _00_IDENTOBJ = 0
    _01_IDRECORD = 0
    _05_IDFamille = 0
    _10_RangProfil = 0
    _11_Code_AgriTox = 0
    PrepareDictionary = False
    Left = 128
    Top = 16
  end
  object setMAT: TCtnDataSet
    CtnObject = MAT
    Active = True
    Left = 168
    Top = 16
  end
  object SMAT: TDataSource
    DataSet = setMAT
    OnDataChange = SMATDataChange
    Left = 208
    Top = 16
  end
  object MMAC: TMasterCtnHECMAC50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TPR
    CtnMasterFields = 'IDENTOBJ;'
    CtnList = LMAC
    ReadWrite = True
    Left = 184
    Top = 136
  end
  object MAC: TCtnHECMAC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LMAC
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDMATIEREACTIVE = 0
    _06_IDUNITE = 0
    PrepareDictionary = False
    CtnMasterSource = MMAC
    CtnMasterFields = 'IDENTOBJ;'
    Left = 184
    Top = 184
  end
  object MUSA: TMasterCtnHECUSA50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TPR
    CtnMasterFields = 'IDENTOBJ;'
    CtnList = LUSA
    ReadWrite = True
    Left = 192
    Top = 232
  end
  object USA: TCtnHECUSA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LUSA
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDORDRE = 0
    _04_IDCULTURE = 0
    _05_IDTYPEENNEMI = 0
    _06_IDENNEMI = 0
    _07_IDSTADE = 0
    _09_IDUNITE = 0
    PrepareDictionary = False
    CtnMasterSource = MUSA
    CtnMasterFields = 'IDENTOBJ;'
    Left = 192
    Top = 288
  end
  object LMAC: TCtnObjectList
    CtnMaster = MMAC
    CtnDetail = MAC
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 152
    Top = 152
  end
  object LUSA: TCtnObjectList
    CtnMaster = MUSA
    CtnDetail = USA
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 160
    Top = 256
  end
  object setMAC: TCtnDataSet
    CtnObject = MAC
    Active = True
    Left = 224
    Top = 184
  end
  object setUSA: TCtnDataSet
    CtnObject = USA
    Active = True
    Left = 224
    Top = 288
  end
  object SMAC: TDataSource
    DataSet = setMAC
    Left = 256
    Top = 184
  end
  object sUSA: TDataSource
    DataSet = setUSA
    Left = 256
    Top = 288
  end
  object BTPR: TpFIBDataSet
    UpdateSQL.Strings = (
      'update hectpr50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  IDELEMENT = :IDELEMENT,'
      '  IDTYPEPRODUIT = :IDTYPEPRODUIT,'
      '  DATECREATION = :DATECREATION,'
      '  NOM = :NOM,'
      '  NOMPROVISOIRE = :NOMPROVISOIRE,'
      '  IDFABRICANT = :IDFABRICANT,'
      '  IDDISTRIBUTEUR = :IDDISTRIBUTEUR,'
      '  IDFORMULATION = :IDFORMULATION,'
      '  DESCRIPTION = :DESCRIPTION,'
      '  ANNEEHOMOLOGATION = :ANNEEHOMOLOGATION,'
      '  REHOMOLOGATION = :REHOMOLOGATION,'
      '  APV = :APV'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    DeleteSQL.Strings = (
      'delete from hectpr50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    InsertSQL.Strings = (
      'insert into hectpr50'
      
        '  (IDENTOBJ, IDRECORD, IDELEMENT, IDTYPEPRODUIT, DATECREATION, N' +
        'OM, NOMPROVISOIRE, '
      
        '   IDFABRICANT, IDDISTRIBUTEUR, IDFORMULATION, DESCRIPTION, ANNE' +
        'EHOMOLOGATION, '
      '   REHOMOLOGATION, APV)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :IDELEMENT, :IDTYPEPRODUIT, :DATECREATI' +
        'ON, :NOM, '
      
        '   :NOMPROVISOIRE, :IDFABRICANT, :IDDISTRIBUTEUR, :IDFORMULATION' +
        ', :DESCRIPTION, '
      '   :ANNEEHOMOLOGATION, :REHOMOLOGATION, :APV)')
    SelectSQL.Strings = (
      'select * from hectpr50 order by nom')
    AfterScroll = BTPRAfterScroll
    OnCalcFields = BTPRCalcFields
    Left = 24
    Top = 80
    object BTPRIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTPRIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
    end
    object BTPRIDELEMENT: TIntegerField
      FieldName = 'IDELEMENT'
    end
    object BTPRIDTYPEPRODUIT: TIntegerField
      FieldName = 'IDTYPEPRODUIT'
    end
    object BTPRDATECREATION: TDateTimeField
      FieldName = 'DATECREATION'
    end
    object BTPRNOM: TFIBStringField
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTPRNOMPROVISOIRE: TFIBStringField
      FieldName = 'NOMPROVISOIRE'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTPRIDFABRICANT: TIntegerField
      FieldName = 'IDFABRICANT'
    end
    object BTPRIDDISTRIBUTEUR: TIntegerField
      FieldName = 'IDDISTRIBUTEUR'
    end
    object BTPRIDFORMULATION: TIntegerField
      FieldName = 'IDFORMULATION'
    end
    object BTPRDESCRIPTION: TFIBStringField
      FieldName = 'DESCRIPTION'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTPRANNEEHOMOLOGATION: TDateTimeField
      FieldName = 'ANNEEHOMOLOGATION'
    end
    object BTPRREHOMOLOGATION: TDateTimeField
      FieldName = 'REHOMOLOGATION'
    end
    object BTPRAPV: TFIBStringField
      FieldName = 'APV'
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTPRTYPEPRODUIT: TStringField
      FieldKind = fkCalculated
      FieldName = 'TYPEPRODUIT'
      Size = 30
      Calculated = True
    end
    object BTPRFABRICANT: TStringField
      FieldKind = fkCalculated
      FieldName = 'FABRICANT'
      Size = 30
      Calculated = True
    end
    object BTPRDISTRIBUTEUR: TStringField
      FieldKind = fkCalculated
      FieldName = 'DISTRIBUTEUR'
      Size = 30
      Calculated = True
    end
    object BTPRFORMULATION: TStringField
      FieldKind = fkCalculated
      FieldName = 'FORMULATION'
      Size = 30
      Calculated = True
    end
  end
  object SBTPR: TDataSource
    DataSet = BTPR
    Left = 64
    Top = 80
  end
  object TPR: TCtnHECTPR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    OnAfterLoad = TPRAfterLoad
    _01_IDRECORD = 0
    _02_IDELEMENT = 0
    _03_IDTYPEPRODUIT = 0
    _07_IDFABRICANT = 0
    _08_IDDISTRIBUTEUR = 0
    _09_IDFORMULATION = 0
    _14_IDUNITEUSAGE = 0
    _15_IDUTILISATION = 0
    _16_IDUSAGEBETTERAVE = 0
    _17_Internet = False
    _19_IDPRODUITReference = 0
    _21_Betsy = False
    _24_VisibleDictionnaire = False
    PrepareDictionary = False
    Left = 128
    Top = 78
  end
  object setTPR: TCtnDataSet
    CtnObject = TPR
    Active = True
    Left = 168
    Top = 78
  end
  object STPR: TDataSource
    DataSet = setTPR
    Left = 208
    Top = 78
  end
  object SBMelanges: TDataSource
    DataSet = BMELANGES
    Left = 104
    Top = 344
  end
  object BMELANGES: TpFIBDataSet
    DeleteSQL.Strings = (
      'delete from melanges_phyto'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    SelectSQL.Strings = (
      
        'select identobj, idobjloc, idtraitement, iddgal,amm, idfiche, st' +
        'atut'
      'from melanges_phyto '
      'order by idfiche')
    AfterScroll = BMELANGESAfterScroll
    OnCalcFields = BMELANGESCalcFields
    Left = 32
    Top = 296
    object BMELANGESaffStatut: TStringField
      FieldKind = fkCalculated
      FieldName = 'affStatut'
      Size = 30
      Calculated = True
    end
    object BMELANGESaffAmm: TStringField
      FieldKind = fkCalculated
      FieldName = 'affAmm'
      Size = 30
      Calculated = True
    end
    object BMELANGESaffFiche: TStringField
      FieldKind = fkCalculated
      FieldName = 'affFiche'
      Size = 30
      Calculated = True
    end
    object BMELANGESidentobj: TStringField
      FieldName = 'identobj'
      Size = 8
    end
    object BMELANGESamm: TStringField
      FieldName = 'amm'
    end
    object BMELANGESidfiche: TStringField
      FieldName = 'idfiche'
    end
    object BMELANGESstatut: TIntegerField
      FieldName = 'statut'
    end
    object BMELANGESidobjloc: TIntegerField
      FieldName = 'idobjloc'
    end
    object BMELANGESidtraitement: TIntegerField
      FieldName = 'idtraitement'
    end
    object BMELANGESIDDgal: TStringField
      FieldName = 'IDDgal'
      Size = 40
    end
  end
  object MEL: TCtnMelanges_phyto
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _06_IdRecord = 0
    _12_Statut = 0
    PrepareDictionary = True
    Left = 208
    Top = 352
  end
  object CtnListPRO: TCtnObjectList
    CtnMaster = MEL
    CtnDetail = PRO
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 168
    Top = 370
  end
  object PRO: TCtnHECPRO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetPRO
    CtnParentList = CtnListPRO
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _06_IdTypeProduit = 0
    _07_IdProduit = 0
    _09_IdUnite = 0
    PrepareDictionary = True
    CtnMasterSource = MEL
    CtnMasterFields = 'IdentObj;IdObjLoc;IdTraitement;'
    Left = 212
    Top = 402
  end
  object SetPRO: TCtnDataSet
    CtnObject = PRO
    Active = True
    Left = 240
    Top = 402
  end
  object SPRO: TDataSource
    DataSet = SetPRO
    Left = 272
    Top = 402
  end
  object setMEL: TCtnDataSet
    CtnObject = MEL
    Active = True
    Left = 240
    Top = 354
  end
  object SMEL: TDataSource
    DataSet = setMEL
    Left = 272
    Top = 354
  end
  object BInsertMel: TpFIBDataSet
    Left = 32
    Top = 248
  end
  object BTEST: TpFIBDataSet
    DeleteSQL.Strings = (
      'delete from melanges_phyto'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    SelectSQL.Strings = (
      
        'select identobj, idobjloc, idtraitement, iddgal,amm, idfiche, st' +
        'atut'
      'from melanges_phyto '
      'order by idfiche')
    Left = 32
    Top = 352
    object StringField1: TStringField
      FieldKind = fkCalculated
      FieldName = 'affStatut'
      Size = 30
      Calculated = True
    end
    object StringField2: TStringField
      FieldKind = fkCalculated
      FieldName = 'affAmm'
      Size = 30
      Calculated = True
    end
    object StringField3: TStringField
      FieldKind = fkCalculated
      FieldName = 'affFiche'
      Size = 30
      Calculated = True
    end
    object StringField4: TStringField
      FieldName = 'identobj'
      Size = 8
    end
    object StringField5: TStringField
      FieldName = 'amm'
    end
    object StringField6: TStringField
      FieldName = 'idfiche'
    end
    object IntegerField1: TIntegerField
      FieldName = 'statut'
    end
    object IntegerField2: TIntegerField
      FieldName = 'idobjloc'
    end
    object IntegerField3: TIntegerField
      FieldName = 'idtraitement'
    end
    object StringField7: TStringField
      FieldName = 'IDDgal'
      Size = 40
    end
  end
  object FIBDataSet2: TpFIBDataSet
    DeleteSQL.Strings = (
      'delete from melanges_phyto'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    SelectSQL.Strings = (
      
        'select identobj, idobjloc, idtraitement, iddgal,amm, idfiche, st' +
        'atut'
      'from melanges_phyto '
      'order by idfiche')
    AfterScroll = BMELANGESAfterScroll
    OnCalcFields = BMELANGESCalcFields
    Left = 440
    Top = 344
    object StringField15: TStringField
      FieldKind = fkCalculated
      FieldName = 'affStatut'
      Size = 30
      Calculated = True
    end
    object StringField16: TStringField
      FieldKind = fkCalculated
      FieldName = 'affAmm'
      Size = 30
      Calculated = True
    end
    object StringField17: TStringField
      FieldKind = fkCalculated
      FieldName = 'affFiche'
      Size = 30
      Calculated = True
    end
    object StringField18: TStringField
      FieldName = 'identobj'
      Size = 8
    end
    object StringField19: TStringField
      FieldName = 'amm'
    end
    object StringField20: TStringField
      FieldName = 'idfiche'
    end
    object IntegerField7: TIntegerField
      FieldName = 'statut'
    end
    object IntegerField8: TIntegerField
      FieldName = 'idobjloc'
    end
    object IntegerField9: TIntegerField
      FieldName = 'idtraitement'
    end
    object StringField21: TStringField
      FieldName = 'IDDgal'
      Size = 40
    end
  end
  object FIBDataSet3: TpFIBDataSet
    DeleteSQL.Strings = (
      'delete from melanges_phyto'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ')
    SelectSQL.Strings = (
      
        'select identobj, idobjloc, idtraitement, iddgal,amm, idfiche, st' +
        'atut'
      'from melanges_phyto '
      'order by idfiche')
    AfterScroll = BMELANGESAfterScroll
    OnCalcFields = BMELANGESCalcFields
    Left = 360
    Top = 344
    object StringField22: TStringField
      FieldKind = fkCalculated
      FieldName = 'affStatut'
      Size = 30
      Calculated = True
    end
    object StringField23: TStringField
      FieldKind = fkCalculated
      FieldName = 'affAmm'
      Size = 30
      Calculated = True
    end
    object StringField24: TStringField
      FieldKind = fkCalculated
      FieldName = 'affFiche'
      Size = 30
      Calculated = True
    end
    object StringField25: TStringField
      FieldName = 'identobj'
      Size = 8
    end
    object StringField26: TStringField
      FieldName = 'amm'
    end
    object StringField27: TStringField
      FieldName = 'idfiche'
    end
    object IntegerField10: TIntegerField
      FieldName = 'statut'
    end
    object IntegerField11: TIntegerField
      FieldName = 'idobjloc'
    end
    object IntegerField12: TIntegerField
      FieldName = 'idtraitement'
    end
    object StringField28: TStringField
      FieldName = 'IDDgal'
      Size = 40
    end
  end
  object MVEN_tpr: TMasterCtnHECVen_tpr
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TPR
    CtnMasterFields = 'IDENTOBJ;'
    CtnList = lven_tpr
    ReadWrite = True
    Left = 400
    Top = 80
  end
  object ven_tpr: TCtnHECVEN_tpr
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnParentList = lven_tpr
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDORDRE = 0
    _03_IDRECORD = 0
    _04_IDCAMPAGNE = 0
    PrepareDictionary = True
    CtnMasterSource = MVEN_tpr
    CtnMasterFields = 'IDENTOBJ;'
    Left = 400
    Top = 144
  end
  object lven_tpr: TCtnObjectList
    CtnMaster = MVEN_tpr
    CtnDetail = ven_tpr
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 352
    Top = 112
  end
  object setVen_tpr: TCtnDataSet
    CtnObject = ven_tpr
    Active = True
    Left = 440
    Top = 144
  end
  object sVen_tpr: TDataSource
    DataSet = setVen_tpr
    Left = 488
    Top = 144
  end
end
