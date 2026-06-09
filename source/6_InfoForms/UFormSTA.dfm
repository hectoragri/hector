inherited FormSTA: TFormSTA
  Left = 392
  Top = 188
  Caption = 'Info Stade Betterave'
  ClientHeight = 581
  ClientWidth = 981
  ExplicitWidth = 981
  ExplicitHeight = 581
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 981
    ExplicitWidth = 981
    inherited Wizard1: TWizard
      Width = 792
      ExplicitLeft = 216
      ExplicitWidth = 306
    end
    inherited DBText1: TDBText
      Left = 260
      ExplicitLeft = 260
    end
  end
  object Panel2: TPanel [1]
    Left = 0
    Top = 26
    Width = 981
    Height = 555
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object splStades: TJvNetscapeSplitter
      Left = 0
      Top = 156
      Width = 981
      Height = 9
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
    end
    object grDSA: TDBControlGrid
      Left = 0
      Top = 18
      Width = 981
      Height = 138
      Cursor = crHandPoint
      Align = alTop
      DataSource = SSTA
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
      AutoSizeColumnIndex = 1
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
    object NavigSTA: TDBNavigator
      Left = 0
      Top = 0
      Width = 981
      Height = 18
      DataSource = SSTA
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Flat = True
      Kind = dbnHorizontal
      TabOrder = 1
      BeforeAction = NavigSTABeforeAction
    end
    object Panel1: TPanel
      Left = 0
      Top = 165
      Width = 981
      Height = 20
      Align = alTop
      TabOrder = 2
      object NavigDTA: TDBNavigator
        Left = 186
        Top = 1
        Width = 794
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
          Width = 42
          Height = 16
          Align = alLeft
          Caption = 'Total : '
          ExplicitHeight = 13
        end
        object EdtSetTotal: TEdit
          Left = 43
          Top = 1
          Width = 141
          Height = 16
          Align = alClient
          Alignment = taCenter
          Enabled = False
          TabOrder = 0
          ExplicitHeight = 21
        end
      end
    end
    object Gr2: TDBControlGrid
      Left = 0
      Top = 185
      Width = 981
      Height = 370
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
      TabOrder = 3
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
          Width = 843
          Visible = True
        end>
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'InfoSTA'
    Panels = <
      item
        Control = splStades
        SavePosition = True
        SaveVisible = False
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
        Control = Gr2
        SavePosition = True
        SaveVisible = False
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
        Control = NavigDTA
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grDSA
        SavePosition = True
        SaveVisible = False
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
        Control = NavigSTA
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 348
    Top = 332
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
    Top = 361
  end
  object DTA: TCtnHECDTA50
    CreateDataset = True
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = True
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
    Left = 77
    Top = 453
  end
  object SetSTA: TCtnDataSet
    CtnObject = STA
    Active = True
    AfterInsert = SetSTAAfterInsert
    AfterScroll = SetSTAAfterScroll
    Left = 113
    Top = 353
  end
  object SetDTA: TCtnDataSet
    CtnObject = DTA
    Active = True
    AfterInsert = SetSTAAfterInsert
    Left = 113
    Top = 453
  end
  object SSTA: TDataSource
    DataSet = SetSTA
    Left = 149
    Top = 353
  end
  object SDTA: TDataSource
    DataSet = SetDTA
    Left = 149
    Top = 453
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
    Top = 427
  end
  object MSTA: TMasterCtnHecSTA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = CtnListSta
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 78
    Top = 306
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
    Top = 330
  end
  object DBSumList: TDBSumList
    SumCollection = <
      item
        GroupOperation = goSum
        FieldName = 'Effectif'
      end>
    DataSet = SetDTA
    Left = 400
    Top = 333
  end
  object MDTA: TMasterCtnHecDTA50
    CreateDataset = False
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
    Left = 80
    Top = 408
  end
end
