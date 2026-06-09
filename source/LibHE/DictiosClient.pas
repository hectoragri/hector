{ 26/03/2018 19:12:49 (GMT+2:00) > [sysdba] checked in   }
{   PROJET : Objets containers
    unité DictiosClient.pas
    Mise à jour le 15/08/2018
    Copyright (c) 95,2018 Hervé Escriou,  Ver 7.0   }
unit DictiosClient;

interface

uses
  Classes;


function LoadDictionary (ADictio : TStrings;IdDictio : integer; const AliasDatabaseName : string; reset : boolean; const Host : string) : boolean;
function InternalLoadDictionary (IdDictio : integer; const AliasDatabaseName : string; Reset : boolean; const Host : string) : string;

implementation

uses
  System.sysUtils,
{$ifdef Android}
  fmx.Forms,
  FMX.Controls,
  System.UITypes,
  Android.CtnSysTools,
{$else}
  Forms,
  Controls,
  CtnSysTools,
{$endif}
  HeCtnXML,
  SoapClient,
  XmlDatasetUtils,
  XMLTools,Controltools,
{$ifdef VER180}
  xdomCore,
{$else}
{$ifdef ver185}
  xdom_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  CtnConsts,jclMime;

function NomFichierCache (IdDictio : Integer) : AnsiString;
begin
  Result := Controltools.GetDataPathName+'\dictios\'+IntToStr(IdDictio)+'.xml';
end;

function LitFichierCache (IdDictio : Integer) : AnsiString;
var
  l : TStringList;
  s : string;

begin
  Result := '';

  l := TStringList.Create;
  try
    s := NomFichierCache(IdDictio);
    if FileExists(s) then
       l.LoadFromFile(s);
    Result := L.Text;
  finally
    l.Free
  end;
end;

procedure SauveFichierCache (IdDictio : Integer; aContent : string);
var
  l : TStringList;

begin
  l := TStringList.Create;
  try
    l.Text := aContent;
    if ForceDirectories(ExtractFilePath(NomFichierCache(IdDictio))) then
       l.SaveToFile(NomFichierCache(IdDictio));
  finally
    l.Free
  end;
end;

function InternalLoadDictionary (IdDictio : integer; const AliasDatabaseName : String; Reset : boolean; const Host : String) : String;
var
  Soap : TSoapClientRequest;
  S : ansiString;

const
  Compression = true;
  MimeEncode = true;
  Encrypt = true;

begin
  Result := '';
  if (idDictio = 0) then exit;
  try
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabaseName);
    try
      Soap.ClearRequest;
      Soap.RequestName := stDictionary;
      Soap.Compress := compression;
      Soap.mimeencode := mimeEncode;
      Soap.Encrypt := Encrypt;
      Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabaseName);
      Soap.AddTag(stMimeEncodeitems,sttrue);
      Soap.AddTag(stidDictionary,intToStr(iddictio));
      Soap.AddTag(streset,StrBoolean[Reset]);
      if Host = '' then
         Soap.Host := SoapHostServices
       else
         SOAP.Host := Host;
      SOAP.Server := stSoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
           if Soap.ValueAsBoolean (stloadResult) then
              begin
                S := Soap.Values [stresult];
                Soap.Compress := Soap.ValueAsBoolean(stCompressed);
                Soap.mimeencode := Soap.ValueAsBoolean(stMimeEncode) ;
              end;
         end;
    finally
      Soap.Free;
    end;

    if S = '' then
       begin
         s := LitFichierCache (idDictio);
         if s = '' then
           exit;
       end
     else
       begin
         S := DecompressString (Soap.Compress,Soap.MimeEncode, S,Encrypt);
         SauveFichierCache(IdDictio, s);
       end;
//    S := DecompressString (Soap.Compress,Soap.MimeEncode, S,Encrypt);
    Result := xmlVersion+S;
  finally
  end;
end;

function LoadDictionary (ADictio : TStrings;IdDictio : integer; const AliasDatabaseName : String; Reset : boolean; const Host : String) : boolean;
var
  response : ansiString;
  j : integer;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  XMLListe : TDomNodeList;
  Node : TDomNode;
  s : ansiString;
  SaveCursor : TCursor;

begin
  Result := false;
//  if ADictio = nil then exit;
  Response := InternalLoadDictionary (IdDictio, AliasDatabaseName,Reset,Host);
  if Response = '' then
     exit;

{$ifdef fmx}
  if Application.MainForm <> nil then
     begin
       SaveCursor := Application.MainForm.Cursor;
       Application.MainForm.Cursor := crCursorSoap;
     end;
{$else}
  SaveCursor := Screen.Cursor;
  Screen.Cursor := crCursorSoap;
{$endif}
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(Response,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(Response,'','',nil) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(Response,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

    XMLliste := GetListeFromTagName(XMLdocument, 'item');
    if ADictio <> nil then
       begin
         ADictio.Clear;
         for J := 0 to XMLListe.length-1 do
         begin
           Node := XMLliste.item(J);
           s := MimeDecodeString(NodeToAttributeValue(Node,'lb'));
//           s := NodeToAttributeValue(Node,'lb');
           ADictio.AddObject (s,tobject(StrToInt(NodeToAttributeValue(Node,'id'))));
         end;
       end;
  finally
    XMLParser.Free;
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := saveCursor;
{$endif}
  end;
  Result := true;
end;

end.
