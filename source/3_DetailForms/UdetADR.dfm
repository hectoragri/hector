inherited DetADR: TDetADR
  Left = 570
  Top = 190
  Caption = 'ADRESSE'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 92
      Caption = ' ADRESSE'
      ExplicitWidth = 92
    end
    inherited DBText1: TDBText
      Left = 280
      Width = 11
      DataField = 'IdAdresse'
      DataSource = MADAdr.SourceADRBaseAdresses
      ExplicitLeft = 280
      ExplicitWidth = 11
    end
  end
  object GrAdrExP: TDBControlGridVert [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    Align = alClient
    BorderStyle = bsNone
    Color = clWhite
    ColumnProportion = 50
    DataSource = MADAdr.SourceADRBaseAdresses
    DefaultDrawing = False
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = []
    Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    ParentFont = False
    ReadOnly = True
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    OnRowExit = GrAdrExPRowExit
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
  end
  inherited IniManager: TIniManager
    NomSection = 'DetAdr'
    Panels = <
      item
        Control = GrAdrExP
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
      end>
  end
end
