inherited ExpertLOTS: TExpertLOTS
  Left = 279
  Top = 196
  Caption = 'Expert cr'#233'ation d'#39'un Lot'
  OldCreateOrder = True
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Caption = 'Description du lot'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object DBControlGridVert1: TDBControlGridVert
            Left = 0
            Top = 41
            Width = 818
            Height = 434
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SLOT
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            Columns = <
              item
                Expanded = False
                FieldName = 'ANNEE'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'DATEPRELEVEMENT'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'NumeroLot'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'DELEGATION'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'LIEU'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdEnrobeur'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdProcedeEnrobage'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdProcedeActivation'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdCouleur'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'CalibreMini'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'CalibreMaxi'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'Sphericite'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'QUANTITE'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'REPRESENTATIVITE'
                Visible = True
                ScrollBars = ssVertical
              end>
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'TabSheet2'
          ImageIndex = 1
          TabVisible = False
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 818
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Produits utilis'#233's'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 0
          end
          object Panel4: TPanel
            Left = 2
            Top = 49
            Width = 523
            Height = 270
            Align = alCustom
            Caption = 'Panel4'
            TabOrder = 1
            object ToolBar2: TToolBar
              Left = 1
              Top = 1
              Width = 521
              Height = 21
              AutoSize = True
              ButtonHeight = 21
              ButtonWidth = 105
              EdgeInner = esNone
              EdgeOuter = esNone
              ShowCaptions = True
              TabOrder = 0
              Transparent = True
              object ToolButton4: TToolButton
                Left = 0
                Top = 0
                AutoSize = True
                Caption = 'Choix d'#39'un traitement'
                DropdownMenu = MAP.Traitements
                ImageIndex = 0
                OnMouseDown = ToolButton4MouseDown
              end
              object NAVIG: TDBNavigator
                Left = 109
                Top = 0
                Width = 66
                Height = 21
                DataSource = SPRO
                VisibleButtons = [nbInsert, nbDelete]
                Align = alCustom
                Flat = True
                Kind = dbnHorizontal
                TabOrder = 0
                BeforeAction = NAVIGBeforeAction
              end
            end
            object gr2: TDBControlGrid
              Left = 1
              Top = 22
              Width = 521
              Height = 247
              Cursor = crHandPoint
              Align = alClient
              Color = clWhite
              DataSource = SPRO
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
              TitleFont.Style = []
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
              OnCloseUp = gr2CloseUp
              EnterMovekey = True
            end
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = DBControlGridVert1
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
        Control = gr2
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
  end
  object LOT: TCtnHECLOT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _06_DELEGATION = 0
    _07_NOTICKET = 0
    PrepareDictionary = True
    Left = 32
    Top = 1
  end
  object setLOT: TCtnDataSet
    CtnObject = LOT
    Active = True
    Left = 32
    Top = 47
  end
  object SLOT: TDataSource
    DataSet = setLOT
    Left = 32
    Top = 93
  end
  object SEM: TCtnHECSEM50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LPRO
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _06_IdEchantillon = 0
    _11_IdTypeEnrobage = 0
    _12_IdProcedeEnrobage = 0
    _13_IdEnrobeur = 0
    _14_IdProcedeActivation = 0
    _15_IdCouleur = 0
    PrepareDictionary = True
    CtnMasterSource = LOT
    CtnMasterFields = 'IDENTOBJ;IDOBJ:IdObjLoc;'
    Left = 32
    Top = 139
  end
  object PRO: TCtnHECPRO50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setPRO
    CtnParentList = LPRO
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
    CtnMasterSource = SEM
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj:IdTraitement;'
    Left = 64
    Top = 190
  end
  object LPRO: TCtnObjectList
    CtnMaster = SEM
    CtnDetail = PRO
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 64
    Top = 137
  end
  object setPRO: TCtnDataSet
    CtnObject = PRO
    Active = True
    Left = 64
    Top = 236
  end
  object SPRO: TDataSource
    DataSet = setPRO
    Left = 64
    Top = 289
  end
end
