{ 14/08/2015 21:48:29 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 10.62.63.46)  }
{ 11/05/2014 15:15:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 16:47:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 12/01/2011 23:16:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:26:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{   PROJET : Objets containers
    unité SoapClient.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit SoapClient;
{.$define UseFastNet}

interface

uses
  Windows,Classes,DB,
{$ifndef LibCtnHEDesign}
  SOAPDispatcher,
  SOAPOXParser,
  SOAPConsts,
{$endif}
 IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient,idhttp;

type
  TSoapClientRequest = class (TComponent)
  private
    Fhttp: TIdHTTP;
    FRequestName : ansiString;
    FRequest : ansiString;
    FFailure : integer;
    FSuccess : integer;
    FServer : ansiString;
    FConnectionFailed : integer;
{$ifndef LibCtnHEDesign}
    FSoapParser : TSOAPOpenXMLParser;
    FSoapRequest : TSOAPRequest;
{$endif}
    FCompress : boolean;
    FMimeEncode : boolean;
    FEncrypt : boolean;
    FEncryptPhrase : ansiString;
    FEncryptKey : ansiString;
    FContentLength : integer;
    function GetTimeout : integer;
    procedure SetTimeout (value : integer);
    function GetValues(name : ansiString): ansiString;
    function GetResponse : ansiString;
    function GetFailure : boolean;
    function GetSuccess : boolean;
    function GetConnectionFailed : boolean;
    function GetPort : integer;
    procedure SetPort (value : integer);
    function GetHost : ansiString;
    procedure SetHost (value : ansiString);
    function GetHeader : ansiString;
    procedure SetHeader (value : ansiString);
    property Header : ansiString read GetHeader write SetHeader;
  protected
    procedure SoapHTTPDisconnected(Sender: TObject);
{$ifdef ver185}
    procedure SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode; AWorkCount: Integer);
    procedure SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Integer);
{$else}
    procedure SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode; AWorkCount: Int64);
    procedure SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Int64);
{$ifdef ver230}
{$else}
//    procedure SoapHTTPConnected(Sender: TObject);
//    procedure SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode;const AWorkCount: Integer);
//    procedure SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; const AWorkCountMax: Integer);
{$endif}
{$endif}
    procedure SoapHTTPWorkEnd(Sender: TObject; AWorkMode: TWorkMode);
    procedure SoapHTTPStatus(ASender: TObject; const AStatus: TIdStatus; const AStatusText: String);
  public
    constructor Create (AOwner : TComponent); override;
    constructor CreateAndLoadSettings (AOwner : TComponent; const AliasDatabase : ansiString; Key : hkey = HKEY_CURRENT_USER);
    destructor Destroy; override;
    procedure LoadSettings (const AliasDatabase : ansiString; Key : hkey = HKEY_CURRENT_USER);
    procedure Execute;
    property Success : boolean read GetSuccess;
    property Failure : boolean read GetFailure;
    property ConnectionFailed : boolean read GetConnectionFailed;
    property Values[name : ansiString] : ansiString read GetValues;
    function ValueAsBoolean(name : ansiString) : boolean;
    procedure Add (const value : ansiString);
    procedure AddTag (const tagname,value : ansiString);
    procedure AddTagDate (ADate : TDateTime;const tagname,value : ansiString);
    procedure AddTagCDATA (const tagname,value : ansiString);
    procedure AddAndCompress (const tagname,value : ansiString);
    procedure AddAndMimeEncode (const tagname,value : ansiString);
    procedure ClearRequest;
    function SoapRequest : ansiString;
    function SoapResponse : ansiString;
  published
    property RequestName : ansiString read FRequestName write FRequestName;
    property Request : ansiString read FRequest write FRequest;
    property Response : ansiString read GetResponse;
    property Port : integer read GetPort write SetPort;
    property Host : ansiString read GetHost write SetHost;
    property Server : ansiString read FServer write FServer;
    property TimeOut : integer read GetTimeOut write SetTimeOut;
    property EncryptPhrase : ansiString read FEncryptPhrase write FEncryptPhrase;
    property EncryptKey : ansiString read FEncryptKey write FEncryptKey;
    property Compress : boolean read FCompress write FCompress;
    property MimeEncode : boolean read FMimeEncode write FMimeEncode;
    property Encrypt : boolean read FEncrypt write FEncrypt;
  end;

