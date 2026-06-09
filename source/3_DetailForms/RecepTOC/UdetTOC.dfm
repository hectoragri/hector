object DetTOC: TDetTOC
  Left = 425
  Top = 172
  Align = alClient
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'DetTOC'
  ClientHeight = 419
  ClientWidth = 525
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 525
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Wizard1: TWizard
      Left = 108
      Top = 0
      Width = 417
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
    end
    object Indic: TLabel
      Left = 110
      Top = 0
      Width = 140
      Height = 24
      Caption = ' PROTOCOLE '
      Color = 65408
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    object DBText2: TDBText
      Left = 250
      Top = 0
      Width = 121
      Height = 26
      Color = 65408
      DataField = 'IdentObj'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -19
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
      Transparent = True
    end
    object BarRequetes: TToolBar
      Left = 0
      Top = 0
      Width = 108
      Height = 26
      Align = alLeft
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'BarRequetes'
      Color = clSilver
      EdgeBorders = []
      EdgeInner = esNone
      EdgeOuter = esNone
      Flat = True
      Images = MAP.DetIMG
      ParentColor = False
      TabOrder = 0
      object OK: TToolButton
        Left = 0
        Top = 0
        Hint = 'OK'
        Caption = 'OK'
        Enabled = False
        ImageIndex = 0
        OnClick = OKClick
      end
      object NO: TToolButton
        Left = 27
        Top = 0
        Hint = 'Annuler'
        Caption = 'NO'
        Enabled = False
        ImageIndex = 1
        OnClick = NOClick
      end
      object Skriv: TToolButton
        Left = 54
        Top = 0
        Caption = 'Skriv'
        ImageIndex = 14
        OnClick = SkrivClick
      end
      object VoirTexteProtocole: TToolButton
        Left = 81
        Top = 0
        Hint = 'Editer le texte du protocole'
        Caption = 'VoirTexteProtocole'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = VoirTexteProtocoleClick
      end
    end
  end
  object PageControl1: TPageControl
    Left = 0
    Top = 26
    Width = 525
    Height = 393
    ActivePage = TSIdentification
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    Style = tsFlatButtons
    TabOrder = 1
    OnChange = PageControl1Change
    OnChanging = PageControl1Changing
    object TSIdentification: TTabSheet
      Caption = 'Identification'
      ImageIndex = 3
      object Wizard3: TWizard
        Left = 0
        Top = 0
        Width = 517
        Height = 21
        Align = alTop
        Alignment = taLeftJustify
        BackGroundEffect = bdLeft
        ColorFade = 16777088
        Color = 8454016
        ParentColor = False
        Picture.Data = {
          07544269746D617036080000424D360800000000000036040000280000002000
          0000200000000100080000000000000400000000000000000000000100000001
          0000000000004000000080000000FF000000002000004020000080200000FF20
          0000004000004040000080400000FF400000006000004060000080600000FF60
          0000008000004080000080800000FF80000000A0000040A0000080A00000FFA0
          000000C0000040C0000080C00000FFC0000000FF000040FF000080FF0000FFFF
          0000000020004000200080002000FF002000002020004020200080202000FF20
          2000004020004040200080402000FF402000006020004060200080602000FF60
          2000008020004080200080802000FF80200000A0200040A0200080A02000FFA0
          200000C0200040C0200080C02000FFC0200000FF200040FF200080FF2000FFFF
          2000000040004000400080004000FF004000002040004020400080204000FF20
          4000004040004040400080404000FF404000006040004060400080604000FF60
          4000008040004080400080804000FF80400000A0400040A0400080A04000FFA0
          400000C0400040C0400080C04000FFC0400000FF400040FF400080FF4000FFFF
          4000000060004000600080006000FF006000002060004020600080206000FF20
          6000004060004040600080406000FF406000006060004060600080606000FF60
          6000008060004080600080806000FF80600000A0600040A0600080A06000FFA0
          600000C0600040C0600080C06000FFC0600000FF600040FF600080FF6000FFFF
          6000000080004000800080008000FF008000002080004020800080208000FF20
          8000004080004040800080408000FF408000006080004060800080608000FF60
          8000008080004080800080808000FF80800000A0800040A0800080A08000FFA0
          800000C0800040C0800080C08000FFC0800000FF800040FF800080FF8000FFFF
          80000000A0004000A0008000A000FF00A0000020A0004020A0008020A000FF20
          A0000040A0004040A0008040A000FF40A0000060A0004060A0008060A000FF60
          A0000080A0004080A0008080A000FF80A00000A0A00040A0A00080A0A000FFA0
          A00000C0A00040C0A00080C0A000FFC0A00000FFA00040FFA00080FFA000FFFF
          A0000000C0004000C0008000C000FF00C0000020C0004020C0008020C000FF20
          C0000040C0004040C0008040C000FF40C0000060C0004060C0008060C000FF60
          C0000080C0004080C0008080C000FF80C00000A0C00040A0C00080A0C000FFA0
          C00000C0C00040C0C00080C0C000FFC0C00000FFC00040FFC00080FFC000FFFF
          C0000000FF004000FF008000FF00FF00FF000020FF004020FF008020FF00FF20
          FF000040FF004040FF008040FF00FF40FF000060FF004060FF008060FF00FF60
          FF000080FF004080FF008080FF00FF80FF0000A0FF0040A0FF0080A0FF00FFA0
          FF0000C0FF0040C0FF0080C0FF00FFC0FF0000FFFF0040FFFF0080FFFF00FFFF
          FF00E3E3E3000049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E300F00049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E300F0F0000049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E300F0F0F0F00049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E300ECECF0F0F0000049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E300FEECF0F0F0F00049494949E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E3E300FEECF0F0F0F0000049494949E3E3E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E3E3E300FEECF0F0F0F0F0000049494949E3E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E3E3E3E300FEECECF0F0F0F0F00049494949E3E3E3E3E3E3E3E3E3
          E3E3E3E3E3E3E3E3E3E300FEF8ECF0F0F0F0F0000049494949E3E3E3E3E3E3E3
          E3E3E3E3E3E3E3E3E3E3E300FEF8ECECF0F0F0F0F00049494949E3E3E3E3E3E3
          E3E3E3E3E3E3E3E3E3E3E3E300FEF8F8ECECF0F0F0F0000049494949E3E3E3E3
          E3E3E3E3E3E3E3E3E3E3E3E3E300FEF8F8F8ECF0F0F0F0F00049494949E3E3E3
          E3E3E3E3E3E3E3E3E3920000000000FEF8F8F8ECECF0F0F0F0000049494949E3
          E3E3E3E3E3E3E3E3E39200F0F0F0F0F0FEF8F8F8F8ECF0F0F0F0F00049494949
          E3E3E3E3E3E3E300E3920092F0F0F0F0F0FEF8F8F8F8ECECF0F0F0F0004949E3
          E3E3E3E3E3E300B600924992ECECECECECECFEF8F8F8F8F8ECF0F0F000E3E3E3
          E3E392E3E300B60000FF4992FE92FEFEFEFEFEFEF8F8F8F8F8ECECF000E3E3E3
          E3E392E300B600B6000000924992F8F8F8F8F8F8F8F8F8F8F8F8F8EC00E3E3E3
          E3E39200B600B66DB60000FF49920092F8F8F8F8F8F8F8F8F8F8000000E3E3E3
          E3E392B600B66D6D6DB600000092499200F8F8F8FEECF0F0F000494949E3E3E3
          E3E39200B66D6D6D6D6DB60000FF4992FF92F8F8F8FEECF0F0F000494949E3E3
          E3E392B6FF6D6D6D6D6D6DB60000009249920000F8F8FEECF0F0F000494949E3
          E3E3E3E300FF6D6D6D6D6D6DB60000FF4992E3E300F8F8FEECF0F0F000494949
          E3E3E3E3B6B6FF6D6D6D6D6D6DB600000092E3E3E30000F8FEECF0F0F0004949
          49E3E3E3E3E300FF6D6D6D6D6D6DB60000E3E3E3E3E3E300F8FEECECF0F00049
          4949E3E3E3E3B6B6FF6D6D6D6D6D6DB60000E3E3E3E3E3E30000F8FEECF0F000
          4949E3E3E3E3E3E300FF6D6D6D6D6D6D6DE3E3E3E3E3E3E3E3E30000FEECF0F0
          00E3E3E3E3E3E3E3B6B6FF6D6D6D6D6DE3E3E3E3E3E3E3E3E3E3E3E300FEECF0
          00E3E3E3E3E3E3E3E3E300FF6D6D6DE3E3E3E3E3E3E3E3E3E3E3E3E3E30000EC
          00E3E3E3E3E3E3E3E3E3B6B6FF6DE3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E300
          00E3E3E3E3E3E3E3E3E3E3E3B6E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3E3
          00E3}
      end
      object LabelMaster: TLabel
        Left = 8
        Top = 4
        Width = 180
        Height = 16
        Caption = 'Identification du protocole'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = True
      end
      object GrTOC: TDBControlGridVert
        Left = 0
        Top = 21
        Width = 517
        Height = 167
        Align = alTop
        Color = clWhite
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
        OnRowExit = GrTOCRowExit
        AutoCreateControls = True
        ColorReadOnly = clWindow
        OnCloseUp = GrTOCCloseUp
      end
      object Panel17: TPanel
        Left = 0
        Top = 192
        Width = 517
        Height = 170
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 1
        object Provisoire: TDBControlGridVert
          Left = 0
          Top = 22
          Width = 517
          Height = 148
          Cursor = crNo
          Align = alClient
          Color = clSilver
          DataSource = SCAR
          DefaultDrawing = False
          FixedColor = 9737364
          Options = [dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          AutoCreateControls = True
          ColorReadOnly = clWindow
        end
        object Panel9: TPanel
          Left = 0
          Top = 0
          Width = 517
          Height = 22
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object DISDEFINE: TLabel
            Left = 0
            Top = 0
            Width = 61
            Height = 22
            Align = alLeft
            Caption = '  Dispositif'
            Color = 8454016
            ParentColor = False
            Layout = tlCenter
          end
          object TOCDEFINE: TLabel
            Left = 61
            Top = 0
            Width = 456
            Height = 22
            Align = alClient
            Caption = ' Protocole'
            Color = 8454016
            ParentColor = False
            Layout = tlCenter
          end
        end
      end
      object JPSplitter2: TJPSplitter
        Left = 0
        Top = 188
        Width = 517
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = GrTOC
        RightBottomControl = Panel17
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvLowered
        BevelOuter = bvNone
      end
    end
    object TSDispositif: TTabSheet
      Caption = 'Dispositif'
      object Panel4: TPanel
        Left = 0
        Top = 0
        Width = 517
        Height = 362
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel4'
        TabOrder = 0
        object Splitter2: TSplitter
          Left = 146
          Top = 0
          Width = 3
          Height = 362
          Cursor = crHSplit
          Align = alRight
          Beveled = True
        end
        object Panel5: TPanel
          Left = 0
          Top = 0
          Width = 146
          Height = 362
          Align = alClient
          BevelOuter = bvNone
          Caption = 'Panel5'
          TabOrder = 0
          object Splitter1: TSplitter
            Left = 0
            Top = 193
            Width = 146
            Height = 2
            Cursor = crVSplit
            Align = alTop
            Beveled = True
          end
          object TVPRO: TTreeView
            Left = 0
            Top = 0
            Width = 146
            Height = 193
            Align = alTop
            AutoExpand = True
            BiDiMode = bdLeftToRight
            Color = clWhite
            HideSelection = False
            HotTrack = True
            Indent = 19
            ParentBiDiMode = False
            ReadOnly = True
            TabOrder = 0
            OnClick = TVPROClick
            OnCollapsing = TVPROCollapsing
          end
          object Panel11: TPanel
            Left = 0
            Top = 195
            Width = 146
            Height = 167
            Align = alClient
            BevelOuter = bvNone
            Caption = 'Panel11'
            TabOrder = 1
            object Label8: TLabel
              Left = 0
              Top = 0
              Width = 146
              Height = 29
              Align = alTop
              AutoSize = False
              Caption = '  Paramètres Généraux'
              Color = 8454016
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentColor = False
              ParentFont = False
              Layout = tlCenter
            end
            object GrCAR: TDBControlGridVert
              Left = 0
              Top = 29
              Width = 146
              Height = 138
              Align = alClient
              Color = clWhite
              DataSource = SCAR
              DefaultDrawing = False
              FixedColor = clSilver
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = []
              Options = [dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              ParentFont = False
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = [fsBold]
              OnRowExit = GrCARRowExit
              OnDblClick = GrCARDblClick
              OnKeyUp = GrCARKeyUp
              AutoCreateControls = True
              ColorReadOnly = clWindow
              OnCloseUp = GrCARCloseUp
            end
          end
        end
        object PanelDispositif: TPanel
          Left = 149
          Top = 0
          Width = 368
          Height = 362
          Align = alRight
          Caption = 'PanelDispositif'
          TabOrder = 1
          object Fact: TPageControl
            Left = 1
            Top = 1
            Width = 366
            Height = 360
            ActivePage = TSFactFacteurs
            Align = alClient
            Style = tsFlatButtons
            TabOrder = 0
            object TSFactFacteurs: TTabSheet
              Tag = 1
              Caption = 'Facteurs'
              ImageIndex = 2
              TabVisible = False
              object GrFAC: TDBControlGridVert
                Left = 0
                Top = 45
                Width = 358
                Height = 305
                Align = alClient
                Color = clWhite
                DataSource = SFAC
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
                OnRowExit = GrFACRowExit
                AutoCreateControls = True
                ColorReadOnly = clWindow
                OnCloseUp = GrFACCloseUp
              end
              object Panel18: TPanel
                Left = 0
                Top = 0
                Width = 358
                Height = 22
                Align = alTop
                BevelOuter = bvNone
                UseDockManager = False
                TabOrder = 1
                object AutorisePermutation: TCheckBox
                  Left = 166
                  Top = 0
                  Width = 207
                  Height = 21
                  Hint = 
                    'Permuter ou tirer le dispositif tout de suite après car autorisa' +
                    'tion fugace!'
                  Caption = 'Active Tirage ou Permutation'
                  Color = clSilver
                  ParentColor = False
                  TabOrder = 0
                  OnClick = AutorisePermutationClick
                  OnExit = AutorisePermutationExit
                end
                object ToolBar6: TToolBar
                  Left = 0
                  Top = 0
                  Width = 147
                  Height = 22
                  Align = alLeft
                  AutoSize = True
                  ButtonHeight = 21
                  ButtonWidth = 126
                  Caption = 'ToolBar6'
                  EdgeBorders = []
                  Flat = True
                  ShowCaptions = True
                  TabOrder = 1
                  object CreationBtn: TToolButton
                    Left = 0
                    Top = 0
                    Hint = 'Création du dispositif'
                    Caption = 'Création du dispositif'
                    DropdownMenu = CreationDispMenu
                    Enabled = False
                    ImageIndex = 0
                    ParentShowHint = False
                    ShowHint = True
                    Style = tbsDropDown
                  end
                  object ToolButton2: TToolButton
                    Left = 139
                    Top = 0
                    Width = 8
                    Caption = 'ToolButton2'
                    ImageIndex = 2
                    Style = tbsSeparator
                  end
                end
              end
              object Panel14: TPanel
                Left = 0
                Top = 22
                Width = 358
                Height = 23
                Align = alTop
                BevelOuter = bvNone
                Color = 8454016
                TabOrder = 2
                object Label12: TLabel
                  Left = 0
                  Top = 0
                  Width = 61
                  Height = 16
                  Align = alLeft
                  Caption = '  Facteur'
                  Color = 8454016
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentColor = False
                  ParentFont = False
                  Transparent = True
                  Layout = tlCenter
                end
              end
            end
            object TSFactNiveaux: TTabSheet
              Caption = 'Niveaux'
              ImageIndex = 4
              TabVisible = False
              object Panel10: TPanel
                Left = 0
                Top = 0
                Width = 358
                Height = 350
                Align = alClient
                BevelOuter = bvNone
                Caption = 'Panel10'
                TabOrder = 0
                object Label5: TLabel
                  Left = 32
                  Top = 212
                  Width = 219
                  Height = 13
                  Caption = 'Liste des niveaux pour chaque facteur'
                end
                object Label6: TLabel
                  Left = 32
                  Top = 232
                  Width = 60
                  Height = 13
                  Caption = 'DBCtrlGrid'
                end
                object Panel13: TPanel
                  Left = 0
                  Top = 0
                  Width = 358
                  Height = 26
                  Align = alTop
                  BevelOuter = bvNone
                  Caption = 'Panel13'
                  TabOrder = 0
                  object Wizard4: TWizard
                    Left = 84
                    Top = 0
                    Width = 455
                    Height = 26
                    Align = alLeft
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
                  end
                  object Label13: TLabel
                    Left = 27
                    Top = 0
                    Width = 57
                    Height = 26
                    Align = alLeft
                    Caption = ' Facteur'
                    Color = 8454016
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Layout = tlCenter
                  end
                  object ToolBar1: TToolBar
                    Left = 0
                    Top = 0
                    Width = 27
                    Height = 26
                    Align = alLeft
                    AutoSize = True
                    ButtonHeight = 26
                    ButtonWidth = 27
                    Caption = 'BarRequetes'
                    Color = clSilver
                    EdgeBorders = []
                    EdgeInner = esNone
                    EdgeOuter = esNone
                    Flat = True
                    Images = MAP.BrIMG
                    ParentColor = False
                    TabOrder = 0
                    object SkNiv: TToolButton
                      Left = 0
                      Top = 0
                      Hint = 'Entrer des Noms de Variétés de Betterave'
                      Caption = 'ToolButton3'
                      ImageIndex = 1
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = SkNivClick
                    end
                  end
                end
                object GrNIV: TDBControlGrid
                  Left = 0
                  Top = 26
                  Width = 358
                  Height = 324
                  Cursor = crHandPoint
                  Align = alClient
                  Color = clWhite
                  Constraints.MinHeight = 10
                  Constraints.MinWidth = 10
                  DataSource = Sniv
                  DefaultDrawing = False
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect]
                  ParentFont = False
                  TabOrder = 1
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'MS Sans Serif'
                  TitleFont.Style = [fsBold]
                  OnExit = GrNIVExit
                  MultiSelect = True
                  AutoCreateControls = True
                  ColorL = clWindow
                  ColorH = clBtnFace
                  ColorI = clWindow
                  TwoColor = False
                  ColorLeave = clBlack
                  ColorEnter = clBlack
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'Temoin'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'Nom'
                      Width = 231
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'Utile'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'CodeNFacteur'
                      ReadOnly = True
                      Visible = True
                    end>
                end
              end
            end
            object TSFactDispositif: TTabSheet
              Tag = 4
              Caption = 'Dispositif'
              TabVisible = False
              object PcDispositif: TTabControl
                Left = 0
                Top = 0
                Width = 358
                Height = 350
                Align = alClient
                MultiLine = True
                Style = tsFlatButtons
                TabOrder = 0
                Tabs.Strings = (
                  'Parcelles Utiles'
                  'Blocs')
                TabIndex = 0
                OnChange = PcDispositifChange
                OnChanging = PcDispositifChanging
                object GrilleDispositif: TCtnStringGrid
                  Left = 4
                  Top = 54
                  Width = 350
                  Height = 292
                  Align = alClient
                  Color = clWhite
                  ColCount = 4
                  DefaultColWidth = 25
                  DefaultRowHeight = 25
                  FixedCols = 0
                  RowCount = 4
                  FixedRows = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  Options = [goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing]
                  ParentFont = False
                  TabOrder = 0
                  OnDblClick = GrilleDispositifDblClick
                  OnEnter = GrilleDispositifEnter
                  OnExit = GrilleDispositifExit
                  OnKeyPress = GrilleDispositifKeyPress
                  OnMouseDown = GrilleDispositifMouseDown
                  OnSelectCell = GrilleDispositifSelectCell
                  ReadOnly = False
                  Striped = False
                  StripColor = clAqua
                  checks = ImpNone
                  NegStr = 'X'
                  posStr = 'oui'
                  OnCut = GrilleDispositifCut
                  OnCopy = GrilleDispositifCopy
                  Alignment = taLeftJustify
                  Decimals = 0
                end
                object Panel16: TPanel
                  Left = 4
                  Top = 27
                  Width = 350
                  Height = 27
                  Align = alTop
                  BevelOuter = bvNone
                  TabOrder = 1
                  object NumParc: TLabel
                    Left = 81
                    Top = 0
                    Width = 269
                    Height = 27
                    Align = alClient
                    Caption = ' parcelle'
                    Color = 8454016
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Layout = tlCenter
                  end
                  object ToolBar4: TToolBar
                    Left = 0
                    Top = 0
                    Width = 81
                    Height = 27
                    Align = alLeft
                    AutoSize = True
                    ButtonHeight = 26
                    ButtonWidth = 27
                    Caption = 'ToolBar1'
                    EdgeBorders = []
                    Flat = True
                    Images = MAP.DetIMG
                    TabOrder = 0
                    object ToolButton19: TToolButton
                      Left = 0
                      Top = 0
                      Caption = 'ToolButton6'
                      ImageIndex = 4
                      OnClick = ToolButton19Click
                    end
                    object ToolButton20: TToolButton
                      Left = 27
                      Top = 0
                      Caption = 'ToolButton7'
                      ImageIndex = 5
                      OnClick = ToolButton20Click
                    end
                    object ToolButton21: TToolButton
                      Left = 54
                      Top = 0
                      Caption = 'ToolButton8'
                      ImageIndex = 6
                      OnClick = ToolButton21Click
                    end
                  end
                end
              end
            end
            object TSFactChoixRepetition: TTabSheet
              Caption = 'Choix Répétitions'
              ImageIndex = 1
              TabVisible = False
              object Label15: TLabel
                Left = 0
                Top = 0
                Width = 358
                Height = 17
                Align = alTop
                AutoSize = False
                Caption = ' Répétitions choisies'
                Color = 8454016
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
              end
              object ChxRep: TCtnListView
                Left = 0
                Top = 17
                Width = 358
                Height = 333
                Align = alClient
                Checkboxes = True
                Color = clWhite
                Columns = <
                  item
                    Caption = 'Choix'
                  end
                  item
                    Caption = 'Répétition'
                    Width = 300
                  end>
                ColumnClick = False
                HotTrack = True
                RowSelect = True
                TabOrder = 0
                ViewStyle = vsReport
                OnExit = ChxRepExit
              end
            end
          end
        end
      end
    end
    object TSInformations: TTabSheet
      Caption = 'Informations'
      ImageIndex = 1
      object Panel2: TPanel
        Left = 0
        Top = 33
        Width = 517
        Height = 329
        Align = alClient
        AutoSize = True
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Color = clSilver
        TabOrder = 0
        OnResize = Panel2Resize
        object Panel6: TPanel
          Left = 2
          Top = 2
          Width = 513
          Height = 63
          Align = alTop
          BevelOuter = bvLowered
          Color = clSilver
          TabOrder = 0
          object Label2: TLabel
            Left = 56
            Top = 12
            Width = 157
            Height = 16
            Caption = 'Localisation souhaitée'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label3: TLabel
            Left = 4
            Top = 44
            Width = 135
            Height = 13
            Caption = 'Informations souhaitées'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label4: TLabel
            Left = 280
            Top = 44
            Width = 137
            Height = 13
            Caption = 'Informations disponibles'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object LocalisationSouhaitee: TDicComboBox
            Left = 224
            Top = 8
            Width = 181
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            Dictionary = diDicLocalisationMesure
            ColorFiltered = clYellow
            Color = 8454143
            ItemHeight = 0
            TabOrder = 0
          end
        end
        object Panel7: TPanel
          Left = 515
          Top = 65
          Width = 0
          Height = 262
          Align = alRight
          BevelOuter = bvNone
          TabOrder = 1
        end
        object PanelMilieu: TPanel
          Left = 2
          Top = 65
          Width = 255
          Height = 262
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 2
          object SpeedButton2: TSpeedButton
            Left = 222
            Top = 60
            Width = 27
            Height = 22
            Caption = '<'
            OnClick = ToolButton23Click
          end
          object SpeedButton1: TSpeedButton
            Left = 222
            Top = 32
            Width = 27
            Height = 22
            Caption = '>'
            OnClick = ToolButton24Click
          end
          object ListeInfosSouhaitees: TListBox
            Left = 0
            Top = 0
            Width = 217
            Height = 262
            Align = alLeft
            Color = clWhite
            ItemHeight = 13
            MultiSelect = True
            TabOrder = 0
          end
        end
        object JPSplitter3: TJPSplitter
          Left = 257
          Top = 65
          Width = 4
          Height = 262
          Cursor = crHSplit
          Orientation = soVertical
          LeftTopControl = PanelMilieu
          RightBottomControl = ListeInfosDisponibles
          LeftTopMargin = 20
          RightBottomMargin = 20
          BevelInner = bvLowered
          BevelOuter = bvNone
        end
        object ListeInfosDisponibles: TDicListBox
          Left = 261
          Top = 65
          Width = 254
          Height = 262
          TypeLibelle = tlLibelle
          Dictionary = diDicTypeInformation
          ColorFiltered = clYellow
          Align = alClient
          Color = clWhite
          ItemHeight = 13
          MultiSelect = True
          TabOrder = 4
        end
      end
      object Panel19: TPanel
        Left = 0
        Top = 0
        Width = 517
        Height = 33
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        Visible = False
        object Wizard5: TWizard
          Left = 0
          Top = 0
          Width = 517
          Height = 33
          Align = alClient
          Alignment = taRightJustify
          BackGroundEffect = bdLeft
          Caption = ' Liste des INFORMATIONS SOUHAITEES'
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
        end
      end
    end
    object TSImplantations: TTabSheet
      Caption = 'Implantations prévues'
      ImageIndex = 2
      object Panel3: TPanel
        Left = 0
        Top = 0
        Width = 517
        Height = 362
        Align = alClient
        BevelInner = bvRaised
        BevelOuter = bvLowered
        Caption = 'Panel3'
        TabOrder = 0
        object GrIPR: TDBControlGrid
          Left = 2
          Top = 28
          Width = 256
          Height = 332
          Cursor = crHandPoint
          Align = alLeft
          Color = clWhite
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          ReadOnly = True
          TabOrder = 0
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clWindowText
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = []
          OnCellClick = GrIPRCellClick
          OnKeyUp = GrIPRKeyUp
          AutoCreateControls = True
          ColorL = clWindow
          ColorH = clBtnFace
          ColorI = clWindow
          TwoColor = False
          ColorLeave = clBlack
          ColorEnter = clBlack
          Columns = <
            item
              Expanded = False
              FieldName = 'IdentObj'
              Title.Caption = 'Code'
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CodeProtocole'
              Title.Caption = 'Code Protocole'
              Width = 82
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Permutation'
              Visible = True
            end>
        end
        object Panel8: TPanel
          Left = 2
          Top = 2
          Width = 513
          Height = 26
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Wizard2: TWizard
            Left = 54
            Top = 0
            Width = 459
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
          end
          object Label7: TLabel
            Left = 93
            Top = 0
            Width = 119
            Height = 24
            Alignment = taCenter
            Caption = ' Implantation'
            Color = clSilver
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
          end
          object DBText3: TDBText
            Left = 220
            Top = 0
            Width = 121
            Height = 26
            Color = clLime
            DataField = 'IdentObj'
            DataSource = MAD.SIPR
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
          end
          object ToolBar5: TToolBar
            Left = 0
            Top = 0
            Width = 54
            Height = 26
            Align = alLeft
            AutoSize = True
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'BarRequetes'
            Color = clSilver
            EdgeBorders = []
            EdgeInner = esNone
            EdgeOuter = esNone
            Flat = True
            Images = MAP.BrIMG
            ParentColor = False
            TabOrder = 0
            object Plus: TToolButton
              Left = 0
              Top = 0
              Hint = 'Nouvelle implantation prévue'
              Caption = 'Plus'
              Enabled = False
              ImageIndex = 0
              ParentShowHint = False
              ShowHint = True
              OnClick = PlusClick
            end
            object Moins: TToolButton
              Left = 27
              Top = 0
              Hint = 'Retirer une prévision d'#39'implantation'
              Caption = 'Moins'
              Enabled = False
              ImageIndex = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = MoinsClick
            end
          end
        end
        object PanelIPR: TPanel
          Left = 262
          Top = 28
          Width = 253
          Height = 332
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 2
        end
        object JPSplitter1: TJPSplitter
          Left = 258
          Top = 28
          Width = 4
          Height = 332
          Cursor = crHSplit
          Orientation = soVertical
          LeftTopControl = GrIPR
          RightBottomControl = PanelIPR
          LeftTopMargin = 20
          RightBottomMargin = 20
          BevelInner = bvLowered
          BevelOuter = bvNone
        end
      end
    end
  end
  object SetCAR: TCtnDataSet
    Active = True
    Left = 16
    Top = 136
    object SetCARNbLigsEssai: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Lignes'
      FieldName = 'NbLigsEssai'
    end
    object SetCARNbColsEssai: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Colonnes'
      FieldName = 'NbColsEssai'
    end
    object SetCARNbRepEssai: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Répétitions '
      FieldName = 'NbRepEssai'
    end
    object SetCARNbFactsControle: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Facteurs Contrôlés'
      FieldName = 'NbFactsControle'
    end
    object SetCARIdDispositif: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Dispositif'
      DisplayWidth = 20
      FieldName = 'IdDispositif'
    end
  end
  object SCAR: TDataSource
    DataSet = SetCAR
    Left = 48
    Top = 136
  end
  object SetFAC: TCtnDataSet
    Active = True
    Left = 108
    Top = 112
    object SetFACIdentObj: TStringField
      FieldName = 'IdentObj'
      Visible = False
      Size = 9
    end
    object SetFACIdObj: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObj'
      Visible = False
    end
    object SetFACIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetFACIdTypeFacteur: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type Facteur'
      DisplayWidth = 30
      FieldName = 'IdTypeFacteur'
    end
    object SetFACTypeStat: TWordField
      Alignment = taLeftJustify
      DisplayWidth = 30
      FieldName = 'TypeStat'
      Visible = False
    end
    object SetFACNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 31
    end
    object SetFACNbNiveau: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Nombre Niveaux'
      DisplayWidth = 10
      FieldName = 'NbNiveau'
    end
    object SetFACNbTemoin: TWordField
      Alignment = taLeftJustify
      FieldName = 'NbTemoin'
      Visible = False
    end
  end
  object SFAC: TDataSource
    DataSet = SetFAC
    Left = 136
    Top = 112
  end
  object SetNIV: TCtnDataSet
    Active = True
    Left = 16
    Top = 168
    object SetNIVIdentObj: TStringField
      FieldName = 'IDENTOBJ'
      Visible = False
      Size = 9
    end
    object SetNIVIdObjFacteur: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObjFacteur'
      Visible = False
    end
    object SetNIVIdObjNiveau: TWordField
      Alignment = taLeftJustify
      FieldName = 'IdObjNiveau'
      Visible = False
    end
    object SetNIVIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetNIVCorresNiveau: TWordField
      Alignment = taLeftJustify
      FieldName = 'CorresNiveau'
      Visible = False
    end
    object SetNIVTemoin: TBooleanField
      DisplayWidth = 9
      FieldName = 'Temoin'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVNom: TStringField
      DisplayWidth = 36
      FieldName = 'Nom'
      Size = 31
    end
    object SetNIVUtile: TBooleanField
      DisplayWidth = 4
      FieldName = 'Utile'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVUtileDon1: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'UtileDon1'
      Visible = False
    end
    object SetNIVUtileDon2: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'UtileDon2'
      Visible = False
    end
    object SetNIVUtileDon3: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'UtileDon3'
      Visible = False
    end
    object SetNIVCodeNFacteur: TStringField
      FieldName = 'CodeNFacteur'
      Visible = False
      Size = 9
    end
    object SetNIVRegroupe: TBooleanField
      DisplayWidth = 12
      FieldName = 'Regroupe'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVIdTypeNiveau: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type Niveau Facteur'
      DisplayWidth = 36
      FieldName = 'IdTypeNiveau'
    end
  end
  object Sniv: TDataSource
    DataSet = SetNIV
    Left = 48
    Top = 168
  end
  object MIOC: TMasterCtnHECIOC50
    CreateDataset = False
    MergeToMaster = False
    Journaling = False
    CtnList = ListeIOC
    LoadResult = True
    ReadWrite = True
    _00_IdProtocole = 0
    Left = 136
    Top = 140
  end
  object IOC: TCtnHECIOC50
    CreateDataset = True
    MergeToMaster = False
    CtnParentList = ListeIOC
    Journaling = False
    LoadResult = True
    ReadWrite = True
    _00_IdProtocole = 0
    _01_IdObj = 0
    _02_IdRecord = 0
    _03_IdInformation = 0
    _04_IdLocalisation = 0
    PrepareDictionary = True
    CtnMasterSource = MIOC
    CtnMasterFields = 'IdProtocole;'
    Left = 136
    Top = 196
  end
  object ListeIOC: TCtnObjectList
    CtnMaster = MIOC
    CtnDetail = IOC
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 136
    Top = 168
  end
  object IniManager: TIniManager
    NomSection = 'DetTOC'
    Panels = <
      item
        Control = Panel5
        SavePosition = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrIPR
        SavePosition = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrCAR
        SavePosition = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = ChxRep
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrFAC
        SavePosition = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrilleDispositif
        SavePosition = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrNIV
        SavePosition = False
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = GrTOC
        SavePosition = True
        AutoReadOnly = True
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = TVPRO
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        SavePosition = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        SaveState = False
      end
      item
        Control = ToolButton19
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end
      item
        Control = ToolButton20
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end
      item
        Control = Moins
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end
      item
        Control = Plus
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end>
    Left = 336
    Top = 188
  end
  object IniManagerIPR: TIniManager
    NomSection = 'DetIPR'
    Panels = <
      item
        Control = Panel5
        SavePosition = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end
      item
        Control = PanelDispositif
        SavePosition = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        SaveState = False
      end>
    Left = 372
    Top = 189
  end
  object CreationDispMenu: TPopupMenu
    Left = 262
    Top = 164
    object Tiragealatoire1: TMenuItem
      Caption = 'Tirage &aléatoire'
      OnClick = tirageBtnClick
    end
    object Permutationcirculaire1: TMenuItem
      Caption = '&Permutation circulaire'
      OnClick = PermuteBtnClick
    end
    object Planif: TMenuItem
      Caption = '&Tirage partiellement équilibré pour le voisinage'
      OnClick = PlanifClick
    end
    object Contrainte: TMenuItem
      Caption = 
        'T&irage partiellement équilibré pour le voisinage avec contraint' +
        'es'
      OnClick = PlanifClick
    end
  end
end
