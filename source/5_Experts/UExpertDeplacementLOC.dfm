inherited ExpertDeplacementLOC: TExpertDeplacementLOC
  Caption = 'Assistant de d'#233'placement d'#39'informations'
  ExplicitWidth = 637
  ExplicitHeight = 393
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Caption = 'D'#233'placement propri'#233'taire informations'
      ExplicitLeft = 16
      ExplicitTop = 40
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          inherited Haut0: TPanel
            Caption = 'Options de d'#233'placement'
          end
          object rgOptionsDeplacement: TRadioGroup
            Left = 3
            Top = 56
            Width = 517
            Height = 137
            Caption = 'Choisir l'#39'action '
            Items.Strings = (
              'Changer uniquement le type de propri'#233'taire'
              
                'Transf'#233'rer une information parcellaire de l'#39'exploitation vers un' +
                'e autre de ses parcelles'
              'Transf'#233'rer une information dans une autre exploitation')
            TabOrder = 1
            OnClick = rgOptionsDeplacementClick
          end
          object ckMigreAussiInfos: TCheckBox
            Left = 56
            Top = 256
            Width = 297
            Height = 17
            Caption = 'Migrer '#233'galement les informations attach'#233'es'
            Enabled = False
            TabOrder = 2
            Visible = False
          end
        end
        object TSChangeProprietaire: TTabSheet
          Caption = 'TSChangeProprietaire'
          ImageIndex = 1
          TabVisible = False
          object grInfo: TDBControlGridVert
            Left = 0
            Top = 41
            Width = 523
            Height = 129
            OnlyOne = True
            Align = alTop
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SLOC
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 0
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            OnCloseUp = grInfoCloseUp
            Columns = <
              item
                Expanded = False
                FieldName = 'IdInformation'
                ReadOnly = True
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdProprietaire'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Color = clWindow
                Expanded = False
                FieldName = 'Proprietaire'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'Description'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdLocalisation'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'Internet'
                Visible = True
                ScrollBars = ssNone
              end>
          end
          object GrInfoLocalisation: TDBControlGridVert
            Left = 0
            Top = 176
            Width = 523
            Height = 146
            Align = alBottom
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = SLOC
            DefaultDrawing = False
            Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            TabOrder = 1
            TitleFont.Charset = DEFAULT_CHARSET
            TitleFont.Color = clWindowText
            TitleFont.Height = -11
            TitleFont.Name = 'MS Sans Serif'
            TitleFont.Style = []
            AutoCreateControls = True
            UseHistoryCombobox = True
            ColorReadOnly = clWindow
            Columns = <
              item
                Color = clWindow
                Expanded = False
                FieldName = 'Proprietaire'
                Visible = True
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjColonne'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjLigne'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjFacteur'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjNiveau'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjPlacette'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjIndividu'
                Visible = False
                ScrollBars = ssNone
              end
              item
                Expanded = False
                FieldName = 'IdObjOrgane'
                Visible = False
                ScrollBars = ssNone
              end>
          end
          object Panel2: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Changer le type de propri'#233'taire'
            TabOrder = 2
          end
        end
        object TSDeplacementInfoIntra: TTabSheet
          Caption = 'TSDeplacementInfoIntra'
          ImageIndex = 2
          TabVisible = False
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Changer de propri'#233'taire sur la m'#234'me exploitation'
            TabOrder = 0
          end
          object grLPARSource: TDBControlGrid
            Left = 0
            Top = 41
            Width = 523
            Height = 144
            Cursor = crHandPoint
            Align = alTop
            DataSource = SourcePAR
            DefaultDrawing = False
            DrawingStyle = gdsGradient
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit, dgMultiSelect, dgTitleClick, dgTitleHotTrack]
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
                FieldName = 'IdentObjEx'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdentObjPar'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdObj'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdRecord'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdOrdre'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'CleDate'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Annee'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Nom'
                Width = 69
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'IdTopologie'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Cadastre'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Description'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Commune'
                Visible = True
              end
              item
                Expanded = False
                FieldName = 'Surface'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdOrientation'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdPente'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'ProfondeurSol'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'ProfondeurArable'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Latitude'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Longitude'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'CodeInsee'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Altitude'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'Zoom'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'ReserveUtile'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdStationPluvio'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdStationEtp'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdAuteur'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdObjLocInfo'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdTypeAcces'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdTypedeSol'
                Visible = False
              end
              item
                Expanded = False
                FieldName = 'IdUsage'
                Visible = False
              end>
          end
          object BoxParcelleTarget: TComboBox
            Left = 3
            Top = 215
            Width = 255
            Height = 21
            Align = alCustom
            TabOrder = 2
            Text = 'Parcelle cible'
            OnChange = BoxParcelleTargetChange
          end
          object Panel8: TPanel
            Left = 0
            Top = 185
            Width = 523
            Height = 24
            Align = alTop
            TabOrder = 3
          end
          object EdtParcelleName: TEdit
            Left = 264
            Top = 215
            Width = 243
            Height = 21
            TabOrder = 4
          end
        end
        object TSDeplacementInfoInter: TTabSheet
          Caption = 'TSDeplacementInfoInter'
          ImageIndex = 3
          TabVisible = False
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 523
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            Caption = 'Changer de propri'#233'taire sur une autre exploitation'
            TabOrder = 0
          end
          object Panel6: TPanel
            Left = 0
            Top = 41
            Width = 523
            Height = 141
            Align = alTop
            Caption = 'Panel6'
            TabOrder = 1
            object Label1: TLabel
              Left = 1
              Top = 1
              Width = 521
              Height = 13
              Align = alTop
              Alignment = taCenter
              Caption = 'Situation de d'#233'part'
              Layout = tlCenter
              ExplicitWidth = 89
            end
            object JvNetscapeSplitter1: TJvNetscapeSplitter
              Left = 241
              Top = 38
              Width = 7
              Height = 102
              Align = alLeft
              Maximized = False
              Minimized = False
              ButtonCursor = crDefault
              ExplicitTop = 14
              ExplicitHeight = 113
            end
            object grLOCSource: TDBControlGridVert
              Left = 248
              Top = 38
              Width = 274
              Height = 102
              Align = alClient
              ColumnProportion = 50
              DataSource = SLOC
              DefaultDrawing = False
              Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 0
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              AutoCreateControls = True
              UseHistoryCombobox = True
              ColorReadOnly = clWindow
              Columns = <
                item
                  Expanded = False
                  FieldName = 'IdInformation'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdProprietaire'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Description'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdProprietaire'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'DateCreation'
                  Visible = True
                  ScrollBars = ssVertical
                end>
            end
            object grEXPSource: TDBControlGridVert
              Left = 1
              Top = 38
              Width = 240
              Height = 102
              Align = alLeft
              ColumnProportion = 50
              DataSource = SEXP
              DefaultDrawing = False
              Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = clWindowText
              TitleFont.Height = -11
              TitleFont.Name = 'MS Sans Serif'
              TitleFont.Style = []
              AutoCreateControls = True
              UseHistoryCombobox = True
              ColorReadOnly = clWindow
              Columns = <
                item
                  Expanded = False
                  FieldName = 'IdentObj'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Usine'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdAdresse'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'Experimentateur'
                  Visible = True
                  ScrollBars = ssVertical
                end
                item
                  Expanded = False
                  FieldName = 'IdUsage'
                  Visible = True
                  ScrollBars = ssVertical
                end>
            end
            object Panel10: TPanel
              Left = 1
              Top = 14
              Width = 521
              Height = 24
              Align = alTop
              TabOrder = 2
              object Label3: TLabel
                Left = 87
                Top = 5
                Width = 78
                Height = 13
                Alignment = taCenter
                Caption = 'EXPLOITATION'
              end
              object Label4: TLabel
                Left = 341
                Top = 6
                Width = 75
                Height = 13
                Alignment = taCenter
                Caption = 'INFORMATION'
              end
            end
          end
          object Panel7: TPanel
            Left = 0
            Top = 182
            Width = 523
            Height = 140
            Align = alClient
            TabOrder = 2
            object Label2: TLabel
              Left = 1
              Top = 1
              Width = 521
              Height = 13
              Align = alTop
              Alignment = taCenter
              Caption = 'Transfert vers'
              Layout = tlCenter
              ExplicitWidth = 65
            end
            object dbl: TDBLookup
              Left = 88
              Top = 258
              Width = 217
              Height = 21
              ReadOnly = True
              TabOrder = 0
              DataSource = ASource
            end
            object Panel9: TPanel
              Left = 1
              Top = 14
              Width = 521
              Height = 328
              Align = alTop
              Caption = 'Panel9'
              TabOrder = 1
              object Label5: TLabel
                Left = 47
                Top = 6
                Width = 78
                Height = 13
                Alignment = taCenter
                Caption = 'EXPLOITATION'
              end
              object Label6: TLabel
                Left = 47
                Top = 52
                Width = 55
                Height = 13
                Alignment = taCenter
                Caption = 'PARCELLE'
              end
              object EdtChercheExp: THistoryComboBox
                Left = 5
                Top = 25
                Width = 164
                Height = 21
                Hint = 
                  'Taper le nom de l'#39'exploitation puis touche Entr'#233'e pour faire une' +
                  ' recherche dans la base des exploitations'
                Color = clWindow
                AutoFocus = False
                ButtonWidth = 19
                Flat = False
                FlatLineColor = clBlack
                FlatParentColor = True
                Etched = False
                FocusBorder = False
                Ctl3D = True
                DropWidth = 0
                Enabled = True
                LabelPosition = lpLeftTop
                LabelMargin = 4
                LabelTransparent = False
                LabelAlwaysEnabled = False
                LabelFont.Charset = DEFAULT_CHARSET
                LabelFont.Color = clWindowText
                LabelFont.Height = -11
                LabelFont.Name = 'Tahoma'
                LabelFont.Style = []
                ParentCtl3D = False
                ParentShowHint = False
                ShowHint = True
                TabOrder = 0
                OnKeyPress = EdtChercheExpKeyPress
                AutoHistory = False
                AutoHistoryLimit = 0
                AutoHistoryDirection = ahdFirst
                AutoSynchronize = False
                ReturnIsTab = False
                FileLookup = False
                Persist.Enable = False
                Persist.Storage = stInifile
                Persist.Key = 'history.ini'
                Persist.Count = 0
                Persist.MaxCount = False
                MatchCase = False
                ModifiedColor = clHighlight
                ShowModified = False
                ItemIndex = -1
              end
              object grEXP: TDBControlGrid
                Left = 175
                Top = 6
                Width = 346
                Height = 107
                Cursor = crHandPoint
                Align = alCustom
                DataSource = ASource2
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
                OnMouseUp = grEXPMouseUp
                ClearSelection = False
                MultiSelect = True
                SelectColumnsDialogStrings.Caption = 'Select columns'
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
                    Visible = True
                  end
                  item
                    Expanded = False
                    FieldName = 'experimentateur'
                    Visible = True
                  end>
              end
            end
            object BoxParcelleTarget2: TComboBox
              Left = 6
              Top = 90
              Width = 164
              Height = 21
              Align = alCustom
              TabOrder = 2
              Text = 'Parcelle cible'
              OnChange = BoxParcelleTarget2Change
            end
            object EdtParcelleName2: TEdit
              Left = 6
              Top = 117
              Width = 164
              Height = 21
              TabOrder = 3
              Text = 'Nom de la parcelle'
            end
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = grInfo
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = GrInfoLocalisation
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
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
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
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
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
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
        Control = grLPARSource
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
        Control = grEXP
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
        Control = grLOCSource
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grEXPSource
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 552
    Top = 78
  end
  object SLOC: TDataSource
    DataSet = SetLocTmp
    Left = 64
    Top = 176
  end
  object TmpLOC: TCtnHecloc50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetLocTmp
    ReadWrite = True
    _01_IdInformation = 0
    _02_IdObjLoc = 0
    _03_IdRecord = 0
    _06_IdProprietaire = 0
    _08_IdLocalisation = 0
    _10_Internet = False
    _11_IdAuteur = 0
    _12_IdObjLigne = 0
    _13_IdObjColonne = 0
    _14_IdObjBloc = 0
    _15_IdObjFacteur = 0
    _16_IdObjNiveau = 0
    _17_IdObjPlacette = 0
    _18_IdObjIndividu = 0
    _19_IdObjOrgane = 0
    _32_IdTypeAcces = 0
    _45_Valide = False
    PrepareDictionary = True
    Left = 64
    Top = 80
  end
  object SetLocTmp: TCtnDataSet
    CtnObject = TmpLOC
    Active = True
    Left = 64
    Top = 128
  end
  object LLocTmp: TCtnObjectList
    ReadWrite = True
    EnabledAddInsert = False
    Sorted = False
    RenumIdObject = False
    RenumIncIdObject = 100
    Left = 64
    Top = 32
  end
  object ASource: TDataSource
    DataSet = BPAR
    Left = 48
    Top = 232
  end
  object BPAR: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecpar50')
    Left = 8
    Top = 232
  end
  object PAR: TCtnHECPAR50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = DatasetPAR
    ReadWrite = True
    _02_IdObj = 0
    _03_IdRecord = 0
    _04_IdOrdre = 0
    _08_IdTopologie = 0
    _13_IdOrientation = 0
    _14_IdPente = 0
    _15_ProfondeurSol = 0
    _16_ProfondeurArable = 0
    _24_Zoom = 0
    _28_ReserveUtile = 0
    _29_IdStationPluvio = 0
    _30_IdStationEtp = 0
    _32_IdAuteur = 0
    _35_IdObjLocInfo = 0
    _38_IdTypeAcces = 0
    _40_IdTypedeSol = 0
    _46_IdUsage = 0
    PrepareDictionary = True
    Left = 120
    Top = 8
  end
  object DatasetPAR: TCtnDataSet
    CtnObject = PAR
    Active = True
    Left = 152
    Top = 8
  end
  object SourcePAR: TDataSource
    DataSet = DatasetPAR
    Left = 184
    Top = 8
  end
  object BEXP: TpFIBDataSet
    SelectSQL.Strings = (
      'select * from hecexp50')
    Left = 8
    Top = 288
  end
  object ASource2: TDataSource
    DataSet = BEXP
    Left = 48
    Top = 288
  end
  object TmpEXP: TCtnHECEXP50
    CreateDataset = True
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = SetEXPTemp
    ReadWrite = True
    _01_IdRecord = 0
    _03_IdAdresse = 0
    _04_IdPaiement = 0
    _06_IdUsage = 0
    _10_IdAuteur = 0
    _12_IdTypeAcces = 0
    PrepareDictionary = True
    Left = 8
    Top = 80
  end
  object SetEXPTemp: TCtnDataSet
    CtnObject = TmpEXP
    Active = True
    Left = 8
    Top = 128
  end
  object SEXP: TDataSource
    DataSet = SetEXPTemp
    Left = 8
    Top = 176
  end
end
