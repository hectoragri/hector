{ 26/03/2018 19:32:18 (GMT+2:00) > [sysdba] checked in   }
unit UAmain;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
  actnList,db,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ExtCtrls, PanelManager, ComCtrls, ToolWin,UMessages,PageControlEx,
  UMessagesDialogs,UAForm,
  gfglTimeEstimator, dfsStatusBar, JvExExtCtrls, JvNetscapeSplitter;

type
  TAMain = class(TForm)
    PC: TPageControlEx;
    BROWSE: TTabSheet;
    RECEPTACLE: TPanel;
    PanelGroupeBrTV: TPanel;
    PanelDetail: TPanel;
    PanelManager: TPanelManager;
    PanelTreeView: TPanel;
    PanelBrowser: TPanel;
    Action: TdfsStatusBar;
    VertSplitter: TJvNetscapeSplitter;
    HorSplitter: TJvNetscapeSplitter;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
  protected
    {Pages Classeur}
    FSaisieEnCours : boolean;
    NbEditeurs : Integer;
    BrForm : TForm;
    DetForm : TForm; //forms posés
    TS : array [0..10] of TTabsheet;

    {Messages}
    procedure WmSysCommand (var msg : twmsyscommand); message wm_syscommand;
    procedure WmGereLectureSeule (var Msg:TMessage); message WM_DECOLLE; {Gère les ReadOnly}
    procedure WMToMainForm (var Msg : TMessage); message WM_TOMainFORM;
    procedure WmTodetForm (var Msg:TMessage); message WM_TODETFORM; {Peut Capter 1 message de Br et renvoyer vers Det}
    procedure WmToBrForm (var Msg:TMessage); message WM_TOBRFORM; {Peut Capter 1 message de Det et renvoyer vers Br}
    procedure WmSetArrangement (var Msg:TMessage); message WM_SETARRANGEMENT;
    procedure WmMessageTravail (var Msg:TMessage); message WM_MESSAGETRAVAIL;
    procedure WmMessageProgressBar (var Msg:TMessage); message WM_MESSAGEPROGRESSBAR;
    procedure WmMessageTransfertBar (var Msg:TMessage); message WM_MESSAGETransfertBAR;
    procedure WMDrawClipboard(var Msg: TMessage) ; message WM_DRAWCLIPBOARD;
    procedure WMChangeCBChain(var Msg: TMessage) ; message WM_CHANGECBCHAIN;
    {Gestion fenêtres}
    procedure LibereDetail;
    procedure LibereBrowse;
    procedure PoseSurBrowse (F1:TAFormClass); virtual;
    procedure PoseSurDetail (F1:TAformClass); virtual;
    procedure PoseFenetres (F1,F2:TAFormClass); virtual;
    function  AttacheCloneSurParent(F: TAFormClass; Parent: TWinControl;leBR: boolean=false):Tform; virtual;
    {Relatif organisation générale de MAIN}
    procedure ChangeConformation;
    procedure SetArrangement (Value:Integer);
    procedure AjoutePageClasseur (Fiche:TForm);
    procedure RetirePageClasseur;
    procedure RetireToutesPages;
    {Accessoires}
    function Question (St : string) : boolean;
  public
    { Déclarations publiques}
    NextInChain : THandle;
    function CheckClipboard (Format: Word=cf_text) : boolean;
  private
    TimeEstimator : TgfglTimeEstimator;
    procedure MessageAction (NumPanel : integer; msg : string);

end;

implementation

uses
  CtnConsts,ClipBrd,ControlTools,CtnSysTools,Constantes,IniFiles,USplash;

{$R *.DFM}

