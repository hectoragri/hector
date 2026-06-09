inherited detProprietes: TdetProprietes
  Caption = 'detProprietes'
  ClientHeight = 381
  ClientWidth = 663
  OnCreate = FormCreate
  ExplicitWidth = 679
  ExplicitHeight = 420
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 663
    ExplicitWidth = 663
    inherited Wizard1: TWizard
      Width = 474
      ExplicitWidth = 474
    end
  end
  object PanelProprietes: TPanel [1]
    Left = 0
    Top = 26
    Width = 663
    Height = 355
    Align = alClient
    BevelOuter = bvNone
    ParentBackground = False
    TabOrder = 1
    object Label1: TLabel
      Left = 27
      Top = 23
      Width = 113
      Height = 20
      Caption = 'Couleur des grilles'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'Arial Narrow'
      Font.Style = []
      ParentFont = False
      Transparent = True
      Layout = tlCenter
    end
    object edtcolorGrid: TJvOfficeColorButton
      Left = 189
      Top = 21
      Width = 276
      Height = 22
      TabOrder = 0
      SelectedColor = clDefault
      HotTrackFont.Charset = DEFAULT_CHARSET
      HotTrackFont.Color = clWindowText
      HotTrackFont.Height = -11
      HotTrackFont.Name = 'Tahoma'
      HotTrackFont.Style = []
      Properties.NoneColorCaption = 'No Color'
      Properties.DefaultColorCaption = 'Automatic'
      Properties.CustomColorCaption = 'Other Colors...'
      Properties.NoneColorHint = 'No Color'
      Properties.DefaultColorHint = 'Automatic'
      Properties.CustomColorHint = 'Other Colors...'
      Properties.NoneColorFont.Charset = DEFAULT_CHARSET
      Properties.NoneColorFont.Color = clWindowText
      Properties.NoneColorFont.Height = -11
      Properties.NoneColorFont.Name = 'Tahoma'
      Properties.NoneColorFont.Style = []
      Properties.DefaultColorFont.Charset = DEFAULT_CHARSET
      Properties.DefaultColorFont.Color = clWindowText
      Properties.DefaultColorFont.Height = -11
      Properties.DefaultColorFont.Name = 'Tahoma'
      Properties.DefaultColorFont.Style = []
      Properties.CustomColorFont.Charset = DEFAULT_CHARSET
      Properties.CustomColorFont.Color = clWindowText
      Properties.CustomColorFont.Height = -11
      Properties.CustomColorFont.Name = 'Tahoma'
      Properties.CustomColorFont.Style = []
      Properties.FloatWindowCaption = 'Color Window'
      Properties.DragBarHint = 'Drag to float'
    end
    object grProprietes: TDBControlGridVert
      Left = 8
      Top = 49
      Width = 457
      Height = 168
      ColumnProportion = 50
      DataSource = sProprietes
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
  end
  inherited IniManager: TIniManager
    NomSection = 'detProprietes'
    Panels = <
      item
        Control = PanelProprietes
        SavePosition = False
        SaveVisible = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = True
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        Control = grProprietes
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
    Left = 496
    Top = 48
  end
  object Proprietes_: TGenericCtnObject
    CreateDataset = False
    MergeToMaster = False
    Modified = False
    LinkFieldbyName = False
    UseSoapAccess = False
    DesignAttributes = <
      item
        FieldName = 'couleurFond'
        DisplayLabel = 'Couleurs de fond'
        Size = 0
        FieldType = fldRColor
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
      end
      item
        FieldName = 'serveurSmtp'
        DisplayLabel = 'Serveur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
      end
      item
        FieldName = 'userSMTP'
        DisplayLabel = 'Utilisateur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
      end
      item
        FieldName = 'passwordSMTP'
        DisplayLabel = 'Mot de passe utilisateur SMTP'
        Size = 100
        FieldType = fldRString
        Required = False
        Dictionary = diDicVide
        FieldReadonly = False
        Visible = True
      end>
    Left = 584
    Top = 128
  end
  object setProprietes: TCtnDataSet
    CtnObject = MADLoginHector.Proprietes
    Active = True
    Left = 520
    Top = 184
  end
  object sProprietes: TDataSource
    DataSet = setProprietes
    Left = 520
    Top = 232
  end
end
