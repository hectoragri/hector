{ 23/08/2005 16:56:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit udlgFilterForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons, ExtCtrls, GISShape;

type
  TFormFilter = class(TForm)
    BitBtn1: TBitBtn;
    BitBtnAccept: TBitBtn;
    ComboBoxFields: TComboBox;
    RadioGroupOperators: TRadioGroup;
    RadioGroupCombi: TRadioGroup;
    ListBoxValue: TListBox;
    Memo: TMemo;
    BitBtnAddNext: TBitBtn;
    BitBtn3: TBitBtn;
    procedure BitBtn3Click(Sender: TObject);
    procedure BitBtnAddNextClick(Sender: TObject);
    procedure ListBoxValueClick(Sender: TObject);
    procedure ComboBoxFieldsChange(Sender: TObject);
    procedure MemoChange(Sender: TObject);
    procedure BitBtnAcceptClick(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    FShapeList : TSVOShapeList;
    procedure SetShapeList(AShapeList: TSVOShapeList);
  public
    { Public declarations }
    property ShapeList : TSVOShapeList write SetShapeList;
  end;


implementation

{$R *.DFM}

uses DataFields;

procedure TFormFilter.BitBtn3Click(Sender: TObject);
begin
  Memo.Lines.Clear;
  MemoChange(Memo);
end;

procedure TFormFilter.BitBtnAddNextClick(Sender: TObject);
var
  Operator, Combi, AValue : String;
begin
  Operator := RadioGroupOperators.Items[RadioGroupOperators.ItemIndex];
  Combi := RadioGroupCombi.Items[RadioGroupCombi.ItemIndex];
  IF Memo.Lines.Count > 0 THEN
    Memo.Lines.Add(Combi);
  AValue := ListBoxValue.Items[ListBoxValue.ItemIndex];
  Memo.Lines.Add(ComboBoxFields.Text + Operator + AValue);
end;

procedure TFormFilter.ListBoxValueClick(Sender: TObject);
begin
  BitBtnAddNext.Enabled := ListBoxValue.ItemIndex >= 0;
end;

procedure TFormFilter.SetShapeList(AShapeList: TSVOShapeList);
begin
  FShapeList := AShapeList;
  IF Assigned(FShapeList) THEN BEGIN
    // Turn off filters so all field values can be shown.
    FShapeList.Records.Filtered := False;
    ComboBoxFields.Items.AddStrings(FShapeList.DataFields.FieldNames);
    Memo.Lines.Text := FShapeList.Records.Filter;
  END;
end;

procedure TFormFilter.ComboBoxFieldsChange(Sender: TObject);
var
  FieldValue : String;
begin
  ListBoxValue.Items.Clear;
  FShapeList.Records.First;
  WHILE NOT FShapeList.Records.EOF DO BEGIN
    FieldValue := FShapeList.DataFields.FieldByName(ComboBoxFields.Text).AsString;
    ListBoxValue.Items.Add(FieldValue);
    FShapeList.Records.Next;
  END;
end;

procedure TFormFilter.MemoChange(Sender: TObject);
begin
   BitBtnAccept.Enabled := Memo.Text <> '';
end;

procedure TFormFilter.BitBtnAcceptClick(Sender: TObject);
begin
  FShapeList.Records.Filter := Memo.Lines.Text;
  FShapeList.Records.Filtered := True;
end;

procedure TFormFilter.BitBtn1Click(Sender: TObject);
begin
  FShapeList.Records.Filtered := False;
end;

procedure TFormFilter.FormShow(Sender: TObject);
begin
  IF ComboBoxFields.Items.Count > 0 THEN BEGIN
    ComboBoxFields.ItemIndex := 0;
    ComboBoxFieldsChange(ComboBoxFields);
  END;
end;

end.
