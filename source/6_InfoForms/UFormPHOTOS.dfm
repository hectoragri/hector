inherited formPHOTOS: TformPHOTOS
  Left = 416
  Top = 130
  Caption = 'formPHOTOS'
  ClientHeight = 486
  ClientWidth = 520
  OnCreate = FormCreate
  ExplicitWidth = 520
  ExplicitHeight = 486
  PixelsPerInch = 96
  TextHeight = 13
  object dfsSplitter1: TJvNetscapeSplitter [0]
    Left = 0
    Top = 97
    Width = 520
    Height = 9
    Cursor = crVSplit
    Align = alTop
    MinSize = 1
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
  end
  inherited Bord: TPanel
    Width = 520
    ExplicitWidth = 520
    inherited Wizard1: TWizard
      Width = 331
      ExplicitWidth = 331
    end
  end
  object PanelGR: TPanel [2]
    Left = 0
    Top = 26
    Width = 520
    Height = 71
    Align = alTop
    Caption = 'PanelGR'
    TabOrder = 1
    object Gr: TDBControlGridVert
      Left = 1
      Top = 1
      Width = 518
      Height = 69
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      ColumnProportion = 50
      DataSource = dsINFO_PHOTO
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
      AutoCreateControls = True
      UseHistoryCombobox = True
      ColorReadOnly = clWindow
      OnCloseUp = GrCloseUp
    end
  end
  object PanelPlanche: TPanel [3]
    Left = 0
    Top = 106
    Width = 520
    Height = 380
    Align = alClient
    Caption = 'PanelPlanche'
    TabOrder = 2
  end
  inherited IniManager: TIniManager
    NomSection = 'formPHOTOS'
    Panels = <
      item
        Control = PanelGR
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
        Control = Gr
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
        AutoEnabled = True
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
        AutoEnabled = True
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
        AutoEnabled = True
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
        AutoEnabled = True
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
        AutoEnabled = True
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
      end
      item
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
        AutoColor = True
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
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Top = 168
  end
  object MPHO_: TMasterCtnHECPHO50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterFields = 'IDENTOBJ;IdObjLoc;'
    ReadWrite = True
    _01_IDOBJLOC = 0
    Left = 48
    Top = 306
  end
  object ParamPHO: TCtnParamHECPHO50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDOBJ = 0
    _06_IDRecord = 0
    PrepareDictionary = True
    CtnMasterSource = MPHO_
    CtnMasterFields = 'IDENTOBJ;IDOBJLOC;'
    Left = 48
    Top = 336
  end
  object setParamPHO: TCtnDataSet
    CtnObject = ParamPHO
    Left = 80
    Top = 336
  end
  object SParamPHO_: TDataSource
    DataSet = setParamPHO
    Left = 112
    Top = 336
  end
  object INFO_PHOTO: TCtnHEC_INFO_PHOTO
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setINFO_PHOTO
    ReadWrite = True
    _02_IDOBJLOC = 0
    _03_IDRECORD = 0
    _10_Idauteur = 0
    PrepareDictionary = True
    Left = 24
    Top = 120
  end
  object dsINFO_PHOTO: TDataSource
    DataSet = setINFO_PHOTO
    Left = 56
    Top = 176
  end
  object setINFO_PHOTO: TCtnDataSet
    CtnObject = INFO_PHOTO
    Active = True
    Left = 104
    Top = 120
  end
  object CustCtnHECPHO_metadata1: TCustCtnHECPHO_metadata
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDOBJ = 0
    _03_IDRECORD = 0
    _07_HAUTEUR = 0
    _08_LARGEUR = 0
    _10_Scale = 0
    _13_Publication = False
    _14_IdAuteur = 0
    _15_TailleImage = 0
    _17_Autorisation = False
    _18_Font.Charset = DEFAULT_CHARSET
    _18_Font.Color = clWindowText
    _18_Font.Height = -11
    _18_Font.Name = 'Tahoma'
    _18_Font.Style = []
    _19_PosX = 0
    _20_PosY = 0
    _21_EchellePixels = 0
    _22_Echellemm = 0
    _23_Signature = ' '
    _26_IndexertagPublic = False
    _27_IndexertagKeywords = False
    _28_IndexerTitle = False
    _29_IndexerAuteur = False
    _30_IndexerDossier = False
    _35_Resampling = 0
    _36_FondVignette = clBlack
    _38_IdOrdre = 0
    _39_DPI = 0
    Left = 176
    Top = 336
  end
end
