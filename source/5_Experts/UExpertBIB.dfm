inherited ExpertBIB: TExpertBIB
  Left = 359
  Top = 214
  Caption = 'Assistant de cr'#233'ation d'#39'essai'
  ClientHeight = 444
  ClientWidth = 830
  Font.Style = [fsBold]
  OldCreateOrder = True
  OnClose = nil
  ExplicitWidth = 836
  ExplicitHeight = 473
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    Width = 830
    Height = 444
    ExplicitWidth = 830
    ExplicitHeight = 444
    inherited Wizard1: TWizard
      Height = 444
      ExplicitLeft = 2
      ExplicitHeight = 596
    end
    inherited Panel1: TPanel
      Width = 730
      Height = 444
      ExplicitWidth = 730
      ExplicitHeight = 444
      inherited PC: TPageControl
        Width = 730
        Height = 411
        ActivePage = TSParametresEssai
        ExplicitWidth = 730
        ExplicitHeight = 411
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 722
          ExplicitHeight = 401
          inherited Haut0: TPanel
            Width = 722
            Caption = 'Options de cr'#233'ation d'#39'un Nouvel Essai'
            ExplicitWidth = 722
          end
          object Entree: TRadioGroup
            Left = 0
            Top = 41
            Width = 722
            Height = 360
            Align = alClient
            Caption = 'Choisir une Option'
            Ctl3D = True
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ItemIndex = 0
            Items.Strings = (
              'Cr'#233'er une fiche '#224' partir d'#39'un protocole d'#233'fini'
              
                'Cr'#233'er une fiche d'#39'essai avec dispositif '#224' partir d'#39'un autre essa' +
                'i existant'
              'Cr'#233'er une fiche d'#39'essai manuellement sans utiliser de protocole')
            ParentCtl3D = False
            ParentFont = False
            TabOrder = 1
          end
        end
        object TSChoixProtocole: TTabSheet
          Caption = 'TSChoixProtocole'
          ImageIndex = 1
          TabVisible = False
          object PnCheckBoxToc: TPanel
            Left = 0
            Top = 33
            Width = 722
            Height = 64
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object RealiserPermutation: TCheckBox
              Left = 16
              Top = 36
              Width = 241
              Height = 17
              Caption = 'R'#233'aliser une permutation du dispositif'
              Enabled = False
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = RealiserPermutationClick
            end
            object CreerDapresProtocole: TCheckBox
              Left = 16
              Top = 13
              Width = 417
              Height = 17
              Caption = 'Cr'#233'er le dispositif '#224' partir du protocole'
              Checked = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              State = cbChecked
              TabOrder = 1
            end
            object PermutationNonSouhaitee: TDBCheckBox
              Left = 263
              Top = 13
              Width = 357
              Height = 17
              Caption = 'Permutation du dispositif autoris'#233'e pour ce protocole'
              Color = clRed
              DataField = 'Permutation'
              DataSource = sTOC
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clGray
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              ReadOnly = True
              TabOrder = 2
              ValueChecked = 'faux'
              ValueUnchecked = 'vrai'
              Visible = False
            end
          end
          object GridTOC_Detail: TDBControlGridVert
            Left = 0
            Top = 198
            Width = 722
            Height = 203
            Align = alClient
            ColumnProportion = 50
            DataSource = sBIB
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = GridTOC_DetailCloseUp
            Columns = <
              item
                Expanded = False
                FieldName = 'Annee'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'CodeProtocole'
                Title.Caption = 'Code Protocole'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'CodeImplantation'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'CodeRegion'
                Title.Caption = 'Code Region'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'Rubrique'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'TypeEssai'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'TypeExperimentation'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'IdTypeEssai'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'IdAuteur'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'IdTypeAcces'
                Visible = True
                ScrollBars = ssVertical
              end>
          end
          object GridTOC_Param: TDBControlGrid
            Left = 0
            Top = 132
            Width = 722
            Height = 66
            Cursor = crHandPoint
            Align = alTop
            DataSource = sBIB
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            ClearSelection = False
            MultiSelect = True
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.OK = '&OK'
            SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
            EditControls = <>
            RowsHeight = 17
            TitleRowHeight = 17
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorL = clWindow
            ColorH = clBtnFace
            ColorI = clWindow
            TwoColor = False
            ColorLeave = clBlack
            ColorEnter = clBlack
            OnCloseUp = GridTOCCloseUp
            EnterMovekey = True
            Columns = <
              item
                Expanded = False
                FieldName = 'IdentObjToc'
                Width = 275
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdentObj'
                Width = 395
                Visible = True
              end>
          end
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 722
            Height = 33
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 3
            object Label1: TLabel
              Left = 8
              Top = 8
              Width = 177
              Height = 13
              Caption = 'Param'#232'tres g'#233'n'#233'raux de l'#39'essai'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object Panel2: TPanel
            Left = 0
            Top = 97
            Width = 722
            Height = 35
            Align = alTop
            TabOrder = 4
            object IncCodeImplantation: TCheckBox
              Left = 16
              Top = 8
              Width = 417
              Height = 17
              Caption = 'Incr'#233'menter automatiquement le code l'#39'implantation'
              Checked = True
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              State = cbChecked
              TabOrder = 0
            end
          end
        end
        object TSParametresEssai: TTabSheet
          Caption = 'TSParametresEssai'
          ImageIndex = 3
          TabVisible = False
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 722
            Height = 33
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label5: TLabel
              Left = 8
              Top = 8
              Width = 196
              Height = 13
              Caption = 'Param'#232'tres g'#233'n'#233'raux du dispositif '
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object PnCopyFromEssai: TPanel
            Left = 0
            Top = 33
            Width = 722
            Height = 96
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Color = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object Label6: TLabel
              Left = 8
              Top = 8
              Width = 206
              Height = 13
              Caption = 'Copier le dispositif '#224' partir de l'#39'essai'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
            object Label7: TLabel
              Left = 12
              Top = 72
              Width = 196
              Height = 13
              Caption = 'Param'#232'tres G'#233'n'#233'raux du Dispositif'
            end
            object Permute: TCheckBox
              Left = 12
              Top = 48
              Width = 253
              Height = 17
              Caption = 'Permuter le dispositif '#224' la copie'
              TabOrder = 0
            end
            object grCodeEssaiSourse: TDBControlGridVert
              Left = 12
              Top = 27
              Width = 560
              Height = 19
              Hint = 'Aper'#231'u du dispositif qui sera valid'#233
              BorderStyle = bsNone
              Color = clWhite
              ColumnProportion = 50
              DataSource = sCAR
              DefaultDrawing = False
              FixedColor = clSilver
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              Options = [dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              ParentFont = False
              ParentShowHint = False
              ShowHint = True
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = [fsBold]
              AutoCreateControls = True
              UseHistoryCombobox = True
              ColorReadOnly = clWindow
              OnCloseUp = CodeEssaiCloseUp
              Columns = <
                item
                  Expanded = False
                  FieldName = 'IdentObj'
                  Title.Color = clBtnFace
                  Visible = True
                  ScrollBars = ssVertical
                end>
            end
            object chkCopieExperimentateur: TCheckBox
              Left = 300
              Top = 48
              Width = 253
              Height = 17
              Caption = 'Copier l'#39'exploitation de l'#39'essai source'
              TabOrder = 2
              OnClick = chkCopieExperimentateurClick
            end
          end
          object GrCAR: TDBControlGridVert
            Left = 0
            Top = 129
            Width = 722
            Height = 272
            Hint = 'Apper'#231'u du dispositif qui sera valid'#233
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = sCAR
            DefaultDrawing = False
            FixedColor = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Options = [dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = GrCARCloseUp
          end
        end
        object TSComplement: TTabSheet
          Caption = 'TSComplement'
          ImageIndex = 4
          TabVisible = False
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 722
            Height = 33
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label8: TLabel
              Left = 8
              Top = 8
              Width = 193
              Height = 13
              Caption = 'Renseignements Compl'#233'mentaires'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object GridEXP: TDBControlGridVert
            Left = 0
            Top = 33
            Width = 722
            Height = 368
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = sBIB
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
            OnCloseUp = GridEXPCloseUp
            Columns = <
              item
                Expanded = False
                FieldName = 'IdentObjEx'
                Title.Caption = 'Exp'#233'rimentateur'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'Parcelle'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'LieuEssai'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'DateSemis'
                Title.Caption = 'Date Semis'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'DateRecolte'
                Title.Caption = 'Date R'#233'colte'
                Visible = True
                ScrollBars = ssNone
              end>
          end
          object BoxCopyEss: TDBLookupComboBox
            Left = 232
            Top = 6
            Width = 337
            Height = 21
            Color = 8454143
            Constraints.MinWidth = 200
            DataField = 'IdentObj'
            DataSource = sCAR
            DropDownAlign = daRight
            DropDownRows = 20
            DropDownWidth = 400
            KeyField = 'IdentObj'
            ListField = 'IdentObj;Rubrique;LieuEssai'
            TabOrder = 2
            Visible = False
          end
        end
      end
      inherited Bas: TPanel
        Top = 411
        Width = 730
        ExplicitTop = 411
        ExplicitWidth = 730
        object Etape: TLabel [0]
          Left = 8
          Top = 8
          Width = 39
          Height = 13
          Caption = 'D'#233'part'
        end
        inherited ToolBar1: TToolBar
          Left = 425
          ExplicitLeft = 425
          inherited btn_neste: TSpeedButton
            OnMouseDown = btn_nesteMouseDown
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'expertBIB'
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
        Control = GrCAR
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
        Control = GridEXP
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
        Control = GridTOC_Detail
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
        Control = GridTOC_Param
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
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
      end>
    Left = 616
    Top = 134
  end
  object ExpertManager1: TExpertManager
    BtnSuite = btn_neste
    BtnPreced = btn_forrige
    PageControl = PC
    OnAfterNext = ExpertManager1Next
    OnLastPage = ExpertManager1LastPage
    OnChange = ExpertManager1Change
    OnBeforeNext = ExpertManager1BeforeNext
    Left = 28
    Top = 20
  end
  object sTOC: TDataSource
    DataSet = SetTOC
    Left = 344
    Top = 176
  end
  object SetTOC: TCtnDataSet
    CtnObject = TOC
    Active = True
    Left = 301
    Top = 176
  end
  object TOC: TCtnHECTOC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetTOC
    ReadWrite = True
    _01_IdRecord = 0
    _03_CleAnnee = 0
    _08_Permutation = False
    _09_Valide = False
    _10_IdTypeReception = 0
    _11_IdAuteur = 0
    _12_IdRubrique = 0
    _22_IdTypeAcces = 0
    _26_IdTypeEssai = 0
    _30_IdGestionnaire = 0
    _50_SendNotification = False
    _60_IdAnalytique = 0
    PrepareDictionary = True
    CtnMasterFields = 'identobj'
    Left = 260
    Top = 176
  end
  object IPR: TCtnHECIPR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetIPR
    ReadWrite = True
    _12_IdProtocole = 0
    _02_IdRecord = 0
    _04_CleAnnee = 0
    _11_Permutation = False
    _15_IdTypeEssai = 0
    PrepareDictionary = True
    Left = 144
    Top = 180
  end
  object SetIPR: TCtnDataSet
    CtnObject = IPR
    Active = True
    Left = 180
    Top = 180
  end
  object sIPR: TDataSource
    DataSet = SetIPR
    Left = 214
    Top = 180
  end
  object lIAR: TCtnObjectList
    CtnMaster = IAR
    CtnDetail = PAR
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 68
    Top = 247
  end
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = lIAR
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
    CtnMasterSource = IAR
    CtnMasterFields = 'IdentObj;'
    PrepareDictionary = True
    Left = 67
    Top = 294
  end
  object IAR: TCtnHECIAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = lIAR
    ReadWrite = True
    _06_IdRecord = 0
    _08_NumParcelle = 0
    CtnMasterSource = EXP
    CtnMasterFields = 'IDENTOBJ;'
    PrepareDictionary = True
    Left = 68
    Top = 215
  end
  object EXP: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    Left = 67
    Top = 178
  end
  object ADR: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterSource = EXP
    CtnMasterFields = 'IDADRESSE;'
    PrepareDictionary = True
    Left = 100
    Top = 215
  end
  object CAR: TCtnHECCAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetCAR
    ReadWrite = True
    _01_IdRecord = 0
    _02_NbLigsEssai = 0
    _03_NbColsEssai = 0
    _04_NbRepEssai = 0
    _05_RepUtile = 2147483647
    _06_NbFactsControle = 0
    _07_NbFactsReel = 0
    _08_IdDispositif = 400000
    _16_CalCulCollet = True
    _20_IdObjLoc = 0
    _21_IdTypeAnalyse = 0
    _26_NbRg = 0
    _36_NbDonneeManquante = 0
    _40_MinRepetition = 0
    _44_IdInformation_stade = 0
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    Left = 272
    Top = 272
  end
  object SetCAR: TCtnDataSet
    CtnObject = CAR
    Active = True
    Left = 307
    Top = 272
  end
  object sCAR: TDataSource
    DataSet = SetCAR
    Left = 342
    Top = 272
  end
  object BIB: TCtnHECBIB50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetBIB
    ReadWrite = True
    ReadOnly = False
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
    CtnMasterFields = 'IdentObj;'
    Left = 272
    Top = 223
  end
  object SetBIB: TCtnDataSet
    CtnObject = BIB
    Active = True
    Left = 308
    Top = 223
  end
  object sBIB: TDataSource
    DataSet = SetBIB
    Left = 348
    Top = 223
  end
end
