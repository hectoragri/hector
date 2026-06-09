inherited AssistantBilanHydrique: TAssistantBilanHydrique
  Left = 454
  Top = 249
  ActiveControl = JvWizardInteriorPage1
  Caption = 'AssistantBilanHydrique'
  OldCreateOrder = True
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  inherited Wizard: TJvWizard
    ActivePage = JvWizardInteriorPage1
    OnFinishButtonClick = WizardFinishButtonClick
    OnActivePageChanged = WizardActivePageChanged
    object JvWizardInteriorPage1: TJvWizardInteriorPage [0]
      Header.Title.Color = clNone
      Header.Title.Text = 'D'#233'part'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkStart, bkNext, bkCancel]
      Caption = 'Bienvenue dans l'#39'assitant de cr'#233'ation de bilans hydriques'
    end
    object JvWizardInteriorPage2: TJvWizardInteriorPage [1]
      Header.Title.Color = clNone
      Header.Title.Text = 'Informations utilisateur'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage2'
      object DBCGVAdresse: TDBControlGridVert
        Left = 0
        Top = 70
        Width = 527
        Height = 323
        Align = alClient
        ColumnProportion = 50
        DefaultDrawing = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        ParentFont = False
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        OnRowExit = DBCGVAdresseRowExit
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
        Columns = <
          item
            Expanded = False
            FieldName = 'Denomination'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Titre'
            Title.Caption = 'Civilit'#233
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Nom'
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clRed
            Title.Font.Height = -11
            Title.Font.Name = 'MS Sans Serif'
            Title.Font.Style = []
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Prenom'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'InfoAdresse'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Commune'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'CodePostal'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'EMail'
            Title.Font.Charset = DEFAULT_CHARSET
            Title.Font.Color = clRed
            Title.Font.Height = -11
            Title.Font.Name = 'MS Sans Serif'
            Title.Font.Style = []
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Telephone'
            Visible = True
            ScrollBars = ssVertical
          end
          item
            Expanded = False
            FieldName = 'Telecopie'
            Visible = True
            ScrollBars = ssVertical
          end>
      end
    end
    object JvWizardInteriorPage3: TJvWizardInteriorPage [2]
      Header.Title.Color = clNone
      Header.Title.Text = 'Nom du bilan'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage3'
      object EdtNomParcelle: TLabeledEdit
        Left = 168
        Top = 96
        Width = 289
        Height = 21
        CharCase = ecLowerCase
        EditLabel.Width = 124
        EditLabel.Height = 13
        EditLabel.BiDiMode = bdLeftToRight
        EditLabel.Caption = 'Nom de la parcelle '#224' cr'#233'er'
        EditLabel.Color = clBtnFace
        EditLabel.ParentBiDiMode = False
        EditLabel.ParentColor = False
        EditLabel.Transparent = False
        EditLabel.WordWrap = True
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        LabelPosition = lpLeft
        LabelSpacing = 4
        ParentFont = False
        TabOrder = 0
        OnKeyUp = EdtNomParcelleKeyUp
      end
    end
    object JvWizardInteriorPage4: TJvWizardInteriorPage [3]
      Header.Title.Color = clNone
      Header.Title.Text = 'Dates d'#39'affichage'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage4'
      object Label2: TLabel
        Left = 80
        Top = 100
        Width = 129
        Height = 13
        Caption = 'Date de d'#233'but d'#39'affichage :'
      end
      object Label4: TLabel
        Left = 98
        Top = 124
        Width = 113
        Height = 13
        Caption = 'Date de fin d'#39'affichage :'
      end
      object dtpDebutAffichage: TDBDateTimePicker
        Left = 216
        Top = 96
        Width = 186
        Height = 21
        Date = 38202.397247326390000000
        Time = 38202.397247326390000000
        TabOrder = 0
        OnChange = dtpDebutAffichageChange
      end
      object dtpFinAffichage: TDBDateTimePicker
        Left = 216
        Top = 120
        Width = 186
        Height = 21
        Date = 38202.397247326390000000
        Time = 38202.397247326390000000
        TabOrder = 1
        OnChange = dtpFinAffichageChange
      end
    end
    object JvWizardInteriorPage5: TJvWizardInteriorPage [4]
      Header.Title.Color = clNone
      Header.Title.Text = 'R'#233'serve utile'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage5'
      object Label3: TLabel
        Left = 59
        Top = 100
        Width = 93
        Height = 13
        Caption = 'R'#233'serve utile (mm) :'
      end
      object edtRU: TSpinEdit
        Left = 170
        Top = 96
        Width = 260
        Height = 22
        MaxValue = 0
        MinValue = 0
        TabOrder = 0
        Value = 120
        OnKeyUp = edtRUKeyUp
      end
    end
    object JvWizardInteriorPage6: TJvWizardInteriorPage [5]
      Header.Title.Color = clNone
      Header.Title.Text = 'Stades des betteraves'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage6'
      object DBGridDvptBetterave: TDBControlGridVert
        Left = 0
        Top = 70
        Width = 527
        Height = 323
        Align = alClient
        ColumnProportion = 50
        DefaultDrawing = False
        FixedColor = clWindow
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'MS Sans Serif'
        TitleFont.Style = []
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
      end
    end
    object JvWizardInteriorPage7: TJvWizardInteriorPage [6]
      Header.Title.Color = clNone
      Header.Title.Text = 'Stations m'#233't'#233'orologiques'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkBack, bkNext, bkCancel]
      Caption = 'JvWizardInteriorPage7'
      object Label7: TLabel
        Left = 136
        Top = 100
        Width = 63
        Height = 13
        Caption = 'Pluviom'#233'trie :'
      end
      object Label6: TLabel
        Left = 106
        Top = 124
        Width = 94
        Height = 13
        Caption = 'Evapotranspiration :'
      end
      object dcbStationPluvio: TDicComboBox
        Left = 202
        Top = 96
        Width = 260
        Height = 21
        Complete = True
        MinLengthComplete = 0
        TypeLibelle = tlLibelle
        UseSoap = False
        Dictionary = diDicITBServicesPluvio
        ColorFiltered = clYellow
        Style = csDropDownList
        ItemHeight = 0
        MaxLength = 40
        TabOrder = 0
        OnChange = dcbStationPluvioChange
      end
      object dcbStationETP: TDicComboBox
        Left = 202
        Top = 121
        Width = 260
        Height = 21
        Complete = True
        MinLengthComplete = 0
        TypeLibelle = tlLibelle
        UseSoap = False
        Dictionary = diDicITBServicesEvapo
        ColorFiltered = clYellow
        AutoDropDown = True
        Style = csDropDownList
        ItemHeight = 0
        MaxLength = 40
        TabOrder = 1
        OnChange = dcbStationETPChange
      end
    end
    object JvWizardInteriorPage9: TJvWizardInteriorPage [7]
      Header.Title.Color = clNone
      Header.Title.Text = 'Arriv'#233'e'
      Header.Title.Anchors = [akLeft, akTop, akRight]
      Header.Title.Font.Charset = DEFAULT_CHARSET
      Header.Title.Font.Color = clWindowText
      Header.Title.Font.Height = -16
      Header.Title.Font.Name = 'MS Sans Serif'
      Header.Title.Font.Style = [fsBold]
      Header.Subtitle.Color = clNone
      Header.Subtitle.Text = 'Subtitle'
      Header.Subtitle.Anchors = [akLeft, akTop, akRight, akBottom]
      Header.Subtitle.Font.Charset = DEFAULT_CHARSET
      Header.Subtitle.Font.Color = clWindowText
      Header.Subtitle.Font.Height = -11
      Header.Subtitle.Font.Name = 'MS Sans Serif'
      Header.Subtitle.Font.Style = []
      Panel.Visible = False
      EnabledButtons = [bkLast, bkBack, bkFinish, bkCancel]
      Caption = 'F'#233'licitations votre bilan hydrique va '#234'tre cr'#233#233
    end
    inherited RouteMap: TJvWizardRouteMapNodes
      Width = 185
    end
  end
end
