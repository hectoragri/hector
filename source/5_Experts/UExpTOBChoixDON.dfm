inherited ExpTobChoixDON: TExpTobChoixDON
  Left = 240
  Top = 220
  Caption = 'Choix d'#39'un type de donn'#233'e pour requ'#234'te Vari'#233't'#233's'
  KeyPreview = True
  OldCreateOrder = True
  OnKeyDown = FormKeyDown
  PixelsPerInch = 96
  TextHeight = 13
  inherited Panel3: TPanel
    inherited Panel1: TPanel
      inherited PC: TPageControl
        inherited TSParametres: TTabSheet
          inherited Haut0: TPanel
            Alignment = taLeftJustify
            Font.Style = [fsBold]
            ParentFont = False
            object LabelChoixDonnee: TLabel
              Left = 16
              Top = 12
              Width = 71
              Height = 13
              Caption = 'Aucun choix'
              Transparent = True
            end
            object Inclure: TBitBtn
              Left = 364
              Top = 8
              Width = 73
              Height = 25
              Caption = '&Inclure'
              Enabled = False
              TabOrder = 0
              OnClick = InclureClick
            end
            object BitBtn1: TBitBtn
              Left = 436
              Top = 8
              Width = 69
              Height = 25
              Caption = '&Retirer'
              Enabled = False
              TabOrder = 1
              OnClick = BitBtn1Click
            end
          end
          object Panel6: TPanel
            Left = 0
            Top = 41
            Width = 523
            Height = 281
            Align = alClient
            Caption = 'Panel6'
            TabOrder = 1
            object ChoixDonnee: TCtnTreeView
              Left = 1
              Top = 1
              Width = 344
              Height = 279
              Align = alLeft
              HideSelection = False
              Indent = 19
              ReadOnly = True
              TabOrder = 0
              OnClick = ChoixDonneeClick
              ItemFontColor = clRed
              ItemFontStyle = fsBold
              MarkColor = clYellow
            end
            object ListBoxChoix: TListBox
              Left = 349
              Top = 1
              Width = 173
              Height = 279
              Align = alClient
              ItemHeight = 13
              TabOrder = 1
            end
            object JPSplitter1: TJPSplitter
              Left = 345
              Top = 1
              Width = 4
              Height = 279
              Cursor = crHSplit
              Orientation = soVertical
              LeftTopControl = ChoixDonnee
              RightBottomControl = ListBoxChoix
              LeftTopMargin = 20
              RightBottomMargin = 20
              BevelInner = bvLowered
              BevelOuter = bvNone
            end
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
end
