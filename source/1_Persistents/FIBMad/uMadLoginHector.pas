{ 03/05/2018 18:00:59 (GMT+2:00) > [herve.escriou] checked in   }
{$include Directives.pas}
unit UMADLoginHector;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UMadLogin,HeCtn, CtnHecRam50Lib, fisNTElog, IdBaseComponent,IniManager,
  IdAntiFreezeBase, IdAntiFreeze, mxWebUpdate, JvDebugHandler, JvComponentBase,
  CtnHecNetGroupUserLib, HeGenericCtnObject;

type
  TMADLoginHector = class(TMADLogin)
    LMemberOf: TCtnObjectList;
    MemberOf: TCtnHECMemberOfPhoGroupUser;
    Proprietes: TGenericCtnObject;
    procedure DataModuleCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    UrlServiceMeteo : string;
    Procedure SetMadinitActive;
    procedure DoWebUpdateAndRegister (IsWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean); override;
    function sauveDetailDispositif : boolean;
    function sauveDetailDonnee : boolean;
    function isSiege : boolean;
    function isDelegation : boolean;
    function isAdministrateurSAS : boolean;
		//function ListUsersGroup(Group : Integer) : TStringList;
		//CODE SEB
		function ListUsersToc : TStringList;
		//FIN CODE SEB
		function isSudParis : boolean;
    procedure SaveProprietes (IniManager : TIniManager);
    procedure loadProprietes (IniManager : TIniManager);
  end;


implementation

{$R *.DFM}

uses
  USplash,CtnSysTools,CtnDBTools,Dictios,
{$ifndef UseSoapOnly}
{$ifdef AppliHector}
  UMAdInit,
{$endif}
{$endif}
  ComObj,CtnConsts,UMessagesDialogs,jclSysinfo, Constantes,
  IdDictios,registry,jclRegistry;


procedure TMADLoginHector.SaveProprietes (IniManager : TIniManager);
var
  i : integer;

begin
  for i := 0 to Proprietes.DesignAttributes.Count-1 do
    iniManager.WriteValue (Proprietes.DesignAttributes[i].FieldName,Proprietes.Attributes[i].AsString);
end;

procedure TMADLoginHector.loadProprietes (IniManager : TIniManager);
var
  i : integer;

begin
  for i := 0 to Proprietes.DesignAttributes.Count-1 do
    Proprietes.Attributes[i].AsString := iniManager.ReadValue (Proprietes.DesignAttributes[i].FieldName,Proprietes.Attributes[i].AsString);
end;


procedure TMADLoginHector.SetMadInitActive;
{$ifndef UseSoapOnly}
{$ifdef AppliHector}
var
  FMadInit : TMadinit;
{$endif}
{$endif}
begin //active ou Désactive le MAD local
  if not isDelegation then exit;


  if GetServerPathFromAlias (stAliasHector_Base,HKEY_CURRENT_USER) =
     GetServerPathFromAlias (stAliasHector_Local,HKEY_CURRENT_USER) then
     exit;

   if  AnsiCompareText(GetServerPathFromAlias (stAliasHector_Local,HKEY_CURRENT_USER),'hectorlocal.itbfr.org:hector') = 0 then
     exit;

  InitDatabase (GetFIBDatabase (stAliasHector_local,nil).DBName,'SYSDBA',cPasswordAdmin);
  try
    if CheckTable('REPL$LOG') then exit;
  finally
    FreeDatabase
  end;

{$ifndef UseSoapOnly}
{$ifdef AppliHector}
  try
    try
      FMadInit := TMadinit.Create(Application);
    except
      Showmessage('Erreur de mise à jour base locale...');
    end;
  finally
    FMadInit.Free;
  end;
{$endif}
{$endif}
end;

procedure TMADLoginHector.DoWebUpdateAndRegister (IsWebUpdate : Boolean; const AppliTitle,AppliVersion,UrlUpdate : string; SoapVersion : boolean);
var
  VersionR : string;
  VersionRCOM : string;
  codeR : string;
  rcomServer : variant;

begin
// mise à jour R
  with TRegInifile.Create(stKeySoftware+AppliTitle) do
  try
    codeR := Readstring(regApplication(AppliTitle), 'autorisation',coder);
  finally
    Free;
  end;

