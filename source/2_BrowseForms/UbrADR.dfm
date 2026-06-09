inherited BrADR: TBrADR
  Left = 610
  Top = 312
  Caption = 'ADRESSES'
  ClientHeight = 257
  ClientWidth = 475
  ExplicitWidth = 475
  ExplicitHeight = 257
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 475
    Height = 257
    ExplicitWidth = 475
    ExplicitHeight = 257
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 467
      ExplicitHeight = 253
      inherited Bord: TPanel
        Width = 467
        ExplicitWidth = 467
        inherited Indic: TLabel
          Left = 204
          Width = 263
          ExplicitLeft = 202
          ExplicitWidth = 263
        end
        inherited Commandes: TToolBar
          inherited btnMenu: TToolButton
            ExplicitWidth = 42
          end
          inherited Moins: TToolButton
            Hint = 'Retirer une adresse'
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            ExplicitWidth = 42
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 467
        Height = 227
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        Columns = <
          item
            Expanded = False
            FieldName = 'LibelleAffichage'
            Title.Caption = 'Description adresse'
            Width = 401
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CPCommune'
            Title.Caption = 'Commune'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brAdr'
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
    Left = 198
    Top = 139
  end
end
