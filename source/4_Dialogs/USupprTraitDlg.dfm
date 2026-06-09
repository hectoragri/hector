inherited SupprTraitDlg: TSupprTraitDlg
  Caption = 'Suppression des traitements'
  ClientHeight = 254
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 182
      Caption = 'Tirer les traitements '#224' supprimer'
      ExplicitWidth = 182
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Top = 0
        ExplicitTop = 0
      end
      inherited NO: TToolButton
        Top = 0
        ExplicitTop = 0
      end
    end
  end
  object ListTraitement: TDragDropListBox [1]
    Left = 0
    Top = 27
    Width = 270
    Height = 149
    DragDropDelete = True
    DragDropEnabled = True
    Align = alClient
    ItemHeight = 13
    TabOrder = 1
  end
  object DragDropListBox1: TDragDropListBox [2]
    Left = 0
    Top = 176
    Width = 270
    Height = 78
    DragDropDelete = True
    DragDropEnabled = True
    DragDropInsert = True
    Align = alBottom
    Color = clBackground
    ItemHeight = 13
    TabOrder = 2
  end
end