procedure LoadSoapSettings (const AliasDatabase : ansiString; ASoapClient : TSoapClientRequest;Key : hkey = HKEY_CURRENT_USER);
function SOAPExistRecords (const DatabaseName,tableName,whereClause : ansiString; paramType : array of TFieldType; ParamValues : array of const) : integer;

implementation


uses
{$ifdef fmx}
  FMX.Controls,
  fmx.Forms,
  System.UITypes,
{$else}
  Controls,
  Forms,
  InternetTools,
{$endif}
  Registry,
  UMessages,
  SysUtils,HttpApp,
  Constantes,
  XMLTools,
  XMLDatasetUtils,
  jclMime,
  CtnSysTools,
{$ifdef VER180}
  xdomCore,
{$else}
{$ifdef ver185}
  xdom_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  SetString,
  unitComp_logtofile,
  CtnConsts;

var
  fApplicationServices  : ansiString;
  fProxyAuthentification : boolean;
  fProxyServer : ansiString;
  fProxyPort : integer;
  fProxyUsername : ansiString;
  fProxyPassword : ansiString;
  fUserAgent : ansiString;
  fHttpPort : integer;
  fHttpReadTimeOut : integer;
  fSoapHostService : ansiString;

procedure WriteToLogFile (s : ansiString);
var
  c : integer;
  dest : ansiString;

begin
  with TLogToFile.Create (nil) do
  try
{$ifdef fmx}
    LogFileName := 'log.log';
{$else}
    LogFileName := ChangeFileExt(Application.ExeName,'.log');
{$endif}
    WriteToLogFile('['+DateTimeToStr(Now)+'] '+s,0,0);
    with TRegistry.Create do
    try
      RootKey := HKEY_CURRENT_USER;
      OpenKey(stKeySoftware+Application.Title,true);
      try
        c := ReadInteger('senddebug');
//        s := ReadString('mailsenddebug');
      except
        c:= 0;
        WriteInteger('senddebug',0);
      end;
    finally
      Free;
    end;
(*
    if (c <> 0) and (s <> '') then
       with TIdSmtp.Create (nil) do
       try
         QuickSend('mercure.acta.asso.fr','Debug '+Application.ExeName,dest,'itb@itbfr.org','['+DateTimeToStr(Now)+'] '+s);
       finally
         Free;
       end;
*)
  finally
    Free;
  end;
end;


procedure LoadSoapSettings (const AliasDatabase : ansiString; ASoapClient : TSoapClientRequest;Key : hkey = HKEY_CURRENT_USER);
var
  subKey : ansiString;
  s : ansiString;
  i : integer;
  l : TStringList;
  RegistrySubKey : ansiString;

begin
  RegistrySubKey := '';
  i := pos ('/',AliasDatabase);
  if  i <> 0 then
     begin
       S := Copy (AliasDatabase,0,i-1);
       RegistrySubKey := copy (AliasDatabase,i+1,length(AliasDatabase));
     end
   else
     S := AliasDatabase;

  if RegistrySubKey <> '' then
     subKey := stKeyAliasDatabase+RegistrySubKey
   else
     subKey := stKeyAliasDatabase;

  S := GetStringKeyValue (S,stKeyAliasDatabase,subKey,Key);
  l := TStringList.Create;
  try
    l.CommaText := s;
    s := l.values [sthttpport];
    if s <> '' then
       ASoapClient.Port := StrToInt(s);
    if StrToBoolean(l.values [stUseProxy]) then
       begin
         ASoapClient.FHttp.ProxyParams.ProxyServer := l.values [stProxyServer];
         ASoapClient.FHttp.ProxyParams.ProxyUsername := l.values [stProxyUsername];
         ASoapClient.FHttp.ProxyParams.ProxyPassword := MimeDecodeString(l.values [stProxyPassword]);
         ASoapClient.FHttp.ProxyParams.BasicAuthentication := StrToBoolean(l.values [stProxyAuthentication]);
         s := l.values [stProxyPort];
         if s <> '' then
            ASoapClient.FHttp.ProxyParams.ProxyPort := StrToInt(s);
       end
     else
       begin
         ASoapClient.FHttp.ProxyParams.ProxyServer := '';
         ASoapClient.FHttp.ProxyParams.ProxyUsername := '';
         ASoapClient.FHttp.ProxyParams.ProxyPassword := '';
         ASoapClient.FHttp.ProxyParams.BasicAuthentication := false;
         ASoapClient.FHttp.ProxyParams.ProxyPort := 0;
       end;
     s := l.values [stUserAgent];
     if s <> '' then
        ASoapClient.FHttp.Request.UserAgent := s;
  finally
    l.Free;
  end;
