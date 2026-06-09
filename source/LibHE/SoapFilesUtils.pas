unit SoapFilesUtils;

interface
uses
  Classes;

const
  HostServices = 'itbservices.dyndns.org';


function LoadFile (AStream : TStream; AFileName : string; const Host : string = hostServices) : boolean;

implementation

uses
  Forms,Controls,sysUtils,HeCtnXML,CtnSysTools,
  SoapConsts,XmlDatasetUtils,XMLTools,xdom_2_3,SoapClient;

function InternalLoadFile (AFileName : string; const Host : string = hostServices) : string;
var
  Soap : TSoapClientRequest;
  S : string;

const
  Compression = true;
  MimeEncode = true;
  Encrypt = true;
  SoapApplication = '/service_ctn/webCtnSoapServer.dll';

begin
  Result := '';
  if (AFileName = '') then exit;
  try
    Soap := TSoapClientRequest.Create (nil);
    try
      Soap.ClearRequest;
      Soap.RequestName := cSoaploadfile;
      Soap.Compress := compression;
      Soap.MimeEncode := mimeEncode;
      Soap.Encrypt := Encrypt;
      Soap.AddAndMimeEncode(cSoapfilename,AFileName);
      SOAP.Host := Host;
      SOAP.Server := SoapApplication;

      S := '';
      Soap.Execute;
      if SOAP.Success then
         begin
           if Soap.Values [cSoaploadResult] = 'true' then
              S := Soap.Values [cSoapResult];
         end;
    finally
      Soap.Free;
    end;

    if S = '' then exit;
    Result:= DecompressString  (Compression,MimeEncode, S,Encrypt);
  finally
  end;
end;

function LoadFile (AStream : TStream; AFileName : string; const Host : string = hostServices) : boolean;
var
  response : string;

begin
  Screen.Cursor := crHourglass;
  try
    Response := InternalLoadFile (AFileName, Host);
  finally
    Screen.Cursor := crDefault;
  end;
  AStream.Size := 0;
  AStream.Write(PChar(Response)^, length(Response));
  AStream.Position := 0;
end;

end.
