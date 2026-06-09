inherited brLOTS: TbrLOTS
  Caption = 'Lots'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      inherited Bord: TPanel
        inherited Indic: TLabel
          Left = 481
          Width = 249
          ExplicitLeft = 216
          ExplicitWidth = 262
        end
        object DBText1: TDBText [1]
          Left = 275
          Top = 5
          Width = 97
          Height = 20
          DataField = 'NOM'
          DataSource = MADTOB.SBTOB
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -16
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold]
          ParentFont = False
          Transparent = True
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
          object btnImporter: TToolButton
            Left = 192
            Top = 0
            Hint = 'Importer des lots'
            Caption = 'Importer des lots'
            ImageIndex = 26
            ParentShowHint = False
            ShowHint = True
            OnClick = btnImporterClick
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
        AutoSizeColumns = True
        AutoSizeColumnIndex = 2
        Columns = <
          item
            Expanded = False
            FieldName = 'ANNEE'
            Title.Caption = 'Ann'#233'e'
            Width = 51
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'StrDelegation'
            Title.Caption = 'D'#233'l'#233'gation'
            Width = 141
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NUMEROLOT'
            Title.Caption = 'Num'#233'ro lot'
            Width = 276
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'NOTICKET'
            Title.Caption = 'Ticket'
            Width = 72
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LIEU'
            Title.Caption = 'Lieu pr'#233'l.'
            Width = 120
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'DATEPRELEVEMENT'
            Title.Caption = 'Date pr'#233'l.'
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'BrLOTS'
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
    Left = 222
    Top = 155
  end
end
