object MAD: TMAD
  OldCreateOrder = True
  OnCreate = MADCreate
  OnDestroy = MADDestroy
  Height = 501
  Width = 983
  object ESS: TCtnDefEssai
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    PrepareDictionary = True
    ReadWrite = True
    Left = 240
    Top = 304
  end
  object EXP: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetEXP
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 16
    Top = 32
  end
  object ADR: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetADR
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterSource = EXP
    CtnMasterFields = 'IDADRESSE;'
    PrepareDictionary = True
    Left = 104
    Top = 8
  end
  object IPR: TCtnHECIPR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetIPR
    CtnParentList = LIPR
    ReadWrite = True
    OnAfterLoadList = IPRAfterLoadList
    _12_IdProtocole = 0
    _02_IdRecord = 0
    _04_CleAnnee = 0
    _11_Permutation = False
    _15_IdTypeEssai = 0
    PrepareDictionary = True
    CtnMasterSource = TOC
    CtnMasterFields = 'IdentObj:IdentObjToc;'
    Left = 48
    Top = 192
  end
  object TOC: TCtnHECTOC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetTOC
    CtnList = LIPR
    ReadWrite = True
    OnAfterLOAD = TOCAfterLOAD
    _01_IdRecord = 0
    _03_CleAnnee = 0
    _08_Permutation = False
    _09_Valide = False
    _10_IdTypeReception = 0
    _11_IdAuteur = 0
    _12_IdRubrique = 0
    _22_IdTypeAcces = 0
    _26_IdTypeEssai = 0
    _30_IdGestionnaire = 0
    _50_SendNotification = False
    _60_IdAnalytique = 0
    PrepareDictionary = True
    CtnMasterFields = 'identobj'
    Left = 48
    Top = 128
  end
  object BIB: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetBib
    ReadWrite = True
    ReadOnly = False
    OnAfterLoad = BIBAfterLoad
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
    CtnMasterFields = 'IdentObj;'
    Left = 272
    Top = 16
  end
  object ADRI: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetADRI
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterSource = EXP
    CtnMasterFields = 'IdPaiement:IdAdresse;'
    PrepareDictionary = True
    Left = 104
    Top = 56
  end
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setpar
    CtnParentList = LPar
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
    CtnMasterSource = IAR
    CtnMasterFields = 'IdentObj:IdentObjEx;'
    PrepareDictionary = True
    Left = 328
    Top = 64
  end
  object IAR: TCtnHECIAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LPar
    ReadWrite = True
    _06_IdRecord = 0
    _08_NumParcelle = 0
    CtnMasterSource = BIB
    CtnMasterFields = 'IDENTOBJEX;'
    PrepareDictionary = True
    Left = 272
    Top = 64
  end
  object CAL: TCtnHECCAL50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnParentList = LCAL
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDTYPEOPERATION = 0
    _04_IDOPERATION = 0
    _05_IDSOURCE = 0
    _06_IDINFORMATION = 0
    _07_IDRECORDSOURCE = 0
    _11_COULEUR = clBlack
    PrepareDictionary = True
    CtnMasterSource = MCAL
    CtnMasterFields = 'IDENTOBJ;'
    Left = 248
    Top = 216
  end
  object MCAL: TMasterCtnHECCAL50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LCAL
    ReadWrite = True
    _02_IDSOURCE = 0
    Left = 248
    Top = 168
  end
  object SetBib: TCtnDataSet
    CtnObject = BIB
    Active = True
    Left = 304
    Top = 16
  end
  object SetEXP: TCtnDataSet
    CtnObject = EXP
    Active = True
    Left = 40
    Top = 32
    object SetEXPIdentObj: TStringField
      DisplayLabel = 'Identifiant'
      FieldName = 'IdentObj'
      ReadOnly = True
      Size = 9
    end
    object SetEXPIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetEXPUsine: TStringField
      FieldName = 'Usine'
      Size = 21
    end
    object SetEXPIdAdresse: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Adresse'
      FieldName = 'IdAdresse'
    end
    object SetEXPIdPaiement: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Adresse Paiement'
      FieldName = 'IdPaiement'
    end
    object SetEXPExperimentateur: TStringField
      DisplayLabel = 'Exploitation'
      FieldName = 'Experimentateur'
      Size = 60
    end
    object SetEXPIdUsage: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Usage Exploitation'
      FieldName = 'IdUsage'
    end
    object SetEXPIdAuteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Auteur'
      DisplayWidth = 30
      FieldName = 'IdAuteur'
      ReadOnly = True
    end
    object SetEXPIdTypeAcces: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Droit d'#39'acc'#232's'
      FieldName = 'IdTypeAcces'
    end
  end
  object SEXP: TDataSource
    DataSet = SetEXP
    Left = 72
    Top = 32
  end
  object SADR: TDataSource
    DataSet = SetADR
    Left = 160
    Top = 8
  end
  object SetADR: TCtnDataSet
    CtnObject = ADR
    Active = True
    Left = 136
    Top = 8
    object SetADRIdAdresse: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdAdresse'
      Visible = False
    end
    object SetADRIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetADRDenomination: TStringField
      DisplayLabel = 'Soci'#233't'#233
      DisplayWidth = 40
      FieldName = 'Denomination'
      Size = 40
    end
    object SetADRTitre: TStringField
      DisplayLabel = 'Titre civilit'#233
      FieldName = 'Titre'
      Size = 15
    end
    object SetADRNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 40
    end
    object SetADRPrenom: TStringField
      DisplayLabel = 'Pr'#233'nom'
      DisplayWidth = 30
      FieldName = 'Prenom'
      Size = 25
    end
    object SetADRInfoAdresse: TMemoField
      DisplayLabel = 'Adresse (rue,lieu dit)'
      DisplayWidth = 40
      FieldName = 'InfoAdresse'
      BlobType = ftMemo
    end
    object SetADRCodePostal: TStringField
      DisplayLabel = 'Code postal'
      FieldName = 'CodePostal'
      EditMask = '00000;0;'
      Size = 5
    end
    object SetADRCodeRegion: TStringField
      FieldName = 'CodeRegion'
      Visible = False
      Size = 2
    end
    object SetADRCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 40
    end
    object SetADRPays: TStringField
      FieldName = 'Pays'
    end
    object SetADRTelephone: TStringField
      DisplayLabel = 'T'#233'l'#233'phone'
      FieldName = 'Telephone'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRTelecopie: TStringField
      DisplayLabel = 'T'#233'l'#233'copie'
      FieldName = 'Telecopie'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADREMail: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 30
      FieldName = 'EMail'
      Size = 40
    end
    object SetADRClassement: TStringField
      DisplayLabel = 'Classement sous'
      DisplayWidth = 30
      FieldName = 'Classement'
      Size = 200
    end
    object SetADRCategories: TMemoField
      DisplayLabel = 'Cat'#233'gories'
      DisplayWidth = 40
      FieldName = 'Categories'
      BlobType = ftMemo
    end
    object SetADRCodeInsee: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CodeInsee'
      Visible = False
    end
  end
  object SBIB: TDataSource
    DataSet = SetBib
    Left = 336
    Top = 16
  end
  object SetADRI: TCtnDataSet
    CtnObject = ADRI
    Active = True
    Left = 136
    Top = 56
    object SetADRIIdAdresse: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdAdresse'
      Visible = False
    end
    object SetADRIIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetADRIDenomination: TStringField
      DisplayLabel = 'Soci'#233't'#233
      DisplayWidth = 40
      FieldName = 'Denomination'
      Size = 40
    end
    object SetADRITitre: TStringField
      DisplayLabel = 'Titre civilit'#233
      FieldName = 'Titre'
      Size = 15
    end
    object SetADRINom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 40
    end
    object SetADRIPrenom: TStringField
      DisplayLabel = 'Pr'#233'nom'
      DisplayWidth = 30
      FieldName = 'Prenom'
      Size = 25
    end
    object SetADRIInfoAdresse: TMemoField
      DisplayLabel = 'Adresse (rue,lieu dit)'
      DisplayWidth = 40
      FieldName = 'InfoAdresse'
      BlobType = ftMemo
    end
    object SetADRICodePostal: TStringField
      DisplayLabel = 'Code postal'
      FieldName = 'CodePostal'
      EditMask = '00000;0;'
      Size = 5
    end
    object SetADRICodeRegion: TStringField
      FieldName = 'CodeRegion'
      Visible = False
      Size = 2
    end
    object SetADRICommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 40
    end
    object SetADRIPays: TStringField
      FieldName = 'Pays'
    end
    object SetADRITelephone: TStringField
      DisplayLabel = 'T'#233'l'#233'phone'
      FieldName = 'Telephone'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRITelecopie: TStringField
      DisplayLabel = 'T'#233'l'#233'copie'
      FieldName = 'Telecopie'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRIEMail: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 30
      FieldName = 'EMail'
      Size = 40
    end
    object SetADRIClassement: TStringField
      DisplayLabel = 'Classement sous'
      DisplayWidth = 30
      FieldName = 'Classement'
      Size = 200
    end
    object SetADRICategories: TMemoField
      DisplayLabel = 'Cat'#233'gories'
      DisplayWidth = 40
      FieldName = 'Categories'
      BlobType = ftMemo
    end
    object SetADRICodeInsee: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CodeInsee'
      Visible = False
    end
  end
  object Sadri: TDataSource
    DataSet = SetADRI
    Left = 160
    Top = 56
  end
  object SBTOC: TDataSource
    DataSet = BTOC
    Left = 440
    Top = 208
  end
  object SetIPR: TCtnDataSet
    CtnObject = IPR
    Active = True
    AfterScroll = SetIPRAfterScroll
    Left = 80
    Top = 192
  end
  object SIPR: TDataSource
    DataSet = SetIPR
    Left = 112
    Top = 192
  end
  object SetTOC: TCtnDataSet
    CtnObject = TOC
    Active = True
    Left = 80
    Top = 128
    object SetTOCIdentObj: TStringField
      DisplayLabel = 'Cl'#233' du protocole'
      FieldName = 'IdentObj'
      ReadOnly = True
      Size = 8
    end
    object SetTOCAnnee: TStringField
      DisplayLabel = 'Ann'#233'e'
      DisplayWidth = 5
      FieldName = 'Annee'
      ReadOnly = True
      EditMask = '0000'
      Size = 4
    end
    object SetTOCCodeProtocole: TStringField
      DisplayLabel = 'Code du protocole'
      FieldName = 'CodeProtocole'
      Size = 3
    end
    object SetTOCRubrique: TStringField
      FieldName = 'Rubrique'
      Size = 30
    end
    object SetTOCTypeExperimentation: TStringField
      DisplayLabel = 'Exp'#233'rimentation'
      FieldName = 'TypeExperimentation'
      Size = 100
    end
    object SetTOCTypeEssai: TStringField
      DisplayLabel = 'Type d'#39'Essai'
      FieldName = 'TypeEssai'
      Size = 100
    end
    object SetTOCIdTypeReception: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type de R'#233'ception'
      FieldName = 'IdTypeReception'
    end
    object SetTOCPermutation: TBooleanField
      DisplayLabel = 'Permutation interdite'
      FieldName = 'Permutation'
      DisplayValues = 'Oui;Non'
    end
    object SetTOCValide: TBooleanField
      DisplayLabel = 'Protocole publi'#233
      FieldName = 'Valide'
      DisplayValues = 'Oui;Non'
    end
    object SetTOCInfoProtocole: TMemoField
      DisplayLabel = 'R'#233'sum'#233' objectif protocole'
      DisplayWidth = 40
      FieldName = 'InfoProtocole'
      BlobType = ftMemo
    end
    object SetTOCIdAuteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Auteur'
      DisplayWidth = 30
      FieldName = 'IdAuteur'
      ReadOnly = True
    end
    object SetTOCIdTypeAcces: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Droit d'#39'acc'#232's'
      FieldName = 'IdTypeAcces'
    end
    object SetTOCIdTypeEssai: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Usage'
      FieldName = 'IdTypeEssai'
    end
    object SetTOCIdGestionnaire: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Gestionnaire du projet'
      DisplayWidth = 30
      FieldName = 'IdGestionnaire'
    end
    object SetTOCAdresseNotification: TMemoField
      DisplayLabel = 'Adresses notifications'
      DisplayWidth = 40
      FieldName = 'AdresseNotification'
      BlobType = ftMemo
    end
    object SetTOCSendNotification: TBooleanField
      DisplayLabel = 'Envoi des notifications'
      FieldName = 'SendNotification'
      DisplayValues = 'Oui;Non'
    end
    object SetTOCIdAnalytique: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Rubrique analytique'
      FieldName = 'IdAnalytique'
    end
  end
  object STOC: TDataSource
    DataSet = SetTOC
    Left = 112
    Top = 128
  end
  object SBBIB: TDataSource
    DataSet = BBIB
    Left = 432
    Top = 168
  end
  object LIPR: TCtnObjectList
    CtnMaster = TOC
    CtnDetail = IPR
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 16
    Top = 160
  end
  object LPar: TCtnObjectList
    CtnMaster = IAR
    CtnDetail = PAR
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 296
    Top = 64
  end
  object setpar: TCtnDataSet
    CtnObject = PAR
    Active = True
    Left = 360
    Top = 64
  end
  object spar: TDataSource
    DataSet = setpar
    Left = 392
    Top = 64
  end
  object LCAL: TCtnObjectList
    CtnMaster = MCAL
    CtnDetail = CAL
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 216
    Top = 192
  end
  object SetCAL: TCtnDataSet
    CtnObject = CAL
    Active = True
    AfterInsert = SetCALAfterInsert
    AfterPost = SetCALAfterPost
    AfterScroll = SetCALAfterScroll
    Left = 288
    Top = 216
  end
  object SCAL: TDataSource
    DataSet = SetCAL
    Left = 328
    Top = 216
  end
  object ParEssai: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setParEssai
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
    CtnMasterSource = BIB
    CtnMasterFields = 'IdentObjParc:IdentObjPar;IdentObjEx;'
    PrepareDictionary = True
    Left = 272
    Top = 112
  end
  object setParEssai: TCtnDataSet
    CtnObject = ParEssai
    Active = True
    Left = 312
    Top = 112
  end
  object sParEssai: TDataSource
    DataSet = setParEssai
    Left = 360
    Top = 112
  end
  object MRapEssai: TMasterCtnHECRapportEssai
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LRapEssai
    ReadWrite = True
    _03_IdRecord = 0
    onAfterLoad = MRapEssaiAfterLoad
    Left = 72
    Top = 296
  end
  object RapEssai: TCtnHECRapportEssai
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setRapEssai
    CtnParentList = LRapEssai
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdRecord = 0
    _04_DateCreation = 0.250000000000000000
    _07_IdAuteur = 0
    _10_IdTypeAcces = 0
    _11_Internet = False
    PrepareDictionary = True
    CtnMasterSource = MRapEssai
    CtnMasterFields = 'IdentObj;'
    Left = 72
    Top = 352
  end
  object LRapEssai: TCtnObjectList
    CtnMaster = MRapEssai
    CtnDetail = RapEssai
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 16
    Top = 320
  end
  object setRapEssai: TCtnDataSet
    CtnObject = RapEssai
    Active = True
    AfterScroll = setRapEssaiAfterScroll
    Left = 112
    Top = 352
  end
  object sRapEssai: TDataSource
    DataSet = setRapEssai
    Left = 160
    Top = 352
  end
  object RapportEssai: TCtnHECRapportEssai
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdRecord = 0
    _04_DateCreation = 0.250000000000000000
    _07_IdAuteur = 0
    _10_IdTypeAcces = 0
    _11_Internet = False
    PrepareDictionary = True
    Left = 240
    Top = 352
  end
  object BBIB: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecbib50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  ANNEE = :ANNEE,'
      '  CLEANNEE = :CLEANNEE,'
      '  CODEPROTOCOLE = :CODEPROTOCOLE,'
      '  IDPROTOCOLE = :IDPROTOCOLE,'
      '  CODEIMPLANTATION = :CODEIMPLANTATION,'
      '  CODEREGION = :CODEREGION,'
      '  RUBRIQUE = :RUBRIQUE,'
      '  CLOTURE = :CLOTURE,'
      '  DATECLOTURE = :DATECLOTURE,'
      '  TYPEEXPERIMENTATION = :TYPEEXPERIMENTATION,'
      '  TYPEESSAI = :TYPEESSAI,'
      '  LIEUESSAI = :LIEUESSAI,'
      '  DATEIMPLANTATION = :DATEIMPLANTATION,'
      '  DATESEMIS = :DATESEMIS,'
      '  DATERECOLTE = :DATERECOLTE,'
      '  IDENTOBJEX = :IDENTOBJEX,'
      '  PARCELLE = :PARCELLE,'
      '  IDENTOBJPARC = :IDENTOBJPARC,'
      '  IDTYPEESSAI = :IDTYPEESSAI,'
      '  VALIDE = :VALIDE,'
      '  INTERNET=:INTERNET'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecbib50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecbib50'
      
        '  (IDENTOBJ, IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, IDPROTOCO' +
        'LE, CODEIMPLANTATION, '
      
        '   CODEREGION, RUBRIQUE,  CLOTURE, DATECLOTURE, TYPEEXPERIMENTAT' +
        'ION, '
      
        '   TYPEESSAI, LIEUESSAI, DATEIMPLANTATION, DATESEMIS, DATERECOLT' +
        'E, IDENTOBJEX, '
      '   PARCELLE, IDENTOBJPARC, IDTYPEESSAI, VALIDE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :IDP' +
        'ROTOCOLE, '
      
        '   :CODEIMPLANTATION, :CODEREGION, :RUBRIQUE,  :CLOTURE, :DATECL' +
        'OTURE, '
      
        '   :TYPEEXPERIMENTATION, :TYPEESSAI, :LIEUESSAI, :DATEIMPLANTATI' +
        'ON, :DATESEMIS, '
      
        '   :DATERECOLTE, :IDENTOBJEX, :PARCELLE, :IDENTOBJPARC, :IDTYPEE' +
        'SSAI, :VALIDE)'
      '')
    SelectSQL.Strings = (
      'select * from hecbib50'
      'where '
      '(coderegion="A" or coderegion="B")')
    AfterScroll = BBIBAfterScroll
    BeforeOpen = BBIBBeforeOpen
    OnCalcFields = BBIBCalcFields
    OnDeleteError = BDeleteError
    OnEditError = BDeleteError
    OnPostError = BDeleteError
    Left = 400
    Top = 168
    object BBIBIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBIDRECORD: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDRECORD'
    end
    object BBIBANNEE: TFIBStringField
      DisplayWidth = 4
      FieldName = 'ANNEE'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBCLEANNEE: TIntegerField
      DisplayWidth = 10
      FieldName = 'CLEANNEE'
    end
    object BBIBCODEPROTOCOLE: TFIBStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBCODEIMPLANTATION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBCODEREGION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBRUBRIQUE: TFIBStringField
      DisplayWidth = 30
      FieldName = 'RUBRIQUE'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBCLOTURE: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CLOTURE'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBDATECLOTURE: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATECLOTURE'
    end
    object BBIBTYPEEXPERIMENTATION: TFIBStringField
      DisplayWidth = 30
      FieldName = 'TYPEEXPERIMENTATION'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBTYPEESSAI: TFIBStringField
      DisplayWidth = 30
      FieldName = 'TYPEESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBLIEUESSAI: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBDATEIMPLANTATION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATEIMPLANTATION'
    end
    object BBIBDATESEMIS: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object BBIBDATERECOLTE: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
    object BBIBIDENTOBJEX: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJEX'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBPARCELLE: TFIBStringField
      DisplayWidth = 40
      FieldName = 'PARCELLE'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBIDENTOBJPARC: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJPARC'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBIDTYPEESSAI: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDTYPEESSAI'
    end
    object BBIBVALIDE: TFIBStringField
      DisplayWidth = 1
      FieldName = 'VALIDE'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object BBIBAfficheEssai: TStringField
      DisplayWidth = 7
      FieldKind = fkCalculated
      FieldName = 'AfficheEssai'
      Size = 5
      Calculated = True
    end
    object BBIBidentobjtoc: TStringField
      FieldName = 'identobjtoc'
      Size = 8
    end
    object BBIBcodeinsee: TIntegerField
      FieldName = 'codeinsee'
    end
  end
  object BTOC: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hectoc50'
      'set'
      '  IDRECORD = :IDRECORD,'
      '  ANNEE = :ANNEE,'
      '  CLEANNEE = :CLEANNEE,'
      '  CODEPROTOCOLE = :CODEPROTOCOLE,'
      '  RUBRIQUE = :RUBRIQUE,'
      '  TYPEEXPERIMENTATION = :TYPEEXPERIMENTATION,'
      '  TYPEESSAI = :TYPEESSAI,'
      '  PERMUTATION = :PERMUTATION,'
      '  IDENTOBJ = :IDENTOBJ,'
      '  VALIDE = :VALIDE'
      'where'
      '  IDRECORD = :OLD_IDRECORD'
      '')
    DeleteSQL.Strings = (
      'delete from hectoc50'
      'where'
      '  IDRECORD = :OLD_IDRECORD'
      '')
    InsertSQL.Strings = (
      'insert into hectoc50'
      '  (IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, RUBRIQUE, '
      'TYPEEXPERIMENTATION, '
      '   TYPEESSAI, PERMUTATION, IDENTOBJ, VALIDE)'
      'values'
      '  (:IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :RUBRIQUE, '
      ':TYPEEXPERIMENTATION, '
      '   :TYPEESSAI, :PERMUTATION, :IDENTOBJ, :VALIDE)'
      '')
    SelectSQL.Strings = (
      'select * from hectoc50 '
      'order by CleAnnee,CodeProtocole'
      '')
    AfterScroll = BTOCAfterScroll
    BeforeOpen = BTOCBeforeOpen
    OnDeleteError = BDeleteError
    OnEditError = BDeleteError
    OnPostError = BDeleteError
    Left = 400
    Top = 216
  end
  object DEF: TpFIBDataSet
    UniDirectional = True
    SelectSQL.Strings = (
      'select * from hecdef50 where numtyp=0'
      '')
    Left = 280
    Top = 304
  end
  object QDEF: TpFIBDataSet
    UniDirectional = True
    SelectSQL.Strings = (
      
        'SELECT Hecdef50.NOM, Hecdef50.identobj, Hecdef50.idpreced, Hecre' +
        'f50.IDTYPEDONNEE, Hecref50.NOM, Hecref50.IDDEF, Hecref50.IDCALC'
      'FROM HECDEF50 Hecdef50'
      '   INNER JOIN HECREF50 Hecref50'
      '   ON  (Hecref50.IDDEF = Hecdef50.IDENTOBJ)  '
      'WHERE  Hecref50.IDCALC = 0 '
      '')
    Left = 320
    Top = 304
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
    Left = 520
    Top = 72
  end
  object MExp_usage: TMasterCtnHECEXP_usage
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LExp_Usage
    ReadWrite = True
    PrepareDictionary = True
    CtnMasterSource = EXP
    CtnMasterFields = 'IdentObj;'
    Left = 520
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
    Left = 472
    Top = 40
  end
  object setExp_usage: TCtnDataSet
    CtnObject = DEXP_usage
    Active = True
    Left = 560
    Top = 72
  end
  object DSExp_usage: TDataSource
    DataSet = setExp_usage
    Left = 600
    Top = 72
  end
  object BIB2: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = dBIB2
    ReadWrite = True
    ReadOnly = False
    OnAfterLoad = BIB2AfterLoad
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
    Left = 488
    Top = 376
  end
  object dBIB2: TCtnDataSet
    CtnObject = BIB2
    Left = 520
    Top = 376
  end
  object sBIB2: TDataSource
    DataSet = dBIB2
    Left = 552
    Top = 376
  end
  object BBIB2: TpFIBDataSet
    MDTSQLExecutor = se_Local
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecbib50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  ANNEE = :ANNEE,'
      '  CLEANNEE = :CLEANNEE,'
      '  CODEPROTOCOLE = :CODEPROTOCOLE,'
      '  IDPROTOCOLE = :IDPROTOCOLE,'
      '  CODEIMPLANTATION = :CODEIMPLANTATION,'
      '  CODEREGION = :CODEREGION,'
      '  RUBRIQUE = :RUBRIQUE,'
      '  CLOTURE = :CLOTURE,'
      '  DATECLOTURE = :DATECLOTURE,'
      '  TYPEEXPERIMENTATION = :TYPEEXPERIMENTATION,'
      '  TYPEESSAI = :TYPEESSAI,'
      '  LIEUESSAI = :LIEUESSAI,'
      '  DATEIMPLANTATION = :DATEIMPLANTATION,'
      '  DATESEMIS = :DATESEMIS,'
      '  DATERECOLTE = :DATERECOLTE,'
      '  IDENTOBJEX = :IDENTOBJEX,'
      '  PARCELLE = :PARCELLE,'
      '  IDENTOBJPARC = :IDENTOBJPARC,'
      '  IDTYPEESSAI = :IDTYPEESSAI,'
      '  VALIDE = :VALIDE,'
      '  INTERNET=:INTERNET'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecbib50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecbib50'
      
        '  (IDENTOBJ, IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, IDPROTOCO' +
        'LE, CODEIMPLANTATION, '
      
        '   CODEREGION, RUBRIQUE,  CLOTURE, DATECLOTURE, TYPEEXPERIMENTAT' +
        'ION, '
      
        '   TYPEESSAI, LIEUESSAI, DATEIMPLANTATION, DATESEMIS, DATERECOLT' +
        'E, IDENTOBJEX, '
      '   PARCELLE, IDENTOBJPARC, IDTYPEESSAI, VALIDE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :IDP' +
        'ROTOCOLE, '
      
        '   :CODEIMPLANTATION, :CODEREGION, :RUBRIQUE,  :CLOTURE, :DATECL' +
        'OTURE, '
      
        '   :TYPEEXPERIMENTATION, :TYPEESSAI, :LIEUESSAI, :DATEIMPLANTATI' +
        'ON, :DATESEMIS, '
      
        '   :DATERECOLTE, :IDENTOBJEX, :PARCELLE, :IDENTOBJPARC, :IDTYPEE' +
        'SSAI, :VALIDE)'
      '')
    SelectSQL.Strings = (
      'select * from hecbib50'
      'where '
      '(coderegion="A" or coderegion="B")')
    AfterScroll = BBIB2AfterScroll
    OnCalcFields = BBIB2CalcFields
    FieldOriginRule = forClientFieldName
    Left = 488
    Top = 328
  end
  object sBBIB2: TDataSource
    DataSet = BBIB2
    Left = 520
    Top = 328
  end
  object REGr: TpFIBDataSet
    MDTSQLExecutor = se_Local
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecbib50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  ANNEE = :ANNEE,'
      '  CLEANNEE = :CLEANNEE,'
      '  CODEPROTOCOLE = :CODEPROTOCOLE,'
      '  IDPROTOCOLE = :IDPROTOCOLE,'
      '  CODEIMPLANTATION = :CODEIMPLANTATION,'
      '  CODEREGION = :CODEREGION,'
      '  RUBRIQUE = :RUBRIQUE,'
      '  CLOTURE = :CLOTURE,'
      '  DATECLOTURE = :DATECLOTURE,'
      '  TYPEEXPERIMENTATION = :TYPEEXPERIMENTATION,'
      '  TYPEESSAI = :TYPEESSAI,'
      '  LIEUESSAI = :LIEUESSAI,'
      '  DATEIMPLANTATION = :DATEIMPLANTATION,'
      '  DATESEMIS = :DATESEMIS,'
      '  DATERECOLTE = :DATERECOLTE,'
      '  IDENTOBJEX = :IDENTOBJEX,'
      '  PARCELLE = :PARCELLE,'
      '  IDENTOBJPARC = :IDENTOBJPARC,'
      '  IDTYPEESSAI = :IDTYPEESSAI,'
      '  VALIDE = :VALIDE,'
      '  INTERNET=:INTERNET'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecbib50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecbib50'
      
        '  (IDENTOBJ, IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, IDPROTOCO' +
        'LE, CODEIMPLANTATION, '
      
        '   CODEREGION, RUBRIQUE,  CLOTURE, DATECLOTURE, TYPEEXPERIMENTAT' +
        'ION, '
      
        '   TYPEESSAI, LIEUESSAI, DATEIMPLANTATION, DATESEMIS, DATERECOLT' +
        'E, IDENTOBJEX, '
      '   PARCELLE, IDENTOBJPARC, IDTYPEESSAI, VALIDE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :IDP' +
        'ROTOCOLE, '
      
        '   :CODEIMPLANTATION, :CODEREGION, :RUBRIQUE,  :CLOTURE, :DATECL' +
        'OTURE, '
      
        '   :TYPEEXPERIMENTATION, :TYPEESSAI, :LIEUESSAI, :DATEIMPLANTATI' +
        'ON, :DATESEMIS, '
      
        '   :DATERECOLTE, :IDENTOBJEX, :PARCELLE, :IDENTOBJPARC, :IDTYPEE' +
        'SSAI, :VALIDE)'
      '')
    SelectSQL.Strings = (
      'Select IdentObj,IdObjEssai,Annee from HECIDE50')
    FieldOriginRule = forClientFieldName
    Left = 560
    Top = 328
    object REGrIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object REGrIDOBJESSAI: TFIBStringField
      FieldName = 'IDOBJESSAI'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object REGrANNEE: TFIBStringField
      FieldName = 'ANNEE'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
  end
  object sREG: TDataSource
    DataSet = REGr
    Left = 592
    Top = 328
  end
  object CtnHecFiltre1: TCtnHecFiltre
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IdUtilisateur = 0
    _02_IdFiltre = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    PrepareDictionary = True
    Left = 16
    Top = 432
  end
  object QExtractionDonnees: TpFIBDataSet
    SelectSQL.Strings = (
      'select tys.identobj,tys.idrecord,tys.idtypedonnee,tys.nom,'
      
        'cast (syn.moytemoin as numeric (6,3)) as moytemoin,cast (syn.moy' +
        'generale as numeric(6,3)) as moygenerale,cast(syn.ecarttype as n' +
        'umeric(6,3)) as ecarttype,'
      
        'moy.idobjliste,moy.idobjfacteur,moy.idobjniveau,cast(moy.valeur ' +
        'as numeric(6,3)) as valeur,cast(moy.valeurtemoin as numeric(6,3)' +
        ') as valeurtemoin,'
      ''
      '--syn.moytemoin,syn.moygenerale,syn.ecarttype,'
      
        '--moy.idobjliste,moy.idobjfacteur,moy.idobjniveau,moy.valeur,moy' +
        '.valeurtemoin,'
      'niv.nom as niveau,'
      'sem.numerolot'
      'from hectys50 tys'
      
        'inner join hecsyn50 syn on tys.identobj=syn.identobj and syn.ido' +
        'bjliste=tys.clefichier'
      
        'inner join hecmoy50 moy on moy.identobj=tys.identobj and moy.ido' +
        'bjliste=syn.idobjliste'
      
        'inner join hecniv50 niv on moy.identobj=niv.identobj and moy.ido' +
        'bjfacteur=niv.idobjfacteur and moy.idobjniveau=niv.idobjniveau'
      
        'inner join heclot50 lot on niv.codenfacteur=lot.identobj and niv' +
        '.idechantillon=lot.idobj'
      
        'inner join hecsem50 sem on sem.identobj=lot.identobj and sem.ido' +
        'bjloc=lot.idobj'
      '--where tys.identobj='#39'13712AE#'#39'  and tys.idrecord=5017753'
      'where tys.identobj=:identobj  and tys.idrecord=:idrecorddonnee'
      'order by tys.idtypedonnee,moy.idobjfacteur, moy.idobjniveau')
    Left = 768
    Top = 144
  end
  object dsExtractionDonnees: TDataSource
    DataSet = QExtractionDonnees
    Left = 848
    Top = 144
  end
  object MBIB: TMasterCtnHECBib50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = ParEssai
    CtnMasterFields = 'IdentObjEx;IdentObjPar:IdentObjParc;'
    CtnList = LBIB
    ReadWrite = True
    Left = 536
    Top = 168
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
    Left = 496
    Top = 192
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
    CtnMasterFields = 'IdentObjEx;IdentObjParc;'
    Left = 536
    Top = 216
  end
  object setDBIB: TCtnDataSet
    CtnObject = DBIB
    Active = True
    Left = 576
    Top = 216
  end
  object SDBIB: TDataSource
    DataSet = setDBIB
    Left = 624
    Top = 216
  end
  object QNotifications: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update heclog_notification'
      'set datenotification='#39'now'#39
      'where'
      'uuid_source=:uuid_source and'
      'idauteur=:idauteurlog')
    SelectSQL.Strings = (
      
        'select bib.identobjtoc,bib.typeexperimentation,bib.typeessai,bib' +
        '.lieuessai,'
      ' bib.datesemis,bib.daterecolte,bib.idauteur,'
      
        ' toc.sendnotification,toc.idgestionnaire,toc.adressenotification' +
        ','
      ' typ.*, '
      'log.idauteur,log.uuid_source,log.datenotification'
      'from heclog_notification log'
      'inner join hectyp50 typ on typ.uuidrecord=log.uuid_source'
      'inner join hecbib50 bib on bib.identobj=typ.identobj'
      'inner join hectoc50 toc on toc.identobj=bib.identobjtoc'
      'where'
      'log.datenotification<'#39'02/02/1900'#39' and'
      'log.tablename='#39'HECTYP50'#39' and'
      'bib.identobjtoc is not null and'
      'toc.sendnotification ='#39'T'#39' and'
      'toc.adressenotification is not null '
      '--and bib.idauteur=:idauteur'
      'order by bib.identobjtoc')
    AllowedUpdateKinds = [ukModify]
    Left = 768
    Top = 64
    oFetchAll = True
  end
  object SQLScriptList: TscDataList
    Data = <
      item
        ID = 0
        Text1.Strings = (
          'select distinct '
          
            'bib.identobjtoc,bib.typeexperimentation,bib.typeessai,bib.lieues' +
            'sai,'
          'bib.datesemis,bib.daterecolte,bib.idauteur,'
          'toc.sendnotification,toc.idgestionnaire,toc.adressenotification,'
          'typ.*, typ.idauteur as idauteurtyp,'
          'log.idauteur as idauteurlog,log.uuid_source,log.datenotification'
          'from heclog_notification log'
          'inner join hectyp50 typ on typ.uuidrecord=log.uuid_source'
          'inner join hecbib50 bib on bib.identobj=typ.identobj'
          'inner join hectoc50 toc on toc.identobj=bib.identobjtoc'
          'where'
          'log.datenotification<'#39'02/02/1900'#39
          'and log.tablename='#39'HECTYP50'#39
          'and bib.identobjtoc is not null'
          'and toc.sendnotification ='#39'T'#39
          'and toc.adressenotification is not null '
          'and bib.idauteur=:idauteur'
          'order '
          'by bib.identobjtoc,bib.identobj, log.datemodification')
        Description = 'hectyp50'
      end
      item
        ID = 0
        Text1.Strings = (
          'select distinct'
          
            'bib.identobjtoc,bib.identobj,bib.identobjparc,bib.typeexperiment' +
            'ation,bib.typeessai,bib.lieuessai,'
          'bib.datesemis,bib.daterecolte,bib.idauteur,'
          'toc.sendnotification,toc.idgestionnaire,toc.adressenotification,'
          'loc.*,loc.identobj as identobjloc,'
          
            'log.idauteur as idauteurlog,log.uuid_source,log.datenotification' +
            ',par.commune'
          'from heclog_notification log'
          'inner join hecloc50 loc on loc.uuidrecord=log.uuid_source'
          
            'inner join hecbib50 bib on bib.identobj=loc.identobj or bib.iden' +
            'tobjparc=loc.identobj'
          'inner join hectoc50 toc on toc.identobj=bib.identobjtoc'
          'left join hecpar50 par on par.identobjpar=loc.identobj'
          'where'
          'log.datenotification<'#39'02/02/1900'#39
          'and log.tablename='#39'HECLOC50'#39
          'and bib.identobjtoc is not null'
          'and toc.sendnotification ='#39'T'#39
          'and toc.adressenotification is not null'
          'and bib.idauteur=:idauteur'
          'order '
          'by loc.identobj,loc.idobjloc, log.datemodification,bib.cleannee'
          '')
        Description = 'hecloc50'
      end
      item
        ID = 0
        Text1.Strings = (
          'select distinct '
          'bib.identobj,'
          
            'bib.identobjtoc,bib.typeexperimentation,bib.typeessai,bib.lieues' +
            'sai,'
          'bib.dateimplantation,bib.datesemis,bib.daterecolte,bib.idauteur,'
          'toc.sendnotification,toc.idgestionnaire,toc.adressenotification,'
          'log.idauteur as idauteurlog,log.uuid_source,log.datenotification'
          'from heclog_notification log'
          'inner join hecbib50 bib on bib.uuidrecord=log.uuid_source'
          'inner join hectoc50 toc on toc.identobj=bib.identobjtoc'
          'where'
          'log.datenotification<'#39'02/02/1900'#39
          'and log.tablename='#39'HECBIB50'#39
          'and bib.identobjtoc is not null'
          'and toc.sendnotification ='#39'T'#39
          'and toc.adressenotification is not null '
          'and bib.idauteur=:idauteur'
          'order '
          'by bib.identobjtoc,bib.identobj, log.datemodification')
        Text2.Strings = (
          'select distinct '
          'bib.identobj,'
          
            'bib.identobjtoc,bib.typeexperimentation,bib.typeessai,bib.lieues' +
            'sai,'
          'bib.dateimplantation,bib.datesemis,bib.daterecolte,bib.idauteur,'
          'toc.sendnotification,toc.idgestionnaire,toc.adressenotification,'
          'log.idauteur as idauteurlog,log.uuid_source,log.datenotification'
          'from heclog_notification log'
          'inner join hecbib50 bib on bib.uuidrecord=log.uuid_source'
          'inner join hectoc50 toc on toc.identobj=bib.identobjtoc'
          'where'
          'log.datenotification<'#39'02/02/1900'#39
          'and log.tablename='#39'HECBIB50'#39
          'and bib.identobjtoc is not null'
          'and toc.sendnotification ='#39'T'#39
          'and toc.adressenotification is not null '
          '--and bib.idauteur=:idauteur'
          'order '
          'by bib.identobjtoc,bib.identobj, log.datemodification')
        Description = 'hecbib50'
      end
      item
        ID = 0
        Description = 'hecpar50'
      end>
    Left = 776
    Top = 240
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
