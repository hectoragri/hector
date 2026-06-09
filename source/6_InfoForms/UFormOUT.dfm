inherited formOutils: TformOutils
  Caption = 'formOutils'
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 420
    Height = 371
    Align = alClient
    BevelOuter = bvNone
    Caption = 'pnOutils'
    TabOrder = 1
    ExplicitLeft = 48
    ExplicitTop = 80
    ExplicitWidth = 185
    ExplicitHeight = 41
    object JvNetscapeSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 177
      Width = 420
      Height = 10
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitWidth = 194
    end
    object grOUT: TDBControlGrid
      Left = 0
      Top = 0
      Width = 420
      Height = 177
      Cursor = crHandPoint
      Align = alTop
      DataSource = sOUT
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
    object GRDut: TDBControlGrid
      Left = 0
      Top = 187
      Width = 420
      Height = 184
      Cursor = crHandPoint
      Align = alClient
      DataSource = sDUT
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
      TabOrder = 1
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
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grOUT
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
        Control = GRDut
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
        Control = JvNetscapeSplitter1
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
      end>
    Left = 248
    Top = 96
  end
  object MOUT: TMasterCtnHECOUT50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LOUT
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 72
    Top = 144
  end
  object OUT: TCtnHECOUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setOUT
    CtnParentList = LOUT
    CtnList = LDUT
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _05_IdTypeOutil = 0
    _06_IdMarque = 0
    _07_IdModele = 0
    _09_Internet = False
    _20_IdTypeModele = 0
    PrepareDictionary = True
    CtnMasterSource = MOUT
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 80
    Top = 216
  end
  object DUT: TCtnHECDUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setDUT
    CtnParentList = LDUT
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdMachine = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOptionMachine = 0
    _06_IdOption = 0
    _08_Valide = False
    _09_IdUniteValeur = 0
    _10_IdUniteValeur = 0
    _11_IdTypeValeur = 0
    _14_Valeur_Boolean = False
    PrepareDictionary = True
    CtnMasterSource = OUT
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj;'
    Left = 80
    Top = 280
  end
  object setDUT: TCtnDataSet
    CtnObject = DUT
    Active = True
    Left = 160
    Top = 280
  end
  object LOUT: TCtnObjectList
    CtnMaster = MOUT
    CtnDetail = OUT
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 24
    Top = 184
  end
  object LDUT: TCtnObjectList
    CtnMaster = OUT
    CtnDetail = DUT
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 40
    Top = 248
  end
  object setOUT: TCtnDataSet
    CtnObject = OUT
    Active = True
    Left = 160
    Top = 216
  end
  object sOUT: TDataSource
    DataSet = setOUT
    Left = 216
    Top = 216
  end
  object sDUT: TDataSource
    DataSet = setDUT
    Left = 224
    Top = 280
  end
end
