inherited dlgStrucInter: TdlgStrucInter
  Left = 243
  Top = 7
  Width = 937
  Height = 742
  BorderStyle = bsSizeable
  Caption = 'Structuration des interactions'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Dendro: TDendrogram [0]
    Left = 0
    Top = 27
    Width = 929
    Height = 474
    Align = alClient
    ClusterMethod = cmSingleLink
    ColorScale = clBlack
    ColorScaleBackGnd = clSilver
    ColorDendrogram = clBlack
    ColorDendrogramBackGnd = 16245198
    ColorScheme = csBWG
    CrossHair.Color = clRed
    CrossHair.Layer = 1
    CrossHair.Mode = chBoth
    CrossHair.LineType = psDot
    CrossHair.LineWid = 1
    DecPlaces = -2
    DistHigh = 100.000000000000000000
    DistMeasure = dmEuclid
    FlexAlpha = 0.500000000000000000
    FrameStyle = fsNone
    Margin = 20
    MouseAction = maPan
    ObjHigh = 1.000000000000000000
    Orientation = dirDownward
    PopupMenu = PopMenDendro
    ScaleWidth = 30
    ScaleHeight = 60
    ShowClassColors = False
    OnBeforeShowObjLabel = DendroBeforeShowObjLabel
  end
  inherited Bord: TPanel
    Width = 929
    inherited Wizard: TWizard
      Left = 108
      Width = 821
    end
    inherited Indic: TLabel
      Left = 108
      Width = 821
      Caption = ' Structuration des interactions'
    end
    inherited Commandes: TToolBar
      Width = 108
      object btnCopy: TToolButton
        Left = 54
        Top = 0
        Caption = 'btnCopy'
        ImageIndex = 5
        OnClick = btnCopyClick
      end
      object btnColler: TToolButton
        Left = 81
        Top = 0
        Caption = 'btnColler'
        Enabled = False
        ImageIndex = 6
      end
    end
  end
  object Panel1: TPanel [2]
    Left = 0
    Top = 501
    Width = 929
    Height = 188
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 152
      Width = 113
      Height = 13
      Caption = 'Couleur de l'#39#233'chelle'
    end
    object Label2: TLabel
      Left = 16
      Top = 108
      Width = 150
      Height = 13
      Caption = 'Couleur du Dendrogramme'
    end
    object Label3: TLabel
      Left = 16
      Top = 60
      Width = 135
      Height = 13
      Caption = 'Fond du Dendrogramme'
    end
    object Label4: TLabel
      Left = 16
      Top = 12
      Width = 98
      Height = 13
      Caption = 'Fond de l'#39#233'chelle'
    end
    object Label8: TLabel
      Left = 376
      Top = 164
      Width = 64
      Height = 13
      Caption = 'Flex. Alpha'
    end
    object Label5: TLabel
      Left = 624
      Top = 12
      Width = 141
      Height = 13
      Caption = 'Ajuster l'#39#233'chelle (0..Max)'
    end
    object LblScaleWidth: TLabel
      Left = 624
      Top = 60
      Width = 113
      Height = 13
      Caption = 'Largeur de l'#39#233'chelle'
    end
    object Label6: TLabel
      Left = 624
      Top = 108
      Width = 36
      Height = 13
      Caption = 'Marge'
    end
    object RGOrientation: TRadioGroup
      Left = 168
      Top = 19
      Width = 105
      Height = 89
      Caption = ' Orientation '
      ItemIndex = 1
      Items.Strings = (
        'Haut '
        'Bas'
        'Gauche'
        'Droite')
      TabOrder = 0
      OnClick = RGOrientationClick
    end
    object CSelScale: TColSel
      Left = 16
      Top = 166
      Width = 145
      Height = 22
      ColorBarWidth = 30
      Enabled = True
      NumColors = 20
      SelColor = clBlack
      TabOrder = 1
      OnChange = CSelScaleChange
    end
    object CSelDendro: TColSel
      Left = 16
      Top = 126
      Width = 145
      Height = 22
      ColorBarWidth = 30
      Enabled = True
      NumColors = 20
      SelColor = clBlack
      TabOrder = 2
      OnChange = CSelDendroChange
    end
    object CSelDendroBG: TColSel
      Left = 16
      Top = 30
      Width = 145
      Height = 22
      ColorBarWidth = 30
      Enabled = True
      NumColors = 20
      SelColor = 16245198
      TabOrder = 3
      OnChange = CSelDendroBGChange
    end
    object CSelScaleBG: TColSel
      Left = 16
      Top = 78
      Width = 145
      Height = 22
      ColorBarWidth = 30
      Enabled = True
      NumColors = 20
      SelColor = clSilver
      TabOrder = 4
      OnChange = CSelScaleBGChange
    end
    object RGDistMode: TRadioGroup
      Left = 280
      Top = 19
      Width = 169
      Height = 129
      Caption = ' Calcul des distances '
      ItemIndex = 3
      Items.Strings = (
        'Coefficient de Jaccard'
        'Distance de Manhattan'
        'Euclidienne'
        'Euclidienne carr'#233
        'Coefficient Dice'
        'Utilisateur')
      TabOrder = 5
      OnClick = RGDistModeClick
    end
    object RGClustMeth: TRadioGroup
      Left = 456
      Top = 19
      Width = 153
      Height = 129
      Caption = ' M'#233'thode d'#39'agr'#233'gation '
      ItemIndex = 1
      Items.Strings = (
        'Single Linkage'
        'Complete Linkage'
        'Ward'#39's Algorithm'
        'Average Linkage'
        'Flexible Linkage'
        'Unweighted Pairs')
      TabOrder = 6
      OnClick = RGClustMethClick
    end
    object SBarAlpha: TScrollBar
      Left = 456
      Top = 160
      Width = 153
      Height = 20
      Min = 50
      PageSize = 0
      Position = 50
      TabOrder = 7
      OnChange = SBarAlphaChange
    end
    object SBarHigh: TScrollBar
      Left = 624
      Top = 32
      Width = 169
      Height = 20
      Max = 200
      Min = 10
      PageSize = 0
      Position = 100
      TabOrder = 8
      OnChange = SBarHighChange
    end
    object SBarHorzScaleWid: TScrollBar
      Left = 624
      Top = 80
      Width = 169
      Height = 20
      PageSize = 0
      Position = 60
      TabOrder = 9
      OnChange = SBarHorzScaleWidChange
    end
    object SBarMargin: TScrollBar
      Left = 624
      Top = 128
      Width = 169
      Height = 20
      PageSize = 0
      Position = 70
      TabOrder = 10
      OnChange = SBarMarginChange
    end
    object btnInverser: TButton
      Left = 176
      Top = 160
      Width = 145
      Height = 25
      Caption = 'Inverser'
      TabOrder = 11
      OnClick = btnInverserClick
    end
  end
  object StatusBar1: TStatusBar [3]
    Left = 0
    Top = 689
    Width = 929
    Height = 19
    Panels = <>
  end
  inherited BrIMG: TImageList
    Left = 858
    Top = 610
  end
  inherited IniDlg: TIniManager
    Left = 856
    Top = 560
  end
  object PopMenDendro: TPopupMenu
    Left = 840
    Top = 512
    object Zoom111: TMenuItem
      Caption = 'Zoom 1:1'
    end
    object Pan1: TMenuItem
      Caption = 'Pan'
      OnClick = Pan1Click
    end
    object ZoomWindow1: TMenuItem
      Caption = 'Zoom by Window'
      OnClick = ZoomWindow1Click
    end
    object ZoombyMouseDrag1: TMenuItem
      Caption = 'Zoom by Mouse Drag'
      OnClick = ZoombyMouseDrag1Click
    end
    object DragCrosshair1: TMenuItem
      Caption = 'Drag Crosshair'
      OnClick = DragCrosshair1Click
    end
  end
end
