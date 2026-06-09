inherited detMAT: TdetMAT
  Left = 464
  Top = 187
  Caption = 'detMAT'
  OldCreateOrder = True
  ExplicitWidth = 420
  ExplicitHeight = 396
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 113
      Caption = 'Mati'#232're active'
      ExplicitWidth = 113
    end
  end
  object PageControlEx1: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    ActivePage = TSMatiereActive
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PageControlEx1Change
    object TSMatiereActive: TTabSheet
      Caption = 'Description'
      object gr: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADTPR.SMAT
        DefaultDrawing = False
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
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
    object tbAgriTox: TTabSheet
      Caption = 'Donn'#233'es AgriTox'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
      object BroWser: TWebBrowser
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        TabOrder = 0
        ExplicitLeft = 81
        ExplicitTop = 80
        ExplicitWidth = 300
        ExplicitHeight = 150
        ControlData = {
          4C000000C12900003F2000000000000000000000000000000000000000000000
          000000004C000000000000000000000001000000E0D057007335CF11AE690800
          2B2E126208000000000000004C0000000114020000000000C000000000000046
          8000000000000000000000000000000000000000000000000000000000000000
          00000000000000000100000000000000000000000000000000000000}
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'detMAT'
    Panels = <
      item
        Control = gr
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
