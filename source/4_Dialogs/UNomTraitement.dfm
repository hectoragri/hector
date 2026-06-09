inherited NomTraitementDlg: TNomTraitementDlg
  Caption = 'Nom du mod'#232'le'
  ClientHeight = 93
  OldCreateOrder = True
  ExplicitWidth = 276
  ExplicitHeight = 125
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 216
      Height = 27
      Alignment = taCenter
      Caption = 'Nom du mod'#232'le'
      ExplicitWidth = 88
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Top = 0
        ExplicitTop = 0
      end
      inherited NO: TToolButton
        Top = 0
        ExplicitTop = 0
      end
    end
  end
  object NomTraitement: THistoryComboBox [1]
    Left = 8
    Top = 40
    Width = 241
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
    TabOrder = 1
    OnKeyPress = NomTraitementKeyPress
    OnKeyUp = NomTraitementKeyUp
    AutoHistory = True
    AutoHistoryLimit = 0
    AutoHistoryDirection = ahdFirst
    AutoSynchronize = True
    ReturnIsTab = False
    FileLookup = False
    Persist.Enable = True
    Persist.Storage = stInifile
    Persist.Key = 'history.ini'
    Persist.Section = 'NomTraitement'
    Persist.Count = 0
    Persist.MaxCount = False
    MatchCase = False
    ModifiedColor = clHighlight
    ShowModified = False
    ItemIndex = -1
    HistoryId = 'NomTraitement'
  end
end