(*
procedure TrimAppMemorySize;
var
  MainHandle : THandle;
begin
  try
    MainHandle := OpenProcess(PROCESS_ALL_ACCESS, false, GetCurrentProcessID) ;
    SetProcessWorkingSetSize(MainHandle, $FFFFFFFF, $FFFFFFFF) ;
    CloseHandle(MainHandle) ;
  except
  end;
  Application.ProcessMessages;
end;

function SecondsIdle: DWord;
var
   liInfo: TLastInputInfo;
begin
   liInfo.cbSize := SizeOf(TLastInputInfo) ;
   GetLastInputInfo(liInfo) ;
   Result := (GetTickCount - liInfo.dwTime) DIV 1000;
end;
procedure TForm1.Timer1Timer(Sender: TObject) ;
begin
   Caption := Format('System IDLE last %d seconds', [SecondsIdle]) ;
end;

*)

procedure TAMain.FormCreate(Sender: TObject);
var
  FIniSettings : TInifile;
  LiValue : longint;

const
   CNotFound=-1;

begin
{$ifdef UseGnuGetText}
  TP_GlobalIgnoreClassProperty(TAction,'Category');
  TP_GlobalIgnoreClassProperty(TControl,'HelpKeyword');
  TP_GlobalIgnoreClassProperty(TNotebook,'Pages');
  TP_GlobalIgnoreClassProperty(TControl,'ImeName');
  TP_GlobalIgnoreClass(TFont);
  TP_GlobalIgnoreClassProperty(TField,'DefaultExpression');
  TP_GlobalIgnoreClassProperty(TField,'FieldName');
  TP_GlobalIgnoreClassProperty(TField,'KeyFields');
  TP_GlobalIgnoreClassProperty(TField,'DisplayName');
  TP_GlobalIgnoreClassProperty(TField,'LookupKeyFields');
  TP_GlobalIgnoreClassProperty(TField,'LookupResultField');
  TP_GlobalIgnoreClassProperty(TField,'Origin');
  TP_GlobalIgnoreClass(TParam);
  TP_GlobalIgnoreClassProperty(TFieldDef,'Name');

  TranslateComponent(self);
{$endif}
//  GradientCaption.FormCaption := GetAppCaption;
  NbEditeurs := 0;
  PanelManager.LoadSettings;//from ini
  NextInChain := SetClipboardViewer(Handle) ;
  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      ColorGrid := ReadInteger(stColors,stColorGrid,ColorGrid);
      ColorInfoList := ReadInteger(stColors,stColorInfoList,ColorInfoList);

      self.Left := ReadInteger(stPosition,stMainLeft,self.Left);
      self.Top := ReadInteger(stPosition,stMainTop,self.Top);

 //   LiValue := ReadInteger(name,stGauche,cNotFound);
    liValue := ReadInteger(stPosition,stMainLeft,cNotFound);
    if livalue = cNotFound then
       begin
         self.Position := poDesktopCenter;
       end
     else
       begin
         self.Position := poDesigned;
         self.Left := ReadInteger(stPosition,stMainLeft,self.Left);
         self.Top := ReadInteger(stPosition,stMainTop,self.Top);
         self.Width := ReadInteger(stPosition,stMainWidth,self.Width);
         self.Height := ReadInteger(stPosition,stMainHeight,self.Height);
       end;
    end;
  finally
    FIniSettings.Free;
  end;

  case OSType of
    OSWin95 :
      begin
        ColorGrid := clWhite;
        ColorInfoList := clWhite;
      end;
    OSWin98 :
      begin
        ColorGrid := clBtnFace;
        ColorInfoList := Color1;
      end;
    OSWinNT :
      begin
        ColorGrid := Color5;
        ColorInfoList := Color1;
      end
    else
      begin
        ColorGrid := clWhite;
        ColorInfoList := clWhite;
      end;
  end;
end;

procedure TAMain.FormDestroy(Sender: TObject);
var
  FIniSettings : TInifile;

