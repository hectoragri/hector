inherited brUTI: TbrUTI
  Caption = 'Gestion des utilisateurs'
  ClientHeight = 324
  ClientWidth = 487
  ExplicitWidth = 487
  ExplicitHeight = 324
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 487
    Height = 324
    ExplicitWidth = 487
    ExplicitHeight = 324
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 479
      ExplicitHeight = 320
      inherited Bord: TPanel
        Width = 479
        ExplicitWidth = 479
        inherited Indic: TLabel
          Left = 403
          Width = 76
          ExplicitWidth = 76
        end
        inherited Commandes: TToolBar
          inherited btnMenu: TToolButton
            ExplicitWidth = 42
          end
          inherited Print: TToolButton
            ExplicitWidth = 42
          end
        end
        inherited cbCherche: THistoryComboBox
          Visible = False
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 479
        Height = 294
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        Columns = <
          item
            Expanded = False
            FieldName = 'utilisateur'
            Title.Caption = 'Utilisateur'
            Width = 229
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'jour'
            Title.Caption = 'Connect'#233' le'
            Width = 118
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'heuredebut'
            Title.Caption = 'D'#233'but'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'heurefin'
            Title.Caption = 'Fin'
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
    Left = 214
    Top = 147
  end
  inherited PrintMenu: TPopupMenu
    Left = 176
    Top = 144
  end
end
