object madCommunes: TmadCommunes
  OldCreateOrder = False
  Height = 330
  Width = 492
  object SBCommunes: TDataSource
    DataSet = BCommunes
    Left = 64
    Top = 24
  end
  object BCommunes: TpFIBDataSet
    CachedUpdates = True
    UpdateSQL.Strings = (
      'update communes'
      'set'
      '  codepostal = :codepostal,'
      '  nom = :nom'
      'where'
      '  codeinsee = :codeinsee'
      '')
    InsertSQL.Strings = (
      'insert into communes'
      '  (codeinsee,codepostal,nom)'
      'values'
      '  (:codeinsee, :codepostal,:nom)')
    SelectSQL.Strings = (
      'select * from communes'
      'order by codeinsee')
    AfterScroll = BCommunesAfterScroll
    Left = 32
    Top = 24
  end
  object setCommune: TCtnDataSet
    CtnObject = Commune
    Active = True
    Left = 216
    Top = 128
  end
  object dsCommune: TDataSource
    DataSet = setCommune
    Left = 288
    Top = 128
  end
  object Commune: TCtnCommunes
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setCommune
    LoadResult = True
    ReadWrite = True
    OnAfterLoad = CommuneAfterLoad
    _00_CodeInsee = 0
    _40_idStation_pluvio = 0
    _45_idStation_etp = 0
    _55_Betterave = False
    _60_Insee = '00000'
    _65_Canton = 0
    _75_IdCodeRegion = 0
    _80_Zoom = 0
    PrepareDictionary = True
    Left = 144
    Top = 128
  end
end