// mise à jour R 2.1.1 agricolae
  if isWindows64 then
     begin
       if RegKeyExists(HKLM,'\SOFTWARE\WOW6432Node\R-core\R\2.1.1') then;
          VersionR := RegReadStringDef(HKLM,'\SOFTWARE\WOW6432Node\R-core\R\2.1.1','InstallPath','0.0');
     end
   else
     begin
       if RegKeyExists(HKLM,'\SOFTWARE\R-core\R\2.1.1') then;
          VersionR := RegReadStringDef(HKLM,'\SOFTWARE\R-core\R\2.1.1','InstallPath','0.0');
     end;
  if VersionR <> '0.0' then
      VersionR := '2.1.1';

  if (VersionR = '0.0') or (VersionR = '') then
  with mxWebUpdate do
  begin
    Agent := 'R'+'/'+RegistryVersionName+'/ID:'+ApplicationID+'/'+CodeR;
//         ProductInfo.URL := ProductInfo.URL;//+'?appli='+Application.Title;
    ProductInfo.Version := VersionR;
    TagInfo.Author := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoAuthor;
    TagInfo.ClientfileName := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoClientFileName;
    TagInfo.Download := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoDownload;
    TagInfo.Email := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoEmail;

    TagInfo.ProductName := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoProductName;

    TagInfo.Redirection := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRedirection;
    TagInfo.RunParameters := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRunParameters;
    TagInfo.Version := 'R'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoVersion;
    try
      ProductInfo.URL := UrlWebUpdate+PageWebUpdate+'?appli='+'R';
      if isWebUpdate then
         CheckForAnUpdate;
    except
    end;
  end;

// Mise à jour de rcom
  try
 //   rcomserver := CreateOleObject('StatConnectorSrv.StatConnector');
    VersionRCOM := '1.36';
  except
    VersionRCOM := '0.0';
  end;

  with mxWebUpdate do
  begin
    Agent := 'RCOM'+'/'+RegistryVersionName+'/ID:'+ApplicationID+'/'+CodeR;
//         ProductInfo.URL := ProductInfo.URL;//+'?appli='+Application.Title;
    ProductInfo.Version := VersionRCOM;
    TagInfo.Author := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoAuthor;
    TagInfo.ClientfileName := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoClientFileName;
    TagInfo.Download := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoDownload;
    TagInfo.Email := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoEmail;

    TagInfo.ProductName := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoProductName;

    TagInfo.Redirection := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRedirection;
    TagInfo.RunParameters := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRunParameters;
    TagInfo.Version := 'RCOM'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoVersion;
    try
      ProductInfo.URL := UrlWebUpdate+PageWebUpdate+'?appli='+'RCOM';
      if isWebUpdate then
         CheckForAnUpdate;
    except
    end;
  end;

// mise à jour R 2.4.1 agricolae
  if isWindows64 then
     begin
       if RegKeyExists(HKLM,'\SOFTWARE\WOW6432Node\R-core\R\2.4.1') then;
          VersionR := RegReadStringDef(HKLM,'\SOFTWARE\WOW6432Node\R-core\R\2.4.1','InstallPath','0.0');
     end
   else
     begin
       if RegKeyExists(HKLM,'\SOFTWARE\R-core\R\2.4.1') then;
          VersionR := RegReadStringDef(HKLM,'\SOFTWARE\R-core\R\2.4.1','InstallPath','0.0');
     end;
  if VersionR <> '0.0' then
      VersionR := '2.4.1';


  if (VersionR = '0.0') or (VersionR = '') then
     with mxWebUpdate do
     begin
       Agent := 'R241'+'/'+RegistryVersionName+'/ID:'+ApplicationID+'/'+CodeR;
       ProductInfo.Version := VersionR;
       TagInfo.Author := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoAuthor;
       TagInfo.ClientfileName := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoClientFileName;
       TagInfo.Download := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoDownload;
       TagInfo.Email := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoEmail;

       TagInfo.ProductName := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoProductName;

       TagInfo.Redirection := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRedirection;
       TagInfo.RunParameters := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoRunParameters;
       TagInfo.Version := 'R241'+{$ifdef useSoapOnly}'SOAP'+{$endif}TaInfoVersion;
       try
         ProductInfo.URL := UrlWebUpdate+PageWebUpdate+'?appli='+'R241';
         if isWebUpdate then
            CheckForAnUpdate;
       except
       end;
     end;

