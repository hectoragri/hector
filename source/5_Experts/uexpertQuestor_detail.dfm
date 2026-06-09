inherited expertQuestor_detail: TexpertQuestor_detail
  Caption = 'Assistant d'#39'ajout de module d'#39'enqu'#234'te'
  ExplicitWidth = 637
  ExplicitHeight = 393
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          object SpeedButton1: TSpeedButton [0]
            Left = 215
            Top = 68
            Width = 23
            Height = 22
            Caption = '=>'
            OnClick = SpeedButton1Click
          end
          object SpeedButton2: TSpeedButton [1]
            Left = 215
            Top = 92
            Width = 23
            Height = 22
            Caption = '<='
            OnClick = SpeedButton2Click
          end
          object SpeedButton5: TSpeedButton [2]
            Left = 215
            Top = 132
            Width = 23
            Height = 22
            Caption = '>>'
            OnClick = SpeedButton5Click
          end
          object SpeedButton6: TSpeedButton [3]
            Left = 215
            Top = 156
            Width = 23
            Height = 22
            Caption = '<<'
            OnClick = SpeedButton6Click
          end
          object grDestination: TDBControlGrid
            Left = 244
            Top = 47
            Width = 276
            Height = 170
            Cursor = crHandPoint
            DataSource = DSDQuestor
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
                FieldName = 'IdInformation'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdProprietaire'
                Visible = True
              end>
          end
          object grSource: TDBControlGrid
            Left = 3
            Top = 47
            Width = 206
            Height = 257
            Cursor = crHandPoint
            DataSource = dmQuestor.sDLOC_Classe
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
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
            Columns = <
              item
                Expanded = False
                FieldName = 'IdObjLoc'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'TableName'
                Visible = True
              end>
          end
          object DBControlGridVert1: TDBControlGridVert
            Left = 244
            Top = 223
            Width = 276
            Height = 82
            ColumnProportion = 50
            DataSource = DSDQuestor
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 3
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
                FieldName = 'Description'
                Lines = 3
                Visible = True
                ScrollBars = ssVertical
              end>
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grDestination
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
        Control = grSource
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
      end>
    Left = 232
    Top = 110
  end
  object MQuestor: TCtnQuestor_Master
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setMQuestor
    CtnList = LQuestor
    ReadWrite = True
    _01_IdRecord = 0
    _05_IdAuteur = 0
    _10_IdTypeAcces = 0
    _20_IdUsage = 0
    PrepareDictionary = True
    Left = 440
    Top = 120
  end
  object DQuestor: TCtnQuestor_Detail
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDQuestor
    CtnParentList = LQuestor
    ReadWrite = True
    _01_IdObj = 0
    _01_IdRecord = 0
    _05_IdInformation = 0
    _06_IdProprietaire = 0
    _12_IdObjLocParentNode = 0
    _14_IdObjLocParentList = 0
    _18_AutoCreateCtnLink = False
    _20_AutoCreateCtnNode = False
    _26_Active = False
    _28_Visible = False
    _30_MergeToMaster = False
    _32_MergeToCtnMaster = 0
    PrepareDictionary = True
    CtnMasterSource = MQuestor
    CtnMasterFields = 'IdentObj;'
    Left = 440
    Top = 184
  end
  object LQuestor: TCtnObjectList
    CtnMaster = MQuestor
    CtnDetail = DQuestor
    ReadWrite = True
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 388
    Top = 154
  end
  object setMQuestor: TCtnDataSet
    CtnObject = MQuestor
    Active = True
    Left = 500
    Top = 120
  end
  object setDQuestor: TCtnDataSet
    CtnObject = DQuestor
    Active = True
    Left = 500
    Top = 184
  end
  object DSMQuestor: TDataSource
    DataSet = setMQuestor
    Left = 568
    Top = 120
  end
  object DSDQuestor: TDataSource
    DataSet = setDQuestor
    Left = 568
    Top = 184
  end
end
