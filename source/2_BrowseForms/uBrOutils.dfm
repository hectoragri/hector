inherited brOutils: TbrOutils
  Caption = 'Outils'
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    inherited TabSheet1: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 730
      ExplicitHeight = 343
      inherited Bord: TPanel
        inherited Indic: TLabel
          Caption = 'COMMUNES'
        end
        inherited Commandes: TToolBar
          inherited btnMenu: TToolButton
            ExplicitWidth = 42
          end
          inherited Print: TToolButton
            ExplicitWidth = 42
          end
        end
        inherited brNavigator: TDBNavigator
          Hints.Strings = ()
        end
      end
      inherited BrGrid: TDBControlGrid
        DataSource = MadOutils.SBOutils
        AutoSizeColumns = True
        Columns = <
          item
            Expanded = False
            FieldName = 'idtypeoutil'
            Title.Caption = 'Type outil'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'idmarque'
            Title.Caption = 'Marque'
            Width = 213
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'idmodele'
            Title.Caption = 'Mod'#232'le'
            Width = 214
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'nom_modele'
            Title.Caption = 'Nom mod'#232'le'
            Width = 86
            Visible = True
          end>
        object DBDicComboBox3: TDBDicComboBox
          Left = 448
          Top = 48
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicModeleOutil
          ColorFiltered = clYellow
          DataField = 'idmodele'
          DataSource = MadOutils.SBOutils
          TabOrder = 0
          StoreID = True
        end
        object DBDicComboBox1: TDBDicComboBox
          Left = 248
          Top = 48
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicMarqueOutil
          ColorFiltered = clYellow
          DataField = 'idmarque'
          DataSource = MadOutils.SBOutils
          TabOrder = 1
          StoreID = True
        end
        object DBDicComboBox2: TDBDicComboBox
          Left = 24
          Top = 48
          Width = 145
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicTypeEngin
          ColorFiltered = clYellow
          DataField = 'idtypeoutil'
          DataSource = MadOutils.SBOutils
          TabOrder = 2
          StoreID = True
        end
      end
    end
  end
  inherited IniManager: TIniManager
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
