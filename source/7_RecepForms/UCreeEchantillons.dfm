inherited CreeEchantillons: TCreeEchantillons
  Left = 353
  Top = 183
  Caption = 'CreeEchantillons'
  OldCreateOrder = True
  OnCreate = FormCreate
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    inherited Indic: TLabel
      Width = 118
      Caption = 'Saisie des lots'
      ExplicitWidth = 118
    end
    inherited Commandes: TToolBar
      inherited Skriv: TToolButton
        Visible = False
      end
    end
  end
  object GrEchant: TCtnStringGrid [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    Align = alClient
    BorderStyle = bsNone
    ColCount = 2
    DefaultColWidth = 150
    DefaultRowHeight = 18
    DrawingStyle = gdsGradient
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 1
    ReadOnly = False
    Striped = False
    StripColor = clAqua
    checks = ImpNone
    NegStr = 'FAUX'
    posStr = 'VRAI'
    Alignment = taLeftJustify
    Decimals = 0
    NumericEdit = True
    RowHeights = (
      18
      18
      18
      18
      18)
  end
  inherited IniManager: TIniManager
    NomSection = 'CreeEchantillons'
    Panels = <
      item
        Control = GrEchant
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        SavePosition = False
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
  end
end
