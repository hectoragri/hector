inherited formCovariables: TformCovariables
  Caption = 'Information covariables'
  ExplicitWidth = 320
  ExplicitHeight = 396
  PixelsPerInch = 96
  TextHeight = 13
  object PnPrincipal: TPanel [1]
    Left = 0
    Top = 26
    Width = 420
    Height = 370
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 120
      Width = 420
      Height = 10
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitWidth = 250
    end
    object DBControlGridVert1: TDBControlGridVert
      Left = 0
      Top = 0
      Width = 420
      Height = 120
      Align = alTop
      ColumnProportion = 50
      DataSource = SMCOV
      DefaultDrawing = False
      Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      AutoCreateControls = True
      UseHistoryCombobox = True
      ColorReadOnly = clWindow
    end
    object DBControlGrid1: TDBControlGrid
      Left = 0
      Top = 130
      Width = 420
      Height = 240
      Cursor = crHandPoint
      Align = alClient
      DataSource = SCOV
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
      ParentFont = False
      TabOrder = 1
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      ClearSelection = False
      MultiSelect = True
      SelectColumnsDialogStrings.Caption = 'Select columns'
      SelectColumnsDialogStrings.OK = '&OK'
      SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
      EditControls = <>
      RowsHeight = 17
      TitleRowHeight = 17
      AutoCreateControls = True
      UseHistoryCombobox = True
      ColorL = clWindow
      ColorH = clBtnFace
      ColorI = clWindow
      TwoColor = False
      ColorLeave = clBlack
      ColorEnter = clBlack
      EnterMovekey = True
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = DBControlGridVert1
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = DBControlGrid1
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
  object SetMCOV: TCtnDataSet
    CtnObject = MCOV
    Active = True
    Left = 224
    Top = 220
  end
  object SMCOV: TDataSource
    DataSet = SetMCOV
    Left = 252
    Top = 220
  end
  object CtnListCOV: TCtnObjectList
    CtnMaster = MCOV
    CtnDetail = cov
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 168
    Top = 234
  end
  object SetCOV: TCtnDataSet
    CtnObject = cov
    Active = True
    Left = 224
    Top = 260
  end
  object SCOV: TDataSource
    DataSet = SetCOV
    Left = 252
    Top = 260
  end
  object MCOV: TMasterCtnHECCovariables
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetMCOV
    CtnList = CtnListCOV
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 192
    Top = 216
  end
  object cov: TCtnHECCovariables
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetCOV
    CtnParentList = CtnListCOV
    LoadResult = True
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdObj = 0
    _06_IDRECORD = 0
    _10_IdCovariables = 0
    _12_Integer_Value = 0
    PrepareDictionary = True
    CtnMasterSource = MCOV
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 192
    Top = 264
  end
end
