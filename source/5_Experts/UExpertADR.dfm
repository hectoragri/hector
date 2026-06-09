inherited ExpertADR: TExpertADR
  Left = 330
  Top = 179
  ActiveControl = ToolBar1
  Caption = 'Ajouter une adresse'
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
          ExplicitWidth = 523
          ExplicitHeight = 322
          object Label1: TLabel [0]
            Left = 21
            Top = 14
            Width = 180
            Height = 13
            Caption = ' Adresse '#224' ajouter dans la base'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object GR: TDBControlGridVert
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SADR
            DefaultDrawing = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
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
  object ADR: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetADR
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterFields = 'IdRecord;'
    PrepareDictionary = True
    Left = 208
    Top = 116
  end
  object SetADR: TCtnDataSet
    CtnObject = ADR
    Active = True
    Left = 208
    Top = 160
  end
  object SADR: TDataSource
    DataSet = SetADR
    Left = 208
    Top = 212
  end
end
