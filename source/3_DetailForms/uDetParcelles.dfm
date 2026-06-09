inherited detParcelles: TdetParcelles
  Caption = 'detParcelles'
  ExplicitWidth = 420
  ExplicitHeight = 396
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel [1]
    Left = 0
    Top = 26
    Width = 404
    Height = 332
    Align = alClient
    BevelOuter = bvNone
    Caption = 'Panel1'
    TabOrder = 1
    ExplicitLeft = 168
    ExplicitTop = 224
    ExplicitWidth = 185
    ExplicitHeight = 41
    object PageControlEx1: TPageControlEx
      Left = 0
      Top = 0
      Width = 404
      Height = 332
      ActivePage = TSParcelle
      Align = alClient
      TabHeight = 0
      TabOrder = 0
      object TSParcelle: TTabSheet
        Caption = 'Info Parcelle'
        object grParcelle: TDBControlGridVert
          Left = 0
          Top = 0
          Width = 404
          Height = 312
          Align = alClient
          BorderStyle = bsNone
          Color = clWhite
          ColumnProportion = 50
          DataSource = MADExp.SPARBasePAR
          DefaultDrawing = False
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          Options = [dgEditing, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgConfirmDelete, dgCancelOnExit]
          ParentFont = False
          TabOrder = 0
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
      object TSObservations: TTabSheet
        Caption = 'Observations'
        ImageIndex = 2
      end
      object TSGeoReferencement: TTabSheet
        Caption = 'G'#233'o r'#233'f'#233'rencement'
        ImageIndex = 1
      end
    end
  end
end
