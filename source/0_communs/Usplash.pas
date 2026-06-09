{ 14/04/2018 10:07:56 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 19:30:08 (GMT+2:00) > [sysdba] checked in   }
{$INCLUDE Directives.pas}
unit Usplash;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, StdCtrls, vcl.onguard,vcl.ogutil,Wizard;

type
  TSplashForm = class(TForm)
    Panel: TPanel;
    Wizard: TWizard;
    Jauge: TProgressBar;
    lblMessage: TLabel;
    Timer: TTimer;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TimerTimer(Sender: TObject);
  private
    { Déclarations privées }
    fNumSplash : integer;
  public
    { Déclarations publiques }
    Closing : boolean;
    splashBitMapName  : string;
    procedure ChargeNextSplash;
    function VerifieLicence (Verifie : Boolean = true): boolean;  overload;
    function VerifieLicence (ApplicationName : string) : boolean; overload;
    function VerifieKeyExists (ApplicationName : string) : boolean; overload;
    function IsFirstInstance : boolean;
    procedure OnGetKey(Sender: TObject; var Key: TKey);
  end;

function RegApplication (const ApplicationName : string) : string;
function LicenceKey (const ApplicationName,aRegCleInstall : string) : string;


var
  SplashForm: TSplashForm;

procedure  ProgressSplash (Msg : string);
procedure  ResetProgressSplash;

function GetAppTitle : string;
function GetTexteAppli : string;
function GetAppCaption : string; overload;
function GetAppCaption (const ApplicationName : string) : string; overload;
function GetVersion : string; overload;
function GetVersion (const ApplicationName : string): string; overload;
procedure FreeSplash;
function GetInternalVersion : string;

implementation

uses
  Constantes,CtnConsts,CtnSysTools, autoris_registres,
  Hectn,
//  OnguardKey,
  Registry,JvVersionInfo;

{$R *.DFM}
{$ifdef AppliPhoto}
{$R splashPhoto.res}
{$else}
{$ifdef AppliHector}
{$R splashHector.res}
{$else}
{$ifdef AppliItbNet}
{$R splashHector.res}
{$else}
{$ifdef AppliStock}
{$R splashHector.res}
{$else}
{$R splashHector.res}
{$endif}
{$endif}
{$endif}
{$endif}
const
  regNomAuto : string = 'autorisation 2001';
  regCleInstal : string = 'KTHHTIODF';//clé installation pour démo

//  HectorMainCaption = 'HECTOR  Version %s    -   Copyright ITB / HE 2017';
  HectorMainCaption = 'BETADIGITIS  Version %s    -   Copyright HE 2018';
//	HectorVersion = '6.76v'; //2/11/2015
	HectorVersion = '1.00a'; //14/04/2018
  HectorMainTitle = 'BetaDigitis  %s';
  HectorTexteAppli = 'Hector';
  regAppliHector='Hector 6.xx';
  regCodeAppliHector = 9145;
  regSerieITB = '4578245-45721-789127';

  ITbServicesMainCaption = 'Irribet-Previbet Version %s    -   Copyright ITB 2017';
  ITBServicesVersion = '2.00k';     //23 Mars 2016
  ITBServicesMainTitle = 'ITB Services %s';
  ITBServicesTexteAppli = 'Itbnet';
  regAppliITBServices='ITB Services 1.xx';
  regCodeAppliITBServices = 9145;

  StockMainCaption = 'Stock Bpe Version %s    -   Copyright ITB 2014';
  StockVersion = '2.00b';
  StockMainTitle = 'Stock Bpe %s';
  StockTexteAppli = 'Stock';
  regAppliStock='Stock bpe 1.xx';
  regCodeAppliStock = 9145;

