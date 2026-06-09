inherited ExpertQuestor_master: TExpertQuestor_master
  Caption = 'Assistant de cr'#233'ation d'#39'enqu'#234'te'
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
          object DBControlGridVert1: TDBControlGridVert
            Left = 2
            Top = 112
            Width = 518
            Height = 120
            ColumnProportion = 50
            DataSource = DSMQuestor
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
            OnCloseUp = DBControlGridVert1CloseUp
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
      end>
  end
  object MQuestor: TCtnQuestor_Master
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setMQuestor
    ReadWrite = True
    _01_IdRecord = 0
    _05_IdAuteur = 0
    _10_IdTypeAcces = 0
    _20_IdUsage = 0
    PrepareDictionary = True
    Left = 136
    Top = 56
  end
  object setMQuestor: TCtnDataSet
    CtnObject = MQuestor
    Active = True
    Left = 196
    Top = 56
  end
  object DSMQuestor: TDataSource
    DataSet = setMQuestor
    Left = 264
    Top = 56
  end
end
