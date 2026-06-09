inherited brDeshTribu: TbrDeshTribu
  Left = 361
  Top = 214
  Caption = 'Base desherbage par tribu'
  ClientHeight = 277
  ExplicitHeight = 277
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Height = 277
    ExplicitHeight = 277
    inherited TabSheet1: TTabSheet
      ExplicitHeight = 273
      inherited Bord: TPanel
        inherited Indic: TLabel
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          inherited Plus: TToolButton
            ShowHint = False
            Visible = False
          end
          inherited Moins: TToolButton
            Visible = False
          end
          inherited Query: TToolButton
            Visible = False
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Height = 247
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'NomTribu'
            Width = 729
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brdeshtribu'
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
