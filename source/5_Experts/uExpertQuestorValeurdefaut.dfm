inherited expertQuestorValeurDefaut: TexpertQuestorValeurDefaut
  Caption = 'Assistant valeurs par d'#233'faut'
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TabSheet1: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          object PanelControl: TPanel
            Left = 3
            Top = 47
            Width = 517
            Height = 272
            TabOrder = 1
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'questorEmbeded'
  end
  object DSControl: TDataSource
    Left = 160
    Top = 216
  end
end
