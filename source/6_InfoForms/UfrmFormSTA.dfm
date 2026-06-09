object frmStadesBetterave: TfrmStadesBetterave
  Left = 0
  Top = 0
  Width = 671
  Height = 524
  TabOrder = 0
  object splStades: TJvNetscapeSplitter
    Left = 0
    Top = 156
    Width = 671
    Height = 9
    Cursor = crVSplit
    Align = alTop
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
    ExplicitLeft = -310
    ExplicitWidth = 981
  end
  object Gr2: TDBControlGrid
    Left = 0
    Top = 185
    Width = 671
    Height = 339
    Cursor = crHandPoint
    Align = alClient
    BorderStyle = bsNone
    Color = clMoneyGreen
    DataSource = SDTA
    DefaultDrawing = False
    DrawingStyle = gdsGradient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
    ParentFont = False
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnDrawDataCell = Gr2DrawDataCell
    ClearSelection = False
    MultiSelect = True
    AutoSizeColumns = True
    AutoSizeColumnIndex = 1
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
    EnterMovekey = True
    Columns = <
      item
        Expanded = False
        FieldName = 'Effectif'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IdStade'
        Width = 533
        Visible = True
      end>
  end
  object Panel1: TPanel
    Left = 0
    Top = 165
    Width = 671
    Height = 20
    Align = alTop
    TabOrder = 2
    object NavigDTA: TDBNavigator
      Left = 186
      Top = 1
      Width = 484
      Height = 18
      DataSource = SDTA
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alClient
      Flat = True
      Kind = dbnHorizontal
      ConfirmDelete = False
      TabOrder = 0
      BeforeAction = NavigDTABeforeAction
    end
    object Panel3: TPanel
      Left = 1
      Top = 1
      Width = 185
      Height = 18
      Align = alLeft
      TabOrder = 1
      object lbTotal: TLabel
        Left = 1
        Top = 1
        Width = 34
        Height = 16
        Align = alLeft
        Caption = 'Total : '
        ExplicitHeight = 13
      end
      object EdtSetTotal: TEdit
        Left = 35
        Top = 1
        Width = 149
        Height = 16
        Align = alClient
        Alignment = taCenter
        Enabled = False
        TabOrder = 0
        ExplicitHeight = 21
      end
    end
  end
  object NavigSTA: TDBNavigator
    Left = 0
    Top = 0
    Width = 671
    Height = 18
    DataSource = SSTA
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
    Align = alTop
    Flat = True
    Kind = dbnHorizontal
    TabOrder = 3
    BeforeAction = NavigSTABeforeAction
  end
  object grDSA: TDBControlGrid
    Left = 0
    Top = 18
    Width = 671
    Height = 138
    Cursor = crHandPoint
    Align = alTop
    BorderStyle = bsNone
    DataSource = SSTA
    DefaultDrawing = False
    DrawingStyle = gdsGradient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clBlack
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
    ParentFont = False
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    ClearSelection = False
    MultiSelect = True
    AutoSizeColumns = True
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
    Columns = <
      item
        Expanded = False
        FieldName = 'DateRealisation'
        Width = 83
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Description'
        Width = 174
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IdStade'
        Width = 136
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Population'
        Width = 136
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'IdUnitePopulation'
        Width = 137
        Visible = True
      end>
  end
  object STA: TCtnHECSTA50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetSTA
    CtnParentList = CtnListSta
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdObjStade = 0
    _05_IdRecord = 0
    _10_IdStade = 0
    _30_IdUnitePopulation = 0
    PrepareDictionary = True
    CtnMasterSource = MSTA
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 77
    Top = 281
  end
  object SetSTA: TCtnDataSet
    CtnObject = STA
    Active = True
    AfterInsert = SetSTAAfterInsert
    AfterScroll = SetSTAAfterScroll
    Left = 113
    Top = 281
  end
  object SSTA: TDataSource
    DataSet = SetSTA
    Left = 149
    Top = 281
  end
  object CtnListATA: TCtnObjectList
    CtnMaster = MDTA
    CtnDetail = DTA
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 23
    Top = 363
  end
  object DTA: TCtnHECDTA50
    CreateDataset = True
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetDTA
    CtnParentList = CtnListATA
    ReadWrite = True
    _01_IdObjLoc = 0
    _10_IdObjStade = 0
    _20_IdObj = 0
    _30_IdRecord = 0
    _40_IdOrdre = 0
    _60_IdStade = 0
    PrepareDictionary = True
    CtnMasterSource = MDTA
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObjStade;'
    Left = 69
    Top = 397
  end
  object SetDTA: TCtnDataSet
    CtnObject = DTA
    Active = True
    Left = 105
    Top = 397
  end
  object SDTA: TDataSource
    DataSet = SetDTA
    Left = 149
    Top = 397
  end
  object LOC: TCtnHecloc50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _01_IdInformation = 0
    _02_IdObjLoc = 0
    _03_IdRecord = 0
    _06_IdProprietaire = 0
    _08_IdLocalisation = 0
    _10_Internet = False
    _11_IdAuteur = 0
    _12_IdObjLigne = 0
    _13_IdObjColonne = 0
    _14_IdObjBloc = 0
    _15_IdObjFacteur = 0
    _16_IdObjNiveau = 0
    _17_IdObjPlacette = 0
    _18_IdObjIndividu = 0
    _19_IdObjOrgane = 0
    _32_IdTypeAcces = 0
    _45_Valide = False
    PrepareDictionary = True
    Left = 136
    Top = 208
  end
  object MSTA: TMasterCtnHecSTA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = LOC
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    CtnList = CtnListSta
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 78
    Top = 210
  end
  object CtnListSta: TCtnObjectList
    CtnMaster = MSTA
    CtnDetail = STA
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 24
    Top = 234
  end
  object MDTA: TMasterCtnHecDTA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = STA
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObjStade;'
    CtnList = CtnListATA
    ReadWrite = True
    _01_IdObjLoc = 0
    _10_IdObjStade = 0
    Left = 72
    Top = 336
  end
end
