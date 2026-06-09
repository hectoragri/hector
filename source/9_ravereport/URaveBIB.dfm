inherited RaveBIB: TRaveBIB
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 314
  inherited RvRenderPreview: TRvRenderPreview
    Active = True
    Left = 152
    Top = 64
  end
  inherited RAPPORT: TRvProject
    LoadDesigner = True
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\RaveBIB.rav'
  end
  object dsBIB: TDataSource
    AutoEdit = False
    DataSet = QBIB
    Left = 152
    Top = 120
  end
  object QBIB: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT FIRST(51)  * FROM HECBIB50')
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.UpdateOnlyModifiedFields = True
    AutoUpdateOptions.AutoParamsToFields = True
    AutoUpdateOptions.UseReturningFields = [rfAll, rfKeyFields]
    AutoUpdateOptions.UseRowsClause = True
    AllowedUpdateKinds = []
    AutoCommit = True
    SQLScreenCursor = crHourGlass
    Left = 184
    Top = 120
    poUseLargeIntField = True
    poSupportUnicodeBlobs = True
    poAskRecordCount = True
    poEmptyStrToNull = False
    dcForceOpen = True
    oDontAutoClose = True
    oVisibleRecno = True
    oFetchAll = True
  end
  object RvBIB: TRvDataSetConnection
    FieldAliasList.Strings = (
      'IDENTOBJ')
    LocalFilter = False
    RuntimeVisibility = rtDeveloper
    OnValidateRow = RvBIBValidateRow
    DisableDataSource = False
    DataSet = QBIB
    Left = 224
    Top = 120
  end
  object dsTYP: TDataSource
    AutoEdit = False
    DataSet = QTYP
    Left = 152
    Top = 168
  end
  object QTYP: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT IdentObj,dateRealisation,nom'
      'FROM HECTYP50 O'
      'where O.IDENTOBJ=:IDENTOBJ')
    FilterOptions = [foCaseInsensitive]
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    AutoCommit = True
    DataSource = dsBIB
    DefaultFormats.DateTimeDisplayFormat = 'dd.mm.yyyy'
    Left = 184
    Top = 168
    poUseGuidField = True
    poSetRequiredFields = True
    poSetReadOnlyFields = True
    poApplyRepositary = True
    poAskRecordCount = True
    poEmptyStrToNull = False
    dcForceOpen = True
    oRefreshAfterPost = False
    oVisibleRecno = True
    oFetchAll = True
    object QTYPIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      ReadOnly = True
      Required = True
      Size = 8
      EmptyStrToNull = False
    end
    object QTYPDATEREALISATION: TFIBDateTimeField
      FieldName = 'DATEREALISATION'
      ReadOnly = True
      DisplayFormat = 'dd.mm.yyyy'
    end
    object QTYPNOM: TFIBStringField
      FieldName = 'NOM'
      ReadOnly = True
      Size = 60
      EmptyStrToNull = False
    end
  end
  object RvTYP: TRvDataSetConnection
    LocalFilter = False
    RuntimeVisibility = rtDeveloper
    DataSet = QTYP
    Left = 224
    Top = 168
  end
  object dsLOC: TDataSource
    AutoEdit = False
    DataSet = QLOC
    Left = 152
    Top = 216
  end
  object QLOC: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT'
      'IdentObj,IDObjLOC,DATEMODIFICATION,IDINFORMATION,'
      'DESCRIPTION,IDLOCALISATION,PROPRIETAIRE'
      'FROM HECLOC50 L'
      'WHERE'
      'L.IDENTOBJ=:IDENTOBJ')
    FilterOptions = [foCaseInsensitive]
    AutoUpdateOptions.AutoReWriteSqls = True
    AutoUpdateOptions.CanChangeSQLs = True
    AutoUpdateOptions.AutoParamsToFields = True
    OnCalcFields = QLOCCalcFields
    AutoCommit = True
    DataSource = dsBIB
    DefaultFormats.DateTimeDisplayFormat = 'dd.mm.yyyy'
    Left = 184
    Top = 216
    poUseGuidField = True
    poSetRequiredFields = True
    poSetReadOnlyFields = True
    poApplyRepositary = True
    poAskRecordCount = True
    poEmptyStrToNull = False
    dcForceOpen = True
    oFetchAll = True
    object QLOCIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      EmptyStrToNull = True
    end
    object QLOCIDOBJLOC: TFIBIntegerField
      FieldName = 'IDOBJLOC'
    end
    object QLOCDATEMODIFICATION: TFIBDateTimeField
      FieldName = 'DATEMODIFICATION'
      DisplayFormat = 'dd.mm.yyyy'
    end
    object QLOCDESCRIPTION: TFIBStringField
      FieldName = 'DESCRIPTION'
      Size = 40
      EmptyStrToNull = True
    end
    object QLOCIDINFORMATION: TIntegerField
      DefaultExpression = '0'
      FieldName = 'IDINFORMATION'
    end
    object QLOCIDLOCALISATION: TFIBIntegerField
      DefaultExpression = '0'
      FieldName = 'IDLOCALISATION'
    end
    object QLOCPROPRIETAIRE: TFIBStringField
      FieldName = 'PROPRIETAIRE'
      Size = 40
      EmptyStrToNull = True
    end
    object QLOCCALCREPORT: TStringField
      FieldKind = fkCalculated
      FieldName = 'CALCREPORT'
      Size = 300
      Calculated = True
    end
    object QLOCLIBTYPEINFO: TStringField
      FieldKind = fkCalculated
      FieldName = 'LIBTYPEINFO'
      Size = 200
      Calculated = True
    end
  end
  object RvLOC: TRvDataSetConnection
    LocalFilter = False
    RuntimeVisibility = rtDeveloper
    DataSet = QLOC
    Left = 224
    Top = 216
  end
end
