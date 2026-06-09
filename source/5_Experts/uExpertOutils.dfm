inherited ExpertOutils: TExpertOutils
  Caption = 'Assistant cr'#233'ation d'#39'une machine'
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
            Caption = 'Cr'#233'ation d'#39'une machine'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object grOUT: TDBControlGridVert
            Left = 133
            Top = 80
            Width = 523
            Height = 249
            BorderStyle = bsNone
            ColumnProportion = 50
            DataSource = sOUT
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
            OnCloseUp = grOUTCloseUp
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grOUT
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
  end
  object setOUT: TCtnDataSet
    CtnObject = OUTIL
    Active = True
    Left = 240
    Top = 56
  end
  object sOUT: TDataSource
    DataSet = setOUT
    Left = 280
    Top = 56
  end
  object OUTIL: TCtnHECOUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setOUT
    CtnList = LOUT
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
    Left = 64
    Top = 40
  end
  object DUT: TCtnHECDUT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setDUT
    CtnParentList = LOUT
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
    CtnMasterSource = OUTIL
    CtnMasterFields = 'IdentObj;IdObjLoc;IdObj;'
    Left = 64
    Top = 96
  end
  object LOUT: TCtnObjectList
    CtnMaster = OUTIL
    CtnDetail = DUT
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 24
    Top = 72
  end
  object setDUT: TCtnDataSet
    CtnObject = DUT
    Active = True
    Left = 240
    Top = 112
  end
  object sDUT: TDataSource
    DataSet = setDUT
    Left = 280
    Top = 112
  end
end
