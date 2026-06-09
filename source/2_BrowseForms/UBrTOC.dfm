inherited BrTOC: TBrTOC
  Left = 425
  Top = 250
  Caption = 'BASE PROTOCOLES'
  ExplicitWidth = 320
  ExplicitHeight = 240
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
          inherited btnMenu: TToolButton
            ExplicitWidth = 27
          end
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            Visible = False
            ExplicitWidth = 27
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
        AutoSizeColumns = True
        AutoSizeColumnIndex = 3
        Columns = <
          item
            Expanded = False
            FieldName = 'ANNEE'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODEPROTOCOLE'
            Title.Caption = 'CODE'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TYPEEXPERIMENTATION'
            Title.Caption = 'EXPERIMENTATION'
            Width = 185
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TYPEESSAI'
            Title.Caption = 'TYPE ESSAI'
            Width = 413
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brTOC'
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
    Left = 246
    Top = 115
  end
end
