inherited formRecolte: TformRecolte
  Caption = 'formRecolte'
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Wizard1: TWizard
      ExplicitWidth = 223
    end
  end
  object PanelREC: TPanel [1]
    Left = 0
    Top = 26
    Width = 420
    Height = 370
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 1
    object SplitterRec: TJvNetscapeSplitter
      Left = 0
      Top = 120
      Width = 420
      Height = 10
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitWidth = 212
    end
    object grRec: TDBControlGridVert
      Left = 0
      Top = 0
      Width = 420
      Height = 120
      Align = alTop
      BorderStyle = bsNone
      ColumnProportion = 50
      DataSource = SREC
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
      Columns = <
        item
          Expanded = False
          FieldName = 'DateRecolte'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'IdTypeChantier'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'IdChantierModeArrachage'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'RdtRacine'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'RdtA16'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'TareTerre'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'TareCollet'
          Visible = True
          ScrollBars = ssVertical
        end
        item
          Expanded = False
          FieldName = 'RichesseSucre'
          Visible = True
          ScrollBars = ssVertical
        end>
    end
    object PanelDREC: TPanel
      Left = 0
      Top = 130
      Width = 420
      Height = 240
      Align = alClient
      TabOrder = 1
      object grDRec: TDBControlGrid
        Left = 1
        Top = 31
        Width = 418
        Height = 208
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        DataSource = SDREC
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
        EnterMovekey = True
      end
      object Panel2: TPanel
        Left = 1
        Top = 1
        Width = 418
        Height = 30
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Liste des op'#233'rations effectu'#233's'
        Color = 8454016
        TabOrder = 1
        object ToolBar1: TToolBar
          Left = 0
          Top = 0
          Width = 27
          Height = 30
          Align = alLeft
          AutoSize = True
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'ToolBar1'
          Images = MAP.BrIMG
          TabOrder = 0
          Transparent = True
          object btnAssistantRec: TToolButton
            Left = 0
            Top = 0
            Hint = 'Pr'#233'parer les lignes pour un choix de plusieurs informations'
            Caption = 'btnAssistantRec'
            ImageIndex = 3
            OnClick = btnAssistantRecClick
          end
        end
        object dbnvgrNAVIG: TDBNavigator
          Left = 27
          Top = 0
          Width = 228
          Height = 30
          DataSource = SDREC
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alLeft
          Flat = True
          Kind = dbnHorizontal
          ConfirmDelete = False
          TabOrder = 1
          ExplicitLeft = 54
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'FormRec'
    Panels = <
      item
        Control = grDRec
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
        Control = grRec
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
        Control = Panel2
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
    Left = 336
    Top = 296
  end
  object REC: TCtnHECRecolte
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetREC
    CtnList = LRec
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdRecord = 0
    _04_IdTypeChantier = 0
    _05_IdChantierModeArrachage = 0
    PrepareDictionary = True
    Left = 88
    Top = 232
  end
  object DREC: TCtnHECRecolte_detail
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetDREC
    CtnParentList = LRec
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdTypeMaterielRecolte = 0
    _05_IdMaterielRecolte = 0
    PrepareDictionary = True
    CtnMasterSource = REC
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 88
    Top = 304
  end
  object LRec: TCtnObjectList
    CtnMaster = REC
    CtnDetail = DREC
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 56
    Top = 272
  end
  object SetREC: TCtnDataSet
    CtnObject = REC
    Active = True
    Left = 132
    Top = 232
  end
  object SREC: TDataSource
    DataSet = SetREC
    Left = 177
    Top = 232
  end
  object SetDREC: TCtnDataSet
    CtnObject = DREC
    Active = True
    Left = 132
    Top = 305
  end
  object SDREC: TDataSource
    DataSet = SetDREC
    Left = 177
    Top = 306
  end
end
