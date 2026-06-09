inherited ExpertDEP_REF2: TExpertDEP_REF2
  Left = 330
  Top = 179
  ActiveControl = ToolBar1
  Caption = 'Ajouter une r'#233'f'#233'rence'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Picture.Data = {
        07544269746D617096010000424D960100000000000076000000280000001800
        0000180000000100040000000000200100000000000000000000100000001000
        0000000000000000800000800000008080008000000080008000808000008080
        8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
        FF00888888888888888888888888888888888888888888888888888888888888
        888888888888888888888888888000888888888888888800080BBB0888888888
        800080EEE00055508888888809990555555550F088888888099990000000F0F0
        888888880FFFFFFFFFF0F0F0888888880FFFFFFFFFF0F0F0888888880FFFFFFF
        FFF0F0F0888888880F55F55F5FF0F0F0888888880FFFFFFFFFF0F0F088888888
        0F55F555FFF0F0F0888888880FFFFFFFFFF0F0F08888888800F0F0F0F0F0F008
        8888888800808080808000088888888880808080808088088888888888080808
        0808008888888888888888888888888888888888888888888888888888888888
        8888888888888888888888888888888888888888888888888888888888888888
        8888}
      ExplicitLeft = -2
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          object Label1: TLabel [0]
            Left = 21
            Top = 14
            Width = 196
            Height = 13
            Caption = 'R'#233'f'#233'rences '#224' ajouter dans la base'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          inherited Haut0: TPanel
            ExplicitWidth = 818
          end
          object GRDet: TDBControlGridVert
            Left = 144
            Top = 47
            Width = 481
            Height = 410
            ColumnProportion = 50
            DataSource = dsDet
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
      inherited Bas: TPanel
        ExplicitTop = 485
        ExplicitWidth = 826
        inherited ToolBar1: TToolBar
          ExplicitLeft = 521
          inherited btn_forrige: TSpeedButton
            Visible = False
          end
          inherited btn_neste: TSpeedButton
            Enabled = True
            Visible = False
          end
          inherited btn_ok: TSpeedButton
            Enabled = True
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ExpertADR'
    Panels = <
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
        Control = GRDet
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
  object ref: TCtnDept_betterave
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _30_IdTypeZone = 0
    _40_IdCodeZone = 0
    _60_IdAuteur = 0
    _70_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 40
    Top = 112
  end
  object det: TCtnDept_betterave_detail
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setDET
    ReadWrite = True
    _12_IdObj = 0
    _30_IdCampagne = 0
    _40_IdOption = 0
    _60_IdUniteValeur = 0
    _70_IdReference = 0
    _80_Valide = False
    _92_IdQualite = 0
    _94_IdAuteur = 0
    _96_IdTypeAcces = 0
    _100_IdRedressement = 0
    _110_IdTypeCalcul = 0
    _120_IdTypeZone = 0
    _130_IdCodeZone = 0
    _140_IdSousOption = 0
    PrepareDictionary = True
    Left = 40
    Top = 176
  end
  object dsDet: TDataSource
    DataSet = setDET
    Left = 40
    Top = 232
  end
  object setDET: TCtnDataSet
    CtnObject = det
    Active = True
    Left = 40
    Top = 296
  end
end
