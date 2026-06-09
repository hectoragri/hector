inherited ExpertFiltre: TExpertFiltre
  Caption = 'Cr'#233'er un nouveau filtre'
  ExplicitWidth = 637
  ExplicitHeight = 393
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Wizard1: TWizard
      Caption = 'CREATION DE FILTRE PROTOCOLE'
    end
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TabSheet1: TTabSheet
          ExplicitLeft = 4
          ExplicitTop = 6
          ExplicitWidth = 523
          ExplicitHeight = 322
          object btnTesterValidite: TSpeedButton [0]
            Left = 88
            Top = 240
            Width = 59
            Height = 30
            Hint = 'Tester la validit'#233' du filtre'
            Caption = 'Tester'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            OnClick = btnTesterValiditeClick
          end
          object Label2: TLabel [1]
            Left = 3
            Top = 258
            Width = 44
            Height = 13
            Caption = 'Crit'#232'res'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object Label1: TLabel [2]
            Left = 152
            Top = 237
            Width = 55
            Height = 13
            Caption = 'Nom filtre'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            ParentFont = False
          end
          object btnAide: TSpeedButton [3]
            Left = 56
            Top = 240
            Width = 28
            Height = 30
            Hint = 'Aide'
            Caption = '?'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = clWindowText
            Font.Height = -11
            Font.Name = 'MS Sans Serif'
            Font.Style = [fsBold]
            NumGlyphs = 2
            ParentFont = False
            ParentShowHint = False
            ShowHint = True
            OnClick = btnAideClick
          end
          inherited Haut0: TPanel
            Height = 22
            Caption = 
              'Cr'#233'ation de filtres de recherche automatique dans la table des E' +
              'ssais'
            Font.Style = [fsBold]
            ParentFont = False
            ExplicitHeight = 22
          end
          object mclauseWhere: TMemo
            Left = 0
            Top = 272
            Width = 523
            Height = 50
            Align = alBottom
            TabOrder = 1
          end
          object ChoixUtilisateurs: TDoubleListBox
            Left = 0
            Top = 22
            Width = 523
            Height = 214
            Align = alTop
            Caption = 
              'Utilisateurs  disponibles                                       ' +
              '                 Utilisateurs concern'#233's par le nouveau filtre'
            TabOrder = 2
            ButtonWidth = 22
            ListColor = clWindow
            VisibleButtons = [vbRight, vbLeft, vbRightAll, vbLeftAll]
            MoveOptions = [moDblClick, moDragDrop, moWithButton]
            BorderStyle = bsNone
            ListBorderStyle = bsSingle
            OnRightChange = ChoixUtilisateursRightChange
            DeleteFromLeft = True
            DeleteFromRight = True
          end
          object eNomFiltre: TEdit
            Left = 152
            Top = 250
            Width = 368
            Height = 21
            TabOrder = 3
            OnChange = eNomFiltreChange
          end
        end
      end
      inherited Bas: TPanel
        inherited ToolBar1: TToolBar
          inherited btn_forrige: TSpeedButton
            Visible = False
          end
          inherited btn_neste: TSpeedButton
            Visible = False
          end
        end
      end
    end
  end
  inherited IniManager: TIniManager
    Left = 32
    Top = 238
  end
  object fbUtilisateur: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT UTILISATEUR, IDUTILISATEUR'
      ' FROM '
      'HECUTI50'
      'WHERE APPLI='#39'HECTOR'#39
      ' ORDER BY UTILISATEUR')
    Left = 32
    Top = 24
  end
  object sUtilisateur: TDataSource
    DataSet = fbUtilisateur
    Left = 32
    Top = 72
  end
  object fbTesteur: TpFIBDataSet
    SelectSQL.Strings = (
      'SELECT IDENTOBJ FROM HECBIB50')
    Left = 32
    Top = 128
  end
  object CtnHecFiltre1: TCtnHecFiltre
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = True
    UseSoapAccess = False
    ReadWrite = True
    _01_IdUtilisateur = 0
    _02_IdFiltre = 0
    _03_IdObj = 0
    _04_IdRecord = 0
    PrepareDictionary = True
    Left = 24
    Top = 192
  end
end
