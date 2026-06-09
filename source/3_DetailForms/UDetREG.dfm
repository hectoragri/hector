inherited DetREG: TDetREG
  Left = 424
  Top = 134
  Caption = 'REGROUPEMENT'
  ClientHeight = 537
  ClientWidth = 732
  OldCreateOrder = True
  ExplicitWidth = 748
  ExplicitHeight = 576
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 732
    ExplicitWidth = 732
    inherited Wizard1: TWizard
      Left = 243
      Width = 489
      ExplicitLeft = 216
      ExplicitWidth = 516
    end
    inherited Indic: TLabel
      Left = 248
      Top = 6
      Width = 155
      Caption = 'REGROUPEMENT '
      ExplicitLeft = 248
      ExplicitTop = 6
      ExplicitWidth = 155
    end
    inherited DBText1: TDBText
      Left = 452
      Top = 6
      ExplicitLeft = 452
      ExplicitTop = 6
    end
    inherited Commandes: TToolBar
      Width = 243
      ExplicitWidth = 243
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
      object btnExportSHP: TToolButton
        Left = 216
        Top = 0
        Hint = 
          'Exporter la localisation des essais dans une couche SIG (Shape f' +
          'ile)'
        Caption = 'Exporter Couche SIG des implantations des essais'
        ImageIndex = 45
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportSHPClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 732
    Height = 511
    ActivePage = tsExtractionDonnees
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
    object TsDescription: TTabSheet
      Caption = 'Fiche'
      object spliCommentaire: TJvNetscapeSplitter
        Left = 0
        Top = 249
        Width = 732
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitWidth = 147
      end
      object Panel2: TPanel
        Left = 0
        Top = 259
        Width = 732
        Height = 232
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object edtCommentaire: TDBRichEdit
          Left = 0
          Top = 17
          Width = 732
          Height = 215
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataField = 'Commentaire'
          DataSource = MadREG.SREG
          Font.Charset = ANSI_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          ReadOnly = True
          ScrollBars = ssBoth
          TabOrder = 0
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 732
          Height = 17
          Align = alTop
          BevelOuter = bvNone
          Caption = 'Description ou commentaire sur ce regroupement'
          Color = 8454016
          TabOrder = 1
        end
      end
      object GR1: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 732
        Height = 249
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MadREG.SREG
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 1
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
    object TsListeEssais: TTabSheet
      Caption = 'Liste des essais'
      ImageIndex = 3
      object JPSplitter1: TJvNetscapeSplitter
        Left = 233
        Top = 0
        Height = 491
        Align = alLeft
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
      end
      object Panel1: TPanel
        Left = 0
        Top = 0
        Width = 233
        Height = 491
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object GrListeEssais: TDBControlGrid
          Left = 0
          Top = 28
          Width = 233
          Height = 463
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MadREG.SIDE
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          ClearSelection = False
          AutoSizeColumns = True
          AutoSizeColumnIndex = 0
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
          OnCloseUp = GrListeEssaisCloseUp
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'IdObjEssai'
              Width = 42
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Annee'
              Width = 47
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Regroupe'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LieuEssai'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Ratio'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Poids'
              Visible = True
            end>
        end
        object Panel10: TPanel
          Left = 0
          Top = 0
          Width = 233
          Height = 28
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object DBText2: TDBText
            Left = 112
            Top = 6
            Width = 77
            Height = 15
            DataField = 'IdentObj'
            DataSource = SBIBLOCAL
          end
          object ToolBar1: TToolBar
            Left = 0
            Top = 0
            Width = 135
            Height = 28
            Align = alLeft
            AutoSize = True
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBar1'
            Images = MAP.BrIMG
            TabOrder = 0
            object Moins: TToolButton
              Left = 0
              Top = 0
              Caption = 'Moins'
              ImageIndex = 2
              OnClick = MoinsClick
            end
            object btnAjouterEssais: TToolButton
              Left = 27
              Top = 0
              Hint = 'Ajouter des essais'
              Caption = 'btnAjouterEssais'
              ImageIndex = 3
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAjouterEssaisClick
            end
            object btnAjouterEssaisProtocole: TToolButton
              Left = 54
              Top = 0
              Hint = 'Ajouter des essais d'#39'un autre protocole'
              Caption = 'btnAjouterEssaisProtocole'
              ImageIndex = 24
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAjouterEssaisProtocoleClick
            end
            object btnHaut: TToolButton
              Left = 81
              Top = 0
              Caption = 'btnHaut'
              ImageIndex = 19
              OnClick = btnHautClick
            end
            object btnBas: TToolButton
              Left = 108
              Top = 0
              Caption = 'btnBas'
              ImageIndex = 18
              OnClick = btnBasClick
            end
          end
        end
      end
      object Panel4: TPanel
        Left = 243
        Top = 0
        Width = 489
        Height = 491
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object PCDescription: TPageControlEx
          Left = 0
          Top = 0
          Width = 489
          Height = 491
          ActivePage = TSParametres
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          TabHeight = 0
          TabOrder = 0
          OnChange = PCDescriptionChange
          object TSParametres: TTabSheet
            Caption = 'Description && Param'#232'tres'
            object Parametres: TDBControlGridVert
              Left = 0
              Top = 29
              Width = 489
              Height = 442
              Cursor = crNo
              Align = alClient
              BorderStyle = bsNone
              Color = clSilver
              ColumnProportion = 50
              DataSource = SBIBLOCAL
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
            end
            object Panel5: TPanel
              Left = 0
              Top = 0
              Width = 489
              Height = 29
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object Label1: TLabel
                Left = 0
                Top = 0
                Width = 489
                Height = 29
                Align = alClient
                Caption = ' Fiche Essai'
                Color = 8454016
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Layout = tlCenter
                ExplicitWidth = 86
                ExplicitHeight = 16
              end
            end
          end
          object tsObservations: TTabSheet
            Caption = 'Information'
            ImageIndex = 4
          end
          object TSChxNiveaux: TTabSheet
            Caption = 'Niveaux'
            ImageIndex = 1
            object tc: TTabControlEx
              Left = 0
              Top = 0
              Width = 489
              Height = 471
              Align = alClient
              MultiLine = True
              TabOrder = 0
              Tabs.Strings = (
                'FACTEUR_1')
              TabIndex = 0
              OnChange = tcChange
              object Panel6: TPanel
                Left = 0
                Top = 20
                Width = 489
                Height = 451
                Align = alClient
                BevelOuter = bvNone
                TabOrder = 0
                object CheckNiv: TCtnListView
                  Left = 0
                  Top = 27
                  Width = 489
                  Height = 424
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
                      Width = 90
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
                  ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect, lvxInfoTip]
                  NoColumnResize = False
                  ColumnsFormat = <>
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColumnClick = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  OnChanging = CheckNivChanging
                  OnExit = CheckNivExit
                  ParentFont = False
                  TabOrder = 0
                  ViewStyle = vsReport
                  OnKeyPress = CheckNivKeyPress
                  OnChangeCheck = CheckNivChangeCheck
                end
                object Panel9: TPanel
                  Left = 0
                  Top = 0
                  Width = 489
                  Height = 27
                  Align = alTop
                  BevelOuter = bvNone
                  TabOrder = 1
                  object Label2: TLabel
                    Left = 0
                    Top = 0
                    Width = 489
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
              end
            end
          end
          object TSchxRepetitions: TTabSheet
            Caption = 'R'#233'p'#233'titions'
            ImageIndex = 2
            object ChxRep: TCtnListView
              Left = 0
              Top = 29
              Width = 489
              Height = 442
              Columns = <
                item
                  Caption = 'Choix'
                end
                item
                  Caption = 'R'#233'p'#233'tition'
                  Width = 300
                end>
              ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect, lvxInfoTip]
              NoColumnResize = False
              ColumnsFormat = <>
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              ColumnClick = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              OnChanging = ChxRepChanging
              OnExit = ChxRepExit
              ParentFont = False
              TabOrder = 0
              ViewStyle = vsReport
              OnKeyPress = ChxRepKeyPress
              OnChangeCheck = ChxRepChangeCheck
            end
            object Panel7: TPanel
              Left = 0
              Top = 0
              Width = 489
              Height = 29
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 1
              object Label3: TLabel
                Left = 0
                Top = 0
                Width = 489
                Height = 29
                Align = alClient
                Caption = ' Choix des r'#233'p'#233'titions Essai Regroup'#233' '
                Color = 8454016
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                Layout = tlCenter
                ExplicitWidth = 270
                ExplicitHeight = 16
              end
            end
          end
          object TSDonnees: TTabSheet
            Caption = 'Donn'#233'es'
            ImageIndex = 3
            object PanelChoixDonnees: TPanel
              Left = 0
              Top = 0
              Width = 489
              Height = 471
              Align = alClient
              BevelOuter = bvNone
              TabOrder = 0
              object SplitterValeursDonnee: TJvNetscapeSplitter
                Left = 0
                Top = 460
                Width = 489
                Height = 10
                Cursor = crVSplit
                Align = alBottom
                MinSize = 1
                Maximized = True
                Minimized = False
                ButtonCursor = crDefault
                ExplicitLeft = 6
                ExplicitTop = 454
                RestorePos = 164
              end
              object Panel11: TPanel
                Left = 0
                Top = 0
                Width = 489
                Height = 29
                Align = alTop
                Alignment = taLeftJustify
                BevelOuter = bvNone
                Caption = ' Liste des donn'#233'es relatives '#224' l'#39'essai'
                Color = 8454016
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentFont = False
                TabOrder = 0
              end
              object ChkDon: TCtnListView
                Left = 0
                Top = 29
                Width = 489
                Height = 431
                Columns = <
                  item
                  end
                  item
                    Alignment = taCenter
                    ImageIndex = 6
                    Width = 26
                  end
                  item
                    ImageIndex = 7
                    Width = 26
                  end
                  item
                    Caption = 'Date'
                    Width = 90
                  end
                  item
                    AutoSize = True
                    Caption = 'Nom'
                  end
                  item
                    Caption = 'Unit'#233
                    Width = 60
                  end>
                ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect]
                NoColumnResize = False
                ColumnsFormat = <>
                Align = alClient
                BorderStyle = bsNone
                Color = clWhite
                ColumnClick = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                OnChanging = ChkDonChanging
                OnExit = ChkDonExit
                ParentFont = False
                TabOrder = 1
                ViewStyle = vsReport
                OnKeyPress = ChkDonKeyPress
                SmallImages = MAP.ImageListDonnee
                OnChangeCheck = ChkDonChangeCheck
              end
              object PCValeursDonnees: TPageControlEx
                Left = 0
                Top = 470
                Width = 489
                Height = 1
                ActivePage = TSValeursDonnees
                Align = alBottom
                TabHeight = 0
                TabOrder = 2
                object TSValeursDonnees: TTabSheet
                  Caption = 'Valeurs'
                  object GrilleValeursDonnees: TDBControlGrid
                    Left = 0
                    Top = 0
                    Width = 489
                    Height = 0
                    Cursor = crHandPoint
                    Align = alClient
                    BorderStyle = bsNone
                    Color = clWhite
                    DataSource = MadREG.DNIV_MOY
                    DefaultDrawing = False
                    DrawingStyle = gdsGradient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = []
                    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
                    ParentFont = False
                    ReadOnly = True
                    TabOrder = 0
                    TitleFont.Charset = DEFAULT_CHARSET
                    TitleFont.Color = clWindowText
                    TitleFont.Height = -11
                    TitleFont.Name = 'MS Sans Serif'
                    TitleFont.Style = [fsBold]
                    ClearSelection = False
                    AutoSizeColumns = True
                    AutoSizeColumnIndex = 0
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
                        FieldName = 'NOM'
                        Title.Caption = 'Nom objet'
                        Width = 224
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'VALEUR'
                        Title.Caption = 'Valeur'
                        Width = 79
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'VALEURTEMOIN'
                        Title.Caption = 'Valeur % t'#233'moins'
                        Width = 106
                        Visible = True
                      end
                      item
                        Expanded = False
                        FieldName = 'Idunite'
                        Title.Caption = 'Unit'#233
                        Visible = True
                      end>
                  end
                end
                object TSDescriptionValeurDonnee: TTabSheet
                  Caption = 'Description'
                  ImageIndex = 1
                  object GRDescriptionValeurDonnee: TDBControlGridVert
                    Left = 0
                    Top = 0
                    Width = 489
                    Height = 0
                    Cursor = crNo
                    Align = alClient
                    BorderStyle = bsNone
                    Color = clSilver
                    ColumnProportion = 50
                    DataSource = MadREG.dSYN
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
                  end
                end
              end
            end
          end
        end
      end
    end
    object TSGoogleMap: TTabSheet
      Caption = 'Carte des essais'
      ImageIndex = 2
      inline frmGoogleMap: TframeGoogleMap
        Left = 0
        Top = 0
        Width = 732
        Height = 491
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 732
        ExplicitHeight = 491
        inherited WebGoogleMap: TWebBrowser
          Width = 732
          Height = 465
          ExplicitLeft = 0
          ExplicitTop = 26
          ExplicitWidth = 678
          ExplicitHeight = 381
          ControlData = {
            4C000000A84B00000F3000000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
        inherited ToolBarGM: TToolBar
          Width = 732
          ExplicitWidth = 732
          inherited btnGoogleMapKml: TToolButton
            Enabled = False
          end
          inherited btnAddPoints: TToolButton
            OnClick = frmGoogleMapbtnAddPointsClick
          end
        end
      end
    end
    object tsFichiers: TTabSheet
      Caption = 'Fichiers'
      ImageIndex = 3
      inline frameFichiers: TframeFileView
        Left = 0
        Top = 0
        Width = 732
        Height = 491
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 732
        ExplicitHeight = 491
        inherited Bord: TPanel
          Width = 732
          ExplicitWidth = 732
        end
        inherited tbAffichage: TToolBar
          Width = 732
          ExplicitWidth = 732
        end
        inherited ListView: TListView
          Width = 732
          Height = 438
          ExplicitWidth = 732
          ExplicitHeight = 438
        end
        inherited ToolbarImages: TImageList
          Bitmap = {
            494C010107001400C00015001500FFFFFFFF0510FFFFFFFFFFFFFFFF424D7600
            0000000000007600000028000000540000002A00000001000400000000003807
            0000000000000000000000000000000000000000000000008000008000000080
            8000800000008000800080800000C0C0C000808080000000FF0000FF000000FF
            FF00FF000000FF00FF00FFFF0000FFFFFF000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000004000000000000000000000000000000000000000000000080008000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000008000008000000000000000000000000000000000004000000000
            000000000000FBFBFBFBFBFBF000000000000000000000000000000000000000
            000000000000000000000000000000000000BFBFBFBFBFBFB000000000000000
            000000000000000000000000000000000000004000000000000000000000FBFB
            000000FBF0000000000000000000000000000000000000000000000000000000
            00000000000000000000BFBF0FBFBFBFB0000000000000000000000000000000
            00000000000000000000004000000000000000000000FBFB0BFBFBFBF0000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000BF00000FBFBFB00000000000000000000000000000000000000000000000
            0000004000000000000000000000FBF000FBFBFBF00000000000000000000000
            0000000000000000000000000000000000000000000000000000BFBF0FBFBFBF
            B000000000000000000000000000000000000000000000000000004444444444
            444444000000FBFBFBFBFBFBF000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000BFB
            FB00000000000000000000000000000000000000000000000000000000000000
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
            0000888000008880000000000000000000000000000444000000000000000444
            0000044400000000000000000088808800888088000000000000044440000000
            0004F40000000000000004F4000004F400000000000000000808888800088888
            00000000000004FF400000000004400000000000000004400000044000000000
            00000000800000008880000000000000000004FF400000000000000000000000
            000000000000000000000000000000808008F0000008F00000000000000004F4
            40000000000000000000000000000000000000000000000000000088008FFF00
            008FFF0000000000000004440000000000000000444000000000044400000444
            000000000000000000FFFFF000FFFFF000000000000000000000000000000000
            4F400000000004F4000004F40000000000000000008FFF00008FFF0000000444
            4000000000000000000000004400000000000440000004400000000000000000
            0008F8000008F800000004FF4000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000004FF4000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000004F440000000000000000444000000000000000004440000044400000000
            00000000000000000000000000000444000000000000000004F4000000000000
            000004F4000004F4000000000000000000000000000000000000000000000000
            0000000004400000000000000000044000000440000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000424D3E000000000000003E0000002800000054000000
            2A0000000100010000000000F801000000000000000000000000000000000000
            00000000FFFFFF00FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000
            FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000D8447FFFFFFF83FE
            00000000FFFFFE0003FF39FE00000000D8447E0003FF6DFE00000000FFFFFE00
            03FF55FE00000000D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000
            D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000D8447E0003FF55FE
            00000000FFFFFE0003FF55FE00000000C0003E0003FF55FE00000000FFFFFE00
            07FFD5FE00000000F8447F01FFFFDDFE00000000FFFFFF83FFFFE3FE00000000
            FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE
            00000000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
            FFFFFFFFFFFFF000FFFFFFFF03FFFFFFFFFFF000FF1F1FFFFFFE3FFF8F8FF000
            FC4C4FFF87FE23FF8888F000FA0E0FFF87FE7FFF9F9FF000F6303FFF87FFFFFF
            FFFFF000D45C5FFF87FFFFFFFFFFF000C8282F038FFFF1FF8F8FF000F8080FFF
            FFFFF11F8888F000D8202F87FFFFF3FF9F9FF000B0001F87FFFFFFFFFFFFF000
            B6363F87FFFFFFFFFFFFF000A7F4FF87FFF8FFFF8F8FF000CFF9FF8FFFF88FFF
            8888F000FFFFFFFFFFF9FFFF9F9FF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
            FFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000
            00000000000000000000000000000000000000000000}
        end
        inherited DropDummy: TDropDummy
          Target = frameFichiers
        end
      end
    end
    object tsExtractionDonnees: TTabSheet
      Caption = 'Extraction des donn'#233'es'
      ImageIndex = 4
      object grExtractionDonnees: TDBControlGrid
        Left = 0
        Top = 25
        Width = 732
        Height = 466
        Cursor = crHandPoint
        Align = alClient
        DataSource = MadREG.dsExtractionDonnees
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
      object tbExtractDonnees: TToolBar
        Left = 0
        Top = 0
        Width = 732
        Height = 25
        Caption = 'tbExtractDonnees'
        TabOrder = 1
        object ToolButton1: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton1'
          ImageIndex = 0
        end
        object ToolButton2: TToolButton
          Left = 23
          Top = 0
          Caption = 'ToolButton2'
          ImageIndex = 1
        end
      end
    end
    object TSExtractionRegroupement: TTabSheet
      Caption = 'Extraction regroupement'
      ImageIndex = 5
      object grExtractionRegroupement: TDBControlGrid
        Left = 0
        Top = 25
        Width = 732
        Height = 466
        Cursor = crHandPoint
        Align = alClient
        DataSource = MadREG.dsExtractionRegroupement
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
      object tbExtractRegroup: TToolBar
        Left = 0
        Top = 0
        Width = 732
        Height = 25
        Caption = 'tbExtractRegroup'
        TabOrder = 1
        object ToolButton3: TToolButton
          Left = 0
          Top = 0
          Caption = 'ToolButton3'
          ImageIndex = 0
        end
        object ToolButton4: TToolButton
          Left = 23
          Top = 0
          Caption = 'ToolButton4'
          ImageIndex = 1
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetREG'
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
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = ChxRep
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
        Control = edtCommentaire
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
        Control = GR1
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
        Control = GrListeEssais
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
        Control = Moins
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
        Control = btnAjouterEssais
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
        Control = btnBas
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
        Control = btnHaut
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
        Control = btnAjouterEssaisProtocole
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
        Control = GrilleValeursDonnees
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
        Control = PanelChoixDonnees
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
        Control = SplitterValeursDonnee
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
        Control = grExtractionDonnees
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
        Control = GRDescriptionValeurDonnee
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
        Control = frameFichiers.ListView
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
        Control = frameFichiers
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
        Control = frameFichiers.Bord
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
        Control = grExtractionRegroupement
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
    Left = 112
    Top = 400
  end
  object BibLocal: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetBibLocal
    ReadWrite = True
    ReadOnly = False
    _01_IdRecord = 0
    _03_CleAnnee = 0
    _05_IdProtocole = 0
    _10_Cloture = False
    _21_IdTypeEssai = 0
    _22_Valide = False
    _23_Internet = False
    _24_IdRubrique = 0
    _28_codeInsee = 0
    _30_IdAuteur = 0
    _32_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 48
    Top = 117
  end
  object SetBibLocal: TCtnDataSet
    CtnObject = BibLocal
    Active = True
    Left = 76
    Top = 117
  end
  object SBIBLOCAL: TDataSource
    DataSet = SetBibLocal
    Left = 104
    Top = 117
  end
  object ExportExcel: TJvDBGridExcelExport
    Caption = 'Exporting to MS Excel...'
    Visible = True
    AutoFit = False
    Left = 328
    Top = 112
  end
end
