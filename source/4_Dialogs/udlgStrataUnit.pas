unit udlgStrataUnit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, GISShape, Spin;

type
  TFormStratify = class(TForm)
    PanelStartColor: TPanel;
    PanelEndColor: TPanel;
    BitBtnAccept: TBitBtn;
    BitBtnCancel: TBitBtn;
    RadioButtonBins: TRadioButton;
    RadioButtonIncrement: TRadioButton;
    Label7: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    ColorDialog1: TColorDialog;
    ComboBoxField: TComboBox;
    Label3: TLabel;
    LabelShape: TLabel;
    BitBtnRemoveStrata: TBitBtn;
    SpinEditMarkerSizeIncrement: TSpinEdit;
    SpinEditClassCount: TSpinEdit;
    Bevel1: TBevel;
    LabelMarkerSizing: TLabel;
    LabelClassCount: TLabel;
    procedure BitBtnAcceptClick(Sender: TObject);
    procedure ComboBoxFieldChange(Sender: TObject);
    procedure PanelStartColorClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure BitBtnRemoveStrataClick(Sender: TObject);
    procedure RadioButtonIncrementClick(Sender: TObject);
    procedure RadioButtonBinsClick(Sender: TObject);
  private
    { Private declarations }
    FShapeList : TSVOShapeList;
    FClassBreakChange : TNotifyEvent;
    procedure GetUniqueValuesStrList(WhatField: Integer; TempStrList: TStringList);
  public
    { Public declarations }
    property AShapeList : TSVOShapeList write FShapeList;
    property OnClassBreakChange : TNotifyEvent read FClassBreakChange write FClassBreakChange;
  end;

var
  FormStratify: TFormStratify;

implementation

{$R *.DFM}

procedure TFormStratify.BitBtnAcceptClick(Sender: TObject);
begin
  WITH FShapeList.StrataVars DO BEGIN
    ScaleIncrement := SpinEditMarkerSizeIncrement.Value;
    ScaleIncrements := SpinEditMarkerSizeIncrement.Value > 0;
    StrataType   := straVariable;
    StrataField  := ComboBoxField.Items.Strings[ComboBoxField.ItemIndex];
    IF RadioButtonIncrement.Checked THEN
      Increment := 1
    ELSE IF RadioButtonBins.Checked THEN
      BinCount := SpinEditClassCount.Value;
  END;
  FShapeList.StrataVars.StartColor := PanelStartColor.Color;
  FShapeList.StrataVars.EndColor   := PanelEndColor.Color;
  FShapeList.StrataVars.GetStrata;
  IF Assigned(OnClassBreakChange) THEN OnClassBreakChange(Self);
  //Self.ModalResult := mrOK;
end;

procedure TFormStratify.ComboBoxFieldChange(Sender: TObject);
begin
  BitBtnAccept.Enabled := True;
  BitBtnRemoveStrata.Enabled := True;
end;

procedure TFormStratify.GetUniqueValuesStrList(WhatField: Integer; TempStrList: TStringList);
var
  i : Integer;
begin
  FOR i := 0 TO FShapeList.Count - 1 DO
    TempStrList.Add(FShapeList.DataFields.GetStringValue(WhatField, i));
end;

procedure TFormStratify.PanelStartColorClick(Sender: TObject);
begin
  ColorDialog1.Color := (Sender AS TPanel).Color;
  IF ColorDialog1.Execute THEN
    (Sender AS TPanel).Color := ColorDialog1.Color;
end;

procedure TFormStratify.FormShow(Sender: TObject);
begin
  ComboBoxField.Clear;
  BitBtnAccept.Enabled := False;
 IF Assigned(FShapeList) THEN
    BEGIN
      LabelShape.Caption := FShapeList.DisplayName;
      ComboBoxField.Items.AddStrings(FShapeList.FieldTitles)
    END
  ELSE
    ShowMessage('No Shape List Assigned.');
end;

procedure TFormStratify.BitBtnRemoveStrataClick(Sender: TObject);
begin
  FShapeList.StrataVars.RemoveStrata;
  SpinEditClassCount.Value := 0;
  IF Assigned(OnClassBreakChange) THEN OnClassBreakChange(Self);
end;

procedure TFormStratify.RadioButtonIncrementClick(Sender: TObject);
begin
  SpinEditMarkerSizeIncrement.Enabled := False;
  SpinEditMarkerSizeIncrement.Color := clBtnFace;
  SpinEditClassCount.Enabled := False;
  SpinEditClassCount.Color := clBtnFace;
  LabelClassCount.Enabled := False;
  LabelMarkerSizing.Enabled := False;
end;

procedure TFormStratify.RadioButtonBinsClick(Sender: TObject);
begin
  SpinEditMarkerSizeIncrement.Enabled := True;
  SpinEditMarkerSizeIncrement.Color := clWindow;
  SpinEditClassCount.Enabled := True;
  SpinEditClassCount.Color := clWindow;
  LabelClassCount.Enabled := True;
  LabelMarkerSizing.Enabled := True;
end;

end.
