inherited BrSTM: TBrSTM
  Left = 311
  Top = 222
  Caption = 'BASE Stations M'#233't'#233'o'
  ClientHeight = 378
  ClientWidth = 836
  ExplicitWidth = 836
  ExplicitHeight = 378
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 836
    Height = 378
    ExplicitWidth = 836
    ExplicitHeight = 378
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 828
      ExplicitHeight = 374
      inherited Bord: TPanel
        Width = 828
        ExplicitWidth = 828
        inherited Indic: TLabel
          Left = 589
          Width = 239
          Caption = ' BASE Stations M'#233't'#233'o'
          ExplicitLeft = 216
          ExplicitWidth = 254
        end
        inherited Commandes: TToolBar
          Width = 273
          ExplicitWidth = 273
          inherited Plus: TToolButton
            Hint = 'Ajouter une nouvelle STATION'
          end
          inherited Moins: TToolButton
            Visible = False
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            Visible = False
          end
          inherited Query: TToolButton
            Visible = False
          end
          object btnImporter: TToolButton
            Left = 192
            Top = 0
            Hint = 'Importer des donn'#233'es pour la station'
            Caption = 'Importer des donn'#233'es pour la station'
            ImageIndex = 22
            ParentShowHint = False
            ShowHint = True
            OnClick = btnImporterClick
          end
          object btnExportSHP: TToolButton
            Left = 219
            Top = 0
            Hint = 
              'Exporter la localisation des stations dans une couche SIG (Shape' +
              ' file)'
            Caption = 'Exporter couche SIG (Shape file)'
            ImageIndex = 34
            ParentShowHint = False
            ShowHint = True
            OnClick = btnExportSHPClick
          end
          object btnImporterNasa: TToolButton
            Left = 246
            Top = 0
            Hint = 'Importer des donn'#233'es depuis le site de la nasa'
            Caption = 'Importer des donn'#233'es depuis la NASA'
            ImageIndex = 30
            ParentShowHint = False
            ShowHint = True
            OnClick = btnImporterNasaClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 828
        Height = 348
        DataSource = MADTEO.SBSTM
        OnDrawColumnCell = BrGridDrawColumnCell
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        Columns = <
          item
            Expanded = False
            FieldName = 'NOM'
            Width = 619
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'COMMUNE'
            Width = 142
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IDTYPE'
            Title.Caption = 'TYPE STATION'
            Visible = True
          end
          item
            Expanded = False
            Title.Caption = 'TYPE'
            Visible = False
          end>
        object edtIdTypeStation: TDBDicComboBox
          Left = 231
          Top = 96
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicTypeStationMeteo
          ColorFiltered = clYellow
          DataField = 'idtype'
          DataSource = MADTEO.SBSTM
          TabOrder = 0
          StoreID = True
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brSTM'
    Panels = <
      item
        Control = BrGrid
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 238
    Top = 147
  end
  object OpenDialog: TOpenDialog
    Filter = 'Fichiers BlueSky SESMA|*.bsk'
    Left = 156
    Top = 150
  end
end
