inherited ExpertAnalyseReg: TExpertAnalyseReg
  Left = 196
  Top = 151
  Caption = 'Expert Analyse regroupements'
  OldCreateOrder = True
  ExplicitWidth = 932
  ExplicitHeight = 547
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 818
          ExplicitHeight = 475
          inherited Haut0: TPanel
            Font.Style = [fsBold]
            ParentFont = False
            object Label1: TLabel
              Left = 20
              Top = 12
              Width = 218
              Height = 13
              Caption = 'Choix  de l'#39'analyse des regroupements'
            end
          end
          object ChoixTypeAnalyse: TRadioGroup
            Left = 88
            Top = 89
            Width = 592
            Height = 256
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Items.Strings = (
              'Faire une Synth'#232'se'
              'Faire une synth'#232'se en valeurs absolues'
              'Faire une Analyse Statistique'
              'G'#233'n'#233'rer les donn'#233'es de regroupement'
              'Analyse de la structure des int'#233'ractions'
              'Exporter les donn'#233'es vers R'
              'Stocker le regroupement dans la base de donn'#233'es')
            ParentFont = False
            TabOrder = 1
            OnClick = ChoixTypeAnalyseClick
          end
          object chkSauveRapport: TCheckBox
            Left = 28
            Top = 428
            Width = 437
            Height = 17
            Caption = 'Faire une sauvegarde du rapport dans la base de donn'#233'e'
            TabOrder = 2
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = chkSauveRapport
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end>
  end
end