begin
  FIniSettings := TIniFile.Create(IniFileName);
  try
    with FIniSettings do
    begin
      WriteInteger(stColors,stColorGrid,ColorGrid);
      WriteInteger(stColors,stColorInfoList,ColorInfoList);

      WriteInteger(stPosition,stMainLeft,Application.MainForm.Left);
      WriteInteger(stPosition,stMainTop,Application.MainForm.Top);
      WriteInteger(stPosition,stMainWidth,Application.MainForm.Width);
      WriteInteger(stPosition,stMainHeight,Application.MainForm.Height);
    end;
  finally
    FIniSettings.Free;
  end;
  PanelManager.SaveSettings;
  ChangeClipboardChain(Handle, NextInChain) ;
end;

function TAMain.CheckClipboard (Format: Word=cf_text) : boolean;
begin
 result := Clipboard.HasFormat(format);
end;

procedure TAMain.WMDrawClipboard(var Msg:TMessage) ;
begin
(*
 if Clipboard.HasFormat(cf_text) then
 begin
  Memo1.Lines.Clear;
  Memo1.PasteFromClipboard
 end
 else
 begin
  //do something with other clipboard formats
 end;
 *)

 //pass the message on to the next window
 if NextInChain <> 0 then
  SendMessage(NextInChain, WM_DrawClipboard, 0, 0)
end;

procedure TAMain.WMChangeCBChain(var Msg: TMessage) ;
var
  Remove, Next: THandle;

begin
  Remove := Msg.WParam;
  Next := Msg.LParam;
 with Msg do
  if NextInChain = Remove then
   NextInChain := Next
  else if NextInChain <> 0 then
   SendMessage(NextInChain, WM_ChangeCBChain, Remove, Next)
end;

{Messages concernant les coordinations Readonly}
procedure TAMain.WmGereLectureSeule (var Msg:TMessage);
begin
  case Msg.Wparam of
  WpReadWrite:
    begin
      PanelTreeView.Enabled := false;
      PanelBrowser.Enabled := false;
      if BrForm <> nil then
         SendMessage (BrForm.handle,WM_DISABLETOOLBAR,0,LpDisableToolBtns); //couleurs ToolButtons Browser
      if detForm <> nil then
         SendMessage (detForm.Handle,WM_SetLectureSeule,WpReadWrite,0);//Active saisie
      FSaisieEnCours := true;
    end;
  WpLectureSeule:
    begin
      PanelTreeView.Enabled := true;
      PanelBrowser.enabled := true;
      if BrForm <> nil then
         SendMessage (BrForm.handle,WM_DisableToolbar,0,LpEnableToolBtns); //couleurs ToolButtons Browser
      if detForm <> nil then
         SendMessage (detForm.Handle,WM_SetLectureSeule,WpLectureSeule,0);//Active saisie
      FSaisieEnCours := false;
    end;
  end;//case of
  msg.Result := 0;
end;

//relais vers DetForm
procedure TAmain.WmTodetForm (var Msg:TMessage);
begin
  if Assigned(DetForm) then
     Msg.Result := SendMessage(DetForm.handle,Msg.msg,Msg.Wparam,Msg.Lparam);
end;

procedure TAMain.WMToMainForm (var Msg : TMessage);
begin
  case msg.WParam of
    wpActiveHistoryList :
      begin
        msg.Msg := wm_todetform;
        WmToDetForm (msg);
        msg.Msg := wm_tobrform;
        wmToBrForm(msg);
      end;
  end;
  inherited;
end;

procedure TAmain.WmToBrForm (var Msg:TMessage);
begin
  if Assigned (BrForm) then
     Msg.Result := Sendmessage(BrForm.handle,Msg.msg,Msg.Wparam,Msg.Lparam);
end;

procedure TAMain.WmMessageTravail (var Msg:TMessage);
begin
  if Msg.LParam = 0 then
     MessageAction (Msg.WParam,'')
   else
     MessageAction (Msg.WParam,string (Msg.LParam));
end;

procedure TAMain.WmMessageProgressBar (var Msg:TMessage);
begin
  if csDestroying  in self.ComponentState then exit;
  case msg.WParam of
    wpActive :
      begin
