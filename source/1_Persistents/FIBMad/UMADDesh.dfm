object MADDesh: TMADDesh
  OldCreateOrder = False
  Height = 469
  Width = 520
  object BDesh: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update hecbetdes50'
      'set'
      '  IDENTOBJ = :IDENTOBJ,'
      '  IDOBJLOC = :IDOBJLOC,'
      '  IDTRAITEMENT = :IDTRAITEMENT,'
      '  IdTypDes =:idtypdes,'
      '  IDRECORD = :IDRECORD,'
      '  IDQUESTIONNAIRE = :IDQUESTIONNAIRE,'
      '  DATECREATION = :DATECREATION,'
      '  IDAUTEUR = :IDAUTEUR,'
      '  IDTRIBU = :IDTRIBU,'
      '  SELECTIVITE = :SELECTIVITE,'
      '  EFFICACITE = :EFFICACITE,'
      '  CODEREGION = :CODEREGION,'
      '  PROFILCOMPO = :PROFILCOMPO,'
      '  commentaire = :commentaire'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLOC = :OLD_IDOBJLOC and'
      '  IDTRAITEMENT = :OLD_IDTRAITEMENT and'
      ' idtypdes =:old_idtypdes')
    DeleteSQL.Strings = (
      'delete from hecbetdes50'
      'where'
      '  IDENTOBJ = :OLD_IDENTOBJ and'
      '  IDOBJLOC = :OLD_IDOBJLOC and'
      '  IDTRAITEMENT = :OLD_IDTRAITEMENT and'
      '  idtypdes=:old_idtypdes')
    InsertSQL.Strings = (
      'insert into hecbetdes50'
      
        '  (IDENTOBJ, IDOBJLOC, IDTRAITEMENT,idtypdes, IDRECORD, IDQUESTI' +
        'ONNAIRE, DATECREATION, '
      '   IDAUTEUR, IDTRIBU, SELECTIVITE, EFFICACITE,  CODEREGION, '
      '   PROFILCOMPO, commentaire)'
      'values'
      
        '  (:IDENTOBJ, :IDOBJLOC, :IDTRAITEMENT, :idtypdes,:IDRECORD, :ID' +
        'QUESTIONNAIRE, :DATECREATION, '
      '   :IDAUTEUR, :IDTRIBU, :SELECTIVITE, :EFFICACITE, '
      '   :CODEREGION, :PROFILCOMPO, :commentaire)')
    SelectSQL.Strings = (
      'select * from HECBEtdes50 where coderegion=:coderegion'
      '')
    AfterScroll = BDeshAfterScroll
    OnCalcFields = BDeshCalcFields
    Left = 24
    Top = 48
    object BDeshIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      EmptyStrToNull = True
    end
    object BDeshIDOBJLOC: TIntegerField
      FieldName = 'IDOBJLOC'
    end
    object BDeshIDTRAITEMENT: TIntegerField
      FieldName = 'IDTRAITEMENT'
    end
    object BDeshIDTYPDES: TIntegerField
      FieldName = 'IDTYPDES'
    end
    object BDeshIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
    end
    object BDeshIDQUESTIONNAIRE: TIntegerField
      FieldName = 'IDQUESTIONNAIRE'
    end
    object BDeshDATECREATION: TDateTimeField
      FieldName = 'DATECREATION'
    end
    object BDeshIDAUTEUR: TIntegerField
      FieldName = 'IDAUTEUR'
    end
    object BDeshIDTRIBU: TIntegerField
      FieldName = 'IDTRIBU'
    end
    object BDeshSELECTIVITE: TFloatField
      FieldName = 'SELECTIVITE'
    end
    object BDeshEFFICACITE: TFloatField
      FieldName = 'EFFICACITE'
    end
    object BDeshCODEREGION: TFIBStringField
      FieldName = 'CODEREGION'
      Size = 1
      EmptyStrToNull = True
    end
    object BDeshPROFILCOMPO: TIntegerField
      FieldName = 'PROFILCOMPO'
    end
    object BDeshCOMMENTAIRE: TMemoField
      FieldName = 'COMMENTAIRE'
      BlobType = ftMemo
      Size = 8
    end
    object BDeshTribu: TStringField
      FieldKind = fkCalculated
      FieldName = 'Tribu'
      Size = 30
      Calculated = True
    end
    object BDeshNiveauTraitement: TStringField
      FieldKind = fkCalculated
      FieldName = 'NiveauTraitement'
      Size = 30
      Calculated = True
    end
  end
  object SBDesh: TDataSource
    DataSet = BDesh
    Left = 64
    Top = 48
  end
  object BETDES: TCtnHECBETDES50
    CreateDataset = True
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setBETDES
    CtnList = LPRO
    ReadWrite = True
    _00_IDENTOBJ = '0'
    _01_IDOBJLOC = 0
    _02_IDTRAITEMENT = 0
    _03_IdTypDes = 0
    _04_IDRECORD = 0
    _05_IDQUESTIONNAIRE = 0
    _07_IDAUTEUR = 0
    _08_IDTRIBU = 0
    _12_PROFILCOMPO = 0
    PrepareDictionary = True
    Left = 224
    Top = 8
  end
  object setBETDES: TCtnDataSet
    CtnObject = BETDES
    Active = True
    Left = 280
    Top = 8
  end
  object SBETDES: TDataSource
    DataSet = setBETDES
    Left = 336
    Top = 8
  end
  object LPRO: TCtnObjectList
    CtnMaster = BETDES
    CtnDetail = PRO
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 184
    Top = 40
  end
  object PRO: TCtnHECPRO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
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
    CtnMasterSource = BETDES
    CtnMasterFields = 'IDENTOBJ;IDOBJLOC;IDTRAITEMENT;'
    Left = 224
    Top = 80
  end
  object setPRO: TCtnDataSet
    CtnObject = PRO
    Active = True
    AfterInsert = setPROAfterInsert
    Left = 264
    Top = 80
  end
  object SPRO: TDataSource
    DataSet = setPRO
    Left = 304
    Top = 80
  end
  object BDeshIBU: TpFIBDataSet
    SelectSQL.Strings = (
      'select distinct IdTribu  from hecbetibu50')
    AfterScroll = BDeshIBUAfterScroll
    BeforeScroll = BDeshIBUBeforeScroll
    OnCalcFields = BDeshIBUCalcFields
    Left = 40
    Top = 184
    object BDeshIBUCodeRegion2: TStringField
      FieldKind = fkCalculated
      FieldName = 'CodeRegionPropose'
      Size = 1
      Calculated = True
    end
    object BDeshIBUCodeRegion: TStringField
      FieldKind = fkCalculated
      FieldName = 'CodeRegionSelect'
      Size = 1
      Calculated = True
    end
    object BDeshIBUIDTRIBU: TIntegerField
      FieldName = 'IDTRIBU'
    end
    object BDeshIBUNomTribu: TStringField
      FieldKind = fkCalculated
      FieldName = 'NomTribu'
      Size = 30
      Calculated = True
    end
  end
  object SBDeshIBU: TDataSource
    DataSet = BDeshIBU
    Left = 96
    Top = 184
  end
  object MSelMelRegion: TMasterCtnSelectMelange
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LSelMelRegion
    LoadResult = True
    ReadWrite = True
    _03_IdTribu = 0
    Left = 240
    Top = 144
  end
  object SelMelRegion: TCtnSelectMelange
    CreateDataset = True
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetSelMelRegion
    CtnParentList = LSelMelRegion
    ReadWrite = True
    _01_CodeRegionPropose = '0'
    _02_CodeRegionSelect = '0'
    _03_IdTribu = 0
    _04_IDRECORD = 0
    _06_IDTYPDES = 0
    _07_IDTRAITEMENT = 0
    _08_IDSTADEMIN = 0
    _09_IDSTADEMAX = 0
    _13_SELECTED = False
    _14_PROFILCOMPO = 0
    _15_IDOBJLOC = 0
    PrepareDictionary = True
    CtnMasterSource = MSelMelRegion
    CtnMasterFields = 'CodeRegionPropose;CodeRegionSelect;IdTribu;'
    Left = 240
    Top = 208
  end
  object LSelMelRegion: TCtnObjectList
    CtnMaster = MSelMelRegion
    CtnDetail = SelMelRegion
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 184
    Top = 184
  end
  object SetSelMelRegion: TCtnDataSet
    CtnObject = SelMelRegion
    Active = True
    AfterScroll = SetSelMelRegionAfterScroll
    OnCalcFields = SetSelMelRegionCalcFields
    Left = 320
    Top = 208
    object SetSelMelRegionIDTRAITEMENT: TIntegerField
      DisplayLabel = 'Niveau traitement'
      FieldName = 'IDTRAITEMENT'
    end
    object SetSelMelRegionNomStadeMin: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'NomStadeMin'
      Size = 40
      Calculated = True
    end
    object SetSelMelRegionNomStadeMax: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'NomStadeMax'
      Size = 40
      Calculated = True
    end
    object SetSelMelRegionMELRED: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'Traitement'
      DisplayWidth = 40
      FieldName = 'MELRED'
      Size = 41
    end
    object SetSelMelRegionEFFICACITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Efficacit'#233
      FieldName = 'EFFICACITE'
      Precision = 8
    end
    object SetSelMelRegionSELECTIVITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Selectivit'#233
      FieldName = 'SELECTIVITE'
      Precision = 8
    end
    object SetSelMelRegionSELECTED: TBooleanField
      DisplayLabel = 'S'#233'lectionn'#233
      DisplayWidth = 30
      FieldName = 'SELECTED'
      DisplayValues = 'Oui;Non'
    end
    object SetSelMelRegionIDENTOBJ: TStringField
      FieldName = 'IDENTOBJ'
      Visible = False
      Size = 9
    end
    object SetSelMelRegionIDOBJLOC: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IDOBJLOC'
      Visible = False
    end
    object SetSelMelRegionIDTYPDES: TIntegerField
      FieldName = 'IDTYPDES'
      Visible = False
    end
    object SetSelMelRegionIdStadeMin: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Stade adventice min'
      FieldName = 'IdStadeMin'
      Visible = False
    end
    object SetSelMelRegionIdStadeMax: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Stade adventice max'
      FieldName = 'IdStadeMax'
      Visible = False
    end
    object SetSelMelRegionIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
      Visible = False
    end
    object SetSelMelRegionIdTribu: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdTribu'
      Visible = False
    end
    object SetSelMelRegionCodeRegionPropose: TStringField
      FieldName = 'CodeRegionPropose'
      Visible = False
      Size = 1
    end
    object SetSelMelRegionCodeRegionSelect: TStringField
      FieldName = 'CodeRegionSelect'
      Visible = False
      Size = 1
    end
    object SetSelMelRegionPROFILCOMPO: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'PROFILCOMPO'
      Visible = False
    end
  end
  object SSelMelRegion: TDataSource
    DataSet = SetSelMelRegion
    Left = 408
    Top = 208
  end
  object MSelMelParis: TMasterCtnSelectMelange
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LSelMelParis
    LoadResult = True
    ReadWrite = True
    _03_IdTribu = 0
    Left = 232
    Top = 272
  end
  object SelMelParis: TCtnSelectMelange
    CreateDataset = True
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetSelMelParis
    CtnParentList = LSelMelParis
    ReadWrite = True
    _03_IdTribu = 0
    _04_IDRECORD = 0
    _06_IDTYPDES = 0
    _07_IDTRAITEMENT = 0
    _08_IDSTADEMIN = 0
    _09_IDSTADEMAX = 0
    _13_SELECTED = False
    _14_PROFILCOMPO = 0
    _15_IDOBJLOC = 0
    PrepareDictionary = True
    CtnMasterSource = MSelMelParis
    CtnMasterFields = 'CodeRegionPropose;CodeRegionSelect;IdTribu;'
    Left = 232
    Top = 336
  end
  object LSelMelParis: TCtnObjectList
    CtnMaster = MSelMelParis
    CtnDetail = SelMelParis
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 176
    Top = 304
  end
  object SetSelMelParis: TCtnDataSet
    CtnObject = SelMelParis
    Active = True
    AfterScroll = SetSelMelParisAfterScroll
    OnCalcFields = SetSelMelParisCalcFields
    Left = 312
    Top = 336
    object SetSelMelParisCodeRegionPropose: TStringField
      FieldName = 'CodeRegionPropose'
      Visible = False
      Size = 1
    end
    object SetSelMelParisCodeRegionSelect: TStringField
      FieldName = 'CodeRegionSelect'
      Visible = False
      Size = 1
    end
    object SetSelMelParisIdTribu: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdTribu'
      Visible = False
    end
    object SetSelMelParisIDRECORD: TIntegerField
      FieldName = 'IDRECORD'
      Visible = False
    end
    object SetSelMelParisIDENTOBJ: TStringField
      FieldName = 'IDENTOBJ'
      Visible = False
      Size = 9
    end
    object SetSelMelParisIDTYPDES: TIntegerField
      FieldName = 'IDTYPDES'
      Visible = False
    end
    object SetSelMelParisIDTRAITEMENT: TIntegerField
      DisplayLabel = 'Niveau traitement'
      FieldName = 'IDTRAITEMENT'
    end
    object SetSelMelParisIDSTADEMIN: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Stade adventice min'
      FieldName = 'IDSTADEMIN'
      Visible = False
    end
    object SetSelMelParisIDSTADEMAX: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Stade adventice max'
      FieldName = 'IDSTADEMAX'
      Visible = False
    end
    object SetSelMelParisMELRED: TStringField
      Alignment = taRightJustify
      DisplayLabel = 'Traitement'
      DisplayWidth = 40
      FieldName = 'MELRED'
      Size = 41
    end
    object SetSelMelParisEFFICACITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Efficacit'#233
      FieldName = 'EFFICACITE'
      Precision = 8
    end
    object SetSelMelParisSELECTIVITE: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Selectivit'#233
      FieldName = 'SELECTIVITE'
      Precision = 8
    end
    object SetSelMelParisSELECTED: TBooleanField
      DisplayLabel = 'S'#233'lectionn'#233
      DisplayWidth = 30
      FieldName = 'SELECTED'
      DisplayValues = 'Oui;Non'
    end
    object SetSelMelParisPROFILCOMPO: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'PROFILCOMPO'
      Visible = False
    end
    object SetSelMelParisIDOBJLOC: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IDOBJLOC'
      Visible = False
    end
    object SetSelMelParisNomStadeMin: TStringField
      FieldKind = fkCalculated
      FieldName = 'NomStadeMin'
      Size = 40
      Calculated = True
    end
    object SetSelMelParisNomStadeMax: TStringField
      FieldKind = fkCalculated
      FieldName = 'NomStadeMax'
      Size = 40
      Calculated = True
    end
  end
  object SSelMelParis: TDataSource
    DataSet = SetSelMelParis
    Left = 392
    Top = 344
  end
  object MMAC: TMasterCtnHECMAC50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LMAC
    ReadWrite = True
    Left = 416
    Top = 32
  end
  object MAC: TCtnHECMAC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LMAC
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDMATIEREACTIVE = 0
    _06_IDUNITE = 0
    PrepareDictionary = False
    CtnMasterSource = MMAC
    CtnMasterFields = 'IDENTOBJ;'
    Left = 416
    Top = 80
  end
  object LMAC: TCtnObjectList
    CtnMaster = MMAC
    CtnDetail = MAC
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 384
    Top = 56
  end
  object MAT: TCtnHECMAT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _00_IDENTOBJ = 0
    _01_IDRECORD = 0
    _05_IDFamille = 0
    _10_RangProfil = 0
    _11_Code_AgriTox = 0
    PrepareDictionary = False
    CtnMasterSource = MAC
    CtnMasterFields = 'IDMATIEREACTIVE;'
    Left = 416
    Top = 128
  end
  object FIBDSDoseProduit: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from betsy_selectmelange('#39'P'#39','#39'P'#39', 57005072, 0)')
    AutoCalcFields = False
    Left = 56
    Top = 296
  end
  object FIBDSDoseProduitBis: TpFIBDataSet
    Left = 56
    Top = 360
  end
end
