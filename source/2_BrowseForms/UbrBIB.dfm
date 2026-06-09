inherited BrBIB: TBrBIB
  Left = 350
  Top = 207
  Caption = 'ESSAIS'
  ClientHeight = 318
  ClientWidth = 504
  ExplicitWidth = 504
  ExplicitHeight = 318
  PixelsPerInch = 96
  TextHeight = 13
  inherited PageControl1: TPageControlEx
    Width = 504
    Height = 318
    ExplicitWidth = 504
    ExplicitHeight = 318
    inherited TabSheet1: TTabSheet
      ExplicitWidth = 496
      ExplicitHeight = 314
      inherited Bord: TPanel
        Width = 496
        ExplicitWidth = 496
        inherited Indic: TLabel
          Left = 229
          Width = 267
          Caption = ' BASE ESSAI'
          ExplicitLeft = 216
          ExplicitWidth = 280
        end
        inherited Commandes: TToolBar
          Width = 246
          ExplicitWidth = 246
          inherited Moins: TToolButton
            OnClick = MoinsClick
          end
          inherited Print: TToolButton
            DropdownMenu = MenuRapport
          end
          object ClotBtn: TToolButton
            Left = 192
            Top = 0
            Hint = 'Cl'#244'ture de l'#39'essai'
            Caption = 'Cloturer et verrouiller l'#39'essai'
            ImageIndex = 8
            ParentShowHint = False
            ShowHint = True
            OnClick = ClotBtnClick
          end
          object btnExportSHP: TToolButton
            Left = 219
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
        Width = 496
        Height = 288
        AutoSizeColumns = True
        AutoSizeColumnIndex = 4
        Columns = <
          item
            Expanded = False
            FieldName = 'ANNEE'
            Title.Caption = 'Ann'#233'e'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'AfficheEssai'
            Title.Caption = 'Code'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'LIEUESSAI'
            Title.Caption = 'Lieu'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'RUBRIQUE'
            Title.Caption = 'Rubrique'
            Width = 98
            Visible = True
          end
          item
            Expanded = False
            FieldName = 'TYPEESSAI'
            Title.Caption = 'Type'
            Width = 99
            Visible = True
          end>
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'brBIB'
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
    Left = 182
    Top = 131
  end
  object MenuRapport: TPopupMenu [2]
    Left = 112
    Top = 128
    object mnListeessais: TMenuItem
      Caption = 'Liste des essais et donn'#233'es'
      OnClick = PrintClick
    end
    object mnSyntheseindemnite: TMenuItem
      Caption = 'Synth'#232'se indemnit'#233's'
      OnClick = mnSyntheseindemniteClick
    end
    object mnSyntheseindemniteDetail: TMenuItem
      Caption = 'Synth'#232'se indemnit'#233's d'#233'taill'#233'es'
      OnClick = mnSyntheseindemniteClick
    end
  end
end
