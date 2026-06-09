{ 11/07/2003 11:55:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit UdlgProxy;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls;

type
  TdlgProxy = class(TADlgForm)
    chkBasicAuthentification: TCheckBox;
    Label2: TLabel;
    edtProxyUserName: TEdit;
    Label3: TLabel;
    edtProxyPassword: TEdit;
    procedure edtProxyPasswordKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

function IdentificationProxyInternet (var username,password : string; var BasicAuth : boolean) : boolean;

implementation

{$R *.dfm}
uses
  JclMime;
  
function IdentificationProxyInternet (var username,password : string; var BasicAuth : boolean) : boolean;
begin
  with TDlgProxy.Create(nil) do
  try
    if ShowModal = mrOk then
       begin
         Username := edtProxyUsername.Text;
         password := MimeEncodeString(edtProxyPassword.Text);
         BasicAuth := chkBasicAuthentification.Checked;
       end;
  finally
    Free;
  end;
end;

procedure TdlgProxy.edtProxyPasswordKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;

end;

end.
