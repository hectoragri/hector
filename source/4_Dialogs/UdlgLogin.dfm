inherited dialogLogin: TdialogLogin
  Left = 278
  Caption = 'Identification'
  ClientHeight = 260
  ClientWidth = 331
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object UserName: TLabel [0]
    Left = 64
    Top = 32
    Width = 85
    Height = 13
    Caption = 'Nom utilisateur'
  end
  object password: TLabel [1]
    Left = 64
    Top = 88
    Width = 77
    Height = 13
    Caption = 'Mot de passe'
  end
  object lbAlias1: TLabel [2]
    Left = 64
    Top = 168
    Width = 129
    Height = 13
    Caption = 'Alias base de donn'#233'es'
  end
  object lbAlias2: TLabel [3]
    Left = 64
    Top = 216
    Width = 95
    Height = 13
    Caption = 'Alias base photo'
    Visible = False
  end
  object texteAppli: TJvLabel [4]
    Left = 0
    Top = 27
    Width = 25
    Height = 233
    Align = alLeft
    Alignment = taCenter
    Caption = 'texteAppli'
    Color = clHotLight
    BiDiMode = bdLeftToRight
    ParentBiDiMode = False
    Font.Charset = ANSI_CHARSET
    Font.Color = clWhite
    Font.Height = -19
    Font.Name = 'AvantGarde Bk BT'
    Font.Style = [fsBold]
    ParentColor = False
    ParentFont = False
    ShadowPos = spRightTop
    Angle = 90
    AutoOpenURL = False
    HintColor = clHotLight
    HotTrackFont.Charset = ANSI_CHARSET
    HotTrackFont.Color = clWindowText
    HotTrackFont.Height = -19
    HotTrackFont.Name = 'AvantGarde Bk BT'
    HotTrackFont.Style = []
    ExplicitHeight = 93
  end
  inherited Bord: TPanel
    Width = 331
    ExplicitWidth = 331
    inherited Wizard: TWizard
      Width = 277
      ExplicitWidth = 277
    end
    inherited Indic: TLabel
      Width = 277
      Height = 27
      Caption = ' Identification'
      ExplicitWidth = 277
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Top = 0
      end
      inherited NO: TToolButton
        Top = 0
      end
    end
  end
  object edtUserName: TEdit [6]
    Left = 64
    Top = 48
    Width = 249
    Height = 21
    TabOrder = 1
    OnKeyPress = edtUserNameKeyPress
    OnKeyUp = edtUserNameKeyUp
  end
  object edtPassword: TEdit [7]
    Left = 64
    Top = 104
    Width = 249
    Height = 21
    PasswordChar = '*'
    TabOrder = 2
    OnKeyUp = edtUserNameKeyUp
  end
  object cbAlias1: TComboBox [8]
    Left = 64
    Top = 184
    Width = 249
    Height = 21
    ItemHeight = 13
    TabOrder = 3
  end
  object cbAlias2: TComboBox [9]
    Left = 64
    Top = 232
    Width = 249
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    Visible = False
  end
  inherited BrIMG: TImageList
    Left = 26
    Top = 42
  end
  inherited IniDlg: TIniManager
    NomSection = 'dlgLogin'
  end
end
