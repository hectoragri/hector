inherited RaveDESH: TRaveDESH
  OldCreateOrder = True
  OnCreate = DataModuleCreate
  Height = 189
  Width = 296
  inherited RvRenderRTF: TRvRenderRTF
    Left = 184
    Top = 24
  end
  inherited RvRenderPreview: TRvRenderPreview
    Left = 80
    Top = 16
  end
  inherited RvRenderPrinter: TRvRenderPrinter
    Left = 32
    Top = 72
  end
  inherited RAPPORT: TRvProject
    ProjectFile = 'C:\Developpements\projets\9_RaveReport\RaveDESH.rav'
    Left = 32
    Top = 16
  end
  object dsDESH: TDataSource
    DataSet = QDESH
    Left = 112
    Top = 104
  end
  object QDESH: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from betsy_selectmelange('#39'P'#39','#39'P'#39', 57005072, 0)')
    OnCalcFields = QDESHCalcFields
    Left = 152
    Top = 104
    object QDESHIDENTOBJ: TFIBStringField
      FieldName = 'IDENTOBJ'
      Size = 8
      EmptyStrToNull = True
    end
    object QDESHIDTRIBU: TFIBIntegerField
      FieldName = 'IDTRIBU'
    end
    object QDESHIDTYPDES: TFIBIntegerField
      FieldName = 'IDTYPDES'
    end
    object QDESHIDTRAITEMENT: TFIBIntegerField
      FieldName = 'IDTRAITEMENT'
    end
    object QDESHIDSTADEMIN: TFIBIntegerField
      FieldName = 'IDSTADEMIN'
    end
    object QDESHIDSTADEMAX: TFIBIntegerField
      FieldName = 'IDSTADEMAX'
    end
    object QDESHMELRED: TFIBStringField
      FieldName = 'MELRED'
      Size = 40
      EmptyStrToNull = True
    end
    object QDESHEFFICACITE: TFIBFloatField
      FieldName = 'EFFICACITE'
    end
    object QDESHSELECTIVITE: TFIBFloatField
      FieldName = 'SELECTIVITE'
    end
    object QDESHSELECTED: TFIBStringField
      FieldName = 'SELECTED'
      Size = 1
      EmptyStrToNull = True
    end
    object QDESHIDRECORD: TFIBIntegerField
      FieldName = 'IDRECORD'
    end
    object QDESHPROFILCOMPO: TFIBIntegerField
      FieldName = 'PROFILCOMPO'
    end
    object QDESHIDOBJLOC: TFIBIntegerField
      FieldName = 'IDOBJLOC'
    end
    object QDESHCOMMENTAIRE: TFIBMemoField
      FieldName = 'COMMENTAIRE'
      BlobType = ftMemo
      Size = 8
    end
    object QDESHlibStadeMax: TStringField
      FieldKind = fkCalculated
      FieldName = 'libStadeMax'
      Size = 255
      Calculated = True
    end
    object QDESHlibStadeMin: TStringField
      FieldKind = fkCalculated
      FieldName = 'libStadeMin'
      Size = 60
      Calculated = True
    end
    object QDESHlibTraitement: TStringField
      FieldKind = fkCalculated
      FieldName = 'libTraitement'
      Size = 60
      Calculated = True
    end
    object QDESHTribu: TStringField
      FieldKind = fkCalculated
      FieldName = 'Tribu'
      Size = 60
      Calculated = True
    end
    object QDESHNiveauTraitement: TStringField
      FieldKind = fkCalculated
      FieldName = 'NiveauTraitement'
      Size = 65
      Calculated = True
    end
  end
  object RvDESH: TRvDataSetConnection
    RuntimeVisibility = rtEndUser
    DisableDataSource = False
    DataSet = QDESH
    Left = 192
    Top = 104
  end
end
