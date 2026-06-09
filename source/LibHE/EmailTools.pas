{ 19/05/2018 18:02:39 (GMT+2:00) > [herve.escriou] checked in   }
unit EmailTools;

interface

function IsValidEmail2(const eMail: string): Boolean;
function IsValidEmail(const AMail: string): Boolean;
function VerifyEmail(const email: string): Boolean;
function VerifyEmail2(const email: string): Boolean;

function IsValidPhoneNumber (const APhoneNumber: string): Boolean;
function VerifyPhoneNumber (const PhoneNumber: string): Boolean;

function ValidatePhone(const PhoneNumber: string): Boolean;

implementation

uses
  system.sysUtils,
  Rest.Types,
  Rest.client,
  system.JSON,
  system.RegularExpressions,
  dklang,
  DKL_LanguageCodes;

function IsValidEmail2(const email: string): boolean;
const
  charslist = ['_', '-', '.', '0'..'9', 'A'..'Z', 'a'..'z'];
var
  Arobasc, lastpoint : boolean;
  i, n : integer;
  c : char;

begin
  n := Length(email);
  i := 1;
  Arobasc := false;
  lastpoint := false;
  result := true;
  while (i <= n) do
  begin
    c := email[i];
    if c = '@' then
       begin
         if Arobasc then  // Only 1 Arobasc
            begin
              result := false;
              exit;
            end;
         Arobasc := true;
       end
     else
    if (c = '.') and Arobasc then  // at least 1 . after arobasc
       begin
         lastpoint := true;
       end
     else
//    if not(c in charslist) then  // valid chars
    if not CharInSet (c,charslist) then  // valid chars
       begin
         result := false;
         exit;
       end;
    inc(i);
  end;
  if not(lastpoint) or (email[n] = '.')then  // not finish by . and have a . after arobasc
    result := false;
end;

function ValidatePhone(const PhoneNumber: string): Boolean;
var
  RegEx: TRegEx;
begin
  RegEx := TRegex.Create('^(?:(?:\+|00)?(\d)?)?([0-9]{10,12})$');
  Result := RegEx.Match(PhoneNumber).Success;
end;
(*
function ValidateEmail(const emailAddress: string): Boolean;
var
  RegEx: TRegEx;
begin
  RegEx := TRegex.Create('^[a-zA-Z0-9_.+-]+@[a-zA-Z0-9-]+\.[a-zA-Z0-9-.]*[a-zA-Z0-9]+$');
  Result := RegEx.Match(emailAddress).Success;
end;
*)

function IsValidEmail3(const AMail: string): Boolean;
 var
  RegularExpression : TRegEx;
  Match : TMatch;

 begin
  if aMail = '' then
     exit (false);
  RegularExpression.Create('^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{1,}$');
  Match := RegularExpression.Match(aMail);
  Result := Match.Success;
end;

function IsMatch(const Input, Pattern: string): boolean;
begin
  Result := TRegEx.IsMatch(Input, Pattern);
end;

function IsValidEmailRegEx(const EmailAddress: string): boolean;
const
  EMAIL_REGEX = '^((?>[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+\x20*|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*"\x20*)*(?<angle><))?((?!\.)'
             +'(?>\.?[a-zA-Z\d!#$%&''*+\-/=?^_`{|}~]+)+|"((?=[\x01-\x7f])'
             +'[^"\\]|\\[\x01-\x7f])*")@(((?!-)[a-zA-Z\d\-]+(?<!-)\.)+[a-zA-Z]'
             +'{2,}|\[(((?(?<!\[)\.)(25[0-5]|2[0-4]\d|[01]?\d?\d))'
             +'{4}|[a-zA-Z\d\-]*[a-zA-Z\d]:((?=[\x01-\x7f])[^\\\[\]]|\\'
             +'[\x01-\x7f])+)\])(?(angle)>)$';
begin
  Result := IsMatch(EmailAddress, EMAIL_REGEX);
end;


function IsValidEmail (const aMail: string): boolean;

  function CheckAllowed(const s: string): boolean;
  var
    ar : TArray<char>;
    c : char;

  begin
    Result:= False;
    ar := s.toCharArray;
    for c in ar do
    begin
      // illegal char - no valid address
//      if not (c in ['a'..'z','A'..'Z','0'..'9','_','-','.','+']) then
      if not CharInSet(c,['a'..'z','A'..'Z','0'..'9','_','-','.','+']) then
        Exit;
    end;
    Result:= True;
  end;

var
  i: integer;
  namePart, serverPart: string;

begin
  Result:= False;

  i:= Pos('@', aMail);
  if (i = 0) then
    Exit;

  if (pos('..', aMail) > 0) or
     (pos('@@', aMail) > 0) or
     (pos('.@', aMail) > 0) or
     (pos('@.', aMail) > 0) then
    Exit;

  if(pos('.', aMail) = 1) or (pos('@', aMail) = 1) then
    Exit;
  if(aMail.EndsWith ('.')) or (aMail.EndsWith ('@')) then
    Exit;

  namePart := Copy (aMail, 1, i - 1);
  serverPart := Copy (aMail, i + 1, Length(aMail));
  if (Length(namePart) = 0)  or (Length(serverPart) < 5)    then
    Exit;                      // too short

  i:= Pos('.', serverPart);
  // must have dot and at least 3 places from end
  if (i=0) or (i>(Length(serverPart)-2)) then
    Exit;

  Result:= CheckAllowed (namePart) and CheckAllowed (serverPart);
end;



function VerifyEmail(const email: string): Boolean;
var
  I: Integer;
  user, domain: string;

begin
  Result := False;
