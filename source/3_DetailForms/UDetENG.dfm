inherited detENG: TdetENG
  Left = 582
  Top = 310
  Caption = 'detENG'
  OldCreateOrder = True
  ExplicitWidth = 420
  ExplicitHeight = 396
  PixelsPerInch = 96
  TextHeight = 13
  object JPSplitter1: TJvNetscapeSplitter [0]
    Left = 0
    Top = 190
    Width = 404
    Height = 9
    Cursor = crVSplit
    Align = alTop
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
  end
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 62
      Caption = 'Engrais'
      ExplicitWidth = 62
    end
    inherited DBText1: TDBText
      DataField = 'NOM'
      DataSource = MADENR.SBENR
    end
  end
  object Gr: TDBControlGridVert [2]
    Left = 0
    Top = 26
    Width = 404
    Height = 164
    Align = alTop
    BorderStyle = bsNone
    Color = clWhite
    ColumnProportion = 50
    DataSource = MADENR.SENR
    DefaultDrawing = False
    Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
    Columns = <
      item
        Expanded = False
        FieldName = 'IdTypeAmendement'
        Visible = True
        ScrollBars = ssVertical
      end
      item
        Expanded = False
        FieldName = 'Nom'
        Visible = True
        ScrollBars = ssNone
      end
      item
        Expanded = False
        FieldName = 'IdSociete'
        Visible = True
        ScrollBars = ssNone
      end
      item
        Expanded = False
        FieldName = 'Description'
        Visible = True
        ScrollBars = ssNone
      end
      item
        Expanded = False
        FieldName = 'IdUnite'
        Visible = True
        ScrollBars = ssVertical
      end>
  end
  object Panel1: TPanel [3]
    Left = 0
    Top = 199
    Width = 404
    Height = 159
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 2
    ExplicitTop = 194
    ExplicitHeight = 164
    object NAVIG: TDBNavigator
      Left = 0
      Top = 0
      Width = 404
      Height = 18
      DataSource = MADENR.SDNR
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Flat = True
      Kind = dbnHorizontal
      TabOrder = 0
      BeforeAction = NAVIGBeforeAction
    end
    object Gr2: TDBControlGrid
      Left = 0
      Top = 18
      Width = 404
      Height = 141
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      DataSource = MADENR.SDNR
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
      ClearSelection = False
      MultiSelect = True
      AutoSizeColumns = True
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
      OnCloseUp = Gr2CloseUp
      EnterMovekey = True
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'detDNR'
    Panels = <
      item
        Control = Gr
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
      end
      item
        Control = Gr2
        SavePosition = False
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
        Control = NAVIG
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
  end
end
