object MADinit: TMADinit
  OldCreateOrder = False
  OnCreate = MADinitCreate
  Height = 420
  Width = 544
  object RepBase: TCtnHECREP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _03_VERSION = 0
    _04_DELAI = 0
    PrepareDictionary = True
    CtnMasterFields = 'IDENTOBJ;UTILISATEUR;'
    Left = 32
    Top = 20
  end
  object RepLocal: TCtnHECREP50Local
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _03_VERSION = 0
    _04_DELAI = 0
    PrepareDictionary = True
    CtnMasterFields = 'IDENTOBJ;UTILISATEUR;'
    Left = 84
    Top = 20
  end
  object Tr: TpFIBTransaction
    Left = 32
    Top = 80
  end
  object BatchTr: TpFIBTransaction
    Left = 152
    Top = 80
  end
  object CHECBIB50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECbib50'
      
        '  (IDENTOBJ, IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, IDPROTOCO' +
        'LE, CODEIMPLANTATION, '
      
        '   CODEREGION, RUBRIQUE, CLOTURE, DATECLOTURE, TYPEEXPERIMENTATI' +
        'ON, TYPEESSAI, '
      
        '   LIEUESSAI, DATEIMPLANTATION, DATESEMIS, DATERECOLTE, IDENTOBJ' +
        'EX, PARCELLE, '
      '   IDENTOBJPARC, IDTYPEESSAI, VALIDE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :IDP' +
        'ROTOCOLE, '
      
        '   :CODEIMPLANTATION, :CODEREGION, :RUBRIQUE, :CLOTURE, :DATECLO' +
        'TURE, :TYPEEXPERIMENTATION, '
      
        '   :TYPEESSAI, :LIEUESSAI, :DATEIMPLANTATION, :DATESEMIS, :DATER' +
        'ECOLTE, '
      '   :IDENTOBJEX, :PARCELLE, :IDENTOBJPARC, :IDTYPEESSAI, :VALIDE)')
    SelectSQL.Strings = (
      'select * from hecbib50')
    AutoUpdateOptions.UpdateTableName = 'HECBIB50'
    AutoUpdateOptions.KeyFields = 'IDENTOBJ'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 32
    Top = 312
    oRefreshAfterPost = False
  end
  object CHECEXP50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECexp50'
      
        '  (IDENTOBJ, IDRECORD, CODEREGION, USINE, IDADRESSE, IDPAIEMENT,' +
        ' EXPERIMENTATEUR, '
      '   IDUSAGE)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :CODEREGION, :USINE, :IDADRESSE, :IDPAI' +
        'EMENT, '
      '   :EXPERIMENTATEUR, :IDUSAGE)')
    SelectSQL.Strings = (
      'select * from hecexp50')
    AutoUpdateOptions.UpdateTableName = 'HECEXP50'
    AutoUpdateOptions.KeyFields = 'IDENTOBJ'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 96
    Top = 312
    oRefreshAfterPost = False
  end
  object CHECADR50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECADR50'
      
        '  (IDADRESSE, IDRECORD, CODEREGION, DENOMINATION, TITRE, NOM, PR' +
        'ENOM, INFOADRESSE, '
      '   CODEPOSTAL, COMMUNE, PAYS, TELEPHONE, TELECOPIE)'
      'values'
      
        '  (:IDADRESSE, :IDRECORD, :CODEREGION, :DENOMINATION, :TITRE, :N' +
        'OM, :PRENOM, '
      
        '   :INFOADRESSE, :CODEPOSTAL, :COMMUNE, :PAYS, :TELEPHONE, :TELE' +
        'COPIE)')
    SelectSQL.Strings = (
      'select * from hecadr50')
    AutoUpdateOptions.UpdateTableName = 'HECADR50'
    AutoUpdateOptions.KeyFields = 'IDADRESSE'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 168
    Top = 312
    oRefreshAfterPost = False
  end
  object CHECREF50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECREF50'
      
        '  (IDENTOBJ, IDRECORD, IDTYPEDONNEE, CLEFICHIER, DATEREALISATION' +
        ', ORDRE, '
      
        '   REPUTILE, NOM, ENTETE_LIGNE1, ENTETE_LIGNE2, ENTETE_LIGNE3, E' +
        'NTETE_LIGNE4, '
      
        '   UNITE, STAT, DONMANQ, VALDM, LGPARC, NBRG, ECARTRG, ESPSEM, C' +
        'OEFCALC, '
      
        '   ACTIF, SOMME, CALCUL, ORDRETRI, ADDITION, NOTGENERE, TRANSF, ' +
        'TYPETRANSF, '
      
        '   DECSAISIE, VALMAX, INDICCREE, DECIMALE, IDUNITESAISIE, IDUNIT' +
        'ECALCUL, '
      
        '   IDTYPEMESURE, IDTYPECALCULMESURE, IDDEF, IDCALC,idtypeanalyse' +
        ')'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :IDTYPEDONNEE, :CLEFICHIER, :DATEREALIS' +
        'ATION, '
      
        '   :ORDRE, :REPUTILE, :NOM, :ENTETE_LIGNE1, :ENTETE_LIGNE2, :ENT' +
        'ETE_LIGNE3, '
      
        '   :ENTETE_LIGNE4, :UNITE, :STAT, :DONMANQ, :VALDM, :LGPARC, :NB' +
        'RG, :ECARTRG, '
      
        '   :ESPSEM, :COEFCALC, :ACTIF, :SOMME, :CALCUL, :ORDRETRI, :ADDI' +
        'TION, :NOTGENERE, '
      
        '   :TRANSF, :new_TYPETRANSF, :new_DECSAISIE, :new_VALMAX, :new_I' +
        'NDICCREE, :DECIMALE, :IDUNITESAISIE, '
      
        '   :IDUNITECALCUL, :IDTYPEMESURE, :IDTYPECALCULMESURE, :IDDEF, :' +
        'IDCALC, :idtypeanalyse)'
      ' ')
    SelectSQL.Strings = (
      'select * from hecref50')
    AutoUpdateOptions.UpdateTableName = 'HECREF50'
    AutoUpdateOptions.KeyFields = 'identobj'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 32
    Top = 200
    oRefreshAfterPost = False
  end
  object CHECDEF50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert  into hecdef50'
      '  (NOM, IDENTOBJ, IDPRECED, NUMTYP)'
      'values'
      '  (:NOM, :IDENTOBJ, :IDPRECED, :NUMTYP)'
      '')
    SelectSQL.Strings = (
      'select * from hecdef50')
    AutoUpdateOptions.UpdateTableName = 'HECDEF50'
    AutoUpdateOptions.KeyFields = 'IDENTOBJ'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 96
    Top = 200
    oRefreshAfterPost = False
  end
  object CHECDID50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECDID50'
      
        '  (IDOBJ, IDRECORD, FAMILLE, SOUSFAMILLE, DESCRIPTION, ORDREALPH' +
        'A)'
      'values'
      
        '  (:IDOBJ, :IDRECORD, :FAMILLE, :SOUSFAMILLE, :DESCRIPTION, :ORD' +
        'REALPHA)')
    SelectSQL.Strings = (
      'select * from hecdid50')
    AutoUpdateOptions.UpdateTableName = 'HECDID50'
    AutoUpdateOptions.KeyFields = 'IDOBJ'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 160
    Top = 200
    oRefreshAfterPost = False
  end
  object CHECDIC50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECDIC50'
      
        '  (IDDICTIONNAIRE, IDORDRE, IDRECORD, IDELEMENT, LIBELLE, LIBELL' +
        'EREDUIT, '
      '   IDUNITE, VISIBLE, IDSOUSDICTIONNAIRE, IDSOCIETE, USAGE)'
      'values'
      
        '  (:IDDICTIONNAIRE, :IDORDRE, :IDRECORD, :IDELEMENT, :LIBELLE, :' +
        'LIBELLEREDUIT, '
      '   :IDUNITE, :VISIBLE, :IDSOUSDICTIONNAIRE, :IDSOCIETE, :USAGE)')
    SelectSQL.Strings = (
      'select * from hecdic50')
    AutoUpdateOptions.UpdateTableName = 'HECDIC50'
    AutoUpdateOptions.KeyFields = 'IDDICTIONNAIRE;IDORDRE'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 224
    Top = 200
    oRefreshAfterPost = False
  end
  object CHECTOB50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECTOB50'
      
        '  (IDENTOBJ, IDRECORD, IDTYPEOBJET, DATECREATION, NOM, NOMPROVIS' +
        'OIRE, IDOBTENTEUR, '
      
        '   IDDISTRIBUTEUR, IDSPECIFICATION, IDPLOIDIE, DESCRIPTION, ANNE' +
        'EINSCRIPTION, '
      '   REINSCRIPTION, CODEGEVES, CODEGNIS,IDELEMENT)'
      'values'
      
        '  (:IDENTOBJ, :IDRECORD, :IDTYPEOBJET, :DATECREATION, :NOM, :NOM' +
        'PROVISOIRE, '
      
        '   :IDOBTENTEUR, :IDDISTRIBUTEUR, :IDSPECIFICATION, :IDPLOIDIE, ' +
        ':DESCRIPTION, '
      
        '   :ANNEEINSCRIPTION, :REINSCRIPTION, :CODEGEVES, :CODEGNIS,:IDE' +
        'LEMENT)')
    SelectSQL.Strings = (
      'select * from hectob50')
    AutoUpdateOptions.UpdateTableName = 'HECTOB50'
    AutoUpdateOptions.KeyFields = 'IDENTOBJ'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 288
    Top = 200
    oRefreshAfterPost = False
  end
  object CHECTOC50: TFIBBatchMove
    CachedUpdates = True
    InsertSQL.Strings = (
      'insert into HECTOC50'
      
        '  (IDRECORD, ANNEE, CLEANNEE, CODEPROTOCOLE, RUBRIQUE, TYPEEXPER' +
        'IMENTATION, '
      
        '   TYPEESSAI, PERMUTATION, IDENTOBJ, VALIDE, IDAUTEUR, IDTYPEREC' +
        'EPTION)'
      'values'
      
        '  (:IDRECORD, :ANNEE, :CLEANNEE, :CODEPROTOCOLE, :RUBRIQUE, :TYP' +
        'EEXPERIMENTATION, '
      
        '   :TYPEESSAI, :PERMUTATION, :IDENTOBJ, :VALIDE, :IDAUTEUR, :IDT' +
        'YPERECEPTION)')
    SelectSQL.Strings = (
      'select * from hectoc50')
    AutoUpdateOptions.UpdateTableName = 'HECTOC50'
    AutoUpdateOptions.KeyFields = 'IDRECORD'
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    Transaction = BatchTr
    Left = 352
    Top = 200
    oRefreshAfterPost = False
  end
  object SHECBIB50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecbib50 where'
      'CleAnnee < :cleannee and')
    Transaction = Tr
    Left = 32
    Top = 256
  end
  object SHECEXP50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecexp50 where ')
    Transaction = Tr
    Left = 96
    Top = 256
  end
  object SHECADR50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecadr50 where ')
    Transaction = Tr
    Left = 168
    Top = 256
  end
  object SHECREF50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECREF50 '
      ' ')
    Transaction = Tr
    Left = 32
    Top = 144
  end
  object SHECDEF50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECDEF50 ')
    Transaction = Tr
    Left = 96
    Top = 144
  end
  object SHECDID50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECDID50 ')
    Transaction = Tr
    Left = 160
    Top = 144
  end
  object SHECDIC50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECDIC50 ')
    Transaction = Tr
    Left = 224
    Top = 144
  end
  object SHECTOB50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from HECTOB50 ')
    Transaction = Tr
    Left = 288
    Top = 144
  end
  object SHECTOC50: TpFIBDataSet
    SelectSQL.Strings = (
      'select * '
      'from hectoc50'
      'where valide='#39'T'#39' '
      'and (cleannee>=:cleanneedebut '
      'and cleannee<=:cleanneefin)'
      'order by Annee desc,CodeProtocole')
    Transaction = Tr
    Left = 352
    Top = 144
  end
end
