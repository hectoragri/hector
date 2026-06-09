inherited brSyntheseREG: TbrSyntheseREG
  Caption = 'Synth'#232'se de regroupement'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Left = 483
          Width = 247
          ExplicitLeft = 216
          ExplicitWidth = 262
        end
        inherited Commandes: TToolBar
          Width = 219
          ExplicitWidth = 219
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Query: TToolButton
            Visible = False
          end
          object btnExporter: TToolButton
            Left = 192
            Top = 0
            Caption = 'btnExporter'
            ImageIndex = 31
            OnClick = btnExporterClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MadREG.SBREGSYN
        Columns = <
          item
            Expanded = False
            FieldName = 'annee'
            Title.Caption = 'Ann'#233'e'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'description'
            Title.Caption = 'Description'
            Width = 396
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brsynthesereg'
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
end
