inherited AssistantStat: TAssistantStat
  Left = 445
  Top = 165
  ActiveControl = ListeDonnees
  Caption = 'Assistant d'#39'analyse statistique'
  OldCreateOrder = True
  OnShow = FormShow
  ExplicitWidth = 935
  ExplicitHeight = 585
  PixelsPerInch = 96
  TextHeight = 13
  inherited Wizard: TJvWizard
    ActivePage = ChoixDonnees
    OnSelectNextPage = WizardSelectNextPage
    OnFinishButtonClick = WizardFinishButtonClick
    object ChoixDonnees: TJvWizardInteriorPage [0]
      Header.ParentFont = False
      Header.Title.Color = clNone
      Header.Title.Text = 'Choix des donn'#233'es'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Selectionner les donn'#233'es '#224' analyser'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      EnabledButtons = [bkStart, bkLast, bkBack, bkFinish, bkCancel, bkHelp]
      Caption = 'Donn'#233'es'
      object ListeDonnees: TCtnListView
        Left = 0
        Top = 70
        Width = 800
        Height = 444
        Columns = <
          item
          end
          item
            Alignment = taCenter
            ImageIndex = 6
            Width = 26
          end
          item
            ImageIndex = 7
            Width = 26
          end
          item
            Caption = 'Date'
            Width = 80
          end
          item
            Caption = 'Nom'
            MinWidth = 10
            Width = 300
          end
          item
            Caption = 'Unit'#233
            Width = 95
          end>
        ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect]
        NoColumnResize = False
        ColumnsFormat = <>
        Align = alClient
        BorderStyle = bsNone
        ColumnClick = False
        ReadOnly = True
        MultiSelect = True
        OnChanging = ListeDonneesChanging
        TabOrder = 0
        ViewStyle = vsReport
        SmallImages = MAP.ImageListDonnee
        OnChangeCheck = ListeDonneesChangeCheck
      end
      object chkReinit: TCheckBox
        Left = 360
        Top = 32
        Width = 209
        Height = 17
        Caption = 'Reinitialise toutes les donn'#233'es'
        TabOrder = 1
        Visible = False
      end
    end
    object JvWizardInteriorPage2: TJvWizardInteriorPage [1]
      Header.ParentFont = False
      Header.Title.Color = clNone
      Header.Title.Text = 'Param'#233'tres de l'#39'analyse'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Choisir les param'#233'tres souhait'#233's'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Caption = 'Param'#233'tres'
      object GridCAR: TDBControlGridVert
        Left = 0
        Top = 70
        Width = 800
        Height = 444
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = DSRAP
        DefaultDrawing = False
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        Columns = <
          item
            Expanded = False
            FieldName = 'IdTypeAnalyse'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'IdDispositif'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'IdTestStatistique'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'EditionStat'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'EditionResidu'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'EditionClasse'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'Seuil'
            Visible = True
            ScrollBars = ssNone
          end
          item
            Expanded = False
            FieldName = 'EditionNumeroLot'
            Visible = True
            ScrollBars = ssNone
          end>
      end
    end
    object JvWizardInteriorPage3: TJvWizardInteriorPage [2]
      Header.ParentFont = False
      Header.Title.Color = clNone
      Header.Title.Text = 'Choix des covariables '#224' utiliser'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Choisir les donn'#233'es '#224' utiliser comme covariables'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Caption = 'Covariables'
      object ListeCovariables: TCtnListView
        Left = 0
        Top = 70
        Width = 800
        Height = 444
        Columns = <
          item
            Width = 40
          end
          item
            Alignment = taCenter
            ImageIndex = 6
            Width = 26
          end
          item
            Alignment = taCenter
            ImageIndex = 7
            Width = 26
          end
          item
            Caption = 'Date'
            Width = 80
          end
          item
            Caption = 'Nom'
            MinWidth = 10
            Width = 300
          end
          item
            Caption = 'Unit'#233
            Width = 95
          end>
        ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect, lvxInfoTip]
        NoColumnResize = False
        ColumnsFormat = <>
        Align = alClient
        BorderStyle = bsNone
        ColumnClick = False
        ReadOnly = True
        Items.ItemData = {}
        MultiSelect = True
        OnChanging = ListeCovariablesChanging
        TabOrder = 0
        ViewStyle = vsReport
        SmallImages = MAP.ImageListDonnee
        OnChangeCheck = ListeCovariablesChangeCheck
      end
    end
    inherited RouteMap: TJvWizardRouteMapNodes
      Width = 129
      AllowClickableNodes = False
      UsePageTitle = False
      ExplicitWidth = 129
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'AAssistant'
    Panels = <
      item
        Control = ListeDonnees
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
        Control = ListeCovariables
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
        Control = GridCAR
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
  object DSRAP: TDataSource
    DataSet = SetRAP
    Left = 184
    Top = 227
  end
  object RAP: TCtnHECRAP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetRAP
    ReadWrite = True
    _01_IdRecord = 0
    _10_IdTestStatistique = 1800185
    _11_Seuil = 5
    _12_EditionResidu = True
    _13_EditionStat = False
    _14_IndiceTableau = False
    _15_EditionClasse = True
    _18_IdRefDonneeClasser = 0
    _19_IdDonneeClasser = 0
    _20_IdRefDonneeIndicer = 0
    _21_IdDonneeIndicer = 0
    _22_EditionProtocole = False
    _23_EditionDispositif = False
    _24_EditionDonnees = False
    _25_EditionInformations = False
    _26_EditionImplantation = False
    _27_EditionExperimentateur = False
    _28_EditionNumeroObjet = False
    _29_EditionNomObtenteur = False
    _30_EditionNumeroLot = False
    _41_IdTypeAnalyse = 0
    _50_IdDispositif = 0
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    CreateCtnLink = False
    Left = 120
    Top = 227
  end
  object SetRAP: TCtnDataSet
    CtnObject = RAP
    Active = True
    Left = 152
    Top = 227
  end
end
