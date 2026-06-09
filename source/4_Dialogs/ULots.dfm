object FormLots: TFormLots
  Left = 252
  Top = 181
  Width = 696
  Height = 480
  Caption = 'Insertion de lots'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel
    Left = 24
    Top = 64
    Width = 74
    Height = 13
    Caption = 'Nom du fichier :'
  end
  object Button1: TButton
    Left = 160
    Top = 16
    Width = 75
    Height = 25
    Caption = 'Importer'
    TabOrder = 0
    OnClick = Button1Click
  end
  object Memo1: TMemo
    Left = 0
    Top = 96
    Width = 688
    Height = 357
    Align = alBottom
    ScrollBars = ssVertical
    TabOrder = 1
  end
  object Button2: TButton
    Left = 24
    Top = 16
    Width = 105
    Height = 25
    Caption = 'Choisir le fichier'
    TabOrder = 2
    OnClick = Button2Click
  end
  object EditAnnee: TEdit
    Left = 336
    Top = 16
    Width = 73
    Height = 21
    TabOrder = 3
    Text = '2003'
  end
  object JvDBDateTimePicker1: TJvDBDateTimePicker
    Left = 480
    Top = 16
    Width = 186
    Height = 21
    Kind = dtkTime
    TabOrder = 4
    DropDownDate = 37719.000000000000000000
    NullText = '(none)'
    DataField = 'Heure'
    DataSource = DataSource1
  end
  object DBDateTimePicker1: TDBDateTimePicker
    Left = 480
    Top = 56
    Width = 186
    Height = 21
    Kind = dtkTime
    TabOrder = 5
    DataField = 'Heure'
    DataSource = DataSource1
  end
  object QryTOB: TFIBDataSet
    SelectSQL.Strings = (
      'select identobj from hectob50 where nom=:nom')
    Left = 280
    Top = 16
  end
  object OpenDialog: TOpenDialog
    Filter = 'Fichier csv|*.csv'
    Left = 136
    Top = 56
  end
  object CtnHECTRA501: TCtnHECTRA50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = CtnDataSet1
    ReadWrite = True
    _01_IdObjLoc = 0
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _05_IdTypeTraitement = 0
    _08_IdStadeBetterave = 0
    _09_Temperature = 0
    _10_IdVent = 0
    _11_IdNebulosite = 0
    _12_IdHumidite = 0
    _13_IdHygrometrie = 0
    _14_IdMateriel = 0
    PrepareDictionary = True
    Left = 368
    Top = 56
  end
  object DataSource1: TDataSource
    DataSet = CtnDataSet1
    Left = 408
    Top = 56
  end
  object CtnDataSet1: TCtnDataSet
    CtnObject = CtnHECTRA501
    Active = True
    Left = 448
    Top = 56
  end
end
