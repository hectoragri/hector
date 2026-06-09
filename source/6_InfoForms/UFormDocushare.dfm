inherited formDocushare: TformDocushare
  Caption = 'Infos documents Pacidoc'
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Wizard1: TWizard
      Width = 223
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 412
    Height = 164
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 1
    object GrDocushare: TDBControlGrid
      Left = 0
      Top = 18
      Width = 412
      Height = 146
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      DataSource = DDoc
      DefaultDrawing = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      ClearSelection = False
      MultiSelect = True
      SelectColumnsDialogStrings.Caption = 'Select columns'
      SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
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
    end
    object NAVIG: TDBNavigator
      Left = 0
      Top = 0
      Width = 412
      Height = 18
      DataSource = DDoc
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Flat = True
      TabOrder = 1
    end
  end
  object JPSplitter1: TJPSplitter [2]
    Left = 0
    Top = 190
    Width = 412
    Height = 4
    Cursor = crVSplit
    Orientation = soHorizontal
    LeftTopControl = Panel1
    RightBottomControl = WebDocushare
    LeftTopMargin = 20
    RightBottomMargin = 20
    BevelOuter = bvNone
  end
  object WebDocushare: TWebBrowser [3]
    Left = 0
    Top = 194
    Width = 412
    Height = 164
    Align = alClient
    TabOrder = 3
    ExplicitWidth = 404
    ControlData = {
      4C000000952A0000F31000000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  inherited IniManager: TIniManager
    NomSection = 'formDocushare'
    Panels = <
      item
        Control = Panel1
        SavePosition = True
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = GrDocushare
        SavePosition = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = NAVIG
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = WebDocushare
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
  object MDoc: TMasterCtnHECDocushare
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = CtnList
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 48
    Top = 90
  end
  object Docushare: TCtnHECDocushare
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDoc
    CtnParentList = CtnList
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    PrepareDictionary = True
    CtnMasterSource = MDoc
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 48
    Top = 122
  end
  object CtnList: TCtnObjectList
    CtnMaster = MDoc
    CtnDetail = Docushare
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 16
    Top = 106
  end
  object setDoc: TCtnDataSet
    CtnObject = Docushare
    Active = True
    AfterScroll = setDocAfterScroll
    Left = 88
    Top = 122
  end
  object DDoc: TDataSource
    DataSet = setDoc
    Left = 120
    Top = 122
  end
end
