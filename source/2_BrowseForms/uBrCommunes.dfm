inherited brCommunes: TbrCommunes
  Caption = 'Communes'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Caption = 'COMMUNES'
        end
        inherited Commandes: TToolBar
          inherited Query: TToolButton
            Enabled = False
            Visible = False
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = madCommunes.SBCommunes
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'codeinsee'
            Title.Caption = 'Insee'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nom'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'codepostal'
            Title.Caption = 'Code postal'
            Width = 214
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nompra'
            Title.Caption = 'PRA'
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
end