end;

procedure ActiveProgressBar;
begin
  try
    if Application.MainForm <> nil then
       SendMessage (Application.MainForm.Handle,wm_MessageProgressBar,wpActive,0);
  except
  end;
end;

procedure ActiveTransfertBar;
begin
  try
    if Application.MainForm <> nil then
       SendMessage (Application.MainForm.Handle,wm_MessageTransfertBar,wpActive,0);
  except
  end;
end;

procedure DesactiveProgressBar;
begin
  try
    if Application.MainForm <> nil then
       SendMessage (Application.MainForm.Handle,wm_MessageProgressbar,wpdesactive,0);
  except
  end;
end;

procedure MessageStatusBar (Panel : integer; msg : ansiString);
begin
  try
    if Application.MainForm <> nil then
       SendMessage (Application.MainForm.Handle,wm_Messagetravail,Panel,nativeint (msg));
  except
  end;
end;

procedure ProgressBar (value : integer);
begin
  try
    if Application.MainForm <> nil then
       SendMessage (Application.MainForm.Handle,wm_Messageprogressbar,wpShow,value);
  except
  end;
end;

constructor TSoapClientRequest.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);

  Fhttp := TIdHTTp.Create(self);
{$ifdef VER180}
  FHttp.URL.port := IntToStr(fhttpPort);
  FHttp.URL.Host := soapHostServices;
  FHTTP.OnWork := SoapHTTPWork;
  FHTTP.OnWorkBegin := SoapHTTPWorkBegin;
{$else}
{$ifdef ver185}
  FHttp.Port := fhttpPort;
  FHttp.Host := soapHostServices;
  Fhttp.OnConnected := SoapHTTPConnected;
  FHTTP.OnWork := SoapHTTPWork;
  FHTTP.OnWorkBegin := SoapHTTPWorkBegin;
{$else}
  FHttp.URL.port := IntToStr(fhttpPort);
  FHttp.URL.Host := soapHostServices;
  FHTTP.OnWork := SoapHTTPWork;
  FHTTP.OnWorkBegin := SoapHTTPWorkBegin;
{$endif}
{$endif}

  FHttp.ReadTimeOut := fHttpReadTimeOut;
  FHTTP.HTTPOptions := FHTTP.HTTPOptions - [hoForceEncodeParams];
{$ifndef LibCtnHEDesign}
  FHTTP.Request.ContentType := SOAPMIMEType;
  FHTTP.Request.AcceptCharSet := 'ISO-8859-1';
  FHTTP.Request.CustomHeaders.Clear;
  FHTTP.Request.CustomHeaders.Add(SOAPActionHeader + ': "'+SHTTPPOST+ '"');
{$endif}

  Fhttp.OnDisconnected := SoapHTTPDisconnected;
  FHTTP.OnWorkEnd := SoapHTTPWorkEnd;
  FHTTP.OnStatus := SoapHTTPStatus;

  FHTTP.ProxyParams.BasicAuthentication := fProxyAuthentification;
  FHTTP.ProxyParams.ProxyServer := fProxyServer;
  FHTTP.ProxyParams.ProxyPort := fProxyPort;
  FHTTP.ProxyParams.ProxyUsername := fProxyUsername;
  FHTTP.ProxyParams.ProxyPassword := fProxyPassword;
  fHttp.Request.UserAgent := fUserAgent;

  FServer := fApplicationServices;
  FEncryptPhrase := KeyConst;
  FEncryptKey := KeyString;
  FCompress := CompressSoap;
  FMimeEncode := true;
  FEncrypt := EncryptSoap;
