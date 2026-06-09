inherited detCommunes: TdetCommunes
  Caption = 'Base Communes'
  ExplicitWidth = 420
  ExplicitHeight = 396
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 86
      Caption = 'Commune '
      ExplicitWidth = 86
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    ActivePage = TSDescription
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    object TSDescription: TTabSheet
      Caption = 'Description'
      object grCommune: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        ColumnProportion = 50
        DataSource = madCommunes.dsCommune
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
    object TSGoogleMap: TTabSheet
      Caption = 'Google Map'
      ImageIndex = 1
      inline frmGoogleMap: TframeGoogleMap
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 404
        ExplicitHeight = 312
        inherited WebGoogleMap: TWebBrowser
          Width = 404
          Height = 286
          ExplicitWidth = 404
          ExplicitHeight = 286
          ControlData = {
            4C000000C12900008F1D00000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
        inherited ToolBarGM: TToolBar
          Width = 404
          ExplicitWidth = 404
          inherited edtGMAdresse: THistoryComboBox
            Top = 2
            ExplicitTop = 2
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grCommune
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
        Control = frmGoogleMap.btnGMSearch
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
        Control = frmGoogleMap.ToolBarGM
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PC
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end>
  end
end
