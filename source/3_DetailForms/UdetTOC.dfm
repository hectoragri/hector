object DetTOC: TDetTOC
  Left = 534
  Top = 81
  Align = alClient
  BorderIcons = []
  BorderStyle = bsNone
  Caption = 'DetTOC'
  ClientHeight = 453
  ClientWidth = 678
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
    Width = 678
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Wizard1: TWizard
      Left = 162
      Top = 0
      Width = 516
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
      ExplicitLeft = 108
      ExplicitWidth = 463
    end
    object Indic: TLabel
      Left = 110
      Top = 0
      Width = 96
      Height = 24
      Caption = ' Protocole'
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
      Width = 162
      Height = 26
      Align = alLeft
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'BarRequetes'
      Color = clSilver
      EdgeInner = esNone
      EdgeOuter = esNone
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
        OnMouseUp = OKMouseUp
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
      object btnTexteProtocole: TToolButton
        Left = 81
        Top = 0
        Hint = 'Editer le texte du protocole'
        Caption = 'btnTexteProtocole'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnTexteProtocoleClick
      end
      object btnDispositif: TToolButton
        Left = 108
        Top = 0
        Hint = 'Cr'#233'er ou recr'#233'er le dispositif avec ou sans protocole'
        Caption = 'btnDispositif'
        ImageIndex = 40
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDispositifClick
      end
      object btnExportSHP: TToolButton
        Left = 135
        Top = 0
        Hint = 
          'Exporter la localisation des essais dans une couche SIG (Shape f' +
          'ile)'
        Caption = 'Exporter couche SIG (Shape file)'
        ImageIndex = 45
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExportSHPClick
      end
    end
  end
  object PCToc: TPageControlEx
    Left = 0
    Top = 26
    Width = 678
    Height = 427
    Hint = 'Essais relatifs '#224' ce protocole'
    ActivePage = TSIdentification
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabHeight = 0
    TabOrder = 1
    OnChange = PCTocChange
    OnChanging = PCTocChanging
    object TSIdentification: TTabSheet
      Caption = 'Fiche essai'
      ImageIndex = 3
      object Wizard3: TWizard
        Left = 0
        Top = 0
        Width = 678
        Height = 21
        Align = alTop
        Alignment = taLeftJustify
        BackGroundEffect = bdLeft
        ColorFade = clLime
        Color = clYellow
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
        ExplicitWidth = 571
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
        Width = 678
        Height = 386
        Align = alClient
        BorderStyle = bsNone
        Color = clWhite
        ColumnProportion = 50
        DataSource = MAD.STOC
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
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        OnCloseUp = GrTOCCloseUp
      end
    end
    object TSDispositif: TTabSheet
      Caption = 'Dispositif'
      object PanelDispositif: TPanel
        Left = 0
        Top = 0
        Width = 678
        Height = 407
        Align = alClient
        BevelOuter = bvNone
        Caption = 'PanelDispositif'
        TabOrder = 0
        object TVPROSplitter: TdfsSplitter
          Left = 177
          Top = 0
          Height = 407
          Align = alLeft
          MinSize = 1
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitHeight = 394
        end
        object PanelTVCommande: TPanel
          Left = 0
          Top = 0
          Width = 177
          Height = 407
          Align = alLeft
          BevelOuter = bvNone
          Caption = 'PanelTVCommande'
          TabOrder = 0
          object TVPRO: TTreeView
            Left = 0
            Top = 0
            Width = 177
            Height = 407
            Align = alClient
            BevelInner = bvNone
            BevelOuter = bvNone
            BiDiMode = bdLeftToRight
            BorderStyle = bsNone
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
        end
        object PanelFacteur: TPanel
          Left = 187
          Top = 0
          Width = 491
          Height = 407
          Align = alClient
          BevelOuter = bvNone
          Caption = 'PanelFacteur'
          TabOrder = 1
          object PCFact: TPageControlEx
            Left = 0
            Top = 0
            Width = 491
            Height = 407
            ActivePage = TSFactDispositif
            Align = alClient
            Style = tsFlatButtons
            TabHeight = 0
            TabOrder = 0
            OnChange = PCFactChange
            object TSFactFacteurs: TTabSheet
              Tag = 1
              Caption = 'Facteurs'
              ImageIndex = 2
              TabVisible = False
              object Wizard8: TWizard
                Left = 0
                Top = 22
                Width = 483
                Height = 27
                Align = alTop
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
                ExplicitWidth = 376
              end
              object Label9: TLabel
                Left = 8
                Top = 27
                Width = 61
                Height = 16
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
              object GrFAC: TDBControlGridVert
                Left = 0
                Top = 49
                Width = 483
                Height = 354
                Align = alClient
                BorderStyle = bsNone
                Color = clWhite
                ColumnProportion = 50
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
                OnRowEnter = GrFACRowEnter
                OnRowExit = GrFACRowExit
                AutoCreateControls = True
                UseHistoryCombobox = True
                ColorReadOnly = clWindow
                OnCloseUp = GrFACCloseUp
                Columns = <
                  item
                    Expanded = False
                    FieldName = 'IdTypeFacteur'
                    Visible = True
                    ScrollBars = ssVertical
                  end
                  item
                    Expanded = False
                    FieldName = 'nom'
                    Visible = True
                    ScrollBars = ssVertical
                  end
                  item
                    Expanded = False
                    FieldName = 'nbniveau'
                    Visible = True
                    ScrollBars = ssVertical
                  end
                  item
                    Expanded = False
                    FieldName = 'formuletemoin'
                    Visible = True
                    ScrollBars = ssVertical
                  end
                  item
                    Expanded = False
                    FieldName = 'utiliseformuletemoin'
                    Visible = True
                    ScrollBars = ssVertical
                  end>
              end
              object Panel18: TPanel
                Left = 0
                Top = 0
                Width = 483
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
                    'Permuter ou tirer le dispositif tout de suite apr'#232's car autorisa' +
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
                  Width = 156
                  Height = 22
                  Align = alLeft
                  AutoSize = True
                  ButtonHeight = 29
                  ButtonWidth = 133
                  Caption = 'ToolBar6'
                  ShowCaptions = True
                  TabOrder = 1
                  object CreationBtn: TToolButton
                    Left = 0
                    Top = 0
                    Hint = 'Cr'#233'ation du dispositif'
                    Caption = 'Cr'#233'ation du dispositif'
                    DropdownMenu = CreationDispMenu
                    Enabled = False
                    ImageIndex = 0
                    ParentShowHint = False
                    ShowHint = True
                    Style = tbsDropDown
                  end
                  object ToolButton2: TToolButton
                    Left = 148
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
                Top = 49
                Width = 483
                Height = 0
                Align = alTop
                BevelOuter = bvNone
                Color = clLime
                TabOrder = 2
                object Label12: TLabel
                  Left = 0
                  Top = 0
                  Width = 61
                  Height = 0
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
                  ExplicitHeight = 16
                end
              end
            end
            object TSFactNiveaux: TTabSheet
              Caption = 'Niveaux'
              ImageIndex = 4
              TabVisible = False
              object PanelListeNiveaux: TPanel
                Left = 0
                Top = 0
                Width = 483
                Height = 403
                Align = alClient
                BevelOuter = bvNone
                Caption = 'PanelListeNiveaux'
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
                  Width = 483
                  Height = 26
                  Align = alTop
                  BevelOuter = bvNone
                  TabOrder = 0
                  object Wizard6: TWizard
                    Left = 189
                    Top = 0
                    Width = 294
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
                    ExplicitWidth = 187
                  end
                  object Label13: TLabel
                    Left = 189
                    Top = 0
                    Width = 294
                    Height = 26
                    Align = alClient
                    Caption = ' Facteur'
                    Color = clYellow
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -13
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Layout = tlCenter
                    ExplicitWidth = 57
                    ExplicitHeight = 16
                  end
                  object ToolBar1: TToolBar
                    Left = 0
                    Top = 0
                    Width = 189
                    Height = 26
                    Align = alLeft
                    AutoSize = True
                    ButtonHeight = 26
                    ButtonWidth = 27
                    Caption = 'BarRequetes'
                    Color = clSilver
                    EdgeInner = esNone
                    EdgeOuter = esNone
                    Images = MAP.BrIMG
                    ParentColor = False
                    TabOrder = 0
                    object SkNiv: TToolButton
                      Left = 0
                      Top = 0
                      Hint = 'Entrer des Noms de Vari'#233't'#233's de Betterave'
                      Caption = 'ToolButton3'
                      ImageIndex = 1
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = SkNivClick
                    end
                    object btnEchantillons: TToolButton
                      Left = 27
                      Top = 0
                      Hint = 'Saisir les lots utilis'#233's'
                      Caption = 'btnEchantillons'
                      ImageIndex = 28
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = btnEchantillonsClick
                    end
                    object btnSelectall: TToolButton
                      Left = 54
                      Top = 0
                      Hint = 'Selectionner tous les niveaux'
                      Caption = 'btnSelectall'
                      ImageIndex = 24
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = btnSelectallClick
                    end
                    object btngrNivCut: TToolButton
                      Left = 81
                      Top = 0
                      Caption = 'btngrNivCut'
                      ImageIndex = 12
                      OnClick = btngrNivCutClick
                    end
                    object btngrNivCopy: TToolButton
                      Left = 108
                      Top = 0
                      Caption = 'btngrNivCopy'
                      ImageIndex = 13
                      OnClick = btngrNivCopyClick
                    end
                    object btnGrNivPaste: TToolButton
                      Left = 135
                      Top = 0
                      Caption = 'btnGrNivPaste'
                      ImageIndex = 14
                      OnClick = btnGrNivPasteClick
                    end
                    object btnCompleterNiveaux: TToolButton
                      Left = 162
                      Top = 0
                      Hint = 'Compl'#233'ter les codes des niveaux'
                      Caption = 'btnCompleterNiveaux'
                      ImageIndex = 30
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = btnCompleterNiveauxClick
                    end
                  end
                end
                object GrNIV: TDBControlGrid
                  Left = 0
                  Top = 26
                  Width = 483
                  Height = 377
                  Cursor = crHandPoint
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  Constraints.MinHeight = 10
                  Constraints.MinWidth = 10
                  DataSource = Sniv
                  DefaultDrawing = False
                  DrawingStyle = gdsGradient
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
                  ParentFont = False
                  TabOrder = 1
                  TitleFont.Charset = DEFAULT_CHARSET
                  TitleFont.Color = clWindowText
                  TitleFont.Height = -11
                  TitleFont.Name = 'MS Sans Serif'
                  TitleFont.Style = [fsBold]
                  OnExit = GrNIVExit
                  OnKeyDown = GrNIVKeyDown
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
                  OnCloseUp = GrNIVCloseUp
                  EnterMovekey = True
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'IdObjNiveau'
                      Visible = True
                    end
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
                    end
                    item
                      Expanded = False
                      FieldName = 'IdEchantillon'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'IdTypeNiveau'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'Regroupe'
                      Visible = True
                    end
                    item
                      Expanded = False
                      FieldName = 'idtypecodeniveau'
                      Visible = True
                    end>
                end
              end
            end
            object TSFactDispositif: TTabSheet
              Tag = 4
              Caption = 'Dispositif'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabVisible = False
              object PcDispositif: TTabControlEx
                Left = 0
                Top = 0
                Width = 483
                Height = 403
                Align = alClient
                MultiLine = True
                TabOrder = 0
                Tabs.Strings = (
                  'Parcelles Utiles'
                  'Blocs')
                TabIndex = 0
                OnChange = PcDispositifChange
                OnChanging = PcDispositifChanging
                object GrilleDispositif: TCtnStringGrid
                  Left = 0
                  Top = 47
                  Width = 483
                  Height = 356
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColCount = 4
                  DefaultColWidth = 25
                  DefaultRowHeight = 25
                  DrawingStyle = gdsGradient
                  FixedCols = 0
                  RowCount = 4
                  FixedRows = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clBlack
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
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
                  OnPaste = GrilleDispositifPaste
                  Alignment = taLeftJustify
                  Decimals = 0
                  NumericEdit = True
                end
                object Panel16: TPanel
                  Left = 0
                  Top = 20
                  Width = 483
                  Height = 27
                  Align = alTop
                  BevelOuter = bvNone
                  TabOrder = 1
                  object Wizard7: TWizard
                    Left = 81
                    Top = 0
                    Width = 402
                    Height = 27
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
                    ExplicitWidth = 295
                  end
                  object NumParc: TLabel
                    Left = 81
                    Top = 0
                    Width = 402
                    Height = 27
                    Align = alClient
                    Caption = ' parcelle'
                    Color = clLime
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentColor = False
                    ParentFont = False
                    Layout = tlCenter
                    ExplicitWidth = 50
                    ExplicitHeight = 13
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
                    Images = MAP.DetIMG
                    TabOrder = 0
                    object btnCouper: TToolButton
                      Left = 0
                      Top = 0
                      Caption = 'ToolButton6'
                      ImageIndex = 4
                      OnClick = btnCouperClick
                    end
                    object btnCopier: TToolButton
                      Left = 27
                      Top = 0
                      Caption = 'ToolButton7'
                      ImageIndex = 5
                      OnClick = btnCopierClick
                    end
                    object btnColler: TToolButton
                      Left = 54
                      Top = 0
                      Caption = 'ToolButton8'
                      ImageIndex = 6
                      OnClick = btnCollerClick
                    end
                  end
                end
              end
            end
            object TSFactChoixRepetition: TTabSheet
              Caption = 'Choix R'#233'p'#233'titions'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ImageIndex = 1
              ParentFont = False
              TabVisible = False
              object Label15: TLabel
                Left = 0
                Top = 0
                Width = 483
                Height = 17
                Align = alTop
                AutoSize = False
                Caption = ' R'#233'p'#233'titions choisies'
                Color = clLime
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -13
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                ParentColor = False
                ParentFont = False
                ExplicitWidth = 376
              end
              object ChxRep: TCtnListView
                Left = 0
                Top = 17
                Width = 483
                Height = 386
                Columns = <
                  item
                    Caption = 'Choix'
                  end
                  item
                    Caption = 'R'#233'p'#233'tition'
                    Width = 300
                  end>
                ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect]
                NoColumnResize = False
                ColumnsFormat = <>
                Align = alClient
                BorderStyle = bsNone
                ColumnClick = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = []
                OnChanging = ChxRepChanging
                OnExit = ChxRepExit
                ParentColor = True
                ParentFont = False
                TabOrder = 0
                ViewStyle = vsReport
                OnKeyPress = ChxRepKeyPress
                OnChangeCheck = ChxRepChangeCheck
              end
            end
            object TSFactNiveau: TTabSheet
              Caption = 'TSFactNiveau'
              ImageIndex = 4
              TabVisible = False
              object grNiveau: TDBControlGridVert
                Left = 0
                Top = 27
                Width = 483
                Height = 376
                Align = alClient
                BorderStyle = bsNone
                Color = clWhite
                ColumnProportion = 50
                DataSource = Sniv
                DefaultDrawing = False
                Font.Charset = DEFAULT_CHARSET
                Font.Color = clWindowText
                Font.Height = -11
                Font.Name = 'MS Sans Serif'
                Font.Style = [fsBold]
                Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                ParentFont = False
                TabOrder = 0
                TitleFont.Charset = DEFAULT_CHARSET
                TitleFont.Color = clWindowText
                TitleFont.Height = -11
                TitleFont.Name = 'MS Sans Serif'
                TitleFont.Style = []
                AutoCreateControls = True
                UseHistoryCombobox = True
                ColorReadOnly = clWindow
              end
              object Panel4: TPanel
                Left = 0
                Top = 0
                Width = 483
                Height = 27
                Align = alTop
                BevelOuter = bvNone
                TabOrder = 1
                object Wizard4: TWizard
                  Left = 81
                  Top = 0
                  Width = 402
                  Height = 27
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
                  ExplicitWidth = 295
                end
                object Label1: TLabel
                  Left = 81
                  Top = 0
                  Width = 402
                  Height = 27
                  Align = alClient
                  Caption = ' niveau facteur'
                  Color = clLime
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentColor = False
                  ParentFont = False
                  Layout = tlCenter
                  ExplicitWidth = 87
                  ExplicitHeight = 13
                end
                object ToolBar2: TToolBar
                  Left = 0
                  Top = 0
                  Width = 81
                  Height = 27
                  Align = alLeft
                  AutoSize = True
                  ButtonHeight = 26
                  ButtonWidth = 27
                  Caption = 'ToolBar1'
                  Images = MAP.DetIMG
                  TabOrder = 0
                  object btnCutNiveau: TToolButton
                    Left = 0
                    Top = 0
                    Caption = 'ToolButton6'
                    ImageIndex = 4
                    Visible = False
                    OnClick = btnCouperClick
                  end
                  object btnCopyNiveau: TToolButton
                    Left = 27
                    Top = 0
                    Caption = 'ToolButton7'
                    ImageIndex = 5
                    Visible = False
                    OnClick = btnCopierClick
                  end
                  object btnPasteNiveau: TToolButton
                    Left = 54
                    Top = 0
                    Caption = 'ToolButton8'
                    ImageIndex = 6
                    Visible = False
                    OnClick = btnCollerClick
                  end
                end
              end
            end
            object TSParametresEssai: TTabSheet
              Caption = 'TSParametresEssai'
              ImageIndex = 5
              TabVisible = False
              object Panel5: TPanel
                Left = 0
                Top = 0
                Width = 483
                Height = 403
                Align = alClient
                BevelOuter = bvNone
                Caption = 'Panel11'
                TabOrder = 0
                object Label10: TLabel
                  Left = 0
                  Top = 0
                  Width = 483
                  Height = 29
                  Align = alTop
                  AutoSize = False
                  Caption = '  Param'#232'tres G'#233'n'#233'raux'
                  Color = clLime
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -13
                  Font.Name = 'MS Sans Serif'
                  Font.Style = [fsBold]
                  ParentColor = False
                  ParentFont = False
                  Layout = tlCenter
                  ExplicitWidth = 376
                end
                object grCar: TDBControlGridVert
                  Left = 0
                  Top = 29
                  Width = 483
                  Height = 374
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColumnProportion = 50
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
                  OnExit = grCarExit
                  AutoCreateControls = True
                  UseHistoryCombobox = True
                  ColorReadOnly = clWindow
                  OnCloseUp = grCarCloseUp
                  Columns = <
                    item
                      Expanded = False
                      FieldName = 'NbLigsEssai'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'NbColsEssai'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'NbRepEssai'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'NbFactsControle'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'IdDispositif'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'idtypeanalyse'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'ecartrg'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'nbrg'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'lgparc'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'NbDonneeManquante'
                      Visible = True
                      ScrollBars = ssVertical
                    end
                    item
                      Expanded = False
                      FieldName = 'MinRepetition'
                      Visible = True
                      ScrollBars = ssVertical
                    end>
                end
              end
            end
            object TSExportDispositif: TTabSheet
              Caption = 'TSExportDispositif'
              ImageIndex = 6
              TabVisible = False
              object PanelExportDispositif: TPanel
                Left = 0
                Top = 0
                Width = 483
                Height = 403
                Align = alClient
                TabOrder = 0
                object panelBordSaisieValeurs: TPanel
                  Left = 1
                  Top = 1
                  Width = 481
                  Height = 27
                  HelpType = htKeyword
                  Align = alTop
                  BevelOuter = bvNone
                  TabOrder = 0
                  object Wizard9: TWizard
                    Left = 81
                    Top = 0
                    Width = 400
                    Height = 27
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
                    ExplicitLeft = 108
                    ExplicitWidth = 434
                  end
                  object Label8: TLabel
                    Left = 81
                    Top = 0
                    Width = 400
                    Height = 27
                    Align = alClient
                    Caption = ' Saisie'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentFont = False
                    Transparent = True
                    Layout = tlCenter
                    ExplicitWidth = 55
                    ExplicitHeight = 20
                  end
                  object DBText1: TDBText
                    Left = 380
                    Top = 4
                    Width = 61
                    Height = 17
                    DataField = 'IdentObj'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -16
                    Font.Name = 'MS Sans Serif'
                    Font.Style = []
                    ParentFont = False
                    Transparent = True
                  end
                  object lblNumParc: TLabel
                    Left = 196
                    Top = 8
                    Width = 114
                    Height = 13
                    Caption = 'Parcelle non d'#233'finie'
                    Font.Charset = DEFAULT_CHARSET
                    Font.Color = clWindowText
                    Font.Height = -11
                    Font.Name = 'MS Sans Serif'
                    Font.Style = [fsBold]
                    ParentFont = False
                    Transparent = True
                  end
                  object Commandes: TToolBar
                    Left = 0
                    Top = 0
                    Width = 81
                    Height = 27
                    Align = alLeft
                    AutoSize = True
                    ButtonHeight = 26
                    ButtonWidth = 27
                    Caption = 'Commandes'
                    Images = MAP.DetIMG
                    TabOrder = 0
                    object BtnCutSaisie: TToolButton
                      Left = 0
                      Top = 0
                      Hint = 'Couper'
                      Caption = 'ToolButton1'
                      ImageIndex = 4
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = BtnCutSaisieClick
                    end
                    object BtnCopySaisie: TToolButton
                      Left = 27
                      Top = 0
                      Hint = 'Copier'
                      Caption = 'ToolButton2'
                      ImageIndex = 5
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = BtnCopySaisieClick
                    end
                    object BtnPasteSaisie: TToolButton
                      Left = 54
                      Top = 0
                      Hint = 'Coller'
                      Caption = 'ToolButton3'
                      ImageIndex = 6
                      ParentShowHint = False
                      ShowHint = True
                      OnClick = BtnPasteSaisieClick
                    end
                  end
                end
                object GrilleDispositifExport: TCtnStringGrid
                  Left = 1
                  Top = 28
                  Width = 481
                  Height = 374
                  Align = alClient
                  BorderStyle = bsNone
                  Color = clWhite
                  ColCount = 4
                  DefaultColWidth = 80
                  DefaultRowHeight = 15
                  DrawingStyle = gdsGradient
                  FixedCols = 0
                  Font.Charset = DEFAULT_CHARSET
                  Font.Color = clWindowText
                  Font.Height = -11
                  Font.Name = 'MS Sans Serif'
                  Font.Style = []
                  Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goDrawFocusSelected, goEditing]
                  ParentFont = False
                  TabOrder = 1
                  OnEnter = GrilleDispositifExportEnter
                  OnExit = GrilleDispositifExportExit
                  OnKeyPress = GrilleDispositifExportKeyPress
                  OnMouseDown = GrilleDispositifExportMouseDown
                  OnSelectCell = GrilleDispositifExportSelectCell
                  ReadOnly = False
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
            end
          end
        end
      end
    end
    object TSInformations: TTabSheet
      Caption = 'Informations'
      ImageIndex = 1
      object PanelInformations: TPanel
        Left = 0
        Top = 33
        Width = 678
        Height = 374
        Align = alClient
        AutoSize = True
        BevelOuter = bvNone
        Color = clSilver
        TabOrder = 0
        OnResize = PanelInformationsResize
        object PanelInfoLocalisation: TPanel
          Left = 0
          Top = 0
          Width = 678
          Height = 57
          Align = alTop
          BevelOuter = bvNone
          Color = clSilver
          TabOrder = 0
          object Label2: TLabel
            Left = 56
            Top = 12
            Width = 157
            Height = 16
            Caption = 'Localisation souhait'#233'e'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -13
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label3: TLabel
            Left = 4
            Top = 36
            Width = 135
            Height = 13
            Caption = 'Informations souhait'#233'es'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label4: TLabel
            Left = 376
            Top = 36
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
            Width = 225
            Height = 21
            Complete = True
            MinLengthComplete = 0
            TypeLibelle = tlLibelle
            UseSoap = False
            Dictionary = diDicLocalisationMesure
            ColorFiltered = clYellow
            Color = 8454143
            MaxLength = 40
            TabOrder = 0
          end
        end
        object JPSplitter3: TJPSplitter
          Left = 0
          Top = 57
          Width = 4
          Height = 317
          Cursor = crHSplit
          Orientation = soVertical
          LeftTopMargin = 20
          RightBottomMargin = 20
          BevelInner = bvRaised
          BevelOuter = bvNone
        end
        object ListeInfos: TDoubleDicListBox
          Left = 4
          Top = 57
          Width = 674
          Height = 317
          Align = alClient
          TabOrder = 2
          OnDragDrop = ListeInfosDragDrop
          ButtonWidth = 22
          ListColor = clWindow
          VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
          MoveOptions = [moDblClick, moDragDrop, moWithButton]
          BorderStyle = bsNone
          ListBorderStyle = bsNone
          OnLeftChange = ListeInfosLeftChange
          OnRightChange = ListeInfosRightChange
          DeleteFromLeft = False
          DeleteFromRight = False
          LeftDictionary = diDicVide
          RightDictionary = diDicTypeInformation
        end
      end
      object Panel19: TPanel
        Left = 0
        Top = 0
        Width = 678
        Height = 33
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 1
        Visible = False
        object Wizard5: TWizard
          Left = 0
          Top = 0
          Width = 678
          Height = 33
          Align = alClient
          Alignment = taRightJustify
          BackGroundEffect = bdLeft
          Caption = ' Liste des INFORMATIONS SOUHAITEES'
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
          ExplicitWidth = 571
        end
      end
    end
    object TSImplantations: TTabSheet
      Caption = 'Implantations pr'#233'vues'
      ImageIndex = 2
      object PanelImplantations: TPanel
        Left = 0
        Top = 0
        Width = 678
        Height = 407
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object JPSplitter1: TJvNetscapeSplitter
          Left = 256
          Top = 26
          Height = 381
          Align = alLeft
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitHeight = 368
        end
        object GrIPR: TDBControlGrid
          Left = 0
          Top = 26
          Width = 256
          Height = 381
          Cursor = crHandPoint
          Align = alLeft
          BorderStyle = bsNone
          Color = clWhite
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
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
          ClearSelection = False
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
          Columns = <
            item
              Expanded = False
              FieldName = 'IdentObj'
              Title.Caption = 'Code'
              Width = 77
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'CodeProtocole'
              Title.Caption = 'Code Protocole'
              Width = 99
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Permutation'
              Width = 77
              Visible = True
            end>
        end
        object Panel8: TPanel
          Left = 0
          Top = 0
          Width = 678
          Height = 26
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object Wizard2: TWizard
            Left = 54
            Top = 0
            Width = 624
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
            ExplicitWidth = 517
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
            EdgeInner = esNone
            EdgeOuter = esNone
            Images = MAP.BrIMG
            ParentColor = False
            TabOrder = 0
            object Plus: TToolButton
              Left = 0
              Top = 0
              Hint = 'Nouvelle implantation pr'#233'vue'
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
              Hint = 'Retirer une pr'#233'vision d'#39'implantation'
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
          Left = 266
          Top = 26
          Width = 412
          Height = 381
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 2
        end
      end
    end
    object TSEssaisAttaches: TTabSheet
      Caption = 'Essais r'#233'alis'#233's'
      ImageIndex = 4
      object pnRapportEssais: TPanel
        Left = 0
        Top = 0
        Width = 678
        Height = 407
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object JvNetscapeSplitter1: TJvNetscapeSplitter
          Left = 0
          Top = 220
          Width = 678
          Height = 10
          Cursor = crVSplit
          Align = alTop
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitWidth = 69
        end
        object JvNetscapeSplitter2: TJvNetscapeSplitter
          Left = 185
          Top = 230
          Height = 177
          Align = alLeft
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 264
          ExplicitTop = 264
          ExplicitHeight = 100
        end
        object Panel3: TPanel
          Left = 0
          Top = 0
          Width = 678
          Height = 26
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 0
          object Wizard10: TWizard
            Left = 54
            Top = 0
            Width = 624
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
            ExplicitWidth = 517
          end
          object Label11: TLabel
            Left = 108
            Top = 0
            Width = 57
            Height = 24
            Alignment = taCenter
            Caption = ' Essai'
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
          object txtEssaiAttache: TDBText
            Left = 220
            Top = 0
            Width = 121
            Height = 26
            Color = clLime
            DataField = 'IdentObj'
            DataSource = MAD.sBBIB2
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -19
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentColor = False
            ParentFont = False
            Transparent = True
          end
          object ToolBar3: TToolBar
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
            EdgeInner = esNone
            EdgeOuter = esNone
            Images = MAP.BrIMG
            ParentColor = False
            TabOrder = 0
            object ToolButton1: TToolButton
              Left = 0
              Top = 0
              Hint = 'Nouvelle implantation pr'#233'vue'
              Caption = 'Plus'
              Enabled = False
              ImageIndex = 0
              ParentShowHint = False
              ShowHint = True
              OnClick = PlusClick
            end
            object ToolButton3: TToolButton
              Left = 27
              Top = 0
              Hint = 'Retirer une pr'#233'vision d'#39'implantation'
              Caption = 'Moins'
              Enabled = False
              ImageIndex = 2
              ParentShowHint = False
              ShowHint = True
              OnClick = MoinsClick
            end
          end
        end
        object grEssaisAttaches: TDBControlGrid
          Left = 0
          Top = 26
          Width = 678
          Height = 194
          Cursor = crUpArrow
          Align = alTop
          BorderStyle = bsNone
          DataSource = MAD.sBBIB2
          DefaultDrawing = False
          DrawingStyle = gdsGradient
          FixedColor = clBlue
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          Options = [dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgAlwaysShowSelection, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
          ParentFont = False
          ReadOnly = True
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = clAqua
          TitleFont.Height = -11
          TitleFont.Name = 'MS Sans Serif'
          TitleFont.Style = [fsBold]
          OnDrawColumnCell = grEssaisAttachesDrawColumnCell
          OnTitleClick = grEssaisAttachesTitleClick
          ClearSelection = False
          AutoSizeColumns = True
          AutoSizeColumnIndex = 4
          SelectColumnsDialogStrings.Caption = 'Select columns'
          SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
          SelectColumnsDialogStrings.OK = '&OK'
          SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
          EditControls = <>
          RowsHeight = 17
          TitleRowHeight = 17
          AutoCreateControls = False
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
              FieldName = 'ANNEE'
              Title.Caption = 'Ann'#233'e'
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'identobj'
              Title.Caption = 'Code'
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'LIEUESSAI'
              Title.Caption = 'Lieu'
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'RUBRIQUE'
              Title.Caption = 'Rubrique'
              Width = 98
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'TYPEESSAI'
              Title.Caption = 'Type'
              Width = 50
              Visible = True
            end
            item
              Expanded = False
              FieldName = 'Regroupe'
              Width = 230
              Visible = True
            end>
        end
        object pnListeRapport: TPanel
          Left = 0
          Top = 230
          Width = 185
          Height = 177
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 2
          object grListeRapportsEssai: TDBControlGrid
            Left = 0
            Top = 0
            Width = 185
            Height = 177
            Cursor = crHandPoint
            Align = alClient
            BorderStyle = bsNone
            DataSource = MAD.sRapEssai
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
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            ClearSelection = False
            MultiSelect = True
            BevelInner = bvNone
            BevelOuter = bvNone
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
        end
        object pnRapport: TPanel
          Left = 195
          Top = 230
          Width = 483
          Height = 177
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 3
          object PCRapport: TPageControlEx
            Left = 0
            Top = 0
            Width = 483
            Height = 177
            ActivePage = TSDescription
            Align = alClient
            TabHeight = 0
            TabOrder = 0
            OnChange = PCRapportChange
            OnChanging = PCRapportChanging
            object TSDescription: TTabSheet
              Caption = 'Description '
              object GRRapport: TDBControlGridVert
                Left = 0
                Top = 0
                Width = 483
                Height = 157
                Align = alClient
                BorderStyle = bsNone
                ColumnProportion = 70
                DataSource = MAD.sRapEssai
                DefaultDrawing = False
                Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
                ReadOnly = True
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
            end
            object TSRapport: TTabSheet
              Caption = 'Rapport'
              ImageIndex = 1
            end
          end
        end
      end
    end
    object tsFichiers: TTabSheet
      Caption = 'Fichiers'
      ImageIndex = 5
      inline Fichiers: TframeFileView
        Left = 0
        Top = 0
        Width = 678
        Height = 407
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 678
        ExplicitHeight = 407
        inherited Bord: TPanel
          Width = 678
          ExplicitWidth = 678
        end
        inherited tbAffichage: TToolBar
          Width = 678
          ExplicitWidth = 678
        end
        inherited ListView: TListView
          Width = 678
          Height = 354
          ExplicitWidth = 678
          ExplicitHeight = 354
        end
        inherited ToolbarImages: TImageList
          Bitmap = {
            494C010107001400440115001500FFFFFFFF0510FFFFFFFFFFFFFFFF424D7600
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
    object TSCarteEssais: TTabSheet
      Caption = 'Cartes des essais'
      ImageIndex = 6
      inline frmGoogleMap: TframeGoogleMap
        Left = 0
        Top = 0
        Width = 678
        Height = 407
        Align = alClient
        TabOrder = 0
        ExplicitWidth = 678
        ExplicitHeight = 407
        inherited WebGoogleMap: TWebBrowser
          Width = 678
          Height = 381
          ExplicitWidth = 678
          ExplicitHeight = 381
          ControlData = {
            4C00000013460000612700000000000000000000000000000000000000000000
            000000004C000000000000000000000001000000E0D057007335CF11AE690800
            2B2E126208000000000000004C0000000114020000000000C000000000000046
            8000000000000000000000000000000000000000000000000000000000000000
            00000000000000000100000000000000000000000000000000000000}
        end
        inherited ToolBarGM: TToolBar
          Width = 678
          ExplicitWidth = 678
          inherited btnGoogleMapKml: TToolButton
            Enabled = False
          end
          inherited btnAddPoints: TToolButton
            OnClick = frmGoogleMapbtnAddPointsClick
          end
        end
      end
    end
  end
  object SetCAR: TCtnDataSet
    Left = 16
    Top = 136
  end
  object SCAR: TDataSource
    DataSet = SetCAR
    Left = 48
    Top = 136
  end
  object SetFAC: TCtnDataSet
    Active = True
    BeforeScroll = SetFACBeforeScroll
    Left = 108
    Top = 112
  end
  object SFAC: TDataSource
    DataSet = SetFAC
    Left = 136
    Top = 112
  end
  object SetNIV: TCtnDataSet
    BeforePost = SetNIVBeforePost
    Left = 16
    Top = 184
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
    object SetNIVCorresNiveau: TWordField
      Alignment = taLeftJustify
      FieldName = 'CorresNiveau'
      Visible = False
    end
    object SetNIVTemoin: TBooleanField
      DisplayLabel = 'T'#233'moin'
      FieldName = 'Temoin'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 60
    end
    object SetNIVUtile: TBooleanField
      DisplayWidth = 10
      FieldName = 'Utile'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVCodeNFacteur: TStringField
      DisplayLabel = 'Code Niveau'
      FieldName = 'CodeNFacteur'
      Size = 9
    end
    object SetNIVRegroupe: TBooleanField
      DisplayWidth = 10
      FieldName = 'Regroupe'
      DisplayValues = 'Oui;Non'
    end
    object SetNIVIdTypeNiveau: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Type Niveau Facteur'
      DisplayWidth = 30
      FieldName = 'IdTypeNiveau'
    end
    object SetNIVIdEchantillon: TIntegerField
      FieldName = 'IdEchantillon'
    end
    object SetNIVidtypecodeniveau: TIntegerField
      FieldName = 'idtypecodeniveau'
    end
  end
  object Sniv: TDataSource
    DataSet = SetNIV
    Left = 48
    Top = 184
  end
  object MIOC: TMasterCtnHECIOC50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnList = ListeIOC
    ReadWrite = True
    Left = 136
    Top = 140
  end
  object IOC: TCtnHECIOC50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = ListeIOC
    ReadWrite = True
    _01_IdObj = 0
    _04_IdProtocole = 0
    _06_IdRecord = 0
    _08_IdInformation = 0
    _10_IdLocalisation = 0
    PrepareDictionary = True
    CtnMasterSource = MIOC
    CtnMasterFields = 'Identobj;'
    Left = 136
    Top = 220
  end
  object ListeIOC: TCtnObjectList
    CtnMaster = MIOC
    CtnDetail = IOC
    ReadWrite = True
    ReadOnly = False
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
        Control = PanelTVCommande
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
        Control = GrIPR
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
        Control = TSFactNiveaux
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
        Control = ChxRep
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
        Control = GrFAC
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
        Control = GrilleDispositif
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
        Control = GrNIV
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
        Control = GrTOC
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
        Control = TVPRO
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
        Control = LocalisationSouhaitee
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = btnDispositif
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
        Control = btnCouper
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
        Control = btnCopier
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
        Control = Moins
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
        Control = Plus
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
        Control = ListeInfos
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
        Control = btnEchantillons
        SavePosition = False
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
        Control = btngrNivCut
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
        Control = btngrNivCopy
        SavePosition = False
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
        Control = btnGrNivPaste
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
        Control = btnCompleterNiveaux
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
        Control = grNiveau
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
        Control = PanelFacteur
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
        Control = TSFactChoixRepetition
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
        Control = grCar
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
        Control = GrilleDispositifExport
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
        Control = BtnPasteSaisie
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
        Control = BtnCutSaisie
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
        Control = Fichiers.Bord
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = Fichiers.ListView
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
        Control = grEssaisAttaches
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
        Control = GRRapport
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
        Control = grListeRapportsEssai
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
        Control = frmGoogleMap.ToolBarGM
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
        Control = frmGoogleMap.btnGMSearch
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
        Control = frmGoogleMap.WebGoogleMap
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
        Control = frmGoogleMap.btnAddPoints
        SavePosition = False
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
        Control = frmGoogleMap.btnCopierGoogleMapLink
        SavePosition = False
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
        Control = frmGoogleMap.btnGoogleMapKml
        SavePosition = False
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
    Color = clMoneyGreen
    Left = 216
    Top = 220
  end
  object IniManagerIPR: TIniManager
    NomSection = 'DetIPR'
    Panels = <
      item
        Control = PanelTVCommande
        SavePosition = False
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
        Control = PanelFacteur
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
        Control = grEssaisAttaches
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
        Control = GRRapport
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
        Control = grListeRapportsEssai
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
    Color = clMoneyGreen
    Left = 292
    Top = 221
  end
  object CreationDispMenu: TPopupMenu
    Left = 214
    Top = 164
    object Tiragealatoire1: TMenuItem
      Caption = 'Tirage &al'#233'atoire'
      OnClick = tirageBtnClick
    end
    object Permutationcirculaire: TMenuItem
      Caption = '&Permutation circulaire'
      OnClick = PermuteBtnClick
    end
    object Planif: TMenuItem
      Caption = '&Tirage partiellement '#233'quilibr'#233' pour le voisinage'
      OnClick = PlanifClick
    end
    object Contrainte: TMenuItem
      Caption = 
        'T&irage partiellement '#233'quilibr'#233' pour le voisinage avec contraint' +
        'es'
      OnClick = PlanifClick
    end
  end
end
