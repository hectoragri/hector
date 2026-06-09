{ 01/09/2003 17:45:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit udlgTailleImage;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, StdCtrls, IniManager, ImgList, ComCtrls, ToolWin,
  Wizard, ExtCtrls, DictiosCtrls, JvEdit, JvSpin, XPMenu;

type
  TdlgTailleImage = class(TADlgForm)
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    GroupBox2: TGroupBox;
    Label3: TLabel;
    chkRatio: TCheckBox;
    ComboBox1: TComboBox;
    edtWidth: TJvSpinEdit;
    edtHeight: TJvSpinEdit;
    dicFilter: TDicComboBox;
    procedure edtWidthChange(Sender: TObject);
    procedure edtHeightChange(Sender: TObject);
    procedure FormActivate(Sender: TObject);
  private
    { Déclarations privées }
    DontChange:boolean;
  public
    { Déclarations publiques }
    OrgWidth,OrgHeight:integer;
  end;

function  ShowDialogTailleImage (var AWidth,AHeight : integer; var AFilter : integer) : boolean;

implementation

{$R *.dfm}

function  ShowDialogTailleImage (var AWidth,AHeight : integer; var AFilter : integer) : boolean;
begin
  Result := false;
  with TdlgTailleImage.Create(nil) do
  try
    orgWidth := AWidth;
    orgHeight := AHeight;
    if ShowModal = mrOk then
       begin
         AWidth := trunc(edtWidth.Value);
         AHeight := trunc(edtHeight.Value);
         AFilter := dicFilter.ItemID;
         Result := true;
       end;
  finally
    Free;
  end;
end;

procedure TdlgTailleImage.edtWidthChange(Sender: TObject);
begin
  inherited;
	if ChkRatio.checked and not DontChange then
     begin
   	   DontChange:=true;
   	   edtHeight.Value:= round(OrgHeight*edtWidth.Value/OrgWidth);
       DontChange:=false;
     end;

end;

procedure TdlgTailleImage.edtHeightChange(Sender: TObject);
begin
  inherited;
	if ChkRatio.checked and not DontChange then
     begin
   	   DontChange:=true;
       edtWidth.Value:= round(OrgWidth*edtHeight.Value/OrgHeight);
       DontChange:=false;
     end;
end;

procedure TdlgTailleImage.FormActivate(Sender: TObject);
begin
  inherited;
	DontChange:=true;
	edtWidth.Value := OrgWidth;
  edtHeight.value := OrgHeight;
  DontChange := false;
  dicFilter.ItemIndex:=0;
  edtWidth.setfocus;
end;

end.
