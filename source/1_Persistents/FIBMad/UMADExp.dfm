object MADExp: TMADExp
  OldCreateOrder = False
  Height = 487
  Width = 912
  object BEXP: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update HECEXP50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  CODEREGION = :CODEREGION,'
      '  USINE = :USINE,'
      '  IDADRESSE = :IDADRESSE,'
      '  IDPAIEMENT = :IDPAIEMENT,'
      '  EXPERIMENTATEUR = :EXPERIMENTATEUR,'
      '  IDUSAGE = :IDUSAGE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from HecEXP50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into HECEXP50'
      
        '  (IDENTOBJ, IDRECORD, CODEREGION, USINE, IDADRESSE, IDPAIEMENT,' +
        ' EXPERIMENTATEUR, '
      '   IDUSAGE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :CODEREGION, :USINE, :IDADRESSE, :IDPAI' +
        'EMENT, '
      '   :EXPERIMENTATEUR, :IDUSAGE)'
      '')
    AfterScroll = BEXPAfterScroll
    BeforeOpen = BEXPBeforeOpen
    Left = 16
    Top = 8
  end
  object SBEXP: TDataSource
    DataSet = BEXP
    Left = 65
    Top = 8
  end
  object ExpBaseEXP: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetEXPBaseEXP
    ReadWrite = True
    OnAfterLoad = ExpBaseEXPAfterLoad
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 52
    Top = 90
  end
  object SetEXPBaseEXP: TCtnDataSet
    CtnObject = ExpBaseEXP
    Active = True
    Left = 120
    Top = 94
  end
  object SEXPBaseEXP: TDataSource
    DataSet = SetEXPBaseEXP
    Left = 184
    Top = 92
  end
  object LParBaseEXP: TCtnObjectList
    CtnMaster = IARBaseExp
    CtnDetail = PARBaseEXP
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 76
    Top = 258
  end
  object IARBaseExp: TCtnHECIAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LParBaseEXP
    ReadWrite = True
    _06_IdRecord = 0
    _08_NumParcelle = 0
    CtnMasterSource = ExpBaseEXP
    CtnMasterFields = 'IDENTOBJ;'
    PrepareDictionary = True
    Left = 136
    Top = 222
  end
  object PARBaseEXP: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setPARBaseEXP
    CtnParentList = LParBaseEXP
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
    _48_IdInfo_irrigation = 0
    _50_IdInfoMeteo_Annee = 0
    _52_IdInfoMeteo_mois = 0
    _54_IdInfoMeteo_jour = 0
    _56_IdInfoMeteo_Donnee = 0
    CtnMasterSource = IARBaseExp
    CtnMasterFields = 'IdentObj:IdentObjEx;'
    PrepareDictionary = True
    Left = 136
    Top = 301
  end
  object setPARBaseEXP: TCtnDataSet
    CtnObject = PARBaseEXP
    Active = True
    Left = 196
    Top = 312
    object setPARBaseEXPIdentObjEx: TStringField
      DisplayLabel = 'Code exploitation'
      DisplayWidth = 9
      FieldName = 'IdentObjEx'
      ReadOnly = True
      Size = 9
    end
    object setPARBaseEXPIdentObjPar: TStringField
      DisplayLabel = 'Code parcelle'
      DisplayWidth = 9
      FieldName = 'IdentObjPar'
      ReadOnly = True
      Size = 9
    end
    object setPARBaseEXPIdObj: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObj'
      Visible = False
    end
    object setPARBaseEXPIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object setPARBaseEXPCleDate: TDateField
      FieldName = 'CleDate'
      Visible = False
    end
    object setPARBaseEXPAnnee: TStringField
      DisplayLabel = 'Ann'#233'e'
      DisplayWidth = 6
      FieldName = 'Annee'
      Size = 4
    end
    object setPARBaseEXPNom: TStringField
      DisplayWidth = 100
      FieldName = 'Nom'
      Size = 30
    end
    object setPARBaseEXPIdTypedeSol: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type de sol'
      DisplayWidth = 30
      FieldName = 'IdTypedeSol'
    end
    object setPARBaseEXPIdTopologie: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Topologie'
      DisplayWidth = 60
      FieldName = 'IdTopologie'
    end
    object setPARBaseEXPCadastre: TStringField
      FieldName = 'Cadastre'
      Size = 8
    end
    object setPARBaseEXPDescription: TStringField
      DisplayWidth = 100
      FieldName = 'Description'
      Size = 30
    end
    object setPARBaseEXPCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 30
    end
    object setPARBaseEXPSurface: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Surface en ha'
      FieldName = 'Surface'
      Precision = 5
    end
    object setPARBaseEXPIdOrientation: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Orientation'
      DisplayWidth = 30
      FieldName = 'IdOrientation'
    end
    object setPARBaseEXPIdPente: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Pente'
      DisplayWidth = 30
      FieldName = 'IdPente'
    end
    object setPARBaseEXPProfondeurSol: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Profondeur en cm'
      FieldName = 'ProfondeurSol'
    end
    object setPARBaseEXPProfondeurArable: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Couche travaill'#233'e en cm'
      FieldName = 'ProfondeurArable'
    end
    object setPARBaseEXPReserveUtile: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Reserve utile en mm'
      FieldName = 'ReserveUtile'
    end
    object setPARBaseEXPLatitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Latitude'
      Precision = 5
    end
    object setPARBaseEXPLongitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Longitude'
      Precision = 5
    end
    object setPARBaseEXPAltitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Altitude'
      Precision = 5
    end
    object setPARBaseEXPCodeInsee: TStringField
      DisplayLabel = 'Code insee'
      DisplayWidth = 30
      FieldName = 'CodeInsee'
      Visible = False
      Size = 10
    end
    object setPARBaseEXPZoom: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'Zoom'
      Visible = False
    end
    object setPARBaseEXPIdStationPluvio: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o pluvio'
      FieldName = 'IdStationPluvio'
    end
    object setPARBaseEXPIdStationEtp: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o ETP'
      FieldName = 'IdStationEtp'
    end
    object setPARBaseEXPIdAuteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Auteur parcelle'
      FieldName = 'IdAuteur'
      ReadOnly = True
    end
    object setPARBaseEXPIdObjLocInfo: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdObjLocInfo'
      Visible = False
    end
    object setPARBaseEXPIdOrdre: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdOrdre'
      Visible = False
    end
    object setPARBaseEXPIdTypeAcces: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Droit d'#39'acc'#232's'
      FieldName = 'IdTypeAcces'
    end
  end
  object SParBase: TDataSource
    DataSet = setPARBaseEXP
    Left = 256
    Top = 296
  end
  object ADRBaseEXP: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetADRBASEEXP
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterSource = ExpBaseEXP
    CtnMasterFields = 'IdAdresse;'
    PrepareDictionary = True
    Left = 272
    Top = 112
  end
  object SetADRBASEEXP: TCtnDataSet
    CtnObject = ADRBaseEXP
    Active = True
    Left = 340
    Top = 128
    object SetADRBASEEXPIdAdresse: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdAdresse'
      Visible = False
    end
    object SetADRBASEEXPIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetADRBASEEXPDenomination: TStringField
      DisplayLabel = 'Soci'#233't'#233
      DisplayWidth = 40
      FieldName = 'Denomination'
      Size = 40
    end
    object SetADRBASEEXPTitre: TStringField
      DisplayLabel = 'Titre civilit'#233
      FieldName = 'Titre'
      Size = 15
    end
    object SetADRBASEEXPNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 40
    end
    object SetADRBASEEXPPrenom: TStringField
      DisplayLabel = 'Pr'#233'nom'
      DisplayWidth = 30
      FieldName = 'Prenom'
      Size = 25
    end
    object SetADRBASEEXPInfoAdresse: TMemoField
      DisplayLabel = 'Adresse (rue,lieu dit)'
      DisplayWidth = 40
      FieldName = 'InfoAdresse'
      BlobType = ftMemo
    end
    object SetADRBASEEXPCodePostal: TStringField
      DisplayLabel = 'Code postal'
      FieldName = 'CodePostal'
      EditMask = '00000;0;'
      Size = 5
    end
    object SetADRBASEEXPCodeRegion: TStringField
      FieldName = 'CodeRegion'
      Visible = False
      Size = 2
    end
    object SetADRBASEEXPCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 40
    end
    object SetADRBASEEXPPays: TStringField
      FieldName = 'Pays'
    end
    object SetADRBASEEXPTelephone: TStringField
      DisplayLabel = 'T'#233'l'#233'phone'
      FieldName = 'Telephone'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRBASEEXPTelecopie: TStringField
      DisplayLabel = 'T'#233'l'#233'copie'
      FieldName = 'Telecopie'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRBASEEXPEMail: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 30
      FieldName = 'EMail'
      Size = 40
    end
    object SetADRBASEEXPClassement: TStringField
      DisplayLabel = 'Classement sous'
      DisplayWidth = 30
      FieldName = 'Classement'
      Size = 200
    end
    object SetADRBASEEXPCategories: TMemoField
      DisplayLabel = 'Cat'#233'gories'
      DisplayWidth = 40
      FieldName = 'Categories'
      BlobType = ftMemo
    end
    object SetADRBASEEXPCodeInsee: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CodeInsee'
      Visible = False
    end
    object SetADRBASEEXPPortable: TStringField
      FieldName = 'Portable'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
  end
  object SADRBaseEXP: TDataSource
    DataSet = SetADRBASEEXP
    Left = 400
    Top = 112
  end
  object ADRIBaseEXP: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetADRIBaseEXP
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterSource = ExpBaseEXP
    CtnMasterFields = 'IdPaiement:IdAdresse;'
    PrepareDictionary = True
    Left = 272
    Top = 176
  end
  object SetADRIBaseEXP: TCtnDataSet
    CtnObject = ADRIBaseEXP
    Active = True
    Left = 340
    Top = 200
    object SetADRIBaseEXPIdAdresse: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdAdresse'
      Visible = False
    end
    object SetADRIBaseEXPIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetADRIBaseEXPDenomination: TStringField
      DisplayLabel = 'Soci'#233't'#233
      DisplayWidth = 40
      FieldName = 'Denomination'
      Size = 40
    end
    object SetADRIBaseEXPTitre: TStringField
      DisplayLabel = 'Titre civilit'#233
      FieldName = 'Titre'
      Size = 15
    end
    object SetADRIBaseEXPNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 40
    end
    object SetADRIBaseEXPPrenom: TStringField
      DisplayLabel = 'Pr'#233'nom'
      DisplayWidth = 30
      FieldName = 'Prenom'
      Size = 25
    end
    object SetADRIBaseEXPInfoAdresse: TMemoField
      DisplayLabel = 'Adresse (rue,lieu dit)'
      DisplayWidth = 40
      FieldName = 'InfoAdresse'
      BlobType = ftMemo
    end
    object SetADRIBaseEXPCodePostal: TStringField
      DisplayLabel = 'Code postal'
      FieldName = 'CodePostal'
      EditMask = '00000;0;'
      Size = 5
    end
    object SetADRIBaseEXPCodeRegion: TStringField
      FieldName = 'CodeRegion'
      Visible = False
      Size = 2
    end
    object SetADRIBaseEXPCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 40
    end
    object SetADRIBaseEXPPays: TStringField
      FieldName = 'Pays'
    end
    object SetADRIBaseEXPTelephone: TStringField
      DisplayLabel = 'T'#233'l'#233'phone'
      FieldName = 'Telephone'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRIBaseEXPTelecopie: TStringField
      DisplayLabel = 'T'#233'l'#233'copie'
      FieldName = 'Telecopie'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRIBaseEXPEMail: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 30
      FieldName = 'EMail'
      Size = 40
    end
    object SetADRIBaseEXPClassement: TStringField
      DisplayLabel = 'Classement sous'
      DisplayWidth = 30
      FieldName = 'Classement'
      Size = 200
    end
    object SetADRIBaseEXPCategories: TMemoField
      DisplayLabel = 'Cat'#233'gories'
      DisplayWidth = 40
      FieldName = 'Categories'
      BlobType = ftMemo
    end
    object SetADRIBaseEXPCodeInsee: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CodeInsee'
      Visible = False
    end
    object SetADRIBaseEXPPortable: TStringField
      FieldName = 'Portable'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
  end
  object SADRIBaseEXP: TDataSource
    DataSet = SetADRIBaseEXP
    Left = 400
    Top = 176
  end
  object PARLoc: TCtnHECPAR50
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
    _48_IdInfo_irrigation = 0
    _50_IdInfoMeteo_Annee = 0
    _52_IdInfoMeteo_mois = 0
    _54_IdInfoMeteo_jour = 0
    _56_IdInfoMeteo_Donnee = 0
    PrepareDictionary = True
    Left = 272
    Top = 56
  end
  object EXPLoc: TCtnHECEXP50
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
    Left = 272
    Top = 8
  end
  object MBIB: TMasterCtnHECBib50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = ExpBaseEXP
    CtnMasterFields = 'IdentObj:IdentObjEx;'
    CtnList = LBIB
    ReadWrite = True
    Left = 520
    Top = 240
  end
  object LBIB: TCtnObjectList
    CtnMaster = MBIB
    CtnDetail = DBIB
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 480
    Top = 264
  end
  object DBIB: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDBIB
    CtnParentList = LBIB
    ReadWrite = True
    ReadOnly = False
    _01_IdRecord = 0
    _03_CleAnnee = 0
    _05_IdProtocole = 0
    _10_Cloture = False
    _21_IdTypeEssai = 0
    _22_Valide = False
    _23_Internet = False
    _24_IdRubrique = 0
    _28_codeInsee = 0
    _30_IdAuteur = 0
    _32_IdTypeAcces = 0
    PrepareDictionary = True
    CtnMasterSource = MBIB
    CtnMasterFields = 'IdentObjEx;'
    Left = 520
    Top = 288
  end
  object setDBIB: TCtnDataSet
    CtnObject = DBIB
    Active = True
    Left = 560
    Top = 288
  end
  object SDBIB: TDataSource
    DataSet = setDBIB
    Left = 608
    Top = 288
  end
  object BPAR: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update HECEXP50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  CODEREGION = :CODEREGION,'
      '  USINE = :USINE,'
      '  IDADRESSE = :IDADRESSE,'
      '  IDPAIEMENT = :IDPAIEMENT,'
      '  EXPERIMENTATEUR = :EXPERIMENTATEUR,'
      '  IDUSAGE = :IDUSAGE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from HecEXP50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into HECEXP50'
      
        '  (IDENTOBJ, IDRECORD, CODEREGION, USINE, IDADRESSE, IDPAIEMENT,' +
        ' EXPERIMENTATEUR, '
      '   IDUSAGE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :CODEREGION, :USINE, :IDADRESSE, :IDPAI' +
        'EMENT, '
      '   :EXPERIMENTATEUR, :IDUSAGE)'
      '')
    AfterScroll = BPARAfterScroll
    BeforeOpen = BPARBeforeOpen
    Left = 24
    Top = 384
  end
  object SBPAR: TDataSource
    DataSet = BPAR
    Left = 72
    Top = 376
  end
  object PARBasePAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setPARBasePAR
    ReadWrite = True
    OnAfterLoad = PARBasePARAfterLoad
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
    _48_IdInfo_irrigation = 0
    _50_IdInfoMeteo_Annee = 0
    _52_IdInfoMeteo_mois = 0
    _54_IdInfoMeteo_jour = 0
    _56_IdInfoMeteo_Donnee = 0
    PrepareDictionary = True
    Left = 120
    Top = 392
  end
  object setPARBasePAR: TCtnDataSet
    CtnObject = PARBasePAR
    Active = True
    Left = 192
    Top = 384
    object StringField1: TStringField
      DisplayLabel = 'Code exploitation'
      DisplayWidth = 9
      FieldName = 'IdentObjEx'
      ReadOnly = True
      Size = 9
    end
    object StringField2: TStringField
      DisplayLabel = 'Code parcelle'
      DisplayWidth = 9
      FieldName = 'IdentObjPar'
      ReadOnly = True
      Size = 9
    end
    object WordField1: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObj'
      Visible = False
    end
    object IntegerField1: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object DateField1: TDateField
      FieldName = 'CleDate'
      Visible = False
    end
    object StringField3: TStringField
      DisplayLabel = 'Ann'#233'e'
      DisplayWidth = 6
      FieldName = 'Annee'
      Size = 4
    end
    object StringField4: TStringField
      DisplayWidth = 100
      FieldName = 'Nom'
      Size = 30
    end
    object setPARBasePARIdTypedeSol: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type de sol'
      DisplayWidth = 30
      FieldName = 'IdTypedeSol'
    end
    object IntegerField2: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Topologie'
      DisplayWidth = 60
      FieldName = 'IdTopologie'
    end
    object StringField5: TStringField
      FieldName = 'Cadastre'
      Size = 8
    end
    object StringField6: TStringField
      DisplayWidth = 100
      FieldName = 'Description'
      Size = 30
    end
    object StringField7: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 30
    end
    object FloatField1: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Surface en ha'
      FieldName = 'Surface'
      Precision = 5
    end
    object IntegerField3: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Orientation'
      DisplayWidth = 30
      FieldName = 'IdOrientation'
    end
    object IntegerField4: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Pente'
      DisplayWidth = 30
      FieldName = 'IdPente'
    end
    object IntegerField5: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Profondeur en cm'
      FieldName = 'ProfondeurSol'
    end
    object IntegerField6: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Couche travaill'#233'e en cm'
      FieldName = 'ProfondeurArable'
    end
    object IntegerField7: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Reserve utile en mm'
      FieldName = 'ReserveUtile'
    end
    object FloatField2: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Latitude'
      Precision = 5
    end
    object FloatField3: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Longitude'
      Precision = 5
    end
    object FloatField4: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Altitude'
      Precision = 5
    end
    object StringField8: TStringField
      DisplayLabel = 'Code insee'
      DisplayWidth = 30
      FieldName = 'CodeInsee'
      Visible = False
      Size = 10
    end
    object IntegerField8: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'Zoom'
      Visible = False
    end
    object IntegerField9: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o pluvio'
      FieldName = 'IdStationPluvio'
    end
    object IntegerField10: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o ETP'
      FieldName = 'IdStationEtp'
    end
    object setPARBasePARIdAuteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Auteur parcelle'
      FieldName = 'IdAuteur'
      ReadOnly = True
    end
    object setPARBasePARIdObjLocInfo: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdObjLocInfo'
      Visible = False
    end
    object setPARBasePARIdOrdre: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdOrdre'
      Visible = False
    end
    object setPARBasePARIdTypeAcces: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Droit d'#39'acc'#232's'
      FieldName = 'IdTypeAcces'
    end
  end
  object DEXP_usage: TCtnHECEXP_usage
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setExp_usage
    CtnParentList = LExp_Usage
    ReadWrite = True
    _02_IdObj = 0
    _05_IdRecord = 0
    _06_IdUsage = 0
    PrepareDictionary = True
    CtnMasterSource = MExp_usage
    CtnMasterFields = 'IdentObj;'
    Left = 488
    Top = 72
  end
  object MExp_usage: TMasterCtnHECEXP_usage
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LExp_Usage
    ReadWrite = True
    PrepareDictionary = True
    CtnMasterSource = ExpBaseEXP
    CtnMasterFields = 'IdentObj;'
    Left = 488
    Top = 16
  end
  object LExp_Usage: TCtnObjectList
    CtnMaster = MExp_usage
    CtnDetail = DEXP_usage
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 424
    Top = 40
  end
  object setExp_usage: TCtnDataSet
    CtnObject = DEXP_usage
    Active = True
    Left = 552
    Top = 72
  end
  object DSExp_usage: TDataSource
    DataSet = setExp_usage
    Left = 608
    Top = 72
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
    Left = 778
    Top = 320
  end
  object GISSaveDialog: TSaveDialog
    DefaultExt = '*.shp'
    Filter = 
      'ESRI Shape File (*.shp)|*.shp|2D Data Exchange Format (*.dxf)|*.' +
      'dxf|Map Info Exchange Format (*.mif)|*.mif|Text (*.txt)|*.txt'
    Left = 840
    Top = 318
  end
end
