object MadVigiStor: TMadVigiStor
  OldCreateOrder = False
  OnDestroy = DataModuleDestroy
  Height = 608
  Width = 974
  object CtnENN: TCtnHECENN50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = CtnListENN
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _07_IdTypeEnnemi = 0
    _08_IdEnnemi = 0
    _09_IdStade = 0
    _11_IdUnite = 0
    PrepareDictionary = True
    CtnMasterSource = MENN
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj:IdTraitement;'
    Left = 168
    Top = 336
  end
  object CtnListENN: TCtnObjectList
    CtnMaster = MENN
    CtnDetail = CtnENN
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 120
    Top = 312
  end
  object MDEGAT: TCtnHECDegat_master
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _05_IdEchelleDegat = 0
    _06_IdNatureDegat = 0
    _07_ValeurNote = 0
    PrepareDictionary = True
    CtnMasterSource = PAR_LOC_Degat
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 160
    Top = 192
  end
  object PAR_LOC_Degat: TInfoObjCtnHecloc50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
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
    Left = 64
    Top = 192
  end
  object Exp: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 64
    Top = 40
  end
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _08_IdTopologie = 0
    _13_IdOrientation = 0
    _14_IdPente = 0
    _15_ProfondeurSol = 0
    _16_ProfondeurArable = 0
    _24_Zoom = 0
    _28_ReserveUtile = 0
    _29_IdStationPluvio = 0
    _30_IdStationEtp = 0
    _32_IdAuteur = 0
    _35_IdObjLocInfo = 0
    _38_IdTypeAcces = 0
    _40_IdTypedeSol = 0
    _46_IdUsage = 0
    PrepareDictionary = True
    Left = 64
    Top = 96
  end
  object MENN: TMasterCtnHECENN50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = par_loc_enn
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    CtnList = CtnListENN
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    Left = 160
    Top = 264
  end
  object par_loc_enn: TInfoObjCtnHecloc50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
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
    Left = 64
    Top = 264
  end
  object ParObs_degat: TCtnVigistor_ParObs
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _20_IdInformation = 0
    _30_IdObjloc = 0
    _55_IdRecord = 0
    _60_IdUser = 0
    _70_IdCampagne = 0
    PrepareDictionary = True
    Left = 234
    Top = 197
  end
  object ParObs_enn: TCtnVigistor_ParObs
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _20_IdInformation = 0
    _30_IdObjloc = 0
    _55_IdRecord = 0
    _60_IdUser = 0
    _70_IdCampagne = 0
    PrepareDictionary = True
    Left = 234
    Top = 269
  end
  object CtnCommune: TCtnCommunes
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    LoadResult = True
    ReadWrite = True
    _00_CodeInsee = 0
    _40_idStation_pluvio = 0
    _45_idStation_etp = 0
    _55_Betterave = False
    _60_Insee = '00000'
    _65_Canton = 0
    _75_IdCodeRegion = 0
    _80_Zoom = 0
    _100_IdCodeRegionITB = 0
    PrepareDictionary = True
    Left = 536
    Top = 104
  end
  object gps: TZylGPSReceiver
    CustomBaudRate = 0
    Commands = [GPAAM, GPBWC, GPGGA, GPGLL, GPMSS, GPRMB, GPRMC, GPGSA, GPGSV, GPVTG, GPZDA, GPWPL, GPRTE, GPXTE, AllNMEA]
    OnConnect = gpsConnect
    OnDisconnect = gpsDisconnect
    OnDetect = gpsDetect
    OnIdle = gpsIdle
    OnTimeout = gpsTimeout
    OnReceive = gpsReceive
    OnLatitudeChange = gpsLatitudeChange
    OnLongitudeChange = gpsLongitudeChange
    OnSatelliteReceive = gpsSatelliteReceive
    OnArrival = gpsArrival
    Left = 232
    Top = 96
  end
  object BasePar: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecpar50'
      'where'
      'identobjex='#39'47000001'#39
      'and idauteur=:iduser')
    Left = 536
    Top = 40
  end
  object ParBase: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _08_IdTopologie = 0
    _13_IdOrientation = 0
    _14_IdPente = 0
    _15_ProfondeurSol = 0
    _16_ProfondeurArable = 0
    _24_Zoom = 0
    _28_ReserveUtile = 0
    _29_IdStationPluvio = 0
    _30_IdStationEtp = 0
    _32_IdAuteur = 0
    _35_IdObjLocInfo = 0
    _38_IdTypeAcces = 0
    _40_IdTypedeSol = 0
    _46_IdUsage = 0
    PrepareDictionary = True
    Left = 600
    Top = 104
  end
  object sBasePar: TDataSource
    DataSet = BasePar
    Left = 592
    Top = 40
  end
  object RepInfos: TpFIBDataSet
    SelectSQL.Strings = (
      'Select Distinct'
      ' hecpar50.identobjpar,'
      'hecpar50.annee,'
      '  HECPAR50.COMMUNE,'
      '  HECPAR50.LATITUDE,'
      '  HECPAR50.LONGITUDE,'
      '  HECDEGAT_MASTER.VALEURNOTE As NOTE_DEGAT,'
      '  HECDIC501.LIBELLE As ENNEMI,'
      '  hecenn50.infestation,'
      '  HECPAR50.CLEDATE As DATE_OBSERVATION'
      'From'
      '  COMMUNES Right Join'
      '  HECPAR50 On HECPAR50.CODEINSEE = COMMUNES.CODEINSEE Inner Join'
      
        '  VIGI_PAROBS On HECPAR50.IDENTOBJPAR = VIGI_PAROBS.IDENTOBJPAR ' +
        'Inner Join'
      
        '  HECDEGAT_MASTER On VIGI_PAROBS.IDOBJLOC = HECDEGAT_MASTER.IDOB' +
        'JLOC And'
      
        '    VIGI_PAROBS.IDENTOBJPAR = HECDEGAT_MASTER.IDENTOBJ Inner Joi' +
        'n'
      '  HECENN50 On HECDEGAT_MASTER.IDENTOBJ = HECENN50.IDENTOBJ And'
      '    HECDEGAT_MASTER.IDOBJ = HECENN50.IDTRAITEMENT Inner Join'
      
        '  HECDIC50 On VIGI_PAROBS.IDINFORMATION = HECDIC50.IDELEMENT Inn' +
        'er Join'
      '  HECDIC50 HECDIC501 On HECDIC501.IDELEMENT = HECENN50.IDENNEMI'
      'Where'
      '  HECPAR50.IDAUTEUR = :idauteur And'
      ' HECDIC501.IDDICTIONNAIRE in (39,280,49,281) and'
      '  hecpar50.annee=:annee'
      'Order By'
      '  hecpar50.annee,HECPAR50.TIMESTAMPRECORD Desc'
      '  ')
    Left = 536
    Top = 184
  end
  object sRepInfo: TDataSource
    DataSet = RepInfos
    Left = 592
    Top = 184
  end
  object sSynthese: TDataSource
    DataSet = dsSynthese
    Left = 592
    Top = 256
  end
  object dsSynthese: TpFIBDataSet
    SelectSQL.Strings = (
      'Select Distinct'
      '  /*HECPAR50.COMMUNE,'
      '  HECPAR50.LATITUDE,'
      '  HECPAR50.LONGITUDE,'
      '  HECDEGAT_MASTER.VALEURNOTE As NOTE_DEGAT, */'
      '  COMMUNES.nom,'
      '  HECDIC501.LIBELLE,'
      '  COUNT(HECDIC501.LIBELLE) As ENNEMI'
      '  /*HECPAR50.CLEDATE As DATE_OBSERVATION */'
      'From'
      '  COMMUNES Right Join'
      '  HECPAR50 On HECPAR50.CODEINSEE = COMMUNES.CODEINSEE Inner Join'
      
        '  VIGI_PAROBS On HECPAR50.IDENTOBJPAR = VIGI_PAROBS.IDENTOBJPAR ' +
        'Inner Join'
      
        '  HECDEGAT_MASTER On VIGI_PAROBS.IDOBJLOC = HECDEGAT_MASTER.IDOB' +
        'JLOC And'
      '  VIGI_PAROBS.IDENTOBJPAR = HECDEGAT_MASTER.IDENTOBJ Inner Join'
      '  HECENN50 On HECDEGAT_MASTER.IDENTOBJ = HECENN50.IDENTOBJ And'
      '  HECDEGAT_MASTER.IDOBJ = HECENN50.IDTRAITEMENT Inner Join'
      
        '  HECDIC50 On VIGI_PAROBS.IDINFORMATION = HECDIC50.IDELEMENT Inn' +
        'er Join'
      '  HECDIC50 HECDIC501 On HECDIC501.IDELEMENT = HECENN50.IDENNEMI'
      'Where'
      '  HECPAR50.IDAUTEUR = :idauteur And'
      '  HECDIC501.IDDICTIONNAIRE in (39,280,49,281)'
      'group BY'
      '    HECDIC501.LIBELLE,'
      '    COMMUNES.nom')
    Left = 536
    Top = 256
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
    Left = 496
    Top = 368
  end
  object GISSaveDialog: TSaveDialog
    DefaultExt = '*.shp'
    Filter = 
      'ESRI Shape File (*.shp)|*.shp|2D Data Exchange Format (*.dxf)|*.' +
      'dxf|Map Info Exchange Format (*.mif)|*.mif|Text (*.txt)|*.txt'
    Left = 568
    Top = 366
  end
  object dsExportSHP: TpFIBDataSet
    SelectSQL.Strings = (
      'Select Distinct'
      ' hecpar50.identobjpar,'
      'hecpar50.annee,'
      '  HECPAR50.COMMUNE,'
      '  HECPAR50.LATITUDE,'
      '  HECPAR50.LONGITUDE,'
      '  HECDEGAT_MASTER.VALEURNOTE As NOTE_DEGAT,'
      '  HECDIC501.LIBELLE As ENNEMI,'
      '  hecenn50.infestation,'
      '  HECPAR50.CLEDATE As DATE_OBSERVATION'
      'From'
      '  COMMUNES Right Join'
      '  HECPAR50 On HECPAR50.CODEINSEE = COMMUNES.CODEINSEE Inner Join'
      
        '  VIGI_PAROBS On HECPAR50.IDENTOBJPAR = VIGI_PAROBS.IDENTOBJPAR ' +
        'Inner Join'
      
        '  HECDEGAT_MASTER On VIGI_PAROBS.IDOBJLOC = HECDEGAT_MASTER.IDOB' +
        'JLOC And'
      
        '    VIGI_PAROBS.IDENTOBJPAR = HECDEGAT_MASTER.IDENTOBJ Inner Joi' +
        'n'
      '  HECENN50 On HECDEGAT_MASTER.IDENTOBJ = HECENN50.IDENTOBJ And'
      '    HECDEGAT_MASTER.IDOBJ = HECENN50.IDTRAITEMENT Inner Join'
      
        '  HECDIC50 On VIGI_PAROBS.IDINFORMATION = HECDIC50.IDELEMENT Inn' +
        'er Join'
      '  HECDIC50 HECDIC501 On HECDIC501.IDELEMENT = HECENN50.IDENNEMI'
      'Where'
      '  HECPAR50.IDAUTEUR = :idauteur And'
      ' HECDIC501.IDDICTIONNAIRE in (39,280,49,281) and'
      '  hecpar50.annee=:annee'
      'Order By'
      '  hecpar50.annee,HECPAR50.TIMESTAMPRECORD Desc'
      '  '
      '')
    Left = 656
    Top = 312
  end
  object sExportSHP: TDataSource
    Left = 704
    Top = 312
  end
  object dsExportENNSHP: TpFIBDataSet
    SelectSQL.Strings = (
      'Select Distinct'
      '  /*HECPAR50.COMMUNE,'
      '  HECPAR50.LATITUDE,'
      '  HECPAR50.LONGITUDE,'
      '  HECDEGAT_MASTER.VALEURNOTE As NOTE_DEGAT, */'
      '  COMMUNES.nom,'
      '  HECDIC501.LIBELLE,'
      '  COUNT(HECDIC501.LIBELLE) As ENNEMI'
      '  /*HECPAR50.CLEDATE As DATE_OBSERVATION */'
      'From'
      '  COMMUNES Right Join'
      '  HECPAR50 On HECPAR50.CODEINSEE = COMMUNES.CODEINSEE Inner Join'
      
        '  VIGI_PAROBS On HECPAR50.IDENTOBJPAR = VIGI_PAROBS.IDENTOBJPAR ' +
        'Inner Join'
      
        '  HECDEGAT_MASTER On VIGI_PAROBS.IDOBJLOC = HECDEGAT_MASTER.IDOB' +
        'JLOC And'
      '  VIGI_PAROBS.IDENTOBJPAR = HECDEGAT_MASTER.IDENTOBJ Inner Join'
      '  HECENN50 On HECDEGAT_MASTER.IDENTOBJ = HECENN50.IDENTOBJ And'
      '  HECDEGAT_MASTER.IDOBJ = HECENN50.IDTRAITEMENT Inner Join'
      
        '  HECDIC50 On VIGI_PAROBS.IDINFORMATION = HECDIC50.IDELEMENT Inn' +
        'er Join'
      '  HECDIC50 HECDIC501 On HECDIC501.IDELEMENT = HECENN50.IDENNEMI'
      'Where'
      '  HECPAR50.IDAUTEUR = :idauteur And'
      '  HECDIC501.IDDICTIONNAIRE in (39,280,49,281)'
      'group BY'
      '    HECDIC501.LIBELLE,'
      '    COMMUNES.nom')
    DataSource = sExportSHP
    Left = 760
    Top = 312
  end
end