end;

constructor TSoapClientRequest.CreateAndLoadSettings (AOwner : TComponent; const AliasDatabase : ansiString; Key : hkey = HKEY_CURRENT_USER);
begin
  Create (AOwner);
  LoadSettings (AliasDatabase,Key);
end;

destructor TSoapClientRequest.Destroy;
begin
  Fhttp.Free;
  inherited Destroy;
end;

procedure TSoapClientRequest.LoadSettings (const AliasDatabase : ansiString; Key : hkey = HKEY_CURRENT_USER);
begin
  SoapClient.LoadSoapSettings(AliasDatabase,self,Key);
end;

procedure TSoapClientRequest.ClearRequest;
begin
  FRequest := '';
end;

function TSoapClientRequest.SoapResponse : ansiString;
begin
end;

function TSoapClientRequest.SoapRequest : ansiString;
begin
{$ifndef LibCtnHEDesign}
  Result := xmlVersion +
      beginTag( SOAPEnvPrefix + ':' + SOAPEnvelopeTag + ' ' + NamespaceAttr +
      ':' + SOAPEnvPrefix + '="' + SOAPEnvNamespace + '"') +
      beginTag(SOAPEnvPrefix + ':' + SOAPBodyTag)
      + beginTag(RequestName)
      + TagStr(stSecuritykey,cdata_begin+HTTPEncode(CEncryptString (EncryptPhrase,EncryptKey)) + cdata_end)
      + TagStr(stApplicationId,ApplicationId)
      + tagStr(stcompressed,StrBoolean[FCompress])
      + tagStr(stMimeencode,StrBoolean[Fmimeencode])
      + TagStr(stEncrypt,StrBoolean[FEncrypt])
      + TagStr(stDecimalSeparator,FormatSettings.decimalseparator)
      + Request
      + endTag(RequestName)
      + endTag(SOAPEnvPrefix + ':' + SOAPBodyTag)
      + endTag(SOAPEnvPrefix + ':' + SOAPEnvelopeTag);
{$endif}
end;

procedure TSoapClientRequest.Execute;
var
  Resp: ansiString;
  ReqStr : TStringStream;
  Response : TStringStream;

begin
//  CheckInternetConnection (Host+'/','','');
{$ifdef fmx}
{$else}
  CheckInternetConnection (Host+'/');
{$endif}
  try
    ReqStr := nil;
    Response := TStringStream.Create('');
    try
      ReqStr := TStringStream.Create ('');
//      ReqStr.WriteString (HTTPEncode(SoapRequest));
      ReqStr.WriteString (SoapRequest);
      reqStr.Position := 0;
      try
        FHTTP.Post(Server, ReqStr, Response);
        Resp := Response.DataString;
      except
        on E:EIdHTTPProtocolException do
          begin
            Resp := E.ErrorMessage;
            FFailure := 1;
            FSuccess := 0;
            WriteToLogFile ('SOAP:'+resp);
          end
        else
          begin
            FFailure := 1;
            FSuccess := 0;
            WriteToLogFile ('SOAP:exception');
          end;
      end;
    finally
      Response.Free;
      ReqStr.Free;
    end;
  except
    FFailure := 1;
    FSuccess := 0;
  end;

  while (FSuccess+FFailure+FConnectionFailed = 0) do
  begin
    Application.ProcessMessages;
  end;

  if Success then
     begin
{$ifndef LibCtnHEDesign}
       FSoapParser := TSOAPOpenXMLParser.Create (nil);
       try
         if FSoapRequest <> nil then
            FSoapRequest.Free;
         FSoapRequest := FSoapParser.ParseSOAP(nil,resp);
       finally
         FSoapParser.Free;
         FSoapParser := nil;
       end;
{$endif}
     end;
end;

(*
{$ifndef ver180}
procedure TSoapClientRequest.SoapHTTPConnected(Sender: TObject);
begin
  FSuccess := 1;
end;
{$endif}
*)

