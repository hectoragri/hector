inherited detDictionnaires: TdetDictionnaires
  Caption = 'detDictionnaires'
  ClientHeight = 525
  ClientWidth = 913
  OldCreateOrder = True
  OnCreate = FormCreate
  ExplicitWidth = 929
  ExplicitHeight = 564
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 913
    TabOrder = 1
    ExplicitWidth = 913
    inherited Wizard1: TWizard
      Left = 297
      Width = 616
      ExplicitLeft = 216
      ExplicitWidth = 188
    end
    inherited Indic: TLabel
      Left = 324
      Top = 1
      Width = 205
      Caption = 'Gestion des dictionnaires'
      ExplicitLeft = 324
      ExplicitTop = 1
      ExplicitWidth = 205
    end
    inherited DBText1: TDBText
      Width = 6
      DataField = 'Description'
      DataSource = MADDic.sDID
      ExplicitWidth = 6
    end
    inherited Commandes: TToolBar
      Width = 297
      ExplicitWidth = 297
      object btnExporterCSV: TToolButton
        Left = 189
        Top = 0
        Hint = 'Copie dans lz presse-papier le contenu du dictionnaire'
        Caption = 'btnExporterCSV'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExporterCSVClick
      end
      object btnImporter: TToolButton
        Left = 216
        Top = 0
        Hint = 'Importer une liste de synonymes'
        Caption = 'btnImporter'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImporterClick
      end
      object btnAjoutItems: TToolButton
        Left = 243
        Top = 0
        Hint = 'Ajout d'#39'une liste d'#39'items'
        Caption = 'btnAjoutItems'
        ImageIndex = 27
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAjoutItemsClick
      end
      object btnExportMongodb: TToolButton
        Left = 270
        Top = 0
        Hint = 'Export mongoDB'
        Caption = 'btnExportMongodb'
        ImageIndex = 33
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportMongodbClick
      end
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 913
    Height = 499
    Align = alClient
    BevelEdges = []
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 0
    object dfsSplitter1: TJvNetscapeSplitter
      Left = 0
      Top = 113
      Width = 913
      Height = 9
      Cursor = crVSplit
      Align = alTop
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
    end
    object grDid: TDBControlGridVert
      Left = 0
      Top = 0
      Width = 913
      Height = 113
      Align = alTop
      BorderStyle = bsNone
      ColumnProportion = 50
      DataSource = MADDic.sDID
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
      OnCloseUp = grDidCloseUp
    end
    object pc: TPageControlEx
      Left = 0
      Top = 122
      Width = 913
      Height = 377
      ActivePage = TSGestionElement
      Align = alClient
      TabHeight = 0
      TabOrder = 1
      object TSGestionElement: TTabSheet
        Caption = 'TSGestionElement'
        TabVisible = False
        object PanelDic: TPanel
          Left = 0
          Top = 0
          Width = 905
          Height = 373
          Align = alClient
          BevelEdges = []
          BevelOuter = bvNone
          TabOrder = 0
          object PanelDicGauche: TPanel
            Left = 0
            Top = 0
            Width = 905
            Height = 373
            Align = alClient
            BevelEdges = []
            BevelOuter = bvNone
            TabOrder = 0
            object JvNetscapeSplitter2: TJvNetscapeSplitter
              Left = 0
              Top = 182
              Width = 905
              Height = 10
              Cursor = crVSplit
              Align = alTop
              Maximized = False
              Minimized = False
              ButtonCursor = crDefault
            end
            object PanelDicDetail: TPanel
              Left = 0
              Top = 192
              Width = 905
              Height = 181
              Align = alClient
              BevelEdges = []
              BevelOuter = bvNone
              TabOrder = 0
              object JvNetscapeSplitter1: TJvNetscapeSplitter
                Left = 289
                Top = 0
                Height = 181
                Align = alLeft
                Maximized = False
                Minimized = False
                ButtonCursor = crDefault
                ExplicitLeft = 1
                ExplicitTop = 222
                ExplicitHeight = 370
              end
              object grDicdetail: TDBControlGridVert
                Left = 299
                Top = 0
                Width = 606
                Height = 181
                Align = alClient
                BorderStyle = bsNone
                ColumnProportion = 50
                DataSource = MADDic.sDIC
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
              object PCDetail: TPageControlEx
                Left = 0
                Top = 0
                Width = 289
                Height = 181
                ActivePage = TSSynonymes
                Align = alLeft
                TabHeight = 0
                TabOrder = 1
                object tsCategorie: TTabSheet
                  Caption = 'Cat'#233'gories'
                  ImageIndex = 3
                  ExplicitTop = 0
                  ExplicitWidth = 0
                  ExplicitHeight = 0
                  object ChoixCategories: TDoubleDicListBox
                    Left = 0
                    Top = 0
                    Width = 289
                    Height = 161
                    Align = alClient
                    TabOrder = 0
                    ButtonWidth = 22
                    ListColor = clWindow
                    VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
                    MoveOptions = [moDblClick, moDragDrop, moWithButton]
                    BorderStyle = bsNone
                    ListBorderStyle = bsSingle
                    DeleteFromLeft = True
                    DeleteFromRight = True
                    LeftDictionary = diDicVide
                    RightDictionary = diDicVide
                  end
                end
                object TSSynonymes: TTabSheet
                  Caption = 'Synonymes'
                  ImageIndex = 2
                  object MemoSynonymes: TDBMemo
                    Left = 0
                    Top = 0
                    Width = 289
                    Height = 161
                    Align = alClient
                    BevelInner = bvNone
                    BevelOuter = bvNone
                    BorderStyle = bsNone
                    DataField = 'Memo'
                    DataSource = MADDic.sDIC
                    TabOrder = 0
                  end
                end
                object TSSousDictionnaire: TTabSheet
                  Caption = 'Sous dictionnaire'
                  ExplicitTop = 0
                  ExplicitWidth = 0
                  ExplicitHeight = 0
                  object lbSousDictionnaire: TDicListBox
                    Left = 0
                    Top = 0
                    Width = 289
                    Height = 161
                    Align = alClient
                    BorderStyle = bsNone
                    ItemHeight = 13
                    TabOrder = 0
                    UseSoap = False
                    TypeLibelle = tlLibelle
                    Dictionary = diDicVide
                    ColorFiltered = clYellow
                    LCID = 1036
                  end
                end
                object TSAgroEdi: TTabSheet
                  Caption = 'Codes Agro Edi'
                  ImageIndex = 4
                  ExplicitTop = 0
                  ExplicitWidth = 0
                  ExplicitHeight = 0
                  object grAgroEdi: TDBControlGrid
                    Left = 0
                    Top = 25
                    Width = 289
                    Height = 136
                    Cursor = crHandPoint
                    Align = alClient
                    DataSource = MADDic.sAgroEdi
                    DefaultDrawing = False
                    DrawingStyle = gdsGradient
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clBlack
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
                    EnterMovekey = True
                  end
                  object NavAgroEdi: TDBNavigator
                    Left = 0
                    Top = 0
                    Width = 289
                    Height = 25
                    DataSource = MADDic.sAgroEdi
                    VisibleButtons = [nbInsert, nbDelete, nbPost, nbCancel, nbRefresh]
                    Align = alTop
                    TabOrder = 1
                    BeforeAction = NavAgroEdiBeforeAction
                  end
                end
                object TSTexteLong: TTabSheet
                  Caption = 'Texte Long'
                  ImageIndex = 1
                  ExplicitTop = 0
                  ExplicitWidth = 0
                  ExplicitHeight = 0
                  object MemoTexteLong: TDBMemo
                    Left = 0
                    Top = 0
                    Width = 289
                    Height = 161
                    Align = alClient
                    BevelInner = bvNone
                    BevelOuter = bvNone
                    BorderStyle = bsNone
                    TabOrder = 0
                  end
                end
              end
            end
            object PaneldicHaut: TPanel
              Left = 0
              Top = 0
              Width = 905
              Height = 182
              Align = alTop
              BevelEdges = []
              BevelOuter = bvNone
              TabOrder = 1
              object DBNavigDic: TDBNavigator
                Left = 0
                Top = 0
                Width = 905
                Height = 25
                DataSource = MADDic.sDIC
                VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
                Align = alTop
                Flat = True
                TabOrder = 0
              end
              object grDic: TDBControlGrid
                Left = 0
                Top = 25
                Width = 905
                Height = 157
                Cursor = crHandPoint
                Align = alClient
                BorderStyle = bsNone
                DataSource = MADDic.sDIC
                DefaultDrawing = False
                DrawingStyle = gdsGradient
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clBlack
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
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
                BevelInner = bvNone
                BevelOuter = bvNone
                AutoSizeColumns = True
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
                OnBeforePast = grDicBeforePast
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'Visible'
                    Width = 28
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'IdElement'
                    Width = 77
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'Libelle'
                    Width = 420
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'LibelleReduit'
                    Width = 53
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'IdUnite'
                    Width = 67
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'IdSousDictionnaire'
                    Width = 71
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'IdSociete'
                    Width = 45
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'AgroEdi'
                    Width = 53
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'IdOrdre'
                    Width = 70
                    Visible = True
                  end>
              end
            end
          end
        end
      end
      object TSChoixElement: TTabSheet
        Caption = 'TSChoixElement'
        ImageIndex = 1
        TabVisible = False
        ExplicitLeft = 0
        ExplicitWidth = 0
        ExplicitHeight = 0
        object ChoixElements: TDoubleListBox
          Left = 0
          Top = 0
          Width = 905
          Height = 373
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          TabOrder = 0
          ButtonWidth = 22
          ListColor = clWindow
          VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
          MoveOptions = [moDblClick, moDragDrop, moWithButton]
          BorderStyle = bsNone
          ListBorderStyle = bsNone
          DeleteFromLeft = True
          DeleteFromRight = True
          ReadOnly = False
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grDid
        SavePosition = True
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = lbSousDictionnaire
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
        Control = PanelDicGauche
        SavePosition = True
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
        Control = ChoixElements
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PanelDicDetail
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PCDetail
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grDicdetail
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grDic
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = DBNavigDic
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = JvNetscapeSplitter1
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = MemoSynonymes
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = MemoTexteLong
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = ChoixCategories
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grAgroEdi
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = NavAgroEdi
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = JvNetscapeSplitter2
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PanelDic
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PaneldicHaut
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = btnAjoutItems
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = btnImporter
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 344
    Top = 216
  end
end
