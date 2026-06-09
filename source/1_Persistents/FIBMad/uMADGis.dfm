object MADGis: TMADGis
  OldCreateOrder = False
  Height = 341
  Width = 341
  object DShape: TCtnHecSigShape
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnParentList = LShape
    ReadWrite = True
    _01_IdObjLoc = 0
    _04_IdObj = 0
    _06_IdRecord = 0
    _24_GisLayerType = 0
    _26_ShapeCount = 0
    _28_IdOrdre = 0
    PrepareDictionary = True
    CtnMasterSource = MShape
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 80
    Top = 80
  end
  object MShape: TMasterCtnHECSigShape
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnList = LShape
    ReadWrite = True
    _01_IdObjLoc = 0
    _10_IdRecord = 0
    Left = 80
    Top = 32
  end
  object LShape: TCtnObjectList
    CtnMaster = MShape
    CtnDetail = DShape
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 40
    Top = 56
  end
  object ShapeInfo: TGenericCtnObject
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    DesignAttributes = <
      item
        FieldName = 'x'
        DisplayLabel = 'x'
        Size = 0
        FieldType = fldRDouble
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'y'
        DisplayLabel = 'y'
        Size = 0
        FieldType = fldRDouble
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'label'
        DisplayLabel = 'label'
        Size = 0
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'perimetre'
        DisplayLabel = 'perimetre'
        Size = 0
        FieldType = fldRDouble
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'surface'
        DisplayLabel = 'surface'
        Size = 0
        FieldType = fldRDouble
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'informations'
        DisplayLabel = 'informations'
        Size = 0
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end>
    Left = 160
    Top = 144
  end
  object setShapeInfo: TCtnDataSet
    CtnObject = ShapeInfo
    Active = True
    Left = 224
    Top = 144
  end
  object DrawEngine: TCtnHecDrawEngine
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    ReadWrite = True
    _01_IdObjLoc = 0
    _10_IdRecord = 0
    PrepareDictionary = True
    Left = 64
    Top = 216
  end
end
