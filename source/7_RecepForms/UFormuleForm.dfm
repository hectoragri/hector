inherited formFormule: TformFormule
  Left = 313
  Top = 176
  Width = 509
  Height = 552
  Caption = 'formFormule'
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  inherited Bord: TPanel
    Width = 501
    inherited Wizard1: TWizard
      Width = 312
    end
    inherited Indic: TLabel
      Width = 142
      Caption = 'Formule de calcul'
    end
    inherited Commandes: TToolBar
      inherited OK: TToolButton
        Enabled = True
      end
      inherited NO: TToolButton
        Enabled = True
      end
      inherited Skriv: TToolButton
        Enabled = False
      end
      inherited VoirTexte: TToolButton
        Enabled = False
      end
    end
  end
  object PageControl: TPageControlEx [1]
    Left = 0
    Top = 26
    Width = 501
    Height = 494
    ActivePage = TSFormule
    Align = alClient
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -11
    Font.Name = 'MS Sans Serif'
    Font.Style = [fsBold]
    ParentFont = False
    TabHeight = 0
    TabOrder = 1
    OnChange = PageControlChange
    object TSFormule: TTabSheet
      Caption = 'Formule de calcul'
      ImageIndex = 1
      object Panel9: TPanel
        Left = 0
        Top = 0
        Width = 501
        Height = 41
        Align = alTop
        BevelInner = bvRaised
        BevelOuter = bvLowered
        TabOrder = 0
        object Label7: TLabel
          Left = 12
          Top = 12
          Width = 191
          Height = 13
          Caption = 'Variables et fonctions disponibles'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = [fsBold, fsUnderline]
          ParentFont = False
        end
        object TypeCalcul: TDicComboBox
          Left = 232
          Top = 8
          Width = 241
          Height = 21
          Complete = True
          MinLengthComplete = 0
          TypeLibelle = tlLibelle
          UseSoap = False
          Dictionary = diDicTypeCalculFormule
          ColorFiltered = clYellow
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 13
          MaxLength = 40
          ParentFont = False
          TabOrder = 0
        end
      end
      object VariablesDispo: TListBox
        Left = 0
        Top = 41
        Width = 501
        Height = 209
        Align = alTop
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
      end
      object Panel1: TPanel
        Left = 0
        Top = 254
        Width = 501
        Height = 220
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 2
        object Wizard2: TWizard
          Left = 0
          Top = 0
          Width = 501
          Height = 32
          Align = alTop
          Alignment = taLeftJustify
          BackGroundEffect = bdLeft
          ColorFade = clLime
          Color = clYellow
          ParentColor = False
          Picture.Data = {
            07544269746D617006020000424D060200000000000076000000280000001900
            0000190000000100040000000000900100000000000000000000100000001000
            0000000000000000800000800000008080008000000080008000808000008080
            8000C0C0C0000000FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFF
            FF00888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            0000888888888888888888888888800000008888888888888888888888888000
            000088888888888888888888888880000000}
        end
        object Label1: TLabel
          Left = 8
          Top = 8
          Width = 101
          Height = 13
          Caption = 'Formule de calcul'
          Transparent = True
        end
        object EditFormule: TSynMemo
          Left = 0
          Top = 32
          Width = 501
          Height = 188
          Align = alClient
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Courier New'
          Font.Style = []
          TabOrder = 0
          BorderStyle = bsNone
          Gutter.Font.Charset = DEFAULT_CHARSET
          Gutter.Font.Color = clWindowText
          Gutter.Font.Height = -11
          Gutter.Font.Name = 'Courier New'
          Gutter.Font.Style = []
          Gutter.ShowLineNumbers = True
          Highlighter = SynVBScriptSyn1
        end
      end
      object JPSplitter2: TJPSplitter
        Left = 0
        Top = 250
        Width = 501
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = VariablesDispo
        RightBottomControl = Panel1
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelInner = bvRaised
        BevelOuter = bvNone
      end
    end
    object TSDonnees: TTabSheet
      Caption = 'Choix des donn'#233'es '
      ImageIndex = 2
      object Panel2: TPanel
        Left = 0
        Top = 0
        Width = 501
        Height = 41
        Align = alTop
        BevelInner = bvRaised
        BevelOuter = bvLowered
        TabOrder = 0
        object Label2: TLabel
          Left = 12
          Top = 12
          Width = 103
          Height = 13
          Caption = 'Donn'#233'es Utilis'#233'es'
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
        Width = 501
        Height = 217
        DragDropDelete = True
        DragDropEnabled = True
        DragDropInsert = True
        Align = alTop
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ItemHeight = 13
        ParentFont = False
        TabOrder = 1
      end
      object Panel3: TPanel
        Left = 0
        Top = 262
        Width = 501
        Height = 212
        Align = alClient
        BevelOuter = bvNone
        Caption = 'Panel3'
        TabOrder = 2
        object DonneesUtilisees: TDragDropListBox
          Left = 0
          Top = 30
          Width = 501
          Height = 182
          DragDropDelete = True
          DragDropEnabled = True
          DragDropInsert = True
          Align = alClient
          BorderStyle = bsNone
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ItemHeight = 13
          ParentFont = False
          TabOrder = 0
        end
        object Panel4: TPanel
          Left = 0
          Top = 0
          Width = 501
          Height = 30
          Align = alTop
          BevelOuter = bvNone
          TabOrder = 1
          object ToolBar1: TToolBar
            Left = 0
            Top = 0
            Width = 501
            Height = 30
            Align = alClient
            ButtonHeight = 26
            ButtonWidth = 27
            Caption = 'ToolBar1'
            Flat = True
            Images = MAP.DetIMG
            TabOrder = 0
            object btnAjouterVar: TToolButton
              Left = 0
              Top = 0
              Hint = 'Ajouter la variables selectionn'#233'e'
              Caption = 'btnAjouterVar'
              ImageIndex = 10
              ParentShowHint = False
              ShowHint = True
            end
            object btnSupprimerVar: TToolButton
              Left = 27
              Top = 0
              Hint = 'Enlever la variable selectionn'#233'e'
              Caption = 'btnSupprimerVar'
              ImageIndex = 11
              ParentShowHint = False
              ShowHint = True
            end
            object BtnAjouterToutVar: TToolButton
              Left = 54
              Top = 0
              Hint = 'Ajouter toutes les variables'
              Caption = 'BtnAjouterToutVar'
              ImageIndex = 33
            end
            object btnSupprimerToutVar: TToolButton
              Left = 81
              Top = 0
              Hint = 'Enlever toutes les variables'
              Caption = 'btnSupprimerToutVar'
              ImageIndex = 34
              ParentShowHint = False
              ShowHint = True
            end
          end
        end
      end
      object JPSplitter1: TJPSplitter
        Left = 0
        Top = 258
        Width = 501
        Height = 4
        Cursor = crVSplit
        Orientation = soHorizontal
        LeftTopControl = ListeSource
        RightBottomControl = Panel3
        LeftTopMargin = 20
        RightBottomMargin = 20
        BevelOuter = bvNone
      end
    end
  end
  inherited IniManager: TIniManager
    NomSection = 'FormuleForm'
    Panels = <
      item
        Control = DonneesUtilisees
        SavePosition = True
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
        Control = ListeSource
        SavePosition = True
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
        Control = VariablesDispo
        SavePosition = True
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
        Control = EditFormule
        SavePosition = False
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
        Control = TypeCalcul
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = True
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end
      item
        SavePosition = False
        SaveColumns = False
        AutoReadOnly = False
        AutoEnabled = True
        AutoColor = False
        AutoVisible = False
        NegativeState = False
        ActiveHistoryList = True
        SaveValue = False
      end>
    Left = 184
  end
  object SynVBScriptSyn1: TSynVBScriptSyn
    Left = 224
    Top = 380
  end
end
