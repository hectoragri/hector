object FrameRapport: TFrameRapport
  Left = 0
  Top = 0
  Width = 670
  Height = 329
  TabOrder = 0
  object Bord: TPanel
    Left = 0
    Top = 0
    Width = 670
    Height = 26
    Align = alTop
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitLeft = -380
    ExplicitWidth = 700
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
      end
      object btnSaveAs: TToolButton
        Left = 27
        Top = 0
        Hint = 'Enregistrent les fichiers dans l'#39'emplacement choisi'
        Caption = 'btnSaveAs'
        ImageIndex = 16
        ParentShowHint = False
        ShowHint = True
      end
      object btnDeleteFichier: TToolButton
        Left = 54
        Top = 0
        Hint = 'Supprimer des fichiers'
        Caption = 'btnDeleteFichier'
        ImageIndex = 44
        ParentShowHint = False
        ShowHint = True
      end
    end
  end
  object PC: TPageControlEx
    Left = 0
    Top = 26
    Width = 670
    Height = 303
    ActivePage = TSDescription
    Align = alClient
    TabHeight = 0
    TabOrder = 1
    OnChange = PCChange
    ExplicitTop = -3
    ExplicitWidth = 404
    ExplicitHeight = 332
    object TSDescription: TTabSheet
      Caption = 'Description '
      ExplicitWidth = 404
      ExplicitHeight = 312
      object GRRapport: TDBControlGridVert
        Left = 0
        Top = 0
        Width = 670
        Height = 283
        Align = alClient
        BorderStyle = bsNone
        ColumnProportion = 50
        DataSource = MAD.sRapEssai
        DefaultDrawing = False
        Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
        TabOrder = 0
        TitleFont.Charset = DEFAULT_CHARSET
        TitleFont.Color = clWindowText
        TitleFont.Height = -11
        TitleFont.Name = 'Tahoma'
        TitleFont.Style = []
        AutoCreateControls = True
        UseHistoryCombobox = True
        ColorReadOnly = clWindow
      end
    end
    object TSRapport: TTabSheet
      Caption = 'Rapport'
      ImageIndex = 1
    end
  end
end
