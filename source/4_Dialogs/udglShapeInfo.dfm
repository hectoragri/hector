inherited dlgShapeInfo: TdlgShapeInfo
  Caption = 'Information de l'#39#233'l'#233'ment'
  ClientHeight = 235
  ClientWidth = 338
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 338
    inherited Wizard: TWizard
      Width = 284
    end
    inherited Indic: TLabel
      Width = 284
      Caption = 'Informations'
    end
  end
  object GRInfo: TDBControlGridVert [1]
    Left = 0
    Top = 27
    Width = 338
    Height = 208
    Align = alClient
    BorderStyle = bsNone
    ColumnProportion = 50
    DataSource = DS
    DefaultDrawing = False
    Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
    TabOrder = 1
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -11
    TitleFont.Name = 'MS Sans Serif'
    TitleFont.Style = [fsBold]
    AutoCreateControls = True
    UseHistoryCombobox = True
    ColorReadOnly = clWindow
  end
  object setShapeInfo: TCtnDataSet
    Left = 48
    Top = 112
  end
  object DS: TDataSource
    DataSet = setShapeInfo
    Left = 112
    Top = 112
  end
end
