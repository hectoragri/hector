object frmAutorisation: TfrmAutorisation
  Left = 403
  Top = 88
  HelpContext = 6
  BorderStyle = bsDialog
  Caption = 'Demande d'#39'autorisation'
  ClientHeight = 334
  ClientWidth = 495
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clBlack
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = [fsBold]
  OldCreateOrder = True
  Position = poScreenCenter
  OnCreate = FormCreate
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bevel1: TBevel
    Left = 8
    Top = 60
    Width = 480
    Height = 182
    Shape = bsFrame
    IsControl = True
  end
  object Label3: TLabel
    Left = 199
    Top = 153
    Width = 114
    Height = 13
    Caption = 'Licence d'#39'utilisation'
  end
  object Label5: TLabel
    Left = 8
    Top = 44
    Width = 43
    Height = 13
    Hint = 'clessd'
    Caption = 'Version'
  end
  object lblVersion: TLabel
    Left = 72
    Top = 44
    Width = 107
    Height = 13
    Hint = 'Autorisation 2001'
    Caption = 'Phot@th'#232'que 3.00'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object Label13: TLabel
    Left = 88
    Top = 0
    Width = 320
    Height = 41
    Caption = 'Code d'#39'autorisation'
    Font.Charset = GREEK_CHARSET
    Font.Color = clOlive
    Font.Height = -35
    Font.Name = 'Arial'
    Font.Style = [fsBold]
    ParentFont = False
  end
  object lblNbJourFin: TLabel
    Left = 253
    Top = 212
    Width = 60
    Height = 13
    Hint = 'Autorisation 2001'
    Caption = 'non valide'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object Label15: TLabel
    Left = 104
    Top = 212
    Width = 143
    Height = 13
    Caption = 'Licence valide jusqu'#39'au :'
  end
  object lblExeStatus: TLabel
    Left = 180
    Top = 314
    Width = 115
    Height = 13
    Caption = 'V'#233'rification int'#233'grit'#233
  end
  object Label2: TLabel
    Left = 95
    Top = 129
    Width = 84
    Height = 13
    Caption = 'Cl'#233' installation'
  end
  object Label1: TLabel
    Left = 73
    Top = 196
    Width = 174
    Height = 13
    Caption = 'Licence valide pour ce poste :'
  end
  object lblStatus: TLabel
    Left = 253
    Top = 196
    Width = 60
    Height = 13
    Hint = 'Autorisation 2001'
    Caption = 'non valide'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ParentShowHint = False
    ShowHint = True
  end
  object KeyPasteSb: TSpeedButton
    Left = 439
    Top = 167
    Width = 23
    Height = 23
    Hint = 'Paste from clipboard'
    Glyph.Data = {
      42010000424D4201000000000000760000002800000011000000110000000100
      040000000000CC00000000000000000000001000000000000000000000000000
      80000080000000808000800000008000800080800000C0C0C000808080000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00222222222222
      2222200000002222222222222222200000002222224444444444200000002000
      004FFFFFFFF4200000000838384F000000F4200000000383834FFFFFFFF42000
      00000838384F000F4444200000000383834FFFFF4F42200000000838384FFFFF
      4422200000000383834444444022200000000838383838383022200000000380
      0000000380222000000008307777770830222000000003830B00B08380222000
      0000200000BB0000022220000000222220000222222220000000222222222222
      222220000000}
    OnClick = KeyPasteSbClick
  end
  object Label4: TLabel
    Left = 17
    Top = 68
    Width = 44
    Height = 13
    Caption = 'Soci'#233't'#233
  end
  object Label6: TLabel
    Left = 269
    Top = 68
    Width = 58
    Height = 13
    Caption = 'Utilisateur'
  end
  object CopyBlockKeySb: TSpeedButton
    Left = 439
    Top = 118
    Width = 23
    Height = 23
    Hint = 'Copy key to clipboard'
    Glyph.Data = {
      76050000424D7605000000000000360400002800000012000000100000000100
      0800000000004001000000000000000000000001000000000000000000000000
      8000008000000080800080000000800080008080000080808000C0C0C0000000
      FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
      0000000000000000000000000000000000000000000000DE3900AA050000D605
      000060640000246EEE00A812000030DE39003812DF0064DE3900080000006000
      0000240000001F0000003CF50200D427030030DE39001C17DF0064DE39004000
      00001B0000003CF60200F427030030DE3900F826DF0064DE390060640000246E
      EE00501200000000000000000000000000000000000050520000120000001000
      0000120000000100080000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000074000000330000004CFF020000000000000000000000
      00000000000000000000A80F3A0000000000000000000000000000000000D8BB
      3900D8BB3900EC00000000000000000000000000000001000100ECDE3900C0DF
      3900000101000000000000000000BCDF3900BCDF3900BC0000000000000024E0
      390048E0390064E0390000000000000000002000CC00F074030090DF3900E874
      030090DF39000000000000000000000000000000000000000000000000000000
      00000000000090DF3900AA050000D6050000DC10ED00EC113A0058000000C0DF
      39003812DF00F4DF39000800000060000000240000001F0000003CF50200D427
      0300C0DF39001C17DF00F4DF3900400000001B0000003CF60200F4270300C0DF
      3900B0A4DF009001000077000000F8FD02000000000000000000000000000000
      0000000000005052000012000000100000001200000001000800000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000006064
      0000246EEE004C10000000000000000000000000000001000000A80F3A00106F
      EE00000000000000000000000000246EEE00582536001C100000000000000000
      000000000000010000009C6EEE00CC6FEE00000000000000000000000000D0D0
      3600A4D2E600EC0F000010000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000090E1390090E13900A80F0000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000080808080808
      0808080808080808080808080300080808080808080804040404040404040408
      7C030808080808080808040F0F0F0F0F0F0F040802000808080808080808040F
      00000000000F0408AD810808000000000000040F0F0F0F0F0F0F0408D1000808
      000F0F0F0F0F040F00000000000F040848020808000F00000000040F0F0F0F0F
      0F0F040806000808000F0F0F0F0F040F00000F040404040808000808000F0000
      0000040F0F0F0F040F040808D2020808000F0F0F0F0F040F0F0F0F0404080808
      D2020808000F00000F000404040404040808080802000808000F0F0F0F000F00
      08080808080808087F010808000F0F0F0F00000808080808080808087F010808
      000000000000080808080808080808087F010808080808080808080808080808
      080808087B020808080808080808080808080808080808080400}
    OnClick = CopyBlockKeySbClick
  end
  object CancelBtn: TBitBtn
    Left = 396
    Top = 299
    Width = 82
    Height = 27
    Kind = bkCancel
    Margin = 2
    NumGlyphs = 2
    Spacing = -1
    TabOrder = 3
    OnClick = CancelBtnClick
    IsControl = True
  end
  object Memo2: TMemo
    Left = 97
    Top = 280
    Width = 281
    Height = 33
    Alignment = taCenter
    BorderStyle = bsNone
    Color = clSilver
    Font.Charset = ANSI_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'Arial'
    Font.Style = [fsItalic]
    Lines.Strings = (
      'ITB'
      'Email : itbinformatique@itbfr.org')
    ParentFont = False
    ReadOnly = True
    TabOrder = 4
  end
  object CE: TEdit
    Left = 72
    Top = 169
    Width = 361
    Height = 21
    Alignment = taCenter
    Color = clSilver
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 2
    Text = 'FFFFFFFF'
    OnChange = CEChange
  end
  object Panel1: TPanel
    Left = 393
    Top = 245
    Width = 88
    Height = 55
    BevelOuter = bvNone
    Ctl3D = False
    ParentCtl3D = False
    TabOrder = 5
    Visible = False
    object OKBtn: TBitBtn
      Left = 4
      Top = 19
      Width = 82
      Height = 27
      Caption = '&Valider'
      Default = True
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
      TabOrder = 0
      OnClick = OKBtnClick
      IsControl = True
    end
  end
  object lblCodeInstallation: TEdit
    Left = 199
    Top = 126
    Width = 185
    Height = 21
    Alignment = taCenter
    BevelInner = bvNone
    BevelOuter = bvNone
    BorderStyle = bsNone
    Color = clMoneyGreen
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    ReadOnly = True
    TabOrder = 6
  end
  object edtSociete: TEdit
    Left = 17
    Top = 84
    Width = 209
    Height = 21
    Color = clSilver
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    OnChange = edtSocieteChange
  end
  object edtUtilisateur: TEdit
    Left = 269
    Top = 84
    Width = 209
    Height = 21
    Color = clSilver
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clRed
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 1
    OnChange = edtSocieteChange
  end
  object btnDemandeLicence: TButton
    Left = 97
    Top = 248
    Width = 281
    Height = 25
    Caption = 'Obtenir le code d'#39'autorisation par Internet'
    Enabled = False
    TabOrder = 7
    OnClick = lblCodeParMailClick
  end
  object DaysCode: TOgDaysCode
    AutoCheck = False
    OnChecked = DateCodeChecked
    OnGetKey = DateCodeGetKey
    OnGetCode = DateCodeGetCode
    OnGetModifier = DateCodeGetModifier
    AutoDecrease = False
    OnChangeCode = DaysCodeChangeCode
    Left = 16
    Top = 240
  end
  object OgProtectExe: TOgProtectExe
    AutoCheck = False
    OnChecked = OgProtectExeChecked
    Left = 440
    Top = 8
  end
  object OgDateCode: TOgDateCode
    AutoCheck = False
    OnChecked = DateCodeChecked
    OnGetKey = DateCodeGetKey
    OnGetCode = DateCodeGetCode
    OnGetModifier = DateCodeGetModifier
    Left = 456
    Top = 112
  end
  object ogRegistrationCode: TOgRegistrationCode
    AutoCheck = False
    OnChecked = ogRegistrationCodeChecked
    OnGetKey = DateCodeGetKey
    OnGetCode = ogRegistrationCodeGetCode
    OnGetModifier = DateCodeGetModifier
    OnGetRegString = ogRegistrationCodeGetRegString
    Left = 440
    Top = 56
  end
end
