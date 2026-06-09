object RecepDON: TRecepDON
  Left = 359
  Top = 154
  Caption = 'Description, Modification et Cr'#233'ation des Donn'#233'es'
  ClientHeight = 561
  ClientWidth = 1098
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnClose = FormClose
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object SplitterDonnee: TJvNetscapeSplitter
    Left = 249
    Top = 0
    Height = 561
    Align = alLeft
    MinSize = 1
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
  end
  object PanelDroitDonnee: TPanel
    Left = 259
    Top = 0
    Width = 839
    Height = 561
    Align = alClient
    BevelOuter = bvNone
    Caption = 'PanelDroitDonnee'
    TabOrder = 0
    object Wizard2: TWizard
      Left = 0
      Top = 0
      Width = 839
      Height = 24
      Align = alTop
      Alignment = taRightJustify
      BackGroundEffect = bdLeft
      ColorFade = 16777088
      Color = 8454016
      ParentColor = False
      Picture.Data = {
        07544269746D617006020000424D060200000000000076000000280000001900
        0000190000000100040000000000900100000000000000000000100000001000
        0000000000000000800000800000008080008000000080008000808000008080
        8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
        FF00888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        000088888888888888888888888880000000}
      Transparent = False
      ExplicitWidth = 542
    end
    object Label4: TLabel
      Left = 33
      Top = 4
      Width = 104
      Height = 16
      Caption = 'Libell'#233' donn'#233'e'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object PageControl: TPageControlEx
      Left = 0
      Top = 24
      Width = 839
      Height = 537
      ActivePage = TSImagesParcelles
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabHeight = 0
      TabOrder = 0
      OnChange = PageControlChange
      OnChanging = PageControlChanging
      object TSDescription: TTabSheet
        Caption = 'Description && Param'#232'tres'
        object Parametres: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = Styp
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
          OnCloseUp = ParametresCloseUp
        end
      end
      object TSObservationDonnee: TTabSheet
        Caption = 'Observations'
        ImageIndex = 4
      end
      object TSStades: TTabSheet
        Caption = 'Stades betteraves'
        ImageIndex = 10
        inline frmStadesBetterave: TfrmStadesBetterave
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          Align = alClient
          TabOrder = 0
          ExplicitWidth = 839
          ExplicitHeight = 517
          inherited splStades: TJvNetscapeSplitter
            Width = 839
            ExplicitWidth = 839
          end
          inherited Gr2: TDBControlGrid
            Width = 839
            Height = 332
            AutoSizeColumns = False
            Columns = <
              item
                Expanded = False
                FieldName = 'Effectif'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdStade'
                Width = 701
                Visible = True
              end>
          end
          inherited Panel1: TPanel
            Width = 839
            ExplicitWidth = 839
            inherited NavigDTA: TDBNavigator
              Width = 652
              Hints.Strings = ()
              ExplicitWidth = 652
            end
            inherited Panel3: TPanel
              inherited lbTotal: TLabel
                Width = 42
                Height = 16
                ExplicitWidth = 42
              end
              inherited EdtSetTotal: TEdit
                Left = 43
                Width = 141
                ExplicitLeft = 43
                ExplicitWidth = 141
              end
            end
          end
          inherited NavigSTA: TDBNavigator
            Width = 839
            Hints.Strings = ()
            ExplicitWidth = 839
          end
          inherited grDSA: TDBControlGrid
            Width = 839
            Columns = <
              item
                Expanded = False
                FieldName = 'DateRealisation'
                Width = 126
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Description'
                Width = 173
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdStade'
                Width = 178
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Population'
                Width = 178
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdUnitePopulation'
                Width = 179
                Visible = True
              end>
          end
          inherited SetSTA: TCtnDataSet
            AfterInsert = nil
          end
        end
      end
      object TSValeurs: TTabSheet
        Caption = 'Valeurs parcellaires'
        ImageIndex = 3
        object GrSaisieValeurs: TCtnStringGrid
          Left = 0
          Top = 27
          Width = 839
          Height = 490
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DefaultColWidth = 50
          DefaultRowHeight = 15
          DrawingStyle = gdsGradient
          FixedCols = 0
          FixedRows = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
          ParentFont = False
          TabOrder = 0
          OnClick = GrSaisieValeursClick
          OnDrawCell = GrSaisieValeursDrawCell
          OnEnter = GrSaisieValeursEnter
          OnExit = GrSaisieValeursExit
          OnGetEditText = grSaisieObservationsGetEditText
          OnSelectCell = GrSaisieValeursSelectCell
          ReadOnly = False
          Striped = False
          StripColor = clSkyBlue
          checks = ImpNone
          NegStr = 'FAUX'
          posStr = 'VRAI'
          OnPaste = GrSaisieValeursExit
          Alignment = taLeftJustify
          Decimals = 0
          NumericEdit = True
        end
        object panelBordSaisieValeurs: TPanel
          Left = 0
          Top = 0
          Width = 839
          Height = 27
          HelpType = htKeyword
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Wizard1: TWizard
            Left = 135
            Top = 0
            Width = 704
            Height = 27
            Align = alClient
            Alignment = taLeftJustify
            BackGroundEffect = bdLeft
            ColorFade = 16777088
            Color = 8454016
            ParentColor = False
            Picture.Data = {
              07544269746D617006020000424D060200000000000076000000280000001900
              0000190000000100040000000000900100000000000000000000100000001000
              0000000000000000800000800000008080008000000080008000808000008080
              8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
              FF00888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              000088888888888888888888888880000000}
            ExplicitLeft = 108
            ExplicitWidth = 434
          end
          object Indic: TLabel
            Left = 135
            Top = 0
            Width = 704
            Height = 27
            Align = alClient
            Caption = ' Saisie'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            ExplicitWidth = 55
            ExplicitHeight = 20
          end
          object DBText1: TDBText
            Left = 380
            Top = 4
            Width = 61
            Height = 17
            DataField = 'IdentObj'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
            Transparent = True
          end
          object NumParc: TLabel
            Left = 196
            Top = 8
            Width = 52
            Height = 13
            Caption = 'NumParc'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object Commandes: TToolBar
            Left = 0
            Top = 0
            Width = 135
            Height = 27
            Align = alLeft
            AutoSize = True
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'Commandes'
            Images = MAP.DetIMG
            TabOrder = 0
            object BtnCutSaisie: TToolButton
              Left = 0
              Top = 0
              Hint = 'Couper'
              Caption = 'ToolButton1'
              ImageIndex = 4
              ParentShowHint = False
              ShowHint = True
              OnClick = BtnCutSaisieClick
            end
            object BtnCopySaisie: TToolButton
              Left = 27
              Top = 0
              Hint = 'Copier'
              Caption = 'ToolButton2'
              ImageIndex = 5
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCopyClick
            end
            object BtnPasteSaisie: TToolButton
              Left = 54
              Top = 0
              Hint = 'Coller'
              Caption = 'ToolButton3'
              ImageIndex = 6
              ParentShowHint = False
              ShowHint = True
              OnClick = BtnPasteSaisieClick
            end
            object btnPermuter: TToolButton
              Left = 81
              Top = 0
              Hint = 'Basculer l'#39'orientation de la saisie'
              Caption = 'btnPermuter'
              ImageIndex = 18
              ParentShowHint = False
              ShowHint = True
              OnClick = btnPermuterClick
            end
            object btnRemplacerPar: TToolButton
              Left = 108
              Top = 0
              Hint = 'Remplacer les valeurs par'
              Caption = 'btnRemplacerPar'
              ImageIndex = 40
              ParentShowHint = False
              ShowHint = True
              OnClick = btnRemplacerParClick
            end
          end
        end
      end
      object TSSaisieObservations: TTabSheet
        Caption = 'Valeurs d'#233'taill'#233'es'
        ImageIndex = 7
        object PanelOrdreAffichage: TPanel
          Left = 0
          Top = 27
          Width = 839
          Height = 25
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object dicOrdreAffichage: TDicComboBox
            Left = 360
            Top = 1
            Width = 200
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicOrdreNumerotation
            ColorFiltered = clYellow
            BevelInner = bvNone
            BevelOuter = bvNone
            MaxLength = 40
            TabOrder = 0
          end
          object dicDebutAffichage: TDicComboBox
            Left = 168
            Top = 1
            Width = 200
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicVide
            ColorFiltered = clYellow
            BevelInner = bvNone
            BevelOuter = bvNone
            MaxLength = 40
            TabOrder = 1
          end
          object edtTypeConsolidation: TDBDicComboBox
            Left = 560
            Top = 0
            Width = 200
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicTypeCalculMesure
            ColorFiltered = clYellow
            DataField = 'IdTypeCalculMesure'
            DataSource = Styp
            TabOrder = 2
            StoreID = True
          end
          object chkVoirToutesParcelles: TCheckBox
            Left = 8
            Top = 4
            Width = 161
            Height = 17
            Caption = 'Voir toutes les parcelles'
            TabOrder = 3
            OnClick = chkVoirToutesParcellesClick
          end
        end
        object grSaisieObservations: TCtnStringGrid
          Left = 0
          Top = 52
          Width = 839
          Height = 465
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          ColCount = 50
          DefaultColWidth = 50
          DefaultRowHeight = 15
          DrawingStyle = gdsGradient
          FixedCols = 0
          RowCount = 1
          FixedRows = 0
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing, goTabs]
          ParentFont = False
          TabOrder = 1
          OnClick = grSaisieObservationsClick
          OnDrawCell = grSaisieObservationsDrawCell
          OnGetEditText = grSaisieObservationsGetEditText
          OnSelectCell = GrSaisieObservationsSelectCell
          ReadOnly = False
          Striped = False
          StripColor = clSkyBlue
          checks = ImpNone
          NegStr = 'FAUX'
          posStr = 'VRAI'
          OnPaste = grSaisieObservationsPaste
          Alignment = taLeftJustify
          Decimals = 0
          NumericEdit = True
        end
        object PanelBordSaisieObservations: TPanel
          Left = 0
          Top = 0
          Width = 839
          Height = 27
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 2
          object Wizard4: TWizard
            Left = 189
            Top = 0
            Width = 650
            Height = 27
            Align = alClient
            Alignment = taLeftJustify
            BackGroundEffect = bdLeft
            ColorFade = 16777088
            Color = 8454016
            ParentColor = False
            Picture.Data = {
              07544269746D617006020000424D060200000000000076000000280000001900
              0000190000000100040000000000900100000000000000000000100000001000
              0000000000000000800000800000008080008000000080008000808000008080
              8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
              FF00888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              0000888888888888888888888888800000008888888888888888888888888000
              000088888888888888888888888880000000}
            ExplicitLeft = 135
            ExplicitWidth = 407
          end
          object Label8: TLabel
            Left = 189
            Top = 0
            Width = 650
            Height = 27
            Align = alClient
            Caption = ' Saisie'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
            Layout = tlCenter
            ExplicitWidth = 55
            ExplicitHeight = 20
          end
          object indicSaisieObservations: TLabel
            Left = 404
            Top = 9
            Width = 52
            Height = 13
            Caption = 'NumParc'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
          end
          object ToolBarValeurDetail: TToolBar
            Left = 0
            Top = 0
            Width = 189
            Height = 27
            Align = alLeft
            AutoSize = True
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'Commandes'
            Images = MAP.DetIMG
            TabOrder = 0
            object btnCutSaisieObservation: TToolButton
              Left = 0
              Top = 0
              Hint = 'Couper'
              Caption = 'ToolButton1'
              ImageIndex = 4
              ParentShowHint = False
              ShowHint = True
              OnClick = BtnCutSaisieClick
            end
            object btnCopySaisieObservations: TToolButton
              Left = 27
              Top = 0
              Hint = 'Copier'
              Caption = 'ToolButton2'
              ImageIndex = 5
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCopyClick
            end
            object btnPasteSaisieObservation: TToolButton
              Left = 54
              Top = 0
              Hint = 'Coller'
              Caption = 'ToolButton3'
              ImageIndex = 6
              ParentShowHint = False
              ShowHint = True
              OnClick = BtnPasteSaisieClick
            end
            object btnGraphique: TToolButton
              Left = 81
              Top = 0
              Hint = 'Afficher un graphique de visualisation'
              Caption = 'btnGraphique'
              ImageIndex = 30
              ParentShowHint = False
              ShowHint = True
              OnClick = btnGraphiqueClick
            end
            object btnInitialiseGrilleObservation: TToolButton
              Left = 108
              Top = 0
              Hint = 'Initialise les valeurs avec valeur manquante'
              Caption = 'btnInitialiseGrilleObservation'
              ImageIndex = 40
              ParentShowHint = False
              ShowHint = True
              OnClick = btnInitialiseGrilleObservationClick
            end
            object btnCalculManuel: TToolButton
              Left = 135
              Top = 0
              Hint = 'Calcul les valeurs parcellaires'
              Caption = 'btnCalculManuel'
              ImageIndex = 22
              ParentShowHint = False
              ShowHint = True
              OnClick = btnCalculManuelClick
            end
            object btPermuterGrilleDetail: TToolButton
              Left = 162
              Top = 0
              Hint = 'Basculer l'#39'orientation de la saisie'
              Caption = 'btPermuterGrilleDetail'
              ImageIndex = 18
              ParentShowHint = False
              ShowHint = True
              OnClick = btPermuterGrilleDetailClick
            end
          end
        end
      end
      object TSValeurDetail: TTabSheet
        Caption = 'D'#233'tail'
        ImageIndex = 5
        TabVisible = False
      end
      object TSImagesParcelles: TTabSheet
        Caption = 'Images parcelles'
        ImageIndex = 11
        object dfsSplitter1: TJvNetscapeSplitter
          Left = 0
          Top = 71
          Width = 839
          Height = 9
          Cursor = crVSplit
          Align = alTop
          MinSize = 1
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
        end
        object PanelGR: TPanel
          Left = 0
          Top = 0
          Width = 839
          Height = 71
          Align = alTop
          Caption = 'PanelGR'
          TabOrder = 0
          object Gr: TDBControlGridVert
            Left = 1
            Top = 1
            Width = 837
            Height = 69
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = dsINFO_PHOTO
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
            OnCloseUp = GrCloseUp
          end
        end
        object PanelPlanche: TPanel
          Left = 0
          Top = 80
          Width = 839
          Height = 437
          Align = alClient
          Caption = 'Chargement...'
          TabOrder = 1
        end
      end
      object TSChxNiveaux: TTabSheet
        Caption = 'Niveaux'
        ImageIndex = 1
        object tc: TTabControlEx
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          Align = alClient
          MultiLine = True
          TabOrder = 0
          Tabs.Strings = (
            'FACTEUR_1')
          TabIndex = 0
          OnChange = tcChange
          object Panel2: TPanel
            Left = 0
            Top = 20
            Width = 839
            Height = 27
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object Label2: TLabel
              Left = 0
              Top = 0
              Width = 839
              Height = 27
              Align = alClient
              Caption = ' Choix des Niveaux de Facteurs'
              Color = 8454016
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Layout = tlCenter
              ExplicitWidth = 219
              ExplicitHeight = 16
            end
          end
          object PanelChoixNiveaux: TPanel
            Left = 0
            Top = 47
            Width = 839
            Height = 470
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object CheckNiv: TCtnListView
              Left = 0
              Top = 0
              Width = 839
              Height = 470
              Columns = <
                item
                  Caption = 'Choix'
                end
                item
                  Caption = 'N'#176
                end
                item
                  Caption = 'Nom niveau'
                  Width = 290
                end
                item
                  Caption = 'Code'
                  Width = 80
                end
                item
                  Caption = 'T'#233'moin'
                end
                item
                  Caption = 'Type'
                end
                item
                  Caption = 'Regroupe'
                end>
              ExtendedStyles = [lvxCheckboxes, lvxFullRowSelect]
              NoColumnResize = False
              ColumnsFormat = <>
              Align = alClient
              BorderStyle = bsNone
              ColumnClick = False
              OnClick = CheckNivClick
              OnExit = CheckNivExit
              ParentColor = True
              TabOrder = 0
              ViewStyle = vsReport
              OnChangeCheck = CheckNivChangeCheck
            end
          end
        end
      end
      object TSchxRepetitions: TTabSheet
        Caption = 'R'#233'p'#233'titions'
        ImageIndex = 2
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 839
          Height = 29
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Label3: TLabel
            Left = 0
            Top = 0
            Width = 839
            Height = 29
            Align = alClient
            Caption = ' Choix des r'#233'p'#233'titions'
            Color = 8454016
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Layout = tlCenter
            ExplicitWidth = 150
            ExplicitHeight = 16
          end
        end
        object PanelChoixRep: TPanel
          Left = 0
          Top = 29
          Width = 839
          Height = 488
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
          object CheckRep: TCtnListView
            Left = 0
            Top = 0
            Width = 839
            Height = 488
            Columns = <
              item
                Caption = 'Choix'
              end
              item
                Caption = 'R'#233'p'#233'tition'
                Width = 300
              end>
            ExtendedStyles = [lvxCheckboxes, lvxFullRowSelect]
            NoColumnResize = False
            ColumnsFormat = <>
            Align = alClient
            BorderStyle = bsNone
            ColumnClick = False
            OnClick = ChxRepClickCheck
            OnExit = CheckRepExit
            ParentColor = True
            TabOrder = 0
            ViewStyle = vsReport
            OnKeyPress = CheckRepKeyPress
            OnChangeCheck = CheckRepChangeCheck
          end
        end
      end
      object TSFormule: TTabSheet
        Caption = 'Formule calcul'
        ImageIndex = 6
        object PCFormule: TPageControlEx
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          ActivePage = TSFormuleCalcul
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabHeight = 0
          TabOrder = 0
          OnChange = PCFormuleChange
          object TSFormuleCalcul: TTabSheet
            Caption = 'Formule de calcul'
            ImageIndex = 1
            object SplitterFormule: TdfsSplitter
              Left = 0
              Top = 225
              Width = 839
              Height = 10
              Cursor = crVSplit
              Align = alTop
              MinSize = 1
              Maximized = False
              Minimized = False
              ButtonCursor = crDefault
              ExplicitLeft = 2
              ExplicitWidth = 542
            end
            object Panel9: TPanel
              Left = 0
              Top = 0
              Width = 839
              Height = 27
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object TypeCalcul: TDicComboBox
                Left = 133
                Top = 2
                Width = 241
                Height = 21
                Complete = True
                MinLengthComplete = 0
                TypeLibelle = tlLibelle
                UseSoap = False
                Dictionary = diDicTypeCalculFormule
                ColorFiltered = clYellow
                BevelInner = bvNone
                BevelOuter = bvNone
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                MaxLength = 40
                ParentFont = False
                TabOrder = 0
              end
              object ToolBar2: TToolBar
                Left = 0
                Top = 0
                Width = 108
                Height = 27
                Align = alLeft
                AutoSize = True
                ButtonHeight = 26
                ButtonWidth = 27
                Caption = 'Commandes'
                Images = MAP.DetIMG
                TabOrder = 1
                object ToolButton5: TToolButton
                  Left = 0
                  Top = 0
                  Hint = 'Couper'
                  Caption = 'ToolButton1'
                  ImageIndex = 4
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = BtnCutSaisieClick
                end
                object ToolButton6: TToolButton
                  Left = 27
                  Top = 0
                  Hint = 'Copier'
                  Caption = 'ToolButton2'
                  ImageIndex = 5
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnCopyClick
                end
                object ToolButton9: TToolButton
                  Left = 54
                  Top = 0
                  Hint = 'Coller'
                  Caption = 'ToolButton3'
                  ImageIndex = 6
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = BtnPasteSaisieClick
                end
                object btnCalculManuelFormule: TToolButton
                  Left = 81
                  Top = 0
                  Hint = 'Calcul les valeurs parcellaires'
                  Caption = 'btnCalculManuel'
                  ImageIndex = 22
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnCalculManuelFormuleClick
                end
              end
            end
            object Panelformule: TPanel
              Left = 0
              Top = 235
              Width = 839
              Height = 262
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 1
              object Wizard3: TWizard
                Left = 0
                Top = 0
                Width = 839
                Height = 25
                Align = alTop
                Alignment = taLeftJustify
                BackGroundEffect = bdLeft
                ColorFade = clLime
                Color = clYellow
                ParentColor = False
                Picture.Data = {
                  07544269746D617006020000424D060200000000000076000000280000001900
                  0000190000000100040000000000900100000000000000000000100000001000
                  0000000000000000800000800000008080008000000080008000808000008080
                  8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
                  FF00888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  0000888888888888888888888888800000008888888888888888888888888000
                  000088888888888888888888888880000000}
                ExplicitWidth = 542
              end
              object Label5: TLabel
                Left = 8
                Top = 6
                Width = 101
                Height = 13
                Caption = 'Formule de calcul'
                Transparent = True
              end
              object EditFormule: TSynMemo
                Left = 0
                Top = 25
                Width = 839
                Height = 237
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'Courier New'
                Font.Style = []
                PopupMenu = MenuFormule
                TabOrder = 0
                OnEnter = EditFormuleEnter
                BorderStyle = bsNone
                Gutter.Font.Charset = DEFAULT_CHARSET
                Gutter.Font.Color = clWindowText
                Gutter.Font.Height = -11
                Gutter.Font.Name = 'Courier New'
                Gutter.Font.Style = []
                Gutter.ShowLineNumbers = True
                Highlighter = SynPasSyn1
              end
            end
            object PanelVariableDispo: TPanel
              Left = 0
              Top = 27
              Width = 839
              Height = 198
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 2
              object DonneesUtiliseesFormule: TDoubleListBox
                Left = 0
                Top = 0
                Width = 839
                Height = 198
                Align = alClient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ButtonWidth = 22
                ListColor = clWindow
                VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
                MoveOptions = [moDblClick, moDragDrop, moWithButton]
                BorderStyle = bsNone
                ListBorderStyle = bsNone
                DeleteFromLeft = True
                DeleteFromRight = True
              end
            end
          end
          object TSDonneesFormule: TTabSheet
            Caption = 'Variables et fonctions disponibles'
            ImageIndex = 2
            object VariablesDispo: TListBox
              Left = 0
              Top = 0
              Width = 839
              Height = 497
              Align = alClient
              BevelInner = bvNone
              BevelOuter = bvNone
              BorderStyle = bsNone
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ItemHeight = 13
              ParentFont = False
              TabOrder = 0
            end
          end
          object TSJournalFormule: TTabSheet
            Caption = 'Journal calcul'
            ImageIndex = 2
            object Panel1: TPanel
              Left = 0
              Top = 0
              Width = 839
              Height = 27
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object ToolBar1: TToolBar
                Left = 0
                Top = 0
                Width = 81
                Height = 27
                Align = alLeft
                AutoSize = True
                ButtonHeight = 26
                ButtonWidth = 27
                Caption = 'Commandes'
                Images = MAP.DetIMG
                TabOrder = 0
                object btnEffacerJournal: TToolButton
                  Left = 0
                  Top = 0
                  Hint = 'Effacer le contenu du journal de calcul'
                  Caption = 'btnEffacerJournal'
                  ImageIndex = 31
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnEffacerJournalClick
                end
                object btnCouperJournaFormule: TToolButton
                  Left = 27
                  Top = 0
                  Hint = 'Couper'
                  Caption = 'ToolButton1'
                  ImageIndex = 4
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnCouperJournaFormuleClick
                end
                object btnCopierJournaFormule: TToolButton
                  Left = 54
                  Top = 0
                  Hint = 'Copier'
                  Caption = 'ToolButton2'
                  ImageIndex = 5
                  ParentShowHint = False
                  ShowHint = True
                  OnClick = btnCopierJournaFormuleClick
                end
              end
            end
            object MemoJournalFormule: TSynMemo
              Left = 0
              Top = 27
              Width = 839
              Height = 470
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Courier New'
              Font.Style = []
              PopupMenu = MenuFormule
              TabOrder = 1
              OnEnter = EditFormuleEnter
              BorderStyle = bsNone
              Gutter.Font.Charset = DEFAULT_CHARSET
              Gutter.Font.Color = clWindowText
              Gutter.Font.Height = -11
              Gutter.Font.Name = 'Courier New'
              Gutter.Font.Style = []
              Gutter.ShowLineNumbers = True
              Highlighter = SynPasSyn1
            end
          end
        end
      end
      object TSModeleStat: TTabSheet
        Caption = 'Mod'#233'le statistique'
        ImageIndex = 8
        object PanelModeleStat: TPanel
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          Align = alClient
          BevelOuter = bvNone
          Caption = 'PanelModeleStat'
          TabOrder = 0
          object splitterModeleStat: TdfsSplitter
            Left = 0
            Top = 225
            Width = 839
            Height = 10
            Cursor = crVSplit
            Align = alTop
            MinSize = 1
            Maximized = False
            Minimized = False
            ButtonCursor = crDefault
            ExplicitWidth = 542
          end
          object Panel3: TPanel
            Left = 0
            Top = 0
            Width = 839
            Height = 27
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object ToolBar3: TToolBar
              Left = 0
              Top = 0
              Width = 108
              Height = 27
              Align = alLeft
              AutoSize = True
              ButtonHeight = 26
              ButtonWidth = 27
              Caption = 'Commandes'
              Images = MAP.DetIMG
              TabOrder = 0
              object ToolButton10: TToolButton
                Left = 0
                Top = 0
                Hint = 'Couper'
                Caption = 'ToolButton1'
                ImageIndex = 4
                ParentShowHint = False
                ShowHint = True
              end
              object ToolButton11: TToolButton
                Left = 27
                Top = 0
                Hint = 'Copier'
                Caption = 'ToolButton2'
                ImageIndex = 5
                ParentShowHint = False
                ShowHint = True
              end
              object ToolButton12: TToolButton
                Left = 54
                Top = 0
                Hint = 'Coller'
                Caption = 'ToolButton3'
                ImageIndex = 6
                ParentShowHint = False
                ShowHint = True
              end
              object ToolButton13: TToolButton
                Left = 81
                Top = 0
                Hint = 'Calcul les valeurs parcellaires'
                Caption = 'btnCalculManuel'
                ImageIndex = 22
                ParentShowHint = False
                ShowHint = True
                Visible = False
              end
            end
          end
          object PanelChoixCovariable: TPanel
            Left = 0
            Top = 27
            Width = 839
            Height = 198
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 1
            object DonneesUtiliseesModeleStat: TDoubleListBox
              Left = 0
              Top = 0
              Width = 839
              Height = 198
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              ParentFont = False
              TabOrder = 0
              ButtonWidth = 22
              ListColor = clWindow
              VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
              MoveOptions = [moDblClick, moDragDrop, moWithButton]
              BorderStyle = bsNone
              ListBorderStyle = bsNone
              DeleteFromLeft = True
              DeleteFromRight = True
            end
          end
          object PanelSaisieModeleStat: TPanel
            Left = 0
            Top = 235
            Width = 839
            Height = 282
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 2
            object Wizard5: TWizard
              Left = 0
              Top = 0
              Width = 839
              Height = 25
              Align = alTop
              Alignment = taLeftJustify
              BackGroundEffect = bdLeft
              ColorFade = clLime
              Color = clYellow
              ParentColor = False
              Picture.Data = {
                07544269746D617006020000424D060200000000000076000000280000001900
                0000190000000100040000000000900100000000000000000000100000001000
                0000000000000000800000800000008080008000000080008000808000008080
                8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
                FF00888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                0000888888888888888888888888800000008888888888888888888888888000
                000088888888888888888888888880000000}
              ExplicitWidth = 542
            end
            object Label6: TLabel
              Left = 8
              Top = 6
              Width = 239
              Height = 13
              Caption = 'Mod'#233'le statistique d'#39'analyse de la donn'#233'e'
              Transparent = True
            end
            object EditModeleStat: TSynMemo
              Left = 0
              Top = 25
              Width = 839
              Height = 257
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'Courier New'
              Font.Style = []
              PopupMenu = MenuFormule
              TabOrder = 0
              OnEnter = EditFormuleEnter
              BorderStyle = bsNone
              Gutter.Font.Charset = DEFAULT_CHARSET
              Gutter.Font.Color = clWindowText
              Gutter.Font.Height = -11
              Gutter.Font.Name = 'Courier New'
              Gutter.Font.Style = []
              Gutter.ShowLineNumbers = True
              Highlighter = SynPasSyn1
            end
          end
        end
      end
      object tsExtraction: TTabSheet
        Caption = 'Extraction des donn'#233'es'
        ImageIndex = 9
        object grExtraction: TDBControlGrid
          Left = 0
          Top = 0
          Width = 839
          Height = 517
          Cursor = crHandPoint
          Align = alClient
          DataSource = MAD.dsExtractionDonnees
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
        end
      end
    end
  end
  object PanelListeDonnees: TPanel
    Left = 0
    Top = 0
    Width = 249
    Height = 561
    Align = alLeft
    BevelEdges = []
    BevelOuter = bvNone
    Caption = 'PanelListeDonnees'
    TabOrder = 1
    object ToolBarDon: TToolBar
      Left = 0
      Top = 0
      Width = 249
      Height = 123
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'ToolBarDon'
      EdgeInner = esNone
      EdgeOuter = esNone
      Images = MAP.DetIMG
      TabOrder = 0
      object btnOk: TToolButton
        Left = 0
        Top = 0
        Hint = 
          'Enregistrer les modifications et revenir '#224' la base de donn'#233'es Es' +
          'sais'
        Caption = 'btnOk'
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOkClick
        OnMouseUp = btnOkMouseUp
      end
      object btnCancel: TToolButton
        Left = 27
        Top = 0
        Hint = 'Tout annuler et revenir '#224' la base de donn'#233'es Essais'
        Caption = 'btnCancel'
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCancelClick
      end
      object ToolButton2: TToolButton
        Left = 54
        Top = 0
        Caption = 'ToolButton2'
        ImageIndex = 7
        Visible = False
        OnClick = btnCopyClick
      end
      object ToolButton8: TToolButton
        Left = 81
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnDescendre: TToolButton
        Left = 89
        Top = 0
        Hint = 'D'#233'placer vers le bas'
        Caption = 'btnDescendre'
        Enabled = False
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDescendreClick
      end
      object btnMonter: TToolButton
        Left = 116
        Top = 0
        Hint = 'D'#233'placer vers le haut'
        Caption = 'btnMonter'
        Enabled = False
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMonterClick
      end
      object ToolButton7: TToolButton
        Left = 143
        Top = 0
        Width = 8
        Caption = 'ToolButton7'
        ImageIndex = 5
        Style = tbsSeparator
      end
      object btnPlus: TToolButton
        Left = 151
        Top = 0
        Hint = 'Cr'#233'er une mesure'
        Caption = 'btnPlus'
        Enabled = False
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPlusClick
      end
      object btnMoins: TToolButton
        Left = 178
        Top = 0
        Hint = 'Retirer une mesure'
        Caption = 'btnMoins'
        Enabled = False
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = btnMoinsClick
      end
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Width = 11
        Caption = 'ToolButton1'
        ImageIndex = 14
        Wrap = True
        Style = tbsSeparator
      end
      object BtnAnnulation: TToolButton
        Left = 0
        Top = 37
        Hint = 'Annuler les modification de la donn'#233'e'
        Caption = 'BtnAnnulation'
        Enabled = False
        ImageIndex = 39
        ParentShowHint = False
        ShowHint = True
        OnClick = BtnAnnulationClick
      end
      object btnTabler: TToolButton
        Left = 27
        Top = 37
        Hint = 'Tabler les valeurs des parcelles'
        Caption = 'btnTabler'
        DropdownMenu = TablerDonneesMenu
        Enabled = False
        ImageIndex = 24
        ParentShowHint = False
        ShowHint = True
        Style = tbsDropDown
        OnClick = btnTablerClick
      end
      object BtnDetail: TToolButton
        Left = 69
        Top = 37
        Hint = 'Voir les mesures d'#233'taill'#233'es'
        Caption = 'BtnDetail'
        Enabled = False
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
        Visible = False
        OnClick = BtnDetailClick
      end
      object BtnImporter: TToolButton
        Left = 96
        Top = 37
        Hint = 'Importer depuis un fichier'
        Caption = 'BtnImporter'
        Enabled = False
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = BtnImporterClick
      end
      object btnImporterStation: TToolButton
        Left = 123
        Top = 37
        Hint = 'Importer des donn'#233'es depuis la base station'
        Caption = 'btnImporterStation'
        Enabled = False
        ImageIndex = 31
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImporterStationClick
      end
      object btnCumul: TToolButton
        Left = 150
        Top = 37
        Hint = 'Cumuler les parcelles'
        Caption = 'btnCumul'
        Enabled = False
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCumulClick
      end
      object btnLibelle: TToolButton
        Left = 177
        Top = 37
        Hint = 'Changer les libell'#233's'
        Caption = 'btnLibelle'
        Enabled = False
        ImageIndex = 23
        ParentShowHint = False
        Wrap = True
        ShowHint = True
        OnClick = btnLibelleClick
      end
      object btnChangeType: TToolButton
        Left = 0
        Top = 63
        Hint = 'Changer le type de la donn'#233'e'
        Caption = 'btnChangeType'
        Enabled = False
        ImageIndex = 25
        ParentShowHint = False
        ShowHint = True
        OnClick = btnChangeTypeClick
      end
      object ToolButton3: TToolButton
        Left = 27
        Top = 63
        Width = 8
        Caption = 'ToolButton3'
        Enabled = False
        ImageIndex = 33
        Style = tbsSeparator
      end
      object btnCopier: TToolButton
        Left = 35
        Top = 63
        Hint = 'Copier la description des donn'#233'es dans le presse-papier'
        Caption = 'btnCopier'
        Enabled = False
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCopierClick
      end
      object btnColler: TToolButton
        Left = 62
        Top = 63
        Hint = 'Ins'#233'rer les descriptions des donn'#233'es du presse-papier'
        Caption = 'btnColler'
        Enabled = False
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCollerClick
      end
      object ToolButton4: TToolButton
        Left = 0
        Top = 63
        Width = 8
        Caption = 'ToolButton4'
        Enabled = False
        ImageIndex = 33
        Wrap = True
        Style = tbsSeparator
      end
      object btnVerrou: TToolButton
        Left = 0
        Top = 97
        Hint = 
          'Verrouiller ou deverrouiller une donn'#233'e pour interdire ou autori' +
          'ser les modifications'
        Caption = 'btnLock'
        Enabled = False
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = btnVerrouClick
        OnMouseDown = btnValidationMouseDown
      end
      object btnValidation: TToolButton
        Left = 27
        Top = 97
        Hint = 
          'Valider ou invalider les donn'#233'es pour utilisation dans les rappo' +
          'rts et regroupements Ctlr+clic = verrouillage et validation'
        Caption = 'btnValidation'
        Enabled = False
        ImageIndex = 32
        ParentShowHint = False
        ShowHint = True
        OnClick = btnValidationClick
        OnMouseDown = btnValidationMouseDown
      end
      object btnInternet: TToolButton
        Left = 54
        Top = 97
        Hint = 'Publication des donn'#233'es internet'
        Caption = 'btnInternet'
        Enabled = False
        ImageIndex = 35
        ParentShowHint = False
        ShowHint = True
        OnClick = btnInternetClick
      end
      object btnFormuleCalculeAll: TToolButton
        Left = 81
        Top = 97
        Hint = 'Calcule les donn'#233'es selectionn'#233'es avec les formules d'#233'crites'
        Caption = 'btnFormuleCalculeAll'
        Enabled = False
        ImageIndex = 22
        ParentShowHint = False
        ShowHint = True
        OnClick = btnFormuleCalculeAllClick
      end
      object btnInitialiseGrilleObsAll: TToolButton
        Left = 108
        Top = 97
        Hint = 'Initialise la grille d'#39'observation'
        Caption = 'btnInitialiseGrilleObsAll'
        Enabled = False
        ImageIndex = 40
        ParentShowHint = False
        ShowHint = True
        OnClick = btnInitialiseGrilleObsAllClick
      end
      object btnImportSHP: TToolButton
        Left = 135
        Top = 97
        Hint = 'Importer le parcellaire GPS depuis un fichier shp'
        Caption = 'btnImportSHP'
        Enabled = False
        ImageIndex = 45
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImportSHPClick
      end
      object btnExportSHP: TToolButton
        Left = 162
        Top = 97
        Hint = 'Exporter le parcellaire GPS dans un fichier shp'
        Caption = 'btnExportSHP'
        Enabled = False
        ImageIndex = 16
        OnClick = btnExportSHPClick
      end
    end
    object ChkDon: TCtnListView
      Left = 0
      Top = 123
      Width = 249
      Height = 414
      Columns = <
        item
        end
        item
          Alignment = taCenter
          ImageIndex = 6
          Width = 26
        end
        item
          Alignment = taCenter
          ImageIndex = 7
          Width = 26
        end
        item
          Caption = 'Date'
          Width = 70
        end
        item
          AutoSize = True
          Caption = 'Nom'
        end
        item
          Caption = 'Unit'#233
        end>
      ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect]
      NoColumnResize = False
      ColumnsFormat = <>
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      OnClick = ChkDONClick
      DragMode = dmAutomatic
      ReadOnly = True
      OnChanging = ChkDonChanging
      OnColumnClick = ChkDonColumnClick
      OnDragDrop = ChkDonDragDrop
      OnDragOver = ChkDonDragOver
      OnMouseDown = ChkDonMouseDown
      TabOrder = 1
      ViewStyle = vsReport
      OnKeyPress = ChkDonKeyPress
      OnKeyUp = ChkDonKeyUp
      LargeImages = MAP.ImgTreeViewLOC
      SmallImages = MAP.ImageListDonnee
      OnChangeCheck = ChkDonChangeCheck
      OnAdvancedCustomDrawItem = ChkDonAdvancedCustomDrawItem
    end
    object TBDonnees: TTabControlEx
      Left = 0
      Top = 537
      Width = 249
      Height = 24
      Align = alBottom
      MultiLine = True
      PopupMenu = TabDonneesMenu
      TabOrder = 2
      TabPosition = tpBottom
      Tabs.Strings = (
        'Tous')
      TabIndex = 0
      OnChange = TBDonneesChange
      OnMouseDown = TBDonneesMouseDown
    end
  end
  object SetTYP: TCtnDataSet
    Left = 380
    Top = 148
  end
  object Styp: TDataSource
    DataSet = SetTYP
    Left = 408
    Top = 148
  end
  object setNiv: TCtnDataSet
    Active = True
    Left = 352
    Top = 176
  end
  object SNiv: TDataSource
    DataSet = setNiv
    Left = 352
    Top = 204
  end
  object IniManager: TIniManager
    NomSection = 'RecepDON'
    Panels = <
      item
        Control = CheckNiv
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
        Control = ChkDon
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
        Control = CheckRep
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
        Control = GrSaisieValeurs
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
        Control = PanelListeDonnees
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
        Control = Parametres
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
        Control = VariablesDispo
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
        Control = EditFormule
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
        Control = DonneesUtiliseesFormule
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
        Control = TypeCalcul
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
        Control = grSaisieObservations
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
        Control = edtTypeConsolidation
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
        Control = dicDebutAffichage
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
        Control = dicOrdreAffichage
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
        Control = btnColler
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
        Control = btnCopier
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
        Control = BtnCopySaisie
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
        Control = btnCopySaisieObservations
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
        Control = BtnCutSaisie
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
        Control = btnCutSaisieObservation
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
        Control = BtnPasteSaisie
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
        Control = btnPasteSaisieObservation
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
        Control = TSchxRepetitions
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = False
        SaveValue = False
      end
      item
        Control = btnInitialiseGrilleObservation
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
        Control = btnCalculManuel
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
        Control = chkVoirToutesParcelles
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
        Control = MemoJournalFormule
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
        Control = EditModeleStat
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
        Control = DonneesUtiliseesModeleStat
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
        Control = PanelChoixNiveaux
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
        Control = PanelChoixRep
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
        Control = Panelformule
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
        Control = PanelModeleStat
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
        Control = splitterModeleStat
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
        Control = SplitterFormule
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
      end
      item
        Control = PanelVariableDispo
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = SplitterDonnee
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
      end
      item
        Control = grExtraction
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
        Control = frmStadesBetterave.NavigDTA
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
        Control = frmStadesBetterave.Gr2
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
        Control = frmStadesBetterave.grDSA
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
        Control = frmStadesBetterave.NavigSTA
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = frmStadesBetterave.splStades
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
        Control = Gr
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
      end>
    Color = clMoneyGreen
    Left = 675
    Top = 280
  end
  object SynVBScriptSyn1: TSynVBScriptSyn
    Left = 523
    Top = 400
  end
  object TabDonneesMenu: TPopupMenu
    Left = 88
    Top = 400
    object mnAjouter: TMenuItem
      Caption = 'Ajouter'
    end
    object mnSupprimer: TMenuItem
      Caption = 'Supprimer'
    end
  end
  object SynPasSyn1: TSynPasSyn
    Left = 448
    Top = 400
  end
  object MenuFormule: TPopupMenu
    Left = 592
    Top = 280
    object mnDonneesDispo: TMenuItem
      Caption = 'Donn'#233'es disponible'
    end
    object N1: TMenuItem
      Caption = '-'
    end
    object mnVariablesDispo: TMenuItem
      Caption = 'Variables disponibles'
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnFonctionsdispo: TMenuItem
      Caption = 'Fonctions disponibles'
    end
    object mnScripts: TMenuItem
      Caption = 'Scripts'
      object mnQualiteleve: TMenuItem
        Caption = 'Qualit'#233' lev'#233'e'
      end
      object mnAudpcmaladiesfoliaires: TMenuItem
        Caption = 'Audpc maladies foliaires'
      end
      object mnIntegralesurfacefoliaire: TMenuItem
        Caption = 'Int'#233'grale surface foliaire'
      end
    end
    object N3: TMenuItem
      Caption = '-'
    end
    object mnListeInstructions: TMenuItem
      Caption = 'Instructions'
    end
  end
  object TablerDonneesMenu: TPopupMenu
    Left = 96
    Top = 208
    object OdreParcelles: TMenuItem
      Caption = 'Ordre des parcelles'
      OnClick = btnTablerClick
    end
    object Ordredesniveauxdefacteur: TMenuItem
      Caption = 'Ordre des niveaux de facteur'
      OnClick = OrdredesniveauxdefacteurClick
    end
  end
  object INFO_PHOTO: TCtnHEC_INFO_PHOTO
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setINFO_PHOTO
    ReadWrite = True
    _02_IDOBJLOC = 0
    _03_IDRECORD = 0
    _10_Idauteur = 0
    PrepareDictionary = True
    Left = 832
    Top = 160
  end
  object setINFO_PHOTO: TCtnDataSet
    CtnObject = INFO_PHOTO
    Active = True
    Left = 912
    Top = 160
  end
  object dsINFO_PHOTO: TDataSource
    DataSet = setINFO_PHOTO
    Left = 864
    Top = 216
  end
end
