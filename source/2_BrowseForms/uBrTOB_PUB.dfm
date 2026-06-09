inherited brTOB_PUB: TbrTOB_PUB
  Caption = 'Publications'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Left = 454
          Width = 276
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Query: TToolButton
            Visible = False
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MADTOB.SBTOB_PUB
        AutoSizeColumns = True
        AutoSizeColumnIndex = 1
        Columns = <
          item
            Expanded = False
            FieldName = 'DATECREATION'
            Title.Caption = 'Date cr'#233'ation'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOM'
            Title.Caption = 'Nom'
            Width = 599
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DESCRIPTION'
            Title.Caption = 'Description'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brTOB_PUB'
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
    Left = 262
    Top = 147
  end
end
