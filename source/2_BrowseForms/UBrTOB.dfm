inherited BrTOB: TBrTOB
  Left = 429
  Top = 279
  Caption = 'VARIETES'
  ClientHeight = 286
  ClientWidth = 461
  ExplicitWidth = 461
  ExplicitHeight = 286
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 461
    Height = 286
    ExplicitWidth = 461
    ExplicitHeight = 286
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 453
      ExplicitHeight = 282
      inherited Bord: TPanel
        Width = 453
        ExplicitWidth = 453
        inherited Indic: TLabel
          Left = 204
          Width = 249
          ExplicitLeft = 204
          ExplicitWidth = 264
        end
        inherited Commandes: TToolBar
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 453
        Height = 256
        AutoSizeColumns = True
        AutoSizeColumnIndex = 0
        Columns = <
          item
            Expanded = False
            FieldName = 'NOM'
            Width = 177
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'Obtenteur'
            Title.Caption = 'OBTENTEUR'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ANNEEINSCRIPTION'
            Title.Caption = 'ANNEE'
            Width = 60
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'BRTOB'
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
    Top = 139
  end
end
