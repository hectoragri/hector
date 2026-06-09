object MadREG: TMadREG
  OldCreateOrder = False
  Height = 420
  Width = 565
  object REG: TCtnHECREG50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetREG
    CtnList = LIDE
    ReadWrite = True
    OnAfterLoad = REGAfterLoad
    _02_CleAnnee = 0
    _06_VerifieDonnee = False
    _07_VerifieNiveau = False
    _08_UtiliseCodeNiveau = False
    _11_GenereDonneeReg = False
    _13_IdAuteur = 0
    _15_Synthese = False
    _17_GestionTemoinAuto = False
    _18_GestionTemoinAjout = False
    _20_IdTypeAnalyse = 0
    _22_IdTypeAcces = 0
    _24_IdTypeEdition = 0
    _25_ForceRecalcul = False
    _30_AnalyseStatistique = False
    _36_Ponderation = False
    _38_Stockage = False
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    Left = 44
    Top = 60
  end
  object IDE: TCtnHECIDE50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CreateCtnLink = True
    CtnDataSet = SetIDE
    CtnParentList = LIDE
    ReadWrite = True
    _02_IdObj = 0
    _04_IdRecord = 0
    _06_IdOrdre = 0
    _08_Regroupe = False
    PrepareDictionary = True
    CtnMasterSource = REG
    CtnMasterFields = 'IdentObj;'
    Left = 44
    Top = 104
  end
  object SetREG: TCtnDataSet
    CtnObject = REG
    Active = True
    Left = 72
    Top = 60
  end
  object SREG: TDataSource
    DataSet = SetREG
    Left = 100
    Top = 60
  end
  object LIDE: TCtnObjectList
    CtnMaster = REG
    CtnDetail = IDE
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 16
    Top = 80
  end
  object SetIDE: TCtnDataSet
    CtnObject = IDE
    Active = True
    AfterScroll = SetIDEAfterScroll
    Left = 72
    Top = 104
  end
  object SIDE: TDataSource
    DataSet = SetIDE
    Left = 100
    Top = 104
  end
  object BREG: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecreg50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  CLEANNEE = :CLEANNEE,'
      '  ANNEE = :ANNEE,'
      '  TYPEREGROUP = :TYPEREGROUP,'
      '  DATEREALISATION = :DATEREALISATION,'
      '  VERIFIEDONNEE = :VERIFIEDONNEE,'
      '  VERIFIENIVEAU = :VERIFIENIVEAU,'
      '  UTILISECODENIVEAU = :UTILISECODENIVEAU,'
      '  IDPROTOCOLE = :IDPROTOCOLE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecreg50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecreg50'
      
        '  (IDENTOBJ, IDRECORD, CLEANNEE, ANNEE, TYPEREGROUP, DATEREALISA' +
        'TION, VERIFIEDONNEE, '
      '   VERIFIENIVEAU, UTILISECODENIVEAU, IDPROTOCOLE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :CLEANNEE, :ANNEE, :TYPEREGROUP, :DATER' +
        'EALISATION, '
      
        '   :VERIFIEDONNEE, :VERIFIENIVEAU, :UTILISECODENIVEAU, :IDPROTOC' +
        'OLE)'
      '')
    SelectSQL.Strings = (
      'select * from hecreg50 '
      
        'order by Annee desc,identobjtoc asc,Daterealisation desc,IdentOb' +
        'j desc'
      '')
    AfterScroll = BREGAfterScroll
    BeforeOpen = BREGBeforeOpen
    Left = 16
    Top = 8
  end
  object SBREG: TDataSource
    DataSet = BREG
    Left = 56
    Top = 8
  end
  object SBREGSYN: TDataSource
    DataSet = BREGSYN
    Left = 56
    Top = 216
  end
  object BREGSYN: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecreg50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  CLEANNEE = :CLEANNEE,'
      '  ANNEE = :ANNEE,'
      '  TYPEREGROUP = :TYPEREGROUP,'
      '  DATEREALISATION = :DATEREALISATION,'
      '  VERIFIEDONNEE = :VERIFIEDONNEE,'
      '  VERIFIENIVEAU = :VERIFIENIVEAU,'
      '  UTILISECODENIVEAU = :UTILISECODENIVEAU,'
      '  IDPROTOCOLE = :IDPROTOCOLE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecregsyn'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecregsyn'
      '  (IDENTOBJ, IDRECORD, CLEANNEE, ANNEE,  DATEREALISATION)'
      'values'
      '  (:IDENTOBJ, :IDRECORD, :CLEANNEE, :ANNEE, :DATEREALISATION)'
      '')
    SelectSQL.Strings = (
      'select * from hecregsyn order by Annee desc,IdentObj desc'
      '')
    AfterScroll = BREGSYNAfterScroll
    Left = 16
    Top = 216
  end
  object REGSYN: TCtnHECREGSYN
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setREGSYN
    CtnList = LSYN
    ReadWrite = True
    OnAfterLoad = REGSYNAfterLoad
    _02_CleAnnee = 0
    _13_IdAuteur = 0
    PrepareDictionary = True
    Left = 176
    Top = 144
  end
  object REGSYNDET: TCtnHECREGSYNDET
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setREGSYNDET
    CtnParentList = LSYN
    ReadWrite = True
    _01_IdObj = 0
    PrepareDictionary = True
    CtnMasterSource = REGSYN
    CtnMasterFields = 'IdentObj;'
    Left = 176
    Top = 200
  end
  object LSYN: TCtnObjectList
    CtnMaster = REGSYN
    CtnDetail = REGSYNDET
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 136
    Top = 168
  end
  object setREGSYN: TCtnDataSet
    CtnObject = REGSYN
    Active = True
    Left = 240
    Top = 144
  end
  object setREGSYNDET: TCtnDataSet
    CtnObject = REGSYNDET
    Active = True
    Left = 240
    Top = 200
    object setREGSYNDETIdentObjReg: TStringField
      DisplayLabel = 'Regroupement'
      FieldName = 'IdentObjReg'
      Size = 8
    end
    object setREGSYNDETAnnee: TStringField
      DisplayLabel = 'Ann'#233'e'
      FieldName = 'Annee'
      Size = 4
    end
    object setREGSYNDETTypeRegroup: TStringField
      DisplayLabel = 'Type de regroupement'
      FieldName = 'TypeRegroup'
      Size = 100
    end
    object setREGSYNDETIdentObjEqu: TStringField
      DisplayLabel = 'Fusionne le regroupement avec'
      FieldName = 'IdentObjEqu'
      Size = 80
    end
  end
  object SREGSYN: TDataSource
    DataSet = setREGSYN
    Left = 288
    Top = 144
  end
  object SREGSYNDET: TDataSource
    DataSet = setREGSYNDET
    Left = 296
    Top = 200
  end
  object XMLDocument1: TXMLDocument
    Left = 272
    Top = 24
    DOMVendorDesc = 'MSXML'
  end
  object REGSYNDETINFO: TCtnHECREG50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    OnAfterLoad = REGAfterLoad
    _02_CleAnnee = 0
    _06_VerifieDonnee = False
    _07_VerifieNiveau = False
    _08_UtiliseCodeNiveau = False
    _11_GenereDonneeReg = False
    _13_IdAuteur = 0
    _15_Synthese = False
    _17_GestionTemoinAuto = False
    _18_GestionTemoinAjout = False
    _20_IdTypeAnalyse = 0
    _22_IdTypeAcces = 0
    _24_IdTypeEdition = 0
    _25_ForceRecalcul = False
    _30_AnalyseStatistique = False
    _36_Ponderation = False
    _38_Stockage = False
    PrepareDictionary = True
    CtnMasterSource = REGSYNDET
    CtnMasterFields = 'IdentObjReg:IdentObj;'
    Left = 172
    Top = 244
  end
  object BREGINFO: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecreg50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  CLEANNEE = :CLEANNEE,'
      '  ANNEE = :ANNEE,'
      '  TYPEREGROUP = :TYPEREGROUP,'
      '  DATEREALISATION = :DATEREALISATION,'
      '  VERIFIEDONNEE = :VERIFIEDONNEE,'
      '  VERIFIENIVEAU = :VERIFIENIVEAU,'
      '  UTILISECODENIVEAU = :UTILISECODENIVEAU,'
      '  IDPROTOCOLE = :IDPROTOCOLE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from hecreg50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecreg50'
      
        '  (IDENTOBJ, IDRECORD, CLEANNEE, ANNEE, TYPEREGROUP, DATEREALISA' +
        'TION, VERIFIEDONNEE, '
      '   VERIFIENIVEAU, UTILISECODENIVEAU, IDPROTOCOLE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :CLEANNEE, :ANNEE, :TYPEREGROUP, :DATER' +
        'EALISATION, '
      
        '   :VERIFIEDONNEE, :VERIFIENIVEAU, :UTILISECODENIVEAU, :IDPROTOC' +
        'OLE)'
      '')
    SelectSQL.Strings = (
      
        'select * from hecreg50 where synthese='#39'T'#39' order by Annee desc,Id' +
        'entObj desc'
      '')
    AfterScroll = BREGAfterScroll
    BeforeOpen = BREGBeforeOpen
    OnCalcFields = BREGINFOCalcFields
    Left = 128
    Top = 8
    object BREGINFOidentobj: TStringField
      FieldName = 'identobj'
    end
    object BREGINFOannee: TStringField
      FieldName = 'annee'
    end
    object BREGINFOcommentaire: TStringField
      FieldKind = fkCalculated
      FieldName = 'commentaireReg'
      Size = 100
      Calculated = True
    end
    object BREGINFOtyperegroup: TStringField
      FieldName = 'typeregroup'
    end
    object BREGINFOcommentaire2: TMemoField
      FieldName = 'commentaire'
      BlobType = ftMemo
    end
  end
  object DNIV_MOY: TDataSource
    DataSet = QNIV_MOY
    Left = 112
    Top = 328
  end
  object QNIV_MOY: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT DISTINCT niv.IDENTOBJ,moy.idobjliste, '
      'niv.IDOBJFACTEUR, niv.IDOBJNIVEAU,niv.nom,'
      ' tys.DECIMALE,'
      'moy.VALEUR, moy.VALEURTEMOIN'
      'FROM HECNIV50 niv'
      '   INNER JOIN HECTYS50 tys'
      '   ON  (tys.IDENTOBJ = niv.IDENTOBJ)'
      '   INNER JOIN HECSYN50 syn'
      '   ON  (syn.IDENTOBJ = niv.IDENTOBJ)'
      '   AND (syn.IDOBJLISTE = tys.CLEFICHIER)'
      '   INNER JOIN HECMOY50 moy'
      '   ON  (moy.IDENTOBJ = niv.IDENTOBJ)'
      '   AND (moy.IDOBJLISTE = syn.IDOBJLISTE)'
      '   AND (moy.IDOBJFACTEUR = syn.IDOBJFACTEUR)'
      '   AND (moy.IDOBJNIVEAU = niv.IDOBJNIVEAU)'
      '   INNER JOIN HECBIB50 bib'
      '   ON  (bib.IDENTOBJ = niv.IDENTOBJ)'
      'WHERE'
      '(tys.identobj =:identobj)'
      ' AND (tys.clefichier =:idclefichier))'
      'ORDER BY moy.idobjliste, niv.idobjfacteur,niv.idobjniveau')
    OnCalcFields = QNIV_MOYCalcFields
    Left = 16
    Top = 328
    object QNIV_MOYIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object QNIV_MOYIDOBJFACTEUR: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJFACTEUR'
    end
    object QNIV_MOYIDOBJNIVEAU: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJNIVEAU'
    end
    object QNIV_MOYNOM: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object QNIV_MOYVALEUR: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEUR'
    end
    object QNIV_MOYVALEURTEMOIN: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEURTEMOIN'
    end
    object QNIV_MOYAfficheValeurTem: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'AfficheValeurTem'
      Size = 10
      Calculated = True
    end
    object QNIV_MOYAfficheValeur: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'AfficheValeur'
      Size = 10
      Calculated = True
    end
    object QNIV_MOYdecimale: TIntegerField
      FieldName = 'decimale'
    end
  end
  object SYN: TCtnHECSYN50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setSYN
    ReadWrite = True
    _01_IdObjListe = 0
    _02_IdObjFacteur = 0
    _03_IdRecord = 0
    _08_Ddlre = 0
    PrepareDictionary = True
    Left = 208
    Top = 336
  end
  object dSYN: TDataSource
    DataSet = setSYN
    Left = 288
    Top = 336
  end
  object setSYN: TCtnDataSet
    CtnObject = SYN
    Active = True
    Left = 248
    Top = 336
  end
  object bExtractionDonnees: TpFIBDataSet
    SelectSQL.Strings = (
      
        'select ide.identobj,ide.idobjessai,ide.annee,ide.regroupe,ide.re' +
        'putile,ide.idordre,'
      'tys.idrecord,tys.idtypedonnee,tys.nom,'
      'lis.ordre,'
      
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
      
        'niv.nom as niveau,niv.temoin,niv.codenfacteur,niv.idtypeniveau,n' +
        'iv.utile as niveau_utile,'
      'sem.numerolot,'
      'ide.poids as ponderation,ide.ratio as ratio'
      'from hecide50 ide'
      'inner join hecreg50 reg on reg.identobj=ide.identobj'
      'inner join heclis50 lis on lis.identobj=ide.identobj'
      
        'inner join hectys50 tys on tys.identobj=ide.idobjessai and lis.i' +
        'drecorddonnee=tys.idrecord and lis.idtypedonnee=tys.idtypedonnee'
      
        'inner join hecsyn50 syn on tys.identobj=syn.identobj and syn.ido' +
        'bjliste=tys.clefichier'
      
        'inner join hecmoy50 moy on moy.identobj=ide.idobjessai and moy.i' +
        'dobjliste=syn.idobjliste'
      
        'inner join hecniv50 niv on moy.identobj=niv.identobj and moy.ido' +
        'bjfacteur=niv.idobjfacteur and moy.idobjniveau=niv.idobjniveau'
      
        'left outer join heclot50 lot on niv.codenfacteur=lot.identobj an' +
        'd niv.idechantillon=lot.idobj'
      
        'left outer join hecsem50 sem on sem.identobj=lot.identobj and se' +
        'm.idobjloc=lot.idobj'
      'where reg.identobj=:identobj'
      
        'order by ide.idobjessai,lis.ordre,moy.idobjfacteur,moy.idobjnive' +
        'au')
    Left = 488
    Top = 96
  end
  object dsExtractionDonnees: TDataSource
    DataSet = bExtractionDonnees
    Left = 488
    Top = 144
  end
  object BIBIde: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    ReadOnly = True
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
    CtnMasterSource = IDE
    CtnMasterFields = 'IdObjEssai:IdentObj;'
    Left = 48
    Top = 152
  end
  object bExtractionRegroupement: TpFIBDataSet
    SelectSQL.Strings = (
      'select distinct reg.identobj,'
      '  tys.daterealisation,tys.nom,'
      '  syn.moytemoin,syn.moygenerale,syn.ecarttype,'
      'niv.nom as niveau,'
      'sem.numerolot,'
      '  moy.idobjniveau,moy.valeur,moy.valeurtemoin'
      '  from hecreg50 reg'
      '  join hectys50 tys on tys.identobj = reg.identobj'
      
        '  join hecsyn50 syn on syn.identobj=tys.identobj and syn.idobjli' +
        'ste=tys.clefichier'
      
        '  join hecmoy50 moy on moy.identobj=tys.identobj and moy.idobjli' +
        'ste=syn.idobjliste'
      
        'inner join hecniv50 niv on moy.identobj=niv.identobj and moy.ido' +
        'bjfacteur=niv.idobjfacteur and moy.idobjniveau=niv.idobjniveau'
      
        'left outer join heclot50 lot on niv.codenfacteur=lot.identobj an' +
        'd niv.idechantillon=lot.idobj'
      
        'left outer join hecsem50 sem on sem.identobj=lot.identobj and se' +
        'm.idobjloc=lot.idobj'
      'where reg.identobj=:identobj'
      'order by tys.clefichier,moy.idobjfacteur,moy.idobjniveau')
    Left = 472
    Top = 240
  end
  object dsExtractionRegroupement: TDataSource
    DataSet = bExtractionRegroupement
    Left = 472
    Top = 288
  end
end
