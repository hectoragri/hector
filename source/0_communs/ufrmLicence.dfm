object frmLicence: TfrmLicence
  Left = 0
  Top = 0
  Caption = 'Enregistrement licence'
  ClientHeight = 197
  ClientWidth = 477
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 168
    Top = 16
    Width = 31
    Height = 13
    Caption = 'Label1'
  end
  object Label2: TLabel
    Left = 84
    Top = 16
    Width = 78
    Height = 13
    Caption = 'Num'#233'ro de s'#233'rie'
  end
  object Label3: TLabel
    Left = 80
    Top = 73
    Width = 58
    Height = 13
    Caption = 'Autorisation'
  end
  object Label15: TLabel
    Left = 48
    Top = 96
    Width = 266
    Height = 13
    Caption = 'Nombre de jours de test (sans valider le code) restant :'
  end
  object Label14: TLabel
    Left = 368
    Top = 96
    Width = 40
    Height = 13
    Hint = 'Autorisation 2001'
    Caption = 'Il reste'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object Label4: TLabel
    Left = 80
    Top = 52
    Width = 48
    Height = 13
    Caption = 'Utilisateur'
  end
  object edtAutorisation: TEdit
    Left = 168
    Top = 69
    Width = 121
    Height = 21
    TabOrder = 0
  end
  object CancelBtn: TBitBtn
    Left = 232
    Top = 150
    Width = 82
    Height = 27
    Caption = 'Continuer'
    TabOrder = 1
    Kind = bkCancel
    Margin = 2
    Spacing = -1
    IsControl = True
  end
  object Panel1: TPanel
    Left = 344
    Top = 136
    Width = 88
    Height = 55
    BevelOuter = bvNone
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 2
    Visible = False
    object OKBtn: TBitBtn
      Left = 4
      Top = 14
      Width = 82
      Height = 27
      Caption = '&Valider'
      Default = True
      TabOrder = 0
      Glyph.Data = {
        DE010000424DDE01000000000000760000002800000024000000120000000100
        0400000000006801000000000000000000001000000000000000000000000000
        80000080000000808000800000008000800080800000C0C0C000808080000000
        FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00333333333333
        3333333333333333333333330000333333333333333333333333F33333333333
        00003333344333333333333333388F3333333333000033334224333333333333
        338338F3333333330000333422224333333333333833338F3333333300003342
        222224333333333383333338F3333333000034222A22224333333338F338F333
        8F33333300003222A3A2224333333338F3838F338F33333300003A2A333A2224
        33333338F83338F338F33333000033A33333A222433333338333338F338F3333
        0000333333333A222433333333333338F338F33300003333333333A222433333
        333333338F338F33000033333333333A222433333333333338F338F300003333
        33333333A222433333333333338F338F00003333333333333A22433333333333
        3338F38F000033333333333333A223333333333333338F830000333333333333
        333A333333333333333338330000333333333333333333333333333333333333
        0000}
      Margin = 2
      NumGlyphs = 2
      Spacing = -1
      IsControl = True
    end
  end
  object edtUsername: TEdit
    Left = 168
    Top = 48
    Width = 121
    Height = 21
    TabOrder = 3
  end
  object JvSerialMaker1: TJvSerialMaker
    Base = 0
    Left = 424
    Top = 40
  end
end
