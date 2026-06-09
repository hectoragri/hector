inherited AssistantAnalyseREG: TAssistantAnalyseREG
  Left = 404
  Top = 105
  ActiveControl = PageChoixAnalyse
  Caption = 'Assistant d'#39'analyse d'#39'un regroupements'
  PixelsPerInch = 96
  TextHeight = 13
  inherited Wizard: TJvWizard
    ActivePage = PageChoixAnalyse
    object PageChoixAnalyse: TJvWizardInteriorPage [0]
      Header.Title.Color = clNone
      Header.Title.Text = 'Choix  de l'#39'analyse d'#39'un regroupement'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Choisir le type d'#39'analyse '#224' r'#233'aliser'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      VisibleButtons = [bkFinish, bkCancel]
      object ChoixTypeAnalyse: TRadioGroup
        Left = 56
        Top = 113
        Width = 385
        Height = 208
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        Items.Strings = (
          'Faire une Synth'#232'se'
          'Faire une Analyse Statistique'
          'G'#233'n'#233'rer les donn'#233'es de regroupement'
          'Analyse de la structure des int'#233'ractions')
        ParentFont = False
        TabOrder = 0
        OnClick = ChoixTypeAnalyseClick
      end
    end
    inherited RouteMap: TJvWizardRouteMapNodes
      UsePageTitle = False
    end
  end
end
