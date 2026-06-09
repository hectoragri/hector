inherited DetEXP: TDetEXP
  Left = 652
  Top = 283
  Caption = ' R'#233'f'#233'rences exploitation'
  ClientHeight = 443
  ClientWidth = 440
  OldCreateOrder = True
  ExplicitWidth = 456
  ExplicitHeight = 482
  PixelsPerInch = 96
  TextHeight = 13
  object JvNetscapeSplitter1: TJvNetscapeSplitter [0]
    Left = 0
    Top = 241
    Width = 440
    Height = 10
    Cursor = crVSplit
    Align = alTop
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
    ExplicitTop = 73
    ExplicitWidth = 370
  end
  inherited Bord: TPanel
    Width = 440
    ExplicitWidth = 440
    inherited Wizard1: TWizard
      Width = 251
      ExplicitLeft = 216
      ExplicitWidth = 251
    end
    inherited Indic: TLabel
      Width = 128
      Caption = 'EXPLOITATION'
      ExplicitWidth = 128
    end
    inherited DBText1: TDBText
      Left = 300
      ExplicitLeft = 300
    end
  end
  object PanelGRExp: TPanel [2]
    Left = 0
    Top = 26
    Width = 440
    Height = 215
    Align = alTop
    Caption = 'PanelGRExp'
    TabOrder = 1
    object GrEXP: TDBControlGridVert
      Left = 1
      Top = 1
      Width = 438
      Height = 144
      Align = alTop
      BorderStyle = bsNone
      Color = clWhite
      ColumnProportion = 50
      DataSource = MADExp.SEXPBaseEXP
      DefaultDrawing = False
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
      ParentFont = False
      ReadOnly = True
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = [fsBold]
      OnCellClick = GrEXPCellClick
      AutoCreateControls = True
      UseHistoryCombobox = True
      ColorReadOnly = clWindow
      OnCloseUp = GrEXPCloseUp
    end
    object GRUsage: TDBControlGrid
      Left = 1
      Top = 170
      Width = 438
      Height = 44
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      DataSource = MADExp.DSExp_usage
      DefaultDrawing = False
      DrawingStyle = gdsGradient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clBlack
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
      ParentFont = False
      ReadOnly = True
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
      SelectColumnsDialogStrings.OK = '&OK'
      SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
      CanDelete = False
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
          FieldName = 'IdUsage'
          Width = 425
          Visible = True
        end>
    end
    object NavigUsageExp: TJvDBNavigator
      Left = 1
      Top = 145
      Width = 438
      Height = 25
      DataSource = MADExp.DSExp_usage
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Kind = dbnHorizontal
      TabOrder = 2
      Visible = False
    end
  end
  object PCExploitation: TPageControlEx [3]
    Left = 0
    Top = 251
    Width = 440
    Height = 192
    ActivePage = TSEssais
    Align = alClient
    MultiLine = True
    TabHeight = 0
    TabOrder = 2
    OnChange = PCExploitationChange
    object TSAdresseExploitation: TTabSheet
      Caption = 'Adresse Exploitation'
      object GrAex: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 440
        Height = 172
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADExp.SADRBaseEXP
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnEnter = GrAexEnter
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        OnCloseUp = GrEXPCloseUp
      end
    end
    object TSAdresseIndemnite: TTabSheet
      Caption = 'Adresse Indemnit'#233
      ImageIndex = 1
      object GrAI: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 440
        Height = 172
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MADExp.SADRIBaseEXP
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnEnter = GrAIEnter
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
      end
    end
    object TabSheet1: TTabSheet
      Caption = 'Parcelles'
      ImageIndex = 2
      object grPar: TDBControlGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 172
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        DataSource = MADExp.SParBase
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        ClearSelection = False
        MultiSelect = True
        AutoSizeColumns = True
        AutoSizeColumnIndex = 2
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        AutoSizeRows = False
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
            FieldName = 'IdentObjPar'
            ReadOnly = False
            Width = 96
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Annee'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nom'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IdTopologie'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Cadastre'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Description'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Commune'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Surface'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IdOrientation'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IdPente'
            Visible = True
          end>
      end
    end
    object TSEssais: TTabSheet
      Caption = 'Essais'
      ImageIndex = 3
      object grEssais: TDBControlGrid
        Left = 0
        Top = 0
        Width = 440
        Height = 172
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        DataSource = MADExp.SDBIB
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        ClearSelection = False
        MultiSelect = True
        AutoSizeColumns = True
        AutoSizeColumnIndex = 4
        SelectColumnsDialogStrings.Caption = 'Select columns'
        SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
        SelectColumnsDialogStrings.OK = '&OK'
        SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
        EditControls = <>
        AutoSizeRows = False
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
            FieldName = 'Annee'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CodeProtocole'
            Title.Caption = 'Protocole'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CodeImplantation'
            Title.Caption = 'Implantation'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CodeRegion'
            Title.Caption = 'R'#233'gion'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TypeExperimentation'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TypeEssai'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Parcelle'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateSemis'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DateRecolte'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'DetEXP'
    Panels = <
      item
        Control = GrAex
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = GrAI
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PanelGRExp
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
        Control = GrEXP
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
        Control = GRUsage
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
        Control = grPar
        SavePosition = True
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
        Control = grEssais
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
        Control = PCExploitation
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end>
  end
end
