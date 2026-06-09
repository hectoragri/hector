inherited ImportationLots: TImportationLots
  Left = 314
  Top = 122
  Caption = 'Importer des lots'
  ClientHeight = 580
  ClientWidth = 785
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 785
    inherited Wizard: TWizard
      Width = 731
    end
    inherited Indic: TLabel
      Width = 731
      Caption = 'Importation d'#39'un tableau de lot'
    end
  end
  object grLots: TCtnStringGrid [1]
    Left = 0
    Top = 27
    Width = 785
    Height = 553
    Align = alClient
    BorderStyle = bsNone
    ColCount = 7
    DefaultColWidth = 80
    DefaultRowHeight = 18
    FixedCols = 0
    RowCount = 1000
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goEditing, goTabs]
    TabOrder = 1
    OnGetEditText = grLotsGetEditText
    ReadOnly = False
    Striped = False
    StripColor = clAqua
    checks = ImpNone
    NegStr = 'FAUX'
    posStr = 'VRAI'
    Alignment = taLeftJustify
    Decimals = 0
    NumericEdit = False
  end
end
