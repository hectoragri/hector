inherited DetBIB: TDetBIB
  Left = 460
  Top = 96
  Caption = 'ESSAI'
  ClientHeight = 613
  ClientWidth = 716
  OldCreateOrder = True
  OnClose = FormClose
  ExplicitWidth = 732
  ExplicitHeight = 652
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 716
    ExplicitWidth = 716
    inherited Wizard1: TWizard
      Left = 243
      Width = 473
      ExplicitLeft = 216
      ExplicitWidth = 488
    end
    inherited Indic: TLabel
      Width = 45
      Caption = 'Essai'
      ExplicitWidth = 45
    end
    inherited Commandes: TToolBar
      Width = 243
      ExplicitWidth = 243
      inherited btnColler: TToolButton
        OnClick = nil
      end
      object btnAgrandir: TToolButton
        Left = 189
        Top = 0
        Caption = 'btnAgrandir'
        ImageIndex = 17
        OnClick = btnAgrandirClick
      end
      object tbQRCode: TToolButton
        Left = 216
        Top = 0
        Hint = 'Impression d'#39'un QRCode'
        Caption = 'Impression d'#39'un QRCode'
        ImageIndex = 46
        ParentShowHint = False
        ShowHint = True
        OnClick = tbQRCodeClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 716
    Height = 587
    ActivePage = TSFicheEssai
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    OnChanging = PCChanging
    object TSFicheEssai: TTabSheet
      Caption = 'Fiche Essai'
      object Gessai: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 716
        Height = 567
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MAD.SBIB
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
        OnRowExit = GessaiRowExit
        OnEnter = GessaiEnter
        OnExit = GessaiExit
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        OnCloseUp = GessaiCloseUp
      end
    end
    object TSParcelleEssai: TTabSheet
      Caption = 'Info parcelle'
      ImageIndex = 6
      object JvNetscapeSplitter2: TJvNetscapeSplitter
        Left = 0
        Top = 425
        Width = 716
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = True
        ButtonCursor = crDefault
        ExplicitTop = 567
        ExplicitWidth = 0
        RestorePos = 567
      end
      object grParcelleEssai: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 716
        Height = 425
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MAD.sParEssai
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
        OnEnter = GrParcelleEnter
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
      end
      object grEssaisParcelle: TDBControlGrid
        Left = 0
        Top = 435
        Width = 716
        Height = 132
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        DataSource = MAD.SDBIB
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
        AutoSizeColumns = True
        AutoSizeColumnIndex = 4
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        AutoSizeRows = False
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
            FieldName = 'Annee'
            Width = 18
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CodeProtocole'
            Width = 39
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CodeImplantation'
            Width = 85
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TypeExperimentation'
            Width = 162
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TypeEssai'
            Width = 202
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Parcelle'
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateSemis'
            Width = 38
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateRecolte'
            Width = 43
            Visible = True
          end>
      end
    end
    object TSObservations: TTabSheet
      Caption = 'Observations'
      ImageIndex = 2
    end
    object TSGEOParcelle: TTabSheet
      Caption = 'G'#233'o r'#233'f'#233'rencement'
      ImageIndex = 6
      object PCParcelle: TPageControlEx
        Left = 0
        Top = 0
        Width = 716
        Height = 567
        ActivePage = TSGoogleMap
        Align = alClient
        MultiLine = True
        TabHeight = 0
        TabOrder = 0
        OnChange = PCParcelleChange
        object TSGoogleMap: TTabSheet
          Caption = 'Google Map'
          ImageIndex = 1
          inline frmGoogleMap: TframeGoogleMap
            Left = 0
            Top = 0
            Width = 716
            Height = 547
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 716
            ExplicitHeight = 547
            inherited WebGoogleMap: TWebBrowser
              Width = 716
              Height = 521
              ExplicitLeft = 0
              ExplicitTop = 26
              ExplicitWidth = 704
              ExplicitHeight = 523
              ControlData = {
                4C000000004A0000D93500000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126208000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
            inherited ToolBarGM: TToolBar
              Width = 716
              ExplicitWidth = 716
            end
          end
        end
        object TSCarte: TTabSheet
          Caption = 'Infos G'#233'ographiques'
          inline frmSig: TframeSig
            Left = 0
            Top = 0
            Width = 716
            Height = 547
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 716
            ExplicitHeight = 547
            inherited Panel3: TPanel
              Width = 716
              Height = 547
              ExplicitWidth = 716
              ExplicitHeight = 547
              inherited dfsSplitter: TJvNetscapeSplitter
                Height = 498
                ExplicitHeight = 500
              end
              inherited ToolBarGEO: TToolBar
                Width = 716
                ExplicitWidth = 716
                inherited btnImportGoogleMap: TToolButton
                  OnClick = frmSigbtnImportGoogleMapClick
                end
                inherited btnDraw: TToolButton
                  ExplicitWidth = 46
                end
              end
              inherited GISLegend: TSVOLegend
                Height = 498
                ExplicitHeight = 498
              end
              inherited Panel4: TPanel
                Width = 561
                Height = 498
                ExplicitWidth = 561
                ExplicitHeight = 498
                inherited dfsSplitter1: TJvNetscapeSplitter
                  Top = 400
                  Width = 561
                  ExplicitTop = 401
                  ExplicitWidth = 549
                end
                inherited GISImage: TSVOGISImage
                  Width = 561
                  Height = 400
                  ExplicitWidth = 561
                  ExplicitHeight = 400
                end
                inherited PanelSVODatagrid: TPanel
                  Top = 409
                  Width = 561
                  ExplicitTop = 409
                  ExplicitWidth = 561
                  inherited GISDataGrid: TSVODataGrid
                    Width = 561
                    Cursor = -27
                    ExplicitWidth = 561
                  end
                end
              end
              inherited StatusBar: TStatusBar
                Top = 528
                Width = 716
                ExplicitTop = 528
                ExplicitWidth = 716
              end
            end
          end
        end
      end
    end
    object TSCalendrier: TTabSheet
      Caption = 'Calendrier'
      ImageIndex = 3
      object JPSplitter2: TJvNetscapeSplitter
        Left = 219
        Top = 0
        Width = 9
        Height = 567
        Align = alLeft
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object PanelListe: TPanel
        Left = 0
        Top = 0
        Width = 219
        Height = 567
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object GrListeCalendrier: TDBControlGrid
          Left = 0
          Top = 26
          Width = 219
          Height = 541
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MAD.SCAL
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
          Columns = <
            item
              Expanded = False
              FieldName = 'IDTYPEOPERATION'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'DATEDEBUT'
              ReadOnly = True
              Visible = True
            end>
        end
        object ToolBar1: TToolBar
          Left = 0
          Top = 0
          Width = 219
          Height = 26
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'ToolBar1'
          EdgeInner = esNone
          EdgeOuter = esNone
          Images = MAP.DetIMG
          TabOrder = 1
          object ToolButton4: TToolButton
            Left = 0
            Top = 0
            Hint = 'G'#233'n'#233're les dates '#224' partir de l'#39'essai'
            Caption = 'ToolButton4'
            ImageIndex = 27
            ParentShowHint = False
            ShowHint = True
            OnClick = ToolButton4Click
          end
          object NAVIG: TDBNavigator
            Left = 27
            Top = 0
            Width = 156
            Height = 26
            DataSource = MAD.SCAL
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Align = alTop
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 0
            BeforeAction = NAVIGBeforeAction
          end
        end
      end
      object PCCalendrier: TPageControlEx
        Left = 228
        Top = 0
        Width = 488
        Height = 567
        ActivePage = TSTabCalendrier
        Align = alClient
        TabHeight = 0
        TabOrder = 1
        object TSTabCalendrier: TTabSheet
          Caption = 'Calendrier'
          object PanelCalendrier: TPanel
            Left = 0
            Top = 0
            Width = 488
            Height = 547
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object JPSplitter1: TJvNetscapeSplitter
              Left = 0
              Top = 186
              Width = 488
              Height = 9
              Cursor = crVSplit
              Align = alTop
              Maximized = False
              Minimized = False
              ButtonCursor = crDefault
            end
            object Calendrier: THEYearPlanner
              Left = 0
              Top = 0
              Width = 488
              Height = 186
              Align = alTop
              Color = clGray
              DayFont.Charset = DEFAULT_CHARSET
              DayFont.Color = clWindowText
              DayFont.Height = -11
              DayFont.Name = 'MS Sans Serif'
              DayFont.Style = []
              HintFont.Charset = DEFAULT_CHARSET
              HintFont.Color = clWindowText
              HintFont.Height = -11
              HintFont.Name = 'MS Sans Serif'
              HintFont.Style = []
              MonthFont.Charset = DEFAULT_CHARSET
              MonthFont.Color = clWindowText
              MonthFont.Height = -11
              MonthFont.Name = 'MS Sans Serif'
              MonthFont.Style = []
              NoDayColor = clBtnFace
              NoDayPriority = True
              SelectionColor = clInfoBk
              ParentShowHint = False
              ShowHint = True
              WeekendColor = clWhite
              Year = 1999
              YearFont.Charset = DEFAULT_CHARSET
              YearFont.Color = clWindowText
              YearFont.Height = -11
              YearFont.Name = 'MS Sans Serif'
              YearFont.Style = []
              OnDblClick = CalendrierDblClick
            end
            object PCCal: TPageControlEx
              Left = 0
              Top = 195
              Width = 488
              Height = 352
              ActivePage = TSDetailCal
              Align = alClient
              TabHeight = 0
              TabOrder = 1
              OnChange = PCCalChange
              object TSDetailCal: TTabSheet
                Caption = 'Description'
                object GRCalendrier: TDBControlGridVert
                  Left = 0
                  Top = 0
                  Width = 488
                  Height = 332
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColumnProportion = 50
                  DataSource = MAD.SCAL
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
                  OnCloseUp = GRCalendrierCloseUp
                end
              end
              object TSInfoCal: TTabSheet
                Caption = 'D'#233'tail information'
                ImageIndex = 1
                object GrInfoCal: TDBControlGridVert
                  Left = 0
                  Top = 0
                  Width = 488
                  Height = 332
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColumnProportion = 50
                  DataSource = DSInfoCal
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
                end
              end
            end
          end
        end
        object TSInformation: TTabSheet
          Caption = 'Information'
          ImageIndex = 1
        end
      end
    end
    object TSMeteo: TTabSheet
      Caption = 'M'#233't'#233'o'
      ImageIndex = 4
      object PCMeteo: TPageControlEx
        Left = 0
        Top = 0
        Width = 716
        Height = 567
        ActivePage = TSGraphiqueMeteo
        Align = alClient
        TabHeight = 0
        TabOrder = 0
        OnChange = PCMeteoChange
        object TSGraphiqueMeteo: TTabSheet
          Caption = 'Graphique m'#233't'#233'o'
          ImageIndex = 1
          object PanelParametreMeteo: TPanel
            Left = 0
            Top = 0
            Width = 716
            Height = 49
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object Label1: TLabel
              Left = 4
              Top = 4
              Width = 96
              Height = 13
              Caption = 'Param'#232'tre m'#233't'#233'o'
            end
            object CbParametre: TDicComboBox
              Left = 4
              Top = 23
              Width = 257
              Height = 21
              Complete = True
              MinLengthComplete = 0
              TypeLibelle = tlLibelle
              UseSoap = False
              Dictionary = diDicTypeDonneesMeteo
              ColorFiltered = clYellow
              Style = csDropDownList
              DropDownCount = 10
              MaxLength = 40
              TabOrder = 0
              OnChange = CbParametreChange
            end
            object cbAnnee: TDicComboBox
              Left = 267
              Top = 22
              Width = 164
              Height = 21
              Complete = True
              MinLengthComplete = 0
              TypeLibelle = tlLibelle
              UseSoap = False
              Dictionary = diDicListeAnnee
              ColorFiltered = clYellow
              Style = csDropDownList
              DropDownCount = 10
              MaxLength = 40
              TabOrder = 1
              OnChange = CbParametreChange
            end
            object cbMois: TDicComboBox
              Left = 437
              Top = 22
              Width = 164
              Height = 21
              Complete = True
              MinLengthComplete = 0
              TypeLibelle = tlLibelle
              UseSoap = False
              Dictionary = diDicListeMois
              ColorFiltered = clYellow
              Style = csDropDownList
              DropDownCount = 10
              MaxLength = 40
              TabOrder = 2
              OnChange = CbParametreChange
            end
          end
          object GraphMeteo: TChart
            Left = 0
            Top = 49
            Width = 716
            Height = 498
            Legend.Visible = False
            Title.Text.Strings = (
              'M'#233't'#233'o')
            BottomAxis.Title.Caption = 'Jours'
            LeftAxis.Automatic = False
            LeftAxis.AutomaticMaximum = False
            LeftAxis.AutomaticMinimum = False
            View3D = False
            View3DWalls = False
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            ColorPaletteIndex = 13
          end
        end
        object TSIrribet: TTabSheet
          Caption = 'Bilan hydrique Irribet (c)'
          object pnBilanHydrique: TPanel
            Left = 0
            Top = 0
            Width = 716
            Height = 547
            Align = alClient
            BevelOuter = bvNone
            Caption = 'Bilan Hydrique'
            TabOrder = 0
            object Panel1: TPanel
              Left = 0
              Top = 0
              Width = 716
              Height = 49
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object Label2: TLabel
                Left = 24
                Top = 3
                Width = 138
                Height = 13
                Caption = 'Irrigations de la parcelle'
              end
              object cbInfoIrrigation: TComboBox
                Left = 27
                Top = 22
                Width = 414
                Height = 21
                Style = csDropDownList
                TabOrder = 0
                OnChange = cbInfoIrrigationChange
              end
            end
            object GraphIrribet: TChart
              Left = 0
              Top = 49
              Width = 716
              Height = 498
              AllowPanning = pmNone
              BackWall.Pen.Style = psClear
              BackWall.Pen.Visible = False
              BackWall.Visible = False
              ScrollMouseButton = mbMiddle
              Title.Frame.Style = psClear
              Title.Frame.Visible = False
              Title.Text.Strings = (
                'TChart')
              Title.Visible = False
              BottomAxis.Automatic = False
              BottomAxis.AutomaticMaximum = False
              BottomAxis.AutomaticMinimum = False
              Frame.Style = psClear
              Frame.Visible = False
              LeftAxis.Automatic = False
              LeftAxis.AutomaticMaximum = False
              LeftAxis.AutomaticMinimum = False
              View3D = False
              Zoom.Allow = False
              Align = alClient
              BevelOuter = bvNone
              Color = clSilver
              AutoSize = True
              TabOrder = 1
              Visible = False
              Locked = True
              PrintMargins = (
                32
                15
                32
                15)
              ColorPaletteIndex = 13
            end
          end
        end
        object TSBilanPilote: TTabSheet
          Caption = 'Bilan Pilote (c)'
          ImageIndex = 5
        end
        object TSDonneeMeteo: TTabSheet
          Caption = 'Donn'#233'es m'#233't'#233'o'
          ImageIndex = 2
          object GridDonneesMeteo: TCtnStringGrid
            Left = 0
            Top = 0
            Width = 716
            Height = 547
            Align = alClient
            BorderStyle = bsNone
            DefaultColWidth = 50
            DefaultRowHeight = 15
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ReadOnly = True
            Striped = False
            StripColor = clAqua
            checks = ImpNone
            NegStr = 'FAUX'
            posStr = 'VRAI'
            Alignment = taLeftJustify
            Decimals = 0
            NumericEdit = True
          end
        end
        object TSDonneeIrribet: TTabSheet
          Caption = 'Donn'#233'es Bilan hydrique'
          ImageIndex = 4
          object MemoDataIrribet: TMemo
            Left = 0
            Top = 29
            Width = 716
            Height = 518
            Align = alClient
            BorderStyle = bsNone
            ReadOnly = True
            ScrollBars = ssBoth
            TabOrder = 0
            OnKeyPress = MemoDataIrribetKeyPress
          end
          object tbDonneesMeteo: TToolBar
            Left = 0
            Top = 0
            Width = 716
            Height = 29
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'tbDonneesMeteo'
            Images = MAP.DetIMG
            TabOrder = 1
            object btnSauveBD: TToolButton
              Left = 0
              Top = 0
              Hint = 'Enregistrer les donn'#233'es dans la nase de donn'#233'es'
              Caption = 'Enregistrer les donn'#233'es dans la nase de donn'#233'es'
              ImageIndex = 16
              ParentShowHint = False
              ShowHint = True
              OnClick = btnSauveBDClick
            end
            object btnCopyAll: TToolButton
              Left = 27
              Top = 0
              Hint = 'Copier les donn'#233'es dans le presse papier'
              Caption = 'Copier'
              ImageIndex = 5
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCopyAllClick
            end
          end
        end
        object TSDonneesPilote: TTabSheet
          Caption = 'Donn'#233'es Pilote (c)'
          ImageIndex = 6
        end
        object TSCalculMeteo: TTabSheet
          Caption = 'Calcul m'#233't'#233'o'
          ImageIndex = 3
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 716
            Height = 547
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
            object MemoResult: TMemo
              Left = 131
              Top = 113
              Width = 585
              Height = 434
              Align = alClient
              BevelOuter = bvNone
              BorderStyle = bsNone
              ReadOnly = True
              ScrollBars = ssBoth
              TabOrder = 0
            end
            object PanelCalculMeteo: TPanel
              Left = 0
              Top = 0
              Width = 716
              Height = 113
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object Label3: TLabel
                Left = 5
                Top = 6
                Width = 97
                Height = 13
                Caption = 'Station m'#233't'#233'o de'
              end
              object lbNomStation: TLabel
                Left = 113
                Top = 4
                Width = 94
                Height = 16
                Caption = 'lbNomStation'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clRed
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object lbDateFin: TLabel
                Left = 170
                Top = 55
                Width = 72
                Height = 13
                Caption = 'Date de fin :'
              end
              object lbDateDebut: TLabel
                Left = 18
                Top = 55
                Width = 90
                Height = 13
                Caption = 'Date de d'#233'but :'
              end
              object lbBase: TLabel
                Left = 312
                Top = 55
                Width = 29
                Height = 13
                Caption = 'Base'
              end
              object lbSeuil: TLabel
                Left = 385
                Top = 55
                Width = 29
                Height = 13
                Caption = 'Seuil'
              end
              object lbSemis: TLabel
                Left = 5
                Top = 25
                Width = 52
                Height = 13
                Caption = 'Semis du'
              end
              object lbDateSemis: TLabel
                Left = 113
                Top = 23
                Width = 90
                Height = 16
                Caption = 'lbDateSemis'
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clGreen
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
              end
              object JvDateDebut: TJvDateEdit
                Left = 18
                Top = 74
                Width = 121
                Height = 21
                ShowNullDate = False
                TabOrder = 0
              end
              object JvDateFin: TJvDateEdit
                Left = 170
                Top = 74
                Width = 121
                Height = 21
                ShowNullDate = False
                TabOrder = 1
              end
              object btCalculMeteo1: TButton
                Left = 456
                Top = 43
                Width = 241
                Height = 25
                Caption = 'Somme des Temp'#233'ratures base 0'
                TabOrder = 2
                OnClick = btCalculMeteo1Click
              end
              object SpinEdit1: TSpinEdit
                Left = 312
                Top = 73
                Width = 54
                Height = 22
                MaxValue = 0
                MinValue = 0
                TabOrder = 3
                Value = 0
                OnChange = SpinEdit1Click
              end
              object btCalculMeteo2: TButton
                Left = 456
                Top = 74
                Width = 241
                Height = 25
                Caption = 'Date occurence T'#176' base 0 et seuil 100'
                TabOrder = 4
                OnClick = btCalculMeteo2Click
              end
              object SpinEdit2: TSpinEdit
                Left = 385
                Top = 73
                Width = 54
                Height = 22
                MaxValue = 0
                MinValue = 0
                TabOrder = 5
                Value = 100
                OnChange = SpinEdit2Change
              end
            end
            object Panel4: TPanel
              Left = 0
              Top = 113
              Width = 131
              Height = 434
              Align = alLeft
              BevelOuter = bvNone
              TabOrder = 2
              object btEraseMemo: TButton
                Left = 0
                Top = 0
                Width = 131
                Height = 434
                Align = alClient
                Caption = 'Effacer'
                TabOrder = 0
                OnClick = btEraseMemoClick
              end
            end
          end
        end
      end
    end
    object TSExperimentateur: TTabSheet
      Caption = 'Exploitation'
      ImageIndex = 3
      object JvNetscapeSplitter1: TJvNetscapeSplitter
        Left = 0
        Top = 185
        Width = 716
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitTop = 41
        ExplicitWidth = 526
      end
      object PCAdresse: TPageControlEx
        Left = 0
        Top = 195
        Width = 716
        Height = 372
        ActivePage = TSAdresseExploitation
        Align = alClient
        TabHeight = 0
        TabOrder = 0
        object TSAdresseExploitation: TTabSheet
          Caption = 'Adresse Exploitation'
          object GrAex: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 716
            Height = 352
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = MAD.SADR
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
            OnRowExit = GrAexRowExit
            OnEnter = GessaiEnter
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = GrEXPCloseUp
          end
        end
        object TSAdresseIndemnite: TTabSheet
          Caption = 'Adresse Paiement Indemnit'#233
          ImageIndex = 1
          object GrAI: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 716
            Height = 352
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = MAD.Sadri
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
            OnRowExit = GrAIRowExit
            OnEnter = GessaiEnter
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
        object TSParcelleExp: TTabSheet
          Caption = 'Info Parcelle'
          ImageIndex = 2
          TabVisible = False
          object GrParcelle: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 716
            Height = 352
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = MAD.sParEssai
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
            OnEnter = GrParcelleEnter
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
        object TSParcelles: TTabSheet
          Caption = 'Parcelles exploitation'
          ImageIndex = 3
          TabVisible = False
          object grPar: TDBControlGrid
            Left = 0
            Top = 0
            Width = 716
            Height = 352
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            DataSource = MADExp.SParBase
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
            AutoSizeColumnIndex = 2
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
            SelectColumnsDialogStrings.OK = '&OK'
            SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
            EditControls = <>
            AutoSizeRows = False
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
                FieldName = 'IdentObjPar'
                ReadOnly = False
                Width = 96
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Annee'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Nom'
                Width = 86
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdTopologie'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Cadastre'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Description'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Commune'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Surface'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdOrientation'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdPente'
                Visible = True
              end>
          end
        end
      end
      object PanelExploitation: TPanel
        Left = 0
        Top = 0
        Width = 716
        Height = 185
        Align = alTop
        Caption = 'PanelExploitation'
        TabOrder = 1
        object GrEXP: TDBControlGridVert
          Left = 1
          Top = 1
          Width = 714
          Height = 144
          Align = alTop
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = MAD.SEXP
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
          OnCellClick = GrEXPCellClick
          OnRowExit = GrEXPRowExit
          OnEnter = GessaiEnter
          AutoCreateControls = True
          UseHistoryCombobox = True
          ColorReadOnly = clWindow
          OnCloseUp = GrEXPCloseUp
        end
        object GRUsage: TDBControlGrid
          Left = 1
          Top = 145
          Width = 714
          Height = 39
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          DataSource = MAD.DSExp_usage
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
          BevelInner = bvNone
          BevelOuter = bvNone
          AutoSizeColumns = True
          SelectColumnsDialogStrings.Caption = 'Select columns'
          SelectColumnsDialogStrings.OK = '&OK'
          SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
          CanDelete = False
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
              FieldName = 'IdUsage'
              Width = 701
              Visible = True
            end>
        end
      end
    end
    object TSPlanMasse: TTabSheet
      Caption = 'Plan de masse'
      ImageIndex = 7
      object splitterPlanMasse: TJvNetscapeSplitter
        Left = 280
        Top = 0
        Height = 567
        Align = alLeft
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitLeft = 304
        ExplicitTop = 32
        ExplicitHeight = 100
      end
      inline frmDrawEnginePropEdit: TfrmDrawEnginePropEdit
        Left = 0
        Top = 0
        Width = 280
        Height = 567
        Align = alLeft
        TabOrder = 0
        ExplicitHeight = 567
        inherited PCProprieteDrawEngine: TPageControl
          Height = 567
          ExplicitHeight = 567
          inherited TABProperty: TTabSheet
            ExplicitLeft = 4
            ExplicitTop = 24
            ExplicitWidth = 272
            ExplicitHeight = 539
            inherited ScrollBox1: TScrollBox
              Height = 539
              ExplicitHeight = 539
            end
          end
          inherited TABLayer: TTabSheet
            ExplicitLeft = 4
            ExplicitTop = 24
            ExplicitWidth = 272
            ExplicitHeight = 483
            inherited ToolBar1: TToolBar
              inherited ToolButton1: TToolButton
                Top = 0
                ExplicitTop = 0
              end
              inherited ToolButton2: TToolButton
                Top = 0
                ExplicitTop = 0
              end
            end
          end
        end
        inherited ImageList1: TImageList
          Bitmap = {
            494C010102000400D40010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
            0000000000003600000028000000400000001000000001002000000000000010
            0000000000000000000000000000000000000000000000000000B5848400B584
            8400B5848400B5848400B5848400B5848400B5848400B5848400B5848400B584
            8400B5848400B5848400B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000C6A59C00FFFF
            F700FFF7E700FFEFE700F7E7D600F7E7CE00F7DEC600F7DEBD00F7D6B500F7D6
            AD00EFCE9400F7D69C00B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000C6A59C00FFFF
            FF00FFFFF700FFF7E700F7E7D600F7E7CE00F7E7C600F7DEC600F7DEB500F7D6
            B500EFCE9C00EFCE9C00B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000C6ADA500FFFF
            FF00FFFFFF00FFFFF700FFEFE700F7E7D600F7E7D600F7E7CE00F7DEC600F7DE
            BD00EFCE9C00EFCE9C00B5848400000000000000000000000000000000000000
            00005A5A5A001818180018181800181818001818180018181800181818001818
            1800181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000C6ADA500FFFF
            FF00FFFFFF00FFFFFF00FFF7EF00FFEFE700F7E7D600F7E7CE00F7E7C600F7DE
            C600F7D6AD00EFCE9400B5848400000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000CEB5AD00FFFF
            FF00FFFFFF00FFFFFF00FFF7F700FFF7EF00FFEFDE00F7E7D600F7E7CE00F7E7
            C600F7D6B500EFCE9C00B5848400000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000D6B5AD00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7EF00FFEFE700F7E7D600F7E7
            CE00F7DEBD00F7D6A500B5848400000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000D6BDB500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7F700FFEFE700FFEF
            E700F7E7D600F7D6AD00B5848400000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000D6BDB500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7F700F7F7
            EF00EFEFDE00E7DEC600B5848400000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000DEC6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00F7F7EF00E7DEC600B5848400000000000000000000000000000000000000
            00005A5A5A00FFCECE009C633100FFCECE009C6331009C9C63009C6331009C9C
            6300181818000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000DEC6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700F7F7EF00EFEF
            DE00E7DEC600E7DEC600B5848400000000000000000000000000000000005A5A
            5A00633100006331000063310000633100006331000063310000633100006331
            0000633100001818180000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7E700C6A5
            9400B5948C00B58C8400B5848400000000000000000000000000000000005A5A
            5A00FFCECE00FFEFCE00F7F7F700FFEFCE00FFCECE00FFEFCE00FFCECE00FFCE
            CE00FFCECE001818180000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7EF00EFE7D600BD8C
            7300F7E7C600F7E7C600C6846B00000000000000000000000000000000000000
            00005A5A5A005A5A5A005A5A5A009C633100FFCECE009C6331005A5A5A005A5A
            5A00848484000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000EFCEBD00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7EFE700EFE7CE00C694
            7B00F7E7C600CE94730000000000000000000000000000000000000000000000
            0000000000000000000000000000181818001818180018181800000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFF7
            F700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00EFE7D600E7DEC600C694
            7B00CE9C84000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500EFCE
            B500EFCEB500EFCEB500EFCEB500E7C6B500E7C6B500EFCEB500D6BDB500BD84
            7B00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000424D3E000000000000003E000000
            2800000040000000100000000100010000000000800000000000000000000000
            000000000000000000000000FFFFFF00C001FFFF00000000C001FFFF00000000
            C001FFFF00000000C001F00700000000C001F00700000000C001F00700000000
            C001F00700000000C001F00700000000C001F00700000000C001F00700000000
            C001E00300000000C001E00300000000C001F00700000000C003FE3F00000000
            C007FFFF00000000C00FFFFF0000000000000000000000000000000000000000
            000000000000}
        end
      end
      inline frmDrawEngine: TfrmDrawEngine
        Left = 290
        Top = 0
        Width = 426
        Height = 567
        Align = alClient
        TabOrder = 1
        ExplicitLeft = 290
        ExplicitWidth = 426
        ExplicitHeight = 567
        inherited SCCAD: TSCDeEditor
          Width = 426
          Height = 499
          ExplicitWidth = 426
          ExplicitHeight = 499
        end
        inherited StatusBar1: TStatusBar
          Top = 548
          Width = 426
          ExplicitTop = 548
          ExplicitWidth = 426
        end
        inherited ToolBar1: TToolBar
          Width = 426
          ExplicitWidth = 426
        end
        inherited ToolBar3: TToolBar
          Width = 426
          ExplicitWidth = 426
          inherited ButtonZoom: TToolButton
            ExplicitWidth = 38
          end
          inherited ButtonZoomOut: TToolButton
            Left = 330
            ExplicitLeft = 330
          end
          inherited ToolButton6: TToolButton
            Left = 353
            ExplicitLeft = 353
          end
          inherited ButtonPen: TToolButton
            Left = 361
            ExplicitLeft = 361
          end
          inherited ButtonRemovePoint: TToolButton
            Left = 384
            ExplicitLeft = 384
          end
          inherited ToolButton3: TToolButton
            Left = 407
            ExplicitLeft = 407
          end
          inherited ButtonDelete: TToolButton
            Left = 415
            ExplicitLeft = 415
          end
        end
        inherited ImageList1: TImageList
          Bitmap = {
            494C01012A002C00D40010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
            000000000000360000002800000040000000B0000000010020000000000000B0
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000010104A0010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000010104A0010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000010104A006363A5003939840010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000010104A006363A5003939840010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003939
            84008484C6006363A5006363A50010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003939
            84008484C6006363A5006363A50010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000039398400B5B5
            EF008484C6008484C60010104A00000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000039398400B5B5
            EF008484C6008484C60010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000BDA59400D67B
            4A00EF6B2900EF6B2100EF6B2100EF6B2900D67342006363D600FFFFFF00B5B5
            EF00B5B5EF003939840000000000000000000000000000000000BDA59400D67B
            4A00EF6B2900EF6B2100EF6B2100EF6B2900D67342006363D600FFFFFF00B5B5
            EF00B5B5EF003939840000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000CE8C7300E75A2900F794
            6B00FFCEB500FFEFEF00FFEFEF00FFCEB500F7946B00DE5A29006363D600FFFF
            FF003939840000000000000000000000000000000000CE8C7300E75A2900F794
            6B00FFCEB500FFEFEF00FFEFEF00FFCEB500F7946B00DE5A29006363D600FFFF
            FF00393984000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CEAD9C00DE4A2100F79C8400FFFF
            F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F79C8400DE4A21006363
            D60000000000000000000000000000000000CEAD9C00DE4A2100F79C8400FFFF
            F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F79C8400DE4A21006363
            D600000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE524200EF735A00FFF7DE00FFF7
            DE00FFF7DE000000000000000000FFF7DE00FFF7DE00FFF7DE00EF735A00CE52
            420000000000000000000000000000000000CE524200EF735A00FFF7DE00FFF7
            DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00EF735A00CE52
            4200000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000D6211000F7AD8400FFEFC600FFEF
            C600FFEFC6008400840000000000FFEFC600FFEFC600FFEFC600F7AD8400D621
            100000000000000000000000000000000000D6211000F7AD8400FFEFC600FFEF
            C600FFEFC600FFEFC600FFEFC600FFEFC600FFEFC600FFEFC600F7AD8400D621
            1000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE080000FFD69C00FFEFAD000000
            00000000000084008400000000000000000000000000FFEFAD00FFD69C00CE08
            000000000000000000000000000000000000CE080000FFD69C00FFEFAD000000
            00000000000000000000000000000000000000000000FFEFAD00FFD69C00CE08
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE000000FFCE8C00FFF7C6008400
            84008400840084008400840084008400840000000000FFF7C600FFCE8C00CE00
            000000000000000000000000000000000000CE000000FFCE8C00FFF7C6008400
            84008400840084008400840084008400840000000000FFF7C600FFCE8C00CE00
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE101000EF9C6B00FFF7D600FFEF
            C600FFE79C008400840000000000FFE79C00FFEFC600FFF7D600EF9C6B00CE10
            100000000000000000000000000000000000CE101000EF9C6B00FFF7D600FFEF
            C600FFE79C00FFE79C00FFE79C00FFE79C00FFEFC600FFF7D600EF9C6B00CE10
            1000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000D6424200DE523900FFEFB500FFFF
            E700FFF7D6008400840000000000FFF7D600FFFFE700FFEFB500DE523900D642
            420000000000000000000000000000000000D6424200DE523900FFEFB500FFFF
            E700FFF7D600FFEFC600FFEFC600FFF7D600FFFFE700FFEFB500DE523900D642
            4200000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000EFBDBD00CE101000E7734A00FFEF
            B500FFF7D600FFFFF700FFFFF700FFF7D600FFEFB500E7734A00CE101000EFBD
            BD0000000000000000000000000000000000EFBDBD00CE101000E7734A00FFEF
            B500FFF7D600FFFFF700FFFFF700FFF7D600FFEFB500E7734A00CE101000EFBD
            BD00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000E7949400CE101000DE52
            3900EF9C6B00FFCE8C00FFCE8C00EF9C6B00DE523900CE101000E79494000000
            00000000000000000000000000000000000000000000E7949400CE101000DE52
            3900EF9C6B00FFCE8C00FFCE8C00EF9C6B00DE523900CE101000E79494000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000F7C6C600D64A
            4A00CE101000CE000000CE000000CE101000D64A4A00F7C6C600000000000000
            0000000000000000000000000000000000000000000000000000F7C6C600D64A
            4A00CE101000CE000000CE000000CE101000D64A4A00F7C6C600000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000846B5200213142002131420021314200213142002131
            4200213142002131420021314200213142000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000094736300F7E7D600F7DED600E7D6C600E7CEC600D6C6
            B500D6BDB500D6BDB500D6B5AD00213142000000000000000000000000000000
            0000000000008C8C8C007B7B84007B736B007B736B007B7B84008C8C8C000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000FFA58400000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000FFA58400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000063849400526373004252
            6300314252002131420094736300F7E7D600B5A59400B5A59400B5A59400B5A5
            9400B5A59400B5A59400B5A59400213142000000000000000000000000007B7B
            84006B6B63006B635A006B5A52006B5A52006B5A52006B5A52006B635A006B6B
            63007B7B84000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000F78C5200D67B52000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000D67B5200F78C5200000000000000000000000000000000000000
            0000000000000000000000000000000000007384940073DEF70052DEFF0042CE
            F70018C6EF0010B5DE00947B6300F7EFE700F7DED600E7D6C600E7CEC600D6C6
            B500D6BDB500D6BDB500D6B5AD0021314200000000000000000073736B007B73
            6B00ADA59C00D6D6CE00F7F7F700F7F7F700F7F7F700F7F7F700D6D6CE00ADA5
            9C007B736B0073736B0000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000F78C5200D67B
            5A00000000000000000000000000000000000000000000000000000000000000
            0000D67B5A00F78C520000000000000000000000000000000000000000000000
            000000000000000000000000000000000000738C94007BDEF70063DEFF004AD6
            F70029CEEF0010BDEF00A5847300F7F7F700C6B5A500C6B5A500C6ADA500B5A5
            9400D6C6B500D6BDB500D6BDB500213142000000000073737300847B7300CECE
            CE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00CECECE00847B7B0073737300000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000C67B5A00F78C
            5200FFA58400000000000000000000000000000000000000000000000000FFA5
            8400F78C5200C67B5A0000000000000000000000000000000000000000000000
            000000000000000000000000000000000000848C94008CE7F70073DEFF005AD6
            F7004AD6F70018C6EF00A58C8400FFFFFF00F7F7F700F7EFE700F7DED600E7D6
            C600735A520063524200524A4200424242008C8C8C00736B6300CECEC600FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00CECEC600736B63008C8C8C000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000E77B
            4200F7946300000000000000000000000000000000000000000000000000F794
            6300E77B42000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000008494A50094E7F70084E7FF006BDE
            F7005AD6F70042CEEF00B5948400FFFFFF00C6B5A500C6B5A500C6ADA500F7E7
            D60084635200D6CEC6006352420000000000736B6B00A59C9400FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00A59C9400736B6B000000000000000000E77B4200D673
            4200C66B4200B5633100B55A310094523100000000000000000000000000C66B
            4200F78C5200FFA57B0000000000000000000000000000000000FFA57B00F78C
            5200C66B420000000000000000000000000094523100B55A3100B5633100C66B
            4200D6734200E77B42000000000000000000849CA50094E7F70094E7FF007BDE
            F7007BDEF7004AD6F700B59C9400FFFFFF00FFFFFF00FFFFFF00F7F7F700F7EF
            E700846B52008463520000000000000000005A525200CECECE00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF00CECECE005A5252000000000000000000E7845200E773
            3100F7845200F79C7300E794630000000000000000000000000000000000C66B
            4200E7845A00F794630000000000000000000000000000000000F7946300E784
            5A00C66B420000000000000000000000000000000000E7946300F79C7300F784
            5200E7733100E78452000000000000000000849CA500A5EFF7009CEFFF0084DE
            F70084DEF7005AD6F700B5A59400B59C9400B5948400A58C8400A5847300947B
            6300947363000000000000000000000000004A423900E7E7DE00F7F7EF00F7F7
            EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7
            EF00F7F7EF00F7F7EF00E7E7DE004A4239000000000000000000E7946300F784
            5200F7946300F7A57300AD7B6B0000000000000000000000000000000000C66B
            4200E77B4A00FFA57B0000000000000000000000000000000000FFA57B00E77B
            4A00C66B420000000000000000000000000000000000AD7B6B00F7A57300F794
            6300F7845200E7946300000000000000000094A5A500B5F7FF00A5EFFF0094E7
            F70094E7F70073DEF7005AD6F7004AD6F70042CEEF0018C6EF0010BDEF0010B5
            DE003139420000000000000000000000000052524A00BDBDAD00EFEFE700EFEF
            E700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEF
            E700EFEFE700EFEFE700BDBDAD0052524A000000000000000000E79C7300F79C
            7300F7A57300EF946B00B5634200B5634200000000000000000000000000A563
            3900E77B4A00FFBD9C0000000000000000000000000000000000FFBD9C00E77B
            4A00A5633900000000000000000000000000B5634200B5634200EF946B00F7A5
            7300F79C7300E79C7300000000000000000094A5B500B5F7FF00A5F7FF006384
            94006373840052738400526B7300526B730052637300425A73002173940010B5
            DE00424A630000000000000000000000000073736B0084847300E7E7D600E7E7
            D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7
            D600E7E7D600E7E7D6008484730073736B000000000000000000F7AD84000000
            0000FFBD9C00F7B59400E7946300C6734200C66B4200BD845A00B57B5200A563
            4200F78C5200EFC6AD0000000000000000000000000000000000EFC6AD00F78C
            5200A5634200B57B5200BD845A00C66B4200C6734200E7946300F7B59400FFBD
            9C0000000000F7AD8400000000000000000094ADB500B5F7FF00B5F7FF00638C
            940094CED60094EFF70084DEE70063CEE700529CB500425A63002184A50018C6
            EF00525A7300000000000000000000000000000000005A524A00ADA59400E7DE
            CE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DE
            CE00E7DECE00ADA594005A524A00000000000000000000000000F7AD94000000
            000000000000FFBD9C00F7B59400EF946B00D6734200B56B4200B56B3900E77B
            4A00EFBDA500000000000000000000000000000000000000000000000000EFBD
            A500E77B4A00B56B3900B56B4200D6734200EF946B00F7B59400FFBD9C000000
            000000000000F7AD9400000000000000000094ADB500B5F7F700B5F7FF00A5F7
            F700739CA500A5F7F7006B84840084CED600527384003163840042CEEF004AD6
            F7005263730000000000000000000000000000000000848484005A524A00A59C
            8C00EFEFDE00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00EFEF
            DE00A59C8C005A524A0084848400000000000000000000000000000000000000
            00000000000000000000FFBD9C00F7B59400EFB59C00EFB58C00EFB58C00EFBD
            AD00000000000000000000000000000000000000000000000000000000000000
            0000EFBDAD00EFB58C00EFB58C00EFB59C00F7B59400FFBD9C00000000000000
            0000000000000000000000000000000000000000000094ADB50094ADB50094AD
            B5006394A500A5EFF700A5EFF70094DEE700426B7300738C9400848C9400738C
            940000000000000000000000000000000000000000000000000084848400524A
            4A007B736300A59C8C00FFFFFF00FFFFFF00FFFFFF00FFFFFF00A59C8C007B73
            6300524A4A008484840000000000000000000000000000000000000000000000
            000000000000000000000000000000000000FFCEBD00FFBDA500F7CEB5000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000F7CEB500FFBDA500FFCEBD000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000084B5C60084B5C60084A5B5000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000073737300524A4A0039312900393129003931290039312900524A4A007373
            7300000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000C6734200B55A3100B55A3100A5522100A5522100944A
            2100944A210094422100AD296B00000000000000000000000000DE429C00735A
            5200B55A5200B55A5200B55A5200B55A5200B55A5200B55A5200B55A5200B55A
            5200735A52007339420073393100000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00009C6B42006342390000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000C67B5200FFEFE700FFDED600F7CEC600F7C6B500F7B5
            A500F7A59400F7A59400AD3152000000000000000000D66B7300F7949400735A
            5200C6ADAD00D6C6BD00E7DED600FFEFEF00FFEFEF00FFE7DE00F7DED600F7DE
            D600735A5200C65A52007339420000000000000000005A5A6300313131004A4A
            4A00000000000000000000000000000000000000000000000000000000004A4A
            4A00313131005A5A63000000000000000000000000000000000000000000D68C
            6B00B563420094523100634A3100000000000000000063423900634229000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000C67B5200FFFFF700FFEFE700FFDED600F7CEC600F7C6
            B500F7B5A500F7A59400AD3152000000000000000000D67B7300FFA5A500735A
            5200BDA59C00C6ADAD00D6C6BD00E7DED600FFEFEF00FFEFEF00FFE7DE00F7DE
            D600735A5200C65A520084424200000000000000000000000000313131003131
            3100000000000000000000000000000000000000000000000000000000003131
            310031313100000000000000000000000000000000000000000000000000E784
            520000000000000000008452310000000000C68C6B00B5634200634231003929
            2900000000000000000000000000000000000000000000000000000000000000
            00000000000000000000D68C6300FFFFFF00E7946300D6845200D6845200D684
            5200D6845200F7B5A500AD3152000000000000000000D67B8400FFADB500735A
            5200A5847B00BDA59C00C6ADAD00D6C6BD00E7DED600FFEFEF00FFEFEF00FFE7
            DE00735A5200C65A520084424200000000000000000000000000393939003131
            31005A5A630000000000000000000000000000000000000000005A5A63003131
            310039393900000000000000000000000000000000000000000000000000E78C
            520000000000000000009452310000000000D67B520000000000000000007342
            310000000000000000000000000000000000B5A59400634A3100634A3100634A
            3100634A3100634A3100D6947300FFFFFF00FFFFFF00FFF7F700F7E7D600F7D6
            C600F7CEBD00F7C6B500AD394A000000000000000000D67B8400FFB5B500735A
            5200735A5200735A5200735A5200735A5200735A5200735A5200735A5200735A
            5200735A5200C65A5200944A42000000000000000000000000006B7373003131
            3100393939006B6B6B007373730073737B00737373006B6B6B00393939003131
            31006B737300000000000000000000000000000000000000000000000000DEA5
            7B00E78C5200B56B420094523100AD7B6B00D67B520000000000000000009452
            310000000000000000000000000000000000B5A59400FFF7F700F7E7D600E7DE
            D600E7D6C600E7CEC600E7A58400FFFFFF00F7AD8400E79C7300E7946300D684
            5200D6845200F7CEC600B53939000000000000000000E7848400FFB5B500FFB5
            B500FFA5A500E7848400E77B8400D6737300D6737300D66B7300C6636300C663
            6300C65A5200C65A5200944A4200000000000000000000000000000000003131
            3100313131003131310031313100313131003131310031313100313131003131
            3100000000000000000000000000000000000000000000000000000000000000
            0000EF946B00E7845A00A5634A009C634200C6734A00D67B5200C66B4200BD9C
            8C0000000000000000000000000000000000B5A59400FFF7F700F7E7D600E7DE
            D600E7D6C600E7CEC600E7AD9400FFFFFF00FFFFFF00FFFFFF00FFFFF700F7EF
            E700FFDED600FFDED600AD4A31000000000000000000E78C9400FFB5B500FFB5
            B500FFB5B500FFA5A500E77B8400D6737300D6737300D66B7300C6636300C663
            6300C65A5200C65A5200944A4200000000000000000000000000000000005252
            5200313131004242420000000000000000000000000042424200313131005252
            5200000000000000000000000000000000000000000000000000000000000000
            000000000000EFA58C00E7845200D69C7B00D67B5200D67B5A00D6A58C000000
            000000000000000000000000000000000000B5A59400FFFFF700E7B58400E7A5
            7300E7A57300D69C7300E7BDA500FFFFFF00FFB59400FFB59400F7DED600E794
            6300B55A3100B55A3100A54A21000000000000000000E7848400FFB5B500FFBD
            B500D6636300D6636300D6636300C6524200B5523100B54A3100A5422100A539
            1000C6636300C6636300944A5200000000000000000000000000000000000000
            0000313131003131310000000000000000000000000031313100313131000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000084736B0073635200846B520000000000000000000000
            000000000000000000000000000000000000C6AD9400FFFFFF00FFFFF700F7F7
            F700F7EFE700F7E7D600F7C6A500FFFFFF00FFFFFF00FFFFFF00FFFFFF00F79C
            7300F7CEB500B55A3100000000000000000000000000E7848400FFB5B500D66B
            6300FFFFFF00FFFFFF00F7DED600F7DED600E7D6C600E7D6C600E7CEC600E7CE
            C600A5391000D66B7300A5525200000000000000000000000000000000000000
            0000393939003131310063636300000000006363630031313100393939000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000009484730084736300736352007B7B7300000000000000
            000000000000000000000000000000000000C6ADA500FFFFFF00FFCEA500F7BD
            9400E7B58400E7A57300F7CEB500FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7AD
            8400C66B310000000000000000000000000000000000E7848400FFB5B500D673
            7300FFFFFF00FFFFFF00FFFFFF00F7EFE700F7DED600E7D6C600E7CEC600E7D6
            C600A5422100E77B8400A5525200000000000000000000000000000000000000
            000063636B00313131003939390000000000393939003131310063636B000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000C6B5AD00A59C9400B5ADA5009484730073635200000000000000
            000000000000000000000000000000000000C6B5A500FFFFFF00FFFFFF00FFFF
            FF00FFF7F700F7EFE700F7CEB500F7C6B500F7C6B500F7BDA500F7B59400F7B5
            94000000000000000000000000000000000000000000E7848400FFB5B500E77B
            7300FFFFFF00FFFFFF00FFFFFF00F7F7F700F7EFE700F7DED600E7D6C600E7D6
            C600B54A3100E77B8400A5525200000000000000000000000000000000000000
            0000000000003131310031313100525A5A003131310031313100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000BDA5A500A594940000000000BDADA5009C8C7300AD9C8C000000
            000000000000000000000000000000000000D6BDB500FFFFFF00FFDEC600FFD6
            B500F7E7D600B5A59400AD9C8C00A5947B009C84730000000000000000000000
            00000000000000000000000000000000000000000000E7848400FFB5B500FF94
            9400FFFFFF00FFFFFF00FFFFFF00FFFFF700F7F7F700F7EFE700F7DED600E7D6
            C600C65A5200E77B8400B55A6300000000000000000000000000000000000000
            0000000000004A4A4A003131310031313100313131004A4A4A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000B59C9400BDADAD000000000000000000AD9C8C00AD9C94000000
            000000000000000000000000000000000000D6C6B500FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00C6AD9400D6CEC600947363000000000000000000000000000000
            00000000000000000000000000000000000000000000F7949400FFB5B500FF94
            9400FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700F7DE
            D600C65A5200E7848400B55A6300000000000000000000000000000000000000
            0000000000000000000031313100313131003131310000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000A59C9400000000000000000000000000C6B5B500B5A59C000000
            000000000000000000000000000000000000E7C6B500FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00C6B5A500A5846300000000000000000000000000000000000000
            00000000000000000000000000000000000000000000F7949400F7949400E79C
            A500E79CA500E79CA500E79CA500E7949400E7949400E78C9400E7848400D67B
            8400D67B7300D67B7300D6737300000000000000000000000000000000000000
            0000000000000000000039393900313131003939390000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000B5B5AD0000000000000000000000000000000000ADA5A5000000
            000000000000000000000000000000000000E7C6B500E7C6B500D6C6B500D6C6
            B500D6BDB500D6B5A50000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000FF000000FF000084000000840000008400000084
            000000840000008400000000FF000000FF000000000000000000B5848400B584
            8400B5848400B5848400B5848400B5848400B5848400B5848400B5848400B584
            8400B5848400B5848400B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000FF000000FF000000
            0000000000000084000000840000008400000084000000840000008400000084
            0000008400000000FF000000FF00000000000000000000000000000000000000
            000000000000000000000000FF000000FF0000FF000000FF000000FF000000FF
            000000FF000000FF00000000FF000000FF000000000000000000C6A59C00FFFF
            F700FFF7E700FFEFE700F7E7D600F7E7CE00F7DEC600F7DEBD00F7D6B500F7D6
            AD00EFCE9400F7D69C00B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000FF000000FF000000
            0000000000000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF00000000FF000000FF00000000000000000000000000000000000000
            000000000000000000000084000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000FF0000008400000000000000000000C6A59C00FFFF
            FF00FFFFF700FFF7E700F7E7D600F7E7CE00F7E7C600F7DEC600F7DEB500F7D6
            B500EFCE9C00EFCE9C00B5848400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000000000000000000000000000
            000000000000000000000084000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000FF0000008400000000000000000000C6ADA500FFFF
            FF00FFFFFF00FFFFF700FFEFE700F7E7D600F7E7D600F7E7CE00F7DEC600F7DE
            BD00EFCE9C00EFCE9C00B58484000000000029ADD60029ADD60031B5DE0021AD
            D60021ADD60021ADD60018A5CE001894BD001894BD001894BD00188CAD00107B
            9C00107394000000000000000000000000000000000000000000000000000000
            0000000000000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000000000000000000000000000
            000000000000000000000084000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000FF0000008400000000000000000000C6ADA500FFFF
            FF00FFFFFF00FFFFFF00FFF7EF00FFEFE700F7E7D600F7E7CE00F7E7C600F7DE
            C600F7D6AD00EFCE9400B58484000000000029ADD600219CBD0084E7FF0084E7
            FF0084E7FF0084E7FF0073DEFF006BD6FF0052CEFF0052CEFF0042C6F70042C6
            F700107394000000000000000000000000000000000000000000000000000000
            0000000000000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000000000000000000000000000
            000000000000000000000084000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000FF0000008400000000000000000000CEB5AD00FFFF
            FF00FFFFFF00FFFFFF00FFF7F700FFF7EF00FFEFDE00F7E7D600F7E7CE00F7E7
            C600F7D6B500EFCE9C00B58484000000000029ADD60084C6D600219CBD0084E7
            FF0084E7FF0084E7FF0084E7FF0084E7FF0063D6FF0052CEFF0052CEFF0042C6
            F70042C6F7001073940000000000000000000000000000000000000000000000
            0000000000000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000000000000000000000000000
            000000000000000000000084000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000FF0000008400000000000000000000D6B5AD00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7EF00FFEFE700F7E7D600F7E7
            CE00F7DEBD00F7D6A500B58484000000000029ADD60084D6F700219CBD0084E7
            FF0084E7FF0084E7FF0084E7FF0084E7FF0073DEFF0063D6FF0063D6FF0052CE
            FF0042C6F7001073940000000000000000000000000084848400848484008484
            8400848484000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000FF000000FF00848484008484
            840084848400848484000000FF000000FF0000FF000000FF000000FF000000FF
            000000FF000000FF00000000FF000000FF000000000000000000D6BDB500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7F700FFEFE700FFEF
            E700F7E7D600F7D6AD00B58484000000000029ADD60084DEF70084CEE70021A5
            CE0084E7FF0084E7FF0084E7FF0084E7FF0084E7FF0073D6FF0063DEFF0063D6
            FF0063D6FF0042C6F7001073940000000000000000008484840084FFFF0084FF
            FF0084FFFF000084000000FF000000FF000000FF000000FF000000FF000000FF
            000000FF000000FF000000840000000000000000FF000000FF0084FFFF0084FF
            FF0084FFFF0084FFFF000000FF000000FF000084000000840000008400000084
            000000840000008400000000FF000000FF000000000000000000D6BDB500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFF7F700FFF7F700F7F7
            EF00EFEFDE00E7DEC600B58484000000000029ADD60094E7F70094E7FF0021A5
            CE0084E7FF0084E7FF0084E7FF0084E7FF0084E7FF0073DEFF0063DEFF0063DE
            FF0063D6FF0063D6FF001073940000000000000000008484840084FFFF0084FF
            FF0084FFFF000084000000840000008400000084000000840000008400000084
            0000008400000084000000840000000000008484840084FFFF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000000000000000000000DEC6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00F7F7EF00E7DEC600B58484000000000029ADD60094E7F700A5EFFF0084CE
            E70029ADD60084E7FF0084E7FF0084E7FF0084E7FF0084E7FF0084E7FF0084E7
            FF0073DEFF0073DEFF0052CEFF0010739400000000008484840084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000008484840084FFFF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000000000000000000000DEC6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFF700F7F7EF00EFEF
            DE00E7DEC600E7DEC600B58484000000000029ADD600A5EFF700A5EFFF00A5EF
            FF0029ADD60029ADD60029ADD60021A5CE00219CBD00218CB500218CB5002184
            A5002184A50018849C0018849C0010739400000000008484840084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000008484840084FFFF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7E700C6A5
            9400B5948C00B58C8400B58484000000000029ADD600A5EFF700A5F7FF00A5EF
            FF00A5EFFF0084DEFF0063DEFF0063DEFF008CEFFF0094EFFF0073DEF70063DE
            FF0010849C00000000000000000000000000000000008484840084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000008484840084FFFF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7F7EF00EFE7D600BD8C
            7300F7E7C600F7E7C600C6846B000000000029ADD600A5F7F700B5F7F700A5F7
            FF00A5EFFF00A5EFFF0073DEFF0018ADD60018A5C60018A5C60018A5C600109C
            B5001094AD00000000000000000000000000000000000000FF000000FF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000FF000000FF00000000008484840084FFFF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF0084FFFF0084848400000000000000
            0000000000000000000000000000000000000000000000000000EFCEBD00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00F7EFE700EFE7CE00C694
            7B00F7E7C600CE947300000000000000000021ADD600A5D6E700B5F7F700B5F7
            F700A5F7FF00A5EFFF00109CB500000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000FF000000FF008484
            8400848484008484840084848400848484008484840084848400000000000000
            0000000000000000FF000000FF00000000000000FF000000FF0084FFFF0084FF
            FF0084FFFF0084FFFF0084FFFF0084FFFF000000FF000000FF00000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500FFF7
            F700FFF7EF00FFF7EF00FFF7EF00FFF7EF00FFF7EF00EFE7D600E7DEC600C694
            7B00CE9C84000000000000000000000000000000000031B5DE0029ADD60018A5
            C60018A5C600109CB50000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000FF000000FF00848484008484
            8400848484008484840084848400848484000000FF000000FF00000000000000
            0000000000000000000000000000000000000000000000000000E7C6B500EFCE
            B500EFCEB500EFCEB500EFCEB500E7C6B500E7C6B500EFCEB500D6BDB500BD84
            7B00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000008C9494007B8484007B8484007B84
            84008C9494000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000009CA5A5006B4242009C9C9C009C9C9C009C9C
            9C006B4242009CA5A50000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000008C8C8C006B3131009C8484009C8484009C84
            84006B3131008C8C8C0000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            00000000000000000000000000009C6363006B3131006B4242006B4242006B42
            42006B3131009C63630000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            00000000000000000000000000006B3131006B3131006B3131006B3131006B31
            31006B3131006B31310000000000000000000000000000000000000000000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000BDBDBD006B6B6B00BDBD
            BD00000000000000000000000000000000000000000000000000000000000000
            0000FFFFFF0000FFFF00FFFFFF0000FFFF000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000848484008484840000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF0000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            00000000000000000000000000007B84840000000000CECECE006B6B6B00CECE
            CE00000000007B84840000000000000000000000000000000000000000000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000084848400848484000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CECECE00E7E7E700CECECE00E7E7
            E700CECECE000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000848484008484840000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF0000000000848484008484840084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            000000000000000000000000000000000000FFFFFF00FFFFFF00BDBDBD00FFFF
            FF00FFFFFF000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000FF000000FF000000
            000000000000000000000000FF0000000000E7E7E700FFFFFF0084848400FFFF
            FF00E7E7E7000000000000000000000000000000000084848400848484008484
            840084848400848484000000000000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            00000000000000000000000000000000000000000000000000000000FF000000
            FF00000000000000FF000000FF008C94940000000000FFFFFF006B6B6B00FFFF
            FF00000000008C94940000000000000000000000000084848400848484008484
            8400848484008484840000000000FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            0000000000000000000000000000000000000000000000000000000000000000
            FF000000FF000000FF00000000000000000000000000BDBDBD006B6B6B00BDBD
            BD00000000000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000000000000000000000FFFFFF0000FF
            FF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000000000000000000000000000000000
            FF000000FF000000FF000000000000000000949C9C00000000006B6B6B000000
            0000949C9C000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000000000000000000000FFFF00FFFF
            FF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            00000000000000000000000000000000000000000000000000000000FF000000
            FF00000000000000FF000000FF00000000000000000063636300000000006363
            6300000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000FF000000FF000000
            000000000000000000000000FF000000FF00000000008C949C00000000008C94
            9C00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000007B73
            6B00635A52005A524A005A524A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000635A5200A5AD
            AD00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000006B6363009CA5A5000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            840084848400848484000000000000000000946B6300946B6300946B6300946B
            6300946B6300946B6300946B6300946B6300946B6300946B6300946B6300946B
            6300946B6300946B6300946B6300000000000000000000000000000000000000
            00005A5A5A001818180018181800181818001818180018181800181818001818
            180018181800000000000000000000000000000000005A524A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            840084848400848484000000000000000000946B63005ABD5A005ABD5A005ABD
            5A005ABD5A005ABD5A005ABD5A005ABD5A005ABD5A0063A55200DED6A500DED6
            A500DED6A500DED6A500946B6300000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE0018181800000000000000000000000000000000006B635A00949494000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000004A42310039211000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000848484008484840000000000000000008C6B5A0052B5520052B5520052B5
            520052B5520052B5520052B5520052B55200218C2100BDCE9400BDCE9400BDCE
            9400BDCE940094BD73008C6B5A00000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE0018181800000000000000000000000000000000009C9C9C0063635A000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000031211000524A3900000000000000000000000000000000000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            0000848484008484840000000000000000008C635A0042A5420042A5420042A5
            420042A5420042A5420042A5420010841000ADC68400ADC68400ADC68400ADC6
            840084B56300FFDEBD008C635A00000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE001818180000000000000000000000000000000000000000006B635A008C8C
            8C00000000000000000000000000000000000000000000000000312110000000
            0000312110003121100000000000000000000000000000000000000000000000
            0000FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            000084848400848484000000000000000000845A5200107B1000299429002994
            29002994290029942900107B1000FFDEBD006BAD5200A5BD7B00A5BD7B006BAD
            5200FFDEBD00FFDEBD00845A5200000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000004A39
            3100A5ADAD000000000000000000000000000000000000000000291808002918
            1000291810003931290000000000000000000000000000000000000000000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            0000000000000000000000000000000000007B5A5200FFDEBD00107B1000188C
            1800188C1800107B1000FFDEBD00FFDEBD00FFDEBD0063A5520063A55200FFDE
            BD00FFDEBD00FFDEBD007B5A5200000000000000000000000000000000000000
            00005A5A5A00FFFFFF009C633100FFEFCE009C633100FFCECE009C633100FFCE
            CE00181818000000000000000000000000000000000000000000000000000000
            000042393100A5ADAD0000000000000000000000000000000000211808002118
            0800211808002118080021180800000000000000000000000000000000000000
            0000FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            0000000000000000000000000000000000007B524A00FFD6AD00FFD6AD00107B
            1000107B1000FFD6AD00FFD6AD00FFD6AD00FFD6AD00FFD6AD00FFD6AD00FFD6
            AD00FFD6AD00FFD6AD007B524A00000000000000000000000000000000000000
            00005A5A5A00FFCECE009C633100FFCECE009C6331009C9C63009C6331009C9C
            6300181818000000000000000000000000000000000000000000000000000000
            00000000000042393100A5ADAD00000000000000000000000000211008002110
            0800211008002110080000000000000000000000000084848400848484000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            000000000000000000000000000000000000734A4200FFCE9400FFCE9400FFCE
            9400FFCE9400FFCE9400FFCE9400FFCE9400FFCE9400FFCE9400FFCE9400FFCE
            9400FFCE9400FFCE9400734A4200000000000000000000000000000000005A5A
            5A00633100006331000063310000633100006331000063310000633100006331
            0000633100001818180000000000000000000000000000000000000000000000
            0000000000000000000039312900A5ADAD000000000000000000181008001810
            0800181008000000000000000000000000000000000084848400848484000000
            0000FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF000000
            000000000000000000000000000000000000734A4200FFBD7B00FFBD7B00FFBD
            7B00FFBD7B00FFBD7300FFBD7B00FFBD7B00FFBD7B00FFBD7300FFBD7300FFBD
            7300FFBD7B00FFBD7B00734A4200000000000000000000000000000000005A5A
            5A00FFCECE00FFEFCE00F7F7F700FFEFCE00FFCECE00FFEFCE00FFCECE00FFCE
            CE00FFCECE001818180000000000000000000000000000000000000000000000
            0000000000000000000000000000393129008C94940000000000100808001008
            0800000000000000000000000000000000000000000084848400848484000000
            000000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF00FFFFFF0000FFFF000000
            0000000000000000000000000000000000006B423900FFAD5A00FFAD5A00FFAD
            5A00FFAD5A00FFAD5A00FFAD5A00FFAD5A00FFAD5A00FFAD5A00FFAD5A00FFAD
            5A00FFAD5A00FFAD5A006B423900000000000000000000000000000000000000
            00005A5A5A005A5A5A005A5A5A009C633100FFCECE009C6331005A5A5A005A5A
            5A008484840000000000000000000000000000000000000000004A4A42004A42
            4200848C8C00000000000000000000000000393129007B848400100800000000
            0000000000000000000000000000000000000000000084848400848484000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000006B4231006B423100634231006B42
            31006B4231006B4231006342310063423900634239006B4239006B4239006342
            39006B423900634239006B423100000000000000000000000000000000000000
            0000000000000000000000000000181818001818180018181800000000000000
            00000000000000000000000000000000000000000000524A4200000000000000
            0000312921008484840000000000000000000000000039312900000000000000
            0000000000000000000000000000000000000000000084848400848484008484
            8400848484008484840000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000004A4A4200393931007B8484007B84840039312900000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000312921004A4A420000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000A56B630084736B000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000010104A0010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000AD946300EFEFDE00A56B6300A56B
            630084736B000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000FF000000FF000000000000000000000000000000FF000000
            FF00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000010104A006363A5003939840010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000A59C8400AD946300EFEFDE00CEBD
            9C00A56B6300A56B630000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000FF000000FF000000000000000000000000000000FF000000
            FF00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003939
            84008484C6006363A5006363A50010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000AD946300D6CEAD00F7F7
            E700D6C6AD00C6AD9400A56B6300000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000039398400B5B5
            EF008484C6008484C60010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000A59C8C00AD946300FFFF
            FF00DEDEBD00D6C6AD00C6AD9400A56B63000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000BDA59400D67B
            4A00EF6B2900EF6B2100EF6B2100EF6B2900D67342006363D600FFFFFF00B5B5
            EF00B5B5EF00393984000000000000000000000000000000000094ADAD00639C
            9C0094ADAD0063CEFF0063CEFF0063CEFF0063CEFF0063CEFF0063CEFF0063CE
            FF0063CEFF0063CEFF0000000000000000000000000000000000AD946300DEDE
            BD00FFFFFF00DEDEBD00D6C6AD00C6AD9400A56B630000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000CE8C7300E75A2900F794
            6B00FFCEB500FFEFEF00FFEFEF00FFCEB500F7946B00DE5A29006363D600FFFF
            FF00393984000000000000000000000000000000000000000000000000000000
            000094ADAD009CCEFF009CCEFF009CCEFF009CCEFF009CCEFF009CCEFF009CCE
            FF009CCEFF009CCEFF000000000000000000000000000000000000000000AD94
            6300DEDEBD00FFFFFF00DEDEBD00D6C6AD00C6AD9400A56B6300000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CEAD9C00DE4A2100F79C8400FFFF
            F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700F79C8400DE4A21006363
            D600000000000000000000000000000000000000000000000000FF9C9C000000
            000094ADAD0094ADAD0094ADAD009CCEFF009CCEFF009CCEFF009CCEFF009CCE
            FF009CCEFF009CCEFF0000000000000000000000000000000000000000000000
            0000AD946300DEDEBD00FFFFFF00DEDEBD00D6C6AD00C6AD9400A56B63000000
            000010104A000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE524200EF735A00FFF7DE00FFF7
            DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00FFF7DE00EF735A00CE52
            4200000000000000000000000000000000000000000000000000FF9C9C000000
            0000000000000000000094ADAD009CCEFF009CCEFF009CCEFF009CCEFF009CCE
            FF009CCEFF009CCEFF0000000000000000000000000000000000000000000000
            000000000000AD946300DEDEBD00FFFFFF00DEDEBD00D6C6AD00C6AD94001010
            4A003939840010104A0000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000D6211000F7AD8400FFEFC600FFEF
            C600FFEFC600FFEFC600FFEFC600FFEFC600FFEFC600FFEFC600F7AD8400D621
            100000000000000000000000000000000000FF9C9C00FF9C9C00FF9C9C00FF9C
            9C00FF9C9C0000000000C6D6EF00C6D6EF00C6D6EF00C6D6EF00C6D6EF00C6D6
            EF00C6D6EF00C6D6EF0000000000000000000000000000000000000000000000
            00000000000000000000AD946300DEDEBD00FFFFFF00DEDEBD0010104A003939
            84003939840010104A000000000000000000000000000000FF000000FF000000
            0000000000000000FF000000FF000000000000000000000000000000FF000000
            FF0000000000000000000000FF000000FF00CE080000FFD69C00FFEFAD00FFEF
            AD00FFEFAD00FFEFAD00FFEFAD00FFEFAD00FFEFAD00FFEFAD00FFD69C00CE08
            0000000000000000000000000000000000000000000000000000FF9C9C000000
            000094ADAD00C6D6EF00C6D6EF00C6D6EF00C6D6EF00C6D6EF00C6D6EF00C6D6
            EF00C6D6EF00C6D6EF0000000000000000000000000000000000000000000000
            0000000000000000000000000000AD946300DEDEBD00393984008484C6006363
            A50010104A0010104A000000000000000000000000000000FF000000FF000000
            0000000000000000FF000000FF000000000000000000000000000000FF000000
            FF0000000000000000000000FF000000FF00CE000000FFCE8C00FFF7C600FFE7
            A500FFE79C00FFE79C00FFE79C00FFE79C00FFE7A500FFF7C600FFCE8C00CE00
            0000000000000000000000000000000000000000000000000000FF9C9C000000
            0000FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00FFFFFF0000000000000000000000000000000000000000000000
            00000000000000000000000000000000000039398400CECEF7009C9CDE001010
            4A006363A5003939840010104A00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000CE101000EF9C6B00FFF7D600FFEF
            C600FFE79C00FFE79C00FFE79C00FFE79C00FFEFC600FFF7D600EF9C6B00CE10
            1000000000000000000000000000000000000000000000000000316363003163
            9C0031639C0031639C0031639C0031639C00319C9C0031636300316363003163
            6300316363003163630000000000000000000000000000000000000000000000
            00000000000000000000000000006363D600FFFFFF009494E70039398400B5B5
            EF008484C6006363A5003939840010104A000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000D6424200DE523900FFEFB500FFFF
            E700FFF7D600FFEFC600FFEFC600FFF7D600FFFFE700FFEFB500DE523900D642
            4200000000000000000000000000000000000000000000000000000000003163
            6300C6D6EF00D6E7E700D6E7E700D6E7E7003163630084848400000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000006363D6006363D6006363D600FFFF
            FF00B5B5EF008484C6006363A50010104A00000000000000FF000000FF000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000FF000000FF00EFBDBD00CE101000E7734A00FFEF
            B500FFF7D600FFFFF700FFFFF700FFF7D600FFEFB500E7734A00CE101000EFBD
            BD00000000000000000000000000000000000000000000000000000000000000
            0000316363003163630031636300316363008484840000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000006363
            D600FFFFFF00B5B5EF008484C60039398400000000000000FF000000FF000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000FF000000FF0000000000E7949400CE101000DE52
            3900EF9C6B00FFCE8C00FFCE8C00EF9C6B00DE523900CE101000E79494000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00006363D6006363D6007373CE00000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000F7C6C600D64A
            4A00CE101000CE000000CE000000CE101000D64A4A00F7C6C600000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000006B5A52006B5A52007B73
            6B00000000006B5A52006B5A52007B736B00000000006B5A52006B5A52007B73
            6B00000000006B5A52006B5A5200000000000000000000000000000000007B7B
            7B00635A5200635A5200635A5200635A4A00635A4A00635A4A00635A5200635A
            4A007B7B7B000000000000000000000000000000000000000000635A5200635A
            5200635A5200635A5200635A5200635A5200635A5200635A5200635A5200635A
            5200635A5200635A52000000000000000000000000006363B5005252B5005252
            B5005252B5005252B5005252B5005252B5000000000000000000000000000000
            00000000000000000000000000000000000000000000635A5200000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000635A5200000000000000000000000000000000006352
            4A00CECECE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECE
            CE0063524A000000000000000000000000000000000000000000635A4A00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00635A4A0000000000000000004A4AB500C6C6EF00ADADEF00ADAD
            EF00ADADEF00ADADEF00ADADEF008C8CC6004A4AB50000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000736B6300000000000000000000000000737373005A52
            4A00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF005A524A0073737300000000000000000000000000000000005A524A00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF005A524A0000000000000000005A5AAD00C6C6EF00BDBDF700BDBD
            F700BDBDF700BDBDF700BDBDF7008484BD009C9CCE004A4AAD00000000000000
            000000000000000000000000000000000000000000006B635A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000524A4200CECE
            C600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00CECEC600524A4200000000000000000000000000000000005A524200FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF005A5242000000000000000000000000004242A500D6DEF700C6C6
            F700C6C6F700C6C6F700C6C6F700ADADE7008484BD00BDBDDE004242A5000000
            000000000000000000000000000000000000000000005A4A4200000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000005A4A4200000000000000000073737300524A3900FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00524A390073737300000000000000000000000000524A4200FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00524A42000000000000000000000000005252A500B5B5DE00DEDE
            FF00DEDEFF00DEDEFF00DEDEFF00DEDEEF008484BD009C9CCE00BDBDDE004242
            9C000000000000000000000000000000000000000000524A4200000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000524A420000000000000000004A423900CEC6C600FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00CEC6C6004A42390000000000000000000000000052423900F7F7
            EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7
            EF00F7F7EF00524239000000000000000000000000000000000039429400FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00BDBDDE008484BD009C9CCE00BDBD
            DE00424294000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000635A5200000000000000000042393100FFFFF700FFFF
            F700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFFF700FFFF
            F700FFFFF700FFFFF700423931000000000000000000000000004A423900EFEF
            E700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEF
            E700EFEFE7004A423900000000000000000000000000000000004A4A9C00D6D6
            F700ADADEF00ADADEF00ADADEF00ADADEF00ADADEF007B7BB5008C8CC6009C9C
            CE00B5B5D6004A4A9C000000000000000000000000005A524A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000042393100BDBDB500F7F7
            EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7
            EF00F7F7EF00BDBDB5004239310000000000000000000000000042393100E7E7
            D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7
            D600E7E7D6004239310000000000000000000000000000000000000000004239
            8C00DEDEFF00BDBDF700BDBDF700BDBDF700BDBDF700BDBDF7007B7BB5008C8C
            C600ADADD6005252940000000000000000000000000042393100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000004239310000000000000000008C8C8C0039312900EFE7
            DE00EFE7DE00EFE7DE00EFE7DE00EFE7DE00EFE7DE00EFE7DE00EFE7DE00EFE7
            DE00EFE7DE00393129008C8C8C0000000000000000000000000042393100E7DE
            CE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DE
            CE00E7DECE004239310000000000000000000000000000000000000000000000
            000042398C00E7E7FF00C6C6F700C6C6F700C6C6F700C6C6F700C6C6F7007B7B
            BD009C9CCE00B5B5D60042429400000000000000000039312900000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000003931290000000000000000000000000031292100ADAD
            9C00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DE
            CE00ADAD9C00312929000000000000000000000000000000000039312900DED6
            BD00DED6BD00DED6BD00DED6BD00DED6BD00DED6BD00DED6BD00DED6BD00DED6
            BD00DED6BD003931290000000000000000000000000000000000000000000000
            00000000000042398C00E7E7FF00C6C6F700C6C6F700C6C6F700C6C6F700C6C6
            F7008484BD009C9CCE0052529400000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000524A42000000000000000000000000008C8C8C003129
            2100DED6C600DED6C600DED6C600DED6C600DED6C600DED6C600DED6C600DED6
            C600312921008C8C8C000000000000000000000000000000000031292100FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF003129210000000000000000000000000000000000000000000000
            0000000000000000000042398C00EFEFFF00DEDEFF00DEDEFF00DEDEFF00DEDE
            FF00C6C6F7008C8CC6008484BD0042428C00000000004A423900000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003129
            2100CECEC600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECE
            C600312921000000000000000000000000000000000000000000312921003129
            2100312921003129210031292100312921003129210031292100312921003129
            2100312921003129210000000000000000000000000000000000000000000000
            000000000000000000000000000042398C00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00E7E7F7009494C60042398C000000000031292100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000031292100000000000000000000000000000000009494
            9400312921003129210031292100312921003129210031292100312921003129
            2100949494000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000004242840042398C0042398C004239
            8C0042398C0042398C0042428400000000000000000031292100312921000000
            00004A4242003129210031292100000000004A42420031292100312921000000
            00004A4242003129210031292100000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000525A5A000000
            0000000000000000000000000000000000006363630063636300000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000008C9494007B8484007B8484007B8484008C949400000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000007B73
            6B00635A52005A524A005A524A00000000000000000000000000000000000000
            00000000000000000000000000000000000000000000636B6B00212121000000
            00000000000000000000000000005A5A5A0084848400848484005A5A5A000000
            0000000000000000000000000000000000000000000000000000000000000000
            00009CA5A5006B4242009C9C9C009C9C9C009C9C9C006B4242009CA5A5000000
            000000000000000000000000000000000000000000000021210000212100216B
            84004A7384000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000635A5200A5AD
            AD00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000018212100000000000000
            000000000000000000005A5A5A00848484009C9C9C00C6C6C600A5A5A5005252
            5200000000000000000000000000000000000000000000000000000000000000
            00008C8C8C006B3131009C8484009C8484009C8484006B3131008C8C8C000000
            00000000000000000000000000000000000000000000002121004A9CC6005AA5
            CE0029739400216B8400526B8400000000000000000000000000000000000000
            000000000000000000000000000000000000000000006B6363009CA5A5000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000008080800000000000000
            00000000000052525200848484009C9C9C00CECECE00BDBDBD00B5B5B500A5A5
            A5004A4A4A000000000000000000000000000000000000000000000000000000
            00009C6363006B3131006B4242006B4242006B4242006B3131009C6363000000
            00000000000000000000000000000000000000000000398CAD005AADD60084CE
            F7006BB5DE005AADCE0000398C00526B84000000000000000000000000000000
            000000000000000000000000000000000000000000005A524A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00004A4A4A00848484009C9C9C00CECECE00B5B5B5009494940094949400B5B5
            B500949494004A4A4A0000000000000000000000000000000000000000000000
            00006B3131006B3131006B3131006B3131006B3131006B3131006B3131000000
            0000000000000000000000000000000000000000000073A5B500398CAD008CCE
            FF0084CEF700009CFF000063CE0000398C00526B840000000000000000000000
            000000000000000000000000000000000000000000006B635A00949494000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000004A42310039211000000000000000000000000000000000003939
            3900848484009C9C9C00CECECE00B5B5B500949494009C9C9C00848484008484
            84009C9C9C008484840042424200000000000000000000000000000000000000
            00000000000000000000BDBDBD006B6B6B00BDBDBD0000000000000000000000
            0000000000000000000000000000000000000000000000000000398CAD00FFFF
            FF0000CEFF0000B5FF00009CFF000063CE0000398C00526B8400000000000000
            000000000000000000000000000000000000000000009C9C9C0063635A000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000031211000524A3900000000000000000000000000000000008484
            84009C9C9C00CECECE00B5B5B500949494009494940084848400737373007B7B
            7B00ADADAD00CECECE0039393900000000000000000000000000000000000000
            00007B84840000000000CECECE006B6B6B00CECECE00000000007B8484000000
            0000000000000000000000000000000000000000000000000000000000002152
            BD00FFFFFF0000CEFF0000B5FF00009CFF000063CE0000398C00526B84000000
            00000000000000000000000000000000000000000000000000006B635A008C8C
            8C00000000000000000000000000000000000000000000000000312110000000
            000031211000312110000000000000000000000000000000000000000000CECE
            CE00CECECE00B5B5B5004A4A4A00101010005A5A5A00737373006B6B6B00B5B5
            B500CECECE003131310000000000000000000000000000000000000000000000
            000000000000CECECE00E7E7E700CECECE00E7E7E700CECECE00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00002152BD00FFFFFF0000CEFF0000B5FF00009CFF000063CE0000398C00526B
            8400000000000000000000000000000000000000000000000000000000004A39
            3100A5ADAD000000000000000000000000000000000000000000291808002918
            1000291810003931290000000000000000000000000018181800000000002929
            2900B5B5B5009C9C9C0010101000C6C6C600101010006B6B6B00B5B5B500DEDE
            DE00292929000000000000000000000000000000000000000000000000000000
            000000000000FFFFFF00FFFFFF00BDBDBD00FFFFFF00FFFFFF00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000002152BD00FFFFFF0000CEFF0000B5FF00009CFF000063CE003131
            310063636B000000000000000000000000000000000000000000000000000000
            000042393100A5ADAD0000000000000000000000000000000000211808002118
            0800211808002118080021180800000000000000000000000000181818000000
            000029292900CECECE005A5A5A00181818004A4A4A00B5B5B500FFFFFF002929
            2900000000000000000000000000000000000000000000000000000000000000
            000000000000E7E7E700FFFFFF0084848400FFFFFF00E7E7E700000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000002152BD00FFFFFF0000CEFF0000BDFF00424242009C9C
            9C003131310063636B0000000000000000000000000000000000000000000000
            00000000000042393100A5ADAD00000000000000000000000000211008002110
            0800211008002110080000000000000000000000000000000000000000003939
            39000000000021212100CECECE0010101000B5B5B500FFFFFF00181818000000
            0000000000000000000000000000000000000000000000000000000000000000
            00008C94940000000000FFFFFF006B6B6B00FFFFFF00000000008C9494000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000002152BD00FFFFFF0063636300CECECE009C9C
            9C009C9C9C003131310063638C00000000000000000000000000000000000000
            0000000000000000000039312900A5ADAD000000000000000000181008001810
            0800181008000000000000000000000000000000000000000000000000000000
            000000000000000000001818180018181800FFFFFF0021212100080808000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000BDBDBD006B6B6B00BDBDBD0000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000063636300D6EFCE00CECECE00CECE
            CE00424242005252E70031319C006B6B94000000000000000000000000000000
            0000000000000000000000000000393129008C94940000000000100808001008
            0800000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000002121210000000000080808000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000949C9C00000000006B6B6B0000000000949C9C00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000063636300FFFFFF006363
            63009C9CFF006363FF005252E70031319C0000000000000000004A4A42004A42
            4200848C8C00000000000000000000000000211884000808EF00100800000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000101010000000000000000000101010000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000063636300000000006363630000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000063636300FFFF
            FF009C9CFF009C9CFF006363FF005252BD0000000000524A4200000000000000
            0000312921008484840000000000000000001008EF006363FF001010F7000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000313131005A5A63005A5A6300313131000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000008C949C00000000008C949C0000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000005252
            BD00FFFFFF009C9CFF005252BD00949CC6000000000000000000000000000000
            0000000000004A4A4200393931007B848400525ACE000808E7006B6BDE000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000003131310031313100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00005252BD005252BD00949CC600000000000000000000000000000000000000
            0000000000000000000000000000312921004A4A420000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000018314A008CC6FF005AADFF005AADFF005A9CEF004A8CC6004A84
            B50018314A000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000006B5A
            52004A5252000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000396B94008CC6FF005AADFF005AADFF005A9CEF004A8CC6004A84
            B50018314A00000000000000000000000000FF9C0000FF4A1800FF4A1800FF4A
            1800FF4A1800FF4A180000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000635A
            52004A4A52000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000018314A008CC6FF008CC6FF008CC6FF005AADFF005AADFF005A9CEF004A84
            B50018314A0000000000000000000000000000000000FF9C0000FFFFFF00FFFF
            FF00FFFF9C00FFA55200FF4A1800000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000635A52006B6B
            6B00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000004A5252004A4A52004A525200635A
            52004A4A4A004A4A4A00424A4A00424A4A00424A4A0042424A00424242004242
            4200525252000000000000000000000000000000000000000000000000001831
            52008CC6FF00ADD6FF008CC6FF008CC6FF007BBDFF0073B5FF005AADFF00528C
            CE00396B94002139520000000000000000000000000000000000FF9C0000FFFF
            FF00FFFFFF00FFFF9C00FFA55200FF4A18000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000949CA5006352
            4A006B6B6B000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000005A524A005A524A00525252005A52
            4A00525252005A524A005A524A005A524A005A524A005A524A005A524A005A52
            4A004A5252000000000000000000000000000000000000000000213952008CC6
            FF00ADD6FF00CEE7FF00ADD6FF00ADD6FF008CC6FF008CC6FF0073B5FF005AAD
            FF004A84B500213952000000000000000000000000000000000000000000FF9C
            0000FFFFFF00FFFFFF00FFFF9C00FFA55200FF4A180000000000000000000000
            000000000000000000000000000000000000000000000000000000000000949C
            A5005A524A006B6B6B0000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000005A52
            42004A52520000000000000000000000000000000000000000004A5252005A52
            42004A52520000000000000000000000000000000000425A730021395A00ADD6
            FF00CEE7FF00CEE7FF00CEE7FF00CEE7FF00ADD6FF008CC6FF0084BDFF0073B5
            FF006BB5FF004A84B50021395A00000000000000000000000000000000000000
            0000FF9C0000FFFFFF00DECEBD00423121004231210000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000949CA500524A42006B6B6B00000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000524A
            42004A52520000000000000000000000000000000000524A420000000000524A
            42004A5252000000000000000000000000000000000021425A00ADD6FF00CEE7
            FF009CCEFF00CEE7FF00CEE7FF00CEE7FF00CEE7FF00ADD6FF00ADD6FF008CC6
            FF007BBDFF005AADFF0021395A00000000000000000000000000000000000000
            000000000000FF9C0000A58C6300DECEBD00A58C630042312100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000949CA500524A39006B6B6B000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000524A
            39004A5252000000000000000000000000005242390000000000000000005242
            39004A525200000000000000000000000000214263008CC6FF00CEE7FF008CC6
            FF0021426300CEE7FF00CEE7FF00CEE7FF00CEE7FF00CEE7FF00CEE7FF008CC6
            FF00ADD6FF008CC6FF004A84B500000000000000000000000000000000000000
            00000000000000000000A58C6300FFFFFF00DECEBD00A58C6300423121000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000949CA5004A4239006B6B6B0000000000000000000000
            0000000000000000000000000000000000000000000000000000000000004A42
            39004A4A520000000000000000004A4239000000000000000000000000004A42
            39004A52520000000000000000000000000029426300CEE7FF008CC6FF002142
            630029426300CEE7FF00CEE7FF008CC6FF00CEE7FF008CC6FF00CEE7FF008CC6
            FF004A84B500ADD6FF005AADFF00294263000000000000000000000000000000
            0000000000000000000000000000A58C6300FFFFFF00DECEBD00A58C63004231
            2100000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000949CA500423931006B6B6B00000000000000
            0000000000000000000000000000000000000000000000000000000000004239
            3100424A4A00000000004A393100000000000000000000000000000000004239
            31004A52520000000000000000000000000000000000294A6B004A84B5000000
            0000294A6B00CEE7FF004A84B5008CC6FF00CEE7FF004A84B500CEE7FF00ADD6
            FF00294A6B00CEE7FF008CC6FF00294A6B000000000000000000000000000000
            000000000000000000000000000000000000A58C6300FFFFFF00DECEBD00A58C
            6300423121000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000949CA500423931006B6B6B000000
            0000000000000000000000000000000000000000000000000000000000004239
            3100424242004239310000000000000000000000000000000000000000004239
            31004A4A4A00000000000000000000000000000000000000000000000000294A
            6B008CC6FF00CEE7FF0029527300CEE7FF00CEE7FF0029527300CEE7FF008CC6
            FF00294A6B008CC6FF00BDDEFF00294A6B000000000000000000000000000000
            00000000000000000000000000000000000000000000A58C6300FFFFFF00DECE
            BD00A58C63004231210000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000949CA500393129006B6B
            6B00000000000000000000000000000000000000000000000000000000003931
            290042424200424A4A00424A4A00424A4A00424A4A004A4A4A004A4A4A003931
            2900424A4A004A4A4A004A525200000000000000000000000000425A7B004A84
            B500CEE7FF008CC6FF0029527300CEE7FF00ADD6FF0029527300CEE7FF008CC6
            FF00294A7300294A7300CEE7FF00294A73000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000A58C6300FFFF
            FF00DECEBD00A58C630042312100000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000949CA5003129
            29006B6B6B000000000000000000000000000000000000000000000000003931
            2900393129003931290039312900393129003931290039312900525252003931
            29004A4A52003931290039312900000000000000000000000000294A6B00CEE7
            FF00ADD6FF004A84B50029527300CEE7FF008CC6FF0029527300CEE7FF008CC6
            FF00295273003152730029527300000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000A58C
            6300FFFFFF00DECEBD00A58C6300423121000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000949C
            A5003129210073737B0000000000000000000000000000000000312921000000
            0000000000000000000000000000000000000000000000000000000000003129
            21004A525200000000000000000000000000000000000000000029527300CEE7
            FF008CC6FF002952730029527300CEE7FF008CC6FF0029527300CEE7FF008CC6
            FF00295273000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000A58C6300FFFFFF00DECEBD00423121000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00009C9CA5003129210000000000000000000000000031292100000000000000
            0000000000000000000000000000000000000000000000000000000000003129
            2100525252000000000000000000000000000000000000000000000000002952
            7300315273000000000029527300CEE7FF008CC6FF0029527300295273003152
            7300000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000A58C6300A58C6300000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000003129210000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003129
            21005A6363000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000295273002952730000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00007B7B73006B635A006B5A52006B5A52006B5A52006B5A52006B635A007B7B
            7300000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000003131310031313100313131003131
            3100424242000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00007B7B84006B6B63006B635A006B5A52006B5A52006B635A006B6B63007B7B
            8400000000000000000000000000000000000000000000000000000000006B6B
            63007B736B000000000000000000000000000000000000000000000000007B73
            6B006B6B63000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000392918004A393100000000000000
            0000000000000000000000000000000000000000000063636300CECECE009C9C
            9C00313131002121210000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000007373
            6B007B736B00ADA59C00D6D6CE00F7F7F700F7F7F700D6D6CE00ADA59C007B73
            6B0073736B0000000000000000000000000000000000000000006B6B6300847B
            7300000000000000000000000000000000000000000000000000000000000000
            0000847B7B006B6B630000000000000000000000000000000000000000000000
            0000000000000000000000000000000000003921100039211000423121000000
            00000000000000000000000000000000000000000000737373009C9C9C009C9C
            9C009C9C9C005A5A5A0018181800000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000073737300847B
            7300CECECE00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00CECE
            CE00847B7B007373730000000000000000000000000084848400736B63000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000736B630084848400000000000000000000000000000000000000
            0000000000000000000000000000392918003921100039211000000000000000
            000000000000000000000000000000000000000000000000000063636300CECE
            CE009C9C9C004242420039393900212121000000000000000000000000000000
            000000000000000000000000000000000000000000008C8C8C00736B6300CECE
            C600FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00CECEC600736B63008C8C8C000000000000000000635A5A00000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000635A5A00000000000000000000000000000000000000
            000039211000524A420000000000392110003921100042312100000000000000
            0000000000000000000000000000000000000000000000000000636B6B00CECE
            CE007B7B7B005A5A5A0039393900181818000000000000000000000000000000
            00000000000000000000000000000000000000000000736B6B00A59C9400FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00A59C9400736B6B000000000000000000524A4200000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000392110003921100039211000392110003921100000000000000000000000
            0000000000000000000000000000000000000000000000000000000000003939
            39007B7B7B005A5A5A0039393900FF310000CE00000000000000000000000000
            000000000000000000000000000000000000000000005A525200CECECE00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00CECECE005A52520000000000000000004A423900000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000039211000CEC6C6009C8C84005A4A390039211000524A4200000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00003939390039393900FF310000FF9C3100FFFFFF00CE000000000000000000
            000000000000000000000000000000000000000000004A424200EFEFEF00FFFF
            FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
            FF00FFFFFF00EFEFEF004A424200000000000000000042393100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000031211000FFFFFF00FFFFFF00CECEC600A59C940031211000312110000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000FF633100FFFFFF00FFCE9C00FF310000CE0000000000
            000000000000000000000000000000000000000000004A423900E7E7DE00F7F7
            EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7EF00F7F7
            EF00F7F7EF00E7E7DE004A423900000000000000000042393100000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000031211000FFFFFF00FFFFFF00FFFFFF00FFFFFF0031211000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000FF633100FF310000FFCE9C00FF9C3100CE00
            0000000000000000000000000000000000000000000052524A00BDBDAD00EFEF
            E700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEFE700EFEF
            E700EFEFE700BDBDAD0052524A00000000000000000052524A00848473000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000029180800FFFFFF00FFFFFF00FFFFFF002918080000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000FF633100FFFFFF00FFCE9C00FF9C
            3100CE0000000000000000000000000000000000000073736B0084847300E7E7
            D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7D600E7E7
            D600E7E7D6008484730073736B0000000000000000008C8C8C004A4A39000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000021180800FFFFFF00FFFFFF00211808000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000000000000000000000000000FF633100FFFFFF00FFCE
            9C00FF9C3100CE000000000000000000000000000000000000005A524A00ADA5
            9400E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DECE00E7DE
            CE00ADA594005A524A0000000000000000000000000000000000635A5A005A52
            4A00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000018100800FFFFFF0018100800000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000FF633100FFFF
            FF00FFCE9C00FF9C3100CE000000000000000000000000000000848484005A52
            4A00A59C8C00EFEFDE00F7F7EF00F7F7EF00F7F7EF00F7F7EF00EFEFDE00A59C
            8C005A524A00848484000000000000000000000000000000000000000000635A
            5A004A4239007B73630000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000100800001008080000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000000000000000000000000000FF63
            3100FFFFFF00FFCE9C00FF9C3100CE0000000000000000000000000000008484
            8400524A4A007B736300A59C8C00FFFFFF00FFFFFF00A59C8C007B736300524A
            4A00848484000000000000000000000000000000000000000000000000000000
            00008C8C8C00524A4A0000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000080800000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000FF633100FFFFFF00FFCE9C00CE0000000000000000000000000000000000
            00000000000073737300524A4A003931290039312900524A4A00737373000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000FF633100FF633100E77352000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000000000000000000000000000000000000424D3E000000000000003E000000
            2800000040000000B00000000100010000000000800500000000000000000000
            000000000000000000000000FFFFFF00FFF9FFF900000000FFF0FFF000000000
            FFE0FFE000000000FFC1FFC100000000C003C003000000008007800700000000
            000F000F00000000000F000F00000000000F000F00000000000F000F00000000
            000F000F00000000000F000F00000000000F000F00000000000F000F00000000
            801F801F00000000C03FC03F00000000FC00FFFFFFFFFFFFFC00F81FFFBFFDFF
            8000E007FF9FF9FF0000C003FFCFF3FF00008001FFC7E3FF00000000FFE7E7FF
            00010000C0E3C70300030000C1E3C78300070000C1E3C78300070000C0E3C703
            00070000D003C00B00078001D807E01B00078001FC0FF03F800FC003FF1FF8FF
            F8FFF00FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFC01C001FFFFF3FFFC01
            80018FE3E19FFC018001CFE7ED0FFC018001C7C7ED6F00018001C007E06F0001
            8001E00FF00F00018001E38FF81F00018001F39FFC7F00038001F11FFC3F0007
            8001F11FF83F000F8001F83FF91F007F8001F83FF99F00FF8001FC7FFB9F01FF
            8001FC7FFBDF03FFFFFFFFFFFFFFFFFFFFFFFC00C001FFFF9801FC00C001FFFF
            9801FC00C001FFFFF801FC00C0010007F801FC00C0010007F801FC00C0010003
            F801FC00C001000380010000C001000180010000C00100018001003FC0010000
            803F003FC0010000803F003FC0010007803F003FC00100078039003FC00301FF
            8039003FC00783FFFFFF003FC00FFFFFFFFFFFFFFFFFFF07FF01FFFFFFFFFE03
            FF01FC01FC01FE03FF01FC01FC01FE03E001FC01FC01FE03E00180018001FF07
            E00180018001FE03E00180018001FE03000F80018001FE03000F800180019C03
            000F800F800FC803000F800F800FE307000F800F800FE30701FF800F800FC98F
            01FF800F800F9C8FFFFFFFFFFFFFFFDFFFFFFFFFE1FFFFFFFFFFFFFFCFFFFF01
            FFFFFFFF9FFFFF010001F007BFFFFF010001F0079FF9E0010001F0079FF9E001
            0001F007CFD3E0010001F007E7C3E0010001F007F3C1000F0001F007F9C3000F
            0001E003FCC7000F0001E003FE4F000F0001F007C71F000F0001FE3FB3BF01FF
            FFFFFFFFF83F01FFFFFFFFFFFE7FFFFF9FFFFFFFFFF9FFFF07FFF9CFFFF0FFFF
            03FFF80FFFE0FFFF81FFFDDFFFC1C00180FFFDDFC003C001C07FFDDF8007C001
            E03FFDDF000FC001F017FDDF000F0001F803FDDF000F0001FC0399CC000FC001
            FE0381C0000FC001FF01DFFD000FC001FE00DFFD000FE03FFF008000000FF07F
            FFE09FFC801FFFFFFFF1FFFFC03FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8889
            E007C00380FFBFFDE007C003007FFFFDC003C003003FBFFFC003C003801FBFFD
            8001C003800FBFFD8001C003C007FFFD8001C003C003BFFF8001C003E003BFFD
            8001C003F001BFFDC003C003F801FFFDC003C003FC00BFFFE007C003FE00BFFD
            E007FFFFFF019111FFFFFFFFFFFFFFFFDF3FF83FFFFFE1FF9E1FF01F87FFCFFF
            9C0FF01F81FF9FFF9807F01F80FFBFFF9003F01F807F9FF98001F83FC03F9FF9
            8001F01FE01FCFD38003F01FF00FE7C38007F01FF807F3C1C00FF01FFC03F9C3
            E01FF01FFE01FCC7FC1FF83FFF00FE4FFE5FF83FFF80C71FFEDFFC7FFFC0B31F
            FE1FFC7FFFE0F81FFF3FFEFFFFF1FE7FFFFFF807FFFFFFFFE7FFF80703FFFFFF
            E7FFF00781FFCFFF0007E003C0FFC7FF0007C003E07FE3FFE7C78001F07FF1FF
            E7A78001F83FF8FFE7670001FC1FFC7FE6E70000FE0FFE3FE5E79000FF07FF1F
            E3E7E000FF83FF8FE001C000FFC1FFC7E001C001FFE0FFE3DFE7C007FFF0FFF3
            BFE7E40FFFF9FFFF7FE7FE7FFFFFFFFFFFFFFFFFFFFFFFFFF00FFFFF07FFF00F
            E7E7FF3F83FFE007CFF3FF1F81FFC0039FF9FE3FC0FF8001BFFDF23FC0FF8001
            BFFFF07FE07F8001BFFFF03FF03F8001BFFFF01FFC1F8001BFFFF03FFE0F8001
            9FFFF07FFF0780019FFFF0FFFF83C003CFFFF1FFFFC1C003E3FFF3FFFFE0E007
            F3FFF7FFFFF0F81FFFFFFFFFFFF8FFFF00000000000000000000000000000000
            000000000000}
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetBIB'
    Panels = <
      item
        Control = Gessai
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
        Control = GrAex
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
        Control = GrAI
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
        Control = GrEXP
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
        Control = PCCalendrier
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
        Control = frmDrawEngine.ToolBar1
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
        Control = GrListeCalendrier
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
        Control = frmDrawEngine.ToolBar3
        SavePosition = True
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
        Control = PanelExploitation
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
        Control = frmDrawEnginePropEdit.PCProprieteDrawEngine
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
        Control = frmSig.GISImage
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
        Control = GrParcelle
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
        Control = grParcelleEssai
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
        Control = frmSig.GISLegend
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
        Control = frmSig.GISDataGrid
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
        Control = frmSig.dfsSplitter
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
        Control = frmSig.dfsSplitter1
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
        Control = frmSig.PanelSVODatagrid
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
        Control = frmSig.ToolBarGEO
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
        Control = frmGoogleMap.ToolBarGM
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
        Control = frmGoogleMap.edtGMAdresse
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = frmGoogleMap.btnGMClearPolygone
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
        Control = frmGoogleMap.btnGMSearch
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
        Control = frmSig.btnImportGoogleMap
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
        Control = frmSig.ToolButtonZoomIn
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
        Control = frmSig.ToolButtonZoomOut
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
        Control = frmSig.ToolButtonGrab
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
        Control = frmSig.ToolButtonFullExtent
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
        Control = CbParametre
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
        Control = cbAnnee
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
        Control = cbMois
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
        Control = GridDonneesMeteo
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
        Control = GRUsage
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
        Control = PCAdresse
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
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
        Control = PCParcelle
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = PCMeteo
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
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
        SaveValue = True
        SaveValuePropNames = 'tabindex'
      end
      item
        Control = grPar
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
        Control = grEssaisParcelle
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
        Control = GRCalendrier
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
        Control = GrInfoCal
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
        Control = MemoDataIrribet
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
        Control = MemoResult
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
        Control = PanelCalculMeteo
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
        Control = frmDrawEngine.SCCAD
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
        Control = splitterPlanMasse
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
        Control = cbInfoIrrigation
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
    Left = 48
    Top = 368
  end
  object LPAR: TCtnObjectList
    CtnMaster = IAR
    CtnDetail = PAR
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 212
    Top = 288
  end
  object IAR: TCtnHECIAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LPAR
    ReadWrite = True
    _06_IdRecord = 0
    _08_NumParcelle = 0
    PrepareDictionary = True
    Left = 232
    Top = 260
  end
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetPAR
    CtnParentList = LPAR
    ReadWrite = True
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _08_IdTopologie = 0
    _13_IdOrientation = 0
    _14_IdPente = 0
    _15_ProfondeurSol = 0
    _16_ProfondeurArable = 0
    _24_Zoom = 0
    _28_ReserveUtile = 0
    _29_IdStationPluvio = 0
    _30_IdStationEtp = 0
    _32_IdAuteur = 0
    _35_IdObjLocInfo = 0
    _38_IdTypeAcces = 0
    _40_IdTypedeSol = 0
    _46_IdUsage = 0
    _48_IdInfo_irrigation = 0
    _50_IdInfoMeteo_Annee = 0
    _52_IdInfoMeteo_mois = 0
    _54_IdInfoMeteo_jour = 0
    _56_IdInfoMeteo_Donnee = 0
    CtnMasterSource = IAR
    CtnMasterFields = 'IdentObj;'
    PrepareDictionary = True
    Left = 228
    Top = 316
  end
  object SetPAR: TCtnDataSet
    CtnObject = PAR
    Active = True
    Left = 256
    Top = 316
  end
  object setInfoCal: TCtnDataSet
    Left = 400
    Top = 331
  end
  object DSInfoCal: TDataSource
    DataSet = setInfoCal
    Left = 464
    Top = 331
  end
end
