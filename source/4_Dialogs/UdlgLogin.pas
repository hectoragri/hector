{ 16/04/2008 08:42:37 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 11/07/2003 11:55:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 29/04/2003 13:42:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 18/02/2002 10:07:33 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 03/01/2002 17:21:35 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit UdlgLogin;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,
  IniManager, JvLabel, XPMenu, JvExControls, JvComponent;

type
  TdialogLogin = class(TADlgForm)
    edtUserName: TEdit;
    UserName: TLabel;
    password: TLabel;
    edtPassword: TEdit;
    cbAlias1: TComboBox;
    lbAlias1: TLabel;
    lbAlias2: TLabel;
    cbAlias2: TComboBox;
    texteAppli: TJvLabel;
    procedure edtUserNameKeyPress(Sender: TObject; var Key: Char);
    procedure edtUserNameKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

uses
  ControlTools,Registry,CtnDbTools,HeCtn,CtnConsts,IniFiles,CtnSysTools;

procedure TdialogLogin.edtUserNameKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  Key := UpperTouch (Key);
end;

procedure TdialogLogin.edtUserNameKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;
end;

procedure TdialogLogin.FormCreate(Sender: TObject);
var
  List : TStringList;
  s1,s2 : string;

begin
//  textDomain :=stDomainDialogs;
  inherited;
  List := TStringList.Create;
  try
    GetAliasList (HKEY_CURRENT_USER,List);
    cbAlias1.Items.AddStrings (List);
    cbAlias2.Items.AddStrings (List);
  finally
    List.Free;
  end;
  with TIniFile.Create(IniFileName) do
  try
    s1 := ReadString('login','alias1','');
    s2 := ReadString('login','alias2','');
  finally
    Free;
  end;
  if s1 <> '' then
     cbAlias1.ItemIndex := cbAlias1.Items.IndexOf (s1);
  if s2 <> '' then
     cbAlias2.ItemIndex := cbAlias2.Items.IndexOf (s2);
end;

procedure TdialogLogin.FormDestroy(Sender: TObject);
begin
  with TIniFile.Create(IniFileName) do
  try
    WriteString('login','alias1',cbAlias1.Text);
    WriteString('login','alias2',cbAlias2.Text);
  finally
    Free;
  end;
  inherited;
end;

end.
