{ 29/07/2010 15:02:55 (GMT+2:00) > [escriou2] checked in   }
unit CtnPropertylist;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,CtnSysTools,IniManager;

type
  TPropertyListForm = class(TForm)
    ListBoxMaster: TListBox;
    BitBtnOk: TBitBtn;
    BitBtnCancel: TBitBtn;
    procedure FormShow(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure ListBoxMasterClick(Sender: TObject);
    procedure BitBtnOkClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    FFormControl : TFormControl;
    fSavedproperty : string;
  end;

var
  PropertyListForm: TPropertyListForm;

implementation

{$R *.DFM}

procedure TPropertyListForm.FormShow(Sender: TObject);
var
  i : integer;
  L : TStringList;
  IdName : string;
  s1,s2 : string;

begin
  if not Assigned (FFormControl) then exit;

end;

procedure TPropertyListForm.SpeedButton1Click(Sender: TObject);
var
  S1,S2 : string;

begin
end;

procedure TPropertyListForm.ListBoxMasterClick(Sender: TObject);
var
  S : string;

begin
  if (ListBoxMaster.ItemIndex > -1) then
     begin
     end;
end;

procedure TPropertyListForm.BitBtnOkClick(Sender: TObject);
var
  i : integer;
  p : integer;
  s : string;

begin
  FSavedProperty := '';
end;

end.
