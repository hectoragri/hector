inherited expertREGSYN: TexpertREGSYN
  Left = 421
  Top = 249
  Caption = 'Cr'#233'ation d'#39'une synth'#232'se de regroupement'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          inherited Haut0: TPanel
            Caption = 'Selection des regroupements '#224' synth'#232'tiser'
          end
          object grREG: TDBControlGrid
            Left = 0
            Top = 48
            Width = 521
            Height = 121
            Cursor = crHandPoint
            BorderStyle = bsNone
            DataSource = SBREG
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgEditing, dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
            ParentFont = False
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            ClearSelection = False
            MultiSelect = True
            SelectColumnsDialogStrings.Caption = 'Select columns'
            SelectColumnsDialogStrings.RealNamesOption = '[With the real field name]'
            SelectColumnsDialogStrings.OK = '&OK'
            SelectColumnsDialogStrings.NoSelectionWarning = 'At least one column must be visible!'
            EditControls = <>
            RowsHeight = 17
            TitleRowHeight = 17
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorL = clWindow
            ColorH = clBtnFace
            ColorI = clWindow
            TwoColor = False
            ColorLeave = clBlack
            ColorEnter = clBlack
            EnterMovekey = True
            Columns = <
              item
                Expanded = False
                FieldName = 'identobj'
                Title.Caption = 'Code'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'annee'
                Title.Caption = 'Ann'#233'e'
                Width = 49
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'typeregroup'
                Title.Caption = 'Type'
                Width = 185
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'commentaireReg'
                Title.Caption = 'Description'
                Width = 260
                Visible = True
              end>
          end
          object Panel12: TPanel
            Left = 0
            Top = 168
            Width = 521
            Height = 33
            BevelOuter = bvNone
            TabOrder = 2
            object btnAdd: TSpeedButton
              Left = 207
              Top = 4
              Width = 27
              Height = 22
              Hint = 'Ajouter'
              Glyph.Data = {
                F6000000424DF600000000000000760000002800000010000000100000000100
                04000000000080000000120B0000120B00001000000010000000000000000000
                8000008000000080800080000000800080008080000080808000C0C0C0000000
                FF00C0C0C00000FFFF00FF000000C0C0C000FFFF0000FFFFFF00DADADAD0DADA
                DADAADADAD0D0DADADADDADAD0DAD0DADADAADAD0DADAD0DADADDAD0DADADAD0
                DADAAD0DADADADAD0DADD0DADADADADAD0DA00000DADAD00000DDADA0ADADA0A
                DADAADAD0DADAD0DADADDADA0ADADA0ADADAADAD0DADAD0DADADDADA0ADADA0A
                DADAADAD0DADAD0DADADDADA0000000ADADAADADADADADADADAD}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnAddClick
            end
            object btnDelete: TSpeedButton
              Left = 263
              Top = 4
              Width = 27
              Height = 22
              Hint = 'Supprimer'
              Glyph.Data = {
                F6000000424DF600000000000000760000002800000010000000100000000100
                04000000000080000000120B0000120B00001000000010000000000000000000
                8000008000000080800080000000800080008080000080808000C0C0C0000000
                FF00C0C0C00000FFFF00FF000000C0C0C000FFFF0000FFFFFF00DADA0000000A
                DADAADAD0DADAD0DADADDADA0ADADA0ADADAADAD0DADAD0DADADDADA0ADADA0A
                DADAADAD0DADAD0DADADDADA0ADADA0ADADA00000DADAD00000DD0DADADADADA
                D0DAAD0DADADADAD0DADDAD0DADADAD0DADAADAD0DADAD0DADADDADAD0DAD0DA
                DADAADADAD0D0DADADADDADADAD0DADADADAADADADADADADADAD}
              ParentShowHint = False
              ShowHint = True
              OnClick = btnDeleteClick
            end
          end
          object ListeReg: TDragDropListBox
            Left = 0
            Top = 200
            Width = 523
            Height = 113
            BorderStyle = bsNone
            ItemHeight = 13
            MultiSelect = True
            TabOrder = 3
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'expertREGSYN'
    Panels = <
      item
        Control = grREG
        SavePosition = False
        SaveVisible = False
        SaveColumns = True
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
  end
  object SBREG: TDataSource
    DataSet = MadREG.BREGINFO
    Left = 40
    Top = 72
  end
  object REGSYN: TCtnHECREGSYN
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setREGSYN
    CtnList = LSYN
    ReadWrite = True
    _02_CleAnnee = 0
    _13_IdAuteur = 0
    PrepareDictionary = True
    Left = 160
    Top = 184
  end
  object LSYN: TCtnObjectList
    CtnMaster = REGSYN
    CtnDetail = REGSYNDET
    ReadWrite = True
    EnabledAddInsert = True
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 128
    Top = 200
  end
  object REGSYNDET: TCtnHECREGSYNDET
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setREGSYNDET
    CtnParentList = LSYN
    ReadWrite = True
    _01_IdObj = 0
    PrepareDictionary = True
    CtnMasterSource = REGSYN
    CtnMasterFields = 'IdentObj;'
    Left = 160
    Top = 224
  end
  object setREGSYN: TCtnDataSet
    CtnObject = REGSYN
    Active = True
    Left = 200
    Top = 184
  end
  object setREGSYNDET: TCtnDataSet
    CtnObject = REGSYNDET
    Active = True
    Left = 200
    Top = 224
  end
  object REGSYNDETINFO: TCtnHECREG50
    CreateDataset = True
    MergeToMaster = True
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _02_CleAnnee = 0
    _06_VerifieDonnee = False
    _07_VerifieNiveau = False
    _08_UtiliseCodeNiveau = False
    _11_GenereDonneeReg = False
    _13_IdAuteur = 0
    _15_Synthese = False
    _17_GestionTemoinAuto = False
    _18_GestionTemoinAjout = False
    _20_IdTypeAnalyse = 0
    _22_IdTypeAcces = 0
    _24_IdTypeEdition = 0
    _25_ForceRecalcul = False
    _30_AnalyseStatistique = False
    PrepareDictionary = True
    Left = 164
    Top = 268
  end
end
