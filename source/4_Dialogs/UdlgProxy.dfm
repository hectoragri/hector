inherited dlgProxy: TdlgProxy
  Caption = 'Identification proxy internet'
  ClientWidth = 332
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel [0]
    Left = 8
    Top = 64
    Width = 58
    Height = 13
    Caption = 'Utilisateur'
  end
  object Label3: TLabel [1]
    Left = 8
    Top = 88
    Width = 77
    Height = 13
    Caption = 'Mot de passe'
  end
  inherited Bord: TPanel
    Width = 332
    inherited Wizard: TWizard
      Width = 278
    end
    inherited Indic: TLabel
      Width = 278
      Caption = ' Identification proxy Internet'
    end
  end
  object chkBasicAuthentification: TCheckBox [3]
    Left = 120
    Top = 40
    Width = 153
    Height = 17
    Caption = 'Basic authentification'
    TabOrder = 1
    OnKeyUp = edtProxyPasswordKeyUp
  end
  object edtProxyUserName: TEdit [4]
    Left = 120
    Top = 64
    Width = 193
    Height = 21
    TabOrder = 2
    OnKeyUp = edtProxyPasswordKeyUp
  end
  object edtProxyPassword: TEdit [5]
    Left = 120
    Top = 88
    Width = 193
    Height = 21
    PasswordChar = '*'
    TabOrder = 3
    OnKeyUp = edtProxyPasswordKeyUp
  end
  inherited IniDlg: TIniManager
    NomSection = 'dlgProxy'
  end
end
