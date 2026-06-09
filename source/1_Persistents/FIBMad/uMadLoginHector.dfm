inherited MADLoginHector: TMADLoginHector
  OldCreateOrder = True
  Height = 275
  Width = 319
  inherited Param: TCtnHecRam50
    CtnList = LMemberOf
  end
  object LMemberOf: TCtnObjectList
    CtnMaster = Param
    CtnDetail = MemberOf
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 40
    Top = 168
  end
  object MemberOf: TCtnHECMemberOfPhoGroupUser
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnParentList = LMemberOf
    LoadResult = True
    ReadWrite = True
    _01_IDUSER = 0
    _02_IDGROUP = 0
    _03_UserType = 0
    PrepareDictionary = False
    CtnMasterSource = Param
    CtnMasterFields = 'IdUser;'
    Left = 120
    Top = 168
  end
  object Proprietes: TGenericCtnObject
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    DesignAttributes = <
      item
        FieldName = 'couleurFond'
        DisplayLabel = 'Couleurs de fond'
        Size = 0
        FieldType = fldRColor
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'serveurSmtp'
        DisplayLabel = 'Serveur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'userSMTP'
        DisplayLabel = 'Utilisateur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end
      item
        FieldName = 'passwordSMTP'
        DisplayLabel = 'Mot de passe utilisateur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
        DisplayOrder = 0
      end>
    Left = 192
    Top = 168
  end
end