{$ifdef Demo}
  PhotoMainCaption = 'Phot@thèque Version %s  Démo  -   Copyright HE 2017';
{$else}
  PhotoMainCaption = 'Phot@thèque Version %s    -   Copyright HE 2017';
{$endif}
  PhotoVersion = '4.21a';
  PhotoMainTitle = 'Phot@thèque Windows %s';
  PhotoTexteAppli = 'Phot@thèque';
  regAppliPhoto='Phot@thèque 2.xx';
  regCodeAppliPhoto = 9185;

  InternetMainCaption = 'Web@thèque - Version %s    -   Copyright HE 2017';
  InternetVersion = '2.01w';   //12/02/2010
  InternetMainTitle = 'Web@thèque %s';
  InternetTexteAppli = 'Web@thèque';
  regAppliInternet = 'Web@thèque 2.xx';
  regCodeAppliInternet = 9585;

  MeteoToolsVersion = '1.01g';
  regAppliMeteoTools = 'MeteoTools';
  regCodeAppliMeteoTools = 9685;

  PrevibetMainCaption = 'Previbet - Version %s    -   Copyright ITB 2017';
  PrevibetMainTitle = 'Previbet %s';
  PrevibetVersion = '1.01k';
  PrevibetTexteAppli = 'Previbet';
  regAppliPrevibet = 'Previbet';
  regCodeAppliPrevibet = 9785;

  QuestorMainCaption = 'Questor - Version %s    -   Copyright ITB 2017';
  QuestorMainTitle = 'Questor %s';
	QuestorVersion = '1.4';  //15/02/2016
  QuestorTexteAppli = 'Questor';
  regAppliQuestor = 'Questor';
  regCodeAppliQuestor = 9885;

  VigistorMainCaption = 'Vigistor - Version %s    -   Copyright ITB 2017';
  VigistorMainTitle = 'Vigistor %s';
  VigistorVersion = '1.00b';  //1/09/2015
  VigistorTexteAppli = 'Vigistor';
  regAppliVigistor = 'Vigistor';
  regCodeAppliVigistor = 9985;

  MobistorMainCaption = 'Mobistor - Version %s    -   Copyright HE 2017';
  MobistorMainTitle = 'Mobistor %s';
  MobistorVersion = '1.00a';  //10/06/2014
  MobistorTexteAppli = 'Mobistor';
  regAppliMobistor = 'Mobistor';
  regCodeAppliMobistor = 9985;

const  // ajouter ces clés dans onguardkey.pas
  AppliPhotoKey : TKey = ($4B,$82,$7D,$B8,$C5,$3A,$16,$A2,$48,$37,$EA,$F6,$FC,$9A,$1B,$BE);
  AppliITBServicesKey :TKey = ($2B,$17,$5A,$03,$90,$59,$73,$11,$61,$99,$CA,$7C,$95,$C5,$6E,$73);
  AppliINTERNETKey :tkey= ($A6,$84,$EB,$01,$63,$BE,$0E,$4F,$4E,$A3,$00,$F6,$F7,$A4,$CB,$F1);
  AppliPrevibetKey :tkey= ($13,$1D,$8A,$68,$A9,$DF,$B2,$D1,$FA,$2C,$B3,$0A,$4E,$FD,$1E,$FD);
  AppliQuestorKey :tkey= ($AD,$A8,$BD,$BB,$75,$28,$A9,$AF,$F8,$0B,$62,$44,$80,$81,$78,$48);
  AppliVigistorKey :tkey= ($25,$43,$23,$93,$FA,$EA,$6E,$10,$97,$82,$79,$97,$B0,$6E,$38,$DD);
  AppliMobistorKey :tkey= ($38,$F8,$01,$71,$5C,$C6,$6B,$CB,$72,$98,$33,$9F,$D0,$CE,$65,$C2);
  AppliHectorKey :tkey= ($88,$54,$1D,$3E,$31,$2F,$26,$1A,$9F,$62,$6C,$4B,$47,$58,$94,$3A);

function GetInternalVersion : string;
var
  v : TJvVersionInfo;

begin
  try
    v := AppVerInfo;
    Result := v.FileVersion;
  finally
    v.free;
  end;
end;

