{ 04/02/2017 10:18:37 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/10/2014 20:57:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.38)  }
{ 19/08/2014 08:42:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 11/05/2014 15:15:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/09/2013 23:00:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/09/2013 14:39:34 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.140)  }
{ 13/11/2011 16:48:43 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 15/08/2010 16:28:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 23:04:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 04/05/2010 22:00:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 01/04/2010 23:40:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{   PROJET : Librairie de fuonctions Internet
    unité InternetTools.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit InternetTools;

interface

uses
   Windows,
   Classes,
//   UrlMon,
//   WinInet,
//   WinInetEx,
{$ifdef ver185}
   ssWinInetDynEx,
//   WinInetEx,
{$else}
   WinInet,
{$endif}

SHDocVw,
   IdEMailAddress;

type
  TProxyType = (ptNoProxy, ptAutomatic, ptManual);

  // a standard proxy
  TProxy = record
    Server : string;          // server address
    Port : integer;           // port
  end;

  // a socks proxy, specifying its version
  TSocksProxy = record
    Server : string;          // server address
    Port : integer;           // port
    Version4 : boolean;       // true if version 4
  end;

  // the collection of proxies
  TProxies = record
    ProxyType : TProxyType;
    AutoAddr : string;
    Http : TProxy;            // HTTP Proxy
    Ftp : TProxy;             // FTP Proxy
    Https : TProxy;           // HTTPS (SSL) Proxy
    Gopher : TProxy;          // GOPHER Proxy
    Socks : TSocksProxy;      // SOCKS Proxy
    IgnoreAddr : string;      // Addresses to ignore proxy settings for
    IgnoreLocal : boolean;    // Do we need to ignore local addresses
  end;

type
 TIEMode = (iemUnknown, iemIE7, iemIE8, iemIE9, iemIE10,iemIE11);
 // iemUnknown, don't use this as parameter, return result only
 // iemIE10: To run a WebBrowser control in IE10 Standards Mode
 // iemIE9: To run a WebBrowser control in IE9 Standards Mode
 // iemIE8: To run a WebBrowser control in IE8 Standards Mode
 // iemIE7: To run in IE7 Standards Mode

procedure GetProxyServer(protocol: string; var ProxyServer: string; 
  var ProxyPort: Integer); 
function CheckInternetConnection (const URL: String) : boolean;
function CheckInternetConnection_3 (const URL: String) : boolean;
function CheckUseProxy (Alias : string): string;
//procedure ReadProxyParams (var Proxy : TProxies);
procedure WriteProxyParams (var Proxy : TProxies);
function GetInetToStream (const fileURL : String; AStream : TStream): boolean;
function GetInetFile (const fileURL, FileName: String): boolean;
procedure ParseURL( AURL: string; Var HostName, FileName: String );
function ValidUrl (aUrl : string) : string;

//
// offline browsing
//

//function InternetAttemptConnect(dwReserved: DWORD): DWORD; stdcall;

{.$EXTERNALSYM InternetCheckConnectionA}
//function InternetCheckConnectionA(lpszUrl: PAnsiChar; dwFlags, dwReserved: DWORD): BOOL; stdcall;
{.$EXTERNALSYM InternetCheckConnectionW}
//function InternetCheckConnectionW(lpszUrl: PWideChar; dwFlags, dwReserved: DWORD): BOOL; stdcall;
{.$EXTERNALSYM InternetCheckConnection}
//function InternetCheckConnection(lpszUrl: PChar; dwFlags, dwReserved: DWORD): BOOL; stdcall;

function EmailValide (const EmailAdresse : string) : boolean;
function GetProxyInformation: string;
function GetConnexionInformation: string;


const
  {$EXTERNALSYM FLAG_ICC_FORCE_CONNECTION}
  FLAG_ICC_FORCE_CONNECTION       = $00000001;

//uses WebControl.pas; gmlib

function GetWBFormFieldValue (AWB : TWebBrowser;AFormName,AFieldName : string): string;
procedure SetWBFormFieldValue (AWB : TWebBrowser;AFormName,AFieldName,aValue : string);
procedure WBExecuteJavaScript(AWB : TWebBrowser; AScript : string);

implementation

uses
  Forms,CtnSysTools,CtnConsts,SysUtils,
{$ifndef noproxydlg}
  UDlgProxy,
{$endif}
  MSHTML_TLB,
  JclStrings,Registry;

const
  winetdll = 'wininet.dll';

(*
function InternetAttemptConnect; external winetdll name 'InternetAttemptConnect';
function InternetCheckConnectionA; external winetdll name 'InternetCheckConnectionA';
function InternetCheckConnectionW; external winetdll name 'InternetCheckConnectionW';
function InternetCheckConnection; external winetdll name 'InternetCheckConnectionA';
*)


function embeddedWebbrowserMode(bSet : Boolean; Mode: TIEMode; AppName: string = '') : LongInt;
const
  REG_KEY = 'Software\Microsoft\Internet Explorer\Main\FeatureControl\FEATURE_BROWSER_EMULATION';

var
  Reg: TRegistry;
  Value: LongInt;
  i : LongInt;

begin
  Result:=0;
  if( bSet ) and ( Mode = iemUnknown ) then
   Exit;

  if AppName = '' then
    AppName := ExtractFileName(Application.ExeName);

  if( bSet ) then
   case Mode of
     iemIE7 :  Value := 7000;
     iemIE8 : Value := 8888;
     iemIE9 : Value:=9999;
     else Value:=10001; // IE10 standards mode
   end
  else Value:=0;

  Reg:=nil;
  try
   Reg := TRegistry.Create();
   Reg.RootKey := HKEY_CURRENT_USER;
    if( Reg.OpenKey(REG_KEY, True) ) then
    begin
      if( bSet ) then
       begin
        Reg.WriteInteger(AppName, Value);
        Result:=Value;
       end
      else Value:=Reg.ReadInteger( AppName );
      Reg.CloseKey;
    end;
  except;
  end;

  if( Assigned( Reg )) then
   FreeAndNil(Reg);

  if( NOT bSet ) and ( Value > 0 ) then
  begin
   i:=Value div 1000;
   if( i >= 7 ) and ( i <= 10 ) then
    begin
        case i of
         7000  : Result:=Byte(iemIE7);
         8888  : Result:=Byte(iemIE8);
         9999  : Result:=Byte(iemIE9);
         10001 : Result:=Byte(iemIE10);
          else begin
                if( i >=10 ) then
                 Result:=Byte(iemIE10);
               end;
        end;
    end;
  end;
end;

function setEmbeddedWebbrowserMode(Mode: TIEMode; AppName: string = '') : boolean;
begin
 Result:=( embeddedWebbrowserMode(TRUE, Mode, AppName ) > 0 );
end;

function getEmbeddedWebbrowserMode( AppName: string = '' ) : TIEMode;
begin
 Result:= TIEMode( Byte( embeddedWebbrowserMode(FALSE, iemUnknown, AppName )));
end;

function GetFormByNumber(document: IHTMLDocument2;  formNumber: integer): IHTMLFormElement;
var
  forms: IHTMLElementCollection;

begin
  if document = nil then exit;

  forms := document.Forms as IHTMLElementCollection;
  if formNumber < forms.Length then
    result := forms.Item(formNumber,'') as IHTMLFormElement
  else
    result := nil;
end;

function GetFormByName(document: IHTMLDocument2;  formName: string): IHTMLFormElement;
var
  forms: IHTMLElementCollection;

begin
  if document = nil then exit;

  forms := document.Forms as IHTMLElementCollection;
  result := forms.Item(formName,'') as IHTMLFormElement;
end;

function GetFieldValue(fromForm: IHTMLFormElement; const fieldName: string): string;
var
  field: IHTMLElement;
  inputField: IHTMLInputElement;
  selectField: IHTMLSelectElement;
  textField: IHTMLTextAreaElement;

begin
  if fromform=nil then exit;

  field := fromForm.Item(fieldName,'') as IHTMLElement;
  if not Assigned(field) then
      result := ''
    else if field.tagName = 'INPUT' then
      begin
        inputField := field as IHTMLInputElement;
        if (inputField.type_ <> 'radio') and
           (inputField.type_ <> 'checkbox')
        then
          result := inputField.value
        else if inputField.checked then
          result := 'checked'
        else
          result := 'unchecked';
      end
      else if field.tagName = 'SELECT' then
      begin
        selectField := field as IHTMLSelectElement;
        result := selectField.value
      end
      else if field.tagName = 'TEXTAREA' then
        begin
        textField := field as IHTMLTextAreaElement;
        result := textField.value;
      end;
end;

procedure SetFieldValue(theForm: IHTMLFormElement;
      const fieldName: string; const newValue: string;
      const instance: integer=0);
    var
      field: IHTMLElement;
      inputField: IHTMLInputElement;
      selectField: IHTMLSelectElement;
      textField: IHTMLTextAreaElement;
begin
      field := theForm.Item(fieldName,instance) as IHTMLElement;
      if Assigned(field) then
      begin
        if field.tagName = 'INPUT' then
        begin
          inputField := field as IHTMLInputElement;
          if (inputField.type_ <> 'radio') and
             (inputField.type_ <> 'checkbox')
          then
            inputField.value := newValue
          else
            inputField.checked := (newValue = 'checked');
        end
        else if field.tagName = 'SELECT' then
        begin
          selectField := field as IHTMLSelectElement;
          selectField.value := newValue;
        end
        else if field.tagName = 'TEXTAREA' then
        begin
          textField := field as IHTMLTextAreaElement;
          textField.value := newValue;
        end;
      end;
end;

procedure SetWBFormFieldValue (AWB : TWebBrowser;AFormName,AFieldName,aValue : string);
var
   document: IHTMLDocument2;
   theForm: IHTMLFormElement;
   index: integer;

 begin
   if awb = nil then exit;

   document := AWB.document as IHTMLDocument2;
   theForm := GetFormByNumber(Document as IHTMLDocument2,0);
   if theForm <> nil then
      setFieldValue(theForm,AFieldName,AValue);
end;

function GetWBFormFieldValue (AWB : TWebBrowser;AFormName,AFieldName : string) : string;
var
   document: IHTMLDocument2;
   theForm: IHTMLFormElement;
   index: integer;

 begin
   Result := '';
   if awb = nil then exit;

   document := AWB.document as IHTMLDocument2;
   theForm := GetFormByNumber(Document as IHTMLDocument2,0);
   if theForm <> nil then
      Result := GetFieldValue(theForm,AFieldName);
end;

procedure WBExecuteJavaScript(AWB : TWebBrowser; AScript : string);
  { Make browser use selected font }
var
  Doc: IHTMLDocument2;      // current HTML document
  HTMLWindow: IHTMLWindow2; // parent window of current HTML document
  JSFn: string;             // stores JavaScipt function call
begin
  if AWB= nil then exit;
  
  // Get reference to current document
  try
    Doc := AWB.Document as IHTMLDocument2;
    if not Assigned(Doc) then Exit;
  // Get parent window of current document
    HTMLWindow := Doc.parentWindow;
    if not Assigned(HTMLWindow) then  Exit;
  except
  end;
  // Run JavaScript
  try
    JSFn := AScript;
    HTMLWindow.execScript(JSFn, 'JavaScript');
  except
    // handle exception in case JavaScript fails to run
  end;
end;

function GetProxyInformation: string;
var
  ProxyInfo: PInternetProxyInfo;
  Len: LongWord;
begin
  Result := '';
  Len := 4096;
  GetMem(ProxyInfo, Len);
  try 
    if InternetQueryOption(nil, INTERNET_OPTION_PROXY, ProxyInfo, Len) then
      if ProxyInfo^.dwAccessType = INTERNET_OPEN_TYPE_PROXY then 
      begin 
        Result := ProxyInfo^.lpszProxy 
      end; 
  finally 
    FreeMem(ProxyInfo); 
  end; 
end; 

function GetConnexionInformation: string; 
var 
//  ProxyInfo: PInternetPerConnOption;
  Len: LongWord;
begin
  Result := '';
  Len := 8192;
(*
  GetMem(ProxyInfo, SizeOf(TInternetPerConnOption));
  ProxyInfo^.Value.pszValue := StrAlloc(len);
  try
    ProxyInfo.dwOption := INTERNET_PER_CONN_AUTOCONFIG_URL;
    if InternetQueryOption(nil, INTERNET_OPTION_PER_CONNECTION_OPTION, ProxyInfo, Len) then
//      if ProxyInfo^.dwOption = WinInetEx.INTERNET_OPEN_TYPE_PROXY then
      begin
        Result := ProxyInfo^.Value.pszValue^;
      end;
  finally
    StrDispose (ProxyInfo^.Value.pszValue);
    FreeMem(ProxyInfo);
  end;
*)
end;

{************************************************************************** 
* NAME:    GetProxyServer 
* DESC:    Proxy-Server Einstellungen abfragen 
* PARAMS:  protocol => z.B. 'http' oder 'ftp' 
* RESULT:  [-] 
* CREATED: 08-04-2004/shmia 
*************************************************************************} 
procedure GetProxyServer(protocol: string; var ProxyServer: string; 
  var ProxyPort: Integer); 
var 
  i: Integer; 
  proxyinfo, ps: string; 
begin 
  ProxyServer := ''; 
  ProxyPort := 0; 

  proxyinfo := GetProxyInformation; 
  if proxyinfo = '' then 
    Exit; 

  protocol := protocol + '='; 

  i := Pos(protocol, proxyinfo); 
  if i > 0 then 
  begin 
    Delete(proxyinfo, 1, i + Length(protocol)); 
    i := Pos(';', ProxyServer); 
    if i > 0 then 
      proxyinfo := Copy(proxyinfo, 1, i - 1); 
  end; 

  i := Pos(':', proxyinfo); 
  if i > 0 then 
  begin 
    ProxyPort := StrToIntDef(Copy(proxyinfo, i + 1, Length(proxyinfo) - i), 0); 
    ProxyServer := Copy(proxyinfo, 1, i - 1) 
  end 
end; 


function EmailValide (const EmailAdresse : string) : boolean;
begin
    result := True;
    with TIdEMailAddressItem.Create(nil) do
    try
      try
        Text := EmailAdresse;
      except
        result := False;
        exit;
      end;
    finally
      Free;
    end;
end;

procedure ParseURL( AURL: string; Var HostName, FileName: String );
var
   I: Integer;

begin
  if Pos( 'http://', LowerCase( AURL ) ) <> 0 then
     System.Delete( AURL, 1, 7 );
  I := Pos( '/', AURL );
  if i = 0 then
     begin
       HostName := AURL;
       FileName := '';
     end
   else
     begin
       HostName := Copy( AURL, 1, I );
       FileName := Copy( AURL, I, Length( AURL ) - I + 1 );
     end;
  if ( Length( HostName ) > 0 ) and ( HostName[ Length( HostName ) ] = '/' ) then
     SetLength( HostName, Length( HostName ) - 1 );
End;

function ValidUrl (aUrl : string) : string;
var
  k,l : integer;
  s1,s2 : string;

begin
  Result := AUrl;
  k := pos ('/..',AUrl);
  if k <> 0 then
     begin
       s1 := copy (aUrl,1,k-1);
       s2 := copy (aUrl,k+3,length(AUrl));
       Result := ValidUrl(copy (aUrl,1,StrLastPos('/',s1)-1)+s2);

     end;
end;

function CheckInternetConnection_1 (const URL: String) : boolean;
var
  error : boolean;
  source,dest : string;
  HostName: String;
  fileName : string;

begin
  Result := true;
  dest := ExtractFilePath(Application.ExeName) + 'CheckConnection.html';
  ParseURL( URL, HostName, FileName );
  if (FileName = '') or (FileName='/') then
     FileName := 'CheckConnection.html';
  Source := 'http://'+url+FileName;
//  Result := (UrlDownloadToFile(nil, PChar(source), PChar(Dest), 0, nil) = 0);
end;

function CheckInternetConnection_2 (const URL: String; const UserName: String; const Password: String) : boolean;
Var
  hSession, hConnect, hRequest: hInternet;
  HostName: String;
  fileName : string;
  AcceptType: LPStr;
  Buffer: Pointer;
  BufferLength, Index: DWord;
  Data: Array[ 0..1024 ] Of Char;
  Agent: String;
  InternetFlag: DWord;
  RequestMethod: PChar;
  FReferer: String;
  TempStr: String;
  FStringResult: String;
  F: File;

  Procedure CloseHandles;
  Begin
    InternetCloseHandle( hRequest );
    InternetCloseHandle( hConnect );
    InternetCloseHandle( hSession );
  End;

Begin
  Result := false;
  Try
    ParseURL( URL, HostName, FileName );
    if (FileName = '') or (FileName='/') then
       FileName := 'CheckConnection.html';
    Agent := 'CheckConnected';
{$WARNINGS OFF}
    hSession := InternetOpen( PChar( Agent ), INTERNET_OPEN_TYPE_PRECONFIG, Nil, Nil, 0 );
    hConnect := InternetConnect( hSession, PChar( HostName ), INTERNET_DEFAULT_HTTP_PORT, PChar( UserName ), PChar( Password ), INTERNET_SERVICE_HTTP, 0, 0 );
    Result := hConnect <> nil;

    RequestMethod := 'GET';
    InternetFlag := INTERNET_FLAG_RELOAD;
{$ifdef ver185}
    AcceptType := PChar( 'Accept: ' + '*/*' );
{$else}
    AcceptType := PAnsiChar( 'Accept: ' + '*/*' );
{$endif}

    hRequest := HttpOpenRequest( hConnect, RequestMethod, PChar( FileName ), HTTP_VERSION, PChar( FReferer ), @AcceptType, InternetFlag, 0 );

    Result := hRequest <> nil;

    HttpSendRequest( hRequest, Nil, 0, Nil, 0 );
    Index := 0;
    BufferLength := 1024;
    GetMem( Buffer, BufferLength );
    Result := HttpQueryInfo( hRequest, HTTP_QUERY_CONTENT_LENGTH, Buffer, BufferLength, Index );
    FreeMem( Buffer );

{.$WARNINGS ON}
    CloseHandles;
  Except
    Result := False;
  End;
End;

function CheckInternetConnection_3 (const URL: String) : boolean;
begin
//  Result := InternetCheckConnection(PChar(url),FLAG_ICC_FORCE_CONNECTION,0);
  Result:= InternetCheckConnection('http://www.google.com', FLAG_ICC_FORCE_CONNECTION, 0);
end;

function CheckInternetConnection_4 (const URL: String) : boolean;
var
  aStream : TMemoryStream;
  HostName: String;
  fileName : string;

begin
  ParseURL( URL, HostName, FileName );
  if (FileName = '') or (FileName='/') then
     FileName := 'CheckConnection.html';
  AStream := TMemoryStream.Create;
  try
    Result := not GetInetToStream ('http://'+URL+FileName,AStream);
  finally
    AStream.Free;
  end;
end;

function CheckInternetConnection (const URL: String) : boolean;
begin
//  Result := CheckInternetConnection_2(url,'','');
//  Result := CheckInternetConnection_4(url);
  Result := true;
end;

procedure ReadProxyParams (var Proxy : TProxies);
var
  reg : TRegistry;
  IEProxyOverride : string;
  NetscapeProfiles : TStringList;
  b : boolean;
  s : string;
  l : TStringList;
  GlobalUserOffLine : boolean;

  procedure Lecture;
  begin
    with Proxy do
    begin
      try
         try
           b := reg.ReadBool('ProxyEnable');
         except
           reg.WriteBool('ProxyEnable',false);
           b := false;
         end;
         try
           s := reg.ReadString('AutoConfigURL');
         except
           s := '';
         end;
         if b then
            begin
              ProxyType := ptManual;
              IEProxyOverride := reg.ReadString('ProxyOverride');
              S := reg.ReadString('ProxyServer');
              l := TStringList.Create;
              try
                l.CommaText := S;
//                s := l.values['http'];
                http.Server := ExtractWord(1,s,[':']);
                http.Port := StrToInt(ExtractWord(2,s,[':']));
              finally
                l.Free;
              end;
            end
          else
            begin
              if s = '' then
                 begin
                   proxyType := ptNoProxy;
                 end
               else
                 proxyType := ptAutomatic;
            end;
      except
      end;
    end;  
  end;

begin
  Reg := TRegistry.Create(KEY_ALL_ACCESS);
  fillChar (Proxy,SizeOf(Proxy),0);
  with Proxy do
  try
    reg.RootKey := HKEY_CURRENT_USER;
    if reg.OpenKey('\Software\Microsoft\Windows\CurrentVersion\Internet Settings', false) then
       Lecture;
    reg.RootKey := HKEY_LOCAL_MACHINE;
    if reg.OpenKey('\software\Microsoft\Windows\CurrentVersion\Internet Settings', false) then
       Lecture;
(*
    reg.RootKey := HKEY_LOCAL_MACHINE;
    if reg.OpenKey('\Software\Microsoft\Windows\CurrentVersion\Internet Settings', false) then
       Lecture
     else
       begin
         reg.RootKey := HKEY_CURRENT_USER;
         if reg.OpenKey('\Software\Microsoft\Windows\CurrentVersion\Internet Settings', false) then
            Lecture;
       end;
*)
    reg.CloseKey;
  finally
    reg.free;
  end;
end;

procedure WriteProxyParams (var Proxy : TProxies);
var
  reg : TRegistry;
  IEProxyOverride : string;
  NetscapeProfiles : TStringList;

begin
  Reg := TRegistry.Create(KEY_ALL_ACCESS);
  with Proxy do
  try
    reg.RootKey := HKEY_CURRENT_USER;
    if reg.OpenKey('\Software\Microsoft\Windows\CurrentVersion\Internet Settings', true) then
       begin
         case ProxyType of
           ptNoProxy:
       begin
         reg.WriteBool('ProxyEnable', false);
         reg.DeleteValue('AutoConfigURL');
       end;
     ptAutomatic:
       begin
         reg.WriteBool('ProxyEnable', false);
         reg.WriteString('AutoConfigURL', AutoAddr);
       end;
     ptManual:
       begin
         reg.WriteBool('ProxyEnable', true);
         reg.DeleteValue('AutoConfigURL');
         IEProxyOverride := IgnoreAddr;
         if IgnoreLocal then begin
           IEProxyOverride := IEProxyOverride +';<local>';
         end;
         reg.WriteString('ProxyOverride', IEProxyOverride);
         reg.WriteString('ProxyServer',
                         'ftp=' + Ftp.Server + ':'+inttostr(Ftp.Port)+';'+
                         'gopher=' + Gopher.Server +':'+inttostr(Gopher.Port)+';'+
                         'http=' + Http.Server +':'+inttostr(Http.Port)+';'+
                         'https=' + Https.Server +':'+inttostr(Https.Port)+';'+
                         'socks=' + Socks.Server +':'+inttostr(Socks.Port));
       end;
   end;
   reg.CloseKey;
  end;
  finally
    reg.free;
  end;
end;

function CheckUseProxy (Alias : string): string;
var
  Proxy : TProxies;
  l : TStringList;
  LoginPrompt : boolean;
  Username,Password : string;
  BasicAuth : boolean;

begin
  Result := Alias;
  ReadProxyParams (Proxy);
  case Proxy.ProxyType of
    ptNoProxy:
       begin
       end;
     ptAutomatic:
       begin
         if Proxy.AutoAddr = '' then
            begin
              l := TStringList.Create;
              try
                l.CommaText := Alias;
                l.values [stProxyUserName] := '';
                l.values [stProxyPassword] := '';
                l.values [stProxyAuthentication] := 'false';
                LoginPrompt := StrToBoolean(l.values [stLoginPromptProxy]);
{$ifndef noproxydlg}
                if loginPrompt then
                   if IdentificationProxyInternet (username,password, BasicAuth) then
                      begin
                        l.values [stProxyUserName] := username;
                        l.values [stProxyPassword] := password;
                        l.values [stProxyAuthentication] := StrBoolean[basicauth];
                      end;
{$endif}
                l.values [stProxyServer] := Proxy.Http.Server;
                l.values [stProxyPort] := IntToStr(Proxy.Http.Port);
                Result := L.CommaText;
              finally
                l.Free;
              end;
            end
          else
            begin
            end;
       end;
     ptManual:
       begin
         l := TStringList.Create;
         try
           l.CommaText := Alias;
           l.values [stProxyUserName] := '';
           l.values [stProxyPassword] := '';
           l.values [stProxyAuthentication] := 'false';
           LoginPrompt := StrToBoolean(l.values [stLoginPromptProxy]);
{$ifndef noproxydlg}
           if loginPrompt then
              if IdentificationProxyInternet (username,password, BasicAuth) then
                 begin
                   l.values [stProxyUserName] := username;
                   l.values [stProxyPassword] := password;
                   l.values [stProxyAuthentication] := StrBoolean[basicauth];
                 end;
{$endif}
           l.values [stProxyServer] := Proxy.Http.Server;
           l.values [stProxyPort] := IntToStr(Proxy.Http.Port);
           Result := L.CommaText;
         finally
           l.Free;
         end;
       end;
  end;

end;

function GetInetFile (const fileURL, FileName: String): boolean;
const BufferSize = 1024;
var
  hSession, hURL: HInternet;
  Buffer: array[1..BufferSize] of Byte;
  BufferLen: DWORD;
  f: File;
  sAppName: string;

begin
 Result:=False;
 sAppName := ExtractFileName(Application.ExeName);
 sAppName := 'Mozilla/5.0 (Windows; U; MSIE 7.0; Windows NT 6.0)';
 hSession := InternetOpen(PChar(sAppName),
                INTERNET_OPEN_TYPE_PRECONFIG,
               nil, nil, 0);
 try
  hURL := InternetOpenURL(hSession, PChar(fileURL), nil,0,0,0);
  try
   if hURL = nil then Exit;
   AssignFile(f, FileName);
   Rewrite(f,1);
   repeat
    InternetReadFile(hURL, @Buffer, SizeOf(Buffer), BufferLen);
    BlockWrite(f, Buffer, BufferLen)
   until BufferLen = 0;
   CloseFile(f);
   Result:=True;
  finally
   InternetCloseHandle(hURL)
  end
 finally
  InternetCloseHandle(hSession)
 end
end;

function GetInetToStream (const fileURL : String; AStream : TStream): boolean;
const BufferSize = 1024;
var
  hSession, hURL: HInternet;
  Buffer: array[1..BufferSize] of Byte;
  BufferLen: DWORD;
  f: File;
  sAppName: string;

begin
 Result:=False;
 if AStream = nil then exit;

 AStream.Size := 0;
 sAppName := ExtractFileName(Application.ExeName);
 sAppName := 'Mozilla/3.0+(compatible;+Indy+Library)';
 sAppName := 'Mozilla/5.0 (Windows; U; MSIE 7.0; Windows NT 6.0)';
 hSession := InternetOpen(PChar(sAppName),
                INTERNET_OPEN_TYPE_PRECONFIG,
               nil, nil, 0);
 try
  hURL := InternetOpenURL(hSession, PChar(fileURL), nil,0,0,0);
  try
   repeat
    InternetReadFile(hURL, @Buffer, SizeOf(Buffer), BufferLen);
    AStream.Write (Buffer, BufferLen);
   until BufferLen = 0;
   AStream.Position := 0;
   Result:=True;
  finally
   InternetCloseHandle(hURL)
  end
 finally
  InternetCloseHandle(hSession)
 end
end;



end.

uses 
  WinInet; 

{...} 

function IsConnectedToInternet: Boolean; 
var 
  dwConnectionTypes: DWORD; 
begin 
  dwConnectionTypes := 
    INTERNET_CONNECTION_MODEM + 
    INTERNET_CONNECTION_LAN + 
    INTERNET_CONNECTION_PROXY; 
  Result := InternetGetConnectedState(@dwConnectionTypes, 0); 
end; 

procedure TForm1.Button1Click(Sender: TObject); 
begin 
  if IsConnectedToInternet then 
    ShowMessage('Connected.') 
  else 
    ShowMessage('Not Connected.') 
end; 

{**********************************************************} 
{2. Dynamic linking. } 

function IsConnectedToInternet(lpdwFlags: LPDWORD): Boolean; 
const 
  WininetDLL = 'wininet.dll'; 
var 
  hWininetDLL: THandle; 
  dwReserved: DWORD; 
  fn_InternetGetConnectedState: function(lpdwFlags: LPDWORD; dwReserved: DWORD): BOOL; stdcall; 
begin 
  Result := False; 
  dwReserved := 0;
  hWininetDLL := LoadLibrary(WininetDLL); 
  if hWininetDLL > 0 then 
  begin 
    @fn_InternetGetConnectedState := GetProcAddress(hWininetDLL,'InternetGetConnectedState'); 
    if Assigned(fn_InternetGetConnectedState) then 
    begin 
      Result := fn_InternetGetConnectedState(lpdwFlags, dwReserved); 
    end; 
    FreeLibrary(hWininetDLL); 
  end else 
   raise Exception.Create('Unable to locate function InternetGetConnectedState in library ' + WininetDLL); 

end; 

procedure TForm1.Button1Click(Sender: TObject); 
const 
  INTERNET_CONNECTION_MODEM = 1; 
  INTERNET_CONNECTION_LAN = 2; 
  INTERNET_CONNECTION_PROXY = 4; 
  INTERNET_CONNECTION_MODEM_BUSY = 8; 
var 
  dwConnectionTypes: DWORD; 
begin 
  dwConnectionTypes := 
    INTERNET_CONNECTION_MODEM + 
    INTERNET_CONNECTION_LAN + 
    INTERNET_CONNECTION_PROXY; 
  if IsConnectedToInternet(@dwConnectionTypes) then 
    ShowMessage('Connected.') 
  else 
    ShowMessage('Not Connected.') 
end; 





10. Connaître le type de la connexion Internet

uses wininet;

 

Function ConnectionKind :boolean;
var
  flags: dword;

begin
  Result := InternetGetConnectedState(@flags, 0);
  if Result then
     begin
       if (flags and INTERNET_CONNECTION_MODEM) = INTERNET_CONNECTION_MODEM then
          begin
      showmessage('Modem');
    end;
    if (flags and INTERNET_CONNECTION_LAN) = INTERNET_CONNECTION_LAN then
    begin
      showmessage('LAN');
    end;
    if (flags and INTERNET_CONNECTION_PROXY) = INTERNET_CONNECTION_PROXY then
    begin
      showmessage('Proxy');
    end;
    if (flags and INTERNET_CONNECTION_MODEM_BUSY)=INTERNET_CONNECTION_MODEM_BUSY
     then  begin
       showmessage('Modem Busy');
     end;
   end;
end;

 

Begin
  IdMessage1:=TIdMessage.Create(nil);
  IdSMTP1:=TIdSMTP.Create(nil);

  With IdMessage1 do
  Begin
    CharSet:='iso-8859-1';
    Encoding:=meMIME;
    ContentType:='text/html';
    { si contenu html }
    Body.Add('Mon message ');
    From.Text:='moi@mondomaine.com';
    Recipients.EMailAddresses:='toi@tondomaine.com';
    Subject:='mon sujet';
    TIdAttachment.Create(IdMessage1.MessageParts,'tralala.pdf);
    { tralala.pdf est la piece jointe }
  End;
  IdSMTP1.Host:='mail.monserveur.com';
  { connexion au serveur de messagerie }
  IdSMTP1.Connect();

  try
    IdSMTP1.send(IdMessage1);
  finally
    IdSMTP1.Disconnect;
    { Et on pense a se déconnecter }
  End;
  { et a libérer les objets créés }
  IdMessage1.Free;
  IdSMTP1.Free;
End;


A noter que IdMessageClient.pas a un bug : on ne peut pas avoir de contenu html avec une piece jointe. (ou l'un ou l'autre) Pour corriger ce prb : modifier IdMessageClient.pas (composant Indy, Borland\Delphi7\Sources\Indy\) ligne 359 et 377 remplacer text/plain par text/html


 
  I've written a small app that modifies a setting for IE and need to somehow tell 
  IE to re-read the registry settings. 
  Does anyone know of an API call or message that will do this? 
} 

uses 
  WinInet; 

procedure IE_Reread_Registry_Settings; 
var 
  HInet: HINTERNET; 
begin 
  hInet := InternetOpen(PChar('YourAppName'), INTERNET_OPEN_TYPE_DIRECT, 
    nil, nil, INTERNET_FLAG_OFFLINE); 
  try 
    if hInet <> nil then 
      InternetSetOption(hInet, INTERNET_OPTION_SETTINGS_CHANGED, nil, 0); 
  finally 
    InternetCloseHandle(hInet); 
  end; 
end;

 
  Here is some code I successfully used te determine 
  the DEFAULT mailaccount, which is used in 
  Outlook Express, to send outgoing mail via SMTP. 
} 

procedure TForm1.ReadRegistryDefaults; 
var 
  Registry: TRegistry; 
  AccountStr: string; 
begin 
  Reg := TRegistry.Create(KEY_ALL_ACCESS);
  try 
    Registry.RootKey := hkey_CURRENT_USER;
    if Registry.OpenKey('software\microsoft\internet account manager', False) then  {} 
    begin 
      AccountStr := Registry.ReadString('default mail account'); 
      Registry.CloseKey; 
      if (AccountStr <> '') then 
        if Registry.OpenKey('software\microsoft\internet account manager\accounts\' + 
          AccountStr, False) then  {} 
        begin 
          Edit_Server.Text  := Registry.ReadString('SMTP Server'); 
          Edit_Account.Text := Registry.ReadString('SMTP Email Address'); 
          Registry.CloseKey; 
        end; 
    end; 
  finally 
    Registry.Free; 
  end; 
end; 

uses 
  WinInet; 


procedure TForm1.Button1Click(Sender: TObject); 
var 
  ProxyServer: string; 
  ProxyPort: Integer; 
begin 
  GetProxyServer('http', ProxyServer, ProxyPort); 
  Label1.Caption := ProxyServer; 
  label2.Caption := IntToStr(ProxyPort); 
end; 



uses 
  UrlMon; 

function DownloadFile(SourceFile, DestFile: string): Boolean; 
begin 
  try 
    Result := UrlDownloadToFile(nil, PChar(SourceFile), PChar(DestFile), 0, 
      nil) = 0; 
  except 
    Result := False; 
  end; 
end; 

procedure TForm1.Button1Click(Sender: TObject); 
var 
  k, p: Integer; 
  Source, dest, ext: string; 
begin 
  for k := 0 to WebBrowser1.OleObject.Document.Images.Length - 1 do 
  begin 
    Source := WebBrowser1.OleObject.Document.Images.Item(k).Src; 
    p := LastDelimiter('.', Source); 
    ext := UpperCase(Copy(Source, p + 1, Length(Source))); 
    if (ext = 'GIF') or (ext = 'JPG') then 
    begin 
      p  := LastDelimiter('/', Source); 
      dest := ExtractFilePath(ParamStr(0)) + Copy(Source, p + 1, 
        Length(Source)); 
      DownloadFile(Source, dest); 
    end; 
  end; 
end; 






function IsConnectedToNet(HostIP: string; HostPort, CancelTimeMs: Word; 
  FirstOctet: Byte; PError: PChar): Boolean; 

{GENERAL EXPLANATION: 

This function returns a Boolean value indicating if the computer is connected to a desired 
subnet, in particular to Internet. 

My basic need was to know periodically, say at each 5 seconds, if a computer was connectable or not 
to Internet, by means of a modem connection (dial-up and cable-modem) or a LAN connection (Microsoft 
ICS and a generic proxy like Socks5). 

After trying to use WinInet and some other stuff, I concluded all that was too much slow and 
not precise. 

Then I turned back to basic Winsock and got the general function here described which, using a 
clever timing schema, can respond usually in less than one second what is the condition of a general 
kind of connection. 

It tests if a machine is TCP/IP connectable to a supplied argument HostIP address, typical to that 
class of IP addresses or subnet on which we are interested. 
So, if using Microsoft ICS, a client machine could specify HostIP address 192.168.0.1 or any 
other address of class 192.168.0.XXX to test for a connection to the ICS server machine. 
Correspondly, if interested in testing the direct access to Internet it could be specified any 
other HostIP address valid on Internet, preferably one "near" to its own area, to speed up even more 
the process. 

The argument HostPort permits to specify a port number to be used during testing. 
This number is not very important, as we are not really interested in connecting to HostIP address, 
as the kind of information we need is much more of "router" nature. 
So, even if the HostIP address does not possess a service operating on the specified port, the 
function can detect if the HostIP address is connectable or not, just using a simple timing schema. 

The main idea is that if there isn't a connectable route to a specified HostIP address, then the system 
returns this information in a very fast way. If it takes a longer time, then this is because connection 
is possible (there is a route, even if is not possible a connection...). 

The argument CancelTimeMs permits to specify the maximum time in miliseconds the function will wait 
until give up and conclude the connection state is true. Usually a value of 1000 ms is enough, but 
some experimentation may be necessary to compensate for local network latency times and so on. 

The argument FirstOctet permits to vary randomically the final IP address used in testing. 
This is provided in order to prevent causing abuse, by imposing a heavy access load on a same fixed and 
living IP address. It indicates the order number from 1 to 4 (left to right) of the first octet in 
HostIP address from which randomizing is to be applied. Its use is optional, as a value of 0 or greater 
than 4 results in no randomizing at all. In general, using for HostIP an address in your Internet area, 
a value of 3 or 4 for FirstOctet is a good choice. 

The last argument PError is optional (can be nil) and corresponds to a buffer of 255 characters 
maximum length, that can be used to collect the error messages issued by the function. 
Its main use is possibly for debugging or instructional purposes. 


CODING: 
} 
uses Winsock; 


  { Declaration of global variables } 
var 
  WaitTimeMs: WORD; 
  InitialTick, DifTick: DWORD; 


  procedure TForm.FormCreate(Sender: TObject); 
  begin 
    Randomize;  // Generates a new random randomizing seed 
  end; 


{ Auxiliary Winsock blocking hook function (can't be an object method). 
  Consult Winsock API WSASetBlockingHook function for details } 
  function BlockingHookProc: Boolean; stdcall; 
  begin 
    { Returns False to end Winsock internal testing loop } 
    Result := False; 

    { Verify time expiration, taking into account rare but possible counter recycling (49.7 days) } 
    if GetTickCount < InitialTick then DifTick := $FFFFFFFF - InitialTick + GetTickCount 
    else 
      DifTick := GetTickCount - InitialTick; 

    { Limit time expired, then cancel Winsock operation } 
    if (DifTick > WaitTimeMs) and WSAIsBlocking then WSACancelBlockingCall; 
  end; 


  function IsConnectedToNet(HostIP: string; HostPort, CancelTimeMs: Word; 
    FirstOctet: Byte; PError: PChar): Boolean; 
  var 
    GInitData: TWSADATA; 
    SockDescript: TSocket; 
    SockAddr: TSockAddr; 
    NameLen: Integer; 

    { Auxiliary procedure just to format error string } 
    procedure SaveError(Proc: string; const LastError: Integer); 
    begin 
      StrLCopy(PError, PChar(Proc + ' - Error no.' + IntToStr(LastError)), 255); 
    end; 

  { Auxiliary function to return a random IP address, but keeping some desired octets fixed. 
    FirstOctet gives the order of the octet (1 to 4, left to right) from which to randomize } 
    function GetRandomSimilarIP(InitIP: string): string; 
    var 
      Index: Integer; 
      P1, P2: PChar; 
    begin 
      Result := ''; 

      InitIP := InitIP + '.';  // Final dot added to simplify algorithm 

      P1 := @InitIP[1]; 

      for Index := 1 to 4 do 
      begin  // Extracts octets from initial IP address 
        P2 := StrPos(P1, '.'); 

        if Index < FirstOctet then Result := Result + Copy(P1, 0, P2 - P1) 
        else 
          Result := Result + IntToStr(1 + Random(254)); 

        if Index < 4 then Result := Result + '.' 
        else 
          Break; 

        P1 := P2 + 1; 
      end; 
    end; 
  begin 
    { Inicializes as not connected } 
    Result := False; 

    WaitTimeMs := CancelTimeMs; 

    { Inicializes error string } 
    if PError <> nil then PError[0] := #0; 

    { Inicializes Winsock } 
    if WSAStartup($101, GInitData) <> 0 then 
    begin 
      if PError <> nil then SaveError('WSAStartup', WSAGetLastError); 
      Exit; 
    end; 

    try 
      { Establishes Winsock blocking hook routine } 
      if WSASetBlockingHook(@BlockingHookProc) = nil then 
      begin 
        if PError <> nil then SaveError('WSASetBlockingHook', WSAGetLastError); 
        Exit; 
      end; 

      try 
        { Creates a new socket } 
        SockDescript := Socket(PF_INET, SOCK_STREAM, IPPROTO_TCP); 

        if SockDescript = INVALID_SOCKET then 
        begin 
          if PError <> nil then SaveError('Socket', WSAGetLastError); 
          Exit; 
        end; 

        try 
          { Initializes local socket data } 
          SockAddr.sin_family := AF_INET; 
          SockAddr.sin_port := 0;       // System will choose local port from 1024 to 5000 
          SockAddr.sin_addr.S_addr := 0; 
          // System will choose local IP address, if multi-homed 

          { Associates local IP and port with local socket } 
          if Bind(SockDescript, SockAddr, SizeOf(SockAddr)) <> 0 then 
          begin 
            if PError <> nil then SaveError('Bind', WSAGetLastError); 
            Exit; 
          end; 

          { Initializes remote socket data } 
          SockAddr.sin_family := AF_INET; 
          SockAddr.sin_port   := htons(HostPort);  // Any port number different from 0 

          if FirstOctet in [1, 4] then  // Any valid IP address on desired subnet 
            SockAddr.sin_addr := in_addr(inet_addr(PChar(GetRandomSimilarIP(HostIP)))) 
          else 
            SockAddr.sin_addr := in_addr(inet_addr(PChar(HostIP))); 

          { Inicializes time counter } 
          InitialTick := GetTickCount; 

          { Tries to connect } 
          if Connect(SockDescript, SockAddr, SizeOf(SockAddr)) <> 0 then 
          begin 
            { Tests if it is connected } 
            Result := (WSAGetLastError = WSAECONNREFUSED) or  // Connection refused (10061) 
              (WSAGetLastError = WSAEINTR) or 
              // Interrupted system call (10004) 
              (WSAGetLastError = WSAETIMEDOUT); 
            // Connection timed out (10060) 

            { It may have occurred an error but testing indicated being connected } 
            if PError <> nil then SaveError('Connect', WSAGetLastError); 
          end 
          { No error } 
          else 
          begin 
            NameLen := SizeOf(SockAddr); 

            { Tries to get remote IP address and port } 
            Result := (GetPeerName(SockDescript, SockAddr, NameLen) = 0); 

            if not Result and (PError <> nil) then 
              SaveError('GetPeerName', WSAGetLastError); 
          end; 
        finally 
          CloseSocket(SockDescript);  // Frees the socket 
        end; 
      finally 
        WSAUnhookBlockingHook;  // Deactivates the blocking hook 
      end; 
    finally 
      WSACleanup;  // Frees Winsock 
    end; 
  end; 


// Examples: 

var 
  KConnected: Boolean; 
  PError: array[0..255] of Char; 

  {--- To verify connection to Internet and show error message returned ---} 
  KConnected := IsConnectedToNet('81.29.65.150', 80, 1000, 3, PError); 

  if StrLen(PError) > 0 then 
    ShowMessage('IsConnectedToNet (' + IntToStr(Integer(KConnected)) + ') returned error ' + PError); 

  {--- To just verify connection to Internet ---} 
  KConnected := IsConnectedToNet('81.29.65.150', 80, 1000, 3, nil); 



