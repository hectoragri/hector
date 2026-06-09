inherited brDictionnaires: TbrDictionnaires
  Caption = 'Gestion des dictionnaires'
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
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MADDic.SBDID
        OnDrawDataCell = BrGridDrawDataCell
        OnDrawColumnCell = BrGridDrawColumnCell
        AlternateRowColor = clInactiveCaption
        AutoSizeColumns = True
        AutoSizeColumnIndex = 2
        OnCalcCellColors = BrGridCalcCellColors
        Columns = <
          item
            Expanded = False
            FieldName = 'idobj'
            Title.Caption = 'ID Dictionnaire'
            Width = 106
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'lcid'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'idculture'
            Title.Caption = 'Culture / esp'#232'ce'
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'famille'
            Title.Caption = 'Famille'
            Width = 216
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'sousfamille'
            Title.Caption = 'Sous famille'
            Width = 134
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'description'
            Title.Caption = 'Description'
            Width = 140
            Visible = True
          end>
        object DBDicComboBox1: TDBDicComboBox
          Left = 80
          Top = 232
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelleReduit
          UseSoap = False
          Dictionary = diDiclangue
          LCID = 1036
          ColorFiltered = clYellow
          DataField = 'lcid'
          DataSource = MADDic.SBDID
          TabOrder = 0
          StoreID = True
        end
        object DBDicComboBox2: TDBDicComboBox
          Left = 248
          Top = 232
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicCulture
          LCID = 1036
          ColorFiltered = clYellow
          DataField = 'idculture'
          DataSource = MADDic.SBDID
          TabOrder = 1
          StoreID = True
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brdictionnaires'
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
