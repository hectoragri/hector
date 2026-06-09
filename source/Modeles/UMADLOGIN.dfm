object MADLogin: TMADLogin
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  Height = 228
  Width = 213
  object Param: TCtnHecRam50
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_Appli = 'HECTOR'
    _24_IdUtilisateur = 0
    _33_Connected = False
    _37_Moderateur = False
    _38_IdModerateur = 0
    _39_IdUser = 0
    _48_MobistorConnect = False
    PrepareDictionary = False
    CtnMasterFields = 'Utilisateur;Appli;'
    AliasDatabase = 'Hector_base'
    Left = 16
    Top = 8
  end
  object mxWebUpdate: TmxWebUpdate
    TagInfo.Author = 'Author'
    TagInfo.Email = 'email'
    TagInfo.ClientFileName = 'ClientSideName'
    TagInfo.Download = 'Download'
    TagInfo.ProductName = 'Product'
    TagInfo.Redirection = 'Redirection'
    TagInfo.RunParameters = 'RunParameters'
    TagInfo.Version = 'Version'
    TagInfo.SQLVersion = 'SQLVersion'
    TagInfo.SQLScript = 'SQLScript'
    ProductInfo.URL = 'http://www.itbfr.org/webupdate/webupdates.asp'
    ProductInfo.Version = '1.0'
    ProductInfo.VersionFormat = vfString
    InfoCaption.OkButton = '&OK'
    InfoCaption.CancelButton = '&Annuler'
    InfoCaption.CheckForUpdate = '&V'#233'rifie les prochaines mises '#224' jours'
    Options = [uoRunUpdate]
    Version = '1.21'
    HTTPPort = 80
    OnBeforeDownload = mxWebUpdateBeforeDownload
    OnAfterDownload = mxWebUpdateAfterDownload
    OnUpdateAvailable = mxWebUpdateUpdateAvailable
    OnClientFileExists = mxWebUpdateClientFileExists
    OnBeforeShowInfo = mxWebUpdateBeforeShowInfo
    OnBeforeGetInfo = mxWebUpdateBeforeGetInfo
    OnAfterGetInfo = mxWebUpdateAfterGetInfo
    OnDownload = mxWebUpdateDownload
    Left = 136
    Top = 8
  end
  object IdAntiFreeze: TIdAntiFreeze
    Left = 128
    Top = 56
  end
  object Debug: TJvDebugHandler
    UnhandledExceptionsOnly = True
    Left = 64
    Top = 112
  end
end
