inherited brMel: TbrMel
  Left = 594
  Top = 407
  Caption = 'M'#233'langes'
  ClientHeight = 271
  ExplicitHeight = 271
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Height = 271
    ExplicitHeight = 271
    inherited TabSheet1: TTabSheet
      ExplicitHeight = 267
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
        Height = 241
        DataSource = MADTPR.SBMelanges
        AutoSizeRows = False
        RowsHeight = 24
        TitleRowHeight = 24
        Columns = <
          item
            Expanded = False
            FieldName = 'identobj'
            Title.Caption = 'Identobj'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'idobjloc'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'idtraitement'
            Visible = False
          end
          item
            Expanded = False
            FieldName = 'IDDgal'
            Title.Caption = 'Identifiant DGAL'
            Width = 109
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'affAmm'
            Title.Caption = 'Amm'
            Width = 91
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'affFiche'
            Title.Caption = 'IDFiche'
            Width = 103
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'affStatut'
            Title.Caption = 'Statut'
            Width = 200
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brmel'
    Panels = <
      item
        Control = BrGrid
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
end
