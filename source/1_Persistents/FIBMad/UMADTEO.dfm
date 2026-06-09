object MADTEO: TMADTEO
  OldCreateOrder = False
  Height = 392
  Width = 456
  object BTEO: TpFIBDataSet
    UpdateSQL.Strings = (
      'update HECTEO50'
      'set'
      '  IDSTATION = :IDSTATION,'
      '  ANNEE = :ANNEE,'
      '  MOIS = :MOIS,'
      '  JOUR = :JOUR,'
      '  heure = :heure,'
      '  IDRECORD = :IDRECORD,'
      '  TN = :TN,'
      '  TX = :TX,'
      '  RT = :RT,'
      '  RJ = :RJ,'
      '  RN = :RN,'
      '  DJ = :DJ,'
      '  DT = :DT,'
      '  HMN = :HMN,'
      '  HMX = :HMX,'
      '  ETP = :ETP,'
      '  INS = :INS,'
      '  FFM = :FFM,'
      '  TSVM = :TSVM,'
      '  GLOT = :GLOT,'
      '  DD2 = :DD2,'
      '  TDM = :TDM,'
      '  TNSOL = :TNSOL,'
      '  DXY = :DXY,'
      '  HXY = :HXY'
      'where'
      '  IDSTATION = :OLD_IDSTATION and'
      '  ANNEE = :OLD_ANNEE and'
      '  MOIS = :OLD_MOIS and'
      '  JOUR = :OLD_JOUR and'
      '  heure =:old_heure')
    DeleteSQL.Strings = (
      'delete from HECTEO50'
      'where'
      '  IDSTATION = :OLD_IDSTATION and'
      '  ANNEE = :OLD_ANNEE and'
      '  MOIS = :OLD_MOIS and'
      '  JOUR = :OLD_JOUR and'
      '  heure = :old_heure'
      '')
    InsertSQL.Strings = (
      'insert into HECTEO50'
      
        '  (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD, TN, TX, RT, RJ,' +
        ' RN, DJ, DT, '
      '   HMN, HMX, ETP, INS, FFM, TSVM, GLOT,DD2,TDM,TNSOL,DXY,HXY)'
      'values'
      
        '  (:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD, :TN, :TX,' +
        ' :RT, :RJ, :RN, '
      
        '   :DJ, :DT, :HMN, :HMX, :ETP, :INS, :FFM, :TSVM, :GLOT,:DD2,:TD' +
        'M,:TNSOL,:DXY,:HXY)'
      '')
    SelectSQL.Strings = (
      'select * from HECTEO50'
      'Where '
      '(IDSTATION =:Station)'
      'and (ANNEE = :Annee)'
      'And (MOIS = :Mois)'
      'and heure=:heure'
      'order by Annee,Mois,Jour')
    BeforeOpen = BTEOBeforeOpen
    OnCalcFields = BTEOCalcFields
    Left = 32
    Top = 16
    object BTEOIDSTATION: TIntegerField
      FieldName = 'IDSTATION'
    end
    object BTEOANNEE: TIntegerField
      FieldName = 'ANNEE'
    end
    object BTEOMOIS: TIntegerField
      FieldName = 'MOIS'
    end
    object BTEOJOUR: TIntegerField
      FieldName = 'JOUR'
    end
    object BTEOIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
    end
    object BTEOTN: TIntegerField
      FieldName = 'TN'
    end
    object BTEOTX: TIntegerField
      FieldName = 'TX'
    end
    object BTEOTemp: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Temp'
      Calculated = True
    end
    object BTEOCumulTemp0: TFloatField
      FieldKind = fkCalculated
      FieldName = 'CumulTemp0'
      Calculated = True
    end
    object BTEORT: TIntegerField
      FieldName = 'RT'
    end
    object BTEORJ: TIntegerField
      FieldName = 'RJ'
    end
    object BTEORN: TIntegerField
      FieldName = 'RN'
    end
    object BTEODJ: TIntegerField
      FieldName = 'DJ'
    end
    object BTEODT: TIntegerField
      FieldName = 'DT'
    end
    object BTEOHMN: TIntegerField
      FieldName = 'HMN'
    end
    object BTEOHMX: TIntegerField
      FieldName = 'HMX'
    end
    object BTEOHumi: TFloatField
      FieldKind = fkCalculated
      FieldName = 'Humi'
      Calculated = True
    end
    object BTEOETP: TIntegerField
      FieldName = 'ETP'
    end
    object BTEOINS: TIntegerField
      FieldName = 'INS'
    end
    object BTEOFFM: TFloatField
      FieldName = 'FFM'
    end
    object BTEOGLOT: TIntegerField
      FieldName = 'GLOT'
    end
    object BTEOTSVM: TFloatField
      FieldName = 'TSVM'
    end
    object BTEODD2: TFloatField
      FieldName = 'DD2'
    end
    object BTEOTDM: TIntegerField
      FieldName = 'TDM'
    end
    object BTEOTNSOL: TIntegerField
      FieldName = 'TNSOL'
    end
    object BTEODXY: TIntegerField
      FieldName = 'DXY'
    end
    object BTEOHXY: TFIBStringField
      FieldName = 'HXY'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTEOHEURE: TIntegerField
      FieldName = 'HEURE'
    end
  end
  object SBTEO: TDataSource
    DataSet = BTEO
    Left = 72
    Top = 16
  end
  object BSTM: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update HECSTM50'
      'set'
      '  IDSTATION = :IDSTATION,'
      '  IDRECORD = :IDRECORD,'
      '  NOM = :NOM,'
      '  COMMUNE = :COMMUNE,'
      '  IDTYPE = :IDTYPE,'
      '  IDGESTIONNAIRE = :IDGESTIONNAIRE,'
      '  PROPRIETAIRE = :PROPRIETAIRE'
      'where'
      '  IDSTATION = :OLD_IDSTATION')
    DeleteSQL.Strings = (
      'delete from HECSTM50'
      'where'
      '  IDSTATION = :OLD_IDSTATION')
    InsertSQL.Strings = (
      'insert into HECSTM50'
      
        '  (IDSTATION, IDRECORD, NOM, COMMUNE, IDTYPE, IDGESTIONNAIRE, PR' +
        'OPRIETAIRE)'
      'values'
      
        '  (:IDSTATION, :IDRECORD, :NOM, :COMMUNE, :IDTYPE, :IDGESTIONNAI' +
        'RE, :PROPRIETAIRE)')
    SelectSQL.Strings = (
      'Select * From HECSTM50'
      'Order by upper(nom)')
    AfterScroll = BSTMAfterScroll
    Left = 32
    Top = 64
  end
  object SBSTM: TDataSource
    DataSet = BSTM
    Left = 72
    Top = 64
  end
  object STM: TCtnHECSTM50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setSTM
    ReadWrite = True
    OnAfterLoad = STMAfterLoad
    _00_IDSTATION = 0
    _01_IDRECORD = 0
    _04_IDTYPE = 0
    _05_IDGESTIONNAIRE = 0
    _07_Altitude = 0
    _10_Lambertx = 0
    _11_Lamberty = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    _32_Zoom = 0
    _34_IDSTATION_ETP = 0
    PrepareDictionary = False
    Left = 32
    Top = 136
  end
  object setSTM: TCtnDataSet
    CtnObject = STM
    Active = True
    Left = 72
    Top = 136
  end
  object SSTM: TDataSource
    DataSet = setSTM
    Left = 112
    Top = 136
  end
  object GISReadWrite: TSVOGISReadWrite
    AreaVariable = 'surface'
    DrawOnOpen = True
    FileType = sftArcView
    FloatAccuracy = 0
    FloatPrecision = 0
    IOType = ioRead
    KeepDatasetActive = False
    MakeShapes = True
    PerimeterVariable = 'perimetre'
    Left = 42
    Top = 224
  end
  object GISSaveDialog: TSaveDialog
    DefaultExt = '*.shp'
    Filter = 
      'ESRI Shape File (*.shp)|*.shp|2D Data Exchange Format (*.dxf)|*.' +
      'dxf|Map Info Exchange Format (*.mif)|*.mif|Text (*.txt)|*.txt'
    Left = 104
    Top = 222
  end
  object data: TJvCsvDataSet
    CaseInsensitive = True
    Separator = ';'
    LoadsFromFile = False
    SavesChanges = False
    AutoBackupCount = 0
    UseSystemDecimalSeparator = True
    Left = 272
    Top = 200
  end
end
