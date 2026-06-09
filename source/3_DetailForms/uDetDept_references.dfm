inherited detDept_references: TdetDept_references
  Caption = 'Base Donn'#233'es de r'#233'f'#233'rence'
  ClientHeight = 407
  ClientWidth = 960
  OnResize = FormResize
  ExplicitWidth = 976
  ExplicitHeight = 446
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 960
    ExplicitWidth = 960
    inherited Wizard1: TWizard
      Left = 270
      Width = 690
      ExplicitLeft = 216
      ExplicitWidth = 364
    end
    inherited Indic: TLabel
      Width = 180
      Caption = 'Donn'#233'es de r'#233'f'#233'rence'
      ExplicitWidth = 180
    end
    inherited Commandes: TToolBar
      Width = 270
      ExplicitWidth = 270
      object tbAjouterUneReference: TToolButton
        Left = 189
        Top = 0
        Hint = 'Ajouter une r'#233'f'#233'rence'
        Caption = 'tbAjouterUneReference'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = tbAjouterUneReferenceClick
      end
      object tbExporterGrille: TToolButton
        Left = 216
        Top = 0
        Hint = 'Exporter le contenu de la grille'
        Caption = 'Exporter la grille'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = tbExporterGrilleClick
      end
      object btnExportSHP: TToolButton
        Left = 243
        Top = 0
        Hint = 
          'Exporter la localisation des essais dans une couche SIG (Shape f' +
          'ile)'
        Caption = 'Exporter couche SIG (Shape file)'
        ImageIndex = 45
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 960
    Height = 381
    ActivePage = TSInfos
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    object TSDescription: TTabSheet
      Caption = 'Description'
      object grCommune: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 960
        Height = 361
        Align = alClient
        BorderStyle = bsNone
        ColumnProportion = 50
        DataSource = MadDepartements.dsDept
        DefaultDrawing = False
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
    object TSInfos: TTabSheet
      Caption = 'Infos'
      ImageIndex = 2
      object spldeptDetail: TJvNetscapeSplitter
        Left = 0
        Top = 231
        Width = 960
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitTop = 227
        ExplicitWidth = 85
      end
      object grInfos: TDBControlGrid
        Left = 0
        Top = 92
        Width = 960
        Height = 139
        Cursor = crHandPoint
        Align = alTop
        DataSource = MadDepartements.dsDept_ref
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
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
        BevelInner = bvNone
        BevelOuter = bvNone
        AutoSizeColumns = True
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
        OnCloseUp = grInfosCloseUp
        EnterMovekey = True
      end
      object dbnvgrDBNavigDept: TDBNavigator
        Left = 0
        Top = 67
        Width = 960
        Height = 25
        DataSource = MadDepartements.dsDept_ref
        VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast]
        Align = alTop
        Flat = True
        Kind = dbnHorizontal
        TabOrder = 1
        BeforeAction = dbnvgrDBNavigDeptBeforeAction
      end
      object pnFiltrage: TPanel
        Left = 0
        Top = 0
        Width = 960
        Height = 67
        Align = alTop
        BevelOuter = bvNone
        Color = clMedGray
        ParentBackground = False
        TabOrder = 2
        object lbChoixOptions: TLabel
          Left = 0
          Top = 4
          Width = 101
          Height = 13
          Caption = 'Choix des options'
        end
        object lbChoixAnnees: TLabel
          Left = 268
          Top = 3
          Width = 101
          Height = 13
          Caption = 'Choix des ann'#233'es'
        end
        object lbChoixTypesZones: TLabel
          Left = 375
          Top = 3
          Width = 145
          Height = 13
          Caption = 'Choix des types de zones'
        end
        object lbChoixZones: TLabel
          Left = 582
          Top = 3
          Width = 93
          Height = 13
          Caption = 'Choix des zones'
        end
        object lbChoixSource: TLabel
          Left = 839
          Top = 3
          Width = 98
          Height = 13
          Caption = 'Choix des source'
        end
        object cbChoixOptions: TJvCheckedComboBox
          Left = 0
          Top = 18
          Width = 250
          Height = 21
          CapSelectAll = '&Select all'
          CapDeSelectAll = '&Deselect all'
          CapInvertAll = '&Invert all'
          DropDownLines = 10
          TabOrder = 0
          OnChange = cbChoixOptionsChange
        end
        object cbChoixAnnees: TJvCheckedComboBox
          Left = 268
          Top = 18
          Width = 100
          Height = 21
          CapSelectAll = '&Select all'
          CapDeSelectAll = '&Deselect all'
          CapInvertAll = '&Invert all'
          DropDownLines = 10
          TabOrder = 1
          OnChange = cbChoixOptionsChange
        end
        object cbChoixTypesZones: TJvCheckedComboBox
          Left = 375
          Top = 18
          Width = 243
          Height = 21
          CapSelectAll = '&Select all'
          CapDeSelectAll = '&Deselect all'
          CapInvertAll = '&Invert all'
          DropDownLines = 10
          TabOrder = 2
          OnChange = cbChoixOptionsChange
        end
        object cbChoixZones: TJvCheckedComboBox
          Left = 590
          Top = 18
          Width = 243
          Height = 21
          CapSelectAll = '&Select all'
          CapDeSelectAll = '&Deselect all'
          CapInvertAll = '&Invert all'
          DropDownLines = 10
          TabOrder = 3
          OnChange = cbChoixOptionsChange
        end
        object cbChoixSource: TJvCheckedComboBox
          Left = 839
          Top = 18
          Width = 226
          Height = 21
          CapSelectAll = '&Select all'
          CapDeSelectAll = '&Deselect all'
          CapInvertAll = '&Invert all'
          DropDownLines = 10
          TabOrder = 4
          OnChange = cbChoixOptionsChange
        end
        object btnInitFiltre: TButton
          Left = 1
          Top = 40
          Width = 135
          Height = 25
          Caption = 'Initialiser les filtres'
          TabOrder = 5
          OnClick = btnInitFiltreClick
        end
      end
      object Panel1: TPanel
        Left = 0
        Top = 241
        Width = 960
        Height = 120
        Align = alClient
        Caption = 'Panel1'
        TabOrder = 3
        object grDept_ref: TDBControlGridVert
          Left = 1
          Top = 1
          Width = 958
          Height = 118
          Align = alClient
          BorderStyle = bsNone
          ColumnProportion = 50
          DataSource = MadDepartements.dsDept_ref
          DefaultDrawing = False
          Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
    object TSGoogleMap: TTabSheet
      Caption = 'Google Map'
      ImageIndex = 1
      inline frmGoogleMap: TframeGoogleMap
        Left = 0
        Top = 0
        Width = 960
        Height = 361
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 960
        ExplicitHeight = 361
        inherited WebGoogleMap: TWebBrowser
          Width = 960
          Height = 335
          ExplicitWidth = 404
          ExplicitHeight = 286
          ControlData = {
            4C00000038630000A02200000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
        inherited ToolBarGM: TToolBar
          Width = 960
          ExplicitWidth = 960
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grCommune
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
        Control = frmGoogleMap.ToolBarGM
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
      end
      item
        Control = grInfos
        SavePosition = True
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
        Control = dbnvgrDBNavigDept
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
        Control = tbAjouterUneReference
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
        Control = pnFiltrage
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
        Control = grDept_ref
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
        Control = spldeptDetail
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
  end
end
