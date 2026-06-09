inherited detOutils: TdetOutils
  Caption = 'Base Outils'
  ClientHeight = 427
  ClientWidth = 586
  ExplicitWidth = 602
  ExplicitHeight = 466
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 586
    ExplicitWidth = 586
    inherited Wizard1: TWizard
      Width = 397
      ExplicitWidth = 397
    end
    inherited Indic: TLabel
      Width = 77
      Caption = 'Machines'
      ExplicitWidth = 77
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 586
    Height = 401
    ActivePage = TSDescription
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    object TSDescription: TTabSheet
      Caption = 'Description'
      object JvNetscapeSplitter1: TJvNetscapeSplitter
        Left = 0
        Top = 97
        Width = 586
        Height = 10
        Cursor = crVSplit
        Align = alTop
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitTop = 0
        ExplicitWidth = 381
      end
      object grOutils: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 586
        Height = 97
        Align = alTop
        ColumnProportion = 50
        DataSource = MadOutils.sOutils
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
      object Panel1: TPanel
        Left = 0
        Top = 107
        Width = 586
        Height = 274
        Align = alClient
        Caption = 'Panel1'
        TabOrder = 1
        object grDetails: TDBControlGrid
          Left = 1
          Top = 22
          Width = 584
          Height = 251
          Cursor = crHandPoint
          Align = alClient
          DataSource = MadOutils.sDetailOutils
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
        object ToolBar3: TToolBar
          Left = 1
          Top = 1
          Width = 584
          Height = 21
          AutoSize = True
          ButtonHeight = 21
          ButtonWidth = 49
          EdgeInner = esNone
          EdgeOuter = esNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
          ShowCaptions = True
          TabOrder = 1
          Transparent = True
          object btnOptions: TToolButton
            Left = 0
            Top = 0
            AutoSize = True
            Caption = 'Options'
            DropdownMenu = MAP.optionsMachine
            ImageIndex = 0
          end
          object AssistantPro: TToolButton
            Left = 47
            Top = 0
            Caption = 'Assistant'
            ImageIndex = 1
          end
          object NAVIGPRO: TDBNavigator
            Left = 96
            Top = 0
            Width = 197
            Height = 21
            DataSource = MadOutils.sDetailOutils
            VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete]
            Align = alClient
            Flat = True
            Kind = dbnHorizontal
            TabOrder = 0
          end
        end
      end
    end
    object tsTSDocuments: TTabSheet
      Caption = 'Documents'
      ImageIndex = 1
      inline Fichiers: TframeFileView
        Left = 0
        Top = 0
        Width = 586
        Height = 381
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 586
        ExplicitHeight = 381
        inherited Bord: TPanel
          Width = 586
          ExplicitWidth = 586
        end
        inherited tbAffichage: TToolBar
          Width = 586
          ExplicitWidth = 586
        end
        inherited ListView: TListView
          Width = 586
          Height = 328
          ExplicitWidth = 586
          ExplicitHeight = 328
        end
        inherited ToolbarImages: TImageList
          Bitmap = {
            494C010107001400840015001500FFFFFFFF0510FFFFFFFFFFFFFFFF424D7600
            0000000000007600000028000000540000002A00000001000400000000003807
            0000000000000000000000000000000000000000000000008000008000000080
            8000800000008000800080800000C0C0C000808080000000FF0000FF000000FF
            FF00FF000000FF00FF00FFFF0000FFFFFF000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000004000000000000000000000000000000000000000000000080008000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000008000008000000000000000000000000000000000004000000000
            000000000000FBFBFBFBFBFBF000000000000000000000000000000000000000
            000000000000000000000000000000000000BFBFBFBFBFBFB000000000000000
            000000000000000000000000000000000000004000000000000000000000FBFB
            000000FBF0000000000000000000000000000000000000000000000000000000
            00000000000000000000BFBF0FBFBFBFB0000000000000000000000000000000
            00000000000000000000004000000000000000000000FBFB0BFBFBFBF0000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000BF00000FBFBFB00000000000000000000000000000000000000000000000
            0000004000000000000000000000FBF000FBFBFBF00000000000000000000000
            0000000000000000000000000000000000000000000000000000BFBF0FBFBFBF
            B000000000000000000000000000000000000000000000000000004444444444
            444444000000FBFBFBFBFBFBF000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000BFB
            FB00000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000888000008880000000000000000000000000000444000000000000000444
            0000044400000000000000000088808800888088000000000000044440000000
            0004F40000000000000004F4000004F400000000000000000808888800088888
            00000000000004FF400000000004400000000000000004400000044000000000
            00000000800000008880000000000000000004FF400000000000000000000000
            000000000000000000000000000000808008F0000008F00000000000000004F4
            40000000000000000000000000000000000000000000000000000088008FFF00
            008FFF0000000000000004440000000000000000444000000000044400000444
            000000000000000000FFFFF000FFFFF000000000000000000000000000000000
            4F400000000004F4000004F40000000000000000008FFF00008FFF0000000444
            4000000000000000000000004400000000000440000004400000000000000000
            0008F8000008F800000004FF4000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000004FF4000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            000004F440000000000000000444000000000000000004440000044400000000
            00000000000000000000000000000444000000000000000004F4000000000000
            000004F4000004F4000000000000000000000000000000000000000000000000
            0000000004400000000000000000044000000440000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            0000000000000000000000000000000000000000000000000000000000000000
            00000000000000000000424D3E000000000000003E0000002800000054000000
            2A0000000100010000000000F801000000000000000000000000000000000000
            00000000FFFFFF00FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000
            FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000D8447FFFFFFF83FE
            00000000FFFFFE0003FF39FE00000000D8447E0003FF6DFE00000000FFFFFE00
            03FF55FE00000000D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000
            D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000D8447E0003FF55FE
            00000000FFFFFE0003FF55FE00000000C0003E0003FF55FE00000000FFFFFE00
            07FFD5FE00000000F8447F01FFFFDDFE00000000FFFFFF83FFFFE3FE00000000
            FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE
            00000000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
            FFFFFFFFFFFFF000FFFFFFFF03FFFFFFFFFFF000FF1F1FFFFFFE3FFF8F8FF000
            FC4C4FFF87FE23FF8888F000FA0E0FFF87FE7FFF9F9FF000F6303FFF87FFFFFF
            FFFFF000D45C5FFF87FFFFFFFFFFF000C8282F038FFFF1FF8F8FF000F8080FFF
            FFFFF11F8888F000D8202F87FFFFF3FF9F9FF000B0001F87FFFFFFFFFFFFF000
            B6363F87FFFFFFFFFFFFF000A7F4FF87FFF8FFFF8F8FF000CFF9FF8FFFF88FFF
            8888F000FFFFFFFFFFF9FFFF9F9FF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
            FFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000
            00000000000000000000000000000000000000000000}
        end
        inherited DropDummy: TDropDummy
          Target = Fichiers
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grOutils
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
        Control = NAVIGPRO
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = Fichiers.Bord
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
        Control = PC
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = Fichiers.ListView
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
        Control = AssistantPro
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grDetails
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
        Control = btnOptions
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
      end>
    Top = 264
  end
end
