inherited DetBIB: TDetBIB
  Left = 447
  Top = 188
  Width = 712
  Height = 642
  Caption = 'ESSAI'
  OldCreateOrder = True
  OnClose = FormClose
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 704
    inherited Wizard1: TWizard
      Left = 216
      Width = 488
    end
    inherited Indic: TLabel
      Width = 45
      Caption = 'Essai'
    end
    inherited DBText1: TDBText
      Width = 6
      DataSource = MAD.SBIB
    end
    inherited Commandes: TToolBar
      Width = 216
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
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 704
    Height = 589
    ActivePage = TSParcelle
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
        Width = 704
        Height = 569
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
    object TSExperimentateur: TTabSheet
      Caption = 'Exp'#233'rimentateur'
      ImageIndex = 3
      object GrEXP: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 704
        Height = 121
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
        OnRowExit = GrEXPRowExit
        OnEnter = GessaiEnter
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        OnCloseUp = GrEXPCloseUp
      end
      object PCAdresse: TPageControlEx
        Left = 0
        Top = 125
        Width = 704
        Height = 444
        ActivePage = TSParcelleExp
        Align = alClient
        TabHeight = 0
        TabOrder = 1
        object AdresseMaison: TTabSheet
          Caption = 'Adresse Exploitant'
          object GrAex: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 704
            Height = 424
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
        object AdresseIndemnite: TTabSheet
          Caption = 'Adresse Paiement Indemnit'#233
          ImageIndex = 1
          object GrAI: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 704
            Height = 424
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
          object GrParcelle: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 704
            Height = 424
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
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
      end
      object JPSplitter3: TJPSplitter
        Left = 0
        Top = 121
        Width = 704
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = GrEXP
        RightBottomControl = PCAdresse
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSInformation: TTabSheet
      Caption = 'Informations'
      ImageIndex = 2
      object InfoLB: TSectionListBox
        Left = 0
        Top = 0
        Width = 704
        Height = 569
        Sections = <>
        TabPositions = <
          item
            TabPosition = 100
            TabType = tableft
          end>
        TabPosMove = False
        Align = alClient
        WordWrap = False
        OneExpanded = False
        FullFocus = True
        BorderStyle = bsNone
        Color = clWhite
        ImageSpacing = 0
        SubItemHeight = 13
        TabOrder = 0
        Flat = True
        SectionHeight = 20
        SectionFont.Charset = DEFAULT_CHARSET
        SectionFont.Color = clWindowText
        SectionFont.Height = -11
        SectionFont.Name = 'MS Sans Serif'
        SectionFont.Style = [fsBold]
        SectionIndent = 25
        SubItemIndent = 14
        URLSettings.URLAware = False
        URLSettings.URLColor = clBlue
        URLSettings.URLFull = False
        ExpandDisable = False
        ExpandGlyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          080000000000000100000000000000000000000100000001000000000000009C
          9C0063CECE009CCEFF009CFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00050505050505
          0505050505050505050505050500000000000000000000000000050501010101
          0101010101010101000005050105030403040303030302010000050105040403
          0403040303030200010005010504040404040304030301000100010504040404
          0304040304020002020001050404040404040304030200020200010101010101
          0101010101010204020005010504040404040404040404040200050105040404
          0404040405050505020005010504040404040501010101010105050501050505
          0505010505050505050505050501010101010505050505050505050505050505
          0505050505050505050505050505050505050505050505050505}
        ContractDisable = False
        ContractGlyph.Data = {
          36050000424D3605000000000000360400002800000010000000100000000100
          0800000000000001000000000000000000000001000000010000000000008484
          8400009C9C0063CECE00F7F7F7009CCEFF009CFFFF00CEFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFF
          FF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00FFFFFF00080808080808
          0808080808080808080808080808080808080808080808080808080000000000
          0000000000000000000802030303030303030303030303030008020705060506
          0506050605050503000802070606060506050605060505030008020706060606
          0606050605060503000802070606060606050605060506030008020706060606
          0606060605060503000802070606060606060605060506030008020706060606
          0606060606060503000802070707070707070707070706030008020303030303
          0303020202020202080808020407070606020008080808080808080802020202
          02000808080808080808C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0C0}
        SectionColor = clBtnFace
        ActiveSection = asFull
        NodeType = lnGlyph
        SectionFocus = sfDash
        ScrollStyle = slsNormal
        ScrollColor = clNone
        ScrollWidth = 16
        SelectionColor = clHighlight
        SelectionTextColor = clHighlightText
      end
    end
    object TSParcelle: TTabSheet
      Caption = 'Parcelle'
      ImageIndex = 6
      object PCParcelle: TPageControlEx
        Left = 0
        Top = 0
        Width = 704
        Height = 569
        ActivePage = TSPlan
        Align = alClient
        TabHeight = 0
        TabOrder = 0
        object TSCarte: TTabSheet
          Caption = 'Carte'
          inline frmSig: TframeSig
            Left = 0
            Top = 0
            Width = 704
            Height = 549
            Align = alClient
            TabOrder = 0
            inherited Panel3: TPanel
              Width = 704
              Height = 549
              inherited dfsSplitter: TdfsSplitter
                Height = 500
              end
              inherited ToolBarGEO: TToolBar
                Width = 704
              end
              inherited GISLegend: TSVOLegend
                Height = 500
              end
              inherited Panel4: TPanel
                Width = 549
                Height = 500
                inherited dfsSplitter1: TdfsSplitter
                  Top = 401
                  Width = 549
                  RestorePos = 217
                end
                inherited GISImage: TSVOGISImage
                  Width = 549
                  Height = 401
                end
                inherited PanelSVODatagrid: TPanel
                  Top = 411
                  Width = 549
                  inherited GISDataGrid: TSVODataGrid
                    Width = 549
                  end
                end
              end
              inherited StatusBar: TStatusBar
                Top = 530
                Width = 704
              end
            end
          end
        end
        object TSPlan: TTabSheet
          Caption = 'Plan'
          ImageIndex = 1
          object PanelPlan: TPanel
            Left = 0
            Top = 0
            Width = 704
            Height = 549
            Align = alClient
            BevelOuter = bvNone
            Caption = 'PanelPlan'
            TabOrder = 0
            object dfsSplitter1: TdfsSplitter
              Left = 280
              Top = 0
              Height = 549
              Align = alLeft
              MinSize = 1
              Maximized = False
              Minimized = False
              ButtonCursor = crDefault
            end
            inline frmDrawEnginePropEdit: TfrmDrawEnginePropEdit
              Left = 0
              Top = 0
              Width = 280
              Height = 549
              Align = alLeft
              TabOrder = 0
              inherited PCProprieteDrawEngine: TPageControl
                Height = 549
                inherited TABProperty: TTabSheet
                  inherited ScrollBox1: TScrollBox
                    Height = 521
                  end
                end
                inherited TABLayer: TTabSheet
                  inherited TreeView1: TTreeView
                    Height = 494
                  end
                end
              end
            end
            inline frmDrawEngine: TfrmDrawEngine
              Left = 290
              Top = 0
              Width = 414
              Height = 549
              Align = alClient
              TabOrder = 1
              inherited SCCAD: TSCDeEditor
                Width = 414
                Height = 481
                BorderProps.Border = scdcbFlat
                Grid.Y = 40
                Indent = -1
                Layer.Width = 3000
                Layer.Height = 3000
                Rulers.ShowNumbers = False
                Rulers.Size = 10
              end
              inherited StatusBar1: TStatusBar
                Top = 530
                Width = 414
              end
              inherited ToolBar1: TToolBar
                Width = 414
              end
              inherited ToolBar3: TToolBar
                Width = 414
              end
            end
          end
        end
      end
    end
    object TSCalendrier: TTabSheet
      Caption = 'Calendrier'
      ImageIndex = 3
      object PanelCalendrier: TPanel
        Left = 223
        Top = 0
        Width = 481
        Height = 569
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object JPSplitter1: TJPSplitter
          Left = 0
          Top = 186
          Width = 481
          Height = 4
          Cursor = crVSplit
          Orientation = soHorizontal
          LeftTopControl = Calendrier
          RightBottomControl = PCCal
          LeftTopMargin = 20
          RightBottomMargin = 20
          BevelInner = bvLowered
          BevelOuter = bvNone
        end
        object Calendrier: THEYearPlanner
          Left = 0
          Top = 0
          Width = 481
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
          Top = 190
          Width = 481
          Height = 379
          ActivePage = TSDetailCal
          Align = alClient
          TabHeight = 0
          TabOrder = 2
          OnChange = PCCalChange
          object TSDetailCal: TTabSheet
            Caption = 'Description'
            object GRCalendrier: TDBControlGridVert
              Left = 0
              Top = 0
              Width = 481
              Height = 359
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
              Width = 481
              Height = 359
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
      object JPSplitter2: TJPSplitter
        Left = 219
        Top = 0
        Width = 4
        Height = 569
        Cursor = crHSplit
        Orientation = soVertical
        LeftTopControl = PanelListe
        RightBottomControl = PanelCalendrier
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
      object PanelListe: TPanel
        Left = 0
        Top = 0
        Width = 219
        Height = 569
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 2
        object GrListeCalendrier: TDBControlGrid
          Left = 0
          Top = 26
          Width = 219
          Height = 456
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MAD.SCAL
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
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
          Flat = True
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
            TabOrder = 0
            BeforeAction = NAVIGBeforeAction
          end
        end
      end
    end
    object TSMeteo: TTabSheet
      Caption = 'M'#233't'#233'o'
      ImageIndex = 4
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetBIB'
    Panels = <
      item
        Control = Gessai
        SavePosition = False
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
        Control = InfoLB
        SavePosition = False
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
        Control = Calendrier
        SavePosition = True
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
        Control = GRCalendrier
        SavePosition = False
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
        Control = PanelCalendrier
        SavePosition = True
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
        Control = GrListeCalendrier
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
        Control = NAVIG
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
        Control = GrInfoCal
        SavePosition = False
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
        Control = PCCal
        SavePosition = False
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
        Control = frmDrawEngine.ToolBar1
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
        Control = frmDrawEngine.ToolBar3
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
        Control = dfsSplitter1
        SavePosition = True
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
        Control = frmDrawEngine.SCCAD
        SavePosition = False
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
        Control = frmDrawEnginePropEdit.TABProperty
        SavePosition = True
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
        Control = frmDrawEnginePropEdit.TABLayer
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
    Top = 272
  end
  object LPAR: TCtnObjectList
    CtnMaster = IAR
    CtnDetail = PAR
    ReadWrite = True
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
    _01_IdRecord = 0
    _02_NumParcelle = 0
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
    Left = 352
    Top = 331
  end
  object DSInfoCal: TDataSource
    DataSet = setInfoCal
    Left = 384
    Top = 331
  end
end
