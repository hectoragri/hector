object frameFileView: TframeFileView
  Left = 0
  Top = 0
  Width = 700
  Height = 485
  TabOrder = 0
  object Bord: TPanel
    Left = 0
    Top = 0
    Width = 700
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    object Indic: TLabel
      Left = 192
      Top = 4
      Width = 5
      Height = 16
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      Transparent = True
      Layout = tlCenter
    end
    object Commandes: TToolBar
      Left = 0
      Top = 0
      Width = 81
      Height = 26
      Align = alLeft
      AutoSize = True
      ButtonHeight = 26
      ButtonWidth = 27
      Caption = 'Commandes'
      Images = MAP.DetIMG
      TabOrder = 0
      object btnInsererFichier: TToolButton
        Left = 0
        Top = 0
        Hint = 'Ajouter des fichiers'
        Caption = 'btnInsererFichier'
        ImageIndex = 15
        ParentShowHint = False
        ShowHint = True
        OnClick = btnInsererFichierClick
      end
      object btnSaveAs: TToolButton
        Left = 27
        Top = 0
        Hint = 'Enregistrent les fichiers dans l'#39'emplacement choisi'
        Caption = 'btnSaveAs'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
        OnClick = btnSaveAsClick
      end
      object btnDeleteFichier: TToolButton
        Left = 54
        Top = 0
        Hint = 'Supprimer des fichiers'
        Caption = 'btnDeleteFichier'
        ImageIndex = 44
        ParentShowHint = False
        ShowHint = True
        OnClick = btnDeleteFichierClick
      end
    end
  end
  object tbAffichage: TToolBar
    Left = 0
    Top = 26
    Width = 700
    Height = 27
    AutoSize = True
    ButtonHeight = 27
    ButtonWidth = 28
    Caption = 'tbAffichage'
    Images = ToolbarImages
    TabOrder = 1
    object ToolButton3: TToolButton
      Left = 0
      Top = 0
      Width = 8
      Caption = 'ToolButton3'
      ImageIndex = 5
      Style = tbsSeparator
    end
    object btnLargeIcons: TToolButton
      Left = 8
      Top = 0
      Caption = 'btnLargeIcons'
      Grouped = True
      ImageIndex = 1
      Style = tbsCheck
      OnClick = btnLargeIconsClick
    end
    object btnSmallIcons: TToolButton
      Tag = 1
      Left = 36
      Top = 0
      Caption = 'btnSmallIcons'
      Grouped = True
      ImageIndex = 2
      Style = tbsCheck
    end
    object btnList: TToolButton
      Tag = 2
      Left = 64
      Top = 0
      Caption = 'btnList'
      Grouped = True
      ImageIndex = 3
      Style = tbsCheck
    end
    object btnReport: TToolButton
      Tag = 3
      Left = 92
      Top = 0
      Caption = 'btnReport'
      Down = True
      Grouped = True
      ImageIndex = 4
      Style = tbsCheck
    end
  end
  object ListView: TListView
    Left = 0
    Top = 53
    Width = 700
    Height = 432
    Align = alClient
    Columns = <
      item
        Caption = 'Nom'
        Width = 200
      end
      item
        Alignment = taRightJustify
        Caption = 'Taille'
        Width = 75
      end
      item
        Caption = 'Type'
        Width = 250
      end
      item
        Caption = 'Modifi'#233
        Width = 150
      end>
    MultiSelect = True
    ReadOnly = True
    RowSelect = True
    TabOrder = 2
    ViewStyle = vsReport
    OnCustomDrawSubItem = ListViewCustomDrawSubItem
    OnDblClick = ListViewDblClick
    OnKeyDown = ListViewKeyDown
    OnKeyPress = ListViewKeyPress
  end
  object ToolbarImages: TImageList
    Height = 21
    Width = 21
    Left = 72
    Top = 128
    Bitmap = {
      494C0101070014006C0015001500FFFFFFFF0510FFFFFFFFFFFFFFFF424D7600
      0000000000007600000028000000540000002A00000001000400000000003807
      0000000000000000000000000000000000000000000000008000008000000080
      8000800000008000800080800000C0C0C000808080000000FF0000FF000000FF
      FF00FF000000FF00FF00FFFF0000FFFFFF000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000004000000000000000000000000000000000000000000000080008000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000008000008000000000000000000000000000000000004000000000
      000000000000FBFBFBFBFBFBF000000000000000000000000000000000000000
      000000000000000000000000000000000000BFBFBFBFBFBFB000000000000000
      000000000000000000000000000000000000004000000000000000000000FBFB
      000000FBF0000000000000000000000000000000000000000000000000000000
      00000000000000000000BFBF0FBFBFBFB0000000000000000000000000000000
      00000000000000000000004000000000000000000000FBFB0BFBFBFBF0000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000BF00000FBFBFB00000000000000000000000000000000000000000000000
      0000004000000000000000000000FBF000FBFBFBF00000000000000000000000
      0000000000000000000000000000000000000000000000000000BFBF0FBFBFBF
      B000000000000000000000000000000000000000000000000000004444444444
      444444000000FBFBFBFBFBFBF000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000BFB
      FB00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000888000008880000000000000000000000000000444000000000000000444
      0000044400000000000000000088808800888088000000000000044440000000
      0004F40000000000000004F4000004F400000000000000000808888800088888
      00000000000004FF400000000004400000000000000004400000044000000000
      00000000800000008880000000000000000004FF400000000000000000000000
      000000000000000000000000000000808008F0000008F00000000000000004F4
      40000000000000000000000000000000000000000000000000000088008FFF00
      008FFF0000000000000004440000000000000000444000000000044400000444
      000000000000000000FFFFF000FFFFF000000000000000000000000000000000
      4F400000000004F4000004F40000000000000000008FFF00008FFF0000000444
      4000000000000000000000004400000000000440000004400000000000000000
      0008F8000008F800000004FF4000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000004FF4000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000004F440000000000000000444000000000000000004440000044400000000
      00000000000000000000000000000444000000000000000004F4000000000000
      000004F4000004F4000000000000000000000000000000000000000000000000
      0000000004400000000000000000044000000440000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000424D3E000000000000003E0000002800000054000000
      2A0000000100010000000000F801000000000000000000000000000000000000
      00000000FFFFFF00FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000
      FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000D8447FFFFFFF83FE
      00000000FFFFFE0003FF39FE00000000D8447E0003FF6DFE00000000FFFFFE00
      03FF55FE00000000D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000
      D8447E0003FF55FE00000000FFFFFE0003FF55FE00000000D8447E0003FF55FE
      00000000FFFFFE0003FF55FE00000000C0003E0003FF55FE00000000FFFFFE00
      07FFD5FE00000000F8447F01FFFFDDFE00000000FFFFFF83FFFFE3FE00000000
      FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE00000000FFFFFFFFFFFFFFFE
      00000000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
      FFFFFFFFFFFFF000FFFFFFFF03FFFFFFFFFFF000FF1F1FFFFFFE3FFF8F8FF000
      FC4C4FFF87FE23FF8888F000FA0E0FFF87FE7FFF9F9FF000F6303FFF87FFFFFF
      FFFFF000D45C5FFF87FFFFFFFFFFF000C8282F038FFFF1FF8F8FF000F8080FFF
      FFFFF11F8888F000D8202F87FFFFF3FF9F9FF000B0001F87FFFFFFFFFFFFF000
      B6363F87FFFFFFFFFFFFF000A7F4FF87FFF8FFFF8F8FF000CFF9FF8FFFF88FFF
      8888F000FFFFFFFFFFF9FFFF9F9FF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFF
      FFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000FFFFFFFFFFFFFFFFFFFFF000
      00000000000000000000000000000000000000000000}
  end
  object MFICHIER: TMasterCtnHECDOCument
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    CtnList = CtnList
    ReadWrite = True
    _01_IdObjLoc = 0
    Left = 64
    Top = 176
  end
  object Document: TCtnHECDOCument
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    LoadResult = True
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdObj = 0
    _06_IDRECORD = 0
    _30_IdAuteur = 0
    _70_DOCSIZE = 0
    _90_IconIndex = 0
    PrepareDictionary = True
    Left = 64
    Top = 264
  end
  object Fichier: TCtnInfoHECDOCument
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setDoc
    CtnParentList = CtnList
    LoadResult = True
    ReadWrite = True
    _01_IdObjLoc = 0
    _03_IdObj = 0
    _06_IDRECORD = 0
    _30_IdAuteur = 0
    _70_DOCSIZE = 0
    _90_IconIndex = 0
    PrepareDictionary = True
    CtnMasterSource = MFICHIER
    CtnMasterFields = 'IdentObj;IdObjLoc;'
    Left = 64
    Top = 216
  end
  object setDoc: TCtnDataSet
    CtnObject = Fichier
    Active = True
    Left = 104
    Top = 218
  end
  object DDoc: TDataSource
    DataSet = setDoc
    Left = 144
    Top = 218
  end
  object CtnList: TCtnObjectList
    CtnMaster = MFICHIER
    CtnDetail = Fichier
    ReadWrite = True
    ReadOnly = False
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 24
    Top = 186
  end
  object DropEmptySource: TDropEmptySource
    DragTypes = [dtCopy]
    ShowImage = True
    Left = 284
    Top = 116
  end
  object DropEmptyTarget: TDropEmptyTarget
    DragTypes = [dtCopy, dtLink]
    OptimizedMove = True
    Left = 284
    Top = 164
  end
  object DropDummy: TDropDummy
    DragTypes = []
    Target = Owner
    Left = 284
    Top = 212
  end
  object JvProgressDialog1: TJvProgressDialog
    Left = 200
    Top = 264
  end
  object dlgChargeFichierS: TJvOpenDialog
    Filter = 'Tous (*.*)|*.*'
    Options = [ofHideReadOnly, ofAllowMultiSelect, ofExtensionDifferent, ofPathMustExist, ofFileMustExist, ofEnableSizing]
    Height = 0
    Width = 0
    Left = 248
    Top = 264
  end
  object ChangeCacheNotify: TJvChangeNotify
    Notifications = <
      item
        Actions = [caChangeLastWrite]
      end>
    CheckInterval = 1000
    OnChangeNotify = ChangeCacheNotifyChangeNotify
    Left = 128
    Top = 264
  end
  object PlancheDropFileTarget: TDropFileTarget
    DragTypes = [dtCopy]
    OnDrop = PlancheDropFileTargetDrop
    OptimizedMove = True
    Left = 248
    Top = 327
  end
  object DataFormatAdapterSource: TDataFormatAdapter
    DragDropComponent = DropEmptySource
    DataFormatName = 'TVirtualFileStreamDataFormat'
    Left = 344
    Top = 116
  end
  object dlgSauveFichiers_: TJvSaveDialog
    Options = [ofOverwritePrompt, ofHideReadOnly, ofAllowMultiSelect, ofEnableSizing]
    Height = 0
    Width = 0
    Left = 296
    Top = 264
  end
  object dlgChoixDestination: TJvSelectDirectory
    Left = 336
    Top = 264
  end
  object dlgSauveFichiers: TFileSaveDialog
    FavoriteLinks = <>
    FileTypes = <>
    Options = [fdoOverWritePrompt, fdoPickFolders, fdoAllowMultiSelect]
    Left = 296
    Top = 312
  end
end
