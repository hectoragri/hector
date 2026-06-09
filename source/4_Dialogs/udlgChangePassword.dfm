inherited dlgChangePassword: TdlgChangePassword
  Caption = 'Changement mot de passe'
  ClientWidth = 318
  ExplicitWidth = 324
  ExplicitHeight = 164
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 40
    Width = 119
    Height = 13
    Caption = 'Ancien mot de passe'
  end
  object Label2: TLabel [1]
    Left = 8
    Top = 72
    Width = 131
    Height = 13
    Caption = 'Nouveau mot de passe'
    Enabled = False
  end
  object Label3: TLabel [2]
    Left = 8
    Top = 104
    Width = 144
    Height = 13
    Caption = 'V'#233'rification mot de passe'
    Enabled = False
  end
  inherited Bord: TPanel
    Width = 318
    ExplicitWidth = 318
    inherited Wizard: TWizard
      Width = 264
      ExplicitWidth = 264
    end
    inherited Indic: TLabel
      Width = 264
      Height = 27
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Top = 0
        Enabled = False
        ExplicitTop = 0
      end
      inherited NO: TToolButton
        Top = 0
        ExplicitTop = 0
      end
    end
  end
  object edtOldPassword: TEdit [4]
    Left = 157
    Top = 30
    Width = 153
    Height = 21
    PasswordChar = '*'
    TabOrder = 1
    OnChange = edtOldPasswordChange
  end
  object edtNewPassword: TEdit [5]
    Left = 157
    Top = 64
    Width = 153
    Height = 21
    Enabled = False
    PasswordChar = '*'
    TabOrder = 2
  end
  object edtVerifPassword: TEdit [6]
    Left = 157
    Top = 96
    Width = 153
    Height = 21
    Enabled = False
    PasswordChar = '*'
    TabOrder = 3
    OnChange = edtOldPasswordChange
  end
end
