inherited ExpertTPR: TExpertTPR
  Left = 297
  Top = 185
  Caption = 'ExpertTPR'
  OldCreateOrder = True
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Caption = 'Cr'#233'ation d'#39'un nouveau produit phytosanitaire'
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Height = 33
            Caption = 'Cr'#233'ation d'#39'un nouveau produit'
            ExplicitHeight = 33
          end
          object DBControlGridVert1: TDBControlGridVert
            Left = 168
            Top = 63
            Width = 465
            Height = 394
            Color = clWhite
            ColumnProportion = 50
            DataSource = sTPR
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
            OnCloseUp = DBControlGridVert1CloseUp
            Columns = <
              item
                Expanded = False
                FieldName = 'NOM'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'NOMPROVISOIRE'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'LibelleReduit'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'NODOSSIERITB'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'IDTYPEPRODUIT'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDFORMULATION'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'DOSE'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'IDUNITEUSAGE'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDFABRICANT'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDDISTRIBUTEUR'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'ANNEEHOMOLOGATION'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'REHOMOLOGATION'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'ARREtCOMMERCIALISATION'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'ARREtUtilisation'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'APV'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDPRODUITReference'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'Internet'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'Betsy'
                Visible = True
                ScrollBars = ssVertical
              end
              item
                Expanded = False
                FieldName = 'VisibleDictionnaire'
                Visible = True
                ScrollBars = ssVertical
              end>
          end
        end
        object tabMatiereActive: TTabSheet
          Caption = 'Mati'#232're active'
          ImageIndex = 1
          TabVisible = False
          object NAVIG: TDBNavigator
            Left = 0
            Top = 33
            Width = 818
            Height = 18
            DataSource = SMAC
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Align = alTop
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 0
          end
          object GR1: TDBControlGrid
            Left = 0
            Top = 51
            Width = 818
            Height = 424
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            DataSource = SMAC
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
            TitleFont.Style = [fsBold]
            ClearSelection = False
            MultiSelect = True
            AutoSizeColumns = True
            AutoSizeColumnIndex = 0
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
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 818
            Height = 33
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Composition du produit'
            TabOrder = 2
          end
        end
        object tabUsage: TTabSheet
          Caption = 'Usage'
          ImageIndex = 2
          TabVisible = False
          object GR2: TDBControlGrid
            Left = 0
            Top = 51
            Width = 818
            Height = 424
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            DataSource = sUSA
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            ClearSelection = False
            MultiSelect = True
            AutoSizeColumns = True
            AutoSizeColumnIndex = 0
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
          object NAVIG2: TDBNavigator
            Left = 0
            Top = 33
            Width = 818
            Height = 18
            DataSource = sUSA
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Align = alTop
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 1
          end
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 818
            Height = 33
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Utilisation du produit'
            TabOrder = 2
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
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
      end
      item
        Control = GR1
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
        Control = GR2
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
  end
  object TPR: TCtnHECTPR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IDRECORD = 0
    _02_IDELEMENT = 0
    _03_IDTYPEPRODUIT = 0
    _07_IDFABRICANT = 0
    _08_IDDISTRIBUTEUR = 0
    _09_IDFORMULATION = 0
    _14_IDUNITEUSAGE = 0
    _15_IDUTILISATION = 0
    _16_IDUSAGEBETTERAVE = 0
    _17_Internet = False
    _19_IDPRODUITReference = 0
    _21_Betsy = False
    _24_VisibleDictionnaire = False
    PrepareDictionary = True
    Left = 40
    Top = 72
  end
  object setTPR: TCtnDataSet
    CtnObject = TPR
    Active = True
    Left = 40
    Top = 104
  end
  object sTPR: TDataSource
    DataSet = setTPR
    Left = 40
    Top = 136
  end
  object MUSA: TMasterCtnHECUSA50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TPR
    CtnMasterFields = 'IDENTOBJ;'
    CtnList = LUSA
    ReadWrite = True
    Left = 72
    Top = 200
  end
  object LUSA: TCtnObjectList
    CtnMaster = MUSA
    CtnDetail = USA
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 40
    Top = 224
  end
  object USA: TCtnHECUSA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LUSA
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDORDRE = 0
    _04_IDCULTURE = 0
    _05_IDTYPEENNEMI = 0
    _06_IDENNEMI = 0
    _07_IDSTADE = 0
    _09_IDUNITE = 0
    PrepareDictionary = False
    CtnMasterSource = MUSA
    CtnMasterFields = 'IDENTOBJ;'
    Left = 72
    Top = 256
  end
  object setUSA: TCtnDataSet
    CtnObject = USA
    Active = True
    Left = 104
    Top = 256
  end
  object sUSA: TDataSource
    DataSet = setUSA
    Left = 136
    Top = 256
  end
  object MMAC: TMasterCtnHECMAC50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterSource = TPR
    CtnMasterFields = 'IDENTOBJ;'
    CtnList = LMAC
    ReadWrite = True
    Left = 128
    Top = 136
  end
  object LMAC: TCtnObjectList
    CtnMaster = MMAC
    CtnDetail = MAC
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 96
    Top = 152
  end
  object MAC: TCtnHECMAC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LMAC
    ReadWrite = True
    _01_IDOBJ = 0
    _02_IDRECORD = 0
    _03_IDMATIEREACTIVE = 0
    _06_IDUNITE = 0
    PrepareDictionary = False
    CtnMasterSource = MMAC
    CtnMasterFields = 'IDENTOBJ;'
    Left = 128
    Top = 184
  end
  object setMAC: TCtnDataSet
    CtnObject = MAC
    Active = True
    Left = 160
    Top = 184
  end
  object SMAC: TDataSource
    DataSet = setMAC
    Left = 192
    Top = 184
  end
end
