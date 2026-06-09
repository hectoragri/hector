unit Unit1;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,Umessages,UMAP,
  Grids, DBGrids, dbgridsVert, dbGridVertPlus,UMessagesDialogs,Informations,
  IniManager,UAForm;

type
  TDetOIR = class(TAForm)
    Bord: TPanel;
    Commandes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    Toolbutton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    Skriv: TToolButton;
    VoirTexte: TToolButton;
    IniManager: TIniManager;
    Wizard1: TWizard;
    Indic: TLabel;
    DBText1: TDBText;
    procedure FormShow(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);{0,1,2}
    Procedure OnCtnObjectChange(Sender:TObject;Status:Byte);
    procedure Toolbutton1Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  private
     FasChild:Boolean;
     FtempParent:TWinControl;
     FLectureSeule:Boolean;
     FisCloturedAssay:Boolean;
  PROTECTED
     FModified:Boolean;
     MyHandle:THandle; //pour copier coller
    ////http://WWW.Xapware.com
     Procedure CreateParams(Var Params:TCreateParams); Override;
     Procedure Loaded;OVerride;
    //Itb
    Function getCanModify:Boolean;Virtual;
    Procedure SetLectureSeule(Value:BOOLEAN); Virtual;
    Function GetLectureSeule:Boolean;virtual;
    PROCEDURE InterpreteMessage(WParam,Lparam:Longint);Virtual;
    //messages
    PROCEDURE CapteMessage(VAR msg:TMessage);Message WM_TODETFORM;
    PROCEDURE wmSetLectureSeule(Var Msg:TMessage);Message WM_SETLECTURESEULE;

  public
    { Déclarations publiques}
    Constructor Create(AOwner:TComponent);OverLoad;Override;
    Constructor create(Aowner:TComponent;Aparent:TWinControl);Reintroduce;Overload;
    Property LectureSeule:Boolean read GetlectureSeule Write SetLectureSeule;
    Property CanModify:Boolean read getCanmodify;
    Property Modified:Boolean read Fmodified write FModified;
  end;



implementation

{$R *.DFM}

USES Consts,UMAD;

constructor TDetOIR.Create(AOwner: TComponent);
begin
  FasChild:=False;
  Inherited Create(AOwner);
end;

constructor TDetOIR.Create(AOwner: TComponent; AParent: TWinControl);
begin
  FasChild:=True;
  FTempParent:=aParent;
  inherited create(AOwner);
end;


Procedure TDetOIR.OnCtnObjectChange(Sender:TObject;Status:Byte);
BEGIN
  IF LectureSeule THEN EXIT;
  IF Status>0 THEN
  NO.Enabled:=TRUE;
END;

procedure TDetOIR.OKClick(Sender: TObject);
begin
   SendMessage(Application.mainForm.handle,WM_DECOLLE,WpLectureSeule,0);
end;

procedure TDetOIR.NOClick(Sender: TObject);
begin
  IF lectureseule then EXIT;
  If sender is TToolButton then
     if (Sender as TToolButton).Name='NO' then
        begin  //Ne pas oublier d'actualiser FModified selon les objets dans la Descendance
          if FModified then
             begin
               if MessageDlg(LoadResstring(@SBoutonNO),Mtconfirmation, [mbYes, mbNo], 0)<>MrYes then
                  ABORT;
               
             end;
        end;
  sendmessage(Application.mainForm.handle,WM_DECOLLE,WpLectureSeule,0);
end;


procedure TDetOIR.FormShow(Sender: TObject);
begin
  IniManager.Open;
  FModified := true;
  ToolButton2.Enabled:=True;  //Copier tjours actif
  VoirTexte.Enabled:=True; //Crayontexte tj actif
  IF (parent is TTabsheet) Then
     Begin
        LectureSeule:=(Parent.Owner as TADetSimple).FLectureSeule;
        SendMessage(Self.handle,WM_TODETFORM,WpCacheCommandes,0);
     end
       else LectureSeule:=TRUE;
  Indic.Left:=Commandes.left+Commandes.Width+3;
  DBtext1.Left:=Indic.Left+Indic.Width+3; //position
end;


{ TRT DES MESSAGES}
PROCEDURE TDetOIR.InterpreteMessage(Wparam,LParam:Longint);
BEGIN
     {à compléter ds la descendance}
END;