(*
       if TimeEstimator = nil then
           TimeEstimator := TgfglTimeEstimator.Create (self);
        TimeEstimator.Start;
        TimeEstimator.Position := 0;
*)
        Action.Panels[cSBProgressBar].GaugeAttrs.Position := 0;
        Action.Panels[cSBProgressBar].PanelType := sptGauge;
        Action.Panels[cSBProgressBar].Enabled := true;
      end;
    wpdesactive :
      begin
        Action.Panels[cSBProgressBar].PanelType := sptNormal;
        Action.Panels[cSBProgressBar].Enabled := false;
        if TimeEstimator <> nil then
           begin
             TimeEstimator.Free;
             TimeEstimator := nil;
             MessageAction (cSBInformation,'');
           end;
      end;
    wpShow :
      begin
        Action.Panels[cSBProgressBar].GaugeAttrs.Position := Msg.LParam;
        if TimeEstimator <> nil then
           begin
             TimeEstimator.Position := Msg.LParam;
             MessageAction (cSBInformation, sTempsRestant+TimeEstimator.TimeLeftAsString);
           end;
      end;
  end;
end;

procedure TAMain.WmMessageTransfertBar (var Msg:TMessage);
begin
  if csDestroying  in self.ComponentState then exit;
  case msg.WParam of
    wpActive :
      begin
//        Action.Panels[cSBTransfert].Enabled := true;
      end;
    wpdesactive :
      begin
//        Action.Panels[cSBTransfert].Enabled := false;
      end;
  end;
end;

procedure TAMain.MessageAction (NumPanel : integer; msg : string);
begin
  if csDestroying  in self.ComponentState then exit;
  Action.Panels[NumPanel].Text := Msg;
end;

{Panels}
procedure TAMain.LibereDetail;
begin
  try
   if Assigned(DetForm) then
      begin
        DetForm.Release;
        DetForm := nil;
      end;
  except
  end;
end;

procedure TAmain.LibereBrowse;
begin
  try
   if Assigned (BrForm) then
      begin
        BrForm.Align:=Alnone;
        BrForm.Release;
        BrForm := nil;
      end;
   except
   end;
end;

procedure TAmain.PoseSurDetail(F1 : TAformClass);
var
  DetTmp : TForm;

  function GetInstanceName (aClassName : string) : TForm;
  var
    i : integer;

  begin
    Result := nil;
    for i := 0 to Application.ComponentCount -1 do
    begin
      if Application.Components[i] is TForm then
         begin
           if SameText (Application.Components[i].Classname,aClassName) then
              Result := TForm (Application.Components[i]);
           if Result <> nil then exit;
         end;
    end;
  end;
begin
  try
  if detForm = nil then
     begin
       Enabled := false;
       detTmp := GetInstanceName(F1.ClassName);
       try
         if detTmp <> nil then
            detTmp.Free;
       except
       end;
       DetTmp := F1.Create(Application,PanelDetail);
       LibereDetail;
       DetForm := DetTmp;
       Enabled := true;
     end
   else
  if detForm.ClassType <> F1 then
     begin
       Enabled := false;
       detTmp := GetInstanceName(F1.ClassName);
       try
         if detTmp <> nil then
            detTmp.Free;
       except
       end;
       DetTmp := F1.Create(Application,PanelDetail);
       LibereDetail;
       DetForm := DetTmp;
       Enabled := true;
     end;
  except
  end;
end;

procedure TAmain.PoseSurBrowse (F1:TAFormClass);
var
  BrTmp :TForm;

begin //cas qui sera Inherited=peut servir pour fenêtres delphi ordinaires
  if brForm = nil then
     begin
       Enabled:=False;
       BrTmp := F1.Create(Application,PanelBrowser);
       LibereBrowse;
       BrForm := BrTmp;
       Enabled := True;  //Attention : SHOW géré séparément
     end
   else
  if brForm.ClassType <> F1 then
     begin
       Enabled:=False;
       BrTmp := F1.Create(Application,PanelBrowser);
       LibereBrowse;
       BrForm := BrTmp;
       Enabled := True;  //Attention : SHOW géré séparément
     end;
