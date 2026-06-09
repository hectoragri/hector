inherited brProprietes: TbrProprietes
  Caption = 'Propri'#233't'#233's application'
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
          inherited Query: TToolButton
            Visible = False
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
        Visible = False
        object Panel1: TPanel
          Left = 0
          Top = 0
          Width = 730
          Height = 317
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          Visible = False
          ExplicitHeight = 300
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = Panel1
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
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
