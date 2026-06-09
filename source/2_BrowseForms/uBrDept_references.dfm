inherited brDept_references: TbrDept_references
  Caption = 'Donn'#233'es de r'#233'f'#233'rence'
  ExplicitWidth = 320
  ExplicitHeight = 240
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Margins.Bottom = 0
          Caption = 'Zones g'#233'ographiques'
        end
        inherited Commandes: TToolBar
          Width = 246
          ExplicitWidth = 246
          inherited btnMenu: TToolButton
            ExplicitWidth = 27
          end
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            ExplicitWidth = 27
          end
          inherited Query: TToolButton
            Visible = False
          end
          object btnExport: TToolButton
            Left = 192
            Top = 0
            Caption = 'Exporter des donn'#233'es'
            ImageIndex = 26
            ParentShowHint = False
            ShowHint = True
            OnClick = btnExportClick
          end
          object btnImportation: TToolButton
            Left = 219
            Top = 0
            Hint = 'Importer des donn'#233'es de r'#233'f'#233'rences'
            Caption = 'Importation'
            ImageIndex = 22
            ParentShowHint = False
            ShowHint = True
            OnClick = btnImportationClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MadDepartements.SBDepartements
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'DEPARTEMENT'
            Title.Caption = 'Zone'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOM'
            Title.Caption = 'Nom'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'typezone'
            Title.Caption = 'Type de zone'
            Width = 214
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'codezone'
            Title.Caption = 'Code de la zone'
            Width = 86
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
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
  end
  object OpenDialog: TOpenDialog
    Filter = 'Fichiers texte|*.txt|Fichiers CSV|*.csv'
    Left = 340
    Top = 118
  end
end
