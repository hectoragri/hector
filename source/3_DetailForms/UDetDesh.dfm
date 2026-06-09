inherited detDesh: TdetDesh
  Left = 403
  Top = 137
  Caption = 'Modification du traitement'
  ClientHeight = 479
  ClientWidth = 565
  OldCreateOrder = True
  ExplicitWidth = 581
  ExplicitHeight = 517
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 565
    ExplicitWidth = 565
    inherited Wizard1: TWizard
      Width = 376
      ExplicitWidth = 384
    end
    inherited Indic: TLabel
      Width = 41
      Caption = 'Tribu'
      ExplicitWidth = 41
    end
    inherited DBText1: TDBText
      DataField = 'Tribu'
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 565
    Height = 166
    Align = alTop
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    object grBETDESH: TDBControlGridVert
      Left = 0
      Top = 0
      Width = 565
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
          FieldName = 'IDOBJLOC'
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
  object JPSplitter1: TJPSplitter [2]
    Left = 0
    Top = 192
    Width = 565
    Height = 4
    Cursor = crVSplit
    Orientation = soHorizontal
    LeftTopControl = Panel1
    RightBottomControl = Panel2
    LeftTopMargin = 20
    RightBottomMargin = 20
    BevelInner = bvRaised
    BevelOuter = bvNone
  end
  object Panel2: TPanel [3]
    Left = 0
    Top = 196
    Width = 565
    Height = 283
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel2'
    TabOrder = 3
    object DBNavigPRO: TDBNavigator
      Left = 0
      Top = 0
      Width = 565
      Height = 18
      DataSource = MADDesh.SPRO
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
      Align = alTop
      Flat = True
      Kind = dbnHorizontal
      TabOrder = 0
      BeforeAction = DBNavigPROBeforeAction
    end
    object grPRO: TDBControlGrid
      Left = 0
      Top = 18
      Width = 565
      Height = 265
      Cursor = crHandPoint
      Align = alClient
      BorderStyle = bsNone
      Color = clWhite
      DataSource = MADDesh.SPRO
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
      OnCloseUp = grPROCloseUp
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
  inherited IniManager: TIniManager
    NomSection = 'BetDesh'
    Panels = <
      item
        Control = Panel1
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
        Control = grBETDESH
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
        Control = DBNavigPRO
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
        Control = grPRO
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
      end>
    Left = 176
    Top = 272
  end
end
