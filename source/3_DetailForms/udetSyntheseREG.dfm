inherited detSyntheseREG: TdetSyntheseREG
  Left = 647
  Top = 312
  Caption = 'Synth'#232'se de regroupement'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 76
      Caption = 'Synth'#232'se'
    end
    inherited DBText1: TDBText
      DataField = 'Description'
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    object grSyntheseReg: TDBControlGridVert
      Left = 0
      Top = 0
      Width = 404
      Height = 166
      Align = alTop
      BorderStyle = bsNone
      ColumnProportion = 50
      DataSource = MadREG.SREGSYN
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
    object JPSplitter1: TJPSplitter
      Left = 0
      Top = 166
      Width = 404
      Height = 4
      Cursor = crVSplit
      Orientation = soHorizontal
      LeftTopControl = grSyntheseReg
      RightBottomControl = grDetailSynthesReg
      LeftTopMargin = 20
      RightBottomMargin = 20
      BevelOuter = bvNone
    end
    object grDetailSynthesReg: TDBControlGrid
      Left = 0
      Top = 196
      Width = 404
      Height = 136
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      DataSource = MadREG.SREGSYNDET
      DefaultDrawing = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
      ParentFont = False
      TabOrder = 2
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
    object ToolBar1: TToolBar
      Left = 0
      Top = 170
      Width = 404
      Height = 26
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'Commandes'
      Color = clSilver
      EdgeBorders = []
      EdgeInner = esNone
      EdgeOuter = esNone
      Flat = True
      Images = MAP.BrIMG
      ParentColor = False
      TabOrder = 3
      object Plus: TToolButton
        Left = 0
        Top = 0
        Hint = 'Ajouter un nouvel ?'
        Caption = 'Plus'
        Enabled = False
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = PlusClick
      end
      object Moins: TToolButton
        Left = 27
        Top = 0
        Hint = 'Retirer un ?'
        Caption = 'Moins'
        Enabled = False
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = PlusClick
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grDetailSynthesReg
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
        Control = grSyntheseReg
        SavePosition = True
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
        Control = Moins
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
        Control = Plus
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
