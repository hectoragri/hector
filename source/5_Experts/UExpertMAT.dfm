inherited ExpertMAT: TExpertMAT
  Caption = 'Assistant de cr'#233'ation de mati'#232're active'
  OldCreateOrder = True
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
          inherited Haut0: TPanel
            Caption = 'Cr'#233'ation d'#39'une nouvelle mati'#232're active'
          end
          object GR: TDBControlGridVert
            Left = 32
            Top = 56
            Width = 449
            Height = 209
            Color = clWhite
            ColumnProportion = 50
            DataSource = sMAT
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            OnRowExit = GRRowExit
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ExpertMAT'
    Panels = <
      item
        Control = GR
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
  object MAT: TCtnHECMAT50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _00_IDENTOBJ = 0
    _01_IDRECORD = 0
    _05_IDFamille = 0
    _10_RangProfil = 0
    _11_Code_AgriTox = 0
    PrepareDictionary = True
    Left = 40
    Top = 80
  end
  object setMAT: TCtnDataSet
    CtnObject = MAT
    Active = True
    Left = 40
    Top = 120
  end
  object sMAT: TDataSource
    DataSet = setMAT
    Left = 40
    Top = 152
  end
end
