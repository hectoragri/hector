inherited detLOTS: TdetLOTS
  Left = 486
  Top = 192
  Caption = 'Lots'
  ClientHeight = 421
  OldCreateOrder = True
  OnCreate = FormCreate
  ExplicitWidth = 420
  ExplicitHeight = 459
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
      Width = 36
      Caption = 'Lots'
      ExplicitWidth = 36
    end
    inherited DBText1: TDBText
      DataField = 'NOM'
      DataSource = MADTOB.SBTOB
    end
    inherited Commandes: TToolBar
      Width = 216
      ExplicitWidth = 216
      object btnEtiquette: TToolButton
        Left = 189
        Top = 0
        Hint = 'Imprime des '#233'tiquettes'
        Caption = 'btnEtiquette'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = btnEtiquetteClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 395
    ActivePage = TSLots
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    OnChanging = PCChanging
    object TSLots: TTabSheet
      Caption = 'Description'
      object Gr: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 404
        Height = 183
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADTOB.SLOT
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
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
            FieldName = 'DATEPRELEVEMENT'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'DELEGATION'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'NumeroLot'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'NOTICKET'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'LIEU'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'IdTypeEnrobage'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'IdEnrobeur'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'IdCouleur'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'IdProcedeEnrobage'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'IdProcedeActivation'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'CalibreMini'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'CalibreMaxi'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'Sphericite'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'QUANTITE'
            Title.Caption = 'Quantit'#233
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'REPRESENTATIVITE'
            Visible = True
            ScrollBars = ssVertical
          end>
      end
      object JPSplitter1: TJPSplitter
        Left = 0
        Top = 183
        Width = 404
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
      object Panel1: TPanel
        Left = 0
        Top = 187
        Width = 404
        Height = 188
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Lots'
        TabOrder = 2
        object Gr2: TDBControlGrid
          Left = 0
          Top = 21
          Width = 404
          Height = 167
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.SPRO
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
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
          Width = 404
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
            OnMouseDown = ToolButton4MouseDown
          end
        end
        object NAVIG: TDBNavigator
          Left = 109
          Top = 0
          Width = 132
          Height = 18
          DataSource = MADTOB.SPRO
          VisibleButtons = [nbInsert, nbDelete]
          Align = alCustom
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 2
          BeforeAction = NAVIGBeforeAction
        end
      end
    end
    object TSExperimentation: TTabSheet
      Caption = 'Exp'#233'rimentation'
      ImageIndex = 1
      object grEssai: TDBControlGrid
        Left = 0
        Top = 0
        Width = 404
        Height = 375
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        DataSource = MADTOB.SLOTBIB
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        ClearSelection = False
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
            FieldName = 'CODEPROTOCOLE'
            Title.Caption = 'Protocole'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODEIMPLANTATION'
            Title.Caption = '*'
            Width = 15
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODEREGION'
            Title.Caption = '*'
            Width = 14
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LIEUESSAI'
            Title.Caption = 'Lieu'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATESEMIS'
            Title.Caption = 'Date semis'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATERECOLTE'
            Title.Caption = 'Date r'#233'colte'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ADetLOTS'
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
        Control = NAVIG
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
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
        Control = ToolBar1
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
        Control = ToolButton4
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
        Control = grEssai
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
end
