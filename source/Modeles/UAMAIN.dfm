object AMain: TAMain
  Left = 240
  Top = 61
  Caption = 'MainForm'
  ClientHeight = 667
  ClientWidth = 1007
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  OnResize = FormResize
  PixelsPerInch = 96
  TextHeight = 13
  object PC: TPageControlEx
    Left = 0
    Top = 0
    Width = 1007
    Height = 648
    ActivePage = BROWSE
    Align = alClient
    Style = tsFlatButtons
    TabHeight = 0
    TabOrder = 0
    object BROWSE: TTabSheet
      Caption = 'Hector'
      TabVisible = False
      object RECEPTACLE: TPanel
        Left = 0
        Top = 0
        Width = 999
        Height = 644
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object VertSplitter: TJvNetscapeSplitter
          Left = 273
          Top = 0
          Width = 9
          Height = 644
          Align = alLeft
          Color = clAppWorkSpace
          MinSize = 1
          ParentColor = False
          Maximized = False
          Minimized = False
          ButtonCursor = crDefault
          ExplicitLeft = 282
        end
        object PanelGroupeBrTV: TPanel
          Left = 0
          Top = 0
          Width = 273
          Height = 644
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object HorSplitter: TJvNetscapeSplitter
            Left = 0
            Top = 545
            Width = 273
            Height = 9
            Cursor = crVSplit
            Align = alBottom
            Color = clAppWorkSpace
            MinSize = 1
            ParentColor = False
            Maximized = False
            Minimized = False
            ButtonCursor = crDefault
            WindowsButtons = [wbMax]
            ExplicitTop = 281
          end
          object PanelTreeView: TPanel
            Left = 0
            Top = 0
            Width = 273
            Height = 545
            Align = alClient
            BevelOuter = bvNone
            TabOrder = 0
          end
          object PanelBrowser: TPanel
            Left = 0
            Top = 554
            Width = 273
            Height = 90
            Align = alBottom
            BevelOuter = bvNone
            TabOrder = 1
          end
        end
        object PanelDetail: TPanel
          Left = 282
          Top = 0
          Width = 717
          Height = 644
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 1
        end
      end
    end
  end
  object Action: TdfsStatusBar
    Left = 0
    Top = 648
    Width = 1007
    Height = 19
    Panels = <
      item
        PanelType = sptCapsLock
        Text = ' CAPS '
        Enabled = True
        Width = 41
        AutoFit = True
      end
      item
        PanelType = sptNumLock
        Text = ' NUM '
        Enabled = True
        Width = 40
        AutoFit = True
      end
      item
        Grayed = True
        Enabled = True
        Width = 50
        AutoFit = False
      end
      item
        Alignment = taCenter
        Grayed = True
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Enabled = True
        Width = 50
        AutoFit = False
      end>
  end
  object PanelManager: TPanelManager
    Container = RECEPTACLE
    LeBrowse = PanelBrowser
    GroupeBrTV = PanelGroupeBrTV
    LeOrganizer = PanelTreeView
    Ledetail = PanelDetail
    VSplitter = VertSplitter
    Hsplitter = HorSplitter
    SplittersSize = 9
    AncredSize = 0
    Active = False
    Hproportion = 2.000000000000000000
    Vproportion = 0.250000000000000000
    Arrangement = 4
    Left = 368
    Top = 127
  end
end
