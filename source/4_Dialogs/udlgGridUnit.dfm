inherited formGrid: TformGrid
  Caption = 'Informations de la couche de pr'#233'sentation'
  ClientHeight = 282
  ClientWidth = 504
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 504
    inherited Wizard: TWizard
      Left = 216
      Width = 288
    end
    inherited Indic: TLabel
      Left = 216
      Width = 288
      Caption = 'Informations de la couche de pr'#233'sentation'
    end
    inherited Commandes: TToolBar
      Width = 216
      object btnImporter: TToolButton
        Left = 54
        Top = 0
        Hint = 'Importer'
        Caption = 'btnImporter'
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
      end
      object btnExporter: TToolButton
        Left = 81
        Top = 0
        Hint = 'Enregistrer sous'
        Caption = 'btnExporter'
        ImageIndex = 10
        ParentShowHint = False
        ShowHint = True
        OnClick = btnExporterClick
      end
      object btnCouper: TToolButton
        Left = 108
        Top = 0
        Hint = 'Couper'
        Caption = 'btnCouper'
        ImageIndex = 4
        ParentShowHint = False
        ShowHint = True
      end
      object btnCopier: TToolButton
        Left = 135
        Top = 0
        Hint = 'Copier'
        Caption = 'btnCopier'
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCopierClick
      end
      object btnColler: TToolButton
        Left = 162
        Top = 0
        Hint = 'Coller'
        Caption = 'btnColler'
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        OnClick = btnCollerClick
      end
      object btnClear: TToolButton
        Left = 189
        Top = 0
        Hint = 'Vide la grille'
        Caption = 'btnClear'
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        OnClick = btnClearClick
      end
    end
  end
  object SVODataGrid: TSVODataGrid [1]
    Left = 0
    Top = 27
    Width = 504
    Height = 255
    Align = alClient
    BorderStyle = bsNone
    ColCount = 2
    Ctl3D = False
    DefaultRowHeight = 17
    RowCount = 2
    Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowMoving, goColMoving, goThumbTracking]
    ParentCtl3D = False
    PopupMenu = PopupMenu
    TabOrder = 1
    AutoSizeColumns = True
    DefaultStrFieldSize = 0
    HeaderFormat = [cfCenterTitles, cfRightJustNumber]
    EditReturnDown = False
    Flat = True
    FixedColDisplay = fdFromFile
    FixedRowDisplay = fdNone
    DecimalDigits = 2
    FloatPrecision = 15
    LeftCol = 1
    OnEditCell = SVODataGridEditCell
    OnRecordModified = SVODataGridRecordModified
  end
  object PopupMenu: TPopupMenu
    Left = 180
    Top = 130
    object BlinkShape1: TMenuItem
      Caption = 'Blink Shape'
      OnClick = BlinkShape1Click
    end
    object HighlightShape1: TMenuItem
      Caption = 'Highlight Shape'
      OnClick = HighlightShape1Click
    end
    object UnhighlightShape1: TMenuItem
      Caption = 'Unhighlight Shape'
      OnClick = UnhighlightShape1Click
    end
    object ZoomToSelection1: TMenuItem
      Caption = 'Zoom To Selection'
      OnClick = ZoomToSelection1Click
    end
  end
end
