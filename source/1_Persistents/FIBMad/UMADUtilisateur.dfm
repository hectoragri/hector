object MadUtilisateur: TMadUtilisateur
  OldCreateOrder = False
  Height = 264
  Width = 306
  object SBUTI: TDataSource
    DataSet = BUTI
    Left = 65
    Top = 8
  end
  object BUTI: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update HECuti50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDRECORD = :IDRECORD,'
      ' utilisateur=:utilisateur,'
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
    SelectSQL.Strings = (
      
        'select utilisateur,appli,jour,heuredebut,heurefin  from hecuti50' +
        ' where appli='#39'HECTOR'#39
      'ORDER BY Utilisateur')
    AfterScroll = BUTIAfterScroll
    Left = 16
    Top = 8
    object BUTIutilisateur: TStringField
      FieldName = 'utilisateur'
      Size = 30
    end
    object BUTIjour: TDateTimeField
      FieldName = 'jour'
      OnGetText = BUTIjourGetText
    end
    object BUTIheuredebut: TDateTimeField
      FieldName = 'heuredebut'
      OnGetText = BUTIheuredebutGetText
    end
    object BUTIheurefin: TDateTimeField
      FieldName = 'heurefin'
      OnGetText = BUTIheuredebutGetText
    end
    object BUTIappli: TStringField
      FieldName = 'appli'
    end
  end
  object UTI: TCtnHecRam50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_Appli = 'HECTOR'
    _04_IdUtilisateur = 0
    _13_Connected = False
    _17_Moderateur = False
    _18_IdModerateur = 0
    _19_IdUser = 0
    _28_MobistorConnect = False
    PrepareDictionary = False
    CtnMasterFields = 'Utilisateur;Appli;'
    AliasDatabase = 'Hector_base'
    Left = 136
    Top = 64
  end
  object setUTI: TCtnDataSet
    CtnObject = UTI
    Active = True
    Left = 176
    Top = 64
  end
  object dsUTI: TDataSource
    DataSet = setUTI
    Left = 224
    Top = 64
  end
end
