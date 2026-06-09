inherited ExpertChoixDossierPhoto: TExpertChoixDossierPhoto
  Caption = 'Assistant choix dossier'
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        ActivePage = TSChoixDossier
        OnChange = PCChange
        inherited TSParametres: TTabSheet
          inherited Haut0: TPanel
            Height = 319
            BevelInner = bvNone
            BevelOuter = bvNone
            Font.Height = -16
            Font.Style = [fsBold]
            ParentFont = False
            ExplicitHeight = 319
            object Label1: TLabel
              Left = 32
              Top = 272
              Width = 451
              Height = 20
              Caption = 'Cliquer sur Suivant pour choisir le dossier de destination'
            end
            object Label2: TLabel
              Left = 32
              Top = 88
              Width = 437
              Height = 20
              Caption = 'De nouvelles images sont disponibles pour importation'
            end
          end
        end
        object TSChoixDossier: TTabSheet
          Caption = 'TSChoixDossier'
          ImageIndex = 1
          TabVisible = False
          object ToolBarTV: TToolBar
            Left = 0
            Top = 0
            Width = 523
            Height = 29
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBarTV'
            EdgeInner = esNone
            EdgeOuter = esNone
            Images = MAPPhoto.BrIMG
            TabOrder = 0
            object btnOk: TToolButton
              Left = 0
              Top = 0
              Caption = 'btnOk'
              ImageIndex = 5
              Visible = False
            end
            object btnCancel: TToolButton
              Left = 27
              Top = 0
              Caption = 'btnCancel'
              ImageIndex = 6
              Visible = False
            end
            object btnAjouterDossier: TToolButton
              Left = 54
              Top = 0
              Hint = 'Ajouter un dossier'
              Caption = 'btnAjouterDossier'
              Enabled = False
              ImageIndex = 35
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAjouterDossierClick
            end
          end
          object TVDossier: TVirtualStringTree
            Left = 0
            Top = 29
            Width = 523
            Height = 293
            Align = alClient
            BevelEdges = []
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            Header.AutoSizeIndex = 0
            Header.Font.Charset = DEFAULT_CHARSET
            Header.Font.Color = clWindowText
            Header.Font.Height = -11
            Header.Font.Name = 'MS Sans Serif'
            Header.Font.Style = []
            Header.MainColumn = -1
            Header.Options = [hoColumnResize, hoDrag]
            HintAnimation = hatNone
            Images = MAPPhoto.MainIMG
            TabOrder = 1
            TreeOptions.AutoOptions = [toAutoDropExpand, toAutoExpand, toAutoScroll, toAutoTristateTracking]
            TreeOptions.MiscOptions = [toAcceptOLEDrop, toEditable, toInitOnSave, toToggleOnDblClick]
            TreeOptions.PaintOptions = [toPopupMode, toShowButtons, toShowRoot, toShowTreeLines]
            TreeOptions.StringOptions = [toSaveCaptions]
            OnClick = TVDossierDblClick
            OnDblClick = TVDossierDblClick
            OnEdited = TVDossierEdited
            OnEditing = TVDossierEditing
            OnKeyPress = TVDossierKeyPress
            OnMouseMove = TVDossierMouseMove
            Columns = <>
          end
        end
      end
      inherited Bas: TPanel
        inherited ToolBar1: TToolBar
          inherited btn_neste: TSpeedButton
            Enabled = True
          end
        end
      end
    end
  end
end
