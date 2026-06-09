inherited dlgCtnObjectAttributes: TdlgCtnObjectAttributes
  Caption = 'Gestion des champs de la base de donn'#233'es'
  ClientHeight = 292
  ClientWidth = 504
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 504
    inherited Wizard: TWizard
      Left = 108
      Width = 396
    end
    inherited Indic: TLabel
      Left = 108
      Width = 396
      Caption = 'Gestion des champs de la base de donn'#233'es'
    end
    inherited Commandes: TToolBar
      Width = 108
      object btnAjouter: TToolButton
        Left = 54
        Top = 0
        Hint = 'Ajouter un champ'
        Caption = 'btnAjouter'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
      end
      object btnSupprimer: TToolButton
        Left = 81
        Top = 0
        Hint = 'Supprimer un champ'
        Caption = 'btnSupprimer'
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  inline ChampSup: TframeChampSup [1]
    Left = 0
    Top = 27
    Width = 504
    Height = 265
    Align = alClient
    TabOrder = 1
    inherited gr: TDBControlGridVert
      Width = 275
      Height = 265
    end
    inherited lbDescField: TListBox
      Height = 265
    end
    inherited JPSplitter1: TJPSplitter
      Height = 265
    end
  end
  inherited BrIMG: TImageList [2]
  end
end
