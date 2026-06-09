inherited ExpertDictionnaire: TExpertDictionnaire
  Caption = 'Assistant cr'#233'ation dictionnaire'
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Caption = 'Cr'#233'ation d'#39'un dictionnaire virtuel'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object grDic: TDBControlGridVert
            Left = 32
            Top = 216
            Width = 761
            Height = 241
            BorderStyle = bsNone
            ColumnProportion = 50
            DataSource = sDID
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
            OnCloseUp = grDicCloseUp
          end
          object cbLangSource2: TComboBox
            Left = 208
            Top = 47
            Width = 585
            Height = 21
            Enabled = False
            TabOrder = 2
            Text = 'cbLangSource2'
            Visible = False
            OnChange = cbLangSource2Change
          end
          object chkTranslationDic: TCheckBox
            Left = 32
            Top = 47
            Width = 97
            Height = 17
            Caption = 'Translation'
            TabOrder = 3
            Visible = False
            OnClick = chkTranslationDicClick
          end
          object cbLangSource: TDicComboBox
            Left = 223
            Top = 132
            Width = 570
            Height = 21
            Complete = True
            MinLengthComplete = 0
            OnCloseUp = cbLangSource2Change
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDiclangue
            LCID = 1036
            ColorFiltered = clYellow
            Enabled = False
            MaxLength = 40
            TabOrder = 4
            Text = 'cbLangSource'
          end
          object rgOptions: TRadioGroup
            Left = 32
            Top = 56
            Width = 169
            Height = 137
            Caption = ' Options'
            ItemIndex = 0
            Items.Strings = (
              'Nouveau dictionnaire'
              'Dictionnaire virtuel'
              'Dictionnaire traduction'
              'Nouvelle culture')
            TabOrder = 5
            OnClick = rgOptionsClick
          end
          object cbCultureSource: TDicComboBox
            Left = 223
            Top = 159
            Width = 570
            Height = 21
            Complete = True
            MinLengthComplete = 0
            OnCloseUp = cbCultureSourceCloseUp
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicCulture
            LCID = 1036
            ColorFiltered = clYellow
            Enabled = False
            MaxLength = 40
            TabOrder = 6
            Text = 'cbLangSource'
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grDic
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
    Left = 320
    Top = 54
  end
  object DID: TCtnHECDID501
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdObj = 0
    _01_LcId = 0
    _03_IdCulture = 0
    _07_OrdreAlpha = False
    _12_IdObjSource = 0
    _14_SaufDetail = False
    _15_Actif = False
    PrepareDictionary = True
    _09_IdRecord = 0
    Left = 200
    Top = 56
  end
  object setDID: TCtnDataSet
    CtnObject = DID
    Active = True
    Left = 240
    Top = 56
  end
  object sDID: TDataSource
    DataSet = setDID
    Left = 280
    Top = 56
  end
  object DIDLang: TCtnHECDID501
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdObj = 0
    _01_LcId = 0
    _03_IdCulture = 0
    _07_OrdreAlpha = False
    _12_IdObjSource = 0
    _14_SaufDetail = False
    _15_Actif = False
    PrepareDictionary = True
    _09_IdRecord = 0
    Left = 528
    Top = 80
  end
  object LDic: TCtnObjectList
    CtnMaster = DIDLang
    CtnDetail = DIC
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 488
    Top = 104
  end
  object DIC: TCtnHECDIC501
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCId = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    _06_IdOrdre = 0
    _10_IdRecord = 0
    _16_IdUnite = 0
    _17_Visible = False
    _18_IdSousDictionnaire = 0
    _19_IdSociete = 0
    PrepareDictionary = True
    CtnMasterSource = DIDLang
    CtnMasterFields = 'IdObj;lcid;'
    Left = 528
    Top = 136
  end
  object Synonymes: TCtnHecdicmemodetail
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    _00_IdDictionnaire = 0
    _01_LCID = 0
    _02_IdCulture = 0
    _04_IdElement = 0
    _06_IdRecord = 0
    PrepareDictionary = True
    CtnMasterSource = DIC
    CtnMasterFields = 'IdDictionnaire;lcid;IdElement;'
    Left = 592
    Top = 136
  end
end