procedure TSoapClientRequest.SoapHTTPDisconnected(Sender: TObject);
begin
  FConnectionFailed := 1;
  DesactiveProgressBar;
end;

procedure TSoapClientRequest.SoapHTTPStatus(ASender: TObject; const AStatus: TIdStatus; const AStatusText: String);
begin
  case AStatus of
//    hsResolving A host name is being resolved to an IP Address.
//   hsConnecting A connection is being opened.
   hsConnected : //A connection has been made.
     begin
       FSuccess := 1;
     end;
//   hsDisconnecting The connection is being closed.
   hsDisconnected  : //The connection has been closed.
     begin
       FConnectionFailed := 1;
       DesactiveProgressBar;
     end;
//   hsStatusText The connection is generating an information message.
//   ftpTransfer An FTP connection is beginning its transfer.
//   ftpReady An FTP connection is ready.
//   ftpAborted

  end;
end;

{$ifdef ver180}
procedure TSoapClientRequest.SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode;AWorkCount: Integer);
{$else}
{$ifdef ver185}
procedure TSoapClientRequest.SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode;const AWorkCount: Integer);
{$else}
procedure TSoapClientRequest.SoapHTTPWork(Sender: TObject; AWorkMode: TWorkMode;AWorkCount: Int64);
{$endif}
{$endif}

begin
  if FContentLength > 10000 then
     ProgressBar (trunc (100*AWorkCount/FContentLength));
end;

{$ifdef ver180}
procedure TSoapClientRequest.SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Integer);
{$else}
{$ifdef ver185}
procedure TSoapClientRequest.SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; const AWorkCountMax: Integer);
{$else}
procedure TSoapClientRequest.SoapHTTPWorkBegin(Sender: TObject; AWorkMode: TWorkMode; AWorkCountMax: Int64);
{$endif}
{$endif}
begin
  FContentLength := AWorkCountMax;
  ActiveTransfertBar;
  if FContentLength > 10000 then
     begin
       ActiveProgressBar;
       case AWorkMode of
         wmRead : MessageStatusBar (cSBAction, 'Reçoit : '+IntToStr(AWorkCountMax div 1000)+' ko');
         wmWrite : MessageStatusBar (cSBAction, 'Envoi : '+IntToStr(AWorkCountMax div 1000)+' ko');
       end;
     end;
end;

procedure TSoapClientRequest.SoapHTTPWorkEnd(Sender: TObject; AWorkMode: TWorkMode);
begin
  DesactiveProgressBar;
  MessageStatusBar (cSBAction,'');
end;

function TSoapClientRequest.GetResponse : ansiString;
begin
{$ifndef LibCtnHEDesign}
  if FSoapRequest <> nil then
     Result := FSoapRequest.Params.Text;
{$endif}
end;

procedure TSoapClientRequest.Add (const value : ansiString);
begin
  FRequest := FRequest+value;
end;

procedure TSoapClientRequest.AddAndMimeEncode (const tagname,value : ansiString);
begin
  FRequest := FRequest +TagStr(tagname,cdata_begin
              + HTTPEncode(MimeEncodeString (value))
              + cdata_end);
end;

procedure TSoapClientRequest.AddTagDate (ADate : TDateTime;const tagname,value : ansiString);
begin
  FRequest := FRequest +TagDateStr(ADate,tagname,value);
end;

procedure TSoapClientRequest.AddTag (const tagname,value : ansiString);
begin
  FRequest := FRequest +TagStr(tagname,value);
end;

procedure TSoapClientRequest.AddTagCDATA (const tagname,value : ansiString);
begin
  FRequest := FRequest +tagStr(tagname,cdata_begin+HTTPEncode(value)+cdata_end);
end;

procedure TSoapClientRequest.AddAndCompress (const tagname,value : ansiString);
begin
  FRequest := FRequest +tagStr(tagname,cdata_begin
              + HTTPEncode(CompressString (Compress,MimeEncode,value,Encrypt))
              + cdata_end);
end;