PROCEDURE TDetOIR.CapteMessage(Var msg:TMessage);
BEGIN
  case msg.Wparam of
   WpCLOTURE :
     Begin
       Skriv.ImageIndex:=Cst_IMGCADENASFERME;
       FIsCloturedAssay:=TRUE;
      // Bord.Enabled:=FALSE;
     End;
   WpNOCLOTURE :
     Begin
     //  Bord.Enabled:=TRUE;
       Skriv.ImageIndex:=CST_IMGMODIFIER;
       FIsCloturedAssay:=False;
     End;
   WpCACHECOMMANDES :
     begin
        //Commandes.Visible:=False;
       OK.Visible:=False;
       NO.Visible:=False;
       Skriv.Visible:=False;
       ToolButton1.visible:=False;
       ToolButton2.visible:=False;
       ToolButton3.visible:=False;
       Indic.Left:=Commandes.left+Commandes.Width;;
       DBtext1.Left:=Indic.Left+Indic.Width+3;
     end;
  WpMONTRECOMMANDES :
     Begin
       Commandes.Visible:=True;
       Indic.Left:=Commandes.left+Commandes.Width+3;
       DBtext1.Left:=Indic.Left+Indic.Width+3; //position
     End;
  end;
  InterpreteMessage(msg.Wparam,msg.LParam); //Override possible
  msg.result := 0;
  UpDate;
END;

procedure TDetOIR.Toolbutton1Click(Sender: TObject);
begin
  IF myHandle<>0 Then
     SendMessage(MyHandle,WM_CUT,0,0);
end;

procedure TDetOIR.ToolButton2Click(Sender: TObject);
begin
  IF myHandle<>0 Then
  SendMessage(MyHandle,WM_COPY,0,0);
end;

procedure TDetOIR.ToolButton3Click(Sender: TObject);
begin
  IF myHandle<>0 Then
  SendMessage(MyHandle,WM_PASTE,0,0);
end;

procedure TDetOIR.SkrivClick(Sender: TObject);
begin
  IF Skriv.ImageIndex=2 then
     Begin
       MessageDlg(LoadResString(@SEssaiCloture),MtWarning,[MbOK],0);
       EXIT;//Ne fait rien
     End
  Else
    SendMessage(Application.MainForm.Handle,WM_DECOLLE,WpReadWrite,0);
end;

procedure TDetOIR.VoirTexteClick(Sender: TObject);
begin
  IF LectureSeule=False Then
     Begin
       IF MessageDlg('Vous devez d''abord valider',mtConfirmation,
                    [mbYes,MbCancel],0)=mrYes then
          SendMessage(Application.Mainform.Handle,WM_TODETFORM,WpValidate,0)
       else
         SendMessage(Application.Mainform.Handle,WM_TODETFORM,WpCancel,0);
     End;
  SendMessage(Application.MainForm.Handle,WM_SHOWRECEPFORM,Longint(Mad.Loc.identObj),Longint(Mad.Loc.IdObjLOC));
end;

procedure TDetOIR.SetLectureSeule(Value: BOOLEAN);
begin //IF Value=True then lectureseule=TRUE!
   //Contrôles communs
  IF Not CanModify then
     Begin
       Value:=TRUE; //Lecture seule imposée
       SKriv.Visible:=False;//Btn crayon
       OK.Visible:=False;
       NO.Visible:=False;  //valider interdit
       toolbutton1.Visible:=FALSE;
       ToolButton3.Visible:=FALSE; //Couper coller interdit
     End
   else
     begin
       ok.Enabled:=Not value;
       No.enabled:=Not value;
       Skriv.enabled:=Value;  //descendants gèrent les autres ctrls (Grilles usw)
       toolbutton1.enabled:=Not value;
       ToolButton3.enabled:=Not value;
     end;
  FLectureSeule:=Value;
   //Surcharger ici pour les Contrôles propres aux descendants
  IniManager.SetReadOnly (value);
end;

function TDetOIR.GetCanModify: Boolean;
begin   //fction surchargeable ds les descendants
  Result:=TRUE;//Par défaut, une fiche est modifiable par tous
end;//Fct: voir si l'utilisateur peut modifier

procedure TDetOIR.wmSetLectureSeule(var Msg: TMessage);
begin
  If Msg.Wparam=WpLectureSeule Then
     sETLectureSeule(True)
   else
     SetLectureSeule(FALSE);
     Msg.result:=0;
end;

Function TDetOIR.GetLectureSeule:Boolean;
begin //provisoire
    If (Parent Is TTabSheet) then //Ont des enfants sur des tabSheet : (DetLOC,FormAzote...)
    begin// Si posé sur une fenêtre=> LectureSeule de cette fenetre et ainsi de suite
      If (parent.Owner is TADetSimple) Then //Fenêtres imbriquées=>1 seule commande
      Result:=(Parent.Owner as TaDetSimple).LectureSeule;//Récursif
    End
    else result:=FlectureSeule;
end;

procedure TDetOIR.FormDestroy(Sender: TObject);
begin
  IniManager.Close;
end;

//delphi informant
procedure TDetOIR.Loaded;
begin
   Inherited;
   IF FAsChild Then
   begin
     align:=AlClient;
     BorderStyle:=BsNone;
     BorderiCons:=[];
     parent:=FTempParent;
     Position:=PoDefault;
   end;
end;

 procedure TDetOIR.CreateParams(var Params: TCreateParams);
 begin
   inherited createParams(Params);
   If FasChild then
   Params.Style:=params.Style or WS_CHILD;
 end;

end.
