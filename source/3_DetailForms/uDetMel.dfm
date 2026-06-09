inherited detMel: TdetMel
  Left = 652
  Top = 271
  Caption = 'detMel'
  ClientHeight = 425
  ClientWidth = 479
  OldCreateOrder = True
  ExplicitWidth = 495
  ExplicitHeight = 463
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 479
    ExplicitWidth = 479
    inherited Wizard1: TWizard
      Width = 290
      ExplicitWidth = 298
    end
    inherited Indic: TLabel
      Width = 69
      Caption = 'M'#233'lange'
      ExplicitWidth = 69
    end
    inherited DBText1: TDBText
      DataSource = MADTPR.SBMelanges
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 194
    Width = 479
    Height = 231
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    object Gr2: TDBControlGrid
      Left = 0
      Top = 21
      Width = 479
      Height = 210
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      DataSource = MADTPR.SPRO
      DefaultDrawing = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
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
      OnCloseUp = Gr2CloseUp
      EnterMovekey = True
      Columns = <
        item
          Expanded = False
          FieldName = 'IdTypeProduit'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IdProduit'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Dose'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IdUnite'
          Visible = True
        end>
    end
    object ToolBar1: TToolBar
      Left = 0
      Top = 0
      Width = 479
      Height = 21
      AutoSize = True
      ButtonHeight = 21
      ButtonWidth = 105
      EdgeInner = esNone
      EdgeOuter = esNone
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      ShowCaptions = True
      TabOrder = 1
      Transparent = True
      object ToolButton4: TToolButton
        Left = 0
        Top = 0
        AutoSize = True
        Caption = 'Choix d'#39'un traitement'
        DropdownMenu = MAP.Traitements
        ImageIndex = 0
      end
      object NAVIG: TDBNavigator
        Left = 109
        Top = 0
        Width = 197
        Height = 21
        DataSource = MADTPR.SPRO
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
        Align = alClient
        Flat = True
        TabOrder = 0
        BeforeAction = NAVIGBeforeAction
      end
    end
  end
  object JPSplitter1: TJPSplitter [2]
    Left = 0
    Top = 190
    Width = 479
    Height = 4
    Cursor = crVSplit
    Orientation = soHorizontal
    LeftTopControl = Gr
    RightBottomControl = Panel1
    LeftTopMargin = 20
    RightBottomMargin = 20
    BevelInner = bvRaised
    BevelOuter = bvNone
  end
  object Gr: TDBControlGridVert [3]
    Left = 0
    Top = 26
    Width = 479
    Height = 164
    Align = alTop
    BorderStyle = bsNone
    Color = clWhite
    ColumnProportion = 50
    DataSource = MADTPR.SMEL
    DefaultDrawing = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 3
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
  end
  inherited IniManager: TIniManager
    NomSection = 'detmel'
    Panels = <
      item
        Control = Gr
        SavePosition = False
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
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = ToolButton4
        SavePosition = False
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
