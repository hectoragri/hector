inherited dlgGrapheXY: TdlgGrapheXY
  Left = 385
  Top = 175
  Caption = 'Param'#232'tre graphique XY'
  ClientHeight = 279
  ClientWidth = 511
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Label1: TLabel [0]
    Left = 8
    Top = 32
    Width = 98
    Height = 13
    Caption = 'Libell'#233' graphique'
  end
  object Label2: TLabel [1]
    Left = 8
    Top = 120
    Width = 116
    Height = 13
    Caption = 'Groupe de rubriques'
  end
  object Label3: TLabel [2]
    Left = 8
    Top = 168
    Width = 111
    Height = 13
    Caption = 'Donn'#233'es axe des X'
  end
  object Label4: TLabel [3]
    Left = 8
    Top = 216
    Width = 111
    Height = 13
    Caption = 'Donn'#233'es axe des Y'
  end
  object Label5: TLabel [4]
    Left = 368
    Top = 168
    Width = 21
    Height = 13
    Caption = 'Min'
  end
  object Label6: TLabel [5]
    Left = 432
    Top = 168
    Width = 24
    Height = 13
    Caption = 'Max'
  end
  object Label7: TLabel [6]
    Left = 256
    Top = 32
    Width = 87
    Height = 13
    Caption = 'Titre graphique'
  end
  object Label8: TLabel [7]
    Left = 8
    Top = 80
    Width = 134
    Height = 13
    Caption = 'Libell'#233' r'#233'duit graphique'
  end
  inherited Bord: TPanel
    Width = 511
    ExplicitWidth = 511
    inherited Wizard: TWizard
      Width = 457
      ExplicitWidth = 457
    end
    inherited Indic: TLabel
      Width = 457
      Height = 27
      Caption = ' Param'#232'tres graphique XY'
      ExplicitWidth = 457
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Top = 0
      end
      inherited NO: TToolButton
        Top = 0
      end
    end
  end
  object edLibelle: TEdit [9]
    Left = 8
    Top = 48
    Width = 233
    Height = 21
    TabOrder = 1
  end
  object edGroupe: TComboBox [10]
    Left = 8
    Top = 136
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 2
    OnChange = edGroupeChange
  end
  object edAxeX: TComboBox [11]
    Left = 8
    Top = 184
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 3
    OnChange = edAxeXChange
  end
  object edAxeY: TComboBox [12]
    Left = 8
    Top = 232
    Width = 233
    Height = 21
    ItemHeight = 13
    TabOrder = 4
    OnChange = edAxeYChange
  end
  object ChkInverseX: TCheckBox [13]
    Left = 256
    Top = 184
    Width = 97
    Height = 17
    Caption = 'Axe invers'#233
    TabOrder = 5
  end
  object chkInverseY: TCheckBox [14]
    Left = 256
    Top = 232
    Width = 97
    Height = 17
    Caption = 'Axe invers'#233
    TabOrder = 6
  end
  object MinAxeX: TEdit [15]
    Left = 360
    Top = 184
    Width = 57
    Height = 21
    TabOrder = 7
  end
  object MaxAxeX: TEdit [16]
    Left = 432
    Top = 184
    Width = 57
    Height = 21
    TabOrder = 8
  end
  object MinAxeY: TEdit [17]
    Left = 360
    Top = 224
    Width = 57
    Height = 21
    TabOrder = 9
  end
  object MaxAxeY: TEdit [18]
    Left = 432
    Top = 224
    Width = 57
    Height = 21
    TabOrder = 10
  end
  object Edtitre: TEdit [19]
    Left = 256
    Top = 48
    Width = 233
    Height = 21
    TabOrder = 11
  end
  object btnColor: TBitBtn [20]
    Left = 256
    Top = 136
    Width = 81
    Height = 17
    Caption = 'Couleur fond'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 12
    OnClick = btnColorClick
  end
  object btnColorMarge: TBitBtn [21]
    Left = 368
    Top = 136
    Width = 89
    Height = 17
    Caption = 'Couleur marge'
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clGray
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabOrder = 13
    OnClick = btnColorMargeClick
  end
  object CouleurFond: TPanel [22]
    Left = 336
    Top = 136
    Width = 25
    Height = 17
    TabOrder = 14
  end
  object CouleurMarge: TPanel [23]
    Left = 456
    Top = 136
    Width = 25
    Height = 17
    TabOrder = 15
  end
  object EdNom: TEdit [24]
    Left = 8
    Top = 96
    Width = 233
    Height = 21
    TabOrder = 16
  end
  object ChkPublic: TCheckBox [25]
    Left = 256
    Top = 96
    Width = 169
    Height = 17
    Caption = 'Graphique publi'#233
    TabOrder = 17
  end
  object ColorDialog: TColorDialog
    Color = clGray
    Options = [cdAnyColor]
    Left = 232
    Top = 56
  end
end
