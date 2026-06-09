inherited dlgNouvelleRubrique: TdlgNouvelleRubrique
  Caption = 'Ajouter une nouvelle rubrique'
  ClientHeight = 334
  ClientWidth = 512
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 512
    inherited Wizard: TWizard
      Width = 458
    end
    inherited Indic: TLabel
      Width = 458
      Caption = ' Nouvelle rubrique'
    end
  end
  object SourceRubrique: TDoubleListBox [1]
    Left = 24
    Top = 48
    Width = 473
    Height = 257
    Caption = 'Choix des rubriques'
    TabOrder = 1
    ButtonWidth = 22
    ListColor = clWindow
    VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
    MoveOptions = [moDblClick, moDragDrop, moWithButton]
    BorderStyle = bsNone
    DeleteFromLeft = False
    DeleteFromRight = True
  end
end