// mise à jour Hector
  inherited DoWebUpdateAndRegister (IsWebUpdate ,AppliTitle,AppliVersion,UrlUpdate,SoapVersion);
end;


function TMADLoginHector.sauveDetailDispositif: boolean;
begin
//  result := param.isITB;
  result := true;
end;

function TMADLoginHector.sauveDetailDonnee: boolean;
begin
//  result := param.isITB;
  result := true;
end;

procedure TMADLoginHector.DataModuleCreate(Sender: TObject);
var
  Reg : TRegistry;
  s : string;

begin
  inherited;

{$ifndef UseSoapOnly}
  if not isDelegation then exit;

  if GetServerPathFromAlias (stAliasHector_Base,HKEY_CURRENT_USER) =
     GetServerPathFromAlias (stAliasHector_Local,HKEY_CURRENT_USER) then
     exit;

  InitDatabase (GetFIBDatabase (stAliasHector_local,nil).DBName,'SYSDBA',cPasswordAdmin);
  try
    if CheckTable('REPL$LOG') then exit;
(*
  if not CheckFields ('HECDID50',['IDOBJSOURCE']) then
       begin
         ExecuteSQL (
           ' ALTER TABLE HECdid50 ADD idobjsource integer;');
       end;
    if not CheckTable('HECDIC_VISIBLE') then
       begin

       end;


    if CheckFields ('HECREF50',['IDORDRECREATION']) then
       begin
         ExecuteSQL (
           ' ALTER TABLE HECref50 DROP IDORDRECREATION;');
       end;

        if not CheckDomain('FIB$BOOLEAN') then
      self.ExecuteSQL (
'CREATE DOMAIN FIB$BOOLEAN AS SMALLINT DEFAULT 1;');
*)

  finally
    FreeDatabase;
  end;
  // Execute une requete de mise à jour
{$endif}

  //
  Reg := TRegistry.Create;
  AllUserInstall := false;
  try
    Reg.RootKey := HKEY_LOCAL_MACHINE;
    try
      Reg.OpenKey(stKeySoftware+Application.Title, True);
      try
        AllUserInstall := boolean(Reg.ReadInteger(stAllUserInstall));
      except
        try
          Reg.WriteInteger(stAllUserInstall,integer(AllUserInstall));
        except
        end;
      end;
    except
    end;

    AllUserInstall := false;

    if not AllUserInstall then
       begin
         Reg.RootKey := HKEY_CURRENT_USER;
         Reg.OpenKey(stKeySoftware+Application.Title, True);
       end;
    try
      UrlServiceMeteo := Reg.ReadString(sturlServiceMeteo);
    except
      urlServiceMeteo := DefaultUrlServiceMeteo;
    end;

  finally
    Reg.Free;
  end;

end;

function TMADLoginHector.isAdministrateurSAS: boolean;
begin
	result := param.isAdministrateurSAS;
end;

function TMADLoginHector.isDelegation: boolean;
begin
  result := param.isDelegation;
end;

function TMADLoginHector.isSiege: boolean;
begin
  Result := param.isSiege;
end;

function TMADLoginHector.ListUsersTOC: TStringList;
//les régions ITB doivent pouvoir voir tous les protocoles même s'ils ne sont pas du groupe paris.
var
	i,IdUser : integer;
	ListUsers,ResultList : TStringList;
begin
	ResultList := TStringList.Create;
	ListUsers := Dictionnaires.Dictionnaire(idDic[diDicGroupeITB],cLangage,0,stAliasHector_base);
	for i := 0 to ListUsers.Count-1 do
	 begin
		 IdUser := GetIdUserFromName(ListUsers[i]);
		 ResultList.Add(IntToStr(IdUser));
	 end;
	Result := ResultList;
end;

function TMADLoginHector.isSudParis: boolean;
begin
 Result := False;
 if (param.CodeRegion='I') or (param.CodeRegion='L') then
	Result := True;
end;


end.
