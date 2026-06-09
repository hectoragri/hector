inherited formGEO: TformGEO
  Left = 365
  Top = 135
  Caption = 'formGEO'
  ClientHeight = 601
  ClientWidth = 698
  OnCreate = FormCreate
  ExplicitWidth = 698
  ExplicitHeight = 601
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 698
    ExplicitWidth = 698
    inherited Wizard1: TWizard
      Width = 509
      ExplicitWidth = 509
    end
    inherited Indic: TLabel
      Width = 133
      Caption = 'G'#233'o r'#233'f'#233'rencement'
      ExplicitWidth = 133
    end
    inherited DBText1: TDBText
      DataSource = dsGEO
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 698
    Height = 575
    ActivePage = TSCoordonnees
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    object TSGoogleMap: TTabSheet
      Caption = 'Google Map'
      ImageIndex = 2
      inline frmGoogleMap: TframeGoogleMap
        Left = 0
        Top = 0
        Width = 698
        Height = 555
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 698
        ExplicitHeight = 555
        inherited WebGoogleMap: TWebBrowser
          Width = 698
          Height = 529
          ExplicitLeft = 0
          ExplicitTop = 26
          ExplicitWidth = 698
          ExplicitHeight = 555
          ControlData = {
            4C00000024480000AC3600000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
        inherited ToolBarGM: TToolBar
          Width = 698
          ExplicitWidth = 698
        end
      end
    end
    object TSCarte: TTabSheet
      Caption = 'Infos G'#233'ographiques'
      ImageIndex = 1
      inline frmSig: TframeSig
        Left = 0
        Top = 0
        Width = 698
        Height = 555
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 698
        ExplicitHeight = 555
        inherited Panel3: TPanel
          Width = 698
          Height = 555
          ExplicitWidth = 698
          ExplicitHeight = 555
          inherited dfsSplitter: TJvNetscapeSplitter
            Top = 75
            Height = 461
            ExplicitTop = 75
            ExplicitHeight = 500
          end
          inherited ToolBarGEO: TToolBar
            Width = 698
            Height = 75
            ExplicitWidth = 698
            ExplicitHeight = 75
            inherited btnImportGoogleMap: TToolButton
              OnClick = frmSigbtnImportGoogleMapClick
            end
            inherited ToolButton11: TToolButton
              Left = 7
              Wrap = True
              ExplicitLeft = 7
              ExplicitHeight = 45
            end
            inherited ToolButtonDefault: TToolButton
              Left = 7
              Top = 45
              ExplicitLeft = 7
              ExplicitTop = 45
            end
            inherited ToolButtonShapeInfo: TToolButton
              Left = 38
              Top = 45
              ExplicitLeft = 38
              ExplicitTop = 45
            end
            inherited btnDraw: TToolButton
              Left = 69
              Top = 45
              ExplicitLeft = 69
              ExplicitTop = 45
              ExplicitWidth = 46
            end
            inherited btnDelete: TToolButton
              Left = 115
              Top = 45
              ExplicitLeft = 115
              ExplicitTop = 45
            end
            inherited ToolButtonUndo: TToolButton
              Left = 146
              Top = 45
              ExplicitLeft = 146
              ExplicitTop = 45
            end
            inherited ToolButtonGrab: TToolButton
              Left = 177
              Top = 45
              ExplicitLeft = 177
              ExplicitTop = 45
            end
            inherited ToolButtonZoomIn: TToolButton
              Left = 208
              Top = 45
              ExplicitLeft = 208
              ExplicitTop = 45
            end
            inherited ToolButtonZoomOut: TToolButton
              Left = 239
              Top = 45
              ExplicitLeft = 239
              ExplicitTop = 45
            end
            inherited ToolButtonFullExtent: TToolButton
              Left = 270
              Top = 45
              ExplicitLeft = 270
              ExplicitTop = 45
            end
            inherited ToolButtonMeasure: TToolButton
              Left = 301
              Top = 45
              ExplicitLeft = 301
              ExplicitTop = 45
            end
            inherited ToolButton8: TToolButton
              Left = 332
              Top = 45
              ExplicitLeft = 332
              ExplicitTop = 45
            end
            inherited ToolButton4: TToolButton
              Left = 340
              Top = 45
              ExplicitLeft = 340
              ExplicitTop = 45
            end
            inherited ToolButtonFilter: TToolButton
              Left = 348
              Top = 45
              ExplicitLeft = 348
              ExplicitTop = 45
            end
            inherited ToolButtonStratify: TToolButton
              Left = 379
              Top = 45
              ExplicitLeft = 379
              ExplicitTop = 45
            end
            inherited ToolButtonUnion: TToolButton
              Left = 410
              Top = 45
              ExplicitLeft = 410
              ExplicitTop = 45
            end
          end
          inherited GISLegend: TSVOLegend
            Top = 75
            Height = 461
            ExplicitTop = 75
            ExplicitHeight = 461
          end
          inherited Panel4: TPanel
            Top = 75
            Width = 543
            Height = 461
            ExplicitTop = 75
            ExplicitWidth = 543
            ExplicitHeight = 461
            inherited dfsSplitter1: TJvNetscapeSplitter
              Top = 363
              Width = 543
              ExplicitTop = 401
              ExplicitWidth = 549
            end
            inherited GISImage: TSVOGISImage
              Width = 543
              Height = 363
              ExplicitWidth = 543
              ExplicitHeight = 363
            end
            inherited PanelSVODatagrid: TPanel
              Top = 372
              Width = 543
              ExplicitTop = 372
              ExplicitWidth = 543
              inherited GISDataGrid: TSVODataGrid
                Width = 543
                ExplicitWidth = 543
              end
            end
          end
          inherited StatusBar: TStatusBar
            Top = 536
            Width = 698
            ExplicitTop = 536
            ExplicitWidth = 698
          end
        end
      end
    end
    object TSCoordonnees: TTabSheet
      Caption = 'Coordonn'#233'es'
      object JPSplitter1: TJvNetscapeSplitter
        Left = 0
        Top = 164
        Width = 698
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitWidth = 391
      end
      object Panel1: TPanel
        Left = 0
        Top = 174
        Width = 698
        Height = 381
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel1'
        TabOrder = 0
        object grDEO: TDBControlGrid
          Left = 0
          Top = 18
          Width = 698
          Height = 363
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = dsDEO
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
              FieldName = 'Longitude'
              Width = 149
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Latitude'
              Width = 161
              Visible = True
            end>
        end
        object NavigDEO: TDBNavigator
          Left = 0
          Top = 0
          Width = 698
          Height = 18
          DataSource = dsDEO
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          Kind = dbnHorizontal
          TabOrder = 1
          BeforeAction = NavigDEOBeforeAction
        end
      end
      object Gr: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 698
        Height = 164
        Align = alTop
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = dsGEO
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
  end
  inherited IniManager: TIniManager
    NomSection = 'formgeo'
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
        Control = grDEO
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
        Control = NavigDEO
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
        Control = frmSig.GISImage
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
        Control = frmSig.GISLegend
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
        Control = frmSig.ToolButton4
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
        Control = frmGoogleMap.edtGMAdresse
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
        Control = frmSig.btnDelete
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
        Control = frmSig.btnDraw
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
        Control = frmSig.BtnImporterImage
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
        Control = frmSig.btnOpenGIS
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
        Control = frmSig.ToolButtonUndo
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
        Control = frmSig.ToolButtonUnion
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
      end>
  end
  object GEO: TCtnHECGEO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setGEO
    CtnList = LDEO
    ReadWrite = True
    OnAfterLoad = GEOAfterLoad
    _02_IDOBJLOC = 0
    _03_IDRECORD = 0
    _07_Altitude = 0
    _10_Zoom = 0
    PrepareDictionary = True
    Left = 208
    Top = 256
  end
  object DEO: TCtnHECDEO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDEO
    CtnParentList = LDEO
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDOBJ = 0
    _03_IDRECORD = 0
    _08_IDProjection = 0
    PrepareDictionary = True
    CtnMasterSource = GEO
    Left = 208
    Top = 288
  end
  object LDEO: TCtnObjectList
    CtnMaster = GEO
    CtnDetail = DEO
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 168
    Top = 272
  end
  object dsGEO: TDataSource
    DataSet = setGEO
    Left = 296
    Top = 256
  end
  object dsDEO: TDataSource
    DataSet = setDEO
    Left = 296
    Top = 288
  end
  object setGEO: TCtnDataSet
    CtnObject = GEO
    Active = True
    Left = 256
    Top = 256
  end
  object setDEO: TCtnDataSet
    CtnObject = DEO
    Active = True
    Left = 256
    Top = 288
  end
end
