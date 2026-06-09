object HelpDlg: THelpDlg
  Left = 0
  Top = 0
  Caption = 'Besoin d'#39'aides ?'
  ClientHeight = 549
  ClientWidth = 547
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object RichEditHelpProtocole: TRichEdit
    Left = 0
    Top = 0
    Width = 547
    Height = 549
    Align = alClient
    Font.Charset = ANSI_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 0
    ExplicitLeft = 72
    ExplicitTop = 56
    ExplicitWidth = 383
    ExplicitHeight = 461
  end
end