function TSoapClientRequest.GetValues (name : ansiString) : ansiString;
begin
{$ifndef LibCtnHEDesign}
  if FSoapRequest <> nil then
     Result := FSoapRequest.Params.Values [name];
{$endif}
end;

function TSoapClientRequest.ValueAsBoolean(name : ansiString) : boolean;
begin
  Result := AnsiCompareText(GetValues (name) ,'true') = 0;
end;

function TSoapClientRequest.GetFailure : boolean;
begin
  Result := (FFailure=1);
end;

function TSoapClientRequest.GetSuccess : boolean;
begin
  Result := (FSuccess=1);
end;

function TSoapClientRequest.GetConnectionFailed : boolean;
begin
  Result := (FConnectionFailed=1);
end;

function TSoapClientRequest.GetPort : integer;
begin
//{$ifdef VER180}
  Result := StrToInt(FHttp.url.Port);
(*
{$else}
  Result := FHttp.Port;
{$endif}
*)
end;

procedure TSoapClientRequest.SetPort (value : integer);
begin
//{$ifdef VER180}
  try
    FHttp.url.Port := inttostr(value);
  except
  end;
(*
{$else}
  FHttp.Port := value;
{$endif}
*)
end;

function TSoapClientRequest.GetHost : ansiString;
begin
//{$ifdef VER180}
  Result := FHttp.url.Host;
(*
{$else}
  Result := FHttp.Host;
{$endif}
*)
end;

function TSoapClientRequest.GetTimeout : integer;
begin
  Result := FHTTP.ReadTimeOut;
end;

procedure TSoapClientRequest.SetTimeout (value : integer);
begin
  FHTTP.ReadTimeOut := Value * 1000;
end;

procedure TSoapClientRequest.SetHost (value : ansiString);
begin
//{$ifdef VER180}
  FHttp.url.Host := value;
(*
{$else}
  FHttp.Host := value;
{$endif}
*)
end;

function TSoapClientRequest.GetHeader : ansiString;
begin
{$ifdef UseFastNet}
  Result := FHttp.Header;
{$else}
{$endif}
end;

procedure TSoapClientRequest.SetHeader (value : ansiString);
begin
{$ifdef UseFastNet}
  FHttp.Header := value;
{$else}
{$endif}
end;

function GetSQLParamsAsXML (paramType : array of TFieldType; ParamValues : array of const) : ansiString;
var
  i : integer;
  parm : ansiString;
  fldt : TFieldType;

begin
  Result := BeginTag(stParams);
  try
    if high(paramtype) <> high(paramValues) then
       exit;
    for i:= 0 to high(ParamType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      Result := Result + '<'+stParam+' '+stName+'="'+'" '+stDatatype+'="'+
                OrdToString (TypeInfo(TFieldType), ord(fldt))+
    '">'+Parm+EndTag(stParam);
    end;
  finally
    Result := Result +EndTag(stParams);
  end;
end;

function SOAPExistRecords (const DatabaseName,tableName,whereClause : ansiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
var
  Soap : TSoapClientRequest;
  SaveCursor: TCursor;


begin
  Result := 0;
  Soap := TSoapClientRequest.Create (nil);
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
{$ifdef fmx}
    Application.MainForm.Cursor := crCursorSoap;
{$else}
    Screen.Cursor := crCursorSoap;
{$endif}
    LoadSoapSettings (DatabaseName,Soap);
    Soap.RequestName := stSqlexistrecord;
    Soap.ClearRequest;
    Soap.Encrypt := false;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddAndCompress(stWhereclause,whereclause);
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues));

    Soap.Execute;
    if SOAP.Success then
       begin
         Result :=  StrToInt(Soap.Values [stResult]);
       end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
    Soap.Free;
  end;
end;

initialization
  fApplicationServices := '/service_ctn/webctnsoapserver.dll';
  fProxyAuthentification := false;
  fProxyServer := '';
  fProxyPort := 80;
  fProxyUsername := '';
  fProxyPassword := '';
  fUserAgent := 'Mozilla/5.0+(compatible;+MSIE+6.0;+Win32)';
  fHttpPort := 80;
  fHttpReadTimeOut := 45000;
  fSoapHostService := '';
end.


