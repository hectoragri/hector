{ 13/11/2011 17:03:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 11/07/2010 23:30:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/06/2010 22:18:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/05/2007 18:16:06 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/05/2007 18:53:27 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 09/06/2005 18:09:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/06/2005 19:09:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit MeteoToolsClient;

interface

uses
  Classes,Controls;


Function ITBMeteoSomme(station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double; overload;
Function ITBMeteoSomme(CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double; overload;
function ITBMeteoDateOccurence(Station : integer; DateDebut : TDate; Formule : string; base, seuil: integer;const Host : string='meteo.itbfr.net'): double; overload;
function ITBMeteoDateOccurence(Codeinsee : string; DateDebut : TDate; Formule : string; base, seuil: integer;const Host : string='meteo.itbfr.net'): double; overload;
function ITBMeteoStation (CoordX,CoordY : integer; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
function ITBMeteoStation (CodeInsee : string; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
function ITBMeteoStation (Lat,Long : double; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
function ITBStressHydrique (station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double; overload;
function ITBStressHydrique (CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double; overload;

var
	MeteoCache : TStringList;

implementation

uses
  Forms,sysUtils,HeCtnXML,
  CtnSysTools,SoapClient,ConstantesMeteo,
  XmlDatasetUtils,XMLTools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
//  SoapConsts,
  CtnConsts,jclMime;
// utilise uWebMeteoTools.pas  ,SoapServerModule.pas



Function InternalMeteoDateOccurence(CodeInsee : string; station : integer; DateDebut : TDate; formule : String; base,seuil : integer;const Host : string) : string;
var
  Soap : TSoapClientRequest;
  S : string;
  AYear, AMonth, ADay: Word;
  t : TFormatSettings;

const
  Compression = false;
  MimeEncode = false;
  Encrypt = false;

begin
  Result := '';
  try
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,stAliasMeteo_base);
    try
      Soap.ClearRequest;
      Soap.RequestName := swmeteoDateOccurence;
      Soap.Compress := Compression;
      Soap.mimeencode := MimeEncode;
      Soap.Encrypt := Encrypt;
//      Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabaseName);
      Soap.AddTag(stdecimalseparator,FormatSettings.DecimalSeparator);
      if CodeInsee <> '' then
         Soap.AddTag(stCodeinsee,codeInsee)
       else
         Soap.AddTag(ststation,intToStr(station));
      DecodeDate(DateDebut, AYear, AMonth, ADay);
      Soap.AddTag(stMois+stDebut,IntToStr(AMonth));
      Soap.AddTag(stAnneeDebut,IntToStr(AYear));
      Soap.AddTag(stJour+stDebut,IntToStr(ADay));
      Soap.AddTagDate(dateDebut,stdateDebut,'');
      Soap.AddTag(stFormule,formule);
      Soap.AddTag(stBase,intToStr(base));
      Soap.AddTag(stSeuil,intToStr(Seuil));
      if Host = '' then
         Soap.Host := SoapHostServices
       else
         SOAP.Host := Host;
      SOAP.Server := stSoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
//           if Soap.Values [stloadResult] = 'true' then
              S := Soap.Values [stresult];
         end;
    finally
      Soap.Free;
    end;

    if S = '' then exit;
    S := DecompressString (Compression,MimeEncode, S,Encrypt);
    Result := S;
  finally
  end;
end;


function ITBMeteoDateOccurence(Station : integer; DateDebut : TDate; Formule : string; base, seuil: integer;const Host : string='meteo.itbfr.net'): double;
var
  response : string;
  s,s2 : string;

begin
  s := 'dateoccurence'+InttoStr(station)+DateToStr(DateDebut)+Formule+IntToStr(base)+IntToStr(seuil);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := Datedebut;
//  Result := 0.0;

  try
    Response := InternalMeteoDateOccurence('',station, DateDebut, formule, base,Seuil,host);
    if Response = '' then exit;
    MeteoCache.Values[s] := Response;
    Result := StrToFloat(response);
  except
  end;
end;

function ITBMeteoDateOccurence(Codeinsee : string; DateDebut : TDate; Formule : string; base, seuil: integer;const Host : string='meteo.itbfr.net'): double;
var
  response : string;
  s,s2 : string;

begin
  s := 'dateoccurence'+codeinsee+DateToStr(DateDebut)+Formule+IntToStr(base)+IntToStr(seuil);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := Datedebut;
//  Result := 0.0;

  try
    Response := InternalMeteoDateOccurence(CodeInsee,0, DateDebut, formule, base,Seuil,host);
    if Response = '' then exit;
    MeteoCache.Values[s] := Response;
    Result := StrToFloat(response);
  except
  end;
end;

Function InternalMeteoSomme(CodeInsee : string; station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string) : string;
var
  Soap : TSoapClientRequest;
  S : string;
  AYear, AMonth, ADay: Word;
  t : TFormatSettings;

const
  Compression = false;
  MimeEncode = false;
  Encrypt = false;

begin
  Result := '';
  try
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,stAliasMeteo_base);
    try
      Soap.ClearRequest;
      Soap.RequestName := swmeteosomme;
      Soap.Compress := Compression;
      Soap.mimeencode := MimeEncode;
      Soap.Encrypt := Encrypt;
//      Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabaseName);
      Soap.AddTag(stdecimalseparator,FormatSettings.DecimalSeparator);
      if CodeInsee <> '' then
         Soap.AddTag(stCodeinsee,codeInsee)
       else
         Soap.AddTag(ststation,intToStr(station));
      DecodeDate(DateDebut, AYear, AMonth, ADay);
      Soap.AddTag(stMois+stDebut,IntToStr(AMonth));
      Soap.AddTag(stAnneeDebut,IntToStr(AYear));
      Soap.AddTag(stJour+stDebut,IntToStr(ADay));
      DecodeDate(DateFin, AYear, AMonth, ADay);
      Soap.AddTag(stMois+stFin,IntToStr(AMonth));
      Soap.AddTag(stAnneeFin,IntToStr(AYear));
      Soap.AddTag(stJour+stFin,IntToStr(ADay));
      Soap.AddTagDate(dateDebut,stdateDebut,'');
      Soap.AddTagDate(dateFin,stdateFin,'');
      Soap.AddTag(stFormule,formule);
      Soap.AddTag(stBase,intToStr(base));
      if Host = '' then
         Soap.Host := SoapHostServices
       else
         SOAP.Host := Host;

      SOAP.Server := stSoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
//           if Soap.Values [stloadResult] = 'true' then
              S := Soap.Values [stresult];
         end;
    finally
      Soap.Free;
    end;

    if S = '' then exit;
    S := DecompressString (Compression,MimeEncode, S,Encrypt);
    Result := S;
  finally
  end;
end;


Function ITBMeteoSomme(station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : double;
var
  response : string;
  s,s2 : string;

begin
  s := 'somme'+InttoStr(station)+DateToStr(DateDebut)+DateToStr(Datefin)+Formule+IntToStr(base);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := 0.0;

  try
    Response := InternalMeteoSomme('',station, DateDebut, datefin, formule, base,host);
    if Response = '' then exit;
    MeteoCache.Values[s] := Response;
    Result := StrToFloat(response);
  except
  end;
end;

Function ITBMeteoSomme(codeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : double;
var
  response : string;
  s,s2 : string;

begin
  s := 'somme'+codeInsee+DateToStr(DateDebut)+DateToStr(Datefin)+Formule+IntToStr(base);
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToFloat(s2);
       exit;
     end;
  Result := 0.0;
  try
    Response := InternalMeteoSomme(CodeInsee,0, DateDebut, datefin, formule, base,host);
    if Response = '' then exit;
    MeteoCache.Values[s] := Response;
    Result := StrToFloat(response);
  except
  end;
end;

Function InternalMeteoStation2(CodeInsee : string; const Variable : string; const Host : string) : string;
var
  Soap : TSoapClientRequest;
  S : string;
  AYear, AMonth, ADay: Word;
  t : TFormatSettings;

const
  Compression = false;
  MimeEncode = false;
  Encrypt = false;

begin
  Result := '';
  try
    Soap := TSoapClientRequest.CreateAndLoadSettings (nil,stAliasMeteo_base);
    try
      Soap.ClearRequest;
      Soap.RequestName := swmeteostation2;
      Soap.Compress := Compression;
      Soap.mimeencode := MimeEncode;
      Soap.Encrypt := Encrypt;
//      Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabaseName);
      Soap.AddTag(stdecimalseparator,FormatSettings.DecimalSeparator);
      Soap.AddTag(stCodeinsee,leftPadCh(codeInsee,'0',5));
      Soap.AddTag(stCodepostal,leftPadCh(codeInsee,'0',5));
      Soap.AddTag(stNomVariable,UpperCase (variable));
      if Host = '' then
         Soap.Host := SoapHostServices
       else
         SOAP.Host := Host;
      SOAP.Server := stSoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
//           if Soap.Values [stloadResult] = 'true' then
              S := Soap.Values [stresult];
         end;
    finally
      Soap.Free;
    end;

    if S = '' then exit;
    S := DecompressString (Compression,MimeEncode, S,Encrypt);
    Result := S;
  finally
  end;
end;


function ITBMeteoStation (CoordX,CoordY : integer; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
begin
end;

function ITBMeteoStation (CodeInsee : string; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
var
  s,s2 : string;
  response : string;
  
begin
  s := 'station'+CodeInsee+Variable;
  s2 := MeteoCache.Values[s];
  if s2 <> '' then
     begin
       Result := StrToInt(s2);
       exit;
     end;
  Result := 0;

  try
    Response := InternalMeteoStation2(CodeInsee,Variable,host);
    if Response = '' then exit;
    MeteoCache.Values[s] := Response;
    Result := StrToInt(response);
  except
  end;
end;

function ITBMeteoStation (Lat,Long : double; const Variable : string;const Host : string='meteo.itbfr.net') : longint; overload;
begin
end;
function ITBStressHydrique (station : integer; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double;
begin
  Result := 0;
end;

function ITBStressHydrique (CodeInsee : string; DateDebut : TDate; datefin : TDate; formule : String; base : integer;const Host : string='meteo.itbfr.net') : Double;
begin
  Result := 0;
end;

Initialization
  MeteoCache := TStringList.Create;
Finalization
  MeteoCache.Free;
end.
