inherited FormSuiviIPM: TFormSuiviIPM
  Caption = 'Suivi IPM'
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Wizard1: TWizard
      ExplicitWidth = 223
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 420
    Height = 370
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    object NAVIG: TDBNavigator
      Left = 0
      Top = 0
      Width = 420
      Height = 18
      DataSource = sIPM
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Flat = True
      Kind = dbnHorizontal
      TabOrder = 0
      BeforeAction = NAVIGBeforeAction
    end
    object Gr2: TDBControlGrid
      Left = 0
      Top = 18
      Width = 420
      Height = 352
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      DataSource = sIPM
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
      ParentFont = False
      ReadOnly = True
      TabOrder = 1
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
          FieldName = 'DateRealisation'
          Width = 129
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IdEnnemi'
          Width = 134
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Infestation'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'IdUnite'
          Width = 95
          Visible = True
        end>
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'FormSuiviIPM'
    Panels = <
      item
        Control = Gr2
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
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 184
    Top = 248
  end
  object DIPM: TCtnhecIpm50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setIPM
    CtnParentList = LIPM
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdTraitement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _07_IdTypeEnnemi = 0
    _08_IdEnnemi = 0
    _09_IdStade = 0
    _11_IdUnite = 0
    PrepareDictionary = True
    CtnMasterSource = IPM
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj:IdTraitement;'
    Left = 48
    Top = 154
  end
  object IPM: TMasterCtnhecipm50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = LIPM
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    Left = 48
    Top = 106
  end
  object LIPM: TCtnObjectList
    CtnMaster = IPM
    CtnDetail = DIPM
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 8
    Top = 130
  end
  object sIPM: TDataSource
    DataSet = setIPM
    Left = 184
    Top = 154
  end
  object setIPM: TCtnDataSet
    CtnObject = DIPM
    Active = True
    AfterInsert = setIPMAfterInsert
    Left = 96
    Top = 154
  end
end
