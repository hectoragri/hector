inherited ExpertENR: TExpertENR
  Left = 275
  Top = 196
  Caption = 'Cr'#233'ation d'#39'un engrais'
  OldCreateOrder = True
  ExplicitWidth = 637
  ExplicitHeight = 393
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Caption = 'Cr'#233'ation d'#39'un nouvel engrais ou amendement'
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          object Label1: TLabel [0]
            Left = 291
            Top = 264
            Width = 213
            Height = 13
            Caption = 'Page suivante : Variantes de composition --->'
          end
          inherited Haut0: TPanel
            Caption = 'Identification de l'#39'engrais'
          end
          object gr: TDBControlGridVert
            Left = 16
            Top = 72
            Width = 505
            Height = 161
            Color = clWhite
            ColumnProportion = 50
            DataSource = sENR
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
            OnCloseUp = grCloseUp
          end
        end
        object TBDNR: TTabSheet
          Caption = 'Caract'#233'ristiques'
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
            Caption = 'Caract'#233'ristiques techniques et variantes'
            TabOrder = 0
          end
          object NAVIG: TDBNavigator
            Left = 0
            Top = 99
            Width = 523
            Height = 18
            DataSource = SDNR
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Align = alBottom
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 1
            BeforeAction = NAVIGBeforeAction
          end
          object Gr2: TDBControlGrid
            Left = 0
            Top = 117
            Width = 523
            Height = 205
            Cursor = crHandPoint
            Align = alBottom
            BorderStyle = bsNone
            Color = clWhite
            DataSource = SDNR
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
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
            OnCloseUp = Gr2CloseUp
            EnterMovekey = True
          end
        end
      end
      inherited Bas: TPanel
        inherited ToolBar1: TToolBar
          inherited btn_neste: TSpeedButton
            Hint = 'Renseigner les caract'#233'ristiques et la composition'
            ParentShowHint = False
            ShowHint = True
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = gr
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
        Control = Gr2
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
    Left = 32
    Top = 198
  end
  object ENR: TCtnHECENR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setENR
    CtnList = LDNR
    ReadWrite = True
    _02_IdAmendement = 0
    _03_IdRecord = 0
    _04_IdTypeAmendement = 0
    _06_IdSociete = 0
    _07_IdEngrais = 0
    _20_IdUnite = 0
    PrepareDictionary = True
    Left = 48
    Top = 48
  end
  object DNR: TCtnHECDNR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDNR
    CtnParentList = LDNR
    ReadWrite = True
    _02_IdAmendement = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    _05_IdOrdre = 0
    _06_IdElement = 0
    _08_IdUnite = 0
    _09_IdElement_Ferti = 0
    PrepareDictionary = True
    CtnMasterSource = ENR
    CtnMasterFields = 'IdAmendement;'
    Left = 48
    Top = 120
  end
  object LDNR: TCtnObjectList
    CtnMaster = ENR
    CtnDetail = DNR
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 16
    Top = 80
  end
  object setENR: TCtnDataSet
    CtnObject = ENR
    Active = True
    Left = 80
    Top = 48
  end
  object sENR: TDataSource
    DataSet = setENR
    Left = 112
    Top = 48
  end
  object SDNR: TDataSource
    DataSet = setDNR
    Left = 112
    Top = 120
  end
  object setDNR: TCtnDataSet
    CtnObject = DNR
    Active = True
    Left = 80
    Top = 120
  end
end