function GetVersion (const ApplicationName : string) : string; overload;
begin
  if ApplicationName = stAppliPHOTO then
     Result := PhotoVersion
   else
  if Application.Title = stAppliITBServices then
     Result := ITBServicesVersion
   else
  if ApplicationName = stAppliINTERNET then
     Result := InternetVersion
   else
  if ApplicationName = stAppliStockBpe then
     Result := StockVersion
   else
  if ApplicationName = stAppliPrevibet then
     Result := PrevibetVersion
   else
  if ApplicationName = stAppliQuestor then
     Result := QuestorVersion
   else
  if ApplicationName = stAppliVigistor then
     Result := VigistorVersion
   else
  if ApplicationName = stAppliMobistor then
     Result := MobistorVersion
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
  if Application.Title = stAppliITBServices then
     Result := Format (ITBServicesMainCaption,[ITBServicesVersion])
   else
  if Application.Title = stAppliINTERNET then
     Result := Format (InternetMainTitle,[InternetVersion])
   else
  if Application.Title = stAppliStockBpe then
     Result := Format (StockMainTitle,[StockVersion])
   else
  if Application.Title = stAppliPrevibet then
     Result := Format (PrevibetMainTitle,[PrevibetVersion])
   else
  if Application.Title = stAppliQuestor then
     Result := Format (QuestorMainTitle,[QuestorVersion])
   else
  if Application.Title = stAppliVigistor then
     Result := Format (VigiStorMainTitle,[VigistorVersion])
   else
  if Application.Title = stAppliMobistor then
     Result := Format (MobiStorMainTitle,[MobistorVersion])
   else
     Result := Format (HectorMainTitle,[HectorVersion]);
end;

function GetTexteAppli : string;
begin
  if Application.Title = stAppliPHOTO then
     Result := PhotoTexteAppli
  else
  if Application.Title = stAppliITBServices then
     Result := ITBServicesTexteAppli
   else
  if Application.Title = stAppliINTERNET then
     Result := InternetTexteAppli
   else
  if Application.Title = stAppliStockBpe then
     Result := StockTexteAppli
   else
  if Application.Title = stAppliPrevibet then
     Result := PrevibetTexteAppli
   else
  if Application.Title = stAppliQuestor then
     Result := QuestorTexteAppli
   else
  if Application.Title = stAppliVigistor then
     Result := VigistorTexteAppli
   else
  if Application.Title = stAppliMobistor then
     Result := MobistorTexteAppli
   else
     Result := HectorTexteAppli;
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
  if Application.Title = stAppliITBServices then
     Result := Format (ITBServicesMainCaption,[ITBServicesVersion])
   else
  if ApplicationName = stAppliINTERNET then
     Result := Format (InternetMainCaption,[InternetVersion])
   else
  if ApplicationName = stAppliStockBpe then
     Result := Format (StockMainCaption,[StockVersion])
   else
  if ApplicationName = stAppliPrevibet then
     Result := Format (PrevibetMainCaption,[PrevibetVersion])
   else
  if ApplicationName = stAppliQuestor then
     Result := Format (QuestorMainCaption,[QuestorVersion])
   else
  if ApplicationName = stAppliVigistor then
     Result := Format (VigistorMainCaption,[VigistorVersion])
   else
     Result := Format (HectorMainCaption,[HectorVersion]);
  Result := Result ;//+ ' - '+GetInternalVersion;
end;

procedure TSplashForm.OnGetKey(Sender: TObject; var Key: TKey);
begin
  if Caption = stAppliPHOTO then
     Key := AppliPhotoKey
  else
  if Caption = stAppliITBServices then
     key := AppliITBServicesKey
   else
  if Caption = stAppliINTERNET then
     key := AppliINTERNETKey
   else
  if Caption = stAppliPrevibet then
     Key := AppliPrevibetKey
   else
  if Caption = stAppliQuestor then
     Key := AppliQuestorKey
   else
  if Caption = stAppliVigistor then
     Key := AppliVigistorKey
   else
  if Caption = stAppliMobistor then
     Key := AppliMobistorKey
   else
  if Caption = stAppliHector then
     Key := AppliHectorKey;
end;



procedure ResetProgressSplash;
begin
  if Assigned (SplashForm) then
     if not SplashForm.Closing then
     with SplashForm do
     begin
       Jauge.Position := 0;
       LblMessage.Caption := '';
       LblMessage.UpDate;
     end;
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
            LblMessage.Caption := _(Msg);
            LblMessage.UpDate;
          end;
  end;
