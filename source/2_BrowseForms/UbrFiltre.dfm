inherited brFiltre: TbrFiltre
  Caption = 'brFiltre'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Caption = ' BASE FILTRES'
          ExplicitLeft = 202
          ExplicitWidth = 276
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
        Color = clMoneyGreen
        DataSource = MADFiltre.dsFiltre2
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'UTILISATEUR'
            Width = 506
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'IDUTILISATEUR'
            Width = 222
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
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
    Left = 134
    Top = 131
  end
  inherited PrintMenu: TPopupMenu
    Left = 64
  end
end
