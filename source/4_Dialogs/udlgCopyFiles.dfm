object dlgFilesCopy: TdlgFilesCopy
  Left = 356
  Top = 204
  BorderIcons = []
  BorderStyle = bsNone
  BorderWidth = 2
  Caption = 'Importation d'#39'images'
  ClientHeight = 110
  ClientWidth = 288
  Color = clActiveCaption
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poOwnerFormCenter
  PixelsPerInch = 96
  TextHeight = 13
  object PanelFond: TPanel
    Left = 0
    Top = 0
    Width = 288
    Height = 110
    Align = alClient
    BevelOuter = bvNone
    BorderWidth = 2
    TabOrder = 0
    object lblFileName: TLabel
      Left = 2
      Top = 2
      Width = 284
      Height = 13
      Align = alTop
      Caption = 'lblFileName'
      ExplicitWidth = 54
    end
    object Animate: TAnimate
      Left = 2
      Top = 15
      Width = 284
      Height = 50
      Align = alTop
      AutoSize = False
      CommonAVI = aviCopyFiles
      StopFrame = 31
    end
    object btnStop: TButton
      Left = 104
      Top = 83
      Width = 75
      Height = 25
      Caption = 'Annuler'
      TabOrder = 1
      OnClick = btnStopClick
    end
    object Jauge: TProgressBar
      Left = 2
      Top = 65
      Width = 284
      Height = 16
      Align = alTop
      BorderWidth = 1
      Max = 120
      Step = 1
      TabOrder = 2
      Visible = False
      ExplicitLeft = 24
      ExplicitTop = 71
      ExplicitWidth = 236
    end
  end
end
