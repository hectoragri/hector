inherited AbrForm: TAbrForm
  Left = 514
  Top = 280
  Align = alClient
  Caption = 'AbrForm'
  ClientHeight = 347
  ClientWidth = 738
  KeyPreview = True
  OldCreateOrder = True
  OnDestroy = FormDestroy
  OnResize = FormResize
  OnShow = FormShow
  ExplicitWidth = 738
  ExplicitHeight = 347
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControlEx
    Left = 0
    Top = 0
    Width = 738
    Height = 347
    ActivePage = TabSheet1
    Align = alClient
    Style = tsFlatButtons
    TabHeight = 0
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = 'TabSheet1'
      TabVisible = False
      object Bord: TPanel
        Left = 0
        Top = 0
        Width = 730
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object Indic: TLabel
          Left = 655
          Top = 0
          Width = 75
          Height = 26
          Align = alRight
          Alignment = taRightJustify
          AutoSize = False
          Caption = ' BASE'
          Color = clYellow
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -21
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = True
          Layout = tlCenter
          Visible = False
          ExplicitLeft = 403
        end
        object Commandes: TToolBar
          Left = 0
          Top = 0
          Width = 192
          Height = 26
          Align = alLeft
          AutoSize = True
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'Commandes'
          Color = clSilver
          EdgeInner = esNone
          EdgeOuter = esNone
          Images = MAP.BrIMG
          ParentColor = False
          TabOrder = 0
          object btnMenu: TToolButton
            Left = 0
            Top = 0
            Hint = 'Liste de actions possibles'
            Caption = 'btnMenu'
            DropdownMenu = pmPopup
            ImageIndex = 11
            ParentShowHint = False
            ShowHint = True
            Style = tbsDropDown
            OnClick = btnMenuClick
          end
          object BtnRefresh: TToolButton
            Left = 42
            Top = 0
            Hint = 'Rafraichir la base'
            Caption = 'Rafraichir la base de donn'#233'e'
            ImageIndex = 29
            ParentShowHint = False
            ShowHint = True
            OnClick = BtnRefreshClick
          end
          object Plus: TToolButton
            Left = 69
            Top = 0
            Hint = 'Ajouter un nouvel ?'
            Caption = 'Ajouter un enregistrement'
            ImageIndex = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = PlusClick
          end
          object Moins: TToolButton
            Left = 96
            Top = 0
            Hint = 'Retirer un ?'
            Caption = 'Supprimer un enregistrement'
            ImageIndex = 2
            ParentShowHint = False
            ShowHint = True
          end
          object Print: TToolButton
            Left = 123
            Top = 0
            Hint = 'Imprimer un '#233'tat de la base'
            Caption = 'Imprimer un rapport de la base de donn'#233'e'
            DropdownMenu = PrintMenu
            ImageIndex = 15
            ParentShowHint = False
            ShowHint = True
            Style = tbsDropDown
            OnClick = PrintClick
          end
          object Query: TToolButton
            Left = 165
            Top = 0
            Hint = 'D'#233'finir une Requ'#234'te complexe'
            Caption = 'D'#233'finir une requ'#234'te de filtrage'
            ImageIndex = 3
            ParentShowHint = False
            ShowHint = True
            OnClick = QueryClick
          end
        end
        object cbCherche: THistoryComboBox
          Left = 228
          Top = 1
          Width = 141
          Height = 24
          Color = clAppWorkSpace
          AutoFocus = False
          ButtonWidth = 19
          Flat = True
          FlatLineColor = clBtnFace
          FlatParentColor = False
          Etched = True
          FocusBorder = False
          Ctl3D = False
          DropWidth = 0
          Enabled = True
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          LabelPosition = lpLeftTop
          LabelMargin = 4
          LabelTransparent = False
          LabelAlwaysEnabled = False
          LabelFont.Charset = DEFAULT_CHARSET
          LabelFont.Color = clWindowText
          LabelFont.Height = -13
          LabelFont.Name = 'Tahoma'
          LabelFont.Style = []
          ParentCtl3D = False
          ParentFont = False
          TabOrder = 1
          OnKeyUp = cbChercheKeyUp
          AutoHistory = True
          AutoHistoryLimit = 0
          AutoHistoryDirection = ahdFirst
          AutoSynchronize = True
          ReturnIsTab = False
          FileLookup = False
          Persist.Enable = True
          Persist.Storage = stInifile
          Persist.Key = 'history.ini'
          Persist.Section = 'brfiltre'
          Persist.Count = 0
          Persist.MaxCount = False
          MatchCase = False
          ModifiedColor = clHighlight
          ShowModified = False
          ItemIndex = -1
          HistoryId = 'brfiltre'
        end
        object brNavigator: TDBNavigator
          Left = 420
          Top = 0
          Width = 215
          Height = 25
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbRefresh]
          TabOrder = 2
          OnClick = brNavigatorClick
        end
      end
      object BrGrid: TDBControlGrid
        Left = 0
        Top = 26
        Width = 730
        Height = 317
        Cursor = crUpArrow
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        FixedColor = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clAqua
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnKeyDown = BrGridKeyDown
        OnKeyPress = BrGridKeyPress
        OnMouseDown = BrGridMouseDown
        ClearSelection = False
        OnResize = BrGridResize
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        RowsHeight = 17
        TitleRowHeight = 17
        AutoCreateControls = False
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
  end
  object IniManager: TIniManager
    NomSection = 'AbrForm'
    Panels = <
      item
        Control = cbCherche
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
        Control = brNavigator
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
    Color = clMoneyGreen
    Left = 230
    Top = 163
  end
  object PrintMenu: TPopupMenu
    Left = 56
    Top = 128
    object mnPrint: TMenuItem
      Caption = 'Imprimer un rapport de la base de donn'#233'e'
      OnClick = PrintClick
    end
  end
  object Timer: TTimer
    Enabled = False
    Interval = 1200
    OnTimer = TimerTimer
    Left = 136
    Top = 104
  end
  object pmPopup: TPopupMenu
    Images = MAP.BrIMG
    OnPopup = pmPopupPopup
    Left = 88
    Top = 192
    object mntest1: TMenuItem
      Caption = 'test'
    end
  end
end
