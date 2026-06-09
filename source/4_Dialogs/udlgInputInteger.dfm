inherited dlgInputInteger: TdlgInputInteger
  Caption = 'dlgInputInteger'
  ClientHeight = 113
  ClientWidth = 293
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object lblInputText: TLabel [0]
    Left = 16
    Top = 40
    Width = 68
    Height = 13
    Caption = 'lblInputText'
  end
  inherited Bord: TPanel
    Width = 293
    inherited Wizard: TWizard
      Width = 239
    end
    inherited Indic: TLabel
      Width = 239
    end
  end
  object edtInputValue: TJvSpinEdit [2]
    Left = 80
    Top = 72
    Width = 121
    Height = 21
    ReadOnly = False
    TabOrder = 1
  end
end
