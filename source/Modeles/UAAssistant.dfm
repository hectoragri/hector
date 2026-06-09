object Assistant: TAssistant
  Left = 408
  Top = 382
  BorderIcons = []
  BorderStyle = bsSingle
  Caption = 'Assistant'
  ClientHeight = 556
  ClientWidth = 929
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  PixelsPerInch = 96
  TextHeight = 13
  object Wizard: TJvWizard
    Left = 0
    Top = 0
    Width = 929
    Height = 556
    ButtonBarHeight = 42
    ButtonStart.Caption = 'Vers &Premi'#232're page'
    ButtonStart.NumGlyphs = 1
    ButtonStart.Width = 85
    ButtonLast.Caption = 'Vers &Derni'#232're page'
    ButtonLast.NumGlyphs = 1
    ButtonLast.Width = 85
    ButtonBack.Caption = '< &Pr'#233'c'#233'dent'
    ButtonBack.NumGlyphs = 1
    ButtonBack.Width = 75
    ButtonNext.Caption = '&Suivant >'
    ButtonNext.NumGlyphs = 1
    ButtonNext.Width = 75
    ButtonFinish.Caption = '&Terminer'
    ButtonFinish.NumGlyphs = 1
    ButtonFinish.ModalResult = 1
    ButtonFinish.Width = 75
    ButtonCancel.Caption = 'Annuler'
    ButtonCancel.NumGlyphs = 1
    ButtonCancel.ModalResult = 2
    ButtonCancel.Width = 75
    ButtonHelp.Caption = '&Aide'
    ButtonHelp.NumGlyphs = 1
    ButtonHelp.Width = 75
    ShowRouteMap = True
    ExplicitWidth = 712
    ExplicitHeight = 435
    DesignSize = (
      929
      556)
    object RouteMap: TJvWizardRouteMapNodes
      Left = 0
      Top = 0
      Width = 145
      Height = 514
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWhite
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ExplicitHeight = 393
    end
  end
  object IniManager: TIniManager
    NomSection = 'Aexpert'
    Panels = <>
    Color = clMoneyGreen
    Left = 312
    Top = 142
  end
end
