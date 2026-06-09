inherited ExpertDIC: TExpertDIC
  Caption = 'Assistant Ajout '#233'l'#233'ment dictionnaire'
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        ActivePage = TSImportItems
        inherited TSParametres: TTabSheet
          ExplicitLeft = 6
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Caption = 'Choix type importation'
          end
          object rgImport: TRadioGroup
            Left = 184
            Top = 192
            Width = 433
            Height = 105
            Caption = ' Choix type importation '
            Items.Strings = (
              'Import des synonymes mat'#233'riel travail du sol'
              'Import d'#39'une liste d'#39'items')
            TabOrder = 1
            OnClick = rgImportClick
          end
        end
        object TSImportItems: TTabSheet
          Caption = 'TSImportItems'
          ImageIndex = 1
          TabVisible = False
          object Memo: TMemo
            Left = 139
            Top = 79
            Width = 517
            Height = 354
            Lines.Strings = (
              '')
            ScrollBars = ssBoth
            TabOrder = 0
            OnChange = MemoChange
          end
          object pnImportItems: TPanel
            Left = 0
            Top = 0
            Width = 818
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Ajoute les '#233'l'#233'ments dans le dictionnaire'
            TabOrder = 1
          end
        end
      end
    end
  end
end
