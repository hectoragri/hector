inherited dlgMagicWand: TdlgMagicWand
  Left = 494
  Top = 469
  Caption = 'Propri'#233't'#233's magiques'
  ClientHeight = 126
  ClientWidth = 266
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Label2: TLabel [0]
    Left = 20
    Top = 80
    Width = 213
    Height = 13
    Caption = 'Tol'#233'rance des diff'#233'rences de couleur'
  end
  inherited Bord: TPanel
    Width = 266
    inherited Wizard: TWizard
      Width = 212
    end
    inherited Indic: TLabel
      Width = 212
      Caption = ' Propri'#233't'#233's de la baguette magique'
    end
  end
  object edtTolerance: TJvSpinEdit [2]
    Left = 93
    Top = 100
    Width = 65
    Height = 21
    Value = 15.000000000000000000
    TabOrder = 1
  end
  object chkMaxFilter: TCheckBox [3]
    Left = 24
    Top = 45
    Width = 177
    Height = 17
    Alignment = taLeftJustify
    Caption = 'Appliquer un filtre maximum'
    Checked = True
    State = cbChecked
    TabOrder = 2
  end
  inherited IniDlg: TIniManager
    Panels = <
      item
        Control = edtTolerance
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end
      item
        Control = chkMaxFilter
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end>
  end
end
