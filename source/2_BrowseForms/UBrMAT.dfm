inherited BrMAT: TBrMAT
  Left = 349
  Top = 211
  Caption = 'Mati'#232'res actives'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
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
        DataSource = MADTPR.SBMAT
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        Columns = <
          item
            Expanded = False
            FieldName = 'NOM'
            Width = 524
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DESCRIPTION'
            Width = 204
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brMAT'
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
    Left = 214
    Top = 131
  end
end
