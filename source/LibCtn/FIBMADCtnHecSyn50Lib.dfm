object MADClotureEssai: TMADClotureEssai
  OldCreateOrder = False
  OnCreate = MADClotureCreate
  OnDestroy = DataModuleDestroy
  Height = 361
  Width = 527
  object DBIB_NIV: TDataSource
    DataSet = QBIB_NIV
    Left = 280
    Top = 8
  end
  object DBIB_SYN_MOY: TDataSource
    DataSet = QBIB_SYN_MOY
    Left = 280
    Top = 56
  end
  object DNIV_MOY: TDataSource
    DataSet = QNIV_MOY
    Left = 280
    Top = 112
  end
  object FIBDatabase1: TpFIBDatabase
    DBName = 'bolero:f:\data\hector\tmp\hector.gdb'
    DBParams.Strings = (
      'USER_NAME=ESCRIOU'
      'PASSWORD=ibitb'
      'lc_ctype=ISO8859_1')
    DefaultTransaction = FIBTransaction1
    SQLDialect = 1
    Timeout = 0
    CacheSchemaOptions.AutoSaveToFile = True
    CacheSchemaOptions.AutoLoadFromFile = True
    WaitForRestoreConnect = 0
    Left = 48
    Top = 120
  end
  object FIBTransaction1: TpFIBTransaction
    DefaultDatabase = FIBDatabase1
    Left = 48
    Top = 176
  end
  object QTYS: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hectys50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  IDTYPEDONNEE = :IDTYPEDONNEE,'
      '  CLEFICHIER = :CLEFICHIER,'
      '  DATEREALISATION = :DATEREALISATION,'
      '  ORDRE = :ORDRE,'
      '  REPUTILE = :REPUTILE,'
      '  NOM = :NOM,'
      '  ENTETE_LIGNE1 = :ENTETE_LIGNE1,'
      '  ENTETE_LIGNE2 = :ENTETE_LIGNE2,'
      '  ENTETE_LIGNE3 = :ENTETE_LIGNE3,'
      '  ENTETE_LIGNE4 = :ENTETE_LIGNE4,'
      '  UNITE = :UNITE,'
      '  STAT = :STAT,'
      '  DONMANQ = :DONMANQ,'
      '  VALDM = :VALDM,'
      '  LGPARC = :LGPARC,'
      '  NBRG = :NBRG,'
      '  ECARTRG = :ECARTRG,'
      '  ESPSEM = :ESPSEM,'
      '  COEFCALC = :COEFCALC,'
      '  ACTIF = :ACTIF,'
      '  SOMME = :SOMME,'
      '  CALCUL = :CALCUL,'
      '  ORDRETRI = :ORDRETRI,'
      '  ADDITION = :ADDITION,'
      '  NOTGENERE = :NOTGENERE,'
      '  TRANSF = :TRANSF,'
      '  TYPETRANSF = :TYPETRANSF,'
      '  DECSAISIE = :DECSAISIE,'
      '  VALMAX = :VALMAX,'
      '  INDICCREE = :INDICCREE,'
      '  DECIMALE = :DECIMALE,'
      '  IDUNITESAISIE = :IDUNITESAISIE,'
      '  IDUNITECALCUL = :IDUNITECALCUL,'
      '  IDTYPEMESURE = :IDTYPEMESURE,'
      '  IDTYPECALCULMESURE = :IDTYPECALCULMESURE,'
      '  IDAUTEUR = :IDAUTEUR,'
      '  INTERNET =:internet,'
      '  LECTURESEULE =:lectureseule,'
      ''
      '  FORMULECALCMESURE =:FORMULECALCMESURE,'
      '  VALIDATION =:validation,'
      '  IDIDENTVALIDATION =:IDIDENTVALIDATION,'
      '  IDTYPEANALYSE =:IDTYPEANALYSE,'
      '  REPUTILE2 =:reputile2,'
      '  IDTYPEACCES =:idtypeacces,'
      '  FORMULECALCULETRANSFORMATION =:FORMULECALCULETRANSFORMATION,'
      '  NBDONNEEMANQUANTE =:NBDONNEEMANQUANTE,'
      '  MINREPETITION =:MINREPETITION,'
      '  IDINFORMATION_STADE =:IDINFORMATION_STADE,'
      '  UTILISEFORMULETEMOIN =:UTILISEFORMULETEMOIN'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDRECORD = :OLD_IDRECORD and'
      '  IDTYPEDONNEE = :OLD_IDTYPEDONNEE '
      '-- and clefichier=:old_clefichier')
    DeleteSQL.Strings = (
      'delete from hectys50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDRECORD = :OLD_IDRECORD and'
      '  IDTYPEDONNEE = :OLD_IDTYPEDONNEE')
    InsertSQL.Strings = (
      'insert into hectys50'
      
        '  (IDENTOBJ, IDRECORD, IDTYPEDONNEE, CLEFICHIER, DATEREALISATION' +
        ', '
      'ORDRE, '
      '   REPUTILE, NOM, ENTETE_LIGNE1, ENTETE_LIGNE2, ENTETE_LIGNE3, '
      'ENTETE_LIGNE4, '
      '   UNITE, STAT, DONMANQ, VALDM, LGPARC, NBRG, ECARTRG, ESPSEM, '
      'COEFCALC, '
      '   ACTIF, SOMME, CALCUL, ORDRETRI, ADDITION, NOTGENERE, TRANSF, '
      'TYPETRANSF, '
      
        '   DECSAISIE, VALMAX, INDICCREE, DECIMALE, IDUNITESAISIE, IDUNIT' +
        'ECALCUL, '
      '   IDTYPEMESURE, IDTYPECALCULMESURE,IDAUTEUR)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :IDTYPEDONNEE, :CLEFICHIER, :DATEREALIS' +
        'ATION, '
      '   :ORDRE, :REPUTILE, :NOM, :ENTETE_LIGNE1, :ENTETE_LIGNE2, '
      ':ENTETE_LIGNE3, '
      
        '   :ENTETE_LIGNE4, :UNITE, :STAT, :DONMANQ, :VALDM, :LGPARC, :NB' +
        'RG, '
      ':ECARTRG, '
      
        '   :ESPSEM, :COEFCALC, :ACTIF, :SOMME, :CALCUL, :ORDRETRI, :ADDI' +
        'TION, '
      ':NOTGENERE, '
      
        '   :TRANSF, :TYPETRANSF, :DECSAISIE, :VALMAX, :INDICCREE, :DECIM' +
        'ALE, '
      ':IDUNITESAISIE, '
      '   :IDUNITECALCUL, :IDTYPEMESURE, :IDTYPECALCULMESURE,:IDAUTEUR)'
      '')
    SelectSQL.Strings = (
      'select * from hectys50 where identobj=:identobj')
    Left = 8
    Top = 24
  end
  object QSYN: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecsyn50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJLISTE = :IDOBJLISTE,'
      '  IDOBJFACTEUR = :IDOBJFACTEUR,'
      '  IDRECORD = :IDRECORD,'
      '  MOYTEMOIN = :MOYTEMOIN,'
      '  ECARTTYPE = :ECARTTYPE,'
      '  MOYGENERALE = :MOYGENERALE,'
      '  RISQUE = :RISQUE'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLISTE = :OLD_IDOBJLISTE and'
      '  IDOBJFACTEUR = :OLD_IDOBJFACTEUR')
    DeleteSQL.Strings = (
      'delete from hecsyn50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLISTE = :OLD_IDOBJLISTE and'
      '  IDOBJFACTEUR = :OLD_IDOBJFACTEUR')
    InsertSQL.Strings = (
      'insert into hecsyn50'
      
        '  (IDENTOBJ, IDOBJLISTE, IDOBJFACTEUR, IDRECORD, MOYTEMOIN, ECAR' +
        'TTYPE, '
      '   MOYGENERALE, RISQUE)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJLISTE, :IDOBJFACTEUR, :IDRECORD, :MOYTEMOIN,' +
        ' :ECARTTYPE, '
      '   :MOYGENERALE, :RISQUE)')
    SelectSQL.Strings = (
      'select * from hecsyn50 where identobj=:identobj')
    Left = 48
    Top = 24
  end
  object QMOY: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecmoy50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJLISTE = :IDOBJLISTE,'
      '  IDOBJFACTEUR = :IDOBJFACTEUR,'
      '  IDOBJNIVEAU = :IDOBJNIVEAU,'
      '  IDRECORD = :IDRECORD,'
      '  VALEUR = :VALEUR,'
      '  VALEURTEMOIN = :VALEURTEMOIN'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLISTE = :OLD_IDOBJLISTE and'
      '  IDOBJFACTEUR = :OLD_IDOBJFACTEUR and'
      '  IDOBJNIVEAU = :OLD_IDOBJNIVEAU')
    DeleteSQL.Strings = (
      'delete from hecmoy50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLISTE = :OLD_IDOBJLISTE and'
      '  IDOBJFACTEUR = :OLD_IDOBJFACTEUR and'
      '  IDOBJNIVEAU = :OLD_IDOBJNIVEAU')
    InsertSQL.Strings = (
      'insert into hecmoy50'
      
        '  (IDENTOBJ, IDOBJLISTE, IDOBJFACTEUR, IDOBJNIVEAU, IDRECORD, VA' +
        'LEUR, VALEURTEMOIN)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJLISTE, :IDOBJFACTEUR, :IDOBJNIVEAU, :IDRECOR' +
        'D, :VALEUR, '
      '   :VALEURTEMOIN)')
    SelectSQL.Strings = (
      'select * from hecmoy50 where identobj=:identobj')
    Left = 88
    Top = 24
  end
  object QBIB_NIV: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT niv.identobj, bib.ANNEE,'
      'bib.CODEPROTOCOLE,bib.codeIMPLANTATION, bib.CODEREGION,'
      'bib.LIEUESSAI, bib.DATESEMIS, bib.DATERECOLTE,'
      ' niv.IDOBJFACTEUR, niv.IDOBJNIVEAU'
      'FROM HECNIV50 niv'
      '   INNER JOIN HECBIB50 bib'
      '   ON  (niv.IDENTOBJ = bib.IDENTOBJ)  '
      'where '
      'codenfacteur=:identobj '
      '--and'
      '--bib.cloture = '#39'T'#39
      
        'order by bib.ANNEE desc, bib.codeprotocole  asc ,bib.coderegion ' +
        'asc,'
      'bib.codeimplantation asc')
    OnCalcFields = QBIB_NIVCalcFields
    Left = 184
    Top = 8
    object QBIB_NIVIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVANNEE: TFIBStringField
      DisplayWidth = 4
      FieldName = 'ANNEE'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVCODEPROTOCOLE: TFIBStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVCODEIMPLANTATION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVCODEREGION: TFIBStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVLIEUESSAI: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_NIVDATESEMIS: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object QBIB_NIVDATERECOLTE: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
    object QBIB_NIVIDOBJFACTEUR: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJFACTEUR'
    end
    object QBIB_NIVIDOBJNIVEAU: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJNIVEAU'
    end
    object QBIB_NIVAfficheEssai: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'AfficheEssai'
      Size = 5
      Calculated = True
    end
  end
  object QBIB_SYN_MOY: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT tys.DATEREALISATION, tys.NOM,'
      'tys.UNITE, syn.MOYTEMOIN,'
      'moy.VALEUR, moy.VALEURTEMOIN'
      ',moy.IDOBJLISTE'
      ',moy.IDOBJFACTEUR'
      ',moy.IDentobj'
      ',tys.decimale'
      'FROM HECTYS50 tys'
      '   INNER JOIN HECSYN50 syn'
      '   ON  (tys.IDENTOBJ = syn.IDENTOBJ)'
      '   AND  (tys.CLEFICHIER = syn.IDOBJLISTE)'
      '   INNER JOIN HECMOY50 moy'
      '   ON  (syn.IDENTOBJ = moy.IDENTOBJ)'
      '   AND  (syn.IDOBJLISTE = moy.IDOBJLISTE)  '
      '   AND  (syn.IDOBJFACTEUR = moy.IDOBJFACTEUR)  '
      'where '
      'moy.identobj=:identobj '
      'and moy.idobjliste=tys.clefichier '
      'and moy.idobjfacteur=:idobjfacteur'
      'and moy.idobjniveau=:idobjniveau ')
    OnCalcFields = QBIB_SYN_MOYCalcFields
    DataSource = DBIB_NIV
    Left = 184
    Top = 56
    object QBIB_SYN_MOYDATEREALISATION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATEREALISATION'
    end
    object QBIB_SYN_MOYNOM: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_SYN_MOYUNITE: TFIBStringField
      DisplayWidth = 12
      FieldName = 'UNITE'
      Size = 12
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_SYN_MOYMOYTEMOIN: TFloatField
      DisplayWidth = 10
      FieldName = 'MOYTEMOIN'
    end
    object QBIB_SYN_MOYVALEUR: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEUR'
    end
    object QBIB_SYN_MOYVALEURTEMOIN: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEURTEMOIN'
    end
    object QBIB_SYN_MOYIDOBJLISTE: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJLISTE'
    end
    object QBIB_SYN_MOYIDOBJFACTEUR: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDOBJFACTEUR'
    end
    object QBIB_SYN_MOYIDENTOBJ: TFIBStringField
      DisplayWidth = 8
      FieldName = 'IDENTOBJ'
      Size = 8
      Transliterate = False
      EmptyStrToNull = True
    end
    object QBIB_SYN_MOYDECIMALE: TIntegerField
      DisplayWidth = 10
      FieldName = 'DECIMALE'
    end
    object QBIB_SYN_MOYAfficheValeurTem: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'AfficheValeurTem'
      Size = 10
      Calculated = True
    end
    object QBIB_SYN_MOYAfficheValeur: TStringField
      DisplayWidth = 10
      FieldKind = fkCalculated
      FieldName = 'AfficheValeur'
      Size = 10
      Calculated = True
    end
  end
  object QNIV_MOY: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT DISTINCT niv.IDENTOBJ, niv.IDOBJFACTEUR, niv.IDOBJNIVEAU,'
      ' tys.DATEREALISATION, tys.NOM, tys.DECIMALE,'
      'syn.RISQUE, moy.VALEUR, moy.VALEURTEMOIN,'
      'bib.ANNEE,bib.DATESEMIS,bib.DATERECOLTE,bib.LIEUESSAI'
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
      '(niv.CODENFACTEUR =:identobj)'
      ' AND (tys.IDTYPEDONNEE =:idtypedonnee)'
      'ORDER BY bib.ANNEE DESC,niv.IDENTOBJ')
    OnCalcFields = QNIV_MOYCalcFields
    Left = 184
    Top = 112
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
    object QNIV_MOYDATEREALISATION: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATEREALISATION'
    end
    object QNIV_MOYNOM: TFIBStringField
      DisplayWidth = 30
      FieldName = 'NOM'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object QNIV_MOYRISQUE: TFloatField
      DisplayWidth = 10
      FieldName = 'RISQUE'
    end
    object QNIV_MOYVALEUR: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEUR'
    end
    object QNIV_MOYVALEURTEMOIN: TFloatField
      DisplayWidth = 10
      FieldName = 'VALEURTEMOIN'
    end
    object QNIV_MOYAfficheEssai: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'AfficheEssai'
      Size = 5
      Calculated = True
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
    object QNIV_MOYANNEE: TFIBStringField
      DisplayWidth = 4
      FieldName = 'ANNEE'
      Size = 4
      Transliterate = False
      EmptyStrToNull = True
    end
    object QNIV_MOYDECIMALE: TIntegerField
      DisplayWidth = 10
      FieldName = 'DECIMALE'
    end
    object QNIV_MOYDATESEMIS: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATESEMIS'
    end
    object QNIV_MOYDATERECOLTE: TDateTimeField
      DisplayWidth = 18
      FieldName = 'DATERECOLTE'
    end
    object QNIV_MOYLIEUESSAI: TFIBStringField
      DisplayWidth = 30
      FieldName = 'LIEUESSAI'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
  end
end
