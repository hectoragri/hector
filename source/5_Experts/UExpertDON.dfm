inherited ExpertDon: TExpertDon
  Left = 392
  Top = 286
  Caption = 'Cr'#233'er des DONNEES'
  ClientHeight = 548
  ClientWidth = 925
  OldCreateOrder = True
  ExplicitWidth = 931
  ExplicitHeight = 577
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    Width = 925
    Height = 548
    ExplicitWidth = 925
    ExplicitHeight = 548
    inherited Wizard1: TWizard
      Height = 548
      ExplicitHeight = 548
    end
    inherited Panel1: TPanel
      Width = 825
      Height = 548
      ExplicitWidth = 825
      ExplicitHeight = 548
      inherited PC: TPageControl
        Width = 825
        Height = 515
        ExplicitWidth = 825
        ExplicitHeight = 515
        inherited TSParametres: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 817
          ExplicitHeight = 505
          inherited Haut0: TPanel
            Width = 817
            ExplicitWidth = 817
            object Label2: TLabel
              Left = 144
              Top = 12
              Width = 177
              Height = 13
              Caption = 'Cr'#233'er des donn'#233'es '#224' partir de :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object Panel2: TPanel
            Left = 0
            Top = 41
            Width = 817
            Height = 464
            Align = alClient
            BevelOuter = bvNone
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            TabOrder = 1
            object chkChoixVariables: TCtnCheckListBox
              Left = 0
              Top = 0
              Width = 817
              Height = 464
              OnClickCheck = chkChoixVariablesClickCheck
              Align = alClient
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -13
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              Items.Strings = (
                'Choix dans la liste des donn'#233'es '
                'Mesure espacements entre plantes'
                'Qualit'#233' de la lev'#233'e'
                'Mesures Becam'
                'Mesures photos Previbet'
                'Calcul int'#233'grale Previbet'
                'Notations maladies foliaires (Fr'#233'quence et Gravit'#233')'
                'Notations maladies foliaires (Gravit'#233')'
                'Calcul Audpc maladies foliaires'
                'Qualit'#233' de la r'#233'colte : contr'#244'le de casse'
                'Qualit'#233' de la r'#233'colte : contr'#244'le de d'#233'colletage'
                'Qualit'#233' de la r'#233'colte : calibrage'
                'R'#233'sultat r'#233'ception station'
                'R'#233'sultat analyses barquettes'
                'Notation fourchage racines'
                'R'#233'sultat analyse n'#233'matode'
                'Variable calcul'#233'e'
                'Observations conservation'
                'Coordonn'#233'es parcellaires GPS'
                'Mesures drone'
                'Calcul int'#233'grale Drone'
                'Mesures mati'#232're s'#233'che barquette')
              ParentFont = False
              TabOrder = 0
            end
          end
        end
        object TabSheet2: TTabSheet
          Caption = 'TabSheet2'
          ImageIndex = 1
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel4: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 37
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label5: TLabel
              Left = 2
              Top = 2
              Width = 154
              Height = 13
              Align = alLeft
              Caption = ' Choix du type de donn'#233'e :'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
              Layout = tlCenter
            end
            object LabelChoixDonnee: TLabel
              Left = 180
              Top = 12
              Width = 71
              Height = 13
              Caption = 'Aucun choix'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
            end
          end
          object TV2: TCtnTreeView
            Left = 0
            Top = 37
            Width = 817
            Height = 468
            Align = alClient
            Color = clWhite
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clBlack
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = []
            Indent = 15
            ParentFont = False
            ReadOnly = True
            TabOrder = 1
            OnClick = TV2Click
            ItemFontColor = clRed
            ItemFontStyle = fsBold
            MarkColor = 8454143
          end
        end
        object TabSheet3: TTabSheet
          Caption = 'Infosdonn'#233'esr'#233'colte'
          ImageIndex = 2
          TabVisible = False
          object Panel7: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label1: TLabel
              Left = 12
              Top = 12
              Width = 122
              Height = 13
              Caption = 'Informations donn'#233'es'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
          end
          object DBControlGridVert1: TDBControlGridVert
            Left = 0
            Top = 41
            Width = 817
            Height = 464
            Align = alClient
            BorderStyle = bsNone
            Color = clWhite
            ColumnProportion = 50
            DataSource = STYP
            DefaultDrawing = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            Options = [dgEditing, dgTitles, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
            ParentFont = False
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
        end
        object TabSheet4: TTabSheet
          Caption = 'ChoixNiveauxFacteurs'
          ImageIndex = 3
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel6: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label4: TLabel
              Left = 12
              Top = 12
              Width = 172
              Height = 13
              Caption = 'Choix des niveaux de facteurs'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
          end
          object tc: TTabControl
            Left = 0
            Top = 41
            Width = 817
            Height = 464
            Align = alClient
            Style = tsFlatButtons
            TabOrder = 1
            Tabs.Strings = (
              'FACTEUR_1')
            TabIndex = 0
            OnChange = tcChange
            object ListViewChoixNiveauxFacteurs: TCtnListView
              Left = 4
              Top = 27
              Width = 809
              Height = 433
              Columns = <
                item
                  Caption = 'Choix'
                end
                item
                  Caption = 'No'
                end
                item
                  Caption = 'Nom de Niveau'
                  Width = 400
                end
                item
                  Caption = 'Code'
                end
                item
                  Caption = 'T'#233'moin'
                end
                item
                  Caption = 'Type'
                end
                item
                  Caption = 'Regroupe'
                end>
              ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect, lvxInfoTip]
              NoColumnResize = False
              ColumnsFormat = <>
              Align = alClient
              BorderStyle = bsNone
              Color = clBtnFace
              ReadOnly = True
              Items.ItemData = {}
              OnExit = ListViewChoixNiveauxFacteursExit
              TabOrder = 0
              ViewStyle = vsReport
              OnKeyPress = ListViewChoixNiveauxFacteursKeyPress
              OnChangeCheck = ListViewChoixNiveauxFacteursChangeCheck
            end
          end
        end
        object TabSheet5: TTabSheet
          Caption = 'chxRepetitions'
          ImageIndex = 4
          TabVisible = False
          object Panel5: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label3: TLabel
              Left = 12
              Top = 12
              Width = 119
              Height = 13
              Caption = 'Choix des r'#233'p'#233'titions'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
          end
          object chkRep: TCtnListView
            Left = 0
            Top = 41
            Width = 817
            Height = 464
            Columns = <
              item
                Caption = 'Choix'
              end
              item
                Caption = 'R'#233'p'#233'tition'
                Width = 300
              end>
            ExtendedStyles = [lvxSubItemImages, lvxCheckboxes, lvxFullRowSelect, lvxInfoTip]
            NoColumnResize = False
            ColumnsFormat = <>
            Align = alClient
            BorderStyle = bsNone
            Color = clBtnFace
            ReadOnly = True
            Items.ItemData = {}
            OnExit = chkRepExit
            TabOrder = 1
            ViewStyle = vsReport
            OnChangeCheck = chkRepChangeCheck
          end
        end
        object TabSheet6: TTabSheet
          Caption = 'TabSheet6'
          ImageIndex = 5
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Panel8: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label6: TLabel
              Left = 12
              Top = 12
              Width = 160
              Height = 13
              Caption = 'Choix des donn'#233'es Utilis'#233'es'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
          end
          object ListeSource: TDragDropListBox
            Left = 0
            Top = 41
            Width = 254
            Height = 464
            DragDropDelete = True
            DragDropEnabled = True
            DragDropInsert = True
            Align = alLeft
            ItemHeight = 13
            TabOrder = 1
          end
          object DonneesUtilisees: TDragDropListBox
            Left = 258
            Top = 41
            Width = 559
            Height = 464
            DragDropDelete = True
            DragDropEnabled = True
            DragDropInsert = True
            Align = alClient
            ItemHeight = 13
            TabOrder = 2
          end
          object JPSplitter1: TJPSplitter
            Left = 254
            Top = 41
            Width = 4
            Height = 464
            Cursor = crHSplit
            Orientation = soVertical
            LeftTopControl = ListeSource
            RightBottomControl = DonneesUtilisees
            LeftTopMargin = 20
            RightBottomMargin = 20
            BevelOuter = bvNone
          end
        end
        object TabSheet7: TTabSheet
          Caption = 'TabSheet7'
          ImageIndex = 6
          TabVisible = False
          ExplicitLeft = 0
          ExplicitTop = 0
          ExplicitWidth = 0
          ExplicitHeight = 0
          object Label8: TLabel
            Left = 384
            Top = 184
            Width = 45
            Height = 13
            Caption = 'R'#233'sultat :'
          end
          object Label9: TLabel
            Left = 384
            Top = 208
            Width = 3
            Height = 13
          end
          object Label10: TLabel
            Left = 8
            Top = 160
            Width = 83
            Height = 13
            Caption = 'Formule de calcul'
          end
          object Panel9: TPanel
            Left = 0
            Top = 0
            Width = 817
            Height = 41
            Align = alTop
            BevelInner = bvRaised
            BevelOuter = bvLowered
            TabOrder = 0
            object Label7: TLabel
              Left = 12
              Top = 12
              Width = 169
              Height = 13
              Caption = 'Choix Description des Calculs'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clWindowText
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold, fsUnderline]
              ParentFont = False
            end
            object TypeCalcul: TDicComboBox
              Left = 224
              Top = 8
              Width = 249
              Height = 21
              Complete = True
              MinLengthComplete = 0
              TypeLibelle = tlLibelle
              UseSoap = False
              Dictionary = diDicVide
              ColorFiltered = clYellow
              MaxLength = 40
              TabOrder = 0
              Text = 'TypeCalcul'
            end
          end
          object VariablesDispo: TListBox
            Left = 8
            Top = 56
            Width = 297
            Height = 97
            ItemHeight = 13
            TabOrder = 1
          end
          object VariablesPredefinie: TListBox
            Left = 320
            Top = 56
            Width = 185
            Height = 97
            ItemHeight = 13
            TabOrder = 2
          end
          object Button1: TButton
            Left = 384
            Top = 240
            Width = 113
            Height = 25
            Caption = 'Tester la formule'
            TabOrder = 3
            OnClick = Button1Click
          end
          object EditFormule: TMemo
            Left = 8
            Top = 176
            Width = 361
            Height = 89
            TabOrder = 4
          end
        end
      end
      inherited Bas: TPanel
        Top = 515
        Width = 825
        ExplicitTop = 515
        ExplicitWidth = 825
        inherited ToolBar1: TToolBar
          Left = 520
          ExplicitLeft = 520
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Panels = <
      item
        Control = DonneesUtilisees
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
      end
      item
        Control = chkRep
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
      end
      item
        Control = TV2
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = False
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = True
      end>
    Left = 520
    Top = 102
  end
  object setTYP: TCtnDataSet
    CtnObject = TYP
    Active = True
    Left = 636
    Top = 160
    object setTYPDateRealisation: TDateField
      DisplayLabel = 'Date r'#233'alisation'
      FieldName = 'DateRealisation'
      DisplayFormat = 'dd/mm/yyyy'
    end
    object setTYPLgParc: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Longueur parcelles en m'
      FieldName = 'LgParc'
      Precision = 9
    end
    object setTYPNbRg: TWordField
      Alignment = taLeftJustify
      DisplayLabel = 'Nombre de rangs par parcelle'
      FieldName = 'NbRg'
    end
    object setTYPEcartRg: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Ecartement des rangs en cm'
      FieldName = 'EcartRg'
      Precision = 9
    end
    object setTYPEspSem: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Espacement semis (graine '#224' graine) en cm'
      FieldName = 'EspSem'
      Precision = 9
    end
    object setTYPDonManq: TBooleanField
      DisplayLabel = 'Calcul les donn'#233'es manquantes'
      FieldName = 'DonManq'
      DisplayValues = 'Oui;Non'
    end
    object setTYPValDM: TFloatField
      Alignment = taLeftJustify
      DisplayLabel = 'Valeur des donn'#233'es manquantes'
      FieldName = 'ValDM'
      Precision = 9
    end
    object setTYPNom: TStringField
      DisplayLabel = 'Libell'#233' de la mesure/observation'
      FieldName = 'Nom'
      Size = 60
    end
    object setTYPEntete_Ligne1: TStringField
      DisplayLabel = 'Titre des colonnes pour rapport'
      FieldName = 'Entete_Ligne1'
      Size = 13
    end
    object setTYPEntete_Ligne2: TStringField
      DisplayLabel = 'Titre des colonnes pour rapport'
      FieldName = 'Entete_Ligne2'
      Size = 13
    end
    object setTYPEntete_Ligne3: TStringField
      DisplayLabel = 'Titre des colonnes pour rapport'
      FieldName = 'Entete_Ligne3'
      Size = 13
    end
    object setTYPEntete_Ligne4: TStringField
      DisplayLabel = 'Titre des colonnes pour rapport'
      FieldName = 'Entete_Ligne4'
      Size = 13
    end
    object setTYPUnite: TStringField
      DisplayLabel = 'Unit'#233' d'#39#233'dition analyse/rapport'
      FieldName = 'Unite'
      Size = 13
    end
    object setTYPIdUniteSaisie: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Unit'#233' saisie'
      FieldName = 'IdUniteSaisie'
    end
    object setTYPIdUniteCalcul: TIntegerField
      Alignment = taLeftJustify
      DisplayLabel = 'Unit'#233' pour calcul'
      FieldName = 'IdUniteCalcul'
    end
  end
  object STYP: TDataSource
    DataSet = setTYP
    Left = 688
    Top = 128
  end
  object TYP: TCustCtnHECTYP50
    CreateDataset = False
    MergeToMaster = False
    Modified = True
    LinkFieldbyName = True
    UseSoapAccess = False
    CtnDataSet = setTYP
    ReadWrite = True
    _01_IdRecord = 0
    _02_IdTypeDonnee = 109770000
    _03_CleFichier = 0
    _04_LectureSeule = False
    _06_Validation = False
    _07_IdIDENTVALIDATION = 0
    _18_IdUniteSaisie = 0
    _19_IdUniteCalcul = 0
    _21_NbRg = 0
    _24_Calcul = False
    _25_NotGenere = False
    _26_DecSaisie = 0
    _27_Decimale = 0
    _28_OrdreTri = False
    _29_Stat = False
    _36_IdTypeAnalyse = 1097423791
    _40_DonManq = False
    _42_Actif = False
    _43_Somme = False
    _44_Addition = False
    _46_Transf = False
    _47_TypeTransf = 0
    _60_IndicCree = False
    _70_IdTypeMesure = 0
    _80_IdTypeCalculMesure = 0
    _100_IdAuteur = 0
    _110_Internet = False
    _120_IdVersion = 0
    _150_IdTypeAcces = 0
    _160_FormuleCalculeTransformation = False
    _170_NbDonneeManquante = 0
    _180_MinRepetition = 0
    _190_UtiliseFormuleTemoin = False
    _200_IdInformation_stade = 0
    Left = 632
    Top = 95
  end
  object Formules: TJvMultiStringHolder
    MultipleStrings = <
      item
        Name = 'qualite_levee'
        Strings.Strings = (
          '//pascalscript'
          'var'
          '  station : integer;'
          '  base : integer;'
          ''
          'begin'
          '  base:= 0;'
          '  station := stationpluvio;'
          '  '
          'result := logisarea('
          '0,400,'
          '[0,0,'
          '%var%'
          ']'
          ')*100'
          '/(400*(bva*ava*100)/cva);'
          ''
          'end;')
      end
      item
        Name = 'date_levee'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          ''
          'begin'
          '  base:=0;'
          '  station := stationpluvio;'
          ' '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ''
          ']);'
          ''
          'result := jjdj (station,jjsemis+1,base,'
          'logisx('
          'popfin*0.8,'
          '[0,0,'
          '%var%'
          '])'
          ')-jjsemis-1;'
          ''
          'end;')
      end
      item
        Name = 'Date_de_la_levee_dj_base_0'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          ''
          'begin'
          '  base:=0;  '
          '  station:= stationpluvio;'
          ''
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ']);'
          ''
          'result := logisx('
          'popfin*0.8,'
          '[0,0,'
          '%var%'
          ']);'
          ''
          ''
          'end;')
      end
      item
        Name = 'Duree_de_la_levee_dj_base_0_90_10'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  v10 : double;'
          '  v90 : double;'
          '  '
          'begin'
          '  base:=0;'
          '  station:= stationpluvio;'
          '  '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ']);'
          ''
          'v10:= logisx('
          'popfin*0.1,'
          '[0,0,'
          '%var%'
          ']);'
          ''
          'v90:= logisx('
          'popfin*0.9,'
          '[0,0,'
          '%var%'
          ']);'
          ''
          'result := v90-v10;'
          ''
          ''
          'end;')
      end
      item
        Name = 'Date_de_la_levee_dj_base_3_80'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=3;  '
          '  station:= stationpluvio;'
          '  '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ']);'
          ''
          'result := logisx('
          'popfin*0.8,'
          '[0,0,'
          '%var%'
          ']);'
          ''
          ' '
          'end;')
      end
      item
        Name = 'Date_de_la_levee_dj_base_3_50'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=3;  '
          '  station:= stationpluvio;'
          ' '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ']);'
          ''
          'result := logisx('
          'popfin*0.5,'
          '[0,0,'
          '%var%'
          ']);'
          ''
          ' '
          'end;')
      end
      item
        Name = 'Date_de_la_levee_dj_base_3_95'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=3;'
          '  station:= stationpluvio;'
          ' '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%'
          ']);'
          ''
          'result := logisx('
          'popfin*0.95,'
          '[0,0,'
          '%var%'
          ']);'
          ' '
          'end;')
      end
      item
        Name = 'Date_de_la_levee_dj_base_3_50_theorique'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=3;'
          '  station:= stationpluvio;'
          ' '
          '  popfin:= gva;'
          ' '
          'result := logisx('
          'popfin*0.5,'
          '[0,0,'
          '%var%'
          ']);'
          ' '
          ''
          'end;')
      end
      item
        Name = 'photo_previbet'
        Strings.Strings = (
          '//pascalscript'
          'var'
          '  station : integer;'
          '  base : integer;'
          '  fin : double;'
          ' maxi : double;'
          ''
          'begin'
          '  base:= 0;'
          '  station := stationpluvio;'
          '  fin:=dj(station,jjsemis+1,%jjv%,base);'
          ''
          'maxi:=logisparam('#39'B'#39','
          '[0,0,'
          '150,0,'
          '%var%]'
          ');'
          ''
          'if maxi<=80 then'
          'result := logisarea('
          '0,fin,'
          '[0,0,'
          '150,0,'
          '%var%,'
          '1200,85]'
          ')'
          'else'
          'result := logisarea('
          '0,fin,'
          '[0,0,'
          '150,0,'
          '%var%]'
          ');'
          ''
          'end;')
      end
      item
        Name = 'AudpcMaladieFoliaire'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  debut : double;'
          '  fin : double;'
          ''
          'begin'
          
            '//  station:=stationmeteo(codepostal,'#39'TEMP'#39'); //station la plus ' +
            'proche du code postal de l'#39'essai'
          
            '  station := stationpluvio; //station pluvio associ'#233' '#224' la parcel' +
            'le de l'#39'essai'
          '  base:= 3;'
          '  debut:=dj(station,jjsemis+1,jjva,base);'
          '  fin:=dj(station,jjsemis+1,%jjv%,base);'
          ''
          'result := 100*audpcmax('
          'debut,fin,'
          '['
          '%var%]'
          ')/'
          '((fin-debut)*10);'
          ';'
          ''
          'end;')
      end
      item
        Name = 'IndiceMaladieFoliaire'
        Strings.Strings = (
          '//Pascalscript'
          'Var'
          '  moyenne : double;'
          '  etr : double;'
          ''
          'Begin'
          '  moyenne:=moyva; //moyenne des Audpc max'
          '  etr:=etrva;  //'#233'cart-type r'#233'siduel des Audpc max'
          ''
          '  if (etr=0) then etr:=1;'
          '  if (moyenne=0) then moyenne:=0;'
          ''
          '  result := (va-moyenne)/etr;'
          'End;')
      end
      item
        Name = 'Vitesse_couverture_base_0_50'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=0;  '
          '  station:= stationpluvio;'
          '  '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%]);'
          ''
          'result := logisx('
          'popfin*0.5,'
          '[0,0,'
          '%var%]);'
          ''
          ' '
          'end;')
      end
      item
        Name = 'Vitesse_couverture_base_0_80'
        Strings.Strings = (
          '//pascalscript'
          'var '
          '  station : integer;'
          '  base : integer;'
          '  popfin : double;'
          '  '
          'begin'
          '  base:=0;  '
          '  station:= stationpluvio;'
          '  '
          '  popfin:= logisparam('#39'B'#39','
          '[0,0,'
          '%var%]);'
          ''
          'result := logisx('
          'popfin*0.5,'
          '[0,0,'
          '%var%]);'
          ''
          ' '
          'end;')
      end>
    Left = 496
    Top = 232
  end
end