end;

procedure ReleaseSplash;
begin
  if SplashForm = nil then exit;
  try
    SplashForm.Hide;
    SPlashForm.Release;
    SplashForm := nil;
  except
  end;
  Application.ProcessMessages;
  Screen.Cursor := crDefault;
end;

procedure FreeSplash;
begin
  if SplashForm = nil then exit;
  with SPlashForm do
  begin
    try
     if (not Closing)  then
        begin
          LblMessage.Caption := _(SInitialisationterminee);
          LblMessage.UpDate;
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

function TSplashForm.VerifieKeyExists(ApplicationName: string): boolean;
var
  reg : TRegistry;

begin
  Result := false;
{$ifdef win64}
  Reg := TRegistry.Create(KEY_ALL_ACCESS or KEY_WOW64_64KEY);
{$else}
  Reg := TRegistry.Create(KEY_ALL_ACCESS {or KEY_WOW64_32KEY});
{$endif}
  with reg do
  try
    RootKey := HKEY_CURRENT_USER;
    Result := KeyExists(stKeySoftware+ApplicationName);
  finally
    reg.Free;
  end;
end;

function TSplashForm.VerifieLicence (ApplicationName : string) : boolean;
var
  S1 : string;
  codeOk : boolean;

begin
  Result := false;
  with TfrmAutorisation.Create (nil) do
  try
    regAppli := RegApplication (ApplicationName);

    LoadParam(ApplicationName);

    result := VerifieCode;
  finally
    Free;
  end;
end;



function TSplashForm.VerifieLicence (Verifie : Boolean = true) : boolean;
var
  S1 : string;
  codeOk : boolean;

begin
  Result := false;
  Self.Caption := Application.title;
  with TfrmAutorisation.Create (self) do
  try
    LblVersion.caption := GetAppCaption;
//    lblApplicationID.Caption := ApplicationID;
    if Application.Title = stAppliPHOTO then
       begin
         regCodeAppli:= regCodeAppliPhoto;
         with TRegistry.Create do
         try
           RootKey := HKEY_CURRENT_USER;
           OpenKey(stKeyAliasDatabase, True);
           if ValueExists(stAliasPhoto_Demo) then
             S1 := ReadString(stAliasPhoto_Demo);
           if S1 = '' then
              WriteString(stAliasPhoto_Demo,stBasePhotoDefaut);
           if ValueExists(stAliasPhoto_Base) then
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
         regCodeAppli:= regCodeAppliInternet;
       end
     else
    if Application.Title = stAppliHECTOR then
       begin
         regCodeAppli:= regCodeAppliHector;
       end
     else
    if Application.Title = stAppliMeteoTools then
       begin
         regCodeAppli:= regCodeAppliMeteoTools;
       end
     else
    if Application.Title = stAppliPrevibet then
       begin
         regCodeAppli:= regCodeAppliPrevibet;
       end
     else
    if Application.Title = stAppliITBServices then
       begin
         regCodeAppli:= regCodeAppliITBServices;
      //Result := true; // Licences tjrs OK pour le bilan hydrique
       end
       else //23.05.2013
       if Application.Title = stApplivigiStor then
       begin
         regCodeAppli:= regCodeAppliVigistor;

       end; //fin 23.05.2013

    regAppli := RegApplication (Application.Title);
    regNomAuto := usplash.regNomAuto;
    regCleInstal := USplash.regCleInstal;
    regSerie := regSerieITB;
    LoadParam;

    if not Verifie then
       codeOk := True
     else
      codeOk := not VerifieCode;

    if codeOk then
       begin
         if Application.Title = stAppliITBServices then
            begin
              Result := True;// Pas de demande de licence
              //ShowMessage (_(sErreurInstallation));
            end
          else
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

    stCtnEncryptKey := regAppli+'-'+IntToStr(regCodeAppli)+'-'+regCleInstal+'-'+regSerie+'-'+regNomAuto;
  finally
    Free;
  end;
end;

