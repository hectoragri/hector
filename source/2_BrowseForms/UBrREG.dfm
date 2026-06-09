inherited BrREG: TBrREG
  Left = 395
  Top = 229
  Caption = 'Regroupements des essais'
  ClientWidth = 543
  ExplicitWidth = 543
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 543
    ExplicitWidth = 543
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 535
      inherited Bord: TPanel
        Width = 535
        ExplicitWidth = 535
        inherited Indic: TLabel
          Left = 324
          Width = 211
          Caption = ' REGROUPEMENTS'
          ExplicitLeft = 243
          ExplicitWidth = 292
        end
        inherited Commandes: TToolBar
          Width = 219
          ExplicitWidth = 219
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Query: TToolButton
            Enabled = False
            Visible = False
          end
          object btnAnalysReg: TToolButton
            Left = 192
            Top = 0
            Hint = 'R'#233'aliser l'#39'analyse des donn'#233'es du regroupement'
            Caption = 'Calculer un regroupement'
            ImageIndex = 31
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAnalysRegClick
          end
        end
        inherited cbCherche: THistoryComboBox
          Left = 240
          Width = 129
          ExplicitLeft = 240
          ExplicitWidth = 129
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        Width = 535
        AutoSizeColumns = True
        AutoSizeColumnIndex = 2
        Columns = <
          item
            Expanded = False
            FieldName = 'IDENTOBJ'
            Title.Caption = 'CODE'
            Width = 100
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'ANNEE'
            Width = 60
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TYPEREGROUP'
            Title.Caption = 'TYPE REGROUPEMENT'
            Width = 372
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'BrReg'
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
      end
      item
        Control = btnAnalysReg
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
      end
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
  inherited pmPopup: TPopupMenu
    Left = 144
    Top = 208
  end
end
