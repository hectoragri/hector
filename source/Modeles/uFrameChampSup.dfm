object frameChampSup: TframeChampSup
  Left = 0
  Top = 0
  Width = 505
  Height = 261
  TabOrder = 0
  object gr: TDBControlGridVert
    Left = 229
    Top = 0
    Width = 276
    Height = 261
    Align = alClient
    BorderStyle = bsNone
    ColumnProportion = 50
    DataSource = ds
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
    TitleFont.Style = []
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
  end
  object lbDescField: TListBox
    Left = 0
    Top = 0
    Width = 225
    Height = 261
    Align = alLeft
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    ItemHeight = 13
    TabOrder = 1
    OnClick = lbDescFieldClick
  end
  object JPSplitter1: TJPSplitter
    Left = 225
    Top = 0
    Width = 4
    Height = 261
    Cursor = crHSplit
    Orientation = soVertical
    LeftTopControl = lbDescField
    RightBottomControl = gr
    LeftTopMargin = 20
    RightBottomMargin = 20
    BevelOuter = bvNone
  end
  object DBFieldDesc: TDBCtnFieldDesc
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _02_IdObj = 0
    _03_IdRecord = 0
    _05_FieldType = 0
    _06_FieldOrder = 0
    _07_FieldVisible = False
    _09_FieldDisplayWidth = 0
    _10_FieldSize = 0
    _11_FieldreadOnly = False
    _12_FieldRequired = False
    _13_FieldDictionary = 0
    _16_FieldAlignment = 0
    _17_FieldIndexed = False
    Left = 192
    Top = 64
  end
  object setDBFieldDesc: TCtnDataSet
    CtnObject = DBFieldDesc
    Active = True
    Left = 168
    Top = 104
  end
  object ds: TDataSource
    DataSet = setDBFieldDesc
    Left = 216
    Top = 104
  end
end
