inherited ExpertMelange: TExpertMelange
  Left = 379
  Top = 112
  Caption = 'Assistant de cr'#233'ation d'#39'un m'#233'lange'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Label3: TLabel [0]
    Left = 347
    Top = 137
    Width = 69
    Height = 13
    Caption = 'Dose produit 1'
  end
  object Label4: TLabel [1]
    Left = 346
    Top = 159
    Width = 70
    Height = 13
    Caption = 'Dose Produit 2'
  end
  object Label5: TLabel [2]
    Left = 346
    Top = 182
    Width = 70
    Height = 13
    Caption = 'Dose Produit 3'
  end
  object Label6: TLabel [3]
    Left = 346
    Top = 206
    Width = 70
    Height = 13
    Caption = 'Dose Produit 4'
  end
  object Label7: TLabel [4]
    Left = 347
    Top = 229
    Width = 70
    Height = 13
    Caption = 'Dose Produit 5'
  end
  object Label8: TLabel [5]
    Left = 347
    Top = 253
    Width = 70
    Height = 13
    Caption = 'Dose Produit 6'
  end
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        ActivePage = TS_Correction_Fin
        object TS_MenuPrincipal: TTabSheet [0]
          Caption = 'TS_MenuPrincipal'
          ImageIndex = 2
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Options de cr'#233'ation d'#39'un Nouvel Essai'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Entree: TRadioGroup
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            Caption = 'Choisir une option'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ItemIndex = 1
            Items.Strings = (
              'Ins'#233'rer un m'#233'lange dans la base en le saisissant manuellement'
              
                'Ins'#233'rer un ensemble de m'#233'langes '#224' partir d'#39'un fichier texte '#224' s'#233 +
                'parateur'
              'Ins'#233'rer un fichier de la DGAL')
            ParentFont = False
            TabOrder = 1
          end
        end
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          inherited Haut0: TPanel
            Caption = 'Description du m'#233'lange'
          end
          object GR: TDBControlGridVert
            Left = 32
            Top = 56
            Width = 449
            Height = 209
            Color = clWhite
            ColumnProportion = 50
            DataSource = SMEL
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            OnRowExit = GRRowExit
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
        object TS_ChoixProduit: TTabSheet
          Caption = 'TS_ChoixProduit'
          ImageIndex = 1
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Choix des produits'
            TabOrder = 0
          end
          object Panel4: TPanel
            Left = 0
            Top = 48
            Width = 521
            Height = 265
            BevelOuter = bvNone
            TabOrder = 1
            object Panel5: TPanel
              Left = 233
              Top = 0
              Width = 288
              Height = 265
              Align = alClient
              BevelOuter = bvNone
              Caption = 'Panel2'
              TabOrder = 0
              object BtnRightOne: TSpeedButton
                Left = 2
                Top = 48
                Width = 28
                Height = 30
                Caption = '>'
                Flat = True
              end
              object btnRightAll: TSpeedButton
                Left = 2
                Top = 80
                Width = 28
                Height = 30
                Caption = '>>'
                Flat = True
              end
              object BtnLeftAll: TSpeedButton
                Left = 2
                Top = 112
                Width = 28
                Height = 30
                Caption = '<<'
                Flat = True
              end
              object BtnLeftOne: TSpeedButton
                Left = 2
                Top = 144
                Width = 28
                Height = 30
                Caption = '<'
                Flat = True
              end
              object lbSelection: TDragDropListBox
                Left = 32
                Top = 0
                Width = 256
                Height = 265
                DragDropDelete = True
                DragDropEnabled = True
                DragDropInsert = True
                Align = alRight
                BorderStyle = bsNone
                ItemHeight = 13
                MultiSelect = True
                TabOrder = 0
                OnKeyUp = lbSelectionKeyUp
              end
            end
            object PanelSource: TPanel
              Left = 0
              Top = 0
              Width = 233
              Height = 265
              Align = alLeft
              BevelOuter = bvNone
              TabOrder = 1
              object dicSource: TDicListBox
                Left = 0
                Top = 21
                Width = 233
                Height = 244
                DragDropEnabled = True
                Align = alClient
                BorderStyle = bsNone
                ItemHeight = 13
                MultiSelect = True
                TabOrder = 0
                UseSoap = False
                TypeLibelle = tlLibelle
                Dictionary = diDicVide
                ColorFiltered = clYellow
              end
              object edtDicApplication: TDicComboBox
                Left = 0
                Top = 0
                Width = 233
                Height = 21
                Complete = True
                MinLengthComplete = 0
                TypeLibelle = tlLibelle
                UseSoap = False
                Dictionary = diDicTypeTraitement
                ChildListBox = dicSource
                ColorFiltered = clYellow
                Align = alTop
                BevelEdges = []
                BevelInner = bvNone
                BevelOuter = bvNone
                MaxLength = 40
                TabOrder = 1
              end
            end
          end
        end
        object TS_SelectionFichier: TTabSheet
          Caption = 'object Haut0: TPanel'
          ImageIndex = 3
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel9: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Param'#232'tres de l'#39'importation'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = 12
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Panel11: TPanel
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 1
            object GroupBox2: TGroupBox
              Left = 0
              Top = 47
              Width = 521
              Height = 45
              Caption = ' Lignes s'#233'lectionn'#233'es '
              TabOrder = 0
              object bllPremiereLigne: TLabel
                Left = 12
                Top = 20
                Width = 120
                Height = 13
                Caption = 'Commencer '#224' la ligne n'#176' :'
              end
              object lblDerniereLigne: TLabel
                Left = 243
                Top = 21
                Width = 105
                Height = 13
                Caption = 'Terminer '#224' la ligne n'#176' :'
              end
              object edIDFICHE: TEdit
                Left = 135
                Top = 17
                Width = 42
                Height = 21
                TabOrder = 0
                Text = '1'
              end
              object edDerniereLigne: TEdit
                Left = 352
                Top = 15
                Width = 41
                Height = 21
                TabOrder = 1
                Text = '1327'
              end
            end
            object GroupBox3: TGroupBox
              Left = 0
              Top = 0
              Width = 521
              Height = 45
              Caption = ' Nom du fichier .csv import'#233' '
              TabOrder = 1
              object edFileName: TEdit
                Left = 18
                Top = 16
                Width = 369
                Height = 21
                TabOrder = 0
                Text = 
                  'c:\doc\Projets et d'#233'veloppements\MELOTO - Base m'#233'langes authoris' +
                  #233's\HH\Import_VL_v2.csv'
              end
              object btFilename: TButton
                Left = 393
                Top = 14
                Width = 75
                Height = 24
                Caption = 'Ouvrir'
                TabOrder = 1
                OnClick = btFilenameClick
              end
            end
            object GroupBox4: TGroupBox
              Left = 0
              Top = 96
              Width = 521
              Height = 185
              Caption = 'Correspondance des colonnes '
              TabOrder = 2
              object lblNomProduit1: TLabel
                Left = 5
                Top = 23
                Width = 66
                Height = 13
                Caption = 'Nom produit 1'
              end
              object lblNomProduit2: TLabel
                Left = 5
                Top = 47
                Width = 67
                Height = 13
                Caption = 'Nom Produit 2'
              end
              object lblNomProduit3: TLabel
                Left = 5
                Top = 71
                Width = 67
                Height = 13
                Caption = 'Nom Produit 3'
              end
              object lblNomProduit4: TLabel
                Left = 5
                Top = 95
                Width = 67
                Height = 13
                Caption = 'Nom Produit 4'
              end
              object lblNomProduit5: TLabel
                Left = 5
                Top = 119
                Width = 67
                Height = 13
                Caption = 'Nom Produit 5'
              end
              object lblNomProduit6: TLabel
                Left = 5
                Top = 143
                Width = 67
                Height = 13
                Caption = 'Nom Produit 6'
              end
              object lblAMMporduit1: TLabel
                Left = 140
                Top = 25
                Width = 69
                Height = 13
                Caption = 'AMM produit 1'
              end
              object lblAMMporduit2: TLabel
                Left = 140
                Top = 49
                Width = 70
                Height = 13
                Caption = 'AMM Produit 2'
              end
              object lblAMMporduit3: TLabel
                Left = 140
                Top = 73
                Width = 70
                Height = 13
                Caption = 'AMM Produit 3'
              end
              object lblAMMporduit4: TLabel
                Left = 140
                Top = 96
                Width = 70
                Height = 13
                Caption = 'AMM Produit 4'
              end
              object lblAMMporduit5: TLabel
                Left = 140
                Top = 121
                Width = 70
                Height = 13
                Caption = 'AMM Produit 5'
              end
              object lblAMMporduit6: TLabel
                Left = 140
                Top = 143
                Width = 70
                Height = 13
                Caption = 'AMM Produit 6'
              end
              object lblIDDGAL: TLabel
                Left = 424
                Top = 23
                Width = 49
                Height = 13
                Caption = 'ID DGAL :'
              end
              object lblStatut: TLabel
                Left = 439
                Top = 71
                Width = 34
                Height = 13
                Caption = 'Statut :'
              end
              object lblIdfiche: TLabel
                Left = 430
                Top = 47
                Width = 43
                Height = 13
                Caption = 'ID fiche :'
              end
              object lblDose1: TLabel
                Left = 281
                Top = 25
                Width = 69
                Height = 13
                Caption = 'Dose produit 1'
              end
              object lblDose2: TLabel
                Left = 280
                Top = 48
                Width = 70
                Height = 13
                Caption = 'Dose Produit 2'
              end
              object lblDose3: TLabel
                Left = 280
                Top = 72
                Width = 70
                Height = 13
                Caption = 'Dose Produit 3'
              end
              object lblDose4: TLabel
                Left = 280
                Top = 97
                Width = 70
                Height = 13
                Caption = 'Dose Produit 4'
              end
              object lblDose5: TLabel
                Left = 280
                Top = 120
                Width = 70
                Height = 13
                Caption = 'Dose Produit 5'
              end
              object lblDose6: TLabel
                Left = 280
                Top = 144
                Width = 70
                Height = 13
                Caption = 'Dose Produit 6'
              end
              object edNomProduit6: TEdit
                Left = 77
                Top = 139
                Width = 35
                Height = 21
                TabOrder = 0
                Text = '79'
              end
              object edNomProduit5: TEdit
                Left = 77
                Top = 115
                Width = 35
                Height = 21
                TabOrder = 1
                Text = '65'
              end
              object edNomProduit4: TEdit
                Left = 77
                Top = 91
                Width = 35
                Height = 21
                TabOrder = 2
                Text = '51'
              end
              object edNomProduit3: TEdit
                Left = 77
                Top = 67
                Width = 35
                Height = 21
                TabOrder = 3
                Text = '37'
              end
              object edNomProduit2: TEdit
                Left = 77
                Top = 43
                Width = 35
                Height = 21
                TabOrder = 4
                Text = '23'
              end
              object edNomProduit1: TEdit
                Left = 77
                Top = 19
                Width = 35
                Height = 21
                TabOrder = 5
                Text = '9'
              end
              object edAMMProduit6: TEdit
                Left = 212
                Top = 140
                Width = 35
                Height = 21
                TabOrder = 6
                Text = '80'
              end
              object edAMMProduit5: TEdit
                Left = 212
                Top = 117
                Width = 35
                Height = 21
                TabOrder = 7
                Text = '66'
              end
              object edAMMProduit4: TEdit
                Left = 212
                Top = 93
                Width = 35
                Height = 21
                TabOrder = 8
                Text = '52'
              end
              object edAMMProduit3: TEdit
                Left = 212
                Top = 69
                Width = 35
                Height = 21
                TabOrder = 9
                Text = '38'
              end
              object edAMMProduit2: TEdit
                Left = 212
                Top = 45
                Width = 35
                Height = 21
                TabOrder = 10
                Text = '24'
              end
              object edAMMProduit1: TEdit
                Left = 212
                Top = 21
                Width = 35
                Height = 21
                TabOrder = 11
                Text = '10'
              end
              object edIDDGAL: TEdit
                Left = 480
                Top = 20
                Width = 35
                Height = 21
                TabOrder = 12
                Text = '1'
              end
              object edPremiereLigne: TEdit
                Left = 480
                Top = 43
                Width = 35
                Height = 21
                TabOrder = 13
                Text = '2'
              end
              object edStatut: TEdit
                Left = 480
                Top = 66
                Width = 35
                Height = 21
                TabOrder = 14
                Text = '89'
              end
              object edDose1: TEdit
                Left = 357
                Top = 20
                Width = 35
                Height = 21
                TabOrder = 15
                Text = '11'
              end
              object edDose2: TEdit
                Left = 357
                Top = 44
                Width = 35
                Height = 21
                TabOrder = 16
                Text = '25'
              end
              object edDose3: TEdit
                Left = 357
                Top = 68
                Width = 35
                Height = 21
                TabOrder = 17
                Text = '39'
              end
              object edDose4: TEdit
                Left = 357
                Top = 92
                Width = 35
                Height = 21
                TabOrder = 18
                Text = '53'
              end
              object edDose5: TEdit
                Left = 357
                Top = 116
                Width = 35
                Height = 21
                TabOrder = 19
                Text = '67'
              end
              object edDose6: TEdit
                Left = 358
                Top = 140
                Width = 35
                Height = 21
                TabOrder = 20
                Text = '81'
              end
            end
          end
        end
        object TS_SelectionValidation: TTabSheet
          Caption = 'TS_SelectionValidation'
          ImageIndex = 7
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel12: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Options des validations du fichier '#224' ins'#233'rer'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object JvGroupBox1: TJvGroupBox
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            TabOrder = 1
            object JvLabel1: TJvLabel
              Left = 2
              Top = 253
              Width = 299
              Height = 13
              Align = alBottom
              Alignment = taCenter
              Caption = 'En appuyant sur suite vous allez lancer la validation'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clNavy
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              Transparent = True
              WordWrap = True
              AutoOpenURL = False
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object cbVerificationAmm: TJvCheckBox
              Left = 17
              Top = 24
              Width = 504
              Height = 17
              Caption = 
                'V'#233'rifier que les num'#233'ro d'#39'Amm du fichier sont pr'#233'sent dans la ba' +
                'se produit d'#39'hector'
              Checked = True
              State = cbChecked
              TabOrder = 0
              LinkedControls = <>
              AutoSize = False
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object cbVerificationAmmNomProduit: TJvCheckBox
              Left = 16
              Top = 56
              Width = 497
              Height = 17
              Caption = 
                'V'#233'rifier qu'#39'il y a bien correspondance entre les Amm et les noms' +
                ' des produits dans le fichier'
              Checked = True
              State = cbChecked
              TabOrder = 1
              LinkedControls = <>
              AutoSize = False
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object cbVerificationProduitReference: TJvCheckBox
              Left = 16
              Top = 82
              Width = 497
              Height = 33
              Caption = 
                'V'#233'rifier que les amm employ'#233'e dans le fichier correspondent '#224' de' +
                's produits de r'#233'ference dans la base hector'
              Checked = True
              State = cbChecked
              TabOrder = 2
              LinkedControls = <>
              AutoSize = False
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
            object cbVerificationStatut: TJvCheckBox
              Left = 16
              Top = 114
              Width = 497
              Height = 33
              Caption = 'V'#233'rifier les statuts employ'#233's (ITB, D, N, P, R, V, Z)'
              Checked = True
              State = cbChecked
              TabOrder = 3
              LinkedControls = <>
              AutoSize = False
              HotTrackFont.Charset = DEFAULT_CHARSET
              HotTrackFont.Color = clWindowText
              HotTrackFont.Height = -11
              HotTrackFont.Name = 'MS Sans Serif'
              HotTrackFont.Style = []
            end
          end
        end
        object TS_Validation: TTabSheet
          Caption = 'TS_Validation'
          ImageIndex = 4
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label2: TLabel
            Left = 56
            Top = 80
            Width = 20
            Height = 13
            Caption = 'TS3'
          end
          object Button2: TButton
            Left = 56
            Top = 104
            Width = 75
            Height = 25
            Caption = 'Button2'
            TabOrder = 0
            OnClick = Button2Click
          end
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'V'#233'rification des donn'#233'es'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
          end
          object Panel8: TPanel
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 2
            object reValidation: TJvRichEdit
              Left = 0
              Top = 0
              Width = 523
              Height = 265
              Align = alClient
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              HideScrollBars = False
              Lines.Strings = (
                '')
              ParentFont = False
              ScrollBars = ssVertical
              TabOrder = 0
            end
            object pbValidation: TJvProgressBar
              Left = 0
              Top = 265
              Width = 523
              Height = 16
              Align = alBottom
              TabOrder = 1
            end
          end
        end
        object TS_SimulationImportation: TTabSheet
          Caption = 'TS_SimulationImportation'
          ImageIndex = 5
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel10: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Simulation d'#39'importation'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -16
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object rePreparationImportation: TJvRichEdit
            Left = 0
            Top = 41
            Width = 523
            Height = 265
            Align = alClient
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            HideScrollBars = False
            Lines.Strings = (
              '')
            ParentFont = False
            ScrollBars = ssVertical
            TabOrder = 1
          end
          object pbPreparationImportation: TJvProgressBar
            Left = 0
            Top = 306
            Width = 523
            Height = 16
            Align = alBottom
            TabOrder = 2
          end
        end
        object TS_ApplicationImportation: TTabSheet
          Caption = 'TS_ApplicationImportation'
          ImageIndex = 6
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object JvLabel2: TJvLabel
            Left = 0
            Top = 309
            Width = 485
            Height = 13
            Align = alBottom
            Alignment = taCenter
            Caption = 
              'En appuyant sur valider vous allez appliquer les modifications d' +
              'e la base de donn'#233'es'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clNavy
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            Transparent = True
            WordWrap = True
            AutoOpenURL = False
            HotTrackFont.Charset = DEFAULT_CHARSET
            HotTrackFont.Color = clWindowText
            HotTrackFont.Height = -11
            HotTrackFont.Name = 'MS Sans Serif'
            HotTrackFont.Style = []
          end
          object Panel13: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Validation importation'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object GroupBox1: TGroupBox
            Left = 0
            Top = 41
            Width = 523
            Height = 268
            Align = alClient
            TabOrder = 1
            object cbApplicationDoses: TCheckBox
              Left = 30
              Top = 80
              Width = 483
              Height = 17
              Caption = 'Appliquer tous les changements de doses dans les m'#233'langes'
              Checked = True
              State = cbChecked
              TabOrder = 0
            end
            object cbApplicationCreation: TCheckBox
              Left = 31
              Top = 112
              Width = 482
              Height = 17
              Caption = 'Appliquer toutes les cr'#233'ations de m'#233'langes'
              Checked = True
              State = cbChecked
              TabOrder = 1
            end
          end
        end
        object TS_pageFin: TTabSheet
          Caption = 'TS_pageFin'
          ImageIndex = 8
          ParentShowHint = False
          ShowHint = False
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label1: TLabel
            Left = 120
            Top = 64
            Width = 32
            Height = 13
            Caption = ' - FIN -'
          end
        end
        object TS_Correction_CompteMelange: TTabSheet
          Caption = 'TS_Correction_CompteMelange'
          ImageIndex = 9
          TabVisible = False
          OnShow = TS_Correction_CompteMelangeShow
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object redtCompteMelange: TRichEdit
            Left = 0
            Top = 0
            Width = 523
            Height = 322
            Align = alClient
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Lines.Strings = (
              'Nb de m'#233'langes concern'#233's par la modification ...')
            ParentFont = False
            TabOrder = 0
          end
        end
        object TS_Correction_SaisieValeur: TTabSheet
          Caption = 'TS_Correction_SaisieValeur'
          ImageIndex = 10
          TabVisible = False
          OnShow = TS_Correction_SaisieValeurShow
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object GroupBox5: TGroupBox
            Left = 0
            Top = 0
            Width = 523
            Height = 322
            Align = alClient
            Caption = 'Saisie des valeurs '#224' appliquer aux m'#233'langes s'#233'lectionn'#233's'
            TabOrder = 0
            object Label9: TLabel
              Left = 81
              Top = 36
              Width = 82
              Height = 13
              Caption = 'Date de d'#233'p'#244't'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label10: TLabel
              Left = 63
              Top = 60
              Width = 100
              Height = 13
              Caption = 'Satut du m'#233'lange'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object dcbCorrectionStatut: TDicComboBox
              Left = 168
              Top = 56
              Width = 185
              Height = 21
              Text = 'S'#233'lectionner un statut'
              Complete = True
              MinLengthComplete = 0
              TypeLibelle = tlLibelle
              UseSoap = False
              Dictionary = diDicPhytoStatutDepot
              ColorFiltered = clYellow
              MaxLength = 40
              TabOrder = 0
            end
            object dtpCorrectionDatedepot: TDateTimePicker
              Left = 168
              Top = 32
              Width = 186
              Height = 21
              Date = 38419.566926886570000000
              Time = 38419.566926886570000000
              TabOrder = 1
            end
            object Button1: TButton
              Left = 360
              Top = 32
              Width = 75
              Height = 25
              Caption = 'RAZ'
              TabOrder = 2
              OnClick = Button1Click
            end
          end
        end
        object TS_Correction_Fin: TTabSheet
          Caption = 'TS_Correction_Fin'
          ImageIndex = 11
          TabVisible = False
          OnShow = TS_Correction_FinShow
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object redtCorrectionFin: TRichEdit
            Left = 0
            Top = 0
            Width = 523
            Height = 322
            Align = alClient
            Font.Charset = ANSI_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Lines.Strings = (
              
                'en appuyant sur valider vous allez corriger la valeurs ... de ..' +
                '. m'#233'langes ')
            ParentFont = False
            TabOrder = 0
          end
        end
      end
      inherited Bas: TPanel
        object Etape: TLabel [0]
          Left = 8
          Top = 8
          Width = 32
          Height = 13
          Caption = 'D'#233'part'
        end
        inherited ToolBar1: TToolBar
          inherited btn_forrige: TSpeedButton
            AllowAllUp = True
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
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
        AutoColor = False
        AutoVisible = False
        NegativeState = True
        ActiveHistoryList = True
        SaveValue = False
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
      end>
    Left = 544
    Top = 14
  end
  object MEL: TCtnMelanges_phyto
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _06_IdRecord = 0
    _12_Statut = 0
    PrepareDictionary = True
    Left = 16
    Top = 8
  end
  object setMEL: TCtnDataSet
    CtnObject = MEL
    Active = True
    Left = 40
    Top = 10
  end
  object SMEL: TDataSource
    DataSet = setMEL
    Left = 64
    Top = 18
  end
  object CtnListPRO: TCtnObjectList
    CtnMaster = MEL
    CtnDetail = PRO
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Top = 50
  end
  object PRO: TCtnHECPRO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetPRO
    CtnParentList = CtnListPRO
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _06_IdTypeProduit = 0
    _07_IdProduit = 0
    _09_IdUnite = 0
    PrepareDictionary = True
    CtnMasterSource = MEL
    CtnMasterFields = 'IdentObj;IdObjLoc;IdTraitement;'
    Left = 12
    Top = 90
  end
  object SetPRO: TCtnDataSet
    CtnObject = PRO
    Active = True
    Left = 40
    Top = 98
  end
  object SPRO: TDataSource
    DataSet = SetPRO
    Left = 64
    Top = 106
  end
  object ExpertManager1: TExpertManager
    BtnSuite = btn_neste
    BtnPreced = btn_forrige
    BtnOk = btn_ok
    BtnCancel = btn_avbtyt
    PageControl = PC
    OnAfterNext = ExpertManager1AfterNext
    OnChange = ExpertManager1Change
    OnBeforeNext = ExpertManager1BeforeNext
    Left = 4
    Top = 252
  end
  object JvOpenDialog1: TJvOpenDialog
    Filter = 'Fichiers '#224' s'#233'parateur (*.csv)|*.CSV'
    Height = 0
    Width = 0
    Left = 576
    Top = 14
  end
  object FIBDataSet1: TFIBDataSet
    Transaction = FIBTransaction1
    Database = HectorBaseConnected
    Left = 32
    Top = 216
  end
  object HectorBaseConnected: TFIBDatabase
    DBName = 'hector.itbfr.org:f:\data\hector\hector.gdb'
    DBParams.Strings = (
      'user_name=SYSDBA'
      'password=masterkey')
    DefaultTransaction = FIBTransaction1
    SQLDialect = 1
    Timeout = 0
    GeneratorsCache.GeneratorList = <>
    Left = 16
    Top = 184
  end
  object FIBTransaction1: TFIBTransaction
    DefaultDatabase = HectorBaseConnected
    TimeoutAction = TARollback
    MDTTransactionRole = mtrAutoDefine
    Left = 48
    Top = 184
  end
end
