object MADENR: TMADENR
  OldCreateOrder = False
  Height = 283
  Width = 290
  object BENR: TpFIBDataSet
    UpdateSQL.Strings = (
      'update hecenr50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJLOC = :IDOBJLOC,'
      '  IDAMENDEMENT = :IDAMENDEMENT,'
      '  IDRECORD = :IDRECORD,'
      '  IDTYPEAMENDEMENT = :IDTYPEAMENDEMENT,'
      '  IDENGRAIS = :IDENGRAIS,'
      '  IDSOCIETE = :IDSOCIETE,'
      '  DESCRIPTION = :DESCRIPTION,'
      '  IDORDRE = :IDORDRE,'
      '  NOM = :NOM'
      'where'
      '  IDAMENDEMENT = :OLD_IDAMENDEMENT')
    DeleteSQL.Strings = (
      'delete from hecenr50'
      'where'
      '  IDAMENDEMENT = :OLD_IDAMENDEMENT')
    InsertSQL.Strings = (
      'insert into hecenr50'
      
        '  (IDENTOBJ, IDOBJLOC, IDAMENDEMENT, IDRECORD, IDTYPEAMENDEMENT,' +
        ' IDENGRAIS, '
      '   IDSOCIETE, DESCRIPTION, IDORDRE, NOM)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJLOC, :IDAMENDEMENT, :IDRECORD, :IDTYPEAMENDE' +
        'MENT, :IDENGRAIS, '
      '   :IDSOCIETE, :DESCRIPTION, :IDORDRE, :NOM)')
    SelectSQL.Strings = (
      'select * from hecenr50 order by nom')
    AfterScroll = BENRAfterScroll
    OnCalcFields = BENRCalcFields
    Left = 48
    Top = 16
    object BENRType: TStringField
      FieldKind = fkCalculated
      FieldName = 'Type'
      Size = 30
      Calculated = True
    end
    object BENRNOM: TFIBStringField
      FieldName = 'NOM'
      Size = 30
      EmptyStrToNull = True
    end
    object BENRSociete: TStringField
      FieldKind = fkCalculated
      FieldName = 'Societe'
      Size = 30
      Calculated = True
    end
    object BENRDESCRIPTION: TFIBStringField
      FieldName = 'DESCRIPTION'
      Size = 30
      EmptyStrToNull = True
    end
    object BENRIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      EmptyStrToNull = True
    end
    object BENRIDOBJLOC: TIntegerField
      FieldName = 'IDOBJLOC'
    end
    object BENRIDAMENDEMENT: TIntegerField
      FieldName = 'IDAMENDEMENT'
    end
    object BENRIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
    end
    object BENRIDTYPEAMENDEMENT: TIntegerField
      FieldName = 'IDTYPEAMENDEMENT'
    end
    object BENRIDENGRAIS: TIntegerField
      FieldName = 'IDENGRAIS'
    end
    object BENRIDSOCIETE: TIntegerField
      FieldName = 'IDSOCIETE'
    end
    object BENRIDORDRE: TIntegerField
      FieldName = 'IDORDRE'
    end
  end
  object SBENR: TDataSource
    DataSet = BENR
    Left = 88
    Top = 16
  end
  object ENR: TCtnHECENR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setENR
    CtnList = LDNR
    ReadWrite = True
    OnAfterLoad = ENRAfterLoad
    _02_IdAmendement = 0
    _03_IdRecord = 0
    _04_IdTypeAmendement = 0
    _06_IdSociete = 0
    _07_IdEngrais = 0
    _20_IdUnite = 0
    PrepareDictionary = False
    Left = 96
    Top = 104
  end
  object DNR: TCtnHECDNR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDNR
    CtnParentList = LDNR
    ReadWrite = True
    _02_IdAmendement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _06_IdElement = 0
    _08_IdUnite = 0
    PrepareDictionary = False
    CtnMasterSource = ENR
    CtnMasterFields = 'IdAmendement;'
    Left = 96
    Top = 152
  end
  object LDNR: TCtnObjectList
    CtnMaster = ENR
    CtnDetail = DNR
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 64
    Top = 128
  end
  object setENR: TCtnDataSet
    CtnObject = ENR
    Active = True
    Left = 128
    Top = 104
  end
  object setDNR: TCtnDataSet
    CtnObject = DNR
    Active = True
    Left = 128
    Top = 152
  end
  object SENR: TDataSource
    DataSet = setENR
    Left = 160
    Top = 104
  end
  object SDNR: TDataSource
    DataSet = setDNR
    Left = 160
    Top = 152
  end
end
