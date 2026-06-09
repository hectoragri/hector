{ 01/09/2003 18:11:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/09/2003 17:57:51 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit udlgMagicWand;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, JvEdit, JvSpin, Mask, JvExMask;

type
  TdlgMagicWand = class(TADlgForm)
    edtTolerance: TJvSpinEdit;
    Label2: TLabel;
    chkMaxFilter: TCheckBox;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

function ShowDialogMagicWand (var MaxFilter : boolean; var Tolerance : integer) : boolean;

implementation

{$R *.dfm}
function ShowDialogMagicWand (var MaxFilter : boolean; var Tolerance : integer) : boolean;
begin
  Result := false;
  with TdlgMagicWand.Create(nil) do
  try
    edtTolerance.Value := Tolerance;
    chkMaxFilter.Checked := maxFilter;
    if ShowModal = mrOk then
       begin
         Tolerance := trunc(edtTolerance.Value);
         MaxFilter := chkMaxFilter.Checked;
         Result := true;
       end;
  finally
    Free;
  end;
end;

end.
