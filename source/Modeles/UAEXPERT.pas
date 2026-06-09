{ 27/03/2018 20:15:44 (GMT+2:00) > [herve.escriou] checked in   }
{ 15/01/2017 17:25:17 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 13/08/2003 16:52:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 13/08/2003 16:43:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 13/08/2003 16:29:06 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/08/2003 17:44:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/07/2003 11:57:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 13/06/2003 13:23:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UAExpert;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, HeCtn, StdCtrls, Buttons, Grids, dbgridsVert, dbGridVertPlus,
  ComCtrls, Wizard, ExtCtrls, ToolWin,UMESSAGES,UMessagesDialogs,
  IniManager;

type
  TAexpert = class(TForm)
    Panel3: TPanel;
    Wizard1: TWizard;
    Panel1: TPanel;
    PC: TPageControl;
    TSParametres: TTabSheet;
    Bas: TPanel;
    Haut0: TPanel;
    ToolBar1: TToolBar;
    btn_avbtyt: TSpeedButton;
    btn_neste: TSpeedButton;
    btn_forrige: TSpeedButton;
    btn_ok: TSpeedButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    IniManager: TIniManager;
    procedure FormCreate(Sender: TObject);  
    procedure btn_avbtytClick(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormHide(Sender: TObject);
  protected
    { Déclarations privées}
    FNouvelItem:Longint;
    function Confirme (st : string) : boolean;
    function CompleteCodeHuitLettres (St:string) : string;
    procedure Btns; virtual;
    function UpperTouch(Key:char):char;
    {Messages}
    PROCEDURE WmWizzardColor(Var Msg:TMessage);Message WM_WIZZARDCOLOR;
    PROCEDURE InterpreteMessage(Wparam,Lparam:Longint);Virtual;
    PROCEDURE WmToExpert(Var Msg:TMessage);Message WM_TOEXPERT;
  private
    FConfirmCancel : boolean;
    fSourceCtrl: TControl;
    function GetSourceCtrlBounds: TRect;
    procedure AnimateDialog(const Src, Dest: TRect);
  public
    property ConfirmCancel : boolean read FConfirmCancel write FConfirmCancel;
    property SourceCtrl: TControl read fSourceCtrl write fSourceCtrl;
  end;


implementation

{$R *.DFM}

uses
  CtnSysTools,ObjetsStatutLib;

procedure TAexpert.Btns;
begin
  if PC.activepage.pageIndex=PC.pageCount-1 then
     Btn_Neste.Enabled := false
   else
     Btn_Neste.Enabled := true;
  if PC.ActivePage.PageIndex=0 then
     Btn_Forrige.enabled := false
   else
     Btn_Forrige.enabled := true;
end;

procedure TAexpert.FormCreate(Sender: TObject);
var
  aWidth, aHeight : Integer;

begin
  fSourceCtrl := nil;
  aWidth := 930;//Width;
  aHeight := 548;//Height;
  PC.ActivePage:=PC.pages[0];
  Wizard1.caption:=Caption;
  if PC.PageCount=1 then
     begin
       Btn_Neste.visible:=false;
       Btn_forrige.visible:=FALSE;
     end;
  ConfirmCancel := true;
  if compareText (IniManager.NomSection ,'Aexpert') = 0 then
     IniManager.NomSection := self.ClassName;
  IniManager.Open;
  IniManager.InitOwnerForm;

  Width := aWidth;
  Height := aHeight;
end;

procedure TAexpert.btn_avbtytClick(Sender: TObject);
begin
  if FConfirmCancel then
     IF MessageDlg(SCancel,MtConfirmation,[mbYes,mbNo],0)<>Mryes THEN
        exit;
  ModalResult:=MrCancel;
end;

procedure TAexpert.btn_okClick(Sender: TObject);
begin
   ModalResult:=MrOK;
end;

procedure TAexpert.btn_nesteClick(Sender: TObject);
begin
  PC.ActivePage:=Pc.Pages[Pc.activepage.pageIndex+1];
  Btns;
end;

procedure TAexpert.btn_forrigeClick(Sender: TObject);
begin
   PC.ActivePage:=Pc.Pages[Pc.activepage.pageIndex-1];
   Btns;
end;


function TAExpert.UpperTouch(Key:char):CHAR;
begin
  Key:=UpCase(Key);
  case Key of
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

 {Messages windows}
procedure TAExpert.InterpreteMessage(Wparam,Lparam:Longint);
begin
end;

procedure TAExpert.WmToExpert(Var Msg:TMessage);
begin
  InterpreteMessage(Msg.Wparam,Msg.LParam);
  Msg.result:=0;
end;

procedure TAexpert.WmWizzardColor(Var Msg:TMessage);
begin
  Wizard1.ColorFade:=Tcolor(msg.Wparam);
  Wizard1.Color:=TColor(Msg.Lparam);
  Msg.result:=0;
end;

procedure TAexpert.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  (* IF modalResult=MrOK then
   sendMessage(Application.MainForm.handle,WM_TOBRFORM,0,FNouvelItem); *)
end;

function TAexpert.Confirme (St: String): BOOLEAN;
begin
  Result := ObjetsStatutLib.Confirme(st);
end;

function TAexpert.CompleteCodeHuitLettres (St: String): String;
begin
  Result := PadChRightStr(St,'0',8);
end;

procedure TAexpert.FormShow(Sender: TObject);
begin
  IniManager.Open;
//  IniManager.InitOwnerForm;
  if WindowState <> wsMinimized then
    AnimateDialog(GetSourceCtrlBounds, BoundsRect);
end;

procedure TAexpert.FormDestroy(Sender: TObject);
begin
  if compareText (IniManager.NomSection ,'Aexpert') = 0 then
     IniManager.NomSection := self.ClassName;
  IniManager.SaveOwnerForm;
  IniManager.Close;
end;

procedure TAexpert.FormHide(Sender: TObject);
begin
  if WindowState <> wsMinimized then
    AnimateDialog(BoundsRect, GetSourceCtrlBounds);
end;

function TAexpert.GetSourceCtrlBounds: TRect;
begin
//  Assert(Assigned(fSourceCtrl));
  if fSourceCtrl = nil then exit;
  Result.TopLeft := fSourceCtrl.ClientToScreen(Point(0, 0));
  Result.BottomRight := fSourceCtrl.ClientToScreen(
    Point(fSourceCtrl.Width, fSourceCtrl.Height)
  );
end;

procedure TAexpert.AnimateDialog(const Src, Dest: TRect);
begin
//  DrawAnimatedRects(Handle, IDANI_CAPTION, Src, Dest);
end;

end.
