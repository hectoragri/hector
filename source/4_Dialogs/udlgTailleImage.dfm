inherited dlgTailleImage: TdlgTailleImage
  Caption = 'Taille de l'#39'image'
  ClientHeight = 177
  ClientWidth = 413
  OldCreateOrder = True
  OnActivate = FormActivate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 413
    inherited Wizard: TWizard
      Width = 359
    end
    inherited Indic: TLabel
      Width = 359
      Caption = 'Taille de l'#39'image'
    end
  end
  object GroupBox1: TGroupBox [1]
    Left = 16
    Top = 40
    Width = 385
    Height = 57
    TabOrder = 1
    object Label1: TLabel
      Left = 16
      Top = 24
      Width = 88
      Height = 13
      Caption = 'Largeur (pixels)'
    end
    object Label2: TLabel
      Left = 216
      Top = 24
      Width = 90
      Height = 13
      Caption = 'Hauteur (pixels)'
    end
    object edtWidth: TJvSpinEdit
      Left = 112
      Top = 20
      Width = 73
      Height = 21
      ReadOnly = False
      TabOrder = 0
      OnChange = edtWidthChange
    end
    object edtHeight: TJvSpinEdit
      Left = 312
      Top = 20
      Width = 65
      Height = 21
      ReadOnly = False
      TabOrder = 1
      OnChange = edtHeightChange
    end
  end
  object GroupBox2: TGroupBox [2]
    Left = 16
    Top = 100
    Width = 385
    Height = 50
    TabOrder = 2
    object Label3: TLabel
      Left = 144
      Top = 23
      Width = 29
      Height = 13
      Caption = 'Filtre'
    end
    object chkRatio: TCheckBox
      Left = 16
      Top = 21
      Width = 92
      Height = 17
      Alignment = taLeftJustify
      Caption = 'Aspect ratio'
      Checked = True
      State = cbChecked
      TabOrder = 0
    end
    object ComboBox1: TComboBox
      Left = 245
      Top = 35
      Width = 124
      Height = 21
      Style = csDropDownList
      ItemHeight = 13
      TabOrder = 1
      Visible = False
      Items.Strings = (
        'None'
        'Triangle'
        'Hermite'
        'Bell'
        'BSpline'
        'Lanczos3'
        'Mitchell'
        'Nearest'
        'Linear'
        'FastLinear'
        'Bilinear'
        'Bicubic')
    end
    object dicFilter: TDicComboBox
      Left = 184
      Top = 16
      Width = 193
      Height = 21
      Complete = True
      MinLengthComplete = 0
      TypeLibelle = tlLibelle
      UseSoap = False
      Dictionary = diDicResamplingFilter
      ColorFiltered = clYellow
      ItemHeight = 13
      MaxLength = 40
      TabOrder = 2
    end
  end
end
