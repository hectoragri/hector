{ 25/10/2015 11:01:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 14/08/2015 21:48:40 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 10/05/2015 17:14:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 09/11/2014 23:10:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.62)  }
{ 07/09/2014 11:38:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/01/2014 08:26:30 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 29/01/2014 22:49:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/01/2013 18:54:24 (GMT+1:00) > [escriou2] checked in   }
{ 26/01/2013 23:21:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/06/2012 22:33:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit DebugTools;
{$ifdef debugcodesite}
{$IFNDEF VER310}
  {$define debugcodesite}
{$endif}
{$endif}


interface

//utilisation possible de debugview (à télécharger) pour lire les message envoyer

//La syntaxe de la fonction est strictement identique à celle de la procédure "Format".
procedure CodeSiteSend (fmt : string; s : array of TVarRec); overload;
procedure CodeSiteSend (fmt : string); overload;
Procedure DebugPrintFmt ( Const FmtString : String ; Const Args : Array Of Const ) ;
procedure WriteToLogFile (s : string; clearFile : Boolean = false);
procedure WriteToIISLog(const S : string);

procedure ShowDebugError (s : string);
procedure ShowDebugInfo (s : string);
procedure WriteDebugInfo (s: string);
procedure WriteLogError (ApplicationName,s: String);
procedure WriteLogInfo (ApplicationName,s: String);

procedure AddToFile (const aFilename, value : String; ClearFile : Boolean=false);

procedure EditeExterne(NomEditeur,NomFichier:string);

//function GetDataPathName (ApplicationName : string =''): string;
function isService : Boolean;

implementation

uses
  windows,sysutils,JclFileUtils,
	Registry,
  CtnConsts,Controltools,
  JclSysInfo,
  unitComp_logtofile,fisNTElog,
	JclDebug,
{$ifdef debugcodesite}
  CodeSiteLogging,
{$endif}
{$ifdef fmx}
  fmx.forms,
{$else}
  Vcl.forms,SvcMgr,
{$endif}
  ShellAPI;


function isService : Boolean;
begin
  Result := false;
{$ifndef fmx}
  Result := vcl.SvcMgr.Application.ServiceCount <> 0;
{$endif}
end;

procedure CodeSiteActiveDistant (host : string='');
{$ifdef debugcodesite}
var
  Dest: TCodeSiteDestination;
{$endif}

begin
{$ifdef debugcodesite}
(*
  if host = '' then
  CodeSite.Destination.;


  Dest.TCP.Active := True;

  Dest.TCP.Host := 'HelpDesk';

  Dest.TCP.RemoteDestinationString := 'Viewer,File[Path=C:\Logs\Sample.csl;MaxSize=256;MaxParts=4]';



  CodeSiteManager.DefaultDestination := Dest;
*)
{$endif}
end;
procedure CodeSiteSend (fmt : string; s : array of TVarRec);
begin
{$ifdef debugcodesite}
  if not isService then
     CodeSite.Send (fmt,s);
{$endif}
end;
procedure CodeSiteSend (fmt : string);
begin
{$ifdef debugcodesite}
  if not isService then
     CodeSite.Send (fmt);
{$endif}
end;

Procedure DebugPrintFmt ( Const FmtString : String ; Const Args : Array Of Const ) ;
Begin
  OutputDebugString(PWideChar(Format(FmtString,Args)));
End;

procedure WriteToIISLog(const S : string);
var
  p : string;
//#Software: Microsoft Internet Information Services 5.0
//#Version: 1.0
//#Date: 2002-12-05 04:26:26
//#Fields: date time c-ip cs-username cs-method cs-uri-stem cs-uri-query sc-status cs-host cs(User-Agent) cs(Referer)
//2002-12-05 04:26:26 195.101.94.209 - GET /apps/erreur/yauneerreur.asp 404;http://www.institut-betterave.asso.fr/regions/areg45.htm 200 www.institut-betterave.asso.fr Mozilla/4.0_(compatible;_MSIE_5.0;_Windows_95)_VoilaBot/1.6+libwww/5.3.2 -
const
  sTitreLog='#Software: Microsoft Internet Information Services 5.0';
  sVersionLog ='#Version: 1.0';
  sDateLog = '#Date: 2002-12-05 04:26:26';
  sFormatlog = '#Fields: date time c-ip cs-username s-ip s-port cs-method cs-uri-stem cs-uri-query sc-status cs(User-Agent)';
//2001-01-01 00:01:21 213.41.75.40 - 195.101.239.29 80 GET /Default.asp - 302 IM4U

begin
  with TRegistry.Create do
  try
    Access := KEY_READ;
    RootKey := HKEY_LOCAL_MACHINE;
//    OpenKey(stKeyW3SVCParameters,false);
    OpenKey(stKeySoapServer,false);
    try
      p := ReadString('LogFileDirectory');
    except
    end;
    if p = '' then
       p := 'C:\windows\System32\LogFiles';
  finally
    Free;
  end;
  with TLogToFile.Create (nil) do
  try
    LogFileName := PathAddSeparator(p)+FormatDateTime('yyddmm',now)+'_soap'+'.log';
    if not FileExists(LogFileName) then
       try
         WriteToLogFile(sTitreLog,0,0);
         WriteToLogFile(sVersionLog,0,0);
         WriteToLogFile('#Date: '+FormatDateTime('yyyy-mm-dd hh:mm:ss',Now),0,0);
         WriteToLogFile(sFormatLog,0,0);
       except
       end;

    try
      WriteToLogFile(FormatDateTime('yyyy-mm-dd hh:mm:ss',Now)+' '+S,0,0);
    except
    end;
  finally
    Free;
  end;
end;

procedure AddToFile (const aFilename,value : String; ClearFile : Boolean=false);
var
  c : integer;
  dest : string;

begin
  try
	  with TLogToFile.Create (nil) do
    try
      LogFileName := aFileName;
      ClearonCreate  := ClearFile;
      WriteToLogFile(value);
    finally
      Free;
    end;
  except

  end;
end;

procedure WriteToLogFile (s : string; ClearFile : Boolean = false);
var
  c : integer;
  dest : string;

begin
  try
    with TLogToFile.Create (nil) do
    try
      OverWriteExistingFile := ClearFile;
      LogFileName := ChangeFileExt (GetDataPathName+'\'+NameExe,'.log');

      WriteToLogFile('['+DateTimeToStr(Now)+'] '+s,0,0);
    finally
      Free;
    end;
  except

  end;
end;

procedure ShowDebugInfo (s : string);
var
  Reg : TRegistry;
  FShowDebug  : word;
  FAppExeName : string;

begin
(*
  FShowDebug := 0;
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAl_MACHINE;
    Reg.OpenKey(stKeyHectorLib, True);
    try
      FAppExeName := Reg.ReadString('AppExeName');
      FShowDebug := Reg.ReadInteger('ShowDebug');
    except
    end;
  finally
    Reg.Free;
  end; //try

  if FShowDebug > 0 then
     begin
//       TraceLoc (S);

       with TfisNTEventLog.Create (nil) do
       try
         AppName := 'HectorLib';
         AppExeName := FAppExeName;
         InitLogging;
         LogInfo (s);
       finally
         DeleteRegEntry;
         Free;
       end;
       WriteDebugInfo (s);
     end;
*)
end;

procedure WriteLogError (ApplicationName,s: String);
begin
(*
  CodeSiteSend(ApplicationName +' - '+s);
  with TfisNTEventLog.Create (nil) do
  try
    AppName := ApplicationName;
    AppExeName := NameExe;
    InitLogging;
    LogError (s);
  finally
    DeleteRegEntry;
    Free;
  end;
*)
end;

procedure WriteLogInfo (ApplicationName,s: String);
begin
(*
  CodeSiteSend(ApplicationName +' - '+s);
  with TfisNTEventLog.Create (nil) do
  try
    AppName := ApplicationName;
    AppExeName := NameExe;
    InitLogging;
    LogInfo (s);
  finally
    DeleteRegEntry;
    Free;
  end;
*)
end;

procedure WriteDebugInfo (s: string);
var
  Reg : TRegistry;
  FShowDebug  : word;
  FAppExeName : string;

begin
  FShowDebug := 0;
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAl_MACHINE;
    Reg.OpenKey(stKeyHectorLib, True);
    try
      FAppExeName := Reg.ReadString('AppExeName');
      FShowDebug := Reg.ReadInteger('ShowDebug');
    except
    end;
  finally
    Reg.Free;
  end; //try
  if FShowDebug = 2 then
     begin
      TraceLoc (S);
      with TLogToFile.Create (nil) do
      try
        LogFileName := ChangeFileExt(FAppExeName,'.log');
        WriteToLogFile('['+DateTimeToStr(Now)+'] '+s,0,0);
        finally
        Free;
      end;
     end;
end;

procedure ShowDebugError (s : string);
var
  Reg : TRegistry;
  FShowDebug  : word;
  FAppExeName : string;

begin
  FShowDebug := 0;
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAl_MACHINE;
    Reg.OpenKey(stKeyHectorLib, True);
    try
      FAppExeName := Reg.ReadString('AppExeName');
      FShowDebug := Reg.ReadInteger('ShowDebug');
    except
    end;
  finally
    Reg.Free;
  end; //try

  if FShowDebug >0 then
     begin
//       TraceLoc (S);
       with TfisNTEventLog.Create (nil) do
       try
         AppName := 'HectorLib';
         AppExeName := FAppExeName;
         InitLogging;
         LogError (s);
       finally
         DeleteRegEntry;
         Free;
       end;
       WriteDebugInfo (s);
     end;
end;


	{* Code trouver dans uMadValidation déplacer ici *}
 //Ouvre un fichier dans un editeur est lui donne un nom
procedure EditeExterne(NomEditeur,NomFichier : string);
var
	nom:pwideChar;
	a,b,c:PwideChar;
begin
			nom:=pwideChar(Nomediteur);
			a:=nom;
			c:=nom;
			nom:=pwideChar(extractFilepath(NomFichier)+ExtractFileName(nomFichier));
			b:=nom;
			try
				 shellExecute(0,nil,a,b,c,SW_MAXIMIZE);
			except
			end;
end;


end.