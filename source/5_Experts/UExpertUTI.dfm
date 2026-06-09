inherited ExpertUTI: TExpertUTI
  Left = 262
  Top = 166
  Caption = 'Cr'#233'ation d'#39'un utilisateur'
  OldCreateOrder = True
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Caption = 'Ajouter une STATION METEO'
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        Font.Style = [fsBold]
        ParentFont = False
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Caption = 'Cr'#233'ation d'#39'un utilisateur'
          end
          object gr: TDBControlGridVert
            Left = 40
            Top = 47
            Width = 562
            Height = 354
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SUTI
            DefaultDrawing = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            OnRowExit = grExit
            OnExit = grExit
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
        end
      end
      inherited Bas: TPanel
        inherited ToolBar1: TToolBar
          inherited btn_forrige: TSpeedButton
            Visible = False
          end
          inherited btn_neste: TSpeedButton
            Visible = False
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ExpertTM'
    Panels = <
      item
        Control = gr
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
  object SetUTI: TCtnDataSet
    CtnObject = UTI
    Active = True
    Left = 52
    Top = 104
  end
  object SUTI: TDataSource
    DataSet = SetUTI
    Left = 52
    Top = 132
  end
  object UTI: TCtnHecUti50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_Appli = 'HECTOR'
    _04_IdUtilisateur = 0
    _13_Connected = False
    _17_Moderateur = False
    _18_IdModerateur = 0
    _19_IdUser = 0
    _28_MobistorConnect = False
    PrepareDictionary = False
    CtnMasterFields = 'Utilisateur;Appli;'
    AliasDatabase = 'Hector_base'
    Left = 32
    Top = 32
  end
end
