{ 01/09/2003 18:11:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/09/2003 16:55:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 01/09/2003 16:42:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit udlgInputInteger;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, JvEdit, JvSpin, XPMenu;

type
  TdlgInputInteger = class(TADlgForm)
    edtInputValue: TJvSpinEdit;
    lblInputText: TLabel;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

function InputQueryInteger (const ACaption,AInputText : string;var value : integer; MinValue,MaxValue,Increment : integer) : boolean;

implementation

{$R *.dfm}

function InputQueryInteger (const ACaption,AInputText : string;var value : integer; MinValue,MaxValue,Increment : integer) : boolean;
begin
  Result := false;
  with TdlgInputInteger.Create(nil) do
  try
     Caption := ACaption;
     indic.Caption := AInputText;
     lblInputText.Caption := AInputText;
     edtInputVAlue.Value := value;
     edtInputValue.MaxValue := MaxValue;
     edtInputValue.MinValue := MinValue;
     edtInputValue.Increment := Increment;
     if ShowModal = mrok then
        begin
          value := trunc(edtInputValue.Value);
          Result := true;
        end;
  finally
    Free;
  end;
end;

end.
