object MadDepartements: TMadDepartements
  OldCreateOrder = False
  Height = 280
  Width = 411
  object BDepartements: TpFIBDataSet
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
      'select * from dept_betterave'
      'order by upper(nom)')
    AfterScroll = BDepartementsAfterScroll
    OnCalcFields = BDepartementsCalcFields
    Left = 32
    Top = 24
    object BDepartementstypezone: TStringField
      FieldKind = fkCalculated
      FieldName = 'typezone'
      Size = 40
      Calculated = True
    end
    object BDepartementscodezone: TStringField
      FieldKind = fkCalculated
      FieldName = 'codezone'
      Size = 40
      Calculated = True
    end
    object BDepartementsDEPARTEMENT: TFIBStringField
      DefaultExpression = #39'00'#39
      FieldName = 'DEPARTEMENT'
      Size = 2
      Transliterate = False
      EmptyStrToNull = True
    end
    object BDepartementsIDRECORD: TFIBIntegerField
      FieldName = 'IDRECORD'
    end
    object BDepartementsNOM: TFIBStringField
      FieldName = 'NOM'
      Size = 100
      Transliterate = False
      EmptyStrToNull = True
    end
    object BDepartementsBETTERAVE: TFIBStringField
      DefaultExpression = #39'F'#39
      FieldName = 'BETTERAVE'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object BDepartementsUUIDRECORD: TFIBStringField
      DefaultExpression = #39'null'#39
      FieldName = 'UUIDRECORD'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object BDepartementsTIMESTAMPRECORD: TFIBDateTimeField
      FieldName = 'TIMESTAMPRECORD'
      DisplayFormat = 'dd.mm.yyyy hh:mm AMPM'
    end
    object BDepartementsFTS_ID: TFIBIntegerField
      FieldName = 'FTS_ID'
    end
    object BDepartementsCHEFLIEU: TFIBStringField
      FieldName = 'CHEFLIEU'
      Size = 60
      Transliterate = False
      EmptyStrToNull = True
    end
    object BDepartementsCODEINSEE: TFIBIntegerField
      FieldName = 'CODEINSEE'
    end
    object BDepartementsLATITUDE: TFIBFloatField
      FieldName = 'LATITUDE'
    end
    object BDepartementsLONGITUDE: TFIBFloatField
      FieldName = 'LONGITUDE'
    end
    object BDepartementsALTITUDE: TFIBFloatField
      FieldName = 'ALTITUDE'
    end
    object BDepartementsIDTYPEZONE: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDTYPEZONE'
    end
    object BDepartementsIDCODEZONE: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDCODEZONE'
    end
    object BDepartementsIDAUTEUR: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDAUTEUR'
    end
    object BDepartementsIDTYPEACCES: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDTYPEACCES'
    end
  end
  object SBDepartements: TDataSource
    DataSet = BDepartements
    Left = 64
    Top = 24
  end
  object setDept: TCtnDataSet
    CtnObject = dept
    Active = True
    Left = 208
    Top = 72
  end
  object dsDept: TDataSource
    DataSet = setDept
    Left = 280
    Top = 72
  end
  object setDept_ref: TCtnDataSet
    CtnObject = Dept_infos
    Active = True
    Left = 216
    Top = 144
  end
  object dsDept_ref: TDataSource
    DataSet = setDept_ref
    Left = 288
    Top = 144
  end
  object lDept_ref: TCtnObjectList
    CtnMaster = dept
    CtnDetail = Dept_infos
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 104
    Top = 112
  end
  object dept: TCtnDept_betterave
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setDept
    CtnList = lDept_ref
    ReadWrite = True
    OnAfterLoad = deptAfterLoad
    _30_IdTypeZone = 0
    _40_IdCodeZone = 0
    _60_IdAuteur = 0
    _70_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 136
    Top = 72
  end
  object Dept_infos: TCtnDept_betterave_detail
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDept_ref
    CtnParentList = lDept_ref
    ReadWrite = True
    OnSQLSelectWhere = Dept_infosSQLSelectWhere
    _12_IdObj = 0
    _30_IdCampagne = 0
    _40_IdOption = 0
    _60_IdUniteValeur = 0
    _70_IdReference = 0
    _80_Valide = False
    _92_IdQualite = 0
    _94_IdAuteur = 0
    _96_IdTypeAcces = 0
    _100_IdRedressement = 0
    _110_IdTypeCalcul = 0
    _120_IdTypeZone = 0
    _130_IdCodeZone = 0
    _140_IdSousOption = 0
    PrepareDictionary = True
    CtnMasterSource = dept
    CtnMasterFields = 'Departement;'
    Left = 152
    Top = 144
  end
  object BExportDep: TpFIBDataSet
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
      'select * from dept_betterave'
      'order by upper(nom)')
    AfterScroll = BDepartementsAfterScroll
    OnCalcFields = BDepartementsCalcFields
    Left = 32
    Top = 200
  end
  object ds: TJvCsvDataSet
    Separator = #9
    AutoBackupCount = 0
    Left = 128
    Top = 208
  end
end
