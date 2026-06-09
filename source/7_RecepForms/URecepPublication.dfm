object RecepPublication: TRecepPublication
  Left = 248
  Top = 133
  Width = 696
  Height = 480
  Caption = 'RecepPublication'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object ToolBar1: TToolBar
    Left = 0
    Top = 0
    Width = 688
    Height = 26
    AutoSize = True
    ButtonHeight = 26
    ButtonWidth = 27
    Caption = 'ToolBar1'
    EdgeInner = esNone
    EdgeOuter = esNone
    Flat = True
    Images = MAP.DetIMG
    TabOrder = 0
    object OkButton: TToolButton
      Left = 0
      Top = 0
      Hint = 'Valider les modifications et revenir à la base de données Essais'
      Caption = 'OkButton'
      ImageIndex = 0
      ParentShowHint = False
      ShowHint = True
      OnClick = OkButtonClick
    end
    object CancelButton: TToolButton
      Left = 27
      Top = 0
      Hint = 'Tout annuler et revenir à la base de données Essais'
      Caption = 'CancelButton'
      ImageIndex = 1
      ParentShowHint = False
      ShowHint = True
      OnClick = CancelButtonClick
    end
    object ToolButton2: TToolButton
      Left = 54
      Top = 0
      Caption = 'ToolButton2'
      ImageIndex = 7
      Visible = False
    end
    object ToolButton8: TToolButton
      Left = 81
      Top = 0
      Width = 8
      Caption = 'ToolButton8'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object ToolButton4: TToolButton
      Left = 89
      Top = 0
      Caption = 'ToolButton4'
      ImageIndex = 4
    end
    object ToolButton1: TToolButton
      Left = 116
      Top = 0
      Caption = 'ToolButton1'
      ImageIndex = 5
    end
    object ToolButton3: TToolButton
      Left = 143
      Top = 0
      Caption = 'ToolButton3'
      ImageIndex = 6
    end
  end
  object CtnStringGrid1: TCtnStringGrid
    Left = 0
    Top = 26
    Width = 688
    Height = 427
    Align = alClient
    BorderStyle = bsNone
    ColCount = 15
    RowCount = 100
    FixedRows = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goEditing]
    TabOrder = 1
    ReadOnly = False
    Striped = False
    StripColor = clAqua
    checks = ImpNone
    NegStr = 'FAUX'
    posStr = 'VRAI'
    Alignment = taLeftJustify
  end
end
