inherited brNEW: TbrNEW
  Caption = 'Nouveaut'#233's'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Left = 456
          Width = 274
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          inherited Query: TToolButton
            Visible = False
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MadNouveautes.SBNouveautes
        Columns = <
          item
            Expanded = False
            FieldName = 'daterealisation'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'idauteur'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'tablename'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'idrecord'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brNew'
    Panels = <
      item
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
end
