unit udlgSelectXYFieldsForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst, Buttons;

type
  TSelectXYFields = class(TForm)
    BitBtnApply: TBitBtn;
    BitBtnCancel: TBitBtn;
    ListBoxX: TListBox;
    ListBoxY: TListBox;
    Label1: TLabel;
    Label2: TLabel;
    procedure ListBoxYClick(Sender: TObject);
  private
    { Private declarations }
    procedure UpdateApply;
  public
    { Public declarations }
    XAxis : String;
    YAxis : String;
  end;

var
  SelectXYFields: TSelectXYFields;

implementation

{$R *.DFM}

procedure TSelectXYFields.ListBoxYClick(Sender: TObject);
begin
  UpdateApply;
end;

procedure TSelectXYFields.UpdateApply;
var
  ItemsXChecked, ItemsYChecked : Boolean;
  i : Integer;
begin
  ItemsXChecked := False;
  ItemsYChecked := False;
  XAxis := '';
  YAxis := '';
  FOR i := 0 TO ListBoxX.Items.Count - 1 DO BEGIN
    ItemsXChecked := ListBoxX.Selected[i];
    IF ItemsXChecked THEN BEGIN
      XAxis := ListBoxX.Items[i];
      Break;
    END;
  END;
  FOR i := 0 TO ListBoxY.Items.Count - 1 DO BEGIN
    ItemsYChecked := ListBoxY.Selected[i];
    IF ItemsYChecked THEN BEGIN
      YAxis := ListBoxY.Items[i];
      Break;
    END;
  END;
  BitBtnApply.Enabled := ItemsXChecked AND ItemsYChecked;
end;

end.
