inherited RaveADR: TRaveADR
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 172
  Width = 323
  inherited RvRenderRTF: TRvRenderRTF
    Left = 248
    Top = 32
  end
  inherited RvRenderPreview: TRvRenderPreview
    Left = 104
    Top = 32
  end
  inherited RvRenderPrinter: TRvRenderPrinter
    Left = 176
    Top = 32
  end
  inherited RAPPORT: TRvProject
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\HectReports.rav'
    Left = 32
    Top = 32
  end
  object srcADR: TDataSource
    DataSet = QADR
    Left = 104
    Top = 80
  end
  object QADR: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT * FROM HECADR50 WHERE NOM CONTAINING '#39'ROSSI'#39)
    Left = 176
    Top = 80
  end
  object RvADR: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    OnValidateRow = RvADRValidateRow
    DataSet = QADR
    Left = 248
    Top = 80
  end
end
