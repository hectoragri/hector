inherited DetFILTRE: TDetFILTRE
  Caption = 'Detail FILTRE'
  ClientHeight = 428
  ClientWidth = 526
  ExplicitWidth = 542
  ExplicitHeight = 466
  PixelsPerInch = 96
  TextHeight = 13
  object JvNetscapeSplitter1: TJvNetscapeSplitter [0]
    Left = 0
    Top = 160
    Width = 526
    Height = 10
    Cursor = crVSplit
    Align = alBottom
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
    ExplicitTop = 204
  end
  inherited Bord: TPanel
    Width = 526
    ExplicitWidth = 526
    inherited Wizard1: TWizard
      Width = 337
      ExplicitWidth = 337
    end
    inherited Indic: TLabel
      Width = 42
      Caption = 'Filtre'
      ExplicitWidth = 42
    end
  end
  object grBrFiltre: TDBControlGrid [2]
    Left = 0
    Top = 44
    Width = 526
    Height = 116
    Cursor = crHandPoint
    Align = alClient
    DataSource = MADFiltre.dsfiltre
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
        FieldName = 'NomFiltre'
        Width = 509
        Visible = True
      end>
  end
  object grFiltre: TDBControlGridVert [3]
    Left = 0
    Top = 170
    Width = 526
    Height = 258
    Align = alBottom
    ColumnProportion = 50
    DataSource = MADFiltre.dsfiltre
    DefaultDrawing = False
    Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 2
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
  end
  object Navig: TDBNavigator [4]
    Left = 0
    Top = 26
    Width = 526
    Height = 18
    DataSource = MADFiltre.dsfiltre
    VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost]
    Align = alTop
    Flat = True
    Kind = dbnHorizontal
    TabOrder = 3
    BeforeAction = NavigBeforeAction
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = JvNetscapeSplitter1
        SavePosition = True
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
        Control = Navig
        SavePosition = True
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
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
        Control = grBrFiltre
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
        Control = grFiltre
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 416
    Top = 88
  end
end
