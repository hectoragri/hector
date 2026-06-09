inherited ExpertOIR: TExpertOIR
  Left = 410
  Top = 270
  Caption = 'Assistant semoir'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TabSheet1: TTabSheet
          inherited Haut0: TPanel
            Caption = 'Cr'#233'ation d'#39'un objet semoir'
          end
          object GR: TDBControlGridVert
            Left = 32
            Top = 80
            Width = 449
            Height = 185
            Color = clWhite
            ColumnProportion = 50
            DataSource = SOIR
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
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ExpertOIR'
    Panels = <
      item
        Control = GR
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
      end>
  end
  object OIR: TCtnHECOIR50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDSEMOIR = 0
    _10_NBREPETITIONS = 0
    _11_NBPLANTES = 0
    PrepareDictionary = True
    Left = 32
    Top = 64
  end
  object setOIR: TCtnDataSet
    CtnObject = OIR
    Active = True
    Left = 32
    Top = 96
  end
  object SOIR: TDataSource
    DataSet = setOIR
    Left = 32
    Top = 128
  end
end
