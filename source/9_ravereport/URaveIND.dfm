inherited RaveIND: TRaveIND
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 206
  Width = 315
  inherited RvRenderRTF: TRvRenderRTF
    Left = 232
    Top = 32
  end
  inherited RvRenderPreview: TRvRenderPreview
    Left = 136
    Top = 32
  end
  inherited RvRenderPrinter: TRvRenderPrinter
    Active = True
    Left = 40
    Top = 80
  end
  inherited RAPPORT: TRvProject
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\RaveIND.rav'
    Left = 40
    Top = 32
  end
  object RvIND: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    OnValidateRow = RvINDValidateRow
    DisableDataSource = False
    DataSet = QIndemnite
    Left = 232
    Top = 80
  end
  object DsIndemnite: TDataSource
    DataSet = QIndemnite
    Left = 136
    Top = 80
  end
  object dsDetIND: TDataSource
    DataSet = QdetIND
    Left = 136
    Top = 129
  end
  object QdetIND: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT distinct bib.IDENTOBJ, bib.ANNEE,'
      'bib.CODEPROTOCOLE,bib.codeIMPLANTATION, bib.CODEREGION,'
      'bib.LIEUESSAI, bib.RUBRIQUE, bib.TYPEEXPERIMENTATION,'
      'bib.TYPEESSAI, bib.IDENTOBJEX,'
      ''
      'ind.idmodereception,ind.IDmoderecolte, ind.Indemprop,'
      'ind.indempaye,ind.nbparc,ind.nbechant,'
      'adr.DENOMINATION, adr.NOM, adr.PRENOM,'
      'adr.InfoAdresse,adr.CODEPOSTAL, adr.COMMUNE'
      ''
      'FROM HECBIB50 bib'
      '   INNER JOIN HECLOC50 loc'
      '   ON  (bib.IDENTOBJ = loc.IDENTOBJ and'
      
        '        loc.IdInformation=3200234 and loc.idproprietaire=3100318' +
        ')'
      '   INNER JOIN HECIND50 ind'
      '   ON  (ind.IDENTOBJ = loc.IDENTOBJ)'
      '   INNER JOIN HECEXP50 exp'
      '   ON  (bib.IDENTOBJEX = exp.IDENTOBJ)'
      '   INNER JOIN HECADR50 adr'
      '   ON  (exp.IDPAIEMENT = adr.IDADRESSE)'
      'where'
      '  bib.coderegion=:coderegion and bib.annee=:annee '
      
        '  order by bib.coderegion,bib.identobjex, bib.codeprotocole,bib.' +
        'codeimplantation')
    OnCalcFields = QdetINDCalcFields
    DataSource = DsIndemnite
    Left = 184
    Top = 129
    WaitEndMasterScroll = True
    oCacheCalcFields = True
    object QdetINDDENOMINATION: TFIBStringField
      FieldName = 'DENOMINATION'
      Size = 40
      EmptyStrToNull = True
    end
    object QdetINDNOM: TFIBStringField
      FieldName = 'NOM'
      Size = 40
      EmptyStrToNull = True
    end
    object QdetINDPRENOM: TFIBStringField
      FieldName = 'PRENOM'
      Size = 30
      EmptyStrToNull = True
    end
    object QdetINDCODEPOSTAL: TFIBStringField
      FieldName = 'CODEPOSTAL'
      Size = 5
      EmptyStrToNull = True
    end
    object QdetINDCOMMUNE: TFIBStringField
      FieldName = 'COMMUNE'
      Size = 40
      EmptyStrToNull = True
    end
    object QdetINDCODEPROTOCOLE: TFIBStringField
      FieldName = 'CODEPROTOCOLE'
      Size = 3
      EmptyStrToNull = True
    end
    object QdetINDANNEE: TFIBStringField
      FieldName = 'ANNEE'
      Size = 4
      EmptyStrToNull = True
    end
    object QdetINDCODEIMPLANTATION: TFIBStringField
      FieldName = 'CODEIMPLANTATION'
      Size = 1
      EmptyStrToNull = True
    end
    object QdetINDCODEREGION: TFIBStringField
      FieldName = 'CODEREGION'
      Size = 1
      EmptyStrToNull = True
    end
    object QdetINDLIEUESSAI: TFIBStringField
      FieldName = 'LIEUESSAI'
      Size = 30
      EmptyStrToNull = True
    end
    object QdetINDRUBRIQUE: TFIBStringField
      FieldName = 'RUBRIQUE'
      Size = 30
      EmptyStrToNull = True
    end
    object QdetINDTYPEEXPERIMENTATION: TFIBStringField
      FieldName = 'TYPEEXPERIMENTATION'
      Size = 60
      EmptyStrToNull = True
    end
    object QdetINDTYPEESSAI: TFIBStringField
      FieldName = 'TYPEESSAI'
      Size = 60
      EmptyStrToNull = True
    end
    object QdetINDIDENTOBJEX: TFIBStringField
      FieldName = 'IDENTOBJEX'
      Size = 8
      EmptyStrToNull = True
    end
    object QdetINDIDMODERECEPTION: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDMODERECEPTION'
    end
    object QdetINDIDMODERECOLTE: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDMODERECOLTE'
    end
    object QdetINDINDEMPROP: TFIBFloatField
      FieldName = 'INDEMPROP'
    end
    object QdetINDINDEMPAYE: TFIBFloatField
      FieldName = 'INDEMPAYE'
    end
    object QdetINDcodeEssai: TStringField
      FieldKind = fkCalculated
      FieldName = 'codeEssai'
      Size = 100
      Calculated = True
    end
    object QdetINDCodepttCommune: TStringField
      FieldKind = fkCalculated
      FieldName = 'CodepttCommune'
      Size = 200
      Calculated = True
    end
    object QdetINDModeRecolte: TStringField
      FieldKind = fkCalculated
      FieldName = 'ModeRecolte'
      Size = 100
      Calculated = True
    end
    object QdetINDStation: TStringField
      FieldKind = fkCalculated
      FieldName = 'Station'
      Size = 200
      Calculated = True
    end
    object QdetINDExperimentation: TStringField
      DisplayWidth = 255
      FieldKind = fkCalculated
      FieldName = 'Experimentation'
      Size = 255
      Calculated = True
    end
  end
  object RvDetIND: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    DisableDataSource = False
    DataSet = QdetIND
    Left = 232
    Top = 129
  end
  object QIndemnite: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT DISTINCT  bib.IDENTOBJEX,'
      'adr.DENOMINATION, adr.NOM, adr.PRENOM,'
      'adr.InfoAdresse,adr.CODEPOSTAL, adr.COMMUNE'
      ''
      'FROM HECBIB50 bib'
      '   INNER JOIN HECLOC50 loc'
      '   ON  (bib.IDENTOBJ = loc.IDENTOBJ and'
      
        '        loc.IdInformation=3200234 and loc.idproprietaire=3100318' +
        ')'
      '   INNER JOIN HECIND50 ind'
      '   ON  (ind.IDENTOBJ = loc.IDENTOBJ)'
      '   INNER JOIN HECEXP50 exp'
      '   ON  (bib.IDENTOBJEX = exp.IDENTOBJ)'
      '   INNER JOIN HECADR50 adr'
      '   ON  (exp.IDPAIEMENT = adr.IDADRESSE)'
      'where'
      '  bib.coderegion=:coderegion and bib.annee=:annee'
      
        'order by bib.coderegion,bib.identobjex, bib.codeprotocole,bib.co' +
        'deimplantation')
    OnCalcFields = QIndemniteCalcFields
    Left = 184
    Top = 80
    object QIndemniteDENOMINATION: TStringField
      DisplayWidth = 40
      FieldName = 'DENOMINATION'
      Size = 40
    end
    object QIndemniteNOM: TStringField
      DisplayWidth = 40
      FieldName = 'NOM'
      Size = 40
    end
    object QIndemnitePRENOM: TStringField
      DisplayWidth = 25
      FieldName = 'PRENOM'
      Size = 25
    end
    object QIndemniteCODEPOSTAL: TStringField
      DisplayWidth = 5
      FieldName = 'CODEPOSTAL'
      Size = 5
    end
    object QIndemniteCOMMUNE: TStringField
      DisplayWidth = 40
      FieldName = 'COMMUNE'
      Size = 40
    end
    object QIndemniteNomPrenom: TStringField
      DisplayWidth = 60
      FieldKind = fkCalculated
      FieldName = 'NomPrenom'
      Size = 60
      Calculated = True
    end
    object QIndemniteExperimentation: TStringField
      DisplayWidth = 65
      FieldKind = fkCalculated
      FieldName = 'Experimentation'
      Size = 65
      Calculated = True
    end
    object QIndemniteCodeEssai: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'CodeEssai'
      Size = 5
      Calculated = True
    end
    object QIndemniteCodePttCommune: TStringField
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CodePttCommune'
      Size = 36
      Calculated = True
    end
    object QIndemniteINFOADRESSE: TMemoField
      DisplayWidth = 10
      FieldName = 'INFOADRESSE'
      BlobType = ftMemo
      Size = 8
    end
    object QIndemniteidentobjex: TStringField
      FieldName = 'identobjex'
      Size = 8
    end
  end
end