end;

procedure TAmain.PoseFenetres(F1,F2:TAFormClass);
begin

  PoseSurBrowse(F1);
  PoseSurDetail(F2);

  BrForm.Show;
  DetForm.show;
  Update;
//  SendMessage (BrForm.handle,WM_OpenDataset,0,0);
  PostMessage (BrForm.handle,WM_OpenDataset,0,0);
end;

//Ajt JRO 16.01.12
function TAmain.AttacheCloneSurParent(F:TAFormClass;Parent:TWinControl;leBR:boolean=false):Tform;
var
 frm:Tform;
begin
  if parent.ComponentCount<>0 then exit; //1 seul à la fois
  if (LeBr) then  Frm:=BrForm;//Provisoire : risqué.
  frm := F.Create(Application,Parent);
  frm.Show;
  Update;
  result:=frm;
  self.SetFocus;
  //SendMessage (BrForm.handle,WM_OpenDataset,0,0);
  //PostMessage (BrForm.handle,WM_OpenDataset,0,0);
end;
//Fin Ajt 16.01.12

  {----------Organisation générale Ecran------------------}

procedure TAMain.ChangeConformation;
begin
  Panelmanager.Execute;
end;

procedure TAmain.WmSetArrangement(var Msg:TMessage);
begin
  if (Msg.Wparam=wpZoom) then
     begin
       if PanelManager.Arrangement = 9 then
          SetArrangement(4)
        else
          SetArrangement(9);
       exit;
     end;

  SetArrangement(Msg.LParam);
  Msg.result:=0;
end;

procedure TAmain.setArrangement(Value : Integer);
begin
  if Value = PanelManager.Arrangement then exit;
  with PanelManager do
  begin
    Arrangement := Value;
    Active := false;
    Active := true;
  end;
end;

procedure TAmain.AjoutePageClasseur(Fiche:TForm);
var
 i:Integer;

begin
  I := PC.pageCount;
  if i > 10 then
     begin
       ShowMessage(STooManyPages);
       exit;
     end;
  TS[i] := TTabsheet.Create(Fiche);
  Browse.TabVisible := true;
  TS[i].PageControl := PC;
  PC.Activepage := TS[i];
  TS[i].Name:='TS'+IntToStr(i);
  TS[i].Tag:=i;
  TS[i].Caption := Fiche.Caption;
  TS[i].TabVisible := true;
  Fiche.Parent := TS[i];
  Fiche.caption := TS[i].Caption;
  Fiche.Align := Alclient;
  Fiche.show;
end;

procedure TAmain.RetirePageClasseur;
begin
  UpDate;
  if Pc.PageCount = 2 then
     begin
       Pc.Pages[0].TabVisible := false;
       PC.Pages[0].visible := true;
     end;
end;

procedure TAmain.RetireToutesPages;
var
  i:Integer;

begin
  if PC.pageCount < 2 then exit;
  for i:=1 to PC.PageCount-1 do
    if Assigned(TS[i]) then
       begin
         TS[i].free;
         TS[i] := nil;
       end;
  Browse.TabVisible := false;
end;

procedure TAMain.FormResize(Sender: TObject);
begin  {Ajuste les panels selon proportions choisies ds panelmanager}
  PanelManager.Refresh;
end;

{Accessoires}
function TAmain.Question (St : string) : boolean;
begin
  if MessageDlg(St, mtConfirmation, [mbYes, mbNo], 0) = mrYes then
     Result := true
   else
     Result := false;
end;

procedure TAMain.WmSysCommand (var msg : twmsyscommand);
begin
  if msg.cmdtype = sc_screensave then
     msg.result := -1
   else
     inherited;
end;

end.


