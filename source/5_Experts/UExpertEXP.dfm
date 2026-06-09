inherited ExpertEXP: TExpertEXP
  Left = 260
  Top = 160
  Caption = 'Cr'#233'ation d'#39'un exp'#233'rimentateur'
  OldCreateOrder = True
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ParentFont = False
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          object Label1: TLabel [0]
            Left = 200
            Top = 80
            Width = 165
            Height = 13
            Caption = 'Renseignements n'#233'cessaires'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold, fsUnderline]
            ParentFont = False
          end
          inherited Haut0: TPanel
            Font.Style = [fsBold]
            ParentFont = False
            object Label3: TLabel
              Left = 16
              Top = 12
              Width = 222
              Height = 13
              Caption = 'Exp'#233'rimentateur '#224' ajouter dans la base'
            end
            object DBText1: TDBText
              Left = 244
              Top = 12
              Width = 65
              Height = 17
              DataField = 'IdentObj'
              DataSource = SEXP
            end
          end
          object grEXP: TDBControlGridVert
            Left = 16
            Top = 101
            Width = 481
            Height = 148
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SEXP
            DefaultDrawing = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = [fsBold]
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = grEXPCloseUp
          end
        end
        object tbGestionEnquete: TTabSheet
          Caption = 'tbGestionEnquete'
          ImageIndex = 2
          TabVisible = False
          object pnGestionEnquete: TPanel
            Left = 0
            Top = 0
            Width = 818
            Height = 475
            Align = alClient
            TabOrder = 0
            object grEnqueteQuestor: TDBControlGridVert
              Left = 17
              Top = 64
              Width = 482
              Height = 65
              ColumnProportion = 50
              DataSource = sQuestor_ParObs
              DefaultDrawing = False
              Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              AutoCreateControls = True
              UseHistoryCombobox = True
              ColorReadOnly = clWindow
              Columns = <
                item
                  Expanded = False
                  FieldName = 'IdEnquete'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Date_Reception_1'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Id_Avancement_1'
                  Visible = True
                  ScrollBars = ssVertical
                end>
            end
            object Panel4: TPanel
              Left = 1
              Top = 1
              Width = 816
              Height = 41
              Align = alTop
              BevelInner = bvRaised
              BevelOuter = bvLowered
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 1
              ExplicitWidth = 521
              object Label2: TLabel
                Left = 16
                Top = 12
                Width = 126
                Height = 13
                Caption = 'Gestion de l'#39'enqu'#234'te :'
              end
              object DBText3: TDBText
                Left = 244
                Top = 12
                Width = 65
                Height = 17
                DataField = 'IdentObj'
                DataSource = SEXP
              end
            end
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grEXP
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grEnqueteQuestor
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 504
    Top = 182
  end
  object EXP: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetEXP
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    CtnMasterFields = 'IdentObj;'
    Left = 44
    Top = 67
  end
  object SetEXP: TCtnDataSet
    CtnObject = EXP
    Active = True
    Left = 44
    Top = 103
    object SetEXPIdentObj: TStringField
      DisplayLabel = 'Identifiant'
      FieldName = 'IdentObj'
      ReadOnly = True
      Size = 9
    end
    object SetEXPIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetEXPUsine: TStringField
      FieldName = 'Usine'
      Size = 21
    end
    object SetEXPIdAdresse: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Adresse'
      FieldName = 'IdAdresse'
    end
    object SetEXPIdPaiement: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Adresse Paiement'
      FieldName = 'IdPaiement'
    end
    object SetEXPExperimentateur: TStringField
      DisplayLabel = 'Exploitation'
      FieldName = 'Experimentateur'
      Size = 60
    end
    object SetEXPIdUsage: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Usage Exploitation'
      FieldName = 'IdUsage'
    end
  end
  object SEXP: TDataSource
    DataSet = SetEXP
    Left = 44
    Top = 147
  end
  object LookADR: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    CtnMasterFields = 'IdAdresse;'
    PrepareDictionary = True
    Left = 44
    Top = 16
  end
  object SetADR: TCtnDataSet
    CtnObject = ADR
    Active = True
    Left = 524
    Top = 288
    object SetADRIdAdresse: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdAdresse'
      Visible = False
    end
    object SetADRIdRecord: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'IdRecord'
      Visible = False
    end
    object SetADRDenomination: TStringField
      DisplayLabel = 'Soci'#233't'#233
      DisplayWidth = 40
      FieldName = 'Denomination'
      Size = 40
    end
    object SetADRTitre: TStringField
      DisplayLabel = 'Titre civilit'#233
      FieldName = 'Titre'
      Size = 15
    end
    object SetADRNom: TStringField
      DisplayWidth = 30
      FieldName = 'Nom'
      Size = 40
    end
    object SetADRPrenom: TStringField
      DisplayLabel = 'Pr'#233'nom'
      DisplayWidth = 30
      FieldName = 'Prenom'
      Size = 25
    end
    object SetADRInfoAdresse: TMemoField
      DisplayLabel = 'Adresse (rue,lieu dit)'
      DisplayWidth = 40
      FieldName = 'InfoAdresse'
      BlobType = ftMemo
    end
    object SetADRCodePostal: TStringField
      DisplayLabel = 'Code postal'
      FieldName = 'CodePostal'
      EditMask = '00000;0;'
      Size = 5
    end
    object SetADRCodeRegion: TStringField
      FieldName = 'CodeRegion'
      Visible = False
      Size = 2
    end
    object SetADRCommune: TStringField
      DisplayWidth = 100
      FieldName = 'Commune'
      Size = 40
    end
    object SetADRPays: TStringField
      FieldName = 'Pays'
    end
    object SetADRTelephone: TStringField
      DisplayLabel = 'T'#233'l'#233'phone'
      FieldName = 'Telephone'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADRTelecopie: TStringField
      DisplayLabel = 'T'#233'l'#233'copie'
      FieldName = 'Telecopie'
      EditMask = '00-00-00-00-00'
      Size = 18
    end
    object SetADREMail: TStringField
      DisplayLabel = 'E-mail'
      DisplayWidth = 30
      FieldName = 'EMail'
      Size = 40
    end
    object SetADRClassement: TStringField
      DisplayLabel = 'Classement sous'
      DisplayWidth = 30
      FieldName = 'Classement'
      Size = 200
    end
    object SetADRCategories: TMemoField
      DisplayLabel = 'Cat'#233'gories'
      DisplayWidth = 40
      FieldName = 'Categories'
      BlobType = ftMemo
    end
    object SetADRCodeInsee: TIntegerField
      Alignment = taLeftJustify
      FieldName = 'CodeInsee'
      Visible = False
    end
  end
  object ADR: TCtnHECADR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = SetADR
    ReadWrite = True
    _00_IdAdresse = 0
    _01_IdRecord = 0
    _22_CodeInsee = 0
    _24_IdAuteur = 0
    _26_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 488
    Top = 288
  end
  object setQuestor_ParObs: TCtnDataSet
    CtnObject = MQuestor_ParObs
    Active = True
    Left = 104
    Top = 288
  end
  object sQuestor_ParObs: TDataSource
    DataSet = setQuestor_ParObs
    Left = 160
    Top = 288
  end
  object MQuestor_ParObs: TMasterCtnQuestor_ParObs
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    CtnDataSet = setQuestor_ParObs
    ReadWrite = True
    _04_IdRecord = 0
    _05_IdEnquete = 0
    _07_Id_Avancement_1 = 0
    _09_Id_Avancement_2 = 0
    Left = 48
    Top = 288
  end
end
