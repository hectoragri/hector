inherited brTPR: TbrTPR
  Left = 440
  Top = 226
  Caption = 'Produits phytosanitaires'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 730
      ExplicitHeight = 343
      inherited Bord: TPanel
        inherited Indic: TLabel
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          inherited btnMenu: TToolButton
            ExplicitWidth = 42
          end
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            ExplicitWidth = 42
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
        OnKeyUp = BrGridKeyUp
        OnMouseUp = BrGridMouseUp
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        AutoCreateControls = True
        Columns = <
          item
            Expanded = False
            FieldName = 'NOM'
            Title.Caption = 'Nom'
            Width = 480
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'FABRICANT'
            Title.Caption = 'Fabricant'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DISTRIBUTEUR'
            Title.Caption = 'Distributeur'
            Width = 118
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TYPEPRODUIT'
            Title.Caption = 'Type'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brTPR'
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
    Top = 155
  end
end
