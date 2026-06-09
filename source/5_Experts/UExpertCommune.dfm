inherited ExpertCommune: TExpertCommune
  Caption = 'Assistant de cr'#233'ation de Commune'
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        OnChange = PCChange
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          object grCommune: TDBControlGridVert
            Left = 174
            Top = 95
            Width = 428
            Height = 298
            BorderStyle = bsNone
            ColumnProportion = 50
            DataSource = dsCommune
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
            OnCloseUp = grCommuneCloseUp
          end
        end
        object tsGoogleMap: TTabSheet
          Caption = 'tsGoogleMap'
          ImageIndex = 1
          TabVisible = False
          inline frmGoogleMap: TframeGoogleMap
            Left = 0
            Top = 0
            Width = 818
            Height = 475
            Align = alClient
            TabOrder = 0
            ExplicitWidth = 818
            ExplicitHeight = 475
            inherited WebGoogleMap: TWebBrowser
              Width = 818
              Height = 449
              ExplicitLeft = 0
              ExplicitTop = 26
              ExplicitWidth = 523
              ExplicitHeight = 296
              ControlData = {
                4C0000008B540000682E00000000000000000000000000000000000000000000
                000000004C000000000000000000000001000000E0D057007335CF11AE690800
                2B2E126208000000000000004C0000000114020000000000C000000000000046
                8000000000000000000000000000000000000000000000000000000000000000
                00000000000000000100000000000000000000000000000000000000}
            end
            inherited ToolBarGM: TToolBar
              Width = 818
              ExplicitWidth = 818
            end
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
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
  object setCommune: TCtnDataSet
    CtnObject = Commune
    Active = True
    Left = 224
    Top = 88
  end
  object dsCommune: TDataSource
    DataSet = setCommune
    Left = 296
    Top = 88
  end
  object Commune: TCtnCommunes
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setCommune
    LoadResult = True
    ReadWrite = True
    _00_CodeInsee = 0
    _40_idStation_pluvio = 0
    _45_idStation_etp = 0
    _55_Betterave = False
    _60_Insee = '00000'
    _65_Canton = 0
    _75_IdCodeRegion = 0
    _80_Zoom = 0
    _100_IdCodeRegionITB = 0
    PrepareDictionary = True
    Left = 152
    Top = 88
  end
end
