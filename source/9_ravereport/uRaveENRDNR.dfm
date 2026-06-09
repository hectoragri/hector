object frmRaveEnrDnr: TfrmRaveEnrDnr
  Left = 0
  Top = 0
  Caption = 'Rapports Engrais et amendements'
  ClientHeight = 179
  ClientWidth = 277
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'Tahoma'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Button1: TButton
    Left = 112
    Top = 32
    Width = 75
    Height = 25
    Caption = 'Rapport ENR'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Rv: TRvProject
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\ENRDNR.rav'
    Left = 112
    Top = 96
  end
  object RvRenderPreview1: TRvRenderPreview
    ZoomFactor = 100.000000000000000000
    ShadowDepth = 0
    Left = 40
    Top = 96
  end
  object RvEnr: TRvDataSetConnection
    RuntimeVisibility = rtDeveloper
    DataSet = RaveENG.ENR
    Left = 40
    Top = 32
  end
  object RvDnr: TRvDataSetConnection
    RuntimeVisibility = rtDeveloper
    DataSet = RaveENG.DNR
    Left = 184
    Top = 96
  end
  object DIC: TRvDataSetConnection
    RuntimeVisibility = rtDeveloper
    DataSet = RaveENG.DIC
    Left = 216
    Top = 32
  end
end
