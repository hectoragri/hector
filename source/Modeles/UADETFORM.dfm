object ADetSimple: TADetSimple
  Left = 560
  Top = 256
  Caption = 'AdetSimple'
  ClientHeight = 358
  ClientWidth = 404
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = [fsBold]
  OldCreateOrder = False
  OnDestroy = FormDestroy
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object Bord: TPanel
    Left = 0
    Top = 0
    Width = 404
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Wizard1: TWizard
      Left = 189
      Top = 0
      Width = 215
      Height = 26
      Align = alClient
      Alignment = taLeftJustify
      BackGroundEffect = bdLeft
      ColorFade = clLime
      Color = clYellow
      ParentColor = False
      Picture.Data = {
        07544269746D617006020000424D060200000000000076000000280000001900
        0000190000000100040000000000900100000000000000000000100000001000
        0000000000000000800000800000008080008000000080008000808000008080
        8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
        FF00888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        0000888888888888888888888888800000008888888888888888888888888000
        000088888888888888888888888880000000}
      OnDblClick = Wizard1DblClick
    end
    object Indic: TLabel
      Left = 204
      Top = 4
      Width = 37
      Height = 20
      Caption = 'Vide'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      Layout = tlCenter
    end
    object DBText1: TDBText
      Left = 283
      Top = 4
      Width = 70
      Height = 20
      AutoSize = True
      DataField = 'IdentObj'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
    end
    object Commandes: TToolBar
      Left = 0
      Top = 0
      Width = 189
      Height = 26
      Align = alLeft
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'Commandes'
      Images = MAP.DetIMG
      TabOrder = 0
      object OK: TToolButton
        Left = 0
        Top = 0
        Hint = 'Valider'
        Caption = 'OK'
        Enabled = False
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = OKClick
      end
      object NO: TToolButton
        Left = 27
        Top = 0
        Hint = 'Annuler'
        Enabled = False
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        OnClick = NOClick
      end
      object Skriv: TToolButton
        Left = 54
        Top = 0
        Hint = 'Modifier'
        Caption = 'Skriv'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = SkrivClick
      end
      object VoirTexte: TToolButton
        Left = 81
        Top = 0
        Caption = 'VoirTexte'
        ImageIndex = 3
        Visible = False
        OnClick = VoirTexteClick
      end
      object btnCouper: TToolButton
        Left = 108
        Top = 0
        Hint = 'Couper'
        Caption = 'btnCouper'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCouperClick
      end
      object btnCopier: TToolButton
        Left = 135
        Top = 0
        Hint = 'Copier'
        Caption = 'btnCopier'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCopierClick
      end
      object btnColler: TToolButton
        Left = 162
        Top = 0
        Hint = 'Coller'
        Caption = 'btnColler'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCollerClick
      end
    end
  end
  object IniManager: TIniManager
    NomSection = 'ADetSimple'
    Panels = <>
    Color = clMoneyGreen
    Left = 136
    Top = 152
  end
end
