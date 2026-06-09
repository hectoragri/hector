inherited ExpertBetsy: TExpertBetsy
  Left = 595
  Top = 210
  Caption = 'ExpertBetsy'
  ClientWidth = 615
  OldCreateOrder = True
  PixelsPerInch = 96
  TextHeight = 13
  object Label6: TLabel [0]
    Left = 131
    Top = 184
    Width = 40
    Height = 13
    Caption = 'IdUnite :'
  end
  inherited Panel3: TPanel
    Width = 615
    ExplicitWidth = 615
    inherited Panel1: TPanel
      Width = 515
      ExplicitWidth = 515
      inherited PC: TPageControl
        Width = 515
        ExplicitWidth = 515
        inherited TabSheet1: TTabSheet
          inherited Haut0: TPanel
            Width = 507
            ExplicitWidth = 507
          end
          object GroupBox1: TGroupBox
            Left = 0
            Top = 41
            Width = 507
            Height = 281
            Align = alClient
            Caption = 'Corrections multiples des unit'#233's dans les m'#233'langes Betsy'
            TabOrder = 1
            object Label1: TLabel
              Left = 235
              Top = 48
              Width = 83
              Height = 13
              Caption = '0 pour toute dose'
            end
            object Label2: TLabel
              Left = 3
              Top = 48
              Width = 31
              Height = 13
              Caption = 'Dose :'
            end
            object Label3: TLabel
              Left = 3
              Top = 96
              Width = 40
              Height = 13
              Caption = 'IdUnite :'
            end
            object Label4: TLabel
              Left = 3
              Top = 72
              Width = 48
              Height = 13
              Caption = 'IdProduit :'
            end
            object Label7: TLabel
              Left = 3
              Top = 132
              Width = 78
              Height = 13
              Caption = 'Nouveau Dose :'
            end
            object Label5: TLabel
              Left = 3
              Top = 156
              Width = 95
              Height = 13
              Caption = 'Nouveau IdProduit :'
            end
            object Label8: TLabel
              Left = 3
              Top = 179
              Width = 87
              Height = 13
              Caption = 'Nouveau IdUnite :'
            end
            object Button1: TButton
              Left = 352
              Top = 80
              Width = 121
              Height = 25
              Caption = 'correction dose'
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 0
              OnClick = Button1Click
            end
            object edtDose: TEdit
              Left = 91
              Top = 40
              Width = 121
              Height = 21
              TabOrder = 1
              Text = '0.8'
            end
            object edtIdunite: TEdit
              Left = 91
              Top = 88
              Width = 121
              Height = 21
              TabOrder = 2
              Text = '2700267'
            end
            object edtIdproduit: TEdit
              Left = 91
              Top = 64
              Width = 121
              Height = 21
              TabOrder = 3
              Text = '8600389'
            end
            object edtNouvelleDose: TEdit
              Left = 91
              Top = 128
              Width = 121
              Height = 21
              TabOrder = 4
              Text = '0.75'
            end
            object Button2: TButton
              Left = 280
              Top = 112
              Width = 201
              Height = 25
              Caption = 'correction dose / produit / unit'#233
              Font.Charset = DEFAULT_CHARSET
              Font.Color = clRed
              Font.Height = -11
              Font.Name = 'MS Sans Serif'
              Font.Style = [fsBold]
              ParentFont = False
              TabOrder = 5
              OnClick = Button1Click
            end
            object edtNouveauProduit: TEdit
              Left = 91
              Top = 152
              Width = 121
              Height = 21
              TabOrder = 6
              Text = '8600389'
            end
            object edtNouvelleunite: TEdit
              Left = 91
              Top = 176
              Width = 121
              Height = 21
              TabOrder = 7
              Text = '2700267'
            end
            object Button3: TButton
              Left = 344
              Top = 176
              Width = 75
              Height = 25
              Caption = 'Button3'
              TabOrder = 8
            end
          end
        end
      end
      inherited Bas: TPanel
        Width = 515
        ExplicitWidth = 515
        inherited ToolBar1: TToolBar
          Left = 210
          ExplicitLeft = 210
        end
      end
    end
  end
  object FIBDataSet1: TFIBDataSet
    Transaction = FIBTransaction1
    Database = HectorBaseConnected
    Left = 32
    Top = 216
  end
  object HectorBaseConnected: TFIBDatabase
    DBName = 'hector.itbfr.org:hector'
    DBParams.Strings = (
      'user_name=SYSDBA'
      'password=masterkey')
    SQLDialect = 1
    Timeout = 0
    GeneratorsCache.GeneratorList = <>
    Left = 16
    Top = 184
  end
  object FIBTransaction1: TFIBTransaction
    DefaultDatabase = HectorBaseConnected
    TimeoutAction = TARollback
    MDTTransactionRole = mtrAutoDefine
    Left = 48
    Top = 184
  end
end
