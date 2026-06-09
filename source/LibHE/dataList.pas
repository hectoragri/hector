unit dataList;

interface

uses
 system.generics.collections,
 system.inifiles,
 system.classes,system.types;

type
//  TDataList = class (TStringList)
//  TDataList = class (TList<string>)
//  TDataList = class (ThashedStringList)
  TDataList = class (TDictionary <string,string>)
  private
    fName : string;
    function getAsFloat (aName : string): double;
    function getAsInteger (aName : string): integer;
    procedure setAsFloat(aName : string; const Value: double);
    procedure setAsInteger(aName : string; const Value: integer);
    function getAsBoolean(aName: string): boolean;
    function getAsString(aName: string): string;
    procedure setAsBoolean(aName: string; const Value: boolean);
    procedure setAsString(aName: string; const Value: string);
    function getAsDate(aName: string): TDate;
    function getAsDateString(aName: string): string;
    function getAsDateTime(aName: string): TDateTime;
    function getAsDateTimeString(aName: string): string;
    procedure setAsDate(aName: string; const Value: TDate);
    procedure setAsDateString(aName: string; const Value: string);
    procedure setAsDateTime(aName: string; const Value: TDateTime);
    procedure setAsDateTimeString(aName: string; const Value: string);
    function getAsFloatString(const aName, aFormat: string): string;
    function getAsIntegerString(aName: string): string;
    procedure setAsFloatString(const aName, aFormat: string; const Value: double);
    function getValue(aKey: string): string;
    procedure setValue(aKey: string; const Value: string);
  public
    fileName : string;
    autoSave : boolean;
    property name : string read fName write fname;
    property asInteger [aName : string] : integer read getAsInteger write setAsInteger;
    property asIntegerString [aName : string] : string read getAsIntegerString;
    property asFloat [aName : string] : double read getAsFloat write setAsFloat;
    property asFloatString [const aName : string; const aFormat : string] : string read getAsFloatString;
    property asBoolean [aName : string] : boolean read getAsBoolean write setAsBoolean;
    property asString [aName : string] : string read getAsString write setAsString;
    property asDate [aName : string] : TDate read getAsDate write setAsDate;
    property asDateString [aName : string] : string read getAsDateString write setAsDateString;
    property asDateTime [aName : string] : TDateTime read getAsDateTime write setAsDateTime;
    property asDateTimeString [aName : string] : string read getAsDateTimeString write setAsDateTimeString;
    function Filter (aFilter : string) : TStringDynArray;
    procedure Mergefrom (aSource : TDataList);
    procedure Pack;
    property Values[aKey : string] : string read getValue write setValue;
  end;

implementation

uses
  system.sysutils;

const
  strBoolean : array [boolean] of string = ('false','true');
  strOuiNon : array [boolean] of string = ('non','oui');
  strVraiFaux : array [boolean] of string = ('faux','vrai');
  strBooleanFT : array [boolean] of string = ('F','T');
  strBoolean01 : array [boolean] of string = ('0','1');

function _Str2Double (const s : String; const DecSep : char = '.') : double;
var
  OldSepDec : String;
  i : integer;
  f : TFormatSettings;

begin
  if Trim(S) = '' then
     begin
       Result := 0.0;
       exit;
     end;

  f.DecimalSeparator := Char(decSep);
  OldSepDec := decSep;
  if pos (',',S) <>0  then
     OldSepDec := ',';
  i := system.pos (OldSepDec,S);

  if f.DecimalSeparator <> OldSepDec then
     begin
       f.decimalSeparator := Char(oldSepDec.Chars [0]);
     end;

  if i = 0 then
     try
       Result := StrToInt (S);
     except
       Result := 0.0;
     end
   else
     try
       Result := StrToFloat (S,f);
     except
       Result := 0;
     end;
end;

function Str2Boolean (value : String; defaut :boolean = false) : boolean;
begin
//  strBoolean : array [boolean] of ansiString = ('false','true');
//  strOuiNon : array [boolean] of ansiString = ('non','oui');
//  strVraiFaux : array [boolean] of ansiString = ('faux','vrai');
//  strBooleanFT : array [boolean] of ansiString = ('F','T');
  if value='' then
     result := defaut
   else
  if (ansiCompareText(value,strBoolean[false])=0) or
     (ansiCompareText(value,strOuiNon[false])=0) or
     (ansiCompareText(value,strVraiFaux[false])=0) or
     (ansiCompareText(value,strBoolean01[false])=0) or
     (ansiCompareText(value,strBooleanFT[false])=0) then
     Result := false
   else
  if (ansiCompareText(value,strBoolean[true])=0) or
     (ansiCompareText(value,strOuiNon[true])=0) or
     (ansiCompareText(value,strVraiFaux[true])=0) or
     (ansiCompareText(value,strBoolean01[true])=0) or
     (ansiCompareText(value,strBooleanFT[true])=0) then
     Result := true
   else
     Result := defaut;
