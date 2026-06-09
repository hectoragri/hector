inherited ExpertTransfertEXP: TExpertTransfertEXP
  Caption = 'Assistant de transfert d'#39'exploitation'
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
          object Label1: TLabel [0]
            Left = 255
            Top = 47
            Width = 99
            Height = 13
            Caption = 'Exploitation Cible'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label2: TLabel [1]
            Left = 3
            Top = 45
            Width = 111
            Height = 13
            Caption = 'Exploitation Source'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label4: TLabel [2]
            Left = 3
            Top = 215
            Width = 146
            Height = 13
            Caption = 'Choisir l'#39'exploitation Cible'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          inherited Haut0: TPanel
            object Label3: TLabel
              Left = 48
              Top = 14
              Width = 273
              Height = 13
              Caption = 'Transf'#233'rer les parcelles entre deux exploitations'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object grCible: TDBControlGridVert
            Left = 3
            Top = 232
            Width = 510
            Height = 25
            ColumnProportion = 50
            DataSource = sBIB_cible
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
            OnCloseUp = grCibleCloseUp
          end
          object grSource: TDBControlGridVert
            Left = 3
            Top = 61
            Width = 246
            Height = 148
            ColumnProportion = 50
            DataSource = MADExp.SEXPBaseEXP
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ReadOnly = True
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
          object ckTransfererParcelles: TCheckBox
            Left = 9
            Top = 263
            Width = 161
            Height = 17
            Caption = 'Transf'#233'rer les parcelles'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 3
            OnClick = ckTransfererParcellesClick
          end
          object ckTransfererEssais: TCheckBox
            Left = 9
            Top = 284
            Width = 137
            Height = 17
            Caption = 'Transf'#233'rer les essais'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 4
            OnClick = ckTransfererParcellesClick
          end
          object ckSupprimerAdresses: TCheckBox
            Left = 263
            Top = 305
            Width = 283
            Height = 17
            Caption = 'Supprimer les adresses de l'#39'exploitation '
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 5
            OnClick = ckTransfererParcellesClick
          end
          object ckSupprimerExploitation: TCheckBox
            Left = 263
            Top = 263
            Width = 267
            Height = 17
            Caption = 'Supprimer l'#39'exploitation apr'#232's transfert'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 6
            OnClick = ckTransfererParcellesClick
          end
          object DBControlGridVert1: TDBControlGridVert
            Left = 255
            Top = 61
            Width = 264
            Height = 148
            ColumnProportion = 50
            DataSource = SEXPBaseEXP
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ReadOnly = True
            TabOrder = 7
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
          end
          object ckTransfertInformations: TCheckBox
            Left = 9
            Top = 305
            Width = 248
            Height = 17
            Caption = 'Transf'#233'rer les informations Exploitation'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 8
            OnClick = ckTransfererParcellesClick
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grCible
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
        Control = grSource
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
        Control = ckSupprimerAdresses
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = ckSupprimerExploitation
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = ckTransfererEssais
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = ckTransfererParcelles
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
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
    Left = 40
    Top = 54
  end
  object BIB_CibleEXP: TCtnHECBIB50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setBib_Cible
    ReadWrite = True
    _01_IdRecord = 0
    _03_CleAnnee = 0
    _05_IdProtocole = 0
    _10_Cloture = False
    _21_IdTypeEssai = 0
    _22_Valide = False
    _23_Internet = False
    _24_IdRubrique = 0
    _28_codeInsee = 0
    _30_IdAuteur = 0
    _32_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 24
    Top = 152
  end
  object sBIB_cible: TDataSource
    DataSet = setBib_Cible
    Left = 80
    Top = 152
  end
  object setBib_Cible: TCtnDataSet
    CtnObject = BIB_CibleEXP
    Active = True
    Left = 24
    Top = 200
    object setBib_CibleIdentObjEx: TStringField
      DisplayLabel = 'Code exploitation'
      FieldName = 'IdentObjEx'
      Size = 8
    end
  end
  object Effecteur: TpFIBQuery
    Left = 32
    Top = 288
  end
  object SetEXPBaseEXP: TCtnDataSet
    CtnObject = EXPCible
    Active = True
    Left = 480
    Top = 134
  end
  object EXPCible: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetEXPBaseEXP
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 508
    Top = 90
  end
  object SEXPBaseEXP: TDataSource
    DataSet = SetEXPBaseEXP
    Left = 552
    Top = 132
  end
end
