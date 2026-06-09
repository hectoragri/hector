object MADTOB: TMADTOB
  OldCreateOrder = False
  OnDestroy = DataModuleDestroy
  Height = 515
  Width = 659
  object SLOTBIB: TDataSource
    DataSet = LOTBIB
    Left = 256
    Top = 16
  end
  object SEM: TCtnHECSEM50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setSEM
    CtnList = LPRO
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _06_IdEchantillon = 0
    _11_IdTypeEnrobage = 0
    _12_IdProcedeEnrobage = 0
    _13_IdEnrobeur = 0
    _14_IdProcedeActivation = 0
    _15_IdCouleur = 0
    PrepareDictionary = True
    CtnMasterSource = LOT
    CtnMasterFields = 'IDENTOBJ;IDOBJ:IdObjLoc;'
    Left = 248
    Top = 72
  end
  object LOT: TCtnHECLOT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = lLot
    ReadWrite = True
    OnAfterLoad = LOTAfterLoad
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _06_DELEGATION = 0
    _07_NOTICKET = 0
    PrepareDictionary = True
    CtnMasterSource = MLot
    CtnMasterFields = 'IDENTOBJ;'
    Left = 120
    Top = 88
  end
  object setLOT: TCtnDataSet
    CtnObject = LOT
    Active = True
    AfterInsert = setLOTAfterInsert
    AfterScroll = setLOTAfterScroll
    Left = 152
    Top = 88
    object setLOTANNEE: TStringField
      DisplayLabel = 'Ann'#233'e'
      DisplayWidth = 6
      FieldName = 'ANNEE'
      Size = 4
    end
    object setLOTNumeroLot: TStringField
      DisplayLabel = 'Num'#233'ro du Lot'
      DisplayWidth = 10
      FieldName = 'NumeroLot'
      Size = 30
    end
    object setLOTLIEU: TStringField
      DisplayLabel = 'Lieu pr'#233'l'#233'vement'
      DisplayWidth = 30
      FieldName = 'LIEU'
      Size = 30
    end
    object setLOTDATEPRELEVEMENT: TDateField
      DisplayLabel = 'Date pr'#233'l'#233'vement'
      FieldName = 'DATEPRELEVEMENT'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object setLOTDELEGATION: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'D'#233'l'#233'gation'
      DisplayWidth = 30
      FieldName = 'DELEGATION'
    end
    object setLOTIDOBJ: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IDOBJ'
      Visible = False
    end
    object setLOTQUANTITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Quantite'
      DisplayWidth = 10
      FieldName = 'QUANTITE'
    end
    object setLOTREPRESENTATIVITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Representativit'#233
      DisplayWidth = 10
      FieldName = 'REPRESENTATIVITE'
    end
  end
  object SLOT: TDataSource
    DataSet = setLOT
    Left = 184
    Top = 88
  end
  object LPRO: TCtnObjectList
    CtnMaster = SEM
    CtnDetail = PRO
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 216
    Top = 88
  end
  object setSEM: TCtnDataSet
    CtnObject = SEM
    Active = True
    Left = 280
    Top = 72
  end
  object SSEM: TDataSource
    DataSet = setSEM
    Left = 312
    Top = 72
  end
  object PRO: TCtnHECPRO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setPRO
    CtnParentList = LPRO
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
    CtnMasterSource = SEM
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj:IdTraitement;'
    Left = 248
    Top = 120
  end
  object setPRO: TCtnDataSet
    CtnObject = PRO
    Active = True
    Left = 280
    Top = 120
  end
  object SPRO: TDataSource
    DataSet = setPRO
    Left = 312
    Top = 120
  end
  object SBLOTS: TDataSource
    DataSet = BLOTS
    Left = 56
    Top = 16
  end
  object SBTOB: TDataSource
    DataSet = BTOB
    Left = 56
    Top = 184
  end
  object TOB: TCtnHECTOB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOB
    CtnList = LVEN
    ReadWrite = True
    OnAfterLoad = TOBAfterLoad
    _01_IdRecord = 0
    _02_IdTypeObjet = 0
    _06_IdObtenteur = 0
    _07_IdDistributeur = 0
    _08_IdSpecification = 0
    _09_IdPloidie = 0
    _16_IdElement = 0
    _17_Internet = False
    _20_VisibleDictionnaire = False
    PrepareDictionary = True
    CtnMasterFields = 'IDENTOBJ;'
    Left = 144
    Top = 212
  end
  object SetTOB: TCtnDataSet
    CtnObject = TOB
    Active = True
    Left = 172
    Top = 212
    object SetTOBIdentObj: TStringField
      DisplayLabel = 'Code de la vari'#233't'#233
      DisplayWidth = 30
      FieldName = 'IdentObj'
      ReadOnly = True
      EditMask = '00>LL0000;0;'
      Size = 0
    end
    object SetTOBIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetTOBIdTypeObjet: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdTypeObjet'
      Visible = False
    end
    object SetTOBDateCreation: TDateField
      DisplayLabel = 'Date cr'#233'ation'
      DisplayWidth = 15
      FieldName = 'DateCreation'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object SetTOBNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Required = True
      Size = 30
    end
    object SetTOBNomProvisoire: TStringField
      DisplayLabel = 'Nom provisoire'
      DisplayWidth = 30
      FieldName = 'NomProvisoire'
      Size = 30
    end
    object SetTOBIdObtenteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Obtenteur'
      DisplayWidth = 30
      FieldName = 'IdObtenteur'
    end
    object SetTOBIdDistributeur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Distributeur'
      DisplayWidth = 30
      FieldName = 'IdDistributeur'
    end
    object SetTOBIdSpecification: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Sp'#233'cification CTPS'
      DisplayWidth = 30
      FieldName = 'IdSpecification'
    end
    object SetTOBIdPloidie: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Plo'#239'die'
      DisplayWidth = 15
      FieldName = 'IdPloidie'
    end
    object SetTOBAnneeInscription: TDateField
      DisplayLabel = 'Ann'#233'e Inscription'
      DisplayWidth = 5
      FieldName = 'AnneeInscription'
      DisplayFormat = 'yyyy'
    end
    object SetTOBReInscription: TDateField
      DisplayLabel = 'Ann'#233'e R'#233'inscription'
      DisplayWidth = 5
      FieldName = 'ReInscription'
      DisplayFormat = 'yyyy'
    end
    object SetTOBAnneeResiliation: TDateField
      DisplayLabel = 'Derni'#233're commercialisation'
      DisplayWidth = 5
      FieldName = 'AnneeResiliation'
      DisplayFormat = 'yyyy'
    end
    object SetTOBCodeGEVES: TStringField
      DisplayLabel = 'Code GEVES'
      DisplayWidth = 10
      FieldName = 'CodeGEVES'
      EditMask = '00000000'
      Size = 8
    end
    object SetTOBCodeGNIS: TStringField
      DisplayLabel = 'Code GNIS'
      DisplayWidth = 10
      FieldName = 'CodeGNIS'
      Size = 8
    end
    object SetTOBDescription: TStringField
      DisplayWidth = 30
      FieldName = 'Description'
      Size = 30
    end
    object SetTOBInternet: TBooleanField
      DisplayLabel = 'Publi'#233' sur internet'
      FieldName = 'Internet'
      DisplayValues = 'Oui;Non'
    end
    object SetTOBIdElement: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Libell'#233' de la vari'#233't'#233
      FieldName = 'IdElement'
      ReadOnly = True
    end
    object SetTOBVisibleDictionnaire: TBooleanField
      DisplayLabel = 'Visible dans les listes d'#233'roulantes'
      FieldName = 'VisibleDictionnaire'
      DisplayValues = 'Oui;Non'
    end
  end
  object STOB: TDataSource
    DataSet = SetTOB
    Left = 208
    Top = 212
  end
  object LVEN: TCtnObjectList
    CtnMaster = TOB
    CtnDetail = VEN
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 104
    Top = 232
  end
  object VEN: TCtnHECVEN50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LVEN
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDORDRE = 0
    _03_IDRECORD = 0
    _04_IDCAMPAGNE = 0
    _05_IDLISTEITB = 0
    _08_Ordretirage = 0
    PrepareDictionary = False
    CtnMasterSource = TOB
    CtnMasterFields = 'IdentObj;'
    Left = 140
    Top = 264
  end
  object setVEN: TCtnDataSet
    CtnObject = VEN
    Active = True
    Left = 176
    Top = 264
  end
  object SVEN: TDataSource
    DataSet = setVEN
    Left = 208
    Top = 264
  end
  object SBTOB_PUB: TDataSource
    DataSet = BTOB_PUB
    Left = 88
    Top = 328
  end
  object TOB_PUB: TCtnHECTOB_PUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setTOB_PUB
    ReadWrite = True
    OnAfterLoad = TOB_PUBAfterLoad
    _00_IDPUBLICATION = 0
    _01_IDRECORD = 0
    _02_IDAUTEUR = 0
    _07_LONGUEURMODULE = 0
    _08_LARGEURMODULE = 0
    _09_TAILLERADAR = 0
    _10_PUBLIC = False
    _11_IDCAMPAGNE = 0
    _13_FONTLIBELLEAXE.Charset = DEFAULT_CHARSET
    _13_FONTLIBELLEAXE.Color = clWindowText
    _13_FONTLIBELLEAXE.Height = -11
    _13_FONTLIBELLEAXE.Name = 'MS Sans Serif'
    _13_FONTLIBELLEAXE.Style = []
    _14_FONTVALEUR.Charset = DEFAULT_CHARSET
    _14_FONTVALEUR.Color = clWindowText
    _14_FONTVALEUR.Height = -11
    _14_FONTVALEUR.Name = 'MS Sans Serif'
    _14_FONTVALEUR.Style = []
    _15_TAILLEAXEX = 0
    _16_TAILLEAXEY = 0
    _17_MARGEAXERADAR = 0
    _18_DrawRadar = False
    PrepareDictionary = False
    Left = 168
    Top = 328
  end
  object setTOB_PUB: TCtnDataSet
    CtnObject = TOB_PUB
    Active = True
    Left = 216
    Top = 328
  end
  object STOB_PUB: TDataSource
    DataSet = setTOB_PUB
    Left = 256
    Top = 328
  end
  object LTOB_DON: TCtnObjectList
    CtnMaster = MTOB_DON
    CtnDetail = TOB_DON
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 304
    Top = 168
  end
  object MTOB_DON: TMasterCtnHECTOB_DONPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOBGROUPE
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;'
    CtnList = LTOB_DON
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    Left = 336
    Top = 150
  end
  object TOB_DON: TCtnHECTOB_DONPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOB_DON
    CtnParentList = LTOB_DON
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDOBJ = 0
    _03_IDRECORD = 0
    _04_IDORDRE = 0
    _05_IDRUBRIQUEPUBLICATION = 0
    _06_IDTYPEDONNEE = 0
    _17_IDTYPEMODULE = 0
    _21_AFFICHETEMOIN = False
    _24_AFFICHEVALEUR = False
    _27_RADAR = False
    PrepareDictionary = False
    CtnMasterSource = MTOB_DON
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;'
    Left = 336
    Top = 182
  end
  object MTOB_VAR: TMasterCtnHECTOB_VARPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOB_PUB
    CtnMasterFields = 'IDPUBLICATION;'
    CtnList = LTOB_VAR
    ReadWrite = True
    _00_IDPUBLICATION = 0
    Left = 424
    Top = 230
  end
  object TOB_VAR: TCtnHECTOB_VARPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOB_VAR
    CtnParentList = LTOB_VAR
    CtnList = LTOB_GRA
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _02_IDRECORD = 0
    _07_IDELEMENT = 0
    _08_ORDRETIRAGE = 0
    _10_Public = False
    PrepareDictionary = False
    CtnMasterSource = MTOB_VAR
    CtnMasterFields = 'IDPUBLICATION;'
    Left = 424
    Top = 278
  end
  object LTOB_VAR: TCtnObjectList
    CtnMaster = MTOB_VAR
    CtnDetail = TOB_VAR
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 360
    Top = 256
  end
  object SetTOB_DON: TCtnDataSet
    CtnObject = TOB_DON
    Active = True
    Left = 376
    Top = 184
  end
  object SetTOB_VAR: TCtnDataSet
    CtnObject = TOB_VAR
    Active = True
    BeforeScroll = SetTOB_VARBeforeScroll
    AfterScroll = SetTOB_VARAfterScroll
    Left = 472
    Top = 280
  end
  object STOB_DON: TDataSource
    DataSet = SetTOB_DON
    Left = 416
    Top = 184
  end
  object STOB_VAR: TDataSource
    DataSet = SetTOB_VAR
    Left = 528
    Top = 280
  end
  object LTOB_VAL: TCtnObjectList
    CtnMaster = MTOB_VAL
    CtnDetail = TOB_VAL
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 304
    Top = 384
  end
  object MTOB_VAL: TMasterCtnHECTOB_VALPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOB_DON
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;IDOBJ;'
    CtnList = LTOB_VAL
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDOBJDON = 0
    Left = 352
    Top = 360
  end
  object TOB_VAL: TCtnHECTOB_VALPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOB_VAL
    CtnParentList = LTOB_VAL
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDOBJDON = 0
    _03_IDELEMENTVAR = 0
    _04_IDRECORD = 0
    _07_IDTYPEIMAGE = 0
    _10_TAILLEIMAGE = 0
    PrepareDictionary = False
    CtnMasterSource = MTOB_VAL
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;IDOBJDON;'
    Left = 336
    Top = 408
  end
  object SetTOB_VAL: TCtnDataSet
    CtnObject = TOB_VAL
    Active = True
    Left = 376
    Top = 408
  end
  object STOB_VAL: TDataSource
    DataSet = SetTOB_VAL
    Left = 416
    Top = 408
  end
  object MTOBGROUPE: TMasterCtnHECTOBGROUPEPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOB_PUB
    CtnMasterFields = 'IDPUBLICATION;'
    CtnList = LTOB_GROUPE
    ReadWrite = True
    _00_IDPUBLICATION = 0
    Left = 176
    Top = 376
  end
  object TOBGROUPE: TCtnHECTOBGROUPEPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOBGROUPE
    CtnParentList = LTOB_GROUPE
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDRECORD = 0
    _10_PUBLIC = False
    _18_COULEUR = clBlack
    _19_COULEURFOND = clBlack
    _20_COULEURSUPERPOSITION = clBlack
    _21_AFFICHETEMOIN = False
    _22_COULEURTEMOIN = clBlack
    _23_AFFICHEVALEUR = False
    _24_AFFICHEVALEUR = False
    _26_NBDECIMALETEXTE = 0
    _28_COULEURAXERADAR = clBlack
    _29_GRADUATIONAXERADAR = 0
    _30_FONTVALEUR.Charset = DEFAULT_CHARSET
    _30_FONTVALEUR.Color = clWindowText
    _30_FONTVALEUR.Height = -11
    _30_FONTVALEUR.Name = 'MS Sans Serif'
    _30_FONTVALEUR.Style = []
    PrepareDictionary = False
    CtnMasterSource = MTOBGROUPE
    CtnMasterFields = 'IDPUBLICATION;'
    Left = 176
    Top = 424
  end
  object LTOB_GROUPE: TCtnObjectList
    CtnMaster = MTOBGROUPE
    CtnDetail = TOBGROUPE
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 112
    Top = 400
  end
  object SetTOBGROUPE: TCtnDataSet
    CtnObject = TOBGROUPE
    Active = True
    Left = 216
    Top = 424
  end
  object STOBGROUPE: TDataSource
    DataSet = SetTOBGROUPE
    Left = 256
    Top = 424
  end
  object LTOB_GRA: TCtnObjectList
    CtnMaster = TOB_VAR
    CtnDetail = TOB_GRA
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 408
    Top = 328
  end
  object TOB_GRA: TCtnHECTOB_GRAPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOB_GRA
    CtnParentList = LTOB_GRA
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _02_IDGROUPEDONNEE = 0
    _03_IDRECORD = 0
    _04_IDTYPEGRAPHIQUE = 0
    _06_TAILLEIMAGE = 0
    _10_IDRecordDonX = 0
    _11_IDRecordDonY = 0
    _12_InverseX = False
    _13_InverseY = False
    _14_IDRecordGroupeDon = 0
    _20_CouleurFond = 0
    _21_CouleurMarge = 0
    _22_Public = False
    PrepareDictionary = True
    CtnMasterSource = TOB_VAR
    CtnMasterFields = 'IDPUBLICATION;IDVARIETE;'
    Left = 464
    Top = 352
  end
  object SetTOB_GRA: TCtnDataSet
    CtnObject = TOB_GRA
    Active = True
    AfterScroll = SetTOB_GRAAfterScroll
    Left = 520
    Top = 352
  end
  object STOB_GRA: TDataSource
    DataSet = SetTOB_GRA
    Left = 520
    Top = 400
  end
  object LOTBIB: TpFIBDataSet
    SelectSQL.Strings = (
      
        'SELECT H1.IDENTOBJ,H1.ANNEE,H1.CODEPROTOCOLE, H1.CODEIMPLANTATIO' +
        'N, '
      ' H1.CODEREGION, H1.LIEUESSAI, H1.DATESEMIS, H1.DATERECOLTE'
      'FROM HECNIV50 H, HECBIB50 H1'
      'WHERE'
      '(H1.IDENTOBJ = H.IDENTOBJ) and'
      'h.codenfacteur=:codenfacteur and'
      '(H.idEchantillon=:idobj) and (h.idEchantillon<>0)'
      
        'ORDER BY H1.ANNEE, H1.CODEPROTOCOLE, H1.CODEREGION, H1.CODEIMPLA' +
        'NTATION')
    DataSource = SLOT
    Left = 208
    Top = 16
    object LOTBIBIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object LOTBIBCODEPROTOCOLE: TFIBStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      Transliterate = False
      EmptyStrToNull = True
    end
    object LOTBIBCODEIMPLANTATION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object LOTBIBCODEREGION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object LOTBIBLIEUESSAI: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object LOTBIBDATESEMIS: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object LOTBIBDATERECOLTE: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
    object LOTBIBANNEE: TStringField
      FieldName = 'ANNEE'
    end
  end
  object BLOTS: TpFIBDataSet
    UpdateSQL.Strings = (
      'update heclot50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJ = :IDOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  ANNEE = :ANNEE,'
      '  LIEU = :LIEU,'
      '  DATEPRELEVEMENT = :DATEPRELEVEMENT,'
      '  DELEGATION = :DELEGATION'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJ = :OLD_IDOBJ')
    DeleteSQL.Strings = (
      'delete from heclot50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJ = :OLD_IDOBJ')
    InsertSQL.Strings = (
      'insert into heclot50'
      
        '  (IDENTOBJ, IDOBJ, IDRECORD, ANNEE, LIEU, DATEPRELEVEMENT, DELE' +
        'GATION)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJ, :IDRECORD, :ANNEE, :LIEU, :DATEPRELEVEMENT' +
        ', :DELEGATION)')
    SelectSQL.Strings = (
      'SELECT '
      ' lot.identobj,'
      ' lot.idobj,'
      ' lot.idrecord,'
      ' lot.ANNEE,'
      ' lot.LIEU,'
      ' lot.DATEPRELEVEMENT,'
      ' lot.DELEGATION,'
      ' Hecsem50.NOM,'
      ' hecsem50.NUMEROLOT,'
      ' lot.noticket,'
      ' lot.QUANTITE,'
      ' lot.REPRESENTATIVITE,'
      ' Hecsem50.IDOBJLOC,'
      ' Hecsem50.CODEVARIETE,'
      ' Hecsem50.IDECHANTILLON,'
      ' Hecsem50.CALIBREMINI,'
      ' Hecsem50.CALIBREMAXI,'
      ' Hecsem50.SPHERICITE,'
      ' Hecsem50.IDTYPEENROBAGE,'
      ' Hecsem50.IDPROCEDEENROBAGE,'
      ' Hecsem50.IDENROBEUR,'
      ' Hecsem50.IDPROCEDEACTIVATION,'
      ' Hecsem50.IDCOULEUR'
      'FROM HECLOT50 lot'
      '   INNER JOIN HECSEM50 Hecsem50'
      '   ON  (lot.IDENTOBJ = Hecsem50.IDENTOBJ)  '
      '   AND  (lot.IDOBJ = Hecsem50.IDOBJLOC)  '
      'where lot.identobj=:identobj'
      'order by annee desc')
    AfterScroll = BLOTSAfterScroll
    OnCalcFields = BLOTSCalcFields
    DataSource = SBTOB
    Left = 16
    Top = 16
    object BLOTSIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BLOTSANNEE: TFIBStringField
      DisplayWidth = 4
      FieldName = 'ANNEE'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
    object BLOTSLIEU: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEU'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BLOTSDATEPRELEVEMENT: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATEPRELEVEMENT'
    end
    object BLOTSDELEGATION: TIntegerField
      DisplayWidth = 10
      FieldName = 'DELEGATION'
    end
    object BLOTSNOM: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BLOTSNUMEROLOT: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NUMEROLOT'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BLOTSIDOBJ: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJ'
    end
    object BLOTSNOTICKET: TIntegerField
      DisplayWidth = 10
      FieldName = 'NOTICKET'
    end
    object BLOTSIDRECORD: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDRECORD'
    end
    object BLOTSStrDelegation: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'StrDelegation'
      Size = 30
      Calculated = True
    end
    object BLOTSQUANTITE: TFloatField
      FieldName = 'QUANTITE'
    end
    object BLOTSREPRESENTATIVITE: TFloatField
      FieldName = 'REPRESENTATIVITE'
    end
    object BLOTSIDOBJLOC: TIntegerField
      FieldName = 'IDOBJLOC'
    end
    object BLOTSCODEVARIETE: TStringField
      FieldName = 'CODEVARIETE'
    end
    object BLOTSIDECHANTILLON: TIntegerField
      FieldName = 'IDECHANTILLON'
    end
    object BLOTSCALIBREMINI: TFloatField
      FieldName = 'CALIBREMINI'
    end
    object BLOTSCALIBREMAXI: TFloatField
      FieldName = 'CALIBREMAXI'
    end
    object BLOTSSPHERICITE: TFloatField
      FieldName = 'SPHERICITE'
    end
    object BLOTSIDTYPEENROBAGE: TIntegerField
      FieldName = 'IDTYPEENROBAGE'
    end
    object BLOTSIDPROCEDEENROBAGE: TIntegerField
      FieldName = 'IDPROCEDEENROBAGE'
    end
    object BLOTSIDENROBEUR: TIntegerField
      FieldName = 'IDENROBEUR'
    end
    object BLOTSIDPROCEDEACTIVATION: TIntegerField
      FieldName = 'IDPROCEDEACTIVATION'
    end
    object BLOTSIDCOULEUR: TIntegerField
      FieldName = 'IDCOULEUR'
    end
  end
  object BTOB: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hectob50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  IDTYPEOBJET = :IDTYPEOBJET,'
      '  DATECREATION = :DATECREATION,'
      '  NOM = :NOM,'
      '  NOMPROVISOIRE = :NOMPROVISOIRE,'
      '  IDOBTENTEUR = :IDOBTENTEUR,'
      '  IDDISTRIBUTEUR = :IDDISTRIBUTEUR,'
      '  IDSPECIFICATION = :IDSPECIFICATION,'
      '  IDPLOIDIE = :IDPLOIDIE,'
      '  DESCRIPTION = :DESCRIPTION,'
      '  ANNEEINSCRIPTION = :ANNEEINSCRIPTION,'
      '  REINSCRIPTION = :REINSCRIPTION,'
      '  CODEGEVES = :CODEGEVES,'
      '  CODEGNIS = :CODEGNIS'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hectob50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hectob50'
      '  (IDENTOBJ, IDRECORD, IDTYPEOBJET, DATECREATION, NOM, '
      'NOMPROVISOIRE, IDOBTENTEUR, '
      '   IDDISTRIBUTEUR, IDSPECIFICATION, IDPLOIDIE, DESCRIPTION, '
      'ANNEEINSCRIPTION, '
      '   REINSCRIPTION, CODEGEVES, CODEGNIS)'
      'values'
      '  (:IDENTOBJ, :IDRECORD, :IDTYPEOBJET, :DATECREATION, :NOM, '
      ':NOMPROVISOIRE, '
      '   :IDOBTENTEUR, :IDDISTRIBUTEUR, :IDSPECIFICATION, :IDPLOIDIE, '
      ':DESCRIPTION, '
      '   :ANNEEINSCRIPTION, :REINSCRIPTION, :CODEGEVES, :CODEGNIS)'
      '')
    SelectSQL.Strings = (
      'select * from hectob50'
      'order by Nom')
    AfterScroll = BTOBAfterScroll
    BeforeOpen = BTOBBeforeOpen
    OnCalcFields = BTOBCalcFields
    Left = 24
    Top = 184
    object BTOBIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBNOM: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBIDOBTENTEUR: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBTENTEUR'
    end
    object BTOBANNEEINSCRIPTION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'ANNEEINSCRIPTION'
      DisplayFormat = 'yyyy'
    end
    object BTOBObtenteur: TStringField
      DisplayWidth = 30
      FieldKind = fkCalculated
      FieldName = 'Obtenteur'
      Size = 30
      Calculated = True
    end
    object BTOBIDRECORD: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDRECORD'
    end
    object BTOBIDTYPEOBJET: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDTYPEOBJET'
    end
    object BTOBDATECREATION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATECREATION'
    end
    object BTOBNOMPROVISOIRE: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOMPROVISOIRE'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBIDDISTRIBUTEUR: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDDISTRIBUTEUR'
    end
    object BTOBIDSPECIFICATION: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDSPECIFICATION'
    end
    object BTOBIDPLOIDIE: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDPLOIDIE'
    end
    object BTOBDESCRIPTION: TFIBStringField
      DisplayWidth = 30
      FieldName = 'DESCRIPTION'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBREINSCRIPTION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'REINSCRIPTION'
    end
    object BTOBCODEGEVES: TFIBStringField
      DisplayWidth = 8
      FieldName = 'CODEGEVES'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBCODEGNIS: TFIBStringField
      DisplayWidth = 8
      FieldName = 'CODEGNIS'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object BTOBIDELEMENT: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDELEMENT'
    end
  end
  object BTOB_PUB: TpFIBDataSet
    UpdateSQL.Strings = (
      'update hectobpub'
      'set'
      '  IDAUTEUR = :IDAUTEUR,'
      '  DATECREATION = :DATECREATION,'
      '  NOM = :NOM,'
      '  DESCRIPTION = :DESCRIPTION,'
      '  LONGUEURMODULE = :LONGUEURMODULE,'
      '  LARGEURMODULE = :LARGEURMODULE'
      'where'
      '  IDPUBLICATION = :OLD_IDPUBLICATION'
      ''
      '')
    DeleteSQL.Strings = (
      'delete from hectobpub'
      'where'
      '  IDPUBLICATION = :OLD_IDPUBLICATION'
      '')
    InsertSQL.Strings = (
      'insert into hectobpub'
      '  (IDPUBLICATION, IDRECORD, IDAUTEUR, DATECREATION, NOM, '
      '   DESCRIPTION, LONGUEURMODULE,LARGEURMODULE)'
      'values'
      '  (:IDPUBLICATION, :IDRECORD, :IDAUTEUR, :DATECREATION, :NOM, '
      '   :DESCRIPTION, :LONGUEURMODULE,:LARGEURMODULE)')
    SelectSQL.Strings = (
      'select * from HECTOBPUB order by datecreation desc, nom desc')
    AfterScroll = BTOB_PUBAfterScroll
    Left = 24
    Top = 328
  end
  object pFIBDataSet1: TpFIBDataSet
    SelectSQL.Strings = (
      '--lots commercialises'
      'select distinct t.identobj,t.nom,'
      'l.annee,'
      's.numerolot,'
      'l.quantite'
      'from hecbib50 b'
      'left join hecniv50 n on n.identobj=b.identobj'
      'left join hectob50 t on n.codenfacteur=t.identobj'
      'left join heclot50 l on l.identobj=t.identobj'
      
        'left join hecsem50 s on s.identobj=l.identobj and s.idobjloc=l.i' +
        'dobj'
      
        'where b.annee='#39'2015'#39' and b.codeprotocole in ('#39'711'#39','#39'712'#39','#39'713'#39','#39 +
        '732'#39') and l.annee=b.annee'
      'order by b.codeprotocole ,t.nom')
    DataSource = SBLOTS
    Left = 520
    Top = 24
    object FIBStringField1: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField2: TFIBStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField3: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField4: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField5: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object DateTimeField1: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object DateTimeField2: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
  end
  object pFIBDataSet2: TpFIBDataSet
    SelectSQL.Strings = (
      '--requete lots experimentes'
      'select t.identobj as codevariete,t.nom,n.idechantillon,'
      's.numerolot,'
      'l.quantite,'
      'b.annee,b.identobj as codeessai,b.lieuessai'
      'from hecbib50 b'
      'left join hecniv50 n on n.identobj=b.identobj'
      'left join hectob50 t on n.codenfacteur=t.identobj'
      
        'left join heclot50 l on l.identobj=n.codenfacteur and l.idobj = ' +
        'n.idechantillon'
      
        'left join hecsem50 s on s.identobj=l.identobj and s.idobjloc=l.i' +
        'dobj'
      
        'where b.annee='#39'2015'#39' and b.codeprotocole in ('#39'711'#39','#39'712'#39','#39'713'#39','#39 +
        '732'#39')'
      'order by b.codeprotocole,t.nom , n.idechantillon')
    DataSource = SBLOTS
    Left = 520
    Top = 80
    object FIBStringField6: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField7: TFIBStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField8: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField9: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object FIBStringField10: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object DateTimeField3: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object DateTimeField4: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
  end
  object MLot: TMasterCtnHECLot
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnMasterSource = TOB
    CtnMasterFields = 'IdentObj;'
    CtnList = lLot
    ReadWrite = True
    Left = 120
    Top = 48
  end
  object lLot: TCtnObjectList
    CtnMaster = MLot
    CtnDetail = LOT
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 104
    Top = 72
  end
end
