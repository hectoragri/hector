inherited BrPAR: TBrPAR
  Caption = 'Parcelles'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 730
      ExplicitHeight = 343
      inherited Bord: TPanel
        inherited Indic: TLabel
          ExplicitLeft = 204
          ExplicitWidth = 274
        end
        inherited Commandes: TToolBar
          Width = 219
          ExplicitWidth = 219
          inherited btnMenu: TToolButton
            ExplicitWidth = 42
          end
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            ExplicitWidth = 42
          end
          inherited Query: TToolButton
            Enabled = False
            Visible = False
          end
          object btnExportSHP: TToolButton
            Left = 192
            Top = 0
            Hint = 
              'Exporter la localisation des essais dans une couche SIG (Shape f' +
              'ile)'
            Caption = 'Exporter Couche SIG des essais'
            ImageIndex = 34
            ParentShowHint = False
            ShowHint = True
            OnClick = btnExportSHPClick
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        AutoSizeColumns = True
        AutoSizeColumnIndex = 1
        Columns = <
          item
            Expanded = False
            FieldName = 'annee'
            Title.Caption = 'Ann'#233'e '
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nom'
            Title.Caption = 'Nom'
            Width = 420
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'commune'
            Title.Caption = 'Commune'
            Width = 178
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'description'
            Title.Caption = 'Description'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brPAR'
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
end
