inherited frmPrincipale: TfrmPrincipale
  Caption = 'frmPrincipale'
  OldCreateOrder = True
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  inherited PC: TPageControlEx
    inherited BROWSE: TTabSheet
      inherited RECEPTACLE: TPanel
        inherited PanelGroupeBrTV: TPanel
          inherited HorSplitter: TdfsSplitter
            Top = 150
          end
          inherited PanelTreeView: TPanel
            Height = 150
            object TreeView1: TTreeView
              Left = 0
              Top = 0
              Width = 273
              Height = 150
              Align = alClient
              Indent = 19
              TabOrder = 0
            end
          end
          inherited PanelBrowser: TPanel
            Top = 159
            Height = 200
          end
        end
      end
    end
  end
  inherited Action: TdfsStatusBar
    Panels = <
      item
        PanelType = sptCapsLock
        Glyph.Data = {00}
        Text = ' CAPS '
        Enabled = True
        Width = 38
        AutoFit = True
      end
      item
        PanelType = sptNumLock
        Glyph.Data = {00}
        Text = ' NUM '
        Enabled = True
        Width = 34
        AutoFit = True
      end
      item
        Glyph.Data = {00}
        Enabled = True
        Width = 50
        AutoFit = False
      end
      item
        Alignment = taCenter
        Glyph.Data = {00}
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Glyph.Data = {00}
        Enabled = True
        Width = 180
        AutoFit = False
      end
      item
        Glyph.Data = {00}
        Enabled = True
        Width = 50
        AutoFit = False
      end>
  end
  inherited PanelManager: TPanelManager
    Vproportion = 0.25
  end
  object IniManager: TIniManager
    NomSection = 'frmPrincipale'
    Panels = <
      item
        Control = PanelGroupeBrTV
        SavePosition = True
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
      end>
    Left = 76
    Top = 64
  end
end
