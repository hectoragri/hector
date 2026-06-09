object MadPHO: TMadPHO
  OldCreateOrder = False
  Height = 379
  Width = 457
  object SBPHO: TDataSource
    DataSet = BPHO
    Left = 67
    Top = 32
  end
  object PHO_DESC: TCustCtnHECPHO_metadata
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDOBJ = 0
    _03_IDRECORD = 0
    _07_HAUTEUR = 0
    _08_LARGEUR = 0
    _10_Scale = 0
    _13_Publication = False
    _14_IdAuteur = 0
    _15_TailleImage = 0
    _17_Autorisation = False
    _18_Font.Charset = DEFAULT_CHARSET
    _18_Font.Color = clWindowText
    _18_Font.Height = -11
    _18_Font.Name = 'MS Sans Serif'
    _18_Font.Style = []
    _19_PosX = 0
    _20_PosY = 0
    _21_EchellePixels = 0
    _22_Echellemm = 0
    _23_Signature = ' '
    _26_IndexertagPublic = False
    _27_IndexertagKeywords = False
    _28_IndexerTitle = False
    _29_IndexerAuteur = False
    _30_IndexerDossier = False
    _35_Resampling = 0
    _36_FondVignette = clBlack
    _38_IdOrdre = 0
    _39_DPI = 0
    Left = 147
    Top = 32
  end
  object SetPHODESC: TCtnDataSet
    CtnObject = PHO_DESC
    Active = True
    Left = 147
    Top = 80
  end
  object SPHODESC: TDataSource
    DataSet = SetPHODESC
    Left = 147
    Top = 136
  end
  object PHO_VUE: TCtnParamHECPHO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDOBJ = 0
    PrepareDictionary = True
    Left = 224
    Top = 32
  end
  object setPHO_VUE: TCtnDataSet
    CtnObject = PHO_VUE
    Active = True
    Left = 224
    Top = 80
  end
  object SPHO_VUE: TDataSource
    DataSet = setPHO_VUE
    Left = 224
    Top = 136
  end
  object BPHO: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecpho50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJLOC = :IDOBJLOC,'
      '  IDOBJ = :IDOBJ,'
      '  IDRECORD = :IDRECORD,'
      '  DATECREATION = :DATECREATION,'
      '  HAUTEUR = :HAUTEUR,'
      '  LARGEUR = :LARGEUR,'
      '  IMAGE = :IMAGE,'
      '  DESCRIPTION = :DESCRIPTION,'
      '  SCALE = :SCALE,'
      '  AUTEUR = :AUTEUR,'
      '  VIGNETTE = :VIGNETTE,'
      '  COMMENTAIRE = :COMMENTAIRE,'
      '  IDAUTEUR = :IDAUTEUR,'
      '  PUBLICATION= :PUBLICATION,'
      '  TAILLEIMAGE= :TAILLEIMAGE,'
      '  FORMAT= :FORMAT'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLOC = :OLD_IDOBJLOC and'
      '  IDOBJ = :OLD_IDOBJ')
    DeleteSQL.Strings = (
      'delete from hecpho50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLOC = :OLD_IDOBJLOC and'
      '  IDOBJ = :OLD_IDOBJ'
      '')
    InsertSQL.Strings = (
      'insert into hecpho50'
      
        '  (IDENTOBJ, IDOBJLOC, IDOBJ, IDRECORD, DATECREATION, HAUTEUR, L' +
        'ARGEUR, '
      
        '   IMAGE, DESCRIPTION, SCALE, AUTEUR, VIGNETTE, COMMENTAIRE, PUB' +
        'LICATION,IDAUTEUR,TailleImage,format)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJLOC, :IDOBJ, :IDRECORD, :DATECREATION, :HAUT' +
        'EUR, :LARGEUR, '
      
        '   :IMAGE, :DESCRIPTION, :SCALE, :AUTEUR, :VIGNETTE, :COMMENTAIR' +
        'E, :PUBLICATION,:IDAUTEUR,:tailleimage,:format)'
      '')
    SelectSQL.Strings = (
      
        'select  IDENTOBJ ,   IDOBJLOC , IDOBJ ,  IDRECORD,  DATECREATION' +
        ','
      '  HAUTEUR,  LARGEUR ,  DESCRIPTION,  SCALE,  AUTEUR,  VIGNETTE,'
      '  COMMENTAIRE,PUBLICATION,IDAUTEUR,TAILLEIMAGE,FORMAT,IMAGE'
      'from hecpho50'
      'where '
      'identobj=:identobj and idobjloc=:idobjloc')
    Left = 27
    Top = 32
  end
end