function RegApplication (const ApplicationName : string) : string;
begin
  if ApplicationName = stAppliPHOTO then
     begin
       Result:= regAppliPhoto;
     end
   else
  if ApplicationName = stAppliINTERNET then
     begin
       Result:= regAppliInternet;
     end
   else
  if ApplicationName = stAppliHECTOR then
     begin
       Result:= regAppliHector;
     end
   else
  if ApplicationName = stAppliMeteoTools then
     begin
       Result:= regAppliMeteoTools;
     end
   else
  if ApplicationName = stAppliPrevibet then
     begin
       Result:= regAppliPrevibet;
     end
   else
  if ApplicationName = stAppliITBServices then
     begin
       Result:= RegAppliITBServices;
     end
   else
  if ApplicationName = stAppliVigistor then
     begin
       Result:= RegAppliVigistor;
     end
   else
  if ApplicationName = stAppliQuestor then
     begin
       Result:= RegAppliQuestor;
     end;
end;

function LicenceKey (const ApplicationName,aRegCleInstall : string) : string;
var
  RegAppli : string;
  RegCodeAppli : integer;
  RegSerie : string;

begin
  if ApplicationName = stAppliPHOTO then
     begin
       regCodeAppli:= regCodeAppliPhoto;
     end
   else
  if ApplicationName = stAppliINTERNET then
     begin
       regCodeAppli:= regCodeAppliInternet;
     end
   else
  if ApplicationName = stAppliHECTOR then
     begin
       regCodeAppli:= regCodeAppliHector;
     end
   else
  if ApplicationName = stAppliMETEOTOOLS then
     begin
       regCodeAppli:= regCodeAppliMeteoTools;
     end
   else
  if ApplicationName = stAppliPrevibet then
     begin
       regCodeAppli:= regCodeAppliPrevibet;
     end
   else
  if ApplicationName = stAppliITBServices then
     begin
       regCodeAppli:= regCodeAppliITBServices;
     end;

  regAppli := regApplication (ApplicationName);
(*
  regAppli='Phot@thèque 2.xx';
  regCodeAppli = 9185;
  regCleInstal : string = 'KTHHTIODF';//clé intallation pour démo
  regSerie = '4578245-45721-789127';
  regNomAuto : string = 'autorisation 2001';
  Phot@thèque 2.xx-9185-KTHHTIODF-4578245-45721-789127-autorisation 2001
  RegSerie := ctnsystools.LicenceID(regCodeInstal,RegCodeAppli);
*)
  RegSerie := ctnsystools.LicenceID(aRegCleInstall,RegCodeAppli);

  stCtnEncryptKey := regAppli+'-'+IntToStr(regCodeAppli)+'-'+aRegCleInstall+'-'+regSerie+'-'+regNomAuto;
  Result := stCtnEncryptKey;
end;

procedure TSplashForm.FormShow(Sender: TObject);
begin
  Update;
{$ifdef UseGnuGetText}
  TranslateComponent(self);
{$endif}
end;

procedure TSplashForm.ChargeNextSplash;
var
  s : string;

begin
  try
//    if  sysutils.FileExists (splashBitMapName) then
//        Wizard.Picture.LoadFromFile(splashBitMapName);

    s := GetTexteAppli+'.bmp';
    if  (sysutils.FileExists (s)) then
        Wizard.Picture.LoadFromFile(s)
      else
        begin
          s := GetTexteAppli+intToStr(fNumSplash)+'.bmp';
          if  sysutils.FileExists (s) then
              Wizard.Picture.LoadFromFile(s);
          inc(fNumSplash);
        end;
  except
  end;
end;

procedure TSplashForm.FormCreate(Sender: TObject);
var
  BitMap : TBitMap;

begin
  splashBitMapName := 'splash.bmp';
  fNumSplash := 1;
//  if not FirstInstance (GetAppTitle,'H'+GetVersion) then Halt;
  BitMap := TBitMap.Create;
  try
    BitMap.LoadFromResourceName(HInstance,'SPLASH_IMG');
    Wizard.Picture.Bitmap.Assign(BitMap);
  except
    BitMap.Free;
  end;
  ChargeNextSplash;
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
