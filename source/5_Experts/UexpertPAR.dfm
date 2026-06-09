inherited ExpertPAR: TExpertPAR
  Left = 334
  Top = 234
  Caption = 'Ajouter une Parcelle'
  OldCreateOrder = True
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
          inherited Haut0: TPanel
            object chez: TLabel
              Left = 8
              Top = 4
              Width = 348
              Height = 13
              Caption = 'Enregistrer une nouvelle parcelle situ'#233'e sur l'#39'exploitation de :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object DBText1: TDBText
              Left = 8
              Top = 20
              Width = 505
              Height = 17
              DataField = 'Experimentateur'
            end
          end
          object Gr: TDBControlGridVert
            Left = 0
            Top = 41
            Width = 818
            Height = 434
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SPar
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
            OnCloseUp = GrCloseUp
          end
        end
        object TSGoogleMap: TTabSheet
          Caption = 'TSGoogleMap'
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
      inherited Bas: TPanel
        inherited ToolBar1: TToolBar
          inherited btn_forrige: TSpeedButton
            Visible = False
          end
          inherited btn_neste: TSpeedButton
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
    Panels = <
      item
        Control = Gr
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
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setPAR
    ReadWrite = True
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _08_IdTopologie = 0
    _13_IdOrientation = 0
    _14_IdPente = 0
    _15_ProfondeurSol = 0
    _16_ProfondeurArable = 0
    _24_Zoom = 0
    _28_ReserveUtile = 0
    _29_IdStationPluvio = 0
    _30_IdStationEtp = 0
    _32_IdAuteur = 0
    _35_IdObjLocInfo = 0
    _38_IdTypeAcces = 0
    _40_IdTypedeSol = 0
    _46_IdUsage = 0
    _48_IdInfo_irrigation = 0
    _50_IdInfoMeteo_Annee = 0
    _52_IdInfoMeteo_mois = 0
    _54_IdInfoMeteo_jour = 0
    _56_IdInfoMeteo_Donnee = 0
    CtnMasterFields = 'IdentObjEx;IdentObjPar;IdObj;'
    PrepareDictionary = True
    Left = 20
    Top = 96
  end
  object setPAR: TCtnDataSet
    CtnObject = PAR
    Active = True
    Left = 48
    Top = 96
    object setPARAnnee: TStringField
      DisplayLabel = 'Ann'#233'e'
      DisplayWidth = 6
      FieldName = 'Annee'
      Size = 4
    end
    object setPARIdentObjEx: TStringField
      DisplayLabel = 'Code exploitation'
      DisplayWidth = 9
      FieldName = 'IdentObjEx'
      ReadOnly = True
      Size = 9
    end
    object setPARIdObj: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObj'
      Visible = False
    end
    object setPARIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object setPARCleDate: TDateField
      FieldName = 'CleDate'
      Visible = False
    end
    object setPARNom: TStringField
      DisplayWidth = 40
      FieldName = 'Nom'
      Size = 30
    end
    object setPARIdTopologie: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Topologie'
      DisplayWidth = 30
      FieldName = 'IdTopologie'
    end
    object setPARCadastre: TStringField
      FieldName = 'Cadastre'
      Size = 8
    end
    object setPARDescription: TStringField
      DisplayWidth = 40
      FieldName = 'Description'
      Size = 30
    end
    object setPARCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 30
    end
    object setPARSurface: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Surface en ha'
      FieldName = 'Surface'
      Precision = 5
    end
    object setPARIdTypedeSol: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type de sol'
      DisplayWidth = 30
      FieldName = 'IdTypedeSol'
    end
    object setPARIdOrientation: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Orientation'
      DisplayWidth = 30
      FieldName = 'IdOrientation'
    end
    object setPARIdPente: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Pente'
      DisplayWidth = 30
      FieldName = 'IdPente'
    end
    object setPARProfondeurSol: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Profondeur en cm'
      FieldName = 'ProfondeurSol'
    end
    object setPARProfondeurArable: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Couche travaill'#233'e en cm'
      FieldName = 'ProfondeurArable'
    end
    object setPARReserveUtile: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Reserve utile en mm'
      FieldName = 'ReserveUtile'
    end
    object setPARLatitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Latitude'
      Precision = 5
    end
    object setPARLongitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Longitude'
      Precision = 5
    end
    object setPARCodeInsee: TStringField
      DisplayLabel = 'Code insee'
      DisplayWidth = 30
      FieldName = 'CodeInsee'
      Visible = False
      Size = 10
    end
    object setPARAltitude: TFloatField
      Alignment = taLeftJustify
      FieldName = 'Altitude'
      Precision = 5
    end
    object setPARIdStationPluvio: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o pluvio'
      FieldName = 'IdStationPluvio'
    end
    object setPARIdStationEtp: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Station m'#233't'#233'o ETP'
      FieldName = 'IdStationEtp'
    end
    object setPARIdOrdre: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdOrdre'
      Visible = False
    end
    object setPARIdUsage: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Usage parcelle'
      DisplayWidth = 30
      FieldName = 'IdUsage'
    end
  end
  object SPar: TDataSource
    DataSet = setPAR
    Left = 76
    Top = 96
  end
end
