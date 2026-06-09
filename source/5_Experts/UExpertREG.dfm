inherited ExpertREG: TExpertREG
  Left = 382
  Top = 225
  Caption = 
    'Assistant Cr'#233'ation/Modification de la composition des Regroupeme' +
    'nts'
  ClientHeight = 497
  ClientWidth = 836
  OldCreateOrder = True
  ExplicitWidth = 842
  ExplicitHeight = 526
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    Width = 836
    Height = 497
    ExplicitWidth = 836
    ExplicitHeight = 497
    inherited Wizard1: TWizard
      Height = 497
      ExplicitHeight = 346
    end
    inherited Panel1: TPanel
      Width = 736
      Height = 497
      ExplicitWidth = 736
      ExplicitHeight = 497
      inherited PC: TPageControl
        Width = 736
        Height = 464
        ActivePage = TSProtocole
        Font.Style = [fsBold]
        ParentFont = False
        ExplicitWidth = 736
        ExplicitHeight = 464
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 728
          ExplicitHeight = 454
          object Label4: TLabel [0]
            Left = 44
            Top = 88
            Width = 81
            Height = 13
            Caption = 'Ann'#233'e choisie'
          end
          inherited Haut0: TPanel
            Width = 728
            ExplicitWidth = 728
            object ETAPE: TLabel
              Left = 8
              Top = 12
              Width = 79
              Height = 13
              Caption = 'ETAPE N'#176'1/5'
            end
            object Label9: TLabel
              Left = 196
              Top = 16
              Width = 169
              Height = 13
              Caption = 'NOUVEAU REGROUPEMENT'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
          end
          object DicAnnee: TDicComboBox
            Left = 40
            Top = 104
            Width = 145
            Height = 21
            Complete = True
            MinLengthComplete = 0
            OnCloseUp = DicAnneeCloseUp
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicListeAnnee
            ColorFiltered = clYellow
            MaxLength = 40
            TabOrder = 1
            Text = 'Annee'
          end
          object rbCreerNouveau: TRadioButton
            Left = 32
            Top = 64
            Width = 321
            Height = 17
            Caption = 'Cr'#233'er un nouveau regroupement'
            Checked = True
            TabOrder = 2
            TabStop = True
            OnClick = rbCreerNouveauClick
          end
          object rbCreerAPartir: TRadioButton
            Left = 32
            Top = 168
            Width = 361
            Height = 17
            Caption = 'Cr'#233'er un regroupement '#224' partir de'
            TabOrder = 3
            OnClick = rbCreerAPartirClick
          end
          object dbListReg: TDBLookupComboBox
            Left = 40
            Top = 208
            Width = 457
            Height = 21
            Color = clYellow
            DataSource = SREG
            DropDownRows = 15
            KeyField = 'identobj'
            ListField = 'identobj;annee;typeregroup;description'
            ListSource = dsRegLkp
            TabOrder = 4
            OnCloseUp = dbListRegCloseUp
          end
        end
        object TSProtocole: TTabSheet
          Caption = 'TSProtocole'
          ImageIndex = 1
          TabVisible = False
          object Label10: TLabel
            Left = 8
            Top = 4
            Width = 79
            Height = 13
            Caption = 'ETAPE N'#176'2/5'
          end
          object Label2: TLabel
            Left = 8
            Top = 96
            Width = 154
            Height = 13
            Caption = 'Protocole du regroupement'
          end
          object Label3: TLabel
            Left = 240
            Top = 196
            Width = 119
            Height = 13
            Caption = 'Compl'#233'ment de code'
          end
          object DBLookupTOC: TDBLookupComboBox
            Left = 8
            Top = 112
            Width = 513
            Height = 21
            Hint = 'Liste des protocoles disponibles'
            Color = clYellow
            DataField = 'CodeProtocole'
            DataSource = DTOC
            DropDownRows = 20
            KeyField = 'CodeProtocole'
            ListField = 'Annee;CodeProtocole;TypeEssai'
            ListFieldIndex = 2
            ListSource = STOCLkp
            ParentShowHint = False
            ShowHint = True
            TabOrder = 0
            OnCloseUp = DBLookupTOCCloseUp
          end
          object MaskEdit1: TMaskEdit
            Left = 364
            Top = 196
            Width = 25
            Height = 17
            BorderStyle = bsNone
            CharCase = ecUpperCase
            Color = clSilver
            EditMask = 'LL;1; '
            MaxLength = 2
            ReadOnly = True
            TabOrder = 1
            Text = '  '
          end
        end
        object TSDescription: TTabSheet
          Caption = 'TSDescription'
          ImageIndex = 2
          TabVisible = False
          object Label12: TLabel
            Left = 8
            Top = 4
            Width = 79
            Height = 13
            Caption = 'ETAPE N'#176'3/5'
          end
          object Label1: TLabel
            Left = 120
            Top = 0
            Width = 294
            Height = 13
            Caption = 'IDENTIFICATION DU NOUVEAU REGROUPEMENT'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
          end
          object GrNouveauRegroupement: TDBControlGridVert
            Left = 0
            Top = 0
            Width = 728
            Height = 454
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SREG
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
        object TSSelectionEssai: TTabSheet
          Caption = 'TSSelectionEssai'
          ImageIndex = 3
          TabVisible = False
          object Label13: TLabel
            Left = 8
            Top = 4
            Width = 79
            Height = 13
            Caption = 'ETAPE N'#176'4/5'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnEnvoi1Essai: TSpeedButton
            Left = 336
            Top = 44
            Width = 23
            Height = 22
            Caption = '=>'
            OnClick = btnEnvoi1EssaiClick
          end
          object btnRetire1Essai: TSpeedButton
            Left = 336
            Top = 68
            Width = 23
            Height = 22
            Caption = '<='
            OnClick = btnRetire1EssaiClick
          end
          object btnEnvoiTousEssais: TSpeedButton
            Left = 336
            Top = 108
            Width = 23
            Height = 22
            Caption = '>>'
            OnClick = btnEnvoiTousEssaisClick
          end
          object btnRetireTousEssais: TSpeedButton
            Left = 336
            Top = 132
            Width = 23
            Height = 22
            Caption = '<<'
            OnClick = btnRetireTousEssaisClick
          end
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 728
            Height = 25
            Align = alTop
            BevelOuter = bvNone
            Caption = 'Choix des ESSAIS A REGROUPER'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
            TabOrder = 0
            object Label11: TLabel
              Left = 8
              Top = 4
              Width = 79
              Height = 13
              Caption = 'ETAPE N'#176'4/5'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object Gr: TDBControlGrid
            Left = 0
            Top = 25
            Width = 329
            Height = 429
            Cursor = crHandPoint
            Align = alLeft
            BorderStyle = bsNone
            Color = clWhite
            DataSource = MADTemp.SBIBREG
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            ClearSelection = False
            MultiSelect = True
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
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
            EnterMovekey = True
            Columns = <
              item
                Expanded = False
                FieldName = 'ANNEE'
                Width = 47
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CODEIMPLANTATION'
                Title.Caption = 'I'
                Width = 24
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'CODEREGION'
                Title.Caption = 'R'
                Width = 22
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'LIEUESSAI'
                Title.Caption = 'Commune'
                Width = 214
                Visible = True
              end>
          end
          object Lst: TDBControlGrid
            Left = 365
            Top = 25
            Width = 363
            Height = 429
            Cursor = crHandPoint
            Align = alRight
            BorderStyle = bsNone
            Color = clWhite
            DataSource = SIDE
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            ReadOnly = True
            TabOrder = 2
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            ClearSelection = False
            MultiSelect = True
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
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
            EnterMovekey = True
          end
        end
        object TSChoixEssai: TTabSheet
          Caption = 'TSChoixEssai'
          ImageIndex = 4
          TabVisible = False
          object Label15: TLabel
            Left = 8
            Top = 4
            Width = 79
            Height = 13
            Caption = 'ETAPE N'#176'5/5'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object CH: TLabel
            Left = 44
            Top = 76
            Width = 197
            Height = 13
            Caption = 'CHOIX DES ESSAIS REGROUPES'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
          end
          object Label14: TLabel
            Left = 28
            Top = 108
            Width = 230
            Height = 13
            Caption = 'PRIS EN COMPTE DANS LES CALCULS'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
          end
          object Label16: TLabel
            Left = 88
            Top = 144
            Width = 101
            Height = 13
            Caption = '(R'#233'ponse facultative)'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            ParentFont = False
          end
          object GrIDECalcul: TDBControlGrid
            Left = 400
            Top = 0
            Width = 328
            Height = 454
            Cursor = crHandPoint
            Align = alRight
            BorderStyle = bsNone
            Color = clWhite
            DataSource = SIDE
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            ClearSelection = False
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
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
            EnterMovekey = True
            Columns = <
              item
                Alignment = taCenter
                Expanded = False
                FieldName = 'IdObjEssai'
                Title.Caption = 'Code'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Annee'
                Width = 39
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Regroupe'
                Visible = True
              end>
          end
        end
      end
      inherited Bas: TPanel
        Top = 464
        Width = 736
        ExplicitTop = 464
        ExplicitWidth = 736
        inherited ToolBar1: TToolBar
          Left = 431
          ExplicitLeft = 431
          inherited btn_neste: TSpeedButton
            Enabled = True
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = GrNouveauRegroupement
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
        Control = Gr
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
        Control = Lst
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
        Control = GrIDECalcul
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
      end>
    Left = 304
    Top = 54
  end
  object TOCSource: TCtnHECTOC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setTOC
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
    Left = 12
    Top = 24
  end
  object setTOC: TCtnDataSet
    AutoCalcFields = False
    CtnObject = TOCSource
    Active = True
    Left = 40
    Top = 24
  end
  object DTOC: TDataSource
    DataSet = setTOC
    Left = 68
    Top = 24
  end
  object SREG: TDataSource
    DataSet = SetREG
    Left = 516
    Top = 28
  end
  object SIDE: TDataSource
    DataSet = SetIDE
    Left = 516
    Top = 68
  end
  object SetIDE: TCtnDataSet
    CtnObject = IDE
    Active = True
    Left = 480
    Top = 68
  end
  object SetREG: TCtnDataSet
    CtnObject = REG
    Active = True
    Left = 480
    Top = 28
  end
  object dsRegLkp: TDataSource
    DataSet = MADLookup.REGLkp
    Left = 160
    Top = 262
  end
  object LIDE: TCtnObjectList
    CtnMaster = REG
    CtnDetail = IDE
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 408
    Top = 48
  end
  object REG: TCtnHECREG50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetREG
    CtnList = LIDE
    ReadWrite = True
    _02_CleAnnee = 0
    _06_VerifieDonnee = False
    _07_VerifieNiveau = False
    _08_UtiliseCodeNiveau = False
    _11_GenereDonneeReg = False
    _13_IdAuteur = 0
    _15_Synthese = False
    _17_GestionTemoinAuto = False
    _18_GestionTemoinAjout = False
    _20_IdTypeAnalyse = 0
    _22_IdTypeAcces = 0
    _24_IdTypeEdition = 0
    _25_ForceRecalcul = False
    _30_AnalyseStatistique = False
    _36_Ponderation = False
    _38_Stockage = False
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    Left = 436
    Top = 28
  end
  object IDE: TCtnHECIDE50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CreateCtnLink = True
    CtnDataSet = SetIDE
    CtnParentList = LIDE
    ReadWrite = True
    _02_IdObj = 0
    _04_IdRecord = 0
    _06_IdOrdre = 0
    _08_Regroupe = False
    PrepareDictionary = True
    CtnMasterSource = REG
    CtnMasterFields = 'IdentObj;'
    Left = 436
    Top = 72
  end
  object STOCLkp: TDataSource
    DataSet = MADLookup.TOCLkpRegroupement
    Left = 160
    Top = 168
  end
end
