inherited Main: TMain
  Left = 106
  Top = 16
  Caption = 'HECTOR Windows Version 6.00a    -   Copyright ITB 2000'
  ClientHeight = 715
  ClientWidth = 1103
  OldCreateOrder = True
  OnClose = FormClose
  OnCloseQuery = FormCloseQuery
  OnShow = FormShow
  ExplicitWidth = 1119
  ExplicitHeight = 754
  PixelsPerInch = 96
  TextHeight = 13
  inherited PC: TPageControlEx
    Width = 1103
    Height = 696
    ExplicitWidth = 1103
    ExplicitHeight = 696
    inherited BROWSE: TTabSheet
      ExplicitLeft = 4
      ExplicitWidth = 1095
      ExplicitHeight = 692
      inherited RECEPTACLE: TPanel
        Width = 1095
        Height = 692
        ExplicitWidth = 1095
        ExplicitHeight = 692
        inherited VertSplitter: TJvNetscapeSplitter
          Height = 692
          ExplicitHeight = 692
        end
        inherited PanelGroupeBrTV: TPanel
          Height = 692
          ExplicitHeight = 692
          inherited HorSplitter: TJvNetscapeSplitter
            Top = 303
            ExplicitTop = 39
          end
          inherited PanelTreeView: TPanel
            Height = 303
            ExplicitHeight = 303
            object Pilotage: TTreeView
              Left = 0
              Top = 0
              Width = 273
              Height = 303
              Align = alClient
              BorderStyle = bsNone
              Color = clWhite
              Constraints.MinHeight = 5
              Constraints.MinWidth = 5
              Font.Charset = ANSI_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'Arial Narrow'
              Font.Style = []
              HideSelection = False
              HotTrack = True
              Images = MAP.MainIMG
              Indent = 27
              ParentFont = False
              ReadOnly = True
              TabOrder = 0
              OnExpanded = PilotageExpanded
              OnMouseUp = PilotageMouseUp
            end
          end
          inherited PanelBrowser: TPanel
            Top = 312
            Height = 380
            ExplicitTop = 312
            ExplicitHeight = 380
          end
        end
        inherited PanelDetail: TPanel
          Width = 813
          Height = 692
          ExplicitWidth = 813
          ExplicitHeight = 692
        end
      end
    end
  end
  inherited Action: TdfsStatusBar
    Top = 696
    Width = 1103
    Panels = <
      item
        PanelType = sptCapsLock
        Text = ' CAPS '
        Enabled = True
        Width = 41
        AutoFit = True
      end
      item
        PanelType = sptNumLock
        Text = ' NUM '
        Enabled = True
        Width = 40
        AutoFit = True
      end
      item
        Enabled = True
        Width = 50
        AutoFit = False
      end
      item
        Alignment = taCenter
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Enabled = True
        Width = 50
        AutoFit = False
      end>
    ExplicitTop = 696
    ExplicitWidth = 1103
  end
  inherited PanelManager: TPanelManager
    Vproportion = 0.500000000000000000
  end
  object IniManager: TIniManager
    NomSection = 'Main'
    Panels = <
      item
        Control = Pilotage
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = PanelGroupeBrTV
        SavePosition = True
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Color = clMoneyGreen
    Left = 211
    Top = 89
  end
  object XPManifest: TXPManifest
    Left = 326
    Top = 216
  end
  object MenuInformation: TPopupMenu
    Left = 400
    Top = 216
    object mnAjouteruneinformation: TMenuItem
      Caption = 'Ajouter une information'
    end
    object mnSupprimeruneinformation: TMenuItem
      Caption = 'Supprimer une information'
    end
  end
  object MenuRapport: TPopupMenu
    Left = 488
    Top = 216
    object mnOuvrirrapport: TMenuItem
      Caption = 'Ouvrir le rapport'
    end
    object mnSupprimerrapport: TMenuItem
      Caption = 'Supprimer le rapport'
    end
  end
end
