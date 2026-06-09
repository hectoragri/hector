inherited BrEXP: TBrEXP
  Left = 213
  Top = 179
  Caption = 'EXPLOITATIONS'
  ClientHeight = 268
  ClientWidth = 556
  ExplicitWidth = 556
  ExplicitHeight = 268
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 556
    Height = 268
    Font.Style = [fsBold]
    ParentFont = False
    OnChange = PageControl1Change
    ExplicitWidth = 556
    ExplicitHeight = 268
    inherited TabSheet1: TTabSheet
      Caption = 'Exploitants'
      ExplicitWidth = 548
      ExplicitHeight = 264
      inherited Bord: TPanel
        Width = 548
        ExplicitWidth = 548
        inherited Indic: TLabel
          Left = 231
          Width = 317
          ExplicitLeft = 202
          ExplicitWidth = 344
        end
        inherited Commandes: TToolBar
          Width = 219
          ExplicitWidth = 219
          inherited Plus: TToolButton
            Hint = 'Ajouter un nouvel Exp'#233'rimentateur'
          end
          inherited Moins: TToolButton
            Hint = 'Retirer un Exp'#233'rimentateur'
            OnClick = MoinsClick
          end
          inherited Query: TToolButton
            Hint = 
              'Filtre de la base de donn'#233'e ou Synchronise la selection dur la b' +
              'ase essai'
            ImageIndex = 24
          end
          object tbTransfertExploitation: TToolButton
            Left = 192
            Top = 0
            Hint = 'Transf'#233'rer les parcelles entre deux exploitations'
            ImageIndex = 16
            ParentShowHint = False
            ShowHint = True
            Visible = False
            OnClick = tbTransfertExploitationClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 548
        Height = 238
        Color = clBtnFace
        PopupMenu = PrintMenu
        OnCellClick = BrGridCellClick
        AutoSizeColumns = True
        AutoSizeColumnIndex = 2
        Columns = <
          item
            Expanded = False
            FieldName = 'IdentObj'
            Title.Caption = 'CODE'
            Width = 70
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Usine'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Experimentateur'
            Width = 411
            Visible = True
          end>
      end
    end
    object TSParcelles: TTabSheet
      Caption = 'Parcelles Exploitant'
      ImageIndex = 1
      TabVisible = False
      object Gpar: TDBControlGrid
        Left = 0
        Top = 26
        Width = 548
        Height = 238
        Cursor = crHandPoint
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        Constraints.MinHeight = 10
        Constraints.MinWidth = 10
        DataSource = MADExp.SParBase
        DefaultDrawing = False
        DrawingStyle = gdsGradient
        FixedColor = clBlue
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlack
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clAqua
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = [fsBold]
        OnCellClick = GparCellClick
        OnKeyDown = BrGridKeyDown
        ClearSelection = False
        MultiSelect = True
        AutoSizeColumns = True
        AutoSizeColumnIndex = 1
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
            FieldName = 'Annee'
            Title.Caption = 'Ann'#233'e '
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Nom'
            Width = 132
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Commune'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Description'
            Visible = True
          end>
      end
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 548
        Height = 26
        Align = alTop
        BevelOuter = bvNone
        Caption = 'Panel2'
        TabOrder = 1
        object Wizard1: TWizard
          Left = 81
          Top = 0
          Width = 467
          Height = 26
          Align = alClient
          Alignment = taLeftJustify
          BackGroundEffect = bdLeft
          ColorFade = clLime
          Color = clYellow
          ParentColor = False
          Picture.Data = {
            07544269746D617006020000424D060200000000000076000000280000001900
            0000190000000100040000000000900100000000000000000000100000001000
            0000000000000000800000800000008080008000000080008000808000008080
            8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
            FF00888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            000088888888888888888888888880000000}
        end
        object Label1: TLabel
          Left = 81
          Top = 0
          Width = 467
          Height = 26
          Align = alClient
          AutoSize = False
          Caption = ' Parcelles'
          Color = 8454016
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -19
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentColor = False
          ParentFont = False
          Transparent = True
          Layout = tlCenter
        end
        object ToolBar1: TToolBar
          Left = 0
          Top = 0
          Width = 81
          Height = 26
          Align = alLeft
          AutoSize = True
          ButtonHeight = 26
          ButtonWidth = 27
          Caption = 'ToolBar1'
          Images = MAP.BrIMG
          TabOrder = 0
          object ToolButton1: TToolButton
            Left = 0
            Top = 0
            Caption = 'ToolButton1'
            ImageIndex = 0
            OnClick = ToolButton1Click
          end
          object ToolButton2: TToolButton
            Left = 27
            Top = 0
            AllowAllUp = True
            Caption = 'ToolButton2'
            ImageIndex = 1
            Style = tbsCheck
            Visible = False
            OnClick = FindNextClick
          end
          object ToolButton4: TToolButton
            Left = 54
            Top = 0
            Caption = 'ToolButton4'
            ImageIndex = 2
            OnClick = ToolButton4Click
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brEXP'
    Panels = <
      item
        Control = BrGrid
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
        Control = Gpar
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
    Left = 134
    Top = 139
  end
end
