inherited frmQRRapportIndemniteDetail: TfrmQRRapportIndemniteDetail
  Left = 257
  Top = 221
  Caption = 'Raport'
  ClientHeight = 615
  ClientWidth = 1159
  ExplicitWidth = 1175
  ExplicitHeight = 653
  PixelsPerInch = 96
  TextHeight = 13
  inherited QR: TQuickRep
    Left = 8
    Top = -8
    Width = 1123
    Height = 794
    DataSet = QIndemnite
    Functions.Strings = (
      'PAGENUMBER'
      'COLUMNNUMBER'
      'REPORTTITLE'
      'QRSTRINGSBAND1')
    Functions.DATA = (
      '0'
      '0'
      #39#39
      #39#39)
    Page.Orientation = poLandscape
    Page.Values = (
      100.000000000000000000
      2100.000000000000000000
      100.000000000000000000
      2970.000000000000000000
      100.000000000000000000
      100.000000000000000000
      0.000000000000000000)
    ReportTitle = 'Indemnit'#233's essais'
    ExplicitLeft = 8
    ExplicitTop = -8
    ExplicitWidth = 1123
    ExplicitHeight = 794
    inherited PageHeaderBand1: TQRBand
      Width = 1047
      Height = 43
      Size.Values = (
        113.770833333333300000
        2770.187500000000000000)
      ExplicitWidth = 1047
      ExplicitHeight = 43
      inherited QRLabel1: TQRLabel
        Size.Values = (
          47.625000000000000000
          0.000000000000000000
          10.583333333333330000
          156.104166666666700000)
        FontSize = 10
      end
      inherited QRSysData2: TQRSysData
        Width = 125
        Height = 25
        Size.Values = (
          66.145833333333330000
          783.166666666666700000
          10.583333333333330000
          330.729166666666700000)
        Font.Height = -21
        Font.Style = [fsBold]
        ParentFont = False
        FontSize = 16
        ExplicitWidth = 125
        ExplicitHeight = 25
      end
    end
    inherited PageFooterBand2: TQRBand
      Top = 273
      Width = 1047
      Size.Values = (
        63.500000000000000000
        2770.187500000000000000)
      ExplicitTop = 273
      ExplicitWidth = 1047
      inherited QRSysData1: TQRSysData
        Size.Values = (
          44.979166666666670000
          1735.666666666667000000
          10.583333333333330000
          121.708333333333300000)
        FontSize = 10
      end
      inherited QRLabel9: TQRLabel
        Size.Values = (
          44.979166666666670000
          1651.000000000000000000
          10.583333333333330000
          82.020833333333330000)
        FontSize = 10
      end
    end
    object QRBand7: TQRBand
      Left = 38
      Top = 297
      Width = 1047
      Height = 40
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbGroupFooter
      object QRExpr5: TQRExpr
        Left = 736
        Top = 6
        Width = 194
        Height = 17
        Size.Values = (
          44.979166666666670000
          1947.333333333333000000
          15.875000000000000000
          513.291666666666700000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = True
        Transparent = False
        Expression = 'SUM(Qindemnite.INDEMPROP)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr6: TQRExpr
        Left = 830
        Top = 6
        Width = 191
        Height = 17
        Size.Values = (
          44.979166666666670000
          2196.041666666667000000
          15.875000000000000000
          505.354166666666700000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(QIndemnite.INDEMPAYE)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel2: TQRLabel
        Left = 596
        Top = 6
        Width = 68
        Height = 17
        Size.Values = (
          44.979166666666670000
          1576.916666666667000000
          15.875000000000000000
          179.916666666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total r'#233'gion'
        Color = clWhite
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRDBDicText7: TQRDBDicText
        Left = 670
        Top = 6
        Width = 87
        Height = 17
        Size.Values = (
          44.979166666666670000
          1772.708333333333000000
          15.875000000000000000
          230.187500000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'CODEREGION'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        OnPrint = QRDBDicText3Print
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        Dictionnaire = diDicDelegation
        StoreID = False
        TypeLibelle = tlLibelleReduit
        FontSize = 10
      end
    end
    object QRBand8: TQRBand
      Left = 38
      Top = 233
      Width = 1047
      Height = 40
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        105.833333333333300000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbSummary
      object QRExpr7: TQRExpr
        Left = 732
        Top = 6
        Width = 194
        Height = 20
        Size.Values = (
          52.916666666666670000
          1936.750000000000000000
          15.875000000000000000
          513.291666666666700000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(Qindemnite.INDEMPROP)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRLabel3: TQRLabel
        Left = 600
        Top = 6
        Width = 86
        Height = 17
        Size.Values = (
          44.979166666666670000
          1587.500000000000000000
          15.875000000000000000
          227.541666666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Total g'#233'n'#233'ral'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
      object QRExpr8: TQRExpr
        Left = 830
        Top = 6
        Width = 191
        Height = 20
        Size.Values = (
          52.916666666666670000
          2196.041666666667000000
          15.875000000000000000
          505.354166666666700000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        Color = clWhite
        ParentFont = False
        ResetAfterPrint = False
        Transparent = False
        Expression = 'SUM(QIndemnite.INDEMPAYE)'
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 10
      end
    end
    object QRGroup1: TQRGroup
      Left = 38
      Top = 81
      Width = 1047
      Height = 67
      Frame.DrawTop = True
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = True
      Size.Values = (
        177.270833333333300000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Expression = 'QIndemnite.identobjex'
      Master = QR
      ReprintOnNewPage = False
      object QRDBText1: TQRDBText
        Left = 0
        Top = 6
        Width = 97
        Height = 20
        Size.Values = (
          52.916666666666670000
          0.000000000000000000
          15.875000000000000000
          256.645833333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'NomPrenom'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 12
      end
      object QRDBText2: TQRDBText
        Left = 8
        Top = 29
        Width = 95
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          76.729166666666670000
          251.354166666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'INFOADRESSE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRDBText3: TQRDBText
        Left = 8
        Top = 48
        Width = 107
        Height = 17
        Size.Values = (
          44.979166666666670000
          21.166666666666670000
          127.000000000000000000
          283.104166666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'CodePttCommune'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -13
        Font.Name = 'Arial'
        Font.Style = [fsItalic]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 10
      end
      object QRLabel4: TQRLabel
        Left = 520
        Top = 48
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          1375.833333333333000000
          127.000000000000000000
          190.500000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Propos'#233'e'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel7: TQRLabel
        Left = 605
        Top = 48
        Width = 72
        Height = 17
        Size.Values = (
          44.979166666666670000
          1600.729166666667000000
          127.000000000000000000
          190.500000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Pay'#233'e'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel8: TQRLabel
        Left = 352
        Top = 48
        Width = 154
        Height = 17
        Size.Values = (
          44.979166666666670000
          931.333333333333300000
          127.000000000000000000
          407.458333333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Mode de r'#233'ception'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel10: TQRLabel
        Left = 200
        Top = 46
        Width = 129
        Height = 17
        Size.Values = (
          44.979166666666670000
          529.166666666666700000
          121.708333333333300000
          341.312500000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Mode de r'#233'colte'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRBand2: TQRBand
      Left = 38
      Top = 148
      Width = 1047
      Height = 61
      Frame.Style = psDot
      AlignToBottom = False
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        161.395833333333300000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      BandType = rbDetail
      object QRDBText11: TQRDBText
        Left = 520
        Top = 2
        Width = 58
        Height = 15
        Size.Values = (
          39.687500000000000000
          1375.833333333333000000
          5.291666666666667000
          153.458333333333300000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'INDEMPROP'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText12: TQRDBText
        Left = 12
        Top = 2
        Width = 52
        Height = 17
        Size.Values = (
          44.979166666666670000
          31.750000000000000000
          5.291666666666667000
          137.583333333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'CodeEssai'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBDicText5: TQRDBDicText
        Left = 200
        Top = 2
        Width = 85
        Height = 15
        Size.Values = (
          39.687500000000000000
          529.166666666666700000
          5.291666666666667000
          224.895833333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'IDMODERECOLTE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        Dictionnaire = diDicModeRecolte
        StoreID = True
        TypeLibelle = tlLibelle
        FontSize = 8
      end
      object QRDBText13: TQRDBText
        Left = 56
        Top = 2
        Width = 77
        Height = 17
        Size.Values = (
          44.979166666666670000
          148.166666666666700000
          5.291666666666667000
          203.729166666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'Experimentation'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBDicText6: TQRDBDicText
        Left = 352
        Top = 2
        Width = 94
        Height = 15
        Size.Values = (
          39.687500000000000000
          931.333333333333300000
          5.291666666666667000
          248.708333333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'IDMODERECEPTION'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        Dictionnaire = diDicModeReception
        StoreID = True
        TypeLibelle = tlLibelle
        FontSize = 8
      end
      object QRDBText14: TQRDBText
        Left = 605
        Top = 2
        Width = 62
        Height = 15
        Size.Values = (
          39.687500000000000000
          1600.729166666667000000
          5.291666666666667000
          164.041666666666700000)
        XLColumn = 0
        Alignment = taRightJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QIndemnite
        DataField = 'INDEMPAYE'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = [fsBold]
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRPLabel1: TQRPLabel
        Left = 200
        Top = 38
        Width = 150
        Height = 17
        Frame.DrawLeft = True
        Frame.DrawRight = True
        Size.Values = (
          44.979166666666670000
          529.166666666666700000
          100.541666666666700000
          396.875000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Operation'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPLabel2: TQRPLabel
        Left = 356
        Top = 38
        Width = 150
        Height = 17
        Frame.DrawRight = True
        Size.Values = (
          44.979166666666670000
          941.916666666666700000
          100.541666666666700000
          396.875000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'D'#233'pense'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPLabel3: TQRPLabel
        Left = 514
        Top = 38
        Width = 250
        Height = 17
        Frame.DrawRight = True
        Size.Values = (
          44.979166666666670000
          1359.958333333333000000
          100.541666666666700000
          661.458333333333300000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Description'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPLabel4: TQRPLabel
        Left = 775
        Top = 38
        Width = 42
        Height = 18
        Frame.DrawRight = True
        Size.Values = (
          47.625000000000000000
          2050.520833333333000000
          100.541666666666700000
          111.125000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = 'Quantit'#233
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPLabel5: TQRPLabel
        Left = 831
        Top = 38
        Width = 50
        Height = 17
        Frame.DrawRight = True
        Size.Values = (
          44.979166666666670000
          2198.687500000000000000
          100.541666666666700000
          132.291666666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Tarif'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPLabel6: TQRPLabel
        Left = 888
        Top = 38
        Width = 50
        Height = 17
        Frame.DrawRight = True
        Size.Values = (
          44.979166666666670000
          2349.500000000000000000
          100.541666666666700000
          132.291666666666700000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        AutoSize = False
        Caption = 'Total'
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        Degree = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
        FontSize = 8
      end
      object QRPShape2: TQRPShape
        Left = 199
        Top = 54
        Width = 739
        Height = 2
        Size.Values = (
          5.291666666666667000
          526.520833333333300000
          142.875000000000000000
          1955.270833333333000000)
        XLColumn = 0
        Shape = qrpsRectangle
        VertAdjust = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
      end
      object QRPShape3: TQRPShape
        Left = 199
        Top = 36
        Width = 739
        Height = 2
        Size.Values = (
          5.291666666666667000
          526.520833333333300000
          95.250000000000000000
          1955.270833333333000000)
        XLColumn = 0
        Shape = qrpsRectangle
        VertAdjust = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
      end
      object QRLabel5: TQRLabel
        Left = 673
        Top = 2
        Width = 7
        Height = 17
        Size.Values = (
          44.979166666666670000
          1780.645833333333000000
          5.291666666666667000
          18.520833333333330000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #8364
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clRed
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
      object QRLabel6: TQRLabel
        Left = 585
        Top = 2
        Width = 7
        Height = 17
        Size.Values = (
          44.979166666666670000
          1547.812500000000000000
          5.291666666666667000
          18.520833333333330000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Caption = #8364
        Color = clWhite
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FontSize = 8
      end
    end
    object QRSubDetail1: TQRSubDetail
      Left = 38
      Top = 209
      Width = 1047
      Height = 24
      AlignToBottom = False
      BeforePrint = QRSubDetail1BeforePrint
      Color = clWhite
      TransparentBand = False
      ForceNewColumn = False
      ForceNewPage = False
      Size.Values = (
        63.500000000000000000
        2770.187500000000000000)
      PreCaluculateBandHeight = False
      KeepOnOnePage = False
      Master = QR
      DataSet = QDetailIndemnite
      PrintBefore = False
      PrintIfEmpty = True
      object QRDBDicText1: TQRDBDicText
        Left = 200
        Top = 6
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          529.166666666666700000
          15.875000000000000000
          142.875000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'idoperation'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        Dictionnaire = diDicTypeOperation
        StoreID = True
        TypeLibelle = tlLibelle
        FontSize = 8
      end
      object QRDBDicText2: TQRDBDicText
        Left = 356
        Top = 6
        Width = 51
        Height = 17
        Size.Values = (
          44.979166666666670000
          941.916666666666700000
          15.875000000000000000
          134.937500000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'iddepense'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        Dictionnaire = diDicTypeDepense
        StoreID = True
        TypeLibelle = tlLibelle
        FontSize = 8
      end
      object QRDBText4: TQRDBText
        Left = 514
        Top = 6
        Width = 54
        Height = 17
        Size.Values = (
          44.979166666666670000
          1359.958333333333000000
          15.875000000000000000
          142.875000000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'description'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText5: TQRDBText
        Left = 775
        Top = 6
        Width = 39
        Height = 17
        Size.Values = (
          44.979166666666670000
          2050.520833333333000000
          15.875000000000000000
          103.187500000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'quantite'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText6: TQRDBText
        Left = 831
        Top = 6
        Width = 20
        Height = 17
        Size.Values = (
          44.979166666666670000
          2198.687500000000000000
          15.875000000000000000
          52.916666666666670000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'tarif'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRDBText7: TQRDBText
        Left = 888
        Top = 6
        Width = 21
        Height = 17
        Size.Values = (
          44.979166666666670000
          2349.500000000000000000
          15.875000000000000000
          55.562500000000000000)
        XLColumn = 0
        Alignment = taLeftJustify
        AlignToBand = False
        Color = clWhite
        DataSet = QDetailIndemnite
        DataField = 'total'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'Arial'
        Font.Style = []
        ParentFont = False
        Transparent = False
        ExportAs = exptText
        WrapStyle = BreakOnSpaces
        FullJustify = False
        MaxBreakChars = 0
        FontSize = 8
      end
      object QRPShape1: TQRPShape
        Left = 199
        Top = 23
        Width = 739
        Height = 2
        Size.Values = (
          5.291666666666667000
          526.520833333333300000
          60.854166666666670000
          1955.270833333333000000)
        XLColumn = 0
        Shape = qrpsDownLine
        VertAdjust = 0
        FixBottomPosition = False
        StretchHeightWithBand = False
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'frmqr'
    Panels = <
      item
        Control = QR
        SavePosition = True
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
    Left = 427
    Top = 16
  end
  inherited Timer1: TTimer
    OnTimer = nil
  end
  inherited QRCSVFilter1: TQRCSVFilter
    Left = 320
    Top = 416
  end
  inherited QRTextFilter1: TQRTextFilter
    Left = 408
    Top = 424
  end
  object QIndemnite: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT distinct bib.IDENTOBJ, bib.ANNEE,'
      'bib.CODEPROTOCOLE,bib.codeIMPLANTATION, bib.CODEREGION,'
      'bib.LIEUESSAI, bib.RUBRIQUE, bib.TYPEEXPERIMENTATION,'
      'bib.TYPEESSAI, bib.IDENTOBJEX,'
      ''
      'loc.idobjloc,'
      ''
      'ind.idmodereception,ind.IDmoderecolte, ind.Indemprop,'
      'ind.indempaye,ind.nbparc,ind.nbechant,'
      'adr.DENOMINATION, adr.NOM, adr.PRENOM,'
      'adr.InfoAdresse,adr.CODEPOSTAL, adr.COMMUNE'
      ''
      'FROM HECBIB50 bib'
      '   INNER JOIN HECLOC50 loc'
      '   ON  (bib.IDENTOBJ = loc.IDENTOBJ and'
      
        '        loc.IdInformation=3200234 and loc.idproprietaire=3100318' +
        ')'
      '   INNER JOIN HECIND50 ind'
      '   ON  (ind.IDENTOBJ = loc.IDENTOBJ)'
      '   INNER JOIN HECEXP50 exp'
      '   ON  (bib.IDENTOBJEX = exp.IDENTOBJ)'
      '   INNER JOIN HECADR50 adr'
      '   ON  (exp.IDPAIEMENT = adr.IDADRESSE)'
      'where'
      '  bib.coderegion=:coderegion and bib.annee=:annee'
      
        'order by bib.coderegion,bib.identobjex, bib.codeprotocole,bib.co' +
        'deimplantation')
    OnCalcFields = QIndemniteCalcFields
    Left = 145
    Top = 408
    object QIndemniteDENOMINATION: TStringField
      DisplayWidth = 40
      FieldName = 'DENOMINATION'
      Size = 40
    end
    object QIndemniteNOM: TStringField
      DisplayWidth = 40
      FieldName = 'NOM'
      Size = 40
    end
    object QIndemnitePRENOM: TStringField
      DisplayWidth = 25
      FieldName = 'PRENOM'
      Size = 25
    end
    object QIndemniteCODEPOSTAL: TStringField
      DisplayWidth = 5
      FieldName = 'CODEPOSTAL'
      Size = 5
    end
    object QIndemniteCOMMUNE: TStringField
      DisplayWidth = 40
      FieldName = 'COMMUNE'
      Size = 40
    end
    object QIndemniteCODEPROTOCOLE: TStringField
      DisplayWidth = 3
      FieldName = 'CODEPROTOCOLE'
      Size = 3
    end
    object QIndemniteCODEIMPLANTATION: TStringField
      DisplayWidth = 1
      FieldName = 'CODEIMPLANTATION'
      Size = 1
    end
    object QIndemniteCODEREGION: TStringField
      DisplayWidth = 1
      FieldName = 'CODEREGION'
      Size = 1
    end
    object QIndemniteTYPEEXPERIMENTATION: TStringField
      DisplayWidth = 30
      FieldName = 'TYPEEXPERIMENTATION'
      Size = 30
    end
    object QIndemniteTYPEESSAI: TStringField
      DisplayWidth = 30
      FieldName = 'TYPEESSAI'
      Size = 30
    end
    object QIndemniteIDMODERECEPTION: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDMODERECEPTION'
    end
    object QIndemniteIDMODERECOLTE: TIntegerField
      DisplayWidth = 10
      FieldName = 'IDMODERECOLTE'
    end
    object QIndemniteINDEMPROP: TFloatField
      DisplayWidth = 10
      FieldName = 'INDEMPROP'
    end
    object QIndemniteINDEMPAYE: TFloatField
      DisplayWidth = 10
      FieldName = 'INDEMPAYE'
    end
    object QIndemniteNBPARC: TFloatField
      DisplayWidth = 10
      FieldName = 'NBPARC'
    end
    object QIndemniteNBECHANT: TFloatField
      DisplayWidth = 10
      FieldName = 'NBECHANT'
    end
    object QIndemniteNomPrenom: TStringField
      DisplayWidth = 60
      FieldKind = fkCalculated
      FieldName = 'NomPrenom'
      Size = 60
      Calculated = True
    end
    object QIndemniteExperimentation: TStringField
      DisplayWidth = 65
      FieldKind = fkCalculated
      FieldName = 'Experimentation'
      Size = 65
      Calculated = True
    end
    object QIndemniteCodeEssai: TStringField
      DisplayWidth = 5
      FieldKind = fkCalculated
      FieldName = 'CodeEssai'
      Size = 5
      Calculated = True
    end
    object QIndemniteCodePttCommune: TStringField
      DisplayWidth = 3
      FieldKind = fkCalculated
      FieldName = 'CodePttCommune'
      Size = 36
      Calculated = True
    end
    object QIndemniteANNEE: TStringField
      DisplayWidth = 4
      FieldName = 'ANNEE'
      Size = 4
    end
    object QIndemniteINFOADRESSE: TMemoField
      DisplayWidth = 10
      FieldName = 'INFOADRESSE'
      BlobType = ftMemo
      Size = 8
    end
    object QIndemniteidentobjex: TStringField
      FieldName = 'identobjex'
      Size = 8
    end
    object QIndemniteidobjloc: TIntegerField
      FieldName = 'idobjloc'
    end
    object QIndemniteidentobj: TStringField
      FieldName = 'identobj'
      Size = 8
    end
  end
  object QDetailIndemnite: TpFIBDataSet
    DataSource = DSIndemnite
    DefaultFormats.DateTimeDisplayFormat = 'dd.mm.yyyy'
    Left = 200
    Top = 464
  end
  object DSIndemnite: TDataSource
    DataSet = QIndemnite
    Left = 200
    Top = 408
  end
end
