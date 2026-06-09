object NavigPlanchePhoto: TNavigPlanchePhoto
  Left = 0
  Top = 0
  Width = 385
  Height = 142
  TabOrder = 0
  OnResize = FrameResize
  object btnPrior: TSpeedButton
    Left = 0
    Top = 0
    Width = 23
    Height = 57
    Flat = True
  end
  object btnNext: TSpeedButton
    Left = 362
    Top = 0
    Width = 23
    Height = 57
    Flat = True
  end
  object PlanchePhoto: TDBPlanchePhoto
    Left = 72
    Top = 0
    Width = 265
    Height = 73
    Cursor = crHandPoint
    Hint = '1 0'
    BorderStyle = bsNone
    ColCount = 4
    DefaultColWidth = 60
    DefaultRowHeight = 60
    FixedCols = 0
    RowCount = 1
    FixedRows = 0
    GridLineWidth = 6
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine]
    TabOrder = 0
    AutoSize = True
  end
end