//  Result := lowercase (value) = 'true';
end;

{ TDataList }

function TDataList.Filter(aFilter: string): TStringDynArray;
var
 s : string;
 i,j : integer;
 arr : TArray <tpair<string,string>>;
 r : tpair<string,string>;

begin
  j := 0;
  arr := toArray;
  for r in arr do
  begin
    s :=r.Key;
    if s.StartsWith (aFilter,true) then
       begin
         inc(j);
         setLength (result,j);
         result[j-1] := s;
       end;

  end;

(*
  for i := 0 to Count-1 do
  begin
    s := Names[i];
    if s.StartsWith (aFilter,true) then
       begin
         inc(j);
         setLength (result,j);
         result[j-1] := s;
       end;
  end;
*)

end;

function TDataList.getAsBoolean(aName: string): boolean;
begin
  Result := str2Boolean (values[aname]);
end;

function TDataList.getAsDate(aName: string): TDate;
var
  s : string;

begin
  Result := 0;
  s := values[aName];
  if s <> '' then
     begin
       if s.IndexOf('/') = -1 then
          result := _str2Double (s)
        else
          Result := StrToDate (s);
     end;
end;

function TDataList.getAsDateString(aName: string): string;
var
  s : string;

begin
  Result := '';
  s := values[aName];
  if s <> '' then
     begin
       if s.IndexOf('/') = -1 then
          result := DateToStr(_str2Double (s))
        else
          Result := s;
     end;
end;

function TDataList.getAsDateTime(aName: string): TDateTime;
var
  s : string;

begin
  Result := 0;
  s := values[aName];
  if s <> '' then
     begin
       if s.IndexOf('/') = -1 then
          result := _str2Double (s)
        else
          Result := StrToDateTime(s);
     end;
end;

function TDataList.getAsDateTimeString(aName: string): string;
var
  s : string;

begin
  Result := '';
  s := values[aName];
  if s <> '' then
     begin
       if s.IndexOf('/') = -1 then
          result := DateTimeToStr(_str2Double (s))
        else
          Result := s;
     end;
end;

function TDataList.getAsFloat (aName : string): double;
var
  s : string;

begin
  result := 0;
  s := values[aName];
  if s <> '' then
     begin
       if s.IndexOf('/') = -1 then
          result := _str2Double (s)
        else
          Result := StrToDate (s);
     end;
end;

function TDataList.getAsFloatString(const aName, aFormat: string): string;
begin
  Result := format (aFormat,[asFloat[aName]]);
end;

function TDataList.getAsInteger (aName : string): integer;
var
  s : string;
begin
  result := 0;
  s := values[aName];
  if s <> '' then
     try
       Result := StrToInt (s);
     except
     end;
end;

function TDataList.getAsIntegerString(aName: string): string;
begin
  Result := values[aName];
end;

function TDataList.getAsString(aName: string): string;
begin
  Result := values[aName];
end;


function TDataList.getValue(aKey: string): string;
var
  s : string;

begin
  TryGetValue (aKey,s);
  Result := s;
end;

procedure TDataList.Mergefrom(ASource: TDataList);
var
  i : integer;
  s : string;

begin
  if aSource = nil then exit;
//  Text := asource.Text;
(*
  for I := 0 to aSource.Count-1 do
  begin
    s := aSource.Names[i];
    self.Values[s] := aSource.Values[s];
  end;
*)
end;

procedure TDataList.Pack;
begin
//  Capacity := Count;
end;

procedure TDataList.setAsBoolean(aName: string; const Value: boolean);
begin
  values[aname] := strBoolean[value];
  if autoSave and FileExists (fileName) then
    SaveToFile(filename);
end;

procedure TDataList.setAsDate(aName: string; const Value: TDate);
begin
  values[aName] := DateToStr(Value);
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsDateString(aName: string; const Value: string);
begin
  values[aName] := Value;
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsDateTime(aName: string; const Value: TDateTime);
begin
  values[aName] := DateTimeToStr(Value);
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsDateTimeString(aName: string; const Value: string);
begin
  values[aName] := Value;
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsFloat(aName : string; const Value: double);
begin
  values[aName] := floatToStr(Value);
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsFloatString(const aName, aFormat: string; const Value: double);
begin

end;

procedure TDataList.setAsInteger(aName : string; const Value: integer);
begin
  values[aName] := IntToStr(Value);
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;

procedure TDataList.setAsString(aName: string; const Value: string);
begin
  values[aName] := value;
  if autoSave and FileExists (fileName) then
     SaveToFile(filename);
end;


procedure TDataList.setValue(aKey: string; const Value: string);
begin

end;

end.

