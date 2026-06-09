{ 27/03/2018 01:06:18 (GMT+2:00) > [sysdba] checked in   }
{ 01/06/2016 23:32:24 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/06/2016 23:29:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/11/2014 22:51:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.62)  }
{ 13/05/2012 21:13:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/07/2010 19:18:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 16/03/2006 18:50:42 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2005 11:27:12 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 16:02:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 27/06/2003 14:35:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
unit UADetForm;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,Umessages,UMAP,
  Grids, DBGrids,
  dbgridsVert, dbGridVertPlus,UMessagesDialogs,
//  Informations,
  IniManager,UAForm,CtnConsts,Constantes;

type
  TADetSimple = class(TAForm)
    Bord: TPanel;
    Commandes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    btnCouper: TToolButton;
    btnCopier: TToolButton;
    btnColler: TToolButton;
    Skriv: TToolButton;
    VoirTexte: TToolButton;
    Wizard1: TWizard;
    Indic: TLabel;
    DBText1: TDBText;
    IniManager: TIniManager;
    procedure FormShow(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);{0,1,2}
    Procedure OnCtnObjectChange(Sender:TObject;Status:Byte);
    procedure btnCouperClick(Sender: TObject);
    procedure btnCopierClick(Sender: TObject);
    procedure btnCollerClick(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Wizard1DblClick(Sender: TObject);
  private
    FasChild:Boolean;
    FtempParent:TWinControl;
    FLectureSeule:Boolean;
    FisCloturedAssay:Boolean;
    fFormatfiche : TformatFiche;
    procedure PostGrid (aPArent : TComponent);
  protected
    FActiveHandle : THandle; //pour copier coller
    ////http://WWW.Xapware.com
    procedure CreateParams (var Params:TCreateParams); override;
    procedure Loaded; override;
    //Itb
    function getCanModify:Boolean; virtual;
    procedure SetLectureSeule (Value : boolean); virtual;
    function GetLectureSeule : Boolean; virtual;
    procedure InterpreteMessage (WParam,Lparam:Longint); virtual;
    //messages
    procedure CapteMessage (var msg:TMessage); message WM_ToDetForm;
    procedure wmSetLectureSeule (var Msg:TMessage); message WM_SetLectureSeule;
    procedure WMEnterControl (var Msg : TMessage); message WM_EnterControl;
    function GetModified : boolean; virtual;
    procedure ShowOkNoButton (value : boolean);
    procedure SetFormatFiche(const Value: TFormatFiche); virtual;
  public
    { Déclarations publiques}
    constructor Create (AOwner:TComponent); overLoad; override;
    constructor Create (Aowner:TComponent;Aparent:TWinControl); Reintroduce; overload;
    property LectureSeule : boolean read GetlectureSeule write SetLectureSeule;
    property CanModify : boolean read getCanmodify;
    property Modified : boolean read Getmodified;
    property FormatFiche : TFormatFiche read fFormatFiche write SetFormatFiche;
  end;



implementation

{$R *.DFM}

uses
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
  UMadLoc,
{$endif}
{$endif}
  dbGridPlus,HeCtn,db,Consts;

constructor TADetSimple.Create(AOwner: TComponent);
begin
  FasChild := false;
  inherited Create(AOwner);
end;

constructor TADetSimple.Create(AOwner: TComponent; AParent: TWinControl);
begin
  FasChild := true;
  FTempParent := AParent;
  inherited Create (AOwner);
end;

procedure TADetSimple.FormDestroy(Sender: TObject);
begin
  IniManager.Close;
end;

procedure TADetSimple.FormShow (Sender: TObject);
begin
  IniManager.Open;
  btnCopier.Enabled := true;  //Copier tjours actif
  VoirTexte.Enabled := true; //Crayontexte tj actif
  if (Parent is TTabsheet) Then
     begin
       LectureSeule := (Parent.Owner as TADetSimple).FLectureSeule;
       SendMessage (Self.handle,WM_TODETFORM,WpCacheCommandes,0);
     end
   else
     LectureSeule := true;
  Indic.Left := Commandes.left+Commandes.Width+3;
  DBtext1.Left := Indic.Left+Indic.Width+3; //position
end;

function TADetSimple.GetModified : boolean;
begin
  Result := true;
end;

procedure TADetSimple.OnCtnObjectChange (Sender:TObject; Status:Byte);
begin
  if LectureSeule then exit;
  if Status > 0 then
     NO.Enabled := true;
end;

procedure TADetSimple.OKClick(Sender: TObject);
begin
// Prend le focus et fait quitter le controle actif
  PostGrid (self);
  Perform (WM_NEXTDLGCTL,0,0);

  SendMessage(Application.mainForm.handle,WM_DECOLLE,WpLectureSeule,0);
end;

procedure TADetSimple.PostGrid (aParent : TComponent);
var
  i : integer;
  o : Tcomponent;

begin
  for i := 0 to aParent.componentcount-1 do
  begin
    o := aParent.components[i];
    if o is TDBControlGrid then
       begin
         TDBControlGrid(o).EndEdit;
         if TDBControlGrid(o).Datasource <> nil then
            if TDBControlGrid(o).Datasource.dataset is TCtnDataset then
               if TDBControlGrid(o).Datasource.dataset.State in [dsEdit,dsInsert] then
                  TDBControlGrid(o).Datasource.dataset.Post;
       end
     else
    if o is TDBControlGridVert then
       begin
         TDBControlGridVert(o).EndEdit;
         if TDBControlGridVert(o).Datasource <> nil then
            if TDBControlGridVert(o).Datasource.dataset is TCtnDataset then
               if TDBControlGridVert(o).Datasource.dataset.State in [dsEdit,dsInsert] then
                  TDBControlGridVert(o).Datasource.dataset.Post;
       end
     else
    if o is TFrame then
       PostGrid(o)
     else
    if o is TForm then
       PostGrid(o);
  end;
end;
procedure TADetSimple.NOClick(Sender: TObject);
begin
  Perform (WM_NEXTDLGCTL,0,0);
  if LectureSeule then exit;
  if sender is TToolButton then
     if (Sender as TToolButton).Name='NO' then
        begin  //Ne pas oublier d'actualiser FModified selon les objets dans la Descendance
          if Modified then
             begin
               if MessageDlg(SBoutonNO,Mtconfirmation, [mbYes, mbNo], 0)<>MrYes then
                  Abort;
             end;
        end;
  SendMessage (Application.MainForm.Handle,WM_DECOLLE,WpLectureSeule,0);
end;


{ TRT DES MESSAGES}
procedure TAdetSimple.InterpreteMessage(Wparam,LParam:Longint);
begin
     {à compléter ds la descendance}
end;

procedure TADetSimple.CapteMessage (var msg:TMessage);
begin
  case msg.Wparam of
   WpCloture :
     begin
       Skriv.ImageIndex := Cst_IMGCADENASFERME;
       FIsCloturedAssay := true;
     end;
   WpNoCloture :
     begin
       Skriv.ImageIndex := CST_IMGMODIFIER;
       FIsCloturedAssay := false;
     end;
   WpCacheCommandes :
     begin
       OK.Visible := false;
       NO.Visible := false;
       Skriv.Visible := false;
       btnCouper.visible := false;
       btnCopier.visible := false;
       btnColler.visible := false;
       Indic.Left := Commandes.left + Commandes.Width;;
       DBtext1.Left := Indic.Left+Indic.Width+3;
     end;
  WpMontreCommandes :
     begin
       Commandes.Visible := true;
       Indic.Left := Commandes.left+Commandes.Width+3;
       DBtext1.Left := Indic.Left+Indic.Width+3; //position
     end;
  end;
  UpDate;
  InterpreteMessage(msg.Wparam,msg.LParam); //Override possible
  msg.result := 0;
end;

procedure TADetSimple.ShowOkNoButton (value : boolean);
begin
  SKriv.Visible := value;
  OK.Visible := value;
  NO.Visible := value;
  if Value then
     Indic.Left := Commandes.left+Commandes.Width+3
   else
     Indic.Left := Commandes.left+Commandes.Width;
   DBtext1.Left := Indic.Left+Indic.Width+3; //position
end;

procedure TADetSimple.SetLectureSeule (value: boolean);
begin
   //Contrôles communs
  if not CanModify then
     begin
       Value := true; //Lecture seule imposée
       SKriv.Visible := false;//Btn crayon
       OK.Visible := false;
       NO.Visible := false;  //valider interdit
       btnCouper.Visible := false;
       btnColler.Visible := false; //Couper coller interdit
       Indic.Left := Commandes.left + Commandes.Width;;
       DBtext1.Left := Indic.Left+Indic.Width+3;
     end
   else
     begin
       ShowOkNoButton (true);
       ok.Enabled := not value;
       No.enabled := not value;
       Skriv.enabled := Value;  //descendants gèrent les autres ctrls (Grilles usw)
       btnCouper.enabled := not value;
       btnColler.enabled := not value;
     end;
  FLectureSeule := Value;
   //Surcharger ici pour les Contrôles propres aux descendants
  IniManager.SetReadOnly (value);
end;

procedure TADetSimple.btnCouperClick(Sender: TObject);
begin
  SendMessage (FActiveHandle,WM_CUT,0,0);
end;

procedure TADetSimple.btnCopierClick(Sender: TObject);
begin
  SendMessage (FActiveHandle,WM_COPY,0,0);
end;

procedure TADetSimple.btnCollerClick(Sender: TObject);
begin
  SendMessage (FActiveHandle,WM_PASTE,0,0);
end;

procedure TADetSimple.SkrivClick(Sender: TObject);
begin
  if Skriv.ImageIndex = 2 then
     begin
       MessageDlg (SEssaiCloture,MtWarning,[MbOK],0);
       exit;//Ne fait rien
     end
  else
    begin
      SendMessage (Application.MainForm.Handle,WM_DECOLLE,WpReadWrite,0);
      SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpReadWrite,0);
    end;
end;

procedure TADetSimple.VoirTexteClick(Sender: TObject);
begin
  if not LectureSeule then
     begin
       if MessageDlg('Vous devez d''abord valider',mtConfirmation,
                    [mbYes,MbCancel],0)=mrYes then
          SendMessage(Application.Mainform.Handle,WM_TODETFORM,WpValidate,0)
       else
         SendMessage(Application.Mainform.Handle,WM_TODETFORM,WpCancel,0);
     end;
{$ifdef AppliHector}
{$ifndef UseSoapOnly}
  SendMessage(Application.MainForm.Handle,WM_SHOWEDITEURMODAL,Longint(MadLoc.Loc.IdentObj),Longint(MadLoc.Loc.IdObjLOC));
{$endif}
{$endif}
end;


function TADetSimple.GetCanModify: Boolean;
begin   //fction surchargeable ds les descendants
  Result := true;//Par défaut, une fiche est modifiable par tous
end;//Fct: voir si l'utilisateur peut modifier

procedure TADetSimple.wmSetLectureSeule(var Msg: TMessage);
begin
  if Msg.Wparam = WpLectureSeule Then
     SetLectureSeule (true)
   else
     SetLectureSeule (false);
  Msg.result:=0;
end;

procedure TADetSimple.Wizard1DblClick(Sender: TObject);
begin
  inherited;
  showMessage(self.classname);
end;

procedure TADetSimple.WMEnterControl (var Msg : TMessage);
begin
  FActiveHandle := THandle(Msg.LParam);
end;

function TADetSimple.GetLectureSeule : boolean;
begin 
  if (Parent is TTabSheet) then //Ont des enfants sur des tabSheet : (DetLOC,FormAzote...)
     begin// Si posé sur une fenêtre=> LectureSeule de cette fenetre et ainsi de suite
       if (Parent.Owner is TADetSimple) then //Fenêtres imbriquées=>1 seule commande
          Result := (Parent.Owner as TaDetSimple).LectureSeule //Récursif
        else
          result := FlectureSeule;
     end
   else
     result := FlectureSeule;
end;

//delphi informant
procedure TADetSimple.Loaded;
begin
  inherited;
  if FAsChild Then
     begin
       Align:=AlClient;
       BorderStyle:=BsNone;
       BorderiCons:=[];
       Parent:=FTempParent;
       Position:=PoDefault;
     end;
end;

procedure TAdetSimple.CreateParams(var Params: TCreateParams);
begin
  inherited createParams(Params);
  if FasChild then
     Params.Style:=params.Style or WS_CHILD;
end;

procedure TADetSimple.SetFormatFiche(const Value: TFormatFiche);
begin
   if fFormatFiche=value then exit;
   case value of
     tfGrand :
      SendMessage (Application.MainForm.Handle,WM_SETARRANGEMENT,0,9);
     tfpetit :
      SendMessage (Application.MainForm.Handle,WM_SETARRANGEMENT,0,4);
   end;
(*
    tfReceptacle:
      begin   //format réceptacle
        if not Assigned(DetailInfoForm) then exit;
        DetailInfoForm.Parent := Application.mainForm;
      end;
*)
  fFormatFiche := Value;
end;

end.
