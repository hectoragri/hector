inherited detTPR: TdetTPR
  Left = 418
  Top = 180
  Caption = 'detTPR'
  ClientHeight = 518
  ClientWidth = 537
  OldCreateOrder = True
  ExplicitWidth = 553
  ExplicitHeight = 557
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 537
    ExplicitWidth = 537
    inherited Wizard1: TWizard
      Left = 216
      Width = 321
      ExplicitLeft = 216
      ExplicitWidth = 329
    end
    inherited Indic: TLabel
      Width = 58
      Caption = 'Produit'
      ExplicitWidth = 58
    end
    inherited DBText1: TDBText
      Width = 6
      DataField = 'IDENTOBJ'
      DataSource = MADTPR.STPR
      ExplicitWidth = 6
    end
    inherited Commandes: TToolBar
      Width = 216
      ExplicitWidth = 216
      object btnPrint: TToolButton
        Left = 189
        Top = 0
        Hint = 'Imprimer des '#233'tiquettes'
        Caption = 'btnPrint'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = btnPrintClick
      end
    end
  end
  object PCTPR: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 537
    Height = 492
    ActivePage = TSTPR
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    object TSTPR: TTabSheet
      Caption = 'Description'
      object pnDetailTPR: TPanel
        Left = 0
        Top = 0
        Width = 537
        Height = 472
        Align = alClient
        Caption = 'pnDetailTPR'
        TabOrder = 0
        object JvNetscapeSplitter1: TJvNetscapeSplitter
          Left = 1
          Top = 220
          Width = 535
          Height = 9
          Cursor = crVSplit
          Align = alTop
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 0
          ExplicitTop = 245
          ExplicitWidth = 537
        end
        object GR: TDBControlGridVert
          Left = 1
          Top = 1
          Width = 535
          Height = 219
          Align = alTop
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = MADTPR.STPR
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 1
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
              FieldName = 'NOM'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'NOMPROVISOIRE'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDTYPEPRODUIT'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'LibelleReduit'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'NODOSSIERITB'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'DESCRIPTION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDUTILISATION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'DOSE'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'IDUNITEUSAGE'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'ANNEEHOMOLOGATION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'REHOMOLOGATION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'ARREtCOMMERCIALISATION'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'ARREtUtilisation'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'APV'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IdClassement'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'IDFABRICANT'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDDISTRIBUTEUR'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDFORMULATION'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDUSAGEBETTERAVE'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDPRODUITReference'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'Internet'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'Betsy'
              Title.Caption = 'Utilisable dans Betsy'
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'VisibleDictionnaire'
              Visible = True
              ScrollBars = ssVertical
            end>
        end
        object PCProduit: TPageControlEx
          Left = 1
          Top = 229
          Width = 535
          Height = 242
          ActivePage = TSMatieresActives
          Align = alClient
          TabHeight = 0
          TabOrder = 0
          OnChange = PCProduitChange
          object TSMatieresActives: TTabSheet
            Caption = 'Mati'#232'res actives'
            object NAVIG: TDBNavigator
              Left = 0
              Top = 0
              Width = 535
              Height = 18
              DataSource = MADTPR.SMAC
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
              Align = alTop
              Flat = True
              Kind = dbnHorizontal
              TabOrder = 0
              BeforeAction = NAVIGBeforeAction
            end
            object GR1: TDBControlGrid
              Left = 0
              Top = 18
              Width = 535
              Height = 204
              Cursor = crHandPoint
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              DataSource = MADTPR.SMAC
              DefaultDrawing = False
              DrawingStyle = gdsGradient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
              ParentFont = False
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = [fsBold]
              ClearSelection = False
              MultiSelect = True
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
            end
          end
          object TSUsages: TTabSheet
            Caption = 'Usages'
            ImageIndex = 1
            object GR2: TDBControlGrid
              Left = 0
              Top = 18
              Width = 535
              Height = 204
              Cursor = crHandPoint
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              DataSource = MADTPR.sUSA
              DefaultDrawing = False
              DrawingStyle = gdsGradient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
                  FieldName = 'IDCULTURE'
                  Width = 199
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'IDTYPEENNEMI'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'IDENNEMI'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'IDSTADE'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'DOSE'
                  Visible = True
                end
                item
                  Expanded = False
                  FieldName = 'IDUNITE'
                  Visible = True
                end>
            end
            object NAVIG2: TDBNavigator
              Left = 0
              Top = 0
              Width = 535
              Height = 18
              DataSource = MADTPR.sUSA
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
              Align = alTop
              Flat = True
              Kind = dbnHorizontal
              TabOrder = 1
              BeforeAction = NAVIG2BeforeAction
            end
          end
          object tsEphy2: TTabSheet
            Caption = 'E-phy2 Anses'
            ImageIndex = 5
            object wbEphy2: TWebBrowser
              Left = 0
              Top = 0
              Width = 535
              Height = 222
              TabStop = False
              Align = alClient
              TabOrder = 0
              ExplicitWidth = 537
              ExplicitHeight = 244
              ControlData = {
                4C0000004B370000F21600000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126200000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
          end
          object TSEPhy: TTabSheet
            Caption = 'E-Phy'
            ImageIndex = 2
            object WebEphy: TWebBrowser
              Left = 0
              Top = 0
              Width = 535
              Height = 222
              TabStop = False
              Align = alClient
              TabOrder = 0
              ExplicitWidth = 537
              ExplicitHeight = 244
              ControlData = {
                4C0000004B370000F21600000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126200000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
          end
          object TSPrixVente: TTabSheet
            Caption = 'Prix de vente'
            ImageIndex = 3
            object NavigPrix: TDBNavigator
              Left = 0
              Top = 0
              Width = 535
              Height = 18
              DataSource = MADTPR.sVen_tpr
              VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
              Align = alTop
              Flat = True
              Kind = dbnHorizontal
              TabOrder = 0
              BeforeAction = NavigPrixBeforeAction
            end
            object GrPrix: TDBControlGrid
              Left = 0
              Top = 18
              Width = 535
              Height = 204
              Cursor = crHandPoint
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              DataSource = MADTPR.sVen_tpr
              DefaultDrawing = False
              DrawingStyle = gdsGradient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clBlack
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
              ParentFont = False
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = [fsBold]
              ClearSelection = False
              MultiSelect = True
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
            end
          end
          object TabSheet1: TTabSheet
            Caption = 'TabSheet1'
            ImageIndex = 4
            TabVisible = False
          end
        end
      end
    end
    object TSFichiers: TTabSheet
      Caption = 'Fichiers'
      ImageIndex = 1
      inline Fichiers: TframeFileView
        Left = 0
        Top = 0
        Width = 537
        Height = 472
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 537
        ExplicitHeight = 472
        inherited Bord: TPanel
          Width = 537
          ExplicitWidth = 537
        end
        inherited tbAffichage: TToolBar
          Width = 537
          ExplicitWidth = 537
        end
        inherited ListView: TListView
          Width = 537
          Height = 419
          ExplicitWidth = 537
          ExplicitHeight = 419
        end
        inherited ToolbarImages: TImageList
          Bitmap = {
            494C010107001400940015001500FFFFFFFF0510FFFFFFFFFFFFFFFF424D7600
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
          Target = Fichiers
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'detTPR'
    Panels = <
      item
        Control = GR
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
        Control = WebEphy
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
        Control = GR1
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
        Control = GR2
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
        Control = NAVIG2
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
        Control = btnColler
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
        Control = btnCouper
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
        Control = PCProduit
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
        Control = NavigPrix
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
        Control = GrPrix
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
        Control = PCTPR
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
        Control = PCProduit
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
        Control = Fichiers.ListView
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
        Control = Fichiers.Bord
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
