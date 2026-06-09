inherited ExpertSTAT: TExpertSTAT
  Left = 472
  Top = 304
  Caption = 'Rapport statistique'
  OldCreateOrder = True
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
          inherited Haut0: TPanel
            Caption = 'Choix des donn'#233'es '#224' analyser'
          end
          object ListeDonnees: TCtnListView
            Left = 0
            Top = 48
            Width = 521
            Height = 249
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
            BorderStyle = bsNone
            ColumnClick = False
            ReadOnly = True
            MultiSelect = True
            TabOrder = 1
            ViewStyle = vsReport
            OnKeyPress = ListeDonneesKeyPress
            SmallImages = MAP.ImageListDonnee
            OnChangeCheck = ListeDonneesChangeCheck
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'TabSheet2'
          ImageIndex = 1
          TabVisible = False
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvLowered
            Caption = 'Param'#233'tres de calcul'
            TabOrder = 0
          end
          object GridCAR: TDBControlGridVert
            Left = 0
            Top = 48
            Width = 521
            Height = 129
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = DSRAP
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
            Columns = <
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
        object TabSheet3: TTabSheet
          Caption = 'TabSheet3'
          ImageIndex = 2
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Param'#232'tres d'#39'exportation'
            TabOrder = 0
          end
        end
        object TabSheet4: TTabSheet
          Caption = 'TabSheet4'
          ImageIndex = 3
          TabVisible = False
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Choix des covariables '#224' analyser'
            TabOrder = 0
          end
          object ListeCovariables: TCtnListView
            Left = 0
            Top = 48
            Width = 521
            Height = 249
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
            BorderStyle = bsNone
            ColumnClick = False
            ReadOnly = True
            MultiSelect = True
            TabOrder = 1
            ViewStyle = vsReport
            OnKeyPress = ListeCovariablesKeyPress
            SmallImages = MAP.ImageListDonnee
            OnChangeCheck = ListeDonneesChangeCheck
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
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
  object SetRAP: TCtnDataSet
    CtnObject = RAP
    Active = True
    Left = 152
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
  object ExpertManager: TExpertManager
    BtnSuite = btn_neste
    BtnPreced = btn_forrige
    PageControl = PC
    Left = 28
    Top = 20
  end
end