(*
  I := Pos('@', email);
  if I = 0 then Exit;

  user := Copy(email, 1, I-1);
  domain := Copy(email, I+1, MaxInt);

  IdDNSResolver1.Host := ... Host/IP of DNS server you want to query ...;
  IdDNSResolver1.QueryType := [qtMX];

  try
    IdDNSResolver1.Resolve(domain);
  except
    Exit;
  end;

  for I := 0 to IdDNSResolver1.QueryResult.Count-1 do
  begin
    if IdDNSResolver1.QueryResult[I] is TMXRecord then
    begin
      IdSMTP1.Host := TMXRecord(IdDNSResolver1.QueryResult[I]).ExchangeServer;
      try
        IdSMTP1.Connect;
        try
          IdSMTP1.Verify(user);
          Result := True;
          Exit;
        finally
          IdSMTP1.Disconnect;
        end;
      except
      end;
    end;
  end;
*)
end;


function VerifyEmail2(const email: string): Boolean;
var
  I: Integer;
  domain: string;
begin
  Result := False;

(*
  I := Pos('@', email);
  if I = 0 then Exit;

  domain := Copy(email, I+1, MaxInt);

  IdDNSResolver1.Host := ... Host/IP of DNS server you want to query ...;
  IdDNSResolver1.QueryType := [qtMX];

  try
    IdDNSResolver1.Resolve(domain);
  except
    Exit;
  end;

  for I := 0 to IdDNSResolver1.QueryResult.Count-1 do
  begin
    if IdDNSResolver1.QueryResult[I] is TMXRecord then
    begin
      IdSMTP1.Host := TMXRecord(IdDNSResolver1.QueryResult[I]).ExchangeServer;
      try
        IdSMTP1.Connect;
        try
          IdSMTP1.SendCmd('MAIL FROM:<labnol@labnol.org>', 250);
          IdSMTP1.SendCmd('RCPT TO:<'+email+'>', [250, 251]);
          Result := True;
          Exit;
        finally
          IdSMTP1.Disconnect;
        end;
      except
      end;
    end;
  end;
  *)
end;

function IsValidPhoneNumber (const APhoneNumber: string): Boolean;
const
  cregText = '^[0-9+\(\)#\.\s\/ext-]+$';
  cregText2 = '\(\d{2}\)\s(\d{4}-\d{5}|\d{5}-\d{4}|\d{4}-\d{4})';
  cregText3 = '/^\s*(?:\+?(\d{1,3}))?([-. (]*(\d{3})[-. )]*)?((\d{3})[-. ]*(\d{2,4})(?:[-.x ]*(\d+))?)\s*$/gm';
  cregText4 = '^\d?(?:(?:[\+]?(?:[\d]{1,3}(?:[ ]+|[\-.])))?[(]?(?:[\d]{3})[\-/)]?(?:[ ]+)?)?(?:[a-zA-Z2-9][a-zA-Z0-9 \-.]{6,})(?:(?:[ ]+|[xX]|(i:ext[\.]?)){1,2}(?:[\d]{1,5}))?$';
var
  lPhoneNumber : string;

begin
  if aPhoneNumber.Length < 10 then
     exit(false);

  lPhoneNumber := aPhoneNumber;
  if lPhoneNumber.StartsWith('0') and (langManager.LanguageID=lcid_fr_fr) then
     lPhoneNumber := '33'+lPhoneNumber.Substring(1);

  if not IsMatch(lPhoneNumber, cregText) then
     exit(false);

  Result := VerifyPhoneNumber (lPhoneNumber);
end;

function VerifyPhoneNumber (const PhoneNumber: string): Boolean;
var
  llcid : string;
  lRESTClient: TRESTClient;
  lRESTRequest: TRESTRequest;
  lRESTResponse: TRESTResponse;
  LValid : string;
  LCountry : string;
  LLocation : string;
  LLineType : string;

  //apilayer
const
  cNumberValidationAPI='lYOSRr0pdWk5RpvXuXJWExR4cJtosJB0';

begin
  var IsDebug := '0';
  result := false;

  lRestClient := TRestClient.Create(nil);
  lRestRequest := TRestRequest.Create (nil);
  lRestResponse := TRestResponse.Create (nil);
  try
    lRestRequest.client := lRestClient;
    lRestRequest.Response := lRestResponse;
//    lRestRequest.Client.Authenticator := THttpBasicAuthenticator.Create (cWebHttpClient_User,cWebHttpClient_Password);

    lRESTClient.ResetToDefaults;
    lRESTClient.Accept := 'application/json';
    lRESTClient.AcceptCharset := 'UTF-8, *;q=0.8';
    lRESTClient.BaseURL := 'https://api.apilayer.com/number_verification/validate';
    lRestRequest.AddParameter ('apikey',cNumberValidationAPI,pkHTTPHEADER);
    lRestRequest.Method := rmGet;


    lRESTRequest.Resource := Format('?apikey=%s&number=%s&country_code=%s&format=%s',
    [cNumberValidationAPI, PhoneNumber, '', IsDebug]);
    lRESTResponse.ContentType := 'application/json';

    // send request
    lRESTRequest.Execute;

    // get values from JSON
    if lRestresponse.StatusCode=200 then
       begin
         var jsonValue := TJSONObject.ParseJSONValue(lRESTResponse.Content);
         try
           if JSONValue is TJSONObject then
              begin
                LValid := JSONValue.GetValue<string> ('valid');
                LCountry := JSONValue.GetValue<string> ('country_name');
                LLocation := JSONValue.GetValue<string> ('location');
                LLineType := JSONValue.GetValue<string> ('line_type');
              end;
         finally
           JSONValue.Free;
         end;
       end;
    finally
      lRestRequest.Response.free;
      lRestRequest.Client.Free;
      lRestRequest.Free;
    end;
  result := lvalid='true';
end;

end.
