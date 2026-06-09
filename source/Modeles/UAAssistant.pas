{ 01/08/2005 18:59:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit UAAssistant;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IniManager, JvWizard, JvWizardRouteMapNodes, JvExControls,
  JvComponent,UMessages,UMessagesDialogs;

type
  TAssistant = class(TForm)
    Wizard: TJvWizard;
    RouteMap: TJvWizardRouteMapNodes;
    IniManager: TIniManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
    { Déclarations privées }
    FConfirmCancel : boolean;
  protected
    function UpperTouch(Key:char):char;
    procedure InterpreteMessage(Wparam,Lparam:Longint); Virtual;
    procedure WmToExpert(Var Msg:TMessage);Message WM_TOEXPERT;
    function Confirme (st : string) : boolean;
    function CompleteCodeHuitLettres (St:string) : string;
  public
    { Déclarations publiques }
    property ConfirmCancel : boolean read FConfirmCancel write FConfirmCancel;
    procedure SetPagesVisibles(NumPages : array of integer; value : boolean);
  end;



implementation

{$R *.dfm}

uses
  CtnSysTools,ObjetsStatutLib;

procedure TAssistant.FormCreate(Sender: TObject);
begin
//  Wizard.Title:=Caption;
  ConfirmCancel := true;
  if compareText (IniManager.NomSection ,'Assistant') = 0 then
     IniManager.NomSection := self.ClassName;
  IniManager.Open;
  IniManager.InitOwnerForm;
end;

procedure TAssistant.FormDestroy(Sender: TObject);
begin
  if compareText (IniManager.NomSection ,'Assistant') = 0 then
     IniManager.NomSection := self.ClassName;
  IniManager.SaveOwnerForm;
  IniManager.Close;
end;

procedure TAssistant.InterpreteMessage(Wparam,Lparam:Longint);
begin
end;

procedure TAssistant.SetPagesVisibles(NumPages : array of integer; value : boolean);
var
  i,NumPage:Integer;

begin
  for i := 0 to wizard.PageCount-1 do
    Wizard.Pages[i].Visible := not value;

  for i:=Low(NumPages) to high(NumPages) do
  begin
    NumPage := NumPages[i];
    if (NumPage>0) and (NumPage<= Wizard.PageCount) then
        Wizard.Pages[numpage].Visible := value;
  end;
end;

procedure TAssistant.WmToExpert(Var Msg:TMessage);
begin
  InterpreteMessage(Msg.Wparam,Msg.LParam);
  Msg.result:=0;
end;

function TAssistant.Confirme (St: String): BOOLEAN;
begin
  Result := ObjetsStatutLib.Confirme(st);
end;

function TAssistant.CompleteCodeHuitLettres (St: String): String;
begin
  Result := PadChRightStr(St,'0',8);
end;

function TAssistant.UpperTouch(Key:char):char;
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

end.
