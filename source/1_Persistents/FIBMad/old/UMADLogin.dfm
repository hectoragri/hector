object MADLogin: TMADLogin
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Left = 231
  Top = 173
  Height = 480
  Width = 696
  object Param: TCtnHecRam50
    CreateDataset = True
    MergeToMaster = False
    LoadResult = True
    ReadWrite = True
    _01_Appli = 'HECTOR'
    _04_IdUtilisateur = 0
    _07_Droit = 0
    _08_DroitToc = False
    _09_DroitTob = False
    _10_DroitReg = False
    _12_IdRubriqueEnCours = 0
    _13_Connected = False
    PrepareDictionary = False
    CtnMasterFields = 'Utilisateur;Appli;'
    Left = 16
    Top = 8
  end
end
