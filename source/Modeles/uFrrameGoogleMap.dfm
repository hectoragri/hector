object frameGoogleMap: TframeGoogleMap
  Left = 0
  Top = 0
  Width = 659
  Height = 488
  TabOrder = 0
  object WebGoogleMap: TWebBrowser
    Left = 0
    Top = 26
    Width = 659
    Height = 462
    Align = alClient
    TabOrder = 0
    ExplicitLeft = 16
    ExplicitTop = 128
    ExplicitWidth = 688
    ExplicitHeight = 421
    ControlData = {
      4C0000001C440000C02F00000000000000000000000000000000000000000000
      000000004C000000000000000000000001000000E0D057007335CF11AE690800
      2B2E126208000000000000004C0000000114020000000000C000000000000046
      8000000000000000000000000000000000000000000000000000000000000000
      00000000000000000100000000000000000000000000000000000000}
  end
  object ToolBarGM: TToolBar
    Left = 0
    Top = 0
    Width = 659
    Height = 26
    AutoSize = True
    ButtonHeight = 26
    ButtonWidth = 27
    Caption = 'ToolBarGM'
    Images = MAP.DetIMG
    GradientDirection = gdHorizontal
    TabOrder = 1
    object btnGMClearPolygone: TToolButton
      Left = 0
      Top = 0
      Hint = 'Effacer le contour de la parcelle'
      Caption = 'btnGMClearPolygone'
      ImageIndex = 31
      ParentShowHint = False
      ShowHint = True
    end
    object ToolButton4: TToolButton
      Left = 27
      Top = 0
      Width = 8
      Caption = 'ToolButton4'
      ImageIndex = 3
      Style = tbsSeparator
    end
    object edtGMAdresse: THistoryComboBox
      Left = 35
      Top = 0
      Width = 187
      Height = 21
      Color = clWindow
      AutoFocus = False
      ButtonWidth = 19
      Flat = False
      FlatLineColor = clBlack
      FlatParentColor = True
      Etched = False
      FocusBorder = False
      Ctl3D = True
      DropWidth = 0
      Enabled = True
      LabelPosition = lpLeftTop
      LabelMargin = 4
      LabelTransparent = False
      LabelAlwaysEnabled = False
      LabelFont.Charset = DEFAULT_CHARSET
      LabelFont.Color = clWindowText
      LabelFont.Height = -11
      LabelFont.Name = 'Tahoma'
      LabelFont.Style = []
      ParentCtl3D = False
      TabOrder = 0
      OnKeyUp = edtGMAdresseKeyUp
      AutoHistory = True
      AutoHistoryLimit = 0
      AutoHistoryDirection = ahdFirst
      AutoSynchronize = True
      ReturnIsTab = False
      FileLookup = False
      Persist.Enable = True
      Persist.Storage = stInifile
      Persist.Key = 'history.ini'
      Persist.Section = 'edtgmAdresse'
      Persist.Count = 0
      Persist.MaxCount = False
      MatchCase = False
      ModifiedColor = clHighlight
      ShowModified = False
      ItemIndex = -1
      HistoryId = 'edtgmAdresse'
    end
    object btnGMSearch: TToolButton
      Left = 222
      Top = 0
      Hint = 'Chercher une adresse'
      Caption = 'btnGMSearch'
      ImageIndex = 40
      ParentShowHint = False
      ShowHint = True
      OnClick = btnGMSearchClick
    end
    object btnCopierGoogleMapLink: TToolButton
      Left = 249
      Top = 0
      Hint = 'Copie le lien de la carte dans le presse papier'
      Caption = 'btnCopier'
      ImageIndex = 5
      ParentShowHint = False
      ShowHint = True
      OnClick = btnCopierGoogleMapLinkClick
    end
    object btnGoogleMapKml: TToolButton
      Left = 276
      Top = 0
      Hint = 'Copie les coordonn'#233'es du polygone dans le presse papier'
      Caption = 'btnGoogleMapKml'
      ImageIndex = 25
      ParentShowHint = False
      ShowHint = True
      OnClick = btnGoogleMapKmlClick
    end
    object btnAddPoints: TToolButton
      Left = 303
      Top = 0
      Hint = 'Ajouter des points sur la carte'
      Caption = 'Ajouter des points'
      ImageIndex = 26
      ParentShowHint = False
      ShowHint = True
    end
  end
end
