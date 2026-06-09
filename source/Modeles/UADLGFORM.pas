{ 21/04/2016 20:33:07 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/12/2013 22:58:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/04/2008 11:28:10 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 25/10/2004 15:50:49 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 05/01/2004 15:37:30 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/11/2003 18:45:17 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/11/2003 18:25:47 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/07/2003 11:55:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 11/07/2003 11:52:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
unit UADlgForm;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, ImgList, IniManager,
  System.ImageList;

type
  TADlgForm = class(TForm)
    Bord: TPanel;
    Wizard: TWizard;
    Commandes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    Indic: TLabel;
    BrIMG: TImageList;
    IniDlg: TIniManager;
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    Function CleUP(Sender: TObject; var Key: Word;Shift: TShiftState;Var fil:string):string;
    Function UpperTouch(Key:Char):Char;
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    textDomain : string;
  end;


implementation

{$R *.DFM}

procedure TADlgForm.NOClick(Sender: TObject);
begin
  Modalresult:=MrCancel;
//  Close;
end;

procedure TADlgForm.OKClick(Sender: TObject);
begin
// Prend le focus et fait quitter le controle actif
  Perform (WM_NEXTDLGCTL,0,0);
  ModalResult:=MrOK;
end;

function TADLGForm.UpperTouch (Key:char) : char;
begin
  Key:=UpCase(Key);
  case Key OF
  '&': Key:='1';
   'é': Key:='2';
   '"': Key:='3';
    '''': Key:='4';
    '(': Key:='5';
   '-': Key:='6';
   'è': Key:='7';
   '_': Key:='8';
    'ç': Key:='9';
    'à': Key:='0';
  end;
 result:=Key;
end;

function TADlgForm.CleUP(Sender: TObject; var Key: Word; Shift: TShiftState;Var fil:string):String;

begin
  if Key=46 then Fil := ''
    else
  if key=8 then
     Fil:=Copy(Fil,1,Length(Fil)-1)
   else
     Fil:=Fil+Chr(Key);
end;


procedure TADlgForm.FormShow(Sender: TObject);
begin
//  IniDlg.NomSection := self.Name;
//  IniDlg.InitOwnerForm;
  IniDlg.Open;
end;

procedure TADlgForm.FormDestroy(Sender: TObject);
begin
  IniDlg.SaveOwnerForm;
  iniDlg.Close;
end;

procedure TADlgForm.FormCreate(Sender: TObject);
begin
{$ifdef UseGnuGetText}
  TranslateComponent(self,TextDomain);
{$endif}
  IniDlg.NomSection := self.Name;
  IniDlg.InitOwnerForm;
end;

procedure TADlgForm.FormKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = vk_return then
    OKClick(Sender)
  else
    inherited;
end;

end.
