inherited brDesh: TbrDesh
  Left = 737
  Top = 442
  Caption = 'desherbage'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Left = 483
          Width = 247
          ExplicitLeft = 216
          ExplicitWidth = 262
        end
        inherited Commandes: TToolBar
          Width = 219
          ExplicitWidth = 219
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Query: TToolButton
            Visible = False
          end
          object Assistant: TToolButton
            Left = 192
            Top = 0
            Caption = 'Assistant'
            ImageIndex = 28
            OnClick = AssistantClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'Tribu'
            Title.Caption = 'Tribu adventice'
            Width = 444
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NiveauTraitement'
            Width = 142
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'CODEREGION'
            Title.Caption = 'Code r'#233'gion'
            Width = 141
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brdesh'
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
