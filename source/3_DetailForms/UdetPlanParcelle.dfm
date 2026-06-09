inherited detPlanParcelle: TdetPlanParcelle
  Caption = 'Plan parcelle'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Wizard1: TWizard
      Left = 216
      Width = 188
      ExplicitLeft = 216
      ExplicitWidth = 188
    end
    inherited Indic: TLabel
      Width = 258
      Caption = 'Plan de masse de la plate forme'
      ExplicitWidth = 258
    end
    inherited Commandes: TToolBar
      Width = 216
      ExplicitWidth = 216
      object btnAgrandir: TToolButton
        Left = 189
        Top = 0
        Hint = 'Agrandir la fen'#234'tre'
        Caption = 'btnAgrandir'
        ImageIndex = 17
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAgrandirClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    ActivePage = TSPlan
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    object TSPlan: TTabSheet
      Caption = 'Plan'
      object Grid: TCtnDrawGrid
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        BorderStyle = bsNone
        ColCount = 1000
        DefaultColWidth = 20
        DefaultRowHeight = 20
        RowCount = 1000
        Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goRowSizing, goColSizing]
        TabOrder = 0
      end
    end
    object TSEssais: TTabSheet
      Caption = 'Liste des essais'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object grEssais: TDBControlGrid
        Left = 0
        Top = 0
        Width = 404
        Height = 317
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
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
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grEssais
        SavePosition = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = Grid
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
end
