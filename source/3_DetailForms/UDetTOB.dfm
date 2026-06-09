inherited DetTOB: TDetTOB
  Left = 415
  Top = 223
  Caption = 'VARIETE'
  ClientHeight = 431
  ClientWidth = 541
  OldCreateOrder = True
  OnCreate = FormCreate
  ExplicitWidth = 557
  ExplicitHeight = 470
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 541
    ExplicitWidth = 541
    inherited Wizard1: TWizard
      Left = 216
      Width = 325
      ExplicitLeft = 216
      ExplicitWidth = 333
    end
    inherited Indic: TLabel
      Left = 200
      Top = 6
      Width = 83
      Caption = ' VARIETE'
      ExplicitLeft = 200
      ExplicitTop = 6
      ExplicitWidth = 83
    end
    inherited DBText1: TDBText
      Left = 292
      Top = 6
      Width = 6
      DataField = 'Nom'
      DataSource = MADTOB.STOB
      ExplicitLeft = 292
      ExplicitTop = 6
      ExplicitWidth = 6
    end
    inherited Commandes: TToolBar
      Width = 216
      ExplicitWidth = 216
      inherited Skriv: TToolButton
        OnMouseUp = SkrivMouseUp
      end
      object RapportBtn: TToolButton
        Left = 189
        Top = 0
        Caption = 'RapportBtn'
        ImageIndex = 7
        OnClick = RapportBtnClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 541
    Height = 405
    ActivePage = TSDescription
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    OnChanging = PCChanging
    object TSDescription: TTabSheet
      Caption = 'Description'
      object JPSplitter1: TJvNetscapeSplitter
        Left = 0
        Top = 233
        Width = 541
        Height = 9
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object Gr: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 541
        Height = 233
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADTOB.STOB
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
        OnCloseUp = GrCloseUp
      end
      object Panel1: TPanel
        Left = 0
        Top = 242
        Width = 541
        Height = 143
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel1'
        TabOrder = 1
        object Gr2: TDBControlGrid
          Left = 0
          Top = 18
          Width = 541
          Height = 125
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.SVEN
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
          EnterMovekey = True
        end
        object NAVIG: TDBNavigator
          Left = 0
          Top = 0
          Width = 541
          Height = 18
          DataSource = MADTOB.SVEN
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 1
          BeforeAction = NAVIGBeforeAction
        end
      end
    end
    object TSInformations: TTabSheet
      Caption = 'Informations'
      ImageIndex = 5
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
    end
    object TSPublic: TTabSheet
      Caption = 'R'#233'sultats publi'#233's'
      ImageIndex = 4
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
    end
    object TSEssais: TTabSheet
      Caption = 'Essais'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object JPSplitter2: TJvNetscapeSplitter
        Left = 0
        Top = 164
        Width = 541
        Height = 9
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object BrGrid: TDBControlGrid
        Left = 0
        Top = 0
        Width = 541
        Height = 164
        Cursor = crUpArrow
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        DataSource = MADClotureEssai.DBIB_NIV
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clBlack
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
        AutoCreateControls = False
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
            FieldName = 'ANNEE'
            Title.Caption = 'Ann'#233'e'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AfficheEssai'
            Title.Caption = 'Code'
            Width = 56
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATESEMIS'
            Title.Caption = 'Semis'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATERECOLTE'
            Title.Caption = 'R'#233'colte'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LIEUESSAI'
            Title.Caption = 'Lieu'
            Width = 230
            Visible = True
          end>
      end
      object Panel2: TPanel
        Left = 0
        Top = 173
        Width = 541
        Height = 212
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object GridDon: TDBControlGrid
          Left = 0
          Top = 0
          Width = 541
          Height = 212
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADClotureEssai.DBIB_SYN_MOY
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
          ParentFont = False
          ReadOnly = True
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
              FieldName = 'DATEREALISATION'
              Title.Caption = 'Date'
              Width = 105
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NOM'
              Title.Caption = 'Nom'
              Width = 263
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AfficheValeur'
              Title.Caption = 'Valeur'
              Width = 84
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'AfficheValeurTem'
              Title.Caption = '% T'#233'moins'
              Width = 85
              Visible = True
            end>
        end
      end
    end
    object TSResultat: TTabSheet
      Caption = 'R'#233'sultats'
      ImageIndex = 2
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 541
        Height = 21
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        object SpeedButton1: TSpeedButton
          Left = 0
          Top = 0
          Width = 117
          Height = 22
          Caption = 'Choix des donn'#233'es'
          Flat = True
          OnClick = SpeedButton1Click
        end
        object Label1: TLabel
          Left = 136
          Top = 5
          Width = 136
          Height = 13
          Caption = 'Choisissez des donn'#233'es'
          Color = clBtnFace
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
        end
      end
      object grResultat: TDBControlGrid
        Left = 0
        Top = 21
        Width = 541
        Height = 364
        Cursor = crUpArrow
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        DataSource = MADClotureEssai.DNIV_MOY
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clBlack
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
        AutoCreateControls = False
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
            FieldName = 'ANNEE'
            Title.Caption = 'Ann'#233'e'
            Width = 25
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AfficheEssai'
            Title.Caption = 'Code'
            Width = 28
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOM'
            Title.Caption = 'Nom'
            Width = 115
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATEREALISATION'
            Title.Caption = 'Date'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AfficheValeur'
            Title.Caption = 'Valeur'
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AfficheValeurTem'
            Title.Caption = '% T'#233'moin'
            Width = 40
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATESEMIS'
            Title.Caption = 'Semis'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATERECOLTE'
            Title.Caption = 'R'#233'colte'
            Width = 50
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LIEUESSAI'
            Title.Caption = 'Lieu'
            Width = 114
            Visible = True
          end>
      end
    end
    object TSPhoto: TTabSheet
      Caption = 'Photos'
      ImageIndex = 3
      object JPSplitter3: TJvNetscapeSplitter
        Left = 0
        Top = 170
        Width = 541
        Height = 9
        Cursor = crVSplit
        Align = alTop
        MinSize = 1
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 541
        Height = 170
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel4'
        TabOrder = 0
        object ToolBar1: TToolBar
          Left = 0
          Top = 0
          Width = 541
          Height = 29
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'ToolBar1'
          Images = MAP.BrIMG
          TabOrder = 0
          object tbPhotoAjouter: TToolButton
            Left = 0
            Top = 0
            Hint = 'Ajouter une photo'
            Caption = 'tbPhotoAjouter'
            ImageIndex = 0
            ParentShowHint = False
            ShowHint = True
            OnClick = tbPhotoAjouterClick
          end
          object tbPhotoEnlever: TToolButton
            Left = 27
            Top = 0
            Hint = 'Enlever une photo'
            Caption = 'tbPhotoEnlever'
            ImageIndex = 2
            ParentShowHint = False
            ShowHint = True
            OnClick = tbPhotoEnleverClick
          end
          object tbPhotoExporter: TToolButton
            Left = 54
            Top = 0
            Hint = 'Exporter une photo'
            Caption = 'tbPhotoExporter'
            ImageIndex = 26
            ParentShowHint = False
            ShowHint = True
            OnClick = tbPhotoExporterClick
          end
          object ToolButton11: TToolButton
            Left = 81
            Top = 0
            Width = 8
            Caption = 'ToolButton11'
            ImageIndex = 3
            Style = tbsSeparator
          end
          object ToolButton4: TToolButton
            Left = 89
            Top = 0
            Width = 8
            Caption = 'ToolButton3'
            ImageIndex = 4
            Style = tbsSeparator
          end
          object DBPlanchePhotoNavigator1: TDBPlanchePhotoNavigator
            Left = 97
            Top = 0
            Width = 140
            Height = 26
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 0
            MoveByStep = 20
          end
        end
        object DBPlanche: TDBPlanchePhoto
          Left = 0
          Top = 29
          Width = 541
          Height = 141
          Cursor = crHandPoint
          TabStop = False
          Align = alClient
          BorderStyle = bsNone
          ColCount = 4
          DefaultColWidth = 90
          DefaultRowHeight = 90
          FixedCols = 0
          RowCount = 3
          FixedRows = 0
          GridLineWidth = 6
          Options = [goVertLine, goHorzLine, goThumbTracking]
          ParentShowHint = False
          ShowHint = False
          TabOrder = 1
          OnClick = DBPlancheClick
          AutoSize = True
          DataField = 'VIGNETTE'
          DragDropDelete = True
          DragDropEnabled = True
          DragDropInsert = True
        end
      end
      object Panel5: TPanel
        Left = 0
        Top = 179
        Width = 541
        Height = 206
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel5'
        TabOrder = 1
        object GRDescription: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 541
          Height = 206
          Align = alClient
          BorderStyle = bsNone
          ColumnProportion = 50
          DefaultDrawing = False
          Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
              FieldName = 'DATECREATION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'Publication'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'AUTEUR'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'DESCRIPTION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'COMMENTAIRE'
              Visible = True
              ScrollBars = ssNone
            end>
        end
      end
    end
    object TSLots: TTabSheet
      Caption = 'Lots'
      ImageIndex = 6
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object SplitterLots: TJvNetscapeSplitter
        Left = 0
        Top = 169
        Width = 541
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitTop = 113
        ExplicitWidth = 272
      end
      object paLotsHaut: TPanel
        Left = 0
        Top = 0
        Width = 541
        Height = 169
        Align = alTop
        TabOrder = 0
        object grLots: TDBControlGrid
          Left = 1
          Top = 26
          Width = 539
          Height = 142
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADTOB.SLOT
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
          EnterMovekey = True
        end
        object dbnvgrDBNavigLot: TDBNavigator
          Left = 1
          Top = 1
          Width = 539
          Height = 25
          DataSource = MADTOB.SLOT
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 1
          BeforeAction = dbnvgrDBNavigLotBeforeAction
        end
      end
      object paLotsBas: TPanel
        Left = 0
        Top = 179
        Width = 541
        Height = 206
        Align = alClient
        TabOrder = 1
        object PCLots: TPageControlEx
          Left = 1
          Top = 1
          Width = 539
          Height = 204
          ActivePage = TabSheet1
          Align = alClient
          TabHeight = 0
          TabOrder = 0
          OnChange = PCLotsChange
          object TabSheet1: TTabSheet
            Caption = 'Description'
            object grdetLot: TDBControlGridVert
              Left = 0
              Top = 4
              Width = 539
              Height = 180
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              ColumnProportion = 50
              DataSource = MADTOB.SSEM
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
                  FieldName = 'IdTypeEnrobage'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdProcedeEnrobage'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdEnrobeur'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdCouleur'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdProcedeActivation'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Sphericite'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'CalibreMaxi'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'CalibreMini'
                  Visible = True
                  ScrollBars = ssVertical
                end>
            end
            object JPSplitter4: TJPSplitter
              Left = 0
              Top = 0
              Width = 539
              Height = 4
              Cursor = crVSplit
              Orientation = soHorizontal
              LeftTopControl = grdetLot
              LeftTopMargin = 20
              RightBottomMargin = 20
              BevelInner = bvRaised
              BevelOuter = bvNone
            end
          end
          object TSLotsTraitements: TTabSheet
            Caption = 'Traitements'
            ImageIndex = 2
            ExplicitTop = 0
            ExplicitWidth = 0
            ExplicitHeight = 0
            object ToolBar3: TToolBar
              Left = 0
              Top = 0
              Width = 539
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
              TabOrder = 0
              Transparent = True
              object TBAssistantTraitementLot: TToolButton
                Left = 0
                Top = 0
                AutoSize = True
                Caption = 'Choix d'#39'un traitement'
                DropdownMenu = MAP.Traitements
                ImageIndex = 0
                OnMouseDown = TBAssistantTraitementLotMouseDown
              end
              object DBNavigTraitementLot: TDBNavigator
                Left = 109
                Top = 0
                Width = 132
                Height = 21
                DataSource = MADTOB.SPRO
                VisibleButtons = [nbInsert, nbDelete]
                Align = alCustom
                Flat = True
                Kind = dbnHorizontal
                TabOrder = 0
                BeforeAction = NAVIGBeforeAction
              end
            end
            object grLotsTraitement: TDBControlGrid
              Left = 0
              Top = 21
              Width = 539
              Height = 163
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
              OnCloseUp = grLotsTraitementCloseUp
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
          end
          object TSExperimentation: TTabSheet
            Caption = 'Exp'#233'rimentation'
            ImageIndex = 1
            ExplicitTop = 0
            ExplicitWidth = 0
            ExplicitHeight = 0
            object grLotsEssai: TDBControlGrid
              Left = 0
              Top = 0
              Width = 539
              Height = 184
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
                  FieldName = 'ANNEE'
                  Title.Caption = 'Ann'#233'e'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'CODEPROTOCOLE'
                  Title.Caption = 'Protocole'
                  Width = 64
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
                  Width = 64
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DATESEMIS'
                  Title.Caption = 'Date semis'
                  Width = 64
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DATERECOLTE'
                  Title.Caption = 'Date r'#233'colte'
                  Width = 64
                  Visible = True
                end>
            end
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetTOB'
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
        Control = Panel1
        SavePosition = False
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
        Control = BrGrid
        SavePosition = True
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
        Control = GridDon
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
        Control = grResultat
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
      end
      item
        Control = VoirTexte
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
        Control = Panel4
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
        Control = ToolBar1
        SavePosition = False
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
        Control = tbPhotoAjouter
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
        Control = tbPhotoEnlever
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
        Control = DBPlanche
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
        Control = paLotsHaut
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
        Control = SplitterLots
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
        Control = grdetLot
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
        Control = grLotsEssai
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
        Control = grLotsTraitement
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
        Control = grLots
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
        Control = dbnvgrDBNavigLot
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = TBAssistantTraitementLot
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = DBNavigTraitementLot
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
        Control = PCLots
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
        Control = PC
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
      end>
    Left = 344
    Top = 128
  end
end
