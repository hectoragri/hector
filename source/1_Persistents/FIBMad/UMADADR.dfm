object MADAdr: TMADAdr
  OldCreateOrder = False
  Height = 330
  Width = 452
  object SBADR: TDataSource
    DataSet = BADR
    Left = 64
    Top = 8
  end
  object SourceADRBaseAdresses: TDataSource
    DataSet = SetADRbaseadresses
    Left = 236
    Top = 156
  end
  object SetADRbaseadresses: TCtnDataSet
    CtnObject = ADRBaseAdresses
    Active = True
    Left = 164
    Top = 132
  end
  object ADRBaseAdresses: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetADRbaseadresses
    ReadWrite = True
    OnAfterLoad = ADRBaseAdressesAfterLoad
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterFields = 'IdAdresse;'
    PrepareDictionary = True
    Left = 88
    Top = 156
  end
  object BADR: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update HECadr50'
      'set'
      '  IDadresse = :IDadresse,'
      '  CODEREGION = :CODEREGION,'
      '  denomination = :denomination,'
      'nom=:nom,'
      'prenom=:prenom,'
      'commune=:commune,'
      'codepostal=:codepostal'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ'
      '')
    DeleteSQL.Strings = (
      'delete from Hecadr50'
      'where'
      '  IDadresse = :OLD_IDadresse'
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
      
        'select * from hecadr50 where (coderegion <> '#39#39') and (not codereg' +
        'ion is null)')
    AfterScroll = BADR_AfterScroll
    BeforeOpen = BADR_BeforeOpen
    OnCalcFields = BADR_CalcFields
    Left = 16
    Top = 8
    object BADRLibelleAffichage: TFIBStringField
      FieldKind = fkCalculated
      FieldName = 'LibelleAffichage'
      Size = 80
      Transliterate = False
      EmptyStrToNull = True
      Calculated = True
    end
    object BADRCPCommune: TFIBStringField
      FieldKind = fkCalculated
      FieldName = 'CPCommune'
      Size = 60
      Transliterate = False
      EmptyStrToNull = True
      Calculated = True
    end
    object BADRidadresse: TIntegerField
      FieldName = 'idadresse'
    end
    object BADRdenomination: TFIBStringField
      FieldName = 'denomination'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRnom: TFIBStringField
      FieldName = 'nom'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRprenom: TFIBStringField
      FieldName = 'prenom'
      Size = 30
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRcommune: TFIBStringField
      FieldName = 'commune'
      Size = 40
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRcodepostal: TFIBStringField
      FieldName = 'codepostal'
      Size = 5
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRtelephone: TFIBStringField
      FieldName = 'telephone'
      Size = 18
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRtelecopie: TFIBStringField
      FieldName = 'telecopie'
      Size = 18
      Transliterate = False
      EmptyStrToNull = True
    end
    object BADRportable: TStringField
      FieldName = 'portable'
      Size = 18
    end
  end
end
