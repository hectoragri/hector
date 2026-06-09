unit udlgChangePassword;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  CtnHecRam50Lib,ExtCtrls;

type
  TdlgChangePassword = class(TADlgForm)
    Label1: TLabel;
    edtOldPassword: TEdit;
    Label2: TLabel;
    edtNewPassword: TEdit;
    Label3: TLabel;
    edtVerifPassword: TEdit;
    procedure edtOldPasswordChange(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    UTI : TCtnHecRam50;
  end;


implementation

{$R *.dfm}

 uses
   ControlTools;

procedure TdlgChangePassword.edtOldPasswordChange(Sender: TObject);
begin
  inherited;
  EnableControls([label2,label3,edtNewPassword,edtVerifPassword],(UTI.isPassword (edtOldPassword.Text)));
  EnableControls ([ok],((edtNewPassword.text=edtVerifPassword.text) and (edtNewPassword.text<>'')));
end;

end.
