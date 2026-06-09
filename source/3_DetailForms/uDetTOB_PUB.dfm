inherited detTOB_PUB: TdetTOB_PUB
  Left = 475
  Top = 249
  Caption = 'Publication'
  ClientHeight = 413
  ClientWidth = 502
  OldCreateOrder = True
  ExplicitWidth = 518
  ExplicitHeight = 451
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 502
    ExplicitWidth = 502
    inherited Wizard1: TWizard
      Width = 313
      ExplicitWidth = 321
    end
    inherited Indic: TLabel
      Width = 89
      Caption = 'Publication'
      ExplicitWidth = 89
    end
    inherited DBText1: TDBText
      Width = 6
      DataField = 'NOM'
      DataSource = MADTOB.STOB_PUB
      ExplicitWidth = 6
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 502
    Height = 387
    ActivePage = TSGroupes
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    object TSDescription: TTabSheet
      Caption = 'Description'
      object GRDescription: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 502
        Height = 367
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADTOB.STOB_PUB
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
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
    end
    object TSVarietes: TTabSheet
      Caption = 'Vari'#233't'#233's'
      ImageIndex = 2
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 502
        Height = 155
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel3'
        TabOrder = 0
        object NavigVarietes: TDBNavigator
          Left = 0
          Top = 0
          Width = 502
          Height = 18
          DataSource = MADTOB.STOBGROUPE
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 0
          BeforeAction = NavigVarietesBeforeAction
        end
        object GRVarietes: TDBControlGrid
          Left = 0
          Top = 18
          Width = 502
          Height = 137
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.STOB_VAR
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
          OnCloseUp = GRVVarietesCloseUp
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'IDELEMENT'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Public'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ORDRETIRAGE'
              Visible = True
            end>
        end
      end
      object Panel4: TPanel
        Left = 0
        Top = 159
        Width = 502
        Height = 208
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel4'
        TabOrder = 1
        object TabCRadars: TTabControlEx
          Left = 0
          Top = 0
          Width = 502
          Height = 208
          Align = alClient
          Style = tsFlatButtons
          TabOrder = 0
          Tabs.Strings = (
            'Groupe 1')
          TabIndex = 0
          OnChange = TabCRadarsChange
          object ToolBar1: TToolBar
            Left = 0
            Top = 23
            Width = 502
            Height = 29
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBarValeurs'
            Images = MAP.DetIMG
            TabOrder = 0
            object btnDessineRadar: TToolButton
              Left = 0
              Top = 0
              Hint = 'G'#233'n'#233're le graphique radar'
              Caption = 'ToolButton4'
              ImageIndex = 30
              ParentShowHint = False
              ShowHint = True
              OnClick = btnDessineRadarClick
            end
            object btnAjouterXY: TToolButton
              Left = 27
              Top = 0
              Hint = 'Ajoute un graphique XY'
              Caption = 'btnAjouterXY'
              ImageIndex = 12
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAjouterXYClick
            end
            object btnEnleverXY: TToolButton
              Left = 54
              Top = 0
              Hint = 'Supprime le graphique XY'
              Caption = 'btnEnleverXY'
              ImageIndex = 13
              ParentShowHint = False
              ShowHint = True
              OnClick = btnEnleverXYClick
            end
            object btnProprietes: TToolButton
              Left = 81
              Top = 0
              Hint = 'Propri'#233't'#233's du graphique'
              Caption = 'btnProprietes'
              ImageIndex = 29
              ParentShowHint = False
              ShowHint = True
              OnClick = btnProprietesClick
            end
          end
          object ScrollBoxGraphique: TScrollBox
            Left = 0
            Top = 52
            Width = 502
            Height = 156
            Align = alClient
            BorderStyle = bsNone
            TabOrder = 1
            object ImageEnDBView1: TImageEnDBView
              Left = 0
              Top = 0
              Width = 502
              Height = 156
              ParentCtl3D = False
              BorderStyle = bsNone
              SelectionOptions = []
              EnableInteractionHints = True
              Align = alClient
              TabOrder = 0
              DataField = 'IMAGE'
              DataSource = MADTOB.STOB_GRA
              ReadOnly = True
              DataFieldImageFormat = ifJpeg
              JpegQuality = 100
              PreviewFont.Charset = DEFAULT_CHARSET
              PreviewFont.Color = clWindowText
              PreviewFont.Height = -11
              PreviewFont.Name = 'MS Sans Serif'
              PreviewFont.Style = []
            end
          end
        end
      end
      object JPSplitter2: TJPSplitter
        Left = 0
        Top = 155
        Width = 502
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = Panel3
        RightBottomControl = Panel4
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSGroupes: TTabSheet
      Caption = 'Groupes'
      ImageIndex = 4
      object Panel7: TPanel
        Left = 0
        Top = 0
        Width = 502
        Height = 155
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel7'
        TabOrder = 0
        object NavigGroupes: TDBNavigator
          Left = 0
          Top = 0
          Width = 502
          Height = 18
          DataSource = MADTOB.STOBGROUPE
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 0
          BeforeAction = NavigGroupesBeforeAction
        end
        object GRGroupes: TDBControlGrid
          Left = 0
          Top = 18
          Width = 502
          Height = 137
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.STOBGROUPE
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
          OnCloseUp = GRVVarietesCloseUp
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'NOM'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ANNEEDEBUT'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'ANNEEFIN'
              Visible = True
            end>
        end
      end
      object Panel8: TPanel
        Left = 0
        Top = 159
        Width = 502
        Height = 208
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel8'
        TabOrder = 1
        object GRVGroupes: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 502
          Height = 208
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = MADTOB.STOBGROUPE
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
          OnCloseUp = GRVVarietesCloseUp
        end
      end
      object JPSplitter4: TJPSplitter
        Left = 0
        Top = 155
        Width = 502
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = Panel7
        RightBottomControl = Panel8
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSRubriques: TTabSheet
      Caption = 'Rubriques'
      ImageIndex = 1
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 502
        Height = 155
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel1'
        TabOrder = 0
        object TabCRubriques: TTabControlEx
          Left = 0
          Top = 0
          Width = 502
          Height = 155
          Align = alClient
          TabOrder = 0
          Tabs.Strings = (
            'Groupe1')
          TabIndex = 0
          OnChange = TabCRubriquesChange
          object GrRubriques: TDBControlGrid
            Left = 0
            Top = 49
            Width = 502
            Height = 106
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            DataSource = MADTOB.STOB_DON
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
            OnCloseUp = GrRubriquesCloseUp
            EnterMovekey = True
            Columns = <
              item
                Expanded = False
                FieldName = 'IDRUBRIQUEPUBLICATION'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'RADAR'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IDORDRE'
                Visible = True
              end>
          end
          object ToolBar2: TToolBar
            Left = 0
            Top = 20
            Width = 502
            Height = 29
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBar2'
            Images = MAP.BrIMG
            TabOrder = 1
            object btnAjouterRubrique: TToolButton
              Left = 0
              Top = 0
              Hint = 'Ajoute une rubrique'
              Caption = 'btnAjouterRubrique'
              ImageIndex = 0
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAjouterRubriqueClick
            end
            object btnSupprimeRubrique: TToolButton
              Left = 27
              Top = 0
              Caption = 'btnSupprimeRubrique'
              ImageIndex = 2
              OnClick = btnSupprimeRubriqueClick
            end
          end
        end
      end
      object Panel2: TPanel
        Left = 0
        Top = 159
        Width = 502
        Height = 208
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel2'
        TabOrder = 1
        object GrVRubriques: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 502
          Height = 208
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = MADTOB.STOB_DON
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
          OnCloseUp = GrRubriquesCloseUp
        end
      end
      object JPSplitter1: TJPSplitter
        Left = 0
        Top = 155
        Width = 502
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = Panel1
        RightBottomControl = Panel2
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSValeurs: TTabSheet
      Caption = 'Valeurs'
      ImageIndex = 3
      object Panel5: TPanel
        Left = 0
        Top = 0
        Width = 502
        Height = 155
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel5'
        TabOrder = 0
        object TabCValeurs: TTabControlEx
          Left = 0
          Top = 0
          Width = 502
          Height = 155
          Align = alClient
          TabOrder = 0
          Tabs.Strings = (
            'Groupe 1')
          TabIndex = 0
          OnChange = TabCValeursChange
          object ToolBarValeurGen: TToolBar
            Left = 0
            Top = 20
            Width = 502
            Height = 29
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBarValeurs'
            Images = MAP.DetIMG
            TabOrder = 0
            object ToolButton6: TToolButton
              Left = 0
              Top = 0
              Caption = 'ToolButton6'
              ImageIndex = 29
              Visible = False
            end
          end
          object GRRubValeurs: TDBControlGrid
            Left = 0
            Top = 49
            Width = 502
            Height = 106
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            DataSource = MADTOB.STOB_DON
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            ReadOnly = True
            TabOrder = 1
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
            EnterMovekey = True
            Columns = <
              item
                Expanded = False
                FieldName = 'IDRUBRIQUEPUBLICATION'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'RADAR'
                Visible = True
              end>
          end
        end
      end
      object JPSplitter3: TJPSplitter
        Left = 0
        Top = 155
        Width = 502
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = Panel5
        RightBottomControl = Panel6
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
      object Panel6: TPanel
        Left = 0
        Top = 159
        Width = 502
        Height = 208
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel6'
        TabOrder = 2
        object GRValeurs: TDBControlGrid
          Left = 0
          Top = 29
          Width = 502
          Height = 179
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.STOB_VAL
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
          OnColExit = GRValeursColExit
          FixedCols = 1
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
          OnCloseUp = GRValeursCloseUp
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'IDELEMENTVAR'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALEUR'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'VALEURMODULE'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IMAGE'
              Visible = True
            end>
        end
        object ToolBarValeur: TToolBar
          Left = 0
          Top = 0
          Width = 502
          Height = 29
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'ToolBarValeurs'
          Images = MAP.DetIMG
          TabOrder = 1
          object ToolButton5: TToolButton
            Left = 0
            Top = 0
            Hint = 'G'#233'n'#233're le module en cours'
            Caption = 'ToolButton5'
            ImageIndex = 29
            ParentShowHint = False
            ShowHint = True
          end
          object btnCreerModules: TToolButton
            Left = 27
            Top = 0
            Hint = 'G'#233'n'#233're tous les modules'
            Caption = 'btnCreerModules'
            ImageIndex = 30
            ParentShowHint = False
            ShowHint = True
            OnClick = btnCreerModulesClick
          end
          object btnCopierTous: TToolButton
            Left = 54
            Top = 0
            Hint = 
              'Selectionne tout le tableau et copie les donn'#233'es depuis le press' +
              'e-papier'
            Caption = 'btnCopierTous'
            ImageIndex = 31
            ParentShowHint = False
            ShowHint = True
            OnClick = btnCopierTousClick
          end
          object btnCopieListe: TToolButton
            Left = 81
            Top = 0
            Hint = 'Copie la liste des vari'#233't'#233's dans le presse-papier'
            Caption = 'btnCopieListe'
            ImageIndex = 5
            ParentShowHint = False
            ShowHint = True
            OnClick = btnCopieListeClick
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'detTOB_PUB'
    Panels = <
      item
        Control = GRDescription
        SavePosition = False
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
        Control = Panel1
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
        Control = GrRubriques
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
        Control = btnCopierTous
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
        Control = GrVRubriques
        SavePosition = False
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
        Control = NavigVarietes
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
        Control = Panel3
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
        Control = GRVarietes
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
        SavePosition = False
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
        Control = Panel5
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
        Control = GRRubValeurs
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
      end
      item
        Control = GRValeurs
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
        Control = ToolBarValeur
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
        Control = ToolBarValeurGen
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
        Control = Panel7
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
        Control = GRGroupes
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
        Control = GRVGroupes
        SavePosition = False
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
        Control = NavigGroupes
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
        Control = btnCreerModules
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
        Control = ToolButton5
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
        Control = ToolButton6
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
        Control = btnDessineRadar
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
        Control = btnAjouterRubrique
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
        Control = btnSupprimeRubrique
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
      end
      item
        Control = btnAjouterXY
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
        Control = btnEnleverXY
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
        Control = btnProprietes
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
