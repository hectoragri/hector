object frameSig: TframeSig
  Left = 0
  Top = 0
  Width = 715
  Height = 438
  TabOrder = 0
  object Panel3: TPanel
    Left = 0
    Top = 0
    Width = 715
    Height = 438
    Align = alClient
    BevelOuter = bvNone
    TabOrder = 0
    object dfsSplitter: TJvNetscapeSplitter
      Left = 145
      Top = 30
      Height = 389
      Align = alLeft
      MinSize = 1
      Maximized = False
      Minimized = False
      ButtonCursor = crDefault
      ExplicitLeft = 155
      ExplicitHeight = 233
    end
    object ToolBarGEO: TToolBar
      Left = 0
      Top = 0
      Width = 715
      Height = 30
      AutoSize = True
      ButtonHeight = 30
      ButtonWidth = 31
      Caption = 'ToolBarGEO'
      EdgeInner = esNone
      EdgeOuter = esNone
      Images = MAP.GISImageList
      Indent = 7
      TabOrder = 0
      object ToolButton13: TToolButton
        Left = 7
        Top = 0
        Width = 15
        Caption = 'ToolButton13'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object btnOpenGIS: TToolButton
        Left = 22
        Top = 0
        Hint = 'Ouvrir un fichier vectoriel'
        Caption = 'btnOpenGIS'
        Enabled = False
        ImageIndex = 18
        ParentShowHint = False
        ShowHint = True
        OnClick = btnOpenGISClick
      end
      object BtnImporterImage: TToolButton
        Left = 53
        Top = 0
        Hint = 'Importer une image'
        Caption = 'BtnImporterImage'
        Enabled = False
        ImageIndex = 20
        ParentShowHint = False
        ShowHint = True
        OnClick = BtnImporterImageClick
      end
      object btnImportGoogleMap: TToolButton
        Left = 84
        Top = 0
        Hint = 
          'Importer une image google map depuis un lien dans le presse-papi' +
          'er'
        Caption = 'btnImportGoogleMap'
        Enabled = False
        ImageIndex = 9
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImportGoogleMapClick
      end
      object ToolButtonCloseGIS: TToolButton
        Left = 115
        Top = 0
        Hint = 'Ferme et r'#233'initialise '
        Caption = 'ToolButtonCloseGIS'
        Enabled = False
        ImageIndex = 11
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonCloseGISClick
      end
      object ToolButtonSaveGIS: TToolButton
        Left = 146
        Top = 0
        Hint = 'Enregistrer sous...'
        Caption = 'ToolButtonSaveGIS'
        ImageIndex = 2
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonSaveGISClick
      end
      object ToolButton10: TToolButton
        Left = 177
        Top = 0
        Width = 15
        Caption = 'ToolButton10'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object ToolButtonGrid: TToolButton
        Left = 192
        Top = 0
        Hint = 'Voir les donn'#233'es'
        Caption = 'ToolButtonGrid'
        Enabled = False
        ImageIndex = 0
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonGridClick
      end
      object btnImprimer: TToolButton
        Left = 223
        Top = 0
        Hint = 'Imprimer'
        Caption = 'btnImprimer'
        ImageIndex = 3
        ParentShowHint = False
        ShowHint = True
        OnClick = btnImprimerClick
      end
      object ToolButton11: TToolButton
        Left = 254
        Top = 0
        Width = 15
        Caption = 'ToolButton11'
        ImageIndex = 8
        Style = tbsSeparator
      end
      object ToolButtonDefault: TToolButton
        Left = 269
        Top = 0
        Hint = 'Pointeur par d'#233'faut'
        Caption = 'ToolButtonDefault'
        Grouped = True
        ImageIndex = 12
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = ToolButtonDefaultClick
      end
      object ToolButtonShapeInfo: TToolButton
        Left = 300
        Top = 0
        Hint = 'Informations'
        Caption = 'ToolButtonShapeInfo'
        Grouped = True
        ImageIndex = 5
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = ToolButtonShapeInfoClick
      end
      object btnDraw: TToolButton
        Left = 331
        Top = 0
        Hint = 'Ajoute des '#233'l'#233'ments'
        Caption = 'btnDraw'
        DropdownMenu = DrawPopupMenu
        Enabled = False
        ImageIndex = 16
        ParentShowHint = False
        PopupMenu = DrawPopupMenu
        ShowHint = True
        Style = tbsDropDown
        OnClick = btnDrawClick
      end
      object btnDelete: TToolButton
        Left = 377
        Top = 0
        Hint = 'Supprimer des points'
        Caption = 'btnDelete'
        Enabled = False
        ImageIndex = 8
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDeleteClick
      end
      object ToolButtonUndo: TToolButton
        Left = 408
        Top = 0
        Hint = 'D'#233'faire'
        Caption = 'ToolButtonUndo'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonUndoClick
      end
      object ToolButtonGrab: TToolButton
        Left = 439
        Top = 0
        Hint = 'D'#233'placer'
        Grouped = True
        ImageIndex = 6
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = ToolButtonGrabClick
      end
      object ToolButtonZoomIn: TToolButton
        Left = 470
        Top = 0
        Hint = 'Zoom In'
        Caption = 'ToolButtonZoomIn'
        Grouped = True
        ImageIndex = 1
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = ToolButtonZoomInClick
      end
      object ToolButtonZoomOut: TToolButton
        Left = 501
        Top = 0
        Hint = 'Zoom Out'
        Caption = 'ToolButtonZoomOut'
        Grouped = True
        ImageIndex = 13
        ParentShowHint = False
        ShowHint = True
        Style = tbsCheck
        OnClick = ToolButtonZoomOutClick
      end
      object ToolButtonFullExtent: TToolButton
        Left = 532
        Top = 0
        Hint = 'Annuler le  zoom'
        Caption = 'ToolButtonFullExtent'
        ImageIndex = 7
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonFullExtentClick
      end
      object ToolButtonMeasure: TToolButton
        Left = 563
        Top = 0
        Hint = 'Distance'
        Caption = 'ToolButtonMeasure'
        ImageIndex = 14
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonMeasureClick
      end
      object ToolButton8: TToolButton
        Left = 594
        Top = 0
        Width = 8
        Caption = 'ToolButton8'
        Enabled = False
        ImageIndex = 20
        Style = tbsSeparator
      end
      object ToolButton4: TToolButton
        Left = 602
        Top = 0
        Width = 8
        Caption = 'ToolButton4'
        Enabled = False
        ImageIndex = 10
        Style = tbsSeparator
      end
      object ToolButtonFilter: TToolButton
        Left = 610
        Top = 0
        Hint = 'Filtrer les donn'#233'es'
        Caption = 'ToolButtonFilter'
        ImageIndex = 23
        ParentShowHint = False
        ShowHint = True
        OnClick = ToolButtonFilterClick
      end
      object ToolButtonStratify: TToolButton
        Left = 641
        Top = 0
        Hint = 'Class Breaks'
        Caption = 'ToolButtonStratify'
        Enabled = False
        ImageIndex = 21
        ParentShowHint = False
        ShowHint = True
      end
      object ToolButtonUnion: TToolButton
        Left = 672
        Top = 0
        Hint = 'Merge Selected Shapes'
        Caption = 'ToolButtonUnion'
        Enabled = False
        ImageIndex = 19
        ParentShowHint = False
        ShowHint = True
      end
    end
    object GISLegend: TSVOLegend
      Left = 0
      Top = 30
      Width = 145
      Height = 389
      Align = alLeft
      AutoSizePanels = True
      Beveled = False
      CheckMarks = True
      CheckMark = cmBlack
      DefaultActions = True
      DefaultMarkStyle = stPolygon
      DefaultWindows = True
      Flat = True
      ItemHeight = 25
      MarkLocation = mlInline
      MarkWidth = 30
      Margin = 5
      Options = [stNull, stPoint, stMultipoint, stLine, stPolygon, stImage, stLabel, stGrid]
      PopupMenu = LegendPopupMenu
      SelectedColor = clBtnFace
      SubItemIndent = 10
      TabOrder = 1
      TabStop = True
      ReadOnly = False
      OnKeyUp = GISLegendKeyUp
      OnSelectItem = GISLegendSelectItem
    end
    object Panel4: TPanel
      Left = 155
      Top = 30
      Width = 560
      Height = 389
      Align = alClient
      BevelOuter = bvNone
      Caption = 'Panel4'
      TabOrder = 2
      object dfsSplitter1: TJvNetscapeSplitter
        Left = 0
        Top = 291
        Width = 560
        Height = 9
        Cursor = crVSplit
        Align = alBottom
        MinSize = 1
        Maximized = False
        Minimized = False
        ButtonCursor = crDefault
        ExplicitTop = -327
      end
      object GISImage: TSVOGISImage
        Left = 0
        Top = 0
        Width = 560
        Height = 291
        Cursor = crCross
        ArrowSize = 15
        BlinkCount = 3
        BlinkRate = 150
        BlinkSelection = True
        BlinkThenPersist = True
        Color = clWindow
        EdgeBuffer = 5
        Flat = True
        DisplayPercent = 0
        IDSelectedOnly = False
        ImageStretchMethod = stLanczos3
        Legend = GISLegend
        Mode = moDefault
        ModeCursorOff = False
        PickNodeRadius = 2
        ProjectionActive = False
        ProjectionFrom = projLambertConformal
        ProjectionFromParams.Eccentricity = 0.081819190842621280
        ProjectionFromParams.Ellipsoid = 'WGS 84'
        ProjectionFromParams.EquatorFixed = False
        ProjectionFromParams.Flattening = 0.003352810664747463
        ProjectionFromParams.Hemisphere = hsEasting
        ProjectionFromParams.MajorAxis = 6378137.000000000000000000
        ProjectionFromParams.MinorAxis = 6356752.314245179000000000
        ProjectionFromParams.Pole = poNorthing
        ProjectionFromParams.ReraiseException = False
        ProjectionFromParams.UTMZone = 1
        ProjectionFromParams.UTMZoneFixed = False
        ProjectionFromParams.ScaleFactor = 0.999600000000000000
        ProjectionFromParams.LatLongStorage = stDecimalDeg
        ProjectionFromParams.Units = 'Meter'
        ProjectionFromParams.UnitDivisor = 1.000000000000000000
        ProjectionFromParams.UTMZoneWidth = 6
        ProjectionTo = projLatLon
        ProjectionToParams.Eccentricity = 0.081819190842621280
        ProjectionToParams.Ellipsoid = 'WGS 84'
        ProjectionToParams.EquatorFixed = False
        ProjectionToParams.Flattening = 0.003352810664747463
        ProjectionToParams.Hemisphere = hsEasting
        ProjectionToParams.MajorAxis = 6378137.000000000000000000
        ProjectionToParams.MinorAxis = 6356752.314245180000000000
        ProjectionToParams.Pole = poNorthing
        ProjectionToParams.ReraiseException = False
        ProjectionToParams.UTMZone = 1
        ProjectionToParams.UTMZoneFixed = False
        ProjectionToParams.ScaleFactor = 0.999600000000000000
        ProjectionToParams.LatLongStorage = stDecimalDeg
        ProjectionToParams.Units = 'Meter'
        ProjectionToParams.UnitDivisor = 1.000000000000000000
        ProjectionToParams.UTMZoneWidth = 6
        Scrollable = True
        ScrollAllwaysVisible = True
        ScrollPercent = 25
        ShowCrossHairs = False
        UndoLimit = 20
        OnAddShapeList = GISImageAddShapeList
        OnAfterShapeAdded = GISImageAfterShapeAdded
        OnDistance = GISImageDistance
        OnEditShape = GISImageEditShape
        OnGeoReferenceImage = GISImageGeoReferenceImage
        OnPick = GISImagePick
        OnShapeChange = GISImageShapeChange
        Align = alClient
        Ctl3D = False
        ParentCtl3D = False
        PopupMenu = PopupMenuCanvas
        TabOrder = 0
        OnMouseMove = GISImageMouseMove
        OnKeyDown = GISImageKeyDown
      end
      object PanelSVODatagrid: TPanel
        Left = 0
        Top = 300
        Width = 560
        Height = 89
        Align = alBottom
        BevelOuter = bvNone
        TabOrder = 1
        object GISDataGrid: TSVODataGrid
          Left = 0
          Top = 0
          Width = 560
          Height = 89
          Cursor = -26
          Align = alClient
          BorderStyle = bsNone
          ColCount = 2
          Ctl3D = False
          DefaultRowHeight = 17
          RowCount = 2
          Options = [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goRangeSelect, goColSizing, goRowMoving, goColMoving, goThumbTracking]
          ParentCtl3D = False
          PopupMenu = PopupMenuGrid
          TabOrder = 0
          OnKeyPress = GISDataGridKeyPress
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
          IsReadOnly = True
          OnEditCell = GISDataGridEditCell
        end
      end
    end
    object StatusBar: TStatusBar
      Left = 0
      Top = 419
      Width = 715
      Height = 19
      Panels = <
        item
          Text = 'X'
          Width = 100
        end
        item
          Text = 'Y'
          Width = 100
        end
        item
          Text = 'Distance'
          Width = 50
        end>
      SizeGrip = False
    end
  end
  object PopupMenuGrid: TPopupMenu
    Left = 516
    Top = 82
    object BlinkShape1: TMenuItem
      Caption = 'Blink Shape'
    end
    object HighlightShape1: TMenuItem
      Caption = 'Highlight Shape'
    end
    object UnhighlightShape1: TMenuItem
      Caption = 'Unhighlight Shape'
    end
    object ZoomToSelection1: TMenuItem
      Caption = 'Zoom To Selection'
    end
  end
  object PopupMenuCanvas: TPopupMenu
    Left = 379
    Top = 86
    object mnCopytoclipboard: TMenuItem
      Caption = '&Copier dans le presse-papier'
      OnClick = Copytoclipboard1Click
    end
    object SaveAsMetaFile1: TMenuItem
      Caption = 'Enregistrer le graphique sous...'
      Enabled = False
    end
    object mnCanvasColor: TMenuItem
      Caption = 'Changer la couleur du fond'
      Enabled = False
      OnClick = CanvasColor1Click
    end
    object N2: TMenuItem
      Caption = '-'
    end
    object mnInformations: TMenuItem
      Caption = 'Informations'
      OnClick = mnInformationsClick
    end
    object mnProprietes: TMenuItem
      Caption = 'Propri'#233't'#233's de l'#39'objet'
      Enabled = False
      OnClick = mnProprietesClick
    end
  end
  object DrawPopupMenu: TPopupMenu
    Left = 272
    Top = 90
    object Points1: TMenuItem
      Caption = 'Points'
      OnClick = Points1Click
    end
    object Polygone1: TMenuItem
      Caption = 'Polygone'
      OnClick = Polygons1Click
    end
    object Rectangle1: TMenuItem
      Caption = 'Rectangle'
      OnClick = Rectangles1Click
    end
    object Ellipse1: TMenuItem
      Caption = 'Ellipse'
      OnClick = Ellipses1Click
    end
    object Ligne1: TMenuItem
      Caption = 'Ligne'
      OnClick = Lines1Click
    end
  end
  object LegendPopupMenu: TPopupMenu
    Left = 376
    Top = 146
    object mnShapeSupprime: TMenuItem
      Caption = 'Supprime la couche courante'
      Enabled = False
      OnClick = ShapeSupprimeClick
    end
    object mnShapeProprietes: TMenuItem
      Caption = 'Propri'#233't'#233's de la couche'
      OnClick = mnShapeProprietesClick
    end
    object mndbProprietes: TMenuItem
      Caption = 'Propri'#233't'#233's de la base de donn'#233'es'
      OnClick = mndbProprietesClick
    end
  end
  object GISSaveDialog: TSaveDialog
    DefaultExt = '*.shp'
    Filter = 
      'ESRI Shape File (*.shp)|*.shp|2D Data Exchange Format (*.dxf)|*.' +
      'dxf|Map Info Exchange Format (*.mif)|*.mif|Text (*.txt)|*.txt'
    Left = 48
    Top = 86
  end
  object GISOpenDialog: TOpenDialog
    DefaultExt = '*.shp'
    Filter = 
      'ESRI Shape File (*.shp)|*.shp|2D Data Exchange Format (*.dxf)|*.' +
      'dxf|Map Info Exchange Format (*.mif)|*.mif|dBase (*.dbf)|*.dbf|T' +
      'ext (*.txt)|*.txt'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Left = 15
    Top = 87
  end
  object OpenPictureDialog: TOpenPictureDialog
    Left = 85
    Top = 88
  end
  object ColorDialog: TColorDialog
    Left = 52
    Top = 133
  end
  object GISReadWrite: TSVOGISReadWrite
    AreaVariable = 'surface'
    DrawOnOpen = True
    FileType = sftArcView
    FloatAccuracy = 0
    FloatPrecision = 0
    ImageCanvas = GISImage
    IOType = ioRead
    KeepDatasetActive = False
    MakeShapes = True
    PerimeterVariable = 'perimetre'
    Left = 50
    Top = 192
  end
end
