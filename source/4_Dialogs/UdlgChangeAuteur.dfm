inherited dlgChangerAuteur: TdlgChangerAuteur
  Left = 506
  Top = 211
  Caption = 'Changer l'#39'auteur du dossier'
  ClientHeight = 155
  ClientWidth = 320
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 40
    Width = 134
    Height = 13
    Caption = 'Nouvel auteur / groupe'
  end
  inherited Bord: TPanel
    Width = 320
    inherited Wizard: TWizard
      Width = 266
    end
    inherited Indic: TLabel
      Width = 266
      Caption = ' Changer l'#39'auteur d'#39'un dossier'
    end
  end
  object chkPropageDossier: TCheckBox [2]
    Left = 8
    Top = 104
    Width = 305
    Height = 17
    Caption = 'Propager les changements aux dossiers enfants'
    TabOrder = 1
  end
  object chkPropagePhotos: TCheckBox [3]
    Left = 7
    Top = 128
    Width = 305
    Height = 17
    Caption = 'Propager les changements aux photos'
    TabOrder = 2
  end
  object edtAuteur: TDicComboBox [4]
    Left = 8
    Top = 64
    Width = 297
    Height = 21
    Complete = True
    MinLengthComplete = 0
    TypeLibelle = tlLibelle
    UseSoap = False
    Dictionary = diDicAuteursPhototheque
    ColorFiltered = clYellow
    ItemHeight = 13
    TabOrder = 3
  end
end
