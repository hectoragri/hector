inherited DetUTI: TDetUTI
  Caption = 'DetUTI'
  ClientHeight = 477
  ClientWidth = 691
  OnCreate = FormCreate
  ExplicitWidth = 707
  ExplicitHeight = 516
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 691
    ExplicitWidth = 691
    inherited Wizard1: TWizard
      Left = 270
      Width = 421
      ExplicitLeft = 243
      ExplicitWidth = 161
    end
    inherited Indic: TLabel
      Width = 181
      Caption = 'Gestion des utilisteurs'
      ExplicitWidth = 181
    end
    inherited Commandes: TToolBar
      Width = 270
      ExplicitWidth = 270
      object tbChangePassword: TToolButton
        Left = 189
        Top = 0
        Hint = 'Change le mot de passe de l'#39'utilisateur'
        Caption = 'tbChangePassword'
        ImageIndex = 29
        ParentShowHint = False
        ShowHint = True
        OnClick = tbChangePasswordClick
      end
      object tbActiveUtilisateur: TToolButton
        Left = 216
        Top = 0
        Hint = 'Active/Desactive l'#39'utilisateur'
        Caption = 'tbActiveUtilisateur'
        ImageIndex = 40
      end
      object btnAfficheMdp: TToolButton
        Left = 243
        Top = 0
        Caption = 'btnAfficheMdp'
        ImageIndex = 17
        OnClick = btnAfficheMdpClick
      end
    end
  end
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 691
    Height = 451
    Align = alClient
    Caption = 'Panel1'
    TabOrder = 1
    object grUti: TDBControlGridVert
      Left = 1
      Top = 1
      Width = 689
      Height = 449
      Align = alClient
      ColumnProportion = 50
      DataSource = MadUtilisateur.dsUTI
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
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grUti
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
      end>
    Left = 8
    Top = 240
  end
end
