{ 19/09/2003 16:07:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 04/04/2003 17:08:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 04/04/2003 17:08:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$INCLUDE Directives.pas}
unit Usplash;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, StdCtrls, Wizard;

type
  TSplashForm = class(TForm)
    Panel1: TPanel;
    Wizard1: TWizard;
    Jauge: TProgressBar;
    Label1: TLabel;
    Timer: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    Closing : boolean;
    function VerifieLicence : boolean;
    function IsFirstInstance : boolean;
  end;


var
  SplashForm: TSplashForm;

procedure  ProgressSplash (Msg : string);

function GetAppTitle : string;
function GetAppCaption : string; overload;
function GetAppCaption (const ApplicationName : string) : string; overload;
function GetVersion : string; overload;
function GetVersion (const ApplicationName : string): string; overload;
procedure FreeSplash;

implementation

uses
  CtnConsts,CtnSysTools, autoris_registres,Hectn,Registry;

{$R *.DFM}

const
  regNomAuto : string = 'autorisation 2001';
  regCleInstal : string = 'KTHHTIODF';//clé intallation pour démo

  HectorMainCaption = 'HECTOR Windows Version %s    -   Copyright ITB / HE 2003';
  HectorVersion = '6.52p';
  HectorMainTitle = 'Hector Windows %s';
  regAppliHector='Hector 6.xx';
  regCodeAppliHector = 9145;
  regSerieITB = '4578245-45721-789127';

  BilanMainCaption = 'Bilan hydrique Version %s    -   Copyright ITB 2003';
  BilanVersion = '0.99a';
  BilanMainTitle = 'Bilan Hydrique %s';
  regAppliBilan='Bilan hydrique 1.xx';
  regCodeAppliBilan = 9145;

{$ifdef Demo}
  PhotoMainCaption = 'Phot@thèque Windows Version %s  Démo  -   Copyright HE 2003';
{$else}
  PhotoMainCaption = 'Phot@thèque Windows Version %s    -   Copyright HE 2003';
{$endif}
  PhotoVersion = '2.99u';
  PhotoMainTitle = 'Phot@thèque Windows %s';
  regAppliPhoto='Phot@thèque 2.xx';
  regCodeAppliPhoto = 9185;

  InternetMainCaption = 'Web@thèque - Gestion Internet Version %s    -   Copyright HE 2003';
  InternetVersion = '2.00y';
  InternetMainTitle = 'Web@thèque %s';
  regAppliInternet = 'Web@thèque 2.xx';
  regCodeAppliInternet = 9585;

function GetVersion (const ApplicationName : string) : string; overload;
begin
  if ApplicationName = stAppliPHOTO then
     Result := PhotoVersion
   else
  if Application.Title = stAppliBilanHydrique then
     Result := BilanVersion
   else
  if ApplicationName = stAppliINTERNET then
     Result := InternetVersion
   else
     Result := HectorVersion;
end;

function GetVersion : string; overload;
begin
  Result := GetVersion (Application.Title);
end;

function GetAppTitle : string;
begin
  if Application.Title = stAppliPHOTO then
     Result := Format (PhotoMainTitle,[PhotoVersion])
  else
  if Application.Title = stAppliBilanHydrique then
     Result := Format (BilanMainCaption,[BilanVersion])
   else
  if Application.Title = stAppliINTERNET then
     Result := Format (InternetMainTitle,[InternetVersion])
   else
     Result := Format (HectorMainTitle,[HectorVersion]);
end;

function GetAppCaption : string; overload;
begin
  Result := GetAppCaption (Application.Title);
end;

function GetAppCaption (const ApplicationName : string) : string; overload;
begin
  if ApplicationName = stAppliPHOTO then
     Result := Format (PhotoMainCaption,[PhotoVersion])
   else
  if Application.Title = stAppliBilanHydrique then
     Result := Format (BilanMainCaption,[BilanVersion])
   else
  if ApplicationName = stAppliINTERNET then
     Result := Format (InternetMainCaption,[InternetVersion])
   else
     Result := Format (HectorMainCaption,[HectorVersion]);
end;

procedure ProgressSplash (Msg : string);
begin
  if Assigned (SplashForm) then
     if not SplashForm.Closing then
     with SplashForm do
     begin
