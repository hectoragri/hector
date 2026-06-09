object MADLookup: TMADLookup
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Height = 340
  Width = 665
  object BIBLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecbib50 order by cleannee,identobj')
    Left = 32
    Top = 16
  end
  object TOBLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select Identobj,Nom from hectob50'
      'order by Nom')
    Left = 80
    Top = 16
  end
  object TOCLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobj,IdRecord,CodeProtocole,Annee,'
      'TypeExperimentation ,TypeEssai,cleannee'
      'from hectoc50'
      'where valide='#39'T'#39' '
      'and (cleannee>=:cleanneedebut '
      'and cleannee<=:cleanneefin)'
      'order by Annee desc,CodeProtocole')
    Left = 128
    Top = 16
  end
  object EXPLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select IdentObj,Experimentateur from hecexp50'
      'order by Experimentateur')
    Left = 176
    Top = 16
  end
  object ADRLkp: TpFIBDataSet
    RefreshSQL.Strings = (
      
        'select IdAdresse,Denomination,Nom,Prenom,Commune,codepostal from' +
        ' hecadr50'
      'order by Denomination,Nom,Prenom')
    SelectSQL.Strings = (
      
        'select distinct IdAdresse,Denomination,Nom,Prenom,Commune,codepo' +
        'stal '
      'from hecadr50'
      'where'
      ' (not coderegion is null)'
      'order by Denomination,Nom,Prenom')
    OnCalcFields = ADRLkpCalcFields
    Left = 224
    Top = 16
    object ADRLkpIDADRESSE: TIntegerField
      FieldName = 'IDADRESSE'
    end
    object ADRLkpDENOMINATION: TFIBStringField
      FieldName = 'DENOMINATION'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object ADRLkpNOM: TFIBStringField
      FieldName = 'NOM'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object ADRLkpPRENOM: TFIBStringField
      FieldName = 'PRENOM'
      Size = 25
      Transliterate = False
      EmptyStrToNull = True
    end
    object ADRLkpCOMMUNE: TFIBStringField
      FieldName = 'COMMUNE'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object ADRLkpCODEPOSTAL: TFIBStringField
      FieldName = 'CODEPOSTAL'
      Size = 5
      Transliterate = False
      EmptyStrToNull = True
    end
    object ADRLkpLibelleAffichage: TStringField
      FieldKind = fkCalculated
      FieldName = 'LibelleAffichage'
      Size = 60
      Calculated = True
    end
    object ADRLkpCPCommune: TStringField
      FieldKind = fkCalculated
      FieldName = 'CPCommune'
      Size = 30
      Calculated = True
    end
  end
  object BIBExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select IdentObj from hecbib50'
      'where identobj=:identobj')
    Left = 136
    Top = 200
  end
  object TOCExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select IdentObj, annee,idrecord,valide  from hecToc50'
      'where codeprotocole=:codeprotocole')
    Left = 32
    Top = 200
  end
  object PARExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobjpar from hecpar50 where identobjex=:identobjex')
    Left = 192
    Top = 200
  end
  object LOCExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobj from hecloc50 where identobj=:identobj')
    Left = 88
    Top = 200
  end
  object EXPExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobj from hecexp50 '
      'where '
      'idadresse=:idadresse or idpaiement=:idpaiement')
    Left = 248
    Top = 200
  end
  object LOTNIVLkp: TpFIBDataSet
    RefreshSQL.Strings = (
      
        'select distinct lot.idobj,s.numerolot,lot.Lieu, lot.noticket, lo' +
        't.annee'
      ' from hecsem50 s '
      '  left JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      ' where'
      '  s.identobj=:codenFacteur and'
      '  lot.idobj>0'
      ' order by lot.annee desc,s.Numerolot')
    SelectSQL.Strings = (
      
        'select distinct lot.idobj,s.numerolot,lot.Lieu, lot.noticket, lo' +
        't.annee'
      ' from hecsem50 s '
      '  left JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      ' where'
      '  s.identobj=:codenFacteur and'
      '  lot.idobj>0'
      ' order by lot.annee desc,s.Numerolot')
    Left = 288
    Top = 16
  end
  object LOTSEMLkp: TpFIBDataSet
    RefreshSQL.Strings = (
      
        'select s.Identobj,lot.idobj,s.numerolot,lot.Lieu, lot.noticket, ' +
        'lot.annee'
      ' from hecsem50 s'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      ' where'
      '  s.identobj=:codeVariete and'
      '  lot.idobj>0'
      ''
      ' order by lot.annee desc,s.Numerolot')
    SelectSQL.Strings = (
      
        'select s.Identobj,lot.idobj,s.numerolot,lot.Lieu, lot.noticket, ' +
        'lot.annee'
      ' from hecsem50 s'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      ' where'
      '  s.identobj=:codeVariete and'
      '  lot.idobj>0'
      ''
      ' order by lot.annee desc,s.Numerolot'
      ''
      '/*'
      
        'select Identobj,idobj,hecsem50.numerolot,lot.Lieu, lot.noticket,' +
        'lot.annee from hecsem50'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = IDENTOBJ)  '
      'where'
      '  identobj=:codeVariete and'
      '  lot.idobj=hecsem50.idobjloc'
      'order by lot.annee desc,Numerolot'
      '*/')
    Left = 360
    Top = 16
  end
  object LOTSEMLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      
        'select s.Identobj,lot.idobj,s.numerolot,lot.Lieu, lot.noticket, ' +
        'lot.annee'
      'from hecsem50 s'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      'where'
      '  s.identobj=:codeVariete'
      'order by lot.annee desc,s.Numerolot'
      ''
      '/*'
      
        'select Identobj,idobj,hecsem50.numerolot,lot.Lieu, lot.noticket ' +
        'from hecsem50'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = IDENTOBJ)  '
      'where'
      '  identobj=:codeVariete and'
      '  lot.idobj=hecsem50.idobjloc'
      'order by lot.annee desc,Numerolot'
      '*/')
    SQLParams = <
      item
        DataType = ftUnknown
        Name = 'codeVariete'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'codeVariete'
        ParamType = ptUnknown
      end>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 360
    Top = 72
  end
  object BIBLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 32
    Top = 72
  end
  object TOBLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      'select Identobj,Nom from hectob50'
      'order by Nom')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 80
    Top = 72
  end
  object EXPLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      'select IdentObj,Experimentateur from hecexp50'
      'order by Experimentateur'
      '')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 176
    Top = 72
  end
  object ADRLkp_: TMemoryDataset
    OnCalcFields = ADRLkpCalcFields
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      
        'select IdAdresse,Denomination,Nom,Prenom,Commune,codepostal from' +
        ' hecadr50'
      'order by Denomination,Nom,Prenom')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 224
    Top = 72
  end
  object TOCLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      
        'select identobj,IdRecord,CodeProtocole,Annee,TypeExperimentation' +
        ' ,TypeEssai '
      'from hectoc50'
      'where valide='#39'T'#39
      'order by Annee desc,CodeProtocole')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 128
    Top = 72
  end
  object LOTNIVLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      
        'select s.Identobj,lot.idobj,s.numerolot,lot.Lieu, lot.noticket, ' +
        'lot.annee'
      'from hecsem50 s'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = s.IDENTOBJ and   lot.idobj=s.idobjloc)'
      'where'
      '  s.identobj=:codenFacteur'
      'order by lot.annee desc,s.Numerolot'
      ''
      '/*'
      
        'select Identobj,idobj,hecsem50.numerolot,lot.Lieu, lot.noticket ' +
        'from hecsem50'
      '  INNER JOIN HEClot50 lot'
      '   ON  (lot.IDENTOBJ = IDENTOBJ)  '
      'where'
      '  identobj=:codenfacteur and'
      '  lot.idobj=hecsem50.idobjloc'
      'order by lot.annee desc,Numerolot'
      '*/')
    SQLParams = <
      item
        DataType = ftUnknown
        Name = 'codenFacteur'
        ParamType = ptUnknown
      end
      item
        DataType = ftUnknown
        Name = 'codenfacteur'
        ParamType = ptUnknown
      end>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 288
    Top = 72
  end
  object TOCLkpAll: TpFIBDataSet
    UpdateSQL.Strings = (
      '')
    SelectSQL.Strings = (
      
        'select identobj,IdRecord,CodeProtocole,Annee,TypeExperimentation' +
        ' ,TypeEssai '
      'from hectoc50'
      'order by Annee desc,CodeProtocole')
    Left = 432
    Top = 16
  end
  object DIDLkp_: TMemoryDataset
    ObjectView = False
    CachedUpdates = True
    FetchOptions.AssignedValues = [evMode]
    FetchOptions.Mode = fmAll
    ResourceOptions.AssignedValues = [rvSilentMode]
    ResourceOptions.SilentMode = True
    UpdateOptions.AssignedValues = [uvCheckRequired, uvAutoCommitUpdates]
    UpdateOptions.CheckRequired = False
    UpdateOptions.AutoCommitUpdates = True
    ReadOnly = False
    SelectSQL.Strings = (
      'select idobj,famille,sousfamille,description '
      'from hecdid50 order by famille,sousfamille,description')
    SQLParams = <>
    PacketRecords = 0
    FetchOnDemand = False
    DatasetType = mdtMemTable
    Left = 440
    Top = 72
  end
  object DIDLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select idobj,famille,sousfamille,description '
      'from hecdid50 '
      'where actif='#39'T'#39
      'order by famille,sousfamille,description')
    Left = 496
    Top = 16
  end
  object TOCLkpRegroupement: TpFIBDataSet
    SelectSQL.Strings = (
      
        'select identobj,IdRecord,CodeProtocole,Annee,TypeExperimentation' +
        ' ,'
      'TypeEssai'
      'from hectoc50'
      'where valide='#39'T'#39' and annee=:annee'
      'order by Annee desc,CodeProtocole')
    Left = 48
    Top = 128
  end
  object REGLkp: TpFIBDataSet
    Left = 224
    Top = 128
  end
  object CommunesLkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select * '
      'from communes'
      'where'
      'codepostal='#39'00000'#39
      'order by codepostal,nom')
    AutoUpdateOptions.AutoParamsToFields = True
    AllowedUpdateKinds = []
    Left = 552
    Top = 16
  end
  object PARLkp: TpFIBDataSet
    RefreshSQL.Strings = (
      'select distinct Identobjpar,Annee,Nom,commune '
      'from hecpar50'
      'where '
      'identobjex=:identobjex'
      'order by Annee,Nom')
    SelectSQL.Strings = (
      'select distinct Identobjpar,Annee,Nom,commune '
      'from hecpar50'
      'where '
      'identobjex=:identobjex'
      'order by Annee desc,Nom')
    OnCalcFields = ADRLkpCalcFields
    Left = 288
    Top = 128
  end
  object IPRLkp: TpFIBDataSet
    RefreshSQL.Strings = (
      'select distinct Identobjpar,Annee,Nom,commune '
      'from hecpar50'
      'where '
      'identobjex=:identobjex'
      'order by Annee,Nom')
    SelectSQL.Strings = (
      'select *'
      'from hecipr50'
      'where '
      'identobjtoc=:identobjtoc'
      'order by coderegion')
    OnCalcFields = ADRLkpCalcFields
    Left = 336
    Top = 128
  end
  object UTILkp: TpFIBDataSet
    SelectSQL.Strings = (
      'select *'
      'from hecUTI50'
      'where '
      'APPLICATION='#39'HECTOR'#39
      'idUtilisateur=:idutilisateur'
      'order by Utilisateur')
    Left = 384
    Top = 128
  end
  object ENRExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobj from hecenr50 '
      'where '
      'nom=:nom')
    Left = 312
    Top = 200
  end
  object DETExist: TpFIBDataSet
    SelectSQL.Strings = (
      'select identobjpar from hecpar50 where identobjex=:identobjex')
    Left = 368
    Top = 200
  end
end
