{ 07/06/2015 22:13:29 (GMT+2:00) > [escriou2] checked in   }
{ 13/11/2011 17:02:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 03/06/2010 22:18:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 31/01/2005 11:17:38 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/09/2004 11:53:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 07/07/2003 14:50:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 12/06/2003 14:54:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 12/06/2003 14:37:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 12/06/2003 11:36:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 21/05/2003 09:48:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 21/05/2003 09:47:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/05/2003 10:42:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 30/04/2003 14:20:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit BilanHydriqueClient;

interface

uses
  Graphics, Classes,Chart;

function LoadBilanHydriqueAsTeeChart (AChart : TCustomChart; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
function LoadBilanCroissanceAsTeeChart (AChart : TCustomChart; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
function LoadFileAsText (Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;
function LoadBilanHydriqueAsBitMap (ABitMap : TBitMap; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
function LoadBilanHydriqueAsJpeg (AGraphic : TGraphic; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
function LoadBilanHydriqueAsPng (AGraphic : TGraphic; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
function LoadBilanAsText (const aRequestName : string; const aWriteToLogText : string; Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;

implementation

uses
  Forms,Controls,SoapClient,HeCtnXML,
//  SoapConsts,
  ControlTools,CtnSysTools,JpegConv,XmlDatasetUtils,XMLTools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
{$ifdef VER185}
  series,TeeStore,TeExport,TeeProcs, TeEngine,
{$else}
  vcltee.series,vcltee.TeeStore,vcltee.TeExport,vcltee.TeeProcs, vcltee.TeEngine,
{$endif}
  ImageEn,
  CtnConsts;

function LoadBilanHydriqueAsText (Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;
begin
  // appel d'un bilan hydrique
  result := LoadBilanAsText (StBilanhydriqueTag, 'LoadBilanHydriqueAsText:soap.success=false', commentaire, XMLparams, Format, Host);
end;

function LoadBilanCroissanceAsText (Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;
begin
  // appel d'un bilan Croissnce
  result := LoadBilanAsText (StBilanhydriqueTag, 'LoadBilanCroissanceAsText:soap.success=false', commentaire, XMLparams, Format, Host);
end;

function LoadBilanAsText (const aRequestName : string; const aWriteToLogText : string; Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;
// fonction générique pour charger un bilan
var
  Soap : TSoapClientRequest;
  S : Ansistring;
  StrCommentaire : Ansistring;
  XMLparser  : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;
  I : Integer;
const
  Compression = true;
  MimeEncode = true;
  enCrypt = true;

begin
  Result := '';
  if (XmlParams = '') then exit;
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlParams,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlParams,'','',nil ) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlParams,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,stAliasITBServices);
    try
      Soap.ClearRequest;
      Soap.RequestName := aRequestName; //StBilanhydriqueTag;
      Soap.Compress := compression;
      Soap.MimeEncode := mimeEncode;
      Soap.Encrypt := enCrypt;
      Soap.AddTag(stformat,Format);
      S := _NodeToCodeContent(DocToNode(XMLdocument,stParambilanhydrique));
      Soap.AddTagCDATA(stParambilanhydrique,S);
      SOAP.Host := Host;
      SOAP.Server := stSoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
           if Soap.Values [stLoadResult] = stTrue then
              begin
                S := Soap.Values [stResult];
                StrCommentaire := Soap.Values [stcommentaire];
              end;
         end
       else
         begin
           WriteToLogFile (aWriteToLogText +  // 'LoadBilanHydriqueAsText:soap.success=false'
             ' SoapRequest:'+Soap.SoapRequest
             + ' Soap.Host:'+Soap.Host
             + ' Soap.Server'+SOAP.Server);
         end;
    finally
      Soap.Free;
    end;

    if S <> '' then
       S := DecompressString  (Compression,MimeEncode, S,false);
    Result := S;

    // commentaire
    StrCommentaire := DecompressString (Compression, MimeEncode, StrCommentaire, Encrypt);
    XmlToStringList(Commentaire,StrCommentaire);
  finally
    XMLParser.Free;
  end;
end;


function LoadFileAsText (Commentaire : TStringList; const XMLParams : string; const Format : string; const Host : string) : Ansistring;
var
  Soap : TSoapClientRequest;
  S : Ansistring;
  StrCommentaire : Ansistring;
  XMLparser  : TxmlToDomParser;
  XMLdocument : TDomDocument;

const
  Compression = true;
  MimeEncode = true;
  enCrypt = true;

begin
  Result := '';
  if (XmlParams = '') then exit;
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
        XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlParams,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlParams,'','',nil ) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlParams,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,stAliasITBServices);
    try
      Soap.ClearRequest;
      Soap.RequestName := stLoadFile;
      Soap.Compress := compression;
      Soap.MimeEncode := mimeEncode;
      Soap.Encrypt := encrypt;
      Soap.AddTag(stformat,Format);
      S := _NodeToCodeContent(DocToNode(XMLdocument,stLoadFile));
      Soap.AddTagCDATA(stLoadFile,S);
      SOAP.Host := Host;
      SOAP.Server := stSoapApplication;
      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
           if Soap.Values [stLoadResult] = stTrue then
              begin
                S := Soap.Values [stResult];
                StrCommentaire := Soap.Values [stcommentaire];
              end;
         end
       else
         begin
           WriteToLogFile ('LoadFileAsText:soap.success=false');
         end;
    finally
      Soap.Free;
    end;
    if S <> '' then
       S := DecompressString  (Compression,MimeEncode, S,false);
    Result := S;
    // commentaire
    StrCommentaire := DecompressString (Compression, MimeEncode, StrCommentaire, Encrypt);
    XmlToStringList (Commentaire,StrCommentaire);
  finally
    XMLParser.Free;
  end;
end;

function LoadBilanHydriqueAsTeeChart (AChart : TCustomChart; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
var
  response : Ansistring;
  Stream : TMemoryStream;

begin
  Result := false;
  if (AChart = nil) or (XmlParams = '') then exit;
  Screen.Cursor := crCursorSoap;
  try
    Response := LoadBilanHydriqueAsText (Commentaire, XMLParams,stTeechart,Host);
    if Response = '' then exit;

    stream := TMemoryStream.Create;
    try
      Stream.Write(PAnsiChar(Response)^, Length(Response));
      Stream.Position := 0;
      try
        RegisterTeeStandardSeries;
      except
      end;
      LoadChartFromStream(TCustomChart(AChart),Stream);
  finally
    Stream.Free;
  end;
  finally
    Screen.Cursor := crDefault;
  end;
  Result := true;
end;

function LoadBilanCroissanceAsTeeChart (AChart : TCustomChart; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
var
  response : Ansistring;
  Stream : TMemoryStream;
begin
  Result := false;
  if (AChart = nil) or (XmlParams = '') then exit;
  Screen.Cursor := crCursorSoap;
  try
    Response := LoadBilanCroissanceAsText (Commentaire, XMLParams, stTeechart, Host);
    if Response = '' then exit;

    stream := TMemoryStream.Create;
    try
      Stream.Write(PAnsiChar(Response)^, Length(Response));
      Stream.Position := 0;
      try
        RegisterTeeStandardSeries;
      except
      end;
      LoadChartFromStream(TCustomChart(AChart),Stream);
  finally
    Stream.Free;
  end;
  finally
    Screen.Cursor := crDefault;
  end;
  Result := true;
end;


function LoadBilanHydriqueAsBitMap (ABitMap : TBitMap; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
var
  response : Ansistring;
  Stream : TMemoryStream;

begin
  Result := false;
  if (ABitMap = nil) or (XmlParams = '') then exit;
  Screen.Cursor := crCursorSoap;
  try
    Response := LoadBilanHydriqueAsText (Commentaire,XMLParams,stBitmap,Host);
    if Response = '' then exit;

    stream := TMemoryStream.Create;
    try
      Stream.Write(PAnsiChar(Response)^, Length(Response));
      Stream.Position := 0;
      ABitMap.LoadFromStream (Stream);
    finally
      Stream.Free;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
  Result := true;
end;

function LoadBilanHydriqueAsJpeg (AGraphic : TGraphic; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
var
  ImageEn : TImageEn;
  response : Ansistring;
  Stream : TMemoryStream;
//  Graphtmp : TGraphic;

begin
  Result := false;
  if (AGraphic = nil) or (XmlParams = '') then exit;
  Screen.Cursor := crCursorSoap;
  try
    Response := LoadBilanHydriqueAsText (Commentaire, XMLParams,stJpeg,Host);
    if Response = '' then exit;

    stream := TMemoryStream.Create;
    try
      Stream.Write(PAnsiChar(Response)^, Length(Response));
      Stream.Position := 0;

      Imageen := TImageEn.Create(nil);
      try
        ImageEn.IO.LoadFromStream (Stream);
        AGraphic.Assign (ImageEn);
        AGraphic.Width := ImageEn.Width;
        AGraphic.Height := ImageEn.Height;
      finally
        ImageEn.Free;
      end;
(*
      GraphTmp := CreateGraphicEx ('JPG');
      try
        GraphTmp.LoadFromStream (Stream);
        AGraphic.Assign (GraphTmp);
        AGraphic.Width := GraphTmp.Width;
        AGraphic.Height := GraphTmp.Height;
      finally
        GraphTmp.Free;
      end;
*)
    finally
      Stream.Free;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
  Result := true;
end;

function LoadBilanHydriqueAsPng (AGraphic : TGraphic; Commentaire : TStringList; const XMLParams : string; const Host : string) : boolean;
begin
  Result := true;
end;

end.
