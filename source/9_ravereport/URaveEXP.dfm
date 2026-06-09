inherited RaveEXP: TRaveEXP
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  inherited RAPPORT: TRvProject
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\RaveEXP.rav'
  end
  object QEXP: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT * FROM HECEXP50')
    Left = 200
    Top = 120
  end
  object RvEXP: TRvDataSetConnection
    RuntimeVisibility = rtDeveloper
    DataSet = QEXP
    Left = 248
    Top = 120
  end
  object srcEXP: TDataSource
    DataSet = QEXP
    Left = 152
    Top = 120
  end
end
