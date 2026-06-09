inherited DetDeshTribu: TDetDeshTribu
  Left = 312
  Top = 142
  Caption = 'Choix des traitements disponibles pour Betsy'
  ClientHeight = 364
  ClientWidth = 711
  OldCreateOrder = True
  ExplicitWidth = 727
  ExplicitHeight = 402
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 711
    ExplicitWidth = 711
    inherited Wizard1: TWizard
      Left = 0
      Width = 711
      ExplicitLeft = 0
      ExplicitWidth = 719
    end
    inherited Indic: TLabel
      Width = 41
      Caption = 'Tribu'
      ExplicitWidth = 41
    end
    inherited DBText1: TDBText
      DataField = 'NomTribu'
      DataSource = MADDesh.SBDeshIBU
    end
    inherited Commandes: TToolBar
      Align = alNone
    end
  end
  object PC1: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 711
    Height = 338
    ActivePage = TSListeTraitement
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PC1Change
    OnChanging = PC1Changing
    object TSListeTraitement: TTabSheet
      Caption = 'Selection traitement'
      ImageIndex = 2
      object PupMain: TPanel
        Left = 0
        Top = 0
        Width = 711
        Height = 207
        Align = alTop
        BevelOuter = bvNone
        Caption = 'PupMain'
        TabOrder = 0
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 711
          Height = 16
          Align = alTop
          BevelOuter = bvNone
          Caption = 'Liste des traitements de votre r'#233'gion'
          Color = clLime
          TabOrder = 0
        end
        object grSelMelRegion: TDBControlGrid
          Left = 0
          Top = 16
          Width = 711
          Height = 191
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          DataSource = MADDesh.SSelMelRegion
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
          ParentFont = False
          TabOrder = 1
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
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'SELECTED'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'MELRED'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EFFICACITE'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SELECTIVITE'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IDTRAITEMENT'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NomStadeMax'
              ReadOnly = True
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NomStadeMin'
              ReadOnly = True
              Visible = True
            end>
        end
      end
      object PdownMain: TPanel
        Left = 0
        Top = 211
        Width = 711
        Height = 107
        Align = alClient
        BevelOuter = bvNone
        Caption = 'PdownMain'
        TabOrder = 1
        object Panel6: TPanel
          Left = 0
          Top = 0
          Width = 711
          Height = 16
          Align = alTop
          BevelOuter = bvNone
          Caption = 'Liste des traitements propos'#233's par Paris'
          Color = clLime
          TabOrder = 0
        end
        object GrSelMelParis: TDBControlGrid
          Left = 0
          Top = 16
          Width = 711
          Height = 91
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          DataSource = MADDesh.SSelMelParis
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
          ParentFont = False
          TabOrder = 1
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
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'SELECTED'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'MELRED'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'EFFICACITE'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'SELECTIVITE'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IDTRAITEMENT'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NomStadeMax'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'NomStadeMin'
              Visible = True
            end>
        end
      end
      object JPSplitter3: TJPSplitter
        Left = 0
        Top = 207
        Width = 711
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = PupMain
        RightBottomControl = PdownMain
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSOneTraitement: TTabSheet
      Caption = 'Edition traitement'
      ImageIndex = 2
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 711
        Height = 166
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel1'
        TabOrder = 0
        object grBETDESH: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 711
          Height = 166
          Align = alClient
          BorderStyle = bsNone
          ColumnProportion = 50
          DataSource = MADDesh.SBETDES
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          AutoCreateControls = True
          UseHistoryCombobox = True
          ColorReadOnly = clWindow
          Columns = <
            item
              Expanded = False
              FieldName = 'IDENTOBJ'
              ReadOnly = True
              Visible = True
              ScrollBars = ssVertical
            end
            item
              Expanded = False
              FieldName = 'DATECREATION'
              ReadOnly = True
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IdTypDes'
              ReadOnly = True
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDTRIBU'
              ReadOnly = True
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'IDTRAITEMENT'
              ReadOnly = True
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'EFFICACITE'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'SELECTIVITE'
              Visible = True
              ScrollBars = ssNone
            end
            item
              Expanded = False
              FieldName = 'Commentaire'
              Lines = 5
              Visible = True
              ScrollBars = ssNone
            end>
        end
      end
      object JPSplitter1: TJPSplitter
        Left = 0
        Top = 166
        Width = 711
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = Panel2
        RightBottomControl = Panel3
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
        ExplicitWidth = 719
      end
      object Panel3: TPanel
        Left = 0
        Top = 170
        Width = 711
        Height = 148
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel2'
        TabOrder = 2
        ExplicitWidth = 719
        ExplicitHeight = 159
        object DBNavigPRO: TDBNavigator
          Left = 0
          Top = 0
          Width = 719
          Height = 18
          DataSource = MADDesh.SPRO
          VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
          Align = alTop
          Flat = True
          TabOrder = 0
        end
        object grPRO: TDBControlGrid
          Left = 0
          Top = 18
          Width = 719
          Height = 141
          Cursor = crHandPoint
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          DataSource = MADDesh.SPRO
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
          ParentFont = False
          TabOrder = 1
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
          EnterMovekey = True
          Columns = <
            item
              Expanded = False
              FieldName = 'IdTypeProduit'
              ReadOnly = True
              Visible = False
            end
            item
              Expanded = False
              FieldName = 'IdProduit'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Dose'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'IdUnite'
              Visible = True
            end>
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetDeshTribu'
    Panels = <
      item
        Control = grSelMelRegion
        SavePosition = False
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
        Control = GrSelMelParis
        SavePosition = False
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
        Control = PupMain
        SavePosition = True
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
        Control = grBETDESH
        SavePosition = False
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
        Control = grPRO
        SavePosition = False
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
        Control = Panel2
        SavePosition = True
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
        Control = Panel3
        SavePosition = False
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
        Control = DBNavigPRO
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 376
    Top = 328
  end
end