//       Jauge.Position := Jauge.Position + Round ((Jauge.Position/25));
       Jauge.StepIt;
       if Msg <> '' then
          begin
            Label1.Caption := Msg;
            Label1.UpDate;
          end;
  end;
end;

procedure ReleaseSplash;
begin
  if SplashForm = nil then exit;
  SplashForm.Hide;
  SPlashForm.Release;
  SplashForm := nil;
end;

procedure FreeSplash;
begin
  if SplashForm = nil then exit;
  with SPlashForm do
  begin
    try
     if (not Closing)  then
        begin
          Label1.Caption := SInitialisationterminee;
          Label1.UpDate;
          Jauge.position := Jauge.Max;
          Jauge.Update;
          try
            Timer.Enabled := true;
          except
            ReleaseSplash;
          end;
        end;
    except
    end;
  end;
end;

function TSplashForm.VerifieLicence : boolean;
var
  S1 : string;

begin
  Result := false;
  with TfrmAutorisation.Create (self) do
  try
    if Application.Title = stAppliPHOTO then
       begin
         regAppli:= regAppliPhoto;
         regCodeAppli:= regCodeAppliPhoto;
         Label6.Hint := 'Phot@thequew.ini';
         Label1.Hint := 'http://www.acta.asso.fr/photatheque/codephotatheque.htm';
         with TRegistry.Create do
         try
           RootKey := HKEY_CURRENT_USER;
           OpenKey(stKeyAliasDatabase, True);
           S1 := ReadString(stAliasPhoto_Demo);
           if S1 = '' then
              WriteString(stAliasPhoto_Demo,stBasePhotoDefaut);
           S1 := ReadString(stAliasPhoto_Base);
           if S1 = '' then
              WriteString(stAliasPhoto_Base,stBasePhotoDefaut);
         finally
           Free;
         end;
       end
     else
    if Application.Title = stAppliINTERNET then
       begin
         regAppli:= regAppliInternet;
         regCodeAppli:= regCodeAppliInternet;
         Label6.Hint := 'web@thequew.ini';
         Label1.Hint := 'http://www.acta.asso.fr/webatheque/webatheque.htm';
       end
     else
    if Application.Title = stAppliHECTOR then
       begin
         regAppli:= regAppliHector;
         regCodeAppli:= regCodeAppliHector;
         Label6.Hint := 'hectorw.ini';
         Label1.Hint := '';
       end
     else
    if Application.Title = stAppliBilanHydrique then
       begin
         regAppli:= regAppliBilan;
         regCodeAppli:= regCodeAppliBilan;
         Label6.Hint := 'hectorw.ini';
         Label1.Hint := '';

//         Result := true; // Licences tjrs OK pour le bilan hydrique
       end;


    regNomAuto := usplash.regNomAuto;
    regCleInstal := USplash.regCleInstal;
    regSerie := regSerieITB;
    Label6.Caption := Label6.Caption +' '+RegAppli;
    Label7.Hint := regNomAuto;
    Label14.Hint := regNomAuto;
    Label7.Caption := RegAppli;

    if not VerifieCode then
       begin
         case ShowModal of
           mrOk : Result := true;
           mrCancel : Result := false;
           mrIgnore : Result := true;
         end;
         if Application.Title = stAppliPHOTO then
            begin
            end;
       end
     else
       Result := true;

(*
  regAppli='Phot@thèque 2.xx';
  regCodeAppli = 9185;
  regCleInstal : string = 'KTHHTIODF';//clé intallation pour démo
  regSerie = '4578245-45721-789127';
  regNomAuto : string = 'autorisation 2001';
  Phot@thèque 2.xx-9185-KTHHTIODF-4578245-45721-789127-autorisation 2001
*)

    stCtnEncryptKey := regAppli+'-'+IntToStr(regCodeAppli)+'-'+regCleInstal+'-'+regSerie+'-'+regNomAuto;
  finally
    Free;
  end;
end;

procedure TSplashForm.FormShow(Sender: TObject);
begin
  Update;
end;

procedure TSplashForm.FormCreate(Sender: TObject);
begin
//  if not FirstInstance (GetAppTitle,'H'+GetVersion) then Halt;
end;

function TSplashForm.isfirstInstance : boolean;
begin
  Result := FirstInstance (GetAppTitle,'H'+GetVersion);
end;

procedure TSplashForm.TimerTimer(Sender: TObject);
begin
  ReleaseSplash;
end;

end.
