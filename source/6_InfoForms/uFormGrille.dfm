object formGrille: TformGrille
  Left = 0
  Top = 0
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'Grille'
  ClientHeight = 393
  ClientWidth = 604
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object JvNetscapeSplitter1: TJvNetscapeSplitter
    Left = 0
    Top = 113
    Width = 604
    Height = 10
    Cursor = crVSplit
    Align = alTop
    MinSize = 1
    Maximized = False
    Minimized = False
    ButtonCursor = crDefault
    ExplicitTop = 38
  end
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 604
    Height = 30
    Align = alTop
    BevelInner = bvRaised
    BevelOuter = bvLowered
    Caption = 'ggg'
    TabOrder = 0
    object Wizard1: TWizard
      Left = 29
      Top = 2
      Width = 573
      Height = 26
      Align = alClient
      Alignment = taLeftJustify
      BackGroundEffect = bdLeft
      ColorFade = 16777088
      Color = 8454016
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
      ExplicitWidth = 587
    end
    object BarreTitre: TLabel
      Left = 36
      Top = 4
      Width = 162
      Height = 24
      Caption = ' SIMPLE EDITOR'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object ToolBar1: TToolBar
      Left = 2
      Top = 2
      Width = 27
      Height = 26
      Align = alLeft
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'ToolBar1'
      Images = MAP.DetIMG
      TabOrder = 0
      object ToolButton1: TToolButton
        Left = 0
        Top = 0
        Caption = 'ToolButton1'
        ImageIndex = 1
        OnClick = ToolButton1Click
      end
    end
  end
  object Grille: TCtnStringGrid
    Left = 0
    Top = 123
    Width = 604
    Height = 270
    Align = alClient
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    DefaultColWidth = 160
    DefaultRowHeight = 120
    FixedCols = 0
    FixedRows = 0
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Tahoma'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnDrawCell = GrilleDrawCell
    OnKeyDown = GrilleKeyDown
    ReadOnly = True
    Striped = False
    StripColor = clSkyBlue
    checks = ImpNone
    NegStr = 'FAUX'
    posStr = 'VRAI'
    Alignment = taLeftJustify
    Decimals = 0
    NumericEdit = True
    ExplicitTop = 160
    ExplicitHeight = 233
  end
  object PanelListeTitreDonnees: TPanel
    Left = 0
    Top = 30
    Width = 604
    Height = 83
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 2
    object ListeTitreDonnees: TCtnStringGrid
      Left = 0
      Top = 0
      Width = 604
      Height = 83
      Align = alClient
      BevelInner = bvNone
      BevelOuter = bvNone
      BorderStyle = bsNone
      DefaultRowHeight = 20
      FixedCols = 0
      Options = [goRowSelect]
      TabOrder = 0
      ReadOnly = True
      Striped = False
      StripColor = clSkyBlue
      checks = ImpNone
      NegStr = 'FAUX'
      posStr = 'VRAI'
      Alignment = taLeftJustify
      Decimals = 0
      NumericEdit = True
    end
  end
  object IniManager: TIniManager
    NomSection = 'formGrille'
    Panels = <
      item
        Control = Grille
        SavePosition = True
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = False
        SaveValue = False
      end
      item
        Control = PanelListeTitreDonnees
        SavePosition = True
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
        Control = ListeTitreDonnees
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 411
    Top = 232
  end
end
