inherited ExpertDESH: TExpertDESH
  Left = 245
  Top = 187
  Caption = 'Cr'#233'ation d'#39'un traitement'
  OldCreateOrder = True
  ExplicitWidth = 637
  ExplicitHeight = 394
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          object grTraitement: TDBControlGridVert
            Left = 3
            Top = 56
            Width = 517
            Height = 153
            BorderStyle = bsNone
            ColumnProportion = 50
            DataSource = SBETDES
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = grTraitementCloseUp
            Columns = <
              item
                Expanded = False
                FieldName = 'DATECREATION'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdTypDes'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDTRIBU'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IDTRAITEMENT'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'EFFICACITE'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'SELECTIVITE'
                Visible = True
                ScrollBars = ssNone
              end>
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'expertDesh'
    Panels = <
      item
        Control = grTraitement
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
  end
  object BETDES: TCtnHECBETDES50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setBETDES
    ReadWrite = True
    _01_IDOBJLOC = 0
    _02_IDTRAITEMENT = 0
    _03_IdTypDes = 0
    _04_IDRECORD = 0
    _05_IDQUESTIONNAIRE = 0
    _07_IDAUTEUR = 0
    _08_IDTRIBU = 0
    _12_PROFILCOMPO = 0
    PrepareDictionary = True
    Left = 40
    Top = 48
  end
  object setBETDES: TCtnDataSet
    CtnObject = BETDES
    Active = True
    Left = 40
    Top = 88
  end
  object SBETDES: TDataSource
    DataSet = setBETDES
    Left = 40
    Top = 128
  end
end
