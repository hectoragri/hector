inherited detRapEssai: TdetRapEssai
  Left = 606
  Top = 198
  Caption = 'Rapport Essai'
  OldCreateOrder = True
  ExplicitWidth = 420
  ExplicitHeight = 397
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Wizard1: TWizard
      Left = 297
      Width = 107
      ExplicitLeft = 297
      ExplicitWidth = 107
    end
    inherited Indic: TLabel
      Width = 113
      Caption = 'Rapport essai'
      ExplicitWidth = 113
    end
    inherited Commandes: TToolBar
      Width = 297
      ExplicitWidth = 297
      object btnSauveRapport: TToolButton
        Left = 189
        Top = 0
        Hint = 'Enregistrer le rapport dans un fichier'
        Caption = 'btnSauveRapport'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSauveRapportClick
      end
      object btnOuvrirDansWord: TToolButton
        Left = 216
        Top = 0
        Hint = 'Ouvrir le rapport avec Word'
        Caption = 'btnOuvrirDansWord'
        ImageIndex = 42
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOuvrirDansWordClick
      end
      object btnAjoute: TToolButton
        Left = 243
        Top = 0
        Hint = 'Cr'#233'e un nouveau rapport'
        Caption = 'btnAjoute'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnAjouteClick
      end
      object btnSuppr: TToolButton
        Left = 270
        Top = 0
        Hint = 'Supprime le rapport '
        Caption = 'btnSuppr'
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSupprClick
      end
    end
  end
  object PC: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    ActivePage = TSDescription
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    OnChanging = PCChanging
    object TSDescription: TTabSheet
      Caption = 'Description '
      object GRRapport: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 404
        Height = 312
        Align = alClient
        BorderStyle = bsNone
        ColumnProportion = 50
        DataSource = MAD.sRapEssai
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
    end
    object TSRapport: TTabSheet
      Caption = 'Rapport'
      ImageIndex = 1
      ExplicitTop = 0
      ExplicitWidth = 0
      ExplicitHeight = 0
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'detRapEssai'
    Panels = <
      item
        Control = GRRapport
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
        Control = btnSuppr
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
        Control = btnColler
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
  end
end
