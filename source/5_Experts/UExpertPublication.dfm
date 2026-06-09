inherited ExpertPublication: TExpertPublication
  Left = 467
  Top = 184
  Caption = 'Expert Publication'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        ActivePage = TS1Groupes
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          inherited Haut0: TPanel
            Caption = 'Description de la publication'
          end
          object GR: TDBControlGridVert
            Left = 80
            Top = 64
            Width = 401
            Height = 225
            Color = clWhite
            ColumnProportion = 50
            DataSource = STOB_PUB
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
            OnCloseUp = GRCloseUp
          end
        end
        object TS0Varietes: TTabSheet
          Caption = 'TS0Varietes'
          ImageIndex = 2
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label1: TLabel
            Left = 24
            Top = 298
            Width = 51
            Height = 13
            Caption = 'Campagne'
          end
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Choix des vari'#233't'#233's'
            TabOrder = 0
          end
          object SourceVarietes: TDoubleListBox
            Left = 24
            Top = 48
            Width = 473
            Height = 225
            Caption = 'Choix des vari'#233't'#233's'
            TabOrder = 1
            ButtonWidth = 22
            ListColor = clWindow
            VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
            MoveOptions = [moDblClick, moDragDrop, moWithButton]
            BorderStyle = bsNone
            ListBorderStyle = bsSingle
            OnRightChange = SourceVarietesRightChange
            DeleteFromLeft = True
            DeleteFromRight = True
          end
          object chkVarCommerciales: TCheckBox
            Left = 24
            Top = 280
            Width = 137
            Height = 17
            Caption = 'Vari'#233't'#233's commercialis'#233'es'
            TabOrder = 2
            OnClick = chkVarCommercialesClick
          end
          object Campagnes: TDicComboBox
            Left = 88
            Top = 296
            Width = 225
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicCampagnes
            ColorFiltered = clYellow
            MaxLength = 40
            TabOrder = 3
          end
        end
        object TS1Groupes: TTabSheet
          Caption = 'TS1Groupes'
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
            Caption = 'Cr'#233'ation des groupes de rubriques'
            TabOrder = 0
          end
          object GRGroupes: TDBControlGrid
            Left = 0
            Top = 88
            Width = 217
            Height = 217
            Cursor = crHandPoint
            BorderStyle = bsNone
            Color = clWhite
            DataSource = STOBGROUPEPUB
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
                FieldName = 'NOM'
                Visible = True
              end>
          end
          object GRVGroupes: TDBControlGridVert
            Left = 224
            Top = 72
            Width = 300
            Height = 249
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = STOBGROUPEPUB
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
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
          object NavigGroupes: TDBNavigator
            Left = 224
            Top = 48
            Width = 300
            Height = 25
            DataSource = STOBGROUPEPUB
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 3
            BeforeAction = NavigGroupesBeforeAction
          end
        end
        object TS2Rubriques: TTabSheet
          Caption = 'TS2Rubriques'
          ImageIndex = 1
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Choix des rubriques'
            TabOrder = 0
          end
          object TabCRubriques: TTabControlEx
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            Style = tsFlatButtons
            TabOrder = 1
            OnChange = TabCRubriquesChange
            OnChanging = TabCRubriquesChanging
            object SourceRubrique: TDoubleListBox
              Left = 24
              Top = 24
              Width = 473
              Height = 257
              Caption = 'Choix des rubriques'
              TabOrder = 0
              ButtonWidth = 22
              ListColor = clWindow
              VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
              MoveOptions = [moDblClick, moDragDrop, moWithButton]
              BorderStyle = bsNone
              ListBorderStyle = bsSingle
              OnRightChange = SourceRubriqueRightChange
              DeleteFromLeft = False
              DeleteFromRight = True
            end
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'ExpertTOBPUB'
    Panels = <
      item
        Control = GRGroupes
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
        Control = GRVGroupes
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
    Left = 224
    Top = 118
  end
  object TOB_PUB: TCtnHECTOB_PUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setTOB_PUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDRECORD = 0
    _02_IDAUTEUR = 0
    _07_LONGUEURMODULE = 100
    _08_LARGEURMODULE = 16
    _09_TAILLERADAR = 240
    _10_PUBLIC = False
    _11_IDCAMPAGNE = 0
    _13_FONTLIBELLEAXE.Charset = DEFAULT_CHARSET
    _13_FONTLIBELLEAXE.Color = clWindowText
    _13_FONTLIBELLEAXE.Height = -11
    _13_FONTLIBELLEAXE.Name = 'MS Sans Serif'
    _13_FONTLIBELLEAXE.Style = []
    _14_FONTVALEUR.Charset = DEFAULT_CHARSET
    _14_FONTVALEUR.Color = clWindowText
    _14_FONTVALEUR.Height = -11
    _14_FONTVALEUR.Name = 'MS Sans Serif'
    _14_FONTVALEUR.Style = []
    _15_TAILLEAXEX = 320
    _16_TAILLEAXEY = 240
    _17_MARGEAXERADAR = 0
    _18_DrawRadar = False
    PrepareDictionary = True
    Left = 64
    Top = 16
  end
  object setTOB_PUB: TCtnDataSet
    CtnObject = TOB_PUB
    Active = True
    Left = 96
    Top = 16
  end
  object STOB_PUB: TDataSource
    DataSet = setTOB_PUB
    Left = 136
    Top = 16
  end
  object LTOB_DONPUB: TCtnObjectList
    CtnMaster = MTOB_DONPUB
    CtnDetail = TOB_DONPUB
    ReadWrite = True
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 32
    Top = 184
  end
  object LTOB_VARPUB: TCtnObjectList
    CtnMaster = MTOB_VARPUB
    CtnDetail = TOB_VARPUB
    ReadWrite = True
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 32
    Top = 248
  end
  object TOB_DONPUB: TCtnHECTOB_DONPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LTOB_DONPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDOBJ = 0
    _03_IDRECORD = 0
    _04_IDORDRE = 0
    _05_IDRUBRIQUEPUBLICATION = 0
    _06_IDTYPEDONNEE = 0
    _17_IDTYPEMODULE = 0
    _21_AFFICHETEMOIN = False
    _24_AFFICHEVALEUR = False
    _27_RADAR = False
    PrepareDictionary = True
    CtnMasterSource = MTOB_DONPUB
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;'
    Left = 64
    Top = 198
  end
  object TOB_VARPUB: TCtnHECTOB_VARPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LTOB_VARPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _02_IDRECORD = 0
    _07_IDELEMENT = 0
    _08_ORDRETIRAGE = 0
    _10_Public = False
    PrepareDictionary = True
    CtnMasterSource = MTOB_VARPUB
    CtnMasterFields = 'IDPUBLICATION;'
    Left = 64
    Top = 262
  end
  object MTOB_DONPUB: TMasterCtnHECTOB_DONPUB
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = MTOBGROUPEPUB
    CtnMasterFields = 'IDPUBLICATION;IDGROUPEDONNEE;'
    CtnList = LTOB_DONPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    Left = 64
    Top = 166
  end
  object MTOB_VARPUB: TMasterCtnHECTOB_VARPUB
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOB_PUB
    CtnMasterFields = 'IDPUBLICATION;'
    CtnList = LTOB_VARPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    Left = 64
    Top = 230
  end
  object MTOBGROUPEPUB: TMasterCtnHECTOBGROUPEPUB
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TOB_PUB
    CtnMasterFields = 'IDPUBLICATION;'
    CtnList = LTOB_GROUPEPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    Left = 40
    Top = 52
  end
  object LTOB_GROUPEPUB: TCtnObjectList
    CtnMaster = MTOBGROUPEPUB
    CtnDetail = TOBGROUPEPUB
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 8
    Top = 72
  end
  object TOBGROUPEPUB: TCtnHECTOBGROUPEPUB
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SETTOBGROUPEPUB
    CtnParentList = LTOB_GROUPEPUB
    ReadWrite = True
    _00_IDPUBLICATION = 0
    _01_IDGROUPEDONNEE = 0
    _02_IDRECORD = 0
    _10_PUBLIC = False
    _18_COULEUR = clBlack
    _19_COULEURFOND = clBlack
    _20_COULEURSUPERPOSITION = clBlack
    _21_AFFICHETEMOIN = False
    _22_COULEURTEMOIN = clBlack
    _23_AFFICHEVALEUR = False
    _24_AFFICHEVALEUR = False
    _26_NBDECIMALETEXTE = 0
    _28_COULEURAXERADAR = clBlack
    _29_GRADUATIONAXERADAR = 0
    _30_FONTVALEUR.Charset = DEFAULT_CHARSET
    _30_FONTVALEUR.Color = clWindowText
    _30_FONTVALEUR.Height = -11
    _30_FONTVALEUR.Name = 'MS Sans Serif'
    _30_FONTVALEUR.Style = []
    PrepareDictionary = True
    CtnMasterSource = MTOBGROUPEPUB
    CtnMasterFields = 'IDPUBLICATION;'
    Left = 40
    Top = 84
  end
  object SETTOBGROUPEPUB: TCtnDataSet
    CtnObject = TOBGROUPEPUB
    Active = True
    AfterInsert = SETTOBGROUPEPUBAfterInsert
    AfterPost = SETTOBGROUPEPUBAfterPost
    BeforeDelete = SETTOBGROUPEPUBBeforeDelete
    AfterDelete = SETTOBGROUPEPUBAfterDelete
    Left = 40
    Top = 112
  end
  object STOBGROUPEPUB: TDataSource
    DataSet = SETTOBGROUPEPUB
    Left = 72
    Top = 110
  end
  object ExpertManager: TExpertManager
    BtnSuite = btn_neste
    BtnPreced = btn_forrige
    BtnOk = btn_ok
    BtnCancel = btn_avbtyt
    PageControl = PC
    OnChanging = ExpertManagerChanging
    OnBeforeNext = ExpertManagerBeforeNext
    Left = 24
    Top = 304
  end
  object QVar: TpFIBDataSet
    SelectSQL.Strings = (
      'select tob.nom from hectob50 tob,hecven50 ven'
      'where '
      '  tob.identobj=ven.identobj and ven.idcampagne = ?idcampagne')
    Left = 152
    Top = 174
  end
end
