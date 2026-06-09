{$include Directives.pas}
{@abstract(Ctnsystools : librairie de fonctions diverses)
@author(Copyright 95,2012 Hervé Escriou,  Ver 6.0)
@created(1995)
@lastmod(20/08/2010)
}
{   PROJET : Librairie de fonctions diverses
    unité CtnSysTools.pas
    Mise à jour le 15/04/2018
    Copyright (c) 95,2018 Hervé Escriou,  Ver 6.0   }
unit CtnSysTools;

interface

uses
{$ifdef mswindows}
   Windows,SysUtils,Classes,
{$endif}
{$ifdef fmx}
   FMX.colors,
   FMX.ListBox,FMX.types,
   System.UITypes,
{$else}
   Vcl.Graphics,vcl.StdCtrls,
{$endif}
   TypInfo,
   Variants,CtnConsts,DB,Collection;

type
  DayType = (Dimanche, Lundi, Mardi, Mercredi, Jeudi, Vendredi, Samedi);

const
  keyconst = 'coclicothippovachaitb';
  keystring = 'le viel homme en bleu de travail ne pouvait plus attendre';
  DateLen = 20;              {maximum length of Picture strings}
  MoneySign : AnsiChar = '$';    {Used by Form for floating dollar sign}
  CommaForPeriod : Boolean = False; {replace '.' with ',' in Form masks}
  Digits : array[0..$F] of AnsiChar = '0123456789ABCDEF';
  DosDelimSet : set of AnsiChar = ['\', ':', #0];
  Threshold2000 : Integer = 1900;
  SlashChar : AnsiChar = '/';
  MonthOnly = 'm';           {these are for date/time pictures, and allow}
  DayOnly = 'd';             {  numbers and spaces only}
  YearOnly = 'y';
  {if uppercase letters are used, numbers are padded with ' ' rather than '0'}
  MonthOnlyU = 'M';
  DayOnlyU = 'D';
  DateSlash = '/';
  strBoolean : array [boolean] of ansistring = ('false','true');
  strOuiNon : array [boolean] of Ansistring = ('non','oui');
  strVraiFaux : array [boolean] of Ansistring = ('faux','vrai');
  strBooleanFT : array [boolean] of Ansistring = ('F','T');
  strBooleanReadOnly : array [boolean] of Ansistring = ('Non verrouillé','Verrouillé');
  strBooleanValidation : array [boolean] of Ansistring = ('Non validé','Validé');

  valeurVide =-999;

    MinYear = 1600;
    MaxYear = 3999;
    MinDate = $00000000;     {= 01/01/1600}
    MaxDate = $000D6025;     {= 12/31/3999}
    Date1900 = $0001AC05;    {= 01/01/1900}
    Date1980 = $00021E28;    {= 01/01/1980}
    Date2000 = $00023AB1;    {= 01/01/2000}
    BadDate = $FFFFFFFF;
    First2Months = 59;         {1600 was a leap year}

(*** Modif ***)
    FirstDayOfWeek = Samedi; {01/01/1600 was a Saturday}

var
  DefaultYear : Integer;     {default year--used by DateStringToDMY}
  DefaultMonth : Byte;       {default month}

type
  CharSet = set of AnsiChar;
  DateString = Ansistring;

type
  TMultiSelRec = class
  private
     fCount: Integer;
     fSelections: array[0..1028] of Integer;
     function GetSelection (index : integer) : integer;
     procedure SetSelection (index : integer; value : integer);
  public
    property Count : integer read fcount write fcount;
    property Selections [index : integer] : integer read GetSelection write setSelection; default;
    function IsInMultiSelRec (index: Integer) : boolean;
    procedure CopyMultiSelRecTo (var Destination : TMultiSelRec);
  end;


Procedure FillPossibleHardDisk(AList : TStrings);
procedure DeleteFilesList (aList : TStrings);
procedure ChangeOwner (AComponent,NewOwner : TComponent);

function StrToKeyInt(const SourceStr : AnsiString): Integer;
function IntToKeyStr(const SourceInt : integer): Ansistring;

function NombreEnLettres(n : integer ; France : Boolean = True ) : Ansistring;
function stripafterdot(s:widestring):widestring;
function isNumeric2 (value : Ansichar) : Ansichar; overload;
function isNumeric (value : char) : char; overload;
function isInteger (value : string) : boolean;
function StrToBoolean (value : Ansistring; defaut :boolean = false) : boolean;
function StrToBooleanFT (value : Ansistring) : Ansistring;
function incStr (const value,str : Ansistring; Sep : Ansistring = ';') : Ansistring;

function StringToColorEX(const S: Ansistring): TColor;
function GetHighlightColor(BaseColor: TColor): TColor;
function GetShadowColor(BaseColor: TColor): TColor;

function CEncryptString (const Key,s : Ansistring):Ansistring;
function CDecryptString(const Key,s : Ansistring):Ansistring;

function LBCryptString (const Key, aString : string) : string;
function LBDeCryptString (const Key, aString : string) : string;

function isEqualNumber (v1,V2 : double) : boolean;

(*
function CEncryptString_1 (const Key,s : string):string;
function CDecryptString_1 (const Key,s : string):string;
function CEncryptString_2 (const Key,s : string):string;
function CDecryptString_2(const Key,s : string):string;
*)

procedure CEncryptStream (const Key : Ansistring; stream : TStream);
procedure CDecryptStream(const Key : Ansistring; stream : TStream);
function SecurityKeyValid (const securityKey,IpHost : Ansistring) : boolean;


function NomUtilisateurReseau (Key : HKey; const SubKey : Ansistring): Ansistring;
  {-Nom utilisateur réseau}
function PasswordUtilisateurReseau (Key : HKey; const SubKey : Ansistring = ''): Ansistring;
  {-Password utilisateur réseau}
function RoleUtilisateurReseau (Key : HKey; const SubKey : Ansistring = ''): Ansistring;
  {-role utilisateur réseau}

//function GetTempDir: string;

{$ifdef clr}
type
  TVariantArray = array of variant;
{$else}
type
  TConstArray = array of TVarRec;
{$endif}

// Copies a TVarRec and its contents. If the content is referenced
// the value will be copied to a new location and the reference
// updated.
{$ifndef clr}
function CopyVarRec(const Item: TVarRec): TVarRec;
{$endif}
// Creates a TConstArray out of the values given. Uses CopyVarRec
// to make copies of the original elements.
{$ifdef clr}
function CreateVariantArray(const Elements: array of const): TVariantArray;
{$else}
function CreateConstArray(const Elements: array of const): TConstArray;
{$endif}

// TVarRecs created by CopyVarRec must be finalized with this function.
// You should not use it on other TVarRecs.
{$ifndef clr}
procedure FinalizeVarRec(var Item: TVarRec);
// A TConstArray contains TVarRecs that must be finalized. This function
// does that for all items in the array.
procedure FinalizeConstArray(var Arr: TConstArray);
function IntegerToVarRec (value : integer) : TVarRec;
function  FieldToVarRec (Afield : TField): TVarRec;
function  ParamToVarRec (Aparam : TParam): TVarRec;
function  VarRecToString (const value : TVarRec; Quoted : boolean): Ansistring;
{$endif}


function IntegerIsIn (value : integer; SetOfInteger : array of integer) : boolean;
function StringIsIn (value : string; SetOfString : array of string) : boolean;

function LeftPart(const s : string; Delimiter : string=':') : string;
function RightPart(const s : string; Delimiter : string=':') : string;

procedure GetDelimitedText(List: TStrings; const S: string; Delimiter : string = ';'); overload;
procedure GetDelimitedText(var List: array of string; const S: string; Delimiter : string = ';'); overload;
function ExtractFieldName(const Fields: string; var Pos: Integer; Delimiter : string): string;
procedure SetDataFieldProperty(Source: TObject; AValue : string);
function GetDataFieldProperty(Source: TObject) : string;
function ExistProperty(Source: TObject; PropertyName : string) : boolean;

{This searches an array of string for an occurance of SearchStr}
function PosInStrArray(const SearchStr: string; const Contents: array of string; const CaseSensitive: Boolean = True): Integer;

(*
procedure SetCtl3DProperty(Source: TObject; AValue : boolean);
*)

procedure SetDataSourceProperty(Source: TObject; AValue : TDataSource);
function GetDataSourceProperty(Source: TObject) : TDataSource;

(*
function GetFontProperty(Source: TObject): TFont;
procedure SetColorProperty(Source: TObject; AValue : TColor);
procedure SetFontColorProperty(Source: TObject; AValue : TColor);
procedure SetReadOnlyProperty(Source: TObject; AValue : boolean);
procedure SetEnabledProperty(Source: TObject; AValue : boolean);
procedure SetBorderStyleProperty(Source: TObject; AValue : TBorderStyle);
function GetBorderStyleProperty(Source: TObject) : TBorderStyle;
procedure ChangeOwner (AComponent,NewOwner : TComponent);

function GetActiveForm (AControl : TControl) : TForm;
*)


(*
The MatchPattern function take 2 strings and compare them using simple pattern matching. Only '*' and '?' are implemented, range syntaxe '[]' are implemented.
Exemple : MatchPattern('autoexec.bat', '*.bat') = true, etc...
MatchPattern('johnny', 'j[aeiou]hnny') = true
MatchPattern('Yooha!', 'Y[a-z]oh[0-9]!') = false

Notes :
  14/11/00 the '15 <> 1*5' bug is corrected. Thank to Paramjeet.
  A more complete version is available at
    http://www.delphi3000.com/article.asp?ID=1561
*)
function  MatchPattern(const s,pattern : Ansistring) : boolean;

function AllocMultiSel(Size: Integer): tMultiSelRec;
procedure FreeMultiSel(var P: TMultiSelRec);
//procedure CopyMultiSelRecTo (const Source : TMultiSelRec; var Destination : TMultiSelRec);
//function IsInMultiSelRec (index: Integer; Sel : TMultiSelRec) : boolean;
function GetMultiSelRec (List : TCustomListBox) : TMultiselRec;


function _Str2Real (const s : Ansistring; const DecSep : Ansichar='.') : double;
function _Str2Double (const s : Ansistring; const DecSep : Ansichar = '.') : double; overload;
function _Str2Double (const s : string; const DecSep : char = '.') : double; overload;
  {Transforme le séparateur décimal}
function _Str2Int (s : Ansistring) : integer;


function ExtractWord(N : integer; S : Ansistring; WordDelims : CharSet) : Ansistring;
  {-Given a set of word delimiters, return the N'th word in S}
function WordCount(S : Ansistring; WordDelims : CharSet) : integer;
  {-Given a set of word delimiters, return number of words in S}
function WordCountSp (S : Ansistring; WordDelims : CharSet) : integer;
  {-Given a set of word delimiters, return number of words in S}
function ExtractWordSp (N : integer; S : Ansistring; WordDelims : CharSet) : Ansistring;
function ExtractWordSp2 (N : integer; S : Ansistring; WordDelims : CharSet) : Ansistring;
  {-Given a set of word delimiters, return the N'th word in S}
function DecryptColcount(sl ,sc : Ansichar; st:Ansistring):integer;
function DecryptRowCount (sl : Ansichar; st : Ansistring):integer;
function ChangeSeparatorChar(St:AnsiString;Ancien,Nouveau:AnsiChar):AnsiString;
function ReadSubstring(Separ:CharSet; st:Ansistring;numero:integer):Ansistring;
function CountSubstrings(Separ:CharSet; St:Ansistring):Integer;
procedure InfoDebug (aStr : AnsiString);

function ValeurForm (Decimales : byte; Valeur : double) : Ansistring;
 {-Renvoi une valeur formatée dans une chaine}
function ValeurRound (Decimales : byte; Valeur : double) : double;
 {-Renvoi une valeur arroundi avec décimales }
function CharStr(Ch : AnsiChar; Len : integer) : Ansistring;
 {-Return a string of length len filled with ch}
function PadCh(S : AnsiString; Ch : AnsiChar; Len : Byte) : Ansistring;
  {-Return a string right-padded to length len with ch}
function Pad(S : Ansistring; Len : Byte) : Ansistring;
  {-Return a string right-padded to length len with blanks}
function LeftPadCh(S : Ansistring; Ch : AnsiChar; Len : Byte) : Ansistring;
  {-Return a string left-padded to length len with ch}
function BinaryL(L : LongInt) : Ansistring;
  {-Return binary string for longint}
function ChnEnByte (S : Ansistring; var I : byte) : Boolean;
  {-Convert a string to a byte, returning true if successful}
function ChnEnInteger (S : Ansistring; var I : integer) : Boolean;
  {-Convert a string to a integer, returning true if successful}
function ChnEnWord (S : Ansistring; var I : word) : Boolean;
  {-Convert a string to a word, returning true if successful}

//procedure _WMessageErreur (wFlags: Word; TitleID: Word; wID: Word);
//procedure MessageErreur (msg : string);

//function _StringFromRessource (ID: Word) : string;

function LongEnChaine2 (L : longint; NumDigits : Byte) : AnsiString;
  {-Convertit un longint un chaine, justifiée à droite sur NumDigits}
function Long2Str(L : longint) : Ansistring;
  {-Convert a longint/word/integer/byte/shortint to a string}

(*
function ChnBinEnLongEntier (St : string) : longint;
  {-Retourne un entier long correspondant à la chaine binaire}

function LongEntierEnChnBin (Lg : longint) : string;
  {-Renvoie une chaine codant un longint en binaire}

procedure SetBitLongEntier (var Lg : longint; Index : byte; Bit : boolean);

function BitLongEntier (Lg : longint; Index : byte) : boolean;
*)

function _LongEntierEnMultiSelRec (Annee : word; Lg : int64) : TMultiSelRec;
  {-Renvoie une sélection codant un longint en binaire}
//function _LongEntierEnMultiSelRec (Lg : longint) : PMultiSelRec;

function MultiSelRecEnLongEntier (Sel : TMultiSelRec) : int64;
  {-Retourne un entier long correspondant à la sélection}

function GetStringKeyValue (const KeyName,SubKeyBase, subKeyName : Ansistring; aKey : HKEY) : Ansistring;
procedure SetStringKeyValue (const Value,KeyName,SubKeyBase, subKeyName : Ansistring; aKey : HKEY);
function GetConnectionStringFromAlias (const AliasName : Ansistring;  aKey : HKEY; RegistrySubKey : Ansistring=''; DefaultRegistryKey : Ansistring = ''{stKeyAliasDatabase}) : Ansistring;
procedure SetConnectionStringFromAlias (const ConnectionString ,AliasName : Ansistring;  aKey : HKEY; RegistrySubKey : Ansistring='' ; DefaultRegistryKey : Ansistring = ''{stKeyAliasDatabase});
function GetServerPathFromAlias (const AliasName : Ansistring;  aKey : HKEY; RegistrySubKey : Ansistring='' ; DefaultRegistryKey : Ansistring = ''{stKeyAliasDatabase}) : Ansistring;
function GetServerTypeFromAlias (const AliasName : Ansistring;  aKey : HKEY; RegistrySubKey : Ansistring='' ; DefaultRegistryKey : Ansistring = '' {stKeyAliasDatabase}) : Ansistring;
function CheckAliasDatabase (const Aliasname,APath : Ansistring; aKey : HKEY; RegistrySubKey : Ansistring='') : Ansistring;
function getKeyFromHectorlibRegistry(key:Ansistring): Ansistring; {retourne la valeur de la clé passé en parametre. Cette clé doit se trouver dans HKLM\HectorlLib}

function ChaineOuiNon (B : boolean) : Ansistring;
  {-Renvoie une chaine OUI ou NON }

function YearToString (ADate : TDatetime) : Ansistring;
function YearToDate (Ayear : AnsiString) : TDate; overload;
function YearToDate (Ayear : integer) : TDate; overload;
function MonthToInteger (ADate : TDatetime) : integer;
function MonthToString (ADate : TDatetime) : Ansistring;
function MonthToString2 (ADate : TDatetime) : Ansistring;
function Year (ADate : TDatetime) : word;
function DateVide : TDatetime;
function StrToDate2 (value : ansistring) : TDate;

function ChangeYear (aDate : TDate; aYear : word) : TDate; overload;
function ChangeYear (aDate : TDate; aYear : string) : TDate; overload;
function ChangeYear (aDate : TDate; aYear : TDateTime) : TDate; overload;
function ChangeYear (aDate : string; aYear : TDateTime) : TDate; overload;

procedure TimeDiff(Time1, Time2 : TDateTime; var Hours, Minutes, Seconds,MilliSeconds : word);
  {-Return the difference in hours,minutes,seconds between two times}
function IncStrDate(Date : Ansistring; Days  : integer; Months : integer = 0;  Years : Integer =0 ) : Ansistring;
function IncDate(Julian : TDateTime;  Days  : integer; Months : integer = 0;  Years : Integer =0 ) : TDatetime;
  {-Add (or subtract) the number of months, days, and years to a date.
    Months and years are added before days. No overflow/underflow
    checks are made}
function DateToDateString(Picture : DateString; Julian : TDatetime) : DateString;
    {-Convert Julian to a string of the form indicated by Picture}
function DateStringToDate(Picture, S : DateString) : TDatetime;
  {-Convert S, a string of the form indicated by Picture, to a julian date.
    Picture and S must be of equal lengths}
function DateTimeStringToDate(Picture, S : DateString) : TDatetime;

function DateToJulian (aYear : integer; aDate : TDateTime) : integer;

function TimeToTimeString(Picture : DateString; T : TDateTime) : DateString;
  {-Convert T to a string of the form indicated by Picture}
function TodayString(Picture : DateString) : DateString;
  {-Returns today's date as a string of the specified form}
function CurrentTimeString(Picture : DateString) : DateString;
  {-Returns current time as a string of the specified form}
function DateStringToDMY(Picture, S : DateString; var D, M, Y : Integer) : Boolean;
  {-Extract day, month, and year from S, returning true if string is valid}
function DMYtoDateString(Picture : DateString; Day, Month, Year : Integer) : DateString;
  {-Merge the month, day, and year into the picture}
function Today : TDatetime;

function DateTimeSecToStr_2 (ADate : TDateTime; aSeparator : string =''): string;
function DateToStr_2 (ADate : TDateTime; aSeparator : string =''): string;


{: ESB Routines Collection v1.3

	Miscellaneous Routines to enhance your 32-bit Delphi
	Programming including: <p>

	- 16 & 32-bit Bit Lists <p>
	- Block Operations <p>
	- various String Routines and Conversions <p>

	(c) 1997-1999 ESB Consultancy <p>

	These routines are used by ESB Consultancy within the
	development of their Customised Application. <p>

	ESB Consultancy retains full copyright. <p>

	ESB Consultancy grants users of this code royalty free rights
	to do with this code as they wish. <p>

	ESB Consultancy makes no guarantees nor excepts any liabilities
	due to the use of these routines. <p>

	We do ask that if this code helps you in you development
	that you send as an email mailto:info@esbconsult.com.au or even
	a local postcard. It would also be nice if you gave us a
	mention in your About Box, Help File or Documentation. <p>

	ESB Consultancy Home Page: http://www.esbconsult.com.au <p>

	Mail Address: PO Box 2259, Boulder, WA 6432 AUSTRALIA <p>

	History: <p>

	v1.3 12 Feb 1999 <p>
		- StripChar Added <p>
		- StripThousands Added <p>
		- String to Integer/Float routines will now handle Thousands
			Separators <p>
		- Int2Placing Added <p>
<p>
	v1.2 2 Sep 1998 <p>
		- Delphi 4 Support Added <p>
		- Comments changed to be Time2Help compliant <p>
		- Help File Added <p>
		- Max/Min of Data types removed as High/Low should be used <p>
		- Byte2Str removed as LInt2Str can be used in it's place <p>
		- Added String To Integer conversions for Smallint,
			   LongWord (4) and Int64(D4) <p>
<p>
	v1.1 14 Nov 1997 <p>
		- 32-Bit Bit Lists added <p>
<p>
	v1.0 Intial Release <p>

}


{$J+}
const
	//: Character to use for Left Hand Padding of Numerics
	NumPadCh: AnsiChar = ' ';

type
	//: Used for a Bit List of 16 bits from 15 -> 0
	TBitList = Word;
	//: Used for a Bit List of 32 bits from 31 -> 0
	TLongBitList = LongInt;
	//: Used for a Bit List of 32 bits from 31 -> 0
	TInt64BitList = int64;

type
  //: String of 2 characters
  String2 = string [2];
  //: String of 16 characters
  String16 = string [16];
  //: String of 32 characters
  String32 = string [32];
  //: String of 32 characters
  String64 = string [64];

{--- Bit Manipulation ---}

procedure SetBitValue (var Body: TBitList; const I: Byte;const Value : boolean); overload;
procedure SetBitValue (var Body: TLongBitList; const I: Byte;const Value : boolean); overload;
procedure SetBitValue (var Body: TInt64BitList; const I: Byte;const Value : boolean); overload;

{: Reverses the Bit List, i.e. Bit 15 <-> Bit 0, Bit 14 <-> Bit1, etc. }
//procedure ReverseBits (var Body: TBitList); register;


{: Converts an Array of Boolean into a BitList.
   Only the first 16 Booleans will be used }
function Booleans2BitList (const B: array of Boolean): TBitList;

{: Sets all Bits in the BitList to 0 }
procedure ClearAllBits (var Body: TBitList); overload;
{: Sets all Bits in a LongBitList to 0 }
procedure ClearAllBits (var Body: TLongBitList); overload;
{: Sets all Bits in a Int64BitList to 0 }
procedure ClearAllBits (var Body: TInt64BitList); overload;

{: Sets all Bits in the BitList to 1 }
procedure SetAllBits (var Body: TBitList); overload;
{: Sets all Bits in a LongBitList to 1 }
procedure SetAllBits (var Body: TLongBitList); overload;
{: Sets all Bits in a Int64BitList to 1 }
procedure SetAllBits (var Body: TInt64BitList); overload;

{: Flips all Bits in the BitList, i.e 1 -> 0 and 0 -> 1 }
procedure FlipAllBits (var Body: TBitList); overload;
{: Flips all Bits in a LongBitList, i.e 1 -> 0 and 0 -> 1 }
procedure FlipAllBits (var Body: TLongBitList); overload;
{: Flips all Bits in a Int64BitList, i.e 1 -> 0 and 0 -> 1 }
procedure FlipAllBits (var Body: TInt64BitList); overload;

{: Sets specified Bit in the BitList to 0 }
procedure ClearBit (var Body: TBitList; const I: Byte); overload;
{ Sets specified Bit in a LongBitList to 0 }
procedure ClearBit (var Body: TLongBitList; const I: Byte); overload;
function ClearLongBit (Body: TLongBitList; const I: Byte):TLongBitList; overload;
{ Sets specified Bit in a Int64BitList to 0 }
procedure ClearBit (var Body: TInt64BitList; const I: Byte); overload;
function ClearLongBit (Body: TInt64BitList; const I: Byte):TInt64BitList; overload;
function ClearInt64Bit (Body: TInt64BitList; const I: Byte):TInt64BitList; overload;

{: Sets specified Bit in the BitList to 1 }
procedure SetBit (var Body: TBitList; const I: Byte); overload;
{: Sets specified Bit in a LongBitList to 1 }
procedure SetBit (var Body: TLongBitList; const I: Byte); overload;
function SetLongBit (Body: TLongBitList; const I: Byte): TLongBitList; overload;
{: Sets specified Bit in a Int64BitList to 1 }
procedure SetBit (var Body: TInt64BitList; const I: Byte); overload;
function SetLongBit (Body: TInt64BitList; const I: Byte): TInt64BitList; overload;
function SetInt64Bit (Body: TInt64BitList; const I: Byte): TInt64BitList; overload;

{: Flips specified Bit in the BitList, i.e. 0 -> 1 and 1 -> 0 }
procedure FlipBit (var Body: TBitList; const I: Byte); overload;
{: Flips specified Bit in a LongBitList, i.e. 0 -> 1 and 1 -> 0 }
procedure FlipBit (var Body: TLongBitList; const I: Byte); overload;
{: Flips specified Bit in a LongBitList, i.e. 0 -> 1 and 1 -> 0 }
procedure FlipBit (var Body: TInt64BitList; const I: Byte); overload;
procedure FlipInt64Bit (var Body: TInt64BitList; const I: Byte); overload;

{: Returns True if Specified Bit in the BitList is 1 }
function wBitIsSet (const Body: TBitList; const I: Byte): Boolean; overload;
{: Returns True if Specified Bit in a LongBitList is 1 }
//function LBitIsSet (const Body: TLongBitList; const I: Byte): Boolean;
function lBitIsSet ({Annee : word;} const Body: TLongBitList; const I: Byte): Boolean; overload;
function iBitIsSet ({Annee : word;} const Body: TInt64BitList; const I: Byte): Boolean; overload;

{: Converts a Bit list to a string of '1' and '0'. }
function Bits2String (const Body: TBitList): String16; overload;
{: Converts a Long Bit list to a string of '1' and '0'. }
//function LBits2Str (const Body: TLongBitList): String32;
function Bits2String (const Body: TLongBitList): String32; overload;
function Bits2String (const Body: TInt64BitList): String64; overload;

{: Converts a string of '1' and '0' into a BitList. }
//function Str2Bits16 (const S: String16): TBitList; register;
{: Converts a string of '1' and '0' into a BitList. }
function Str2Bits32 (const S: String32): TLongBitList;
{: Converts a string of '1' and '0' into a BitList. }
function Str2Bits64 (const S: String64): TInt64BitList;


{: Returns a number from 0 -> 16 indicating the number of Bits Set }
//function BitsSet (const Body: TBitList): Byte; register; overload;
function BitsSet (const Body: TLongBitList): Byte; overload;
function BitsSet (const Body: TInt64BitList): Byte; overload;


{--- String to Integer Types ---}

{: Converts a String into a LongInt }
function Str2LInt (const S: AnsiString): LongInt;

{: Converts a String into a Byte }
function Str2Byte (const S: AnsiString): Byte;

{: Converts a String into a ShortInt }
function Str2SInt (const S: AnsiString): ShortInt;

{: Converts a String into an Integer }
function Str2Int (const S: AnsiString): Integer;

{: Converts a String into a SmallInt }
function Str2SmallInt (const S: AnsiString): SmallInt;

{: Converts a String into a Word }
function Str2Word (const S: AnsiString): Word;

{$IFDEF VER120}
{: Converts a String into a LongWord }
function Str2LWord (const S: AnsiString): LongWord;

{: Converts a String into an Int64 }
function Str2Int64 (const S: AnsiString): Int64;
{$ENDIF}

{--- Integer Types to Strings ---}

{: Converts a LongInt into a String of length N with
	<See Const=NumPadCh> Padding to the Left }
function LInt2Str (const L: LongInt; const Len: Byte): AnsiString;

{: Converts a LongInt into a String of length N with
	<See Const=NumPadCh> Padding to the Left }
function LInt2ZStr (const L: LongInt; const Len: Byte): AnsiString;

{: Converts a LongInt into a String of length N with
	<See Const=NumPadCh> Padding to the Left, with blanks returned
	if Value is 0 }
function LInt2ZBStr (const L: LongInt; const Len: Byte): AnsiString;

{: Convert a LongInt into a Comma'ed String of length Len,
	with <See Const=NumPadCh> Padding to the Left }
function LInt2CStr (const L : LongInt; const Len : Byte): Ansistring;

{: Convert a LongInt into an exact String, No Padding }
function LInt2EStr (const L: LongInt): AnsiString;

{: Convert a LongInt into an exact String, No Padding,
	with null returned if Value is 0 }
function LInt2ZBEStr (const L: LongInt): AnsiString;

{: Convert a LongInt into a Comma'ed String without Padding }
function LInt2CEStr (const L : LongInt): Ansistring;

{: Returns the "Placing" suffix for an integer, i.e. 1 gives 'st' as in 1st,
	12 gives 'th' as in 12th, 22 gives 'nd' as in 22nd }
function Int2Placing (I: Integer): String2;
{--- Extended Reals to Strings ---}

{: Converts an Extended Real into an exact String, No padding,
	with given number of Decimal Places }
function Ext2EStr (const E: Extended; const Decimals: Byte): AnsiString;

{: Converts an Extended Real into an exact String, No padding,
	with at most the specified number of Decimal Places }
//function Ext2EStr2 (const E: Extended; const Decimals: Byte): AnsiString;

{: Converts an Extended Real into an exact String, No padding,
	with given number of Decimal Places, with Commas separating
	thousands }
function Ext2CEStr (const E: Extended; const Decimals: Byte): AnsiString;

{: Converts a Double Real into an exact String, No padding,
	with given number of Decimal Places }
function Double2EStr (const D: Double; const Decimals: Byte): AnsiString;

{: Converts a Single Real into an exact String, No padding,
	with given number of Decimal Places }
function Single2EStr (const S: Single; const Decimals: Byte): AnsiString;

{: Converts a Comp (Integral) Real into an exact String, No padding }
function Comp2EStr (const C: Comp): AnsiString;

{: Converts a Comp (Integral) Real into a Comma'ed String of
	specified Length, Len, NumPadCh used for Left padding }
function Comp2CStr (const C : Comp; const Len : Byte): Ansistring;

{: Converts a Comp (Integral) Real into a Comma'ed String
	without Padding }
function Comp2CEStr (const C : Comp): Ansistring;

{: Converts an Extended Real into a String of specified Length, using
	NumPadCh for Left Padding, and with Specified number of Decimals }
function Ext2Str (const E: Extended; const Len, Decimals: Byte): AnsiString;

{: Converts a Double Real into a String of specified Length, using
	NumPadCh for Left Padding, and with Specified number of Decimals }
function Double2Str (const D: Double; const Len, Decimals: Byte): AnsiString;
function _Double2Str (const v : double; const DecSep : char = '.') : string;

{: Converts an Single Real into a String of specified Length, using
	NumPadCh for Left Padding, and with Specified number of Decimals }
function Single2Str (const S: Single; const Len, Decimals: Byte): AnsiString;

{: Converts a Comp (Integral) Real into a String of specified Length, using
	NumPadCh for Left Padding }
function Comp2Str (const C: Comp; const Len : Byte): AnsiString;

{--- Strings to Extended Reals ---}

{: Converts a String into an Extended Real }
function Str2Ext (const S: AnsiString): Extended;

{--- Extra String Operations ---}

{: Returns the substring consisting of the first N characters of S.
	If N > Length (S) then the substring = S. }
function LeftStr (const S : Ansistring; const N : Integer): Ansistring;

{: Returns the substring consisting of the last N characters of S.
	If N > Length (S) then the substring = S. }
function RightStr (const S : Ansistring; const N : Integer): Ansistring;

{: Returns the substring consisting of the characters from S
	up to but not including the specified one.  If the specified
	character is not found then a null string is returned. }
function LeftTillStr (const S : Ansistring; const Ch : AnsiChar): Ansistring;

{: Returns the sub-string to the right AFTER the first
	N Characters. if N >= Length (S) then a Null string
	is returned. }
function RightAfterStr (const S : AnsiString; const N : Integer): AnsiString;

{: Returns the sub-string to the right AFTER the first
	ocurrence of specifiec character.  If Ch not found then
	a Null String is returned. }
function RightAfterChStr (const S : AnsiString; const Ch : AnsiChar): AnsiString;

{: Returns the String with all specified trailing characters removed. }
function StripTChStr (const S : Ansistring; const Ch : AnsiChar): Ansistring;

{: Returns the String with all specified leading characters removed. }
function StripLChStr (const S : Ansistring; const Ch : AnsiChar): Ansistring;

{: Returns the String with all specified leading and trailing
	characters removed. }
function StripChStr (const S : Ansistring; const Ch : AnsiChar): Ansistring;

{: Returns the String with all occurrences of OldCh character
	replaced with NewCh character. }
function _ReplaceChStr (const S : Ansistring; const OldChs, NewChs : Ansistring): Ansistring;
  {Remplace les caratères de oldch par newch}
function ReplaceChStr (const S : Ansistring; const OldCh, NewCh : AnsiChar): Ansistring;
function ReplaceStrStr (const S : Ansistring; const OldCh, NewCh : Ansistring): Ansistring;
function HtmlEncode (const s : Ansistring) : Ansistring;
function HtmlDecode (const s : Ansistring) : Ansistring;
function ReplaceAccentStr (const S : Ansistring): Ansistring;
function ReplaceEspaceStr (const S : Ansistring; aSpace: ansistring='_'): Ansistring;

function SmartPos(const SearchStr,SourceStr : Ansistring;
                  const CaseSensitive : Boolean = TRUE;
                  const StartPos : Integer = 1;
                  const ForwardSearch : Boolean = TRUE) : Integer;

{: Returns a string composed of N occurrences of Ch. }
function FillStr (const Ch : AnsiChar; const N : Integer): Ansistring;

{: Returns a string composed of N blank spaces (i.e. #32) }
function BlankStr (const N : Integer): Ansistring;

{: Returns a string composed of N occurrences of '-'. }
function DashStr (const N : Integer): AnsiString;

{: Returns a string composed of N occurrences of '='. }
function DDashStr (const N : Integer): Ansistring;

{: Returns a string composed of N occurrences of '*'. }
function StarStr (const N : Integer): Ansistring;

{: Returns a string composed of N occurrences of '#'. }
function HashStr (const N : Integer): Ansistring;

{: Returns a string with blank spaces added to the end of the
	string until the string is of the given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function PadRightStr (const S : Ansistring; const Len : Integer): Ansistring;

{: Returns a string with blank spaces added to the beginning of the
	string until the string is of the given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function PadLeftStr (const S : Ansistring; const Len : Integer): Ansistring;

{: Returns a string with blank spaces added to the beginning and
	end of the string to in effect centre the string within the
	given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function CentreStr (const S : AnsiString; const Len : Integer): AnsiString;

{: Returns a string with specified characters added to the end of the
	string until the string is of the given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function PadChRightStr (const S : Ansistring; const Ch : AnsiChar; const Len : Integer): Ansistring;

{: Returns a string with specified characters added to the beginning of the
	string until the string is of the given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function PadChLeftStr (const S : Ansistring; const Ch : AnsiChar;	const Len : Integer): Ansistring;

{: Returns a string with specified characters added to the beginning and
	end of the string to in effect centre the string within the
	given length. <p>
	If Length (S) >= Len then NO padding occurs, and S is returned. }
function CentreChStr (const S : AnsiString; const Ch : AnsiChar; const Len : Integer): AnsiString;

{: Returns a string of Length N with blank spaces added to the <b>end</b>
	of the string if S is too short, or returning the N Left-most characters
	of S if S is too long. }
function LeftAlignStr (const S : Ansistring; const N : Integer): Ansistring;

{: Returns a string of Length N with blank spaces added to the <b>beginning</b>
	of the string if S is too short, or returning the N Left-most characters
	of S if S is too long. }
function RightAlignStr (const S : Ansistring; const N : Integer): Ansistring;

{: Returns a string with all occurrences of a given Character removed }
function StripChar (const S: Ansistring; Ch: AnsiChar): Ansistring; overload;
function StripChar (const S: Ansistring; Ch: TArray<AnsiChar>): Ansistring; overload;

{: Returns a string with all occurrences of the Thousands Separator
	as defined in the regional settings removed. This routine is used
	with String to Integer/Float operations to handle "formatted" strings }
function StripThousandSep (const S: Ansistring): Ansistring;

{--- Boolean Conversions ---}

{: Converts a Boolean Value into the corresponding Character: <p>
		True 	-> 'T' <p>
		False 	-> 'F' <p>
}
function Boolean2TF (const B : Boolean): AnsiChar;

{: Converts a Boolean Value into the corresponding Character: <p>
		True 	-> 'Y' <p>
		False 	-> 'N' <p>
 }
function Boolean2YN (const B : Boolean): AnsiChar;

{: Converts a Boolean Value into the corresponding Character: <p>
		True 	->  TrueChar <p>
		False 	->  FalseChar <p>
 }
function Boolean2Char (const B : Boolean; TrueChar, FalseChar: AnsiChar): AnsiChar;

{: Converts a Character Value into its corresponding Boolean value: <p>
			'T', 't'	-> True <p>
			Otherwise -> False <p>
 }
function TF2Boolean (const Ch : AnsiChar): Boolean;

{: Converts a Character Value into its corresponding Boolean value: <p>
			'Y', 'y'	-> True <p>
			Otherwise -> False <p>
 }
function YN2Boolean (const Ch : AnsiChar): Boolean;


{ Convert routines }

function ConvertAnsiToOem(const S : Ansistring) : string;
{ ConvertAnsiToOem translates a string into the OEM-defined character set }

function ConvertOemToAnsi(const S : string) : Ansistring;
{ ConvertOemToAnsi translates a string from the OEM-defined
  character set into either an ANSI or a wide-character string }
function FirstInstance (ATitle : Ansistring; AInstanceName : Ansistring) : boolean;


(*
function IniFileName : string;
function DocTmpFileName : string;
function PathExe : string;
*)

function AddBackSlash (s : String) : String;
{$ifdef fmx}
{$else}
procedure FilesNameList (AFileName : string ; L : TStringList);
{$endif}
function ExtractSousDossier (AFileName : string) : string;
function ComponentToString(Component: TComponent): Ansistring;
function StringToComponent(Value: Ansistring): TComponent;

function CreateTempFile (fileExt : string = '.tmp') : TFileName;
// Creates a temporal file and returns its path name
function MD5 (const value : string) : string;
function CrypteXOR(szCle :AnsiString; szChaine : AnsiString) : AnsiString;
function CreateUniqueID : Ansistring;
function CreateUniqueID8Digit : Ansistring;
type
  TOSType = (OSUnknown,OSWin95,OSWin98,OSWinNT);

function CreateUUId : string;

function OSType : TOSType;

function IIF(Condition: Boolean; TrueResult, FalseResult: Ansistring): Ansistring; overload;
function IIF(Condition: Boolean; TrueResult, FalseResult: Longint): Longint; overload;
function IIF(Condition: Boolean; TrueResult, FalseResult: Currency): Currency; overload;
function IIF(Condition: Boolean; TrueResult, FalseResult: Variant): Variant; overload;
function _IIF(expr: Boolean; caseTrue, caseFalse: variant): variant;


type
  TCtnFont = class (TComponent)
  private
    FFont : TFont;
    procedure SetFont (value : TFont);
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
  published
    property Font : TFont read FFont write SetFont;
  end;


function StringIndex(const SearchString: string; StrList: array of string): Integer;
function StrInArray (const s: string; SArray : array of string): boolean;

function IsInSelection (value : integer; Selection : Ansistring) : boolean;
// Chaine de selection 1..5;1-6;5;8;9
function IsInSelectionList (value : integer; SelectionList : TStringList) : boolean;
procedure CreateSelectionList (const Selection : Ansistring; SelectionList : TStringList);

// Utilistation des stringlist
Function StringIsInStringList(const aSl : Tstrings; aCH : String) : boolean;
Procedure AddIfNotStringIsInStringList(var aSl : Tstrings; const aCH : String);
Function StringsIsInStringList(const aSearch,aContent : String;  MaxError: Integer = 0) : boolean; overload;
Function StringsIsInStringList(const aSearch,aContent : TStrings;  MaxError: Integer = 0) : boolean; overload;

procedure DecompressStream  (Decompress,MimeDecode : boolean; const Stream : TStream; Decrypt : boolean; ShowProgressEvent : boolean = false; OnProgress: TNotifyEvent=nil);
procedure CompressStream  (Compress,MimeEncode : boolean; const Stream : TMemoryStream; Encrypt : boolean; ShowProgressEvent : boolean = false;OnProgress: TNotifyEvent=nil);

function DecompressString  (decompress,MimeDecode : boolean; const S : Ansistring; Decrypt : boolean) : Ansistring;
function CompressString  (compress,MimeEncode : boolean; const S : Ansistring; Encrypt : boolean) : Ansistring;

function getIpAdresse (HostName : Ansistring) : Ansistring;
function GetAsTextFromClipboard (format : word) : Ansistring;
procedure SetAsTextToClipboard(format : word; const Value: Ansistring);

function TagStr(const TagValue,ContentValue : string; AttributeValue : String = ''): string; overload;
function TagStr(const TagValue : String; ContentValue : double; AttributeValue : String = ''): string; overload;
function TagStr(const TagValue : String; ContentValue : boolean; AttributeValue : String = ''): string; overload;
function TagStr(const TagValue : String; ContentValue : integer; AttributeValue : String = ''): string; overload;
function CdataTagStr(const TagValue,ContentValue : string): string;
function CdataContentStr(const ContentValue : string): string;
function BeginTag (const tagValue : string; AttributeValue : String = '') : string;
function TagBooleanStr(const TagValue : string; ContentValue : Boolean; AttributeValue : String = ''): string;
function EndTag (const tagValue : string) : string;
function TagDateStr(ADate : TDateTime; const TagValue : String; ContentValue : string): string;
function TagDateTimeStr(ADate : TDateTime; const TagValue : String; ContentValue : String) : String;
function TagCodeStr(const TagValue,ContentValue,CodeValue : string) : string;
function BeginTagCode(const TagValue,CodeValue : string) : string;
function DateAsEDIStr(aDate: TDateTime):string;
Function DateAsXmlTag(TagName : String; aDate: TDateTime; Valeur : string = '') : String; overload;
Function DateAsXmlTag(TagName : String; aDate: TDateTime; Attributes : array of string; AttributesValues : array of string) : String; overload;

function LicenceValide (const CodeActif,CodeInstallation : Ansistring; CodeApplication : integer) : boolean;
function LicenceID (const CodeInstallation : Ansistring; CodeApplication : integer) : Ansistring;

 {$ifndef serverBetadigitis}
 {$ifndef UseGnuGetText}
function _(const aValue : Ansistring) : Ansistring;
{$endif}
{$endif}

function Dark(Col: TColor; Percent: Byte): TColor;
function Light(Col: TColor; Percent: Byte): TColor;


{This class takes care of creating and deleting the temporary file,
and we can use it as easy as the memory stream.}
type
  TTemporaryFileStream = class(THandleStream)
  public
    constructor Create;
  end;


var
  ApplicationID : Ansistring;
  RegistryKey : hkey;

implementation

uses
  StrUtils,
  dateUtils,
  JvJCLUtils, JclSysInfo,
  jclMime,JclFileUtils,
  JclAnsiStrings,
  jclStrings,
  ApproxStrUtils,
  IdHashMessageDigest, idHash,IdHashCRC, IdGlobal,
  system.netEncoding,
{$ifdef ver185}
  ZLib113,
{$else}
  ZLib,
{$endif}
  DCPcrypt2,dcpBlowfish,DCPsha1,dcpMd5,dcpMd4,dcpsha256,dcpsha512,dcpDES,dcpHaval,
  lockBoxRSA,
  {$ifdef fmx}
  fmx.Controls,fmx.forms,
{$else}
  vcl.Controls,vcl.forms,vcl.FileCtrl,vcl.Dialogs,
{$endif}
  Math,
  JclRegistry,registry,
  {rmar,}
//  Winsoc,
  CtnMathTools,
  ComObj,urlMon,
  ActiveX;

function CreateUUId : string;
var
  u : TGuid;

begin
  if CreateGuid(u) = 0 then
    Result := GuidToString(u)
  else
    Result := '';
  Result := Result.Replace('-','',[rfReplaceall]);
  Result := Result.Replace('{','',[rfReplaceall]);
  Result := Result.Replace('}','',[rfReplaceall]);
end;

function Dark(Col: TColor; Percent: Byte): TColor;
var R, G, B: Byte;
begin
  R := GetRValue(Col);
  G := GetGValue(Col);
  B := GetBValue(Col);
//  R := Round(R*Percent/100);
//  G := Round(G*Percent/100);
//  B := Round(B*Percent/100);
  R := Max(Min(Round(R*Percent/100), 255), 0);
  G := Max(Min(Round(G*Percent/100), 255), 0);
  B := Max(Min(Round(B*Percent/100), 255), 0);
  Result := RGB(R, G, B);
end;

function Light(Col: TColor; Percent: Byte): TColor;
var R, G, B: Byte;
begin
  R := GetRValue(Col);
  G := GetGValue(Col);
  B := GetBValue(Col);
//  R := Round(R*Percent/100) + Round(255 - Percent/100*255);
//  G := Round(G*Percent/100) + Round(255 - Percent/100*255);
//  B := Round(B*Percent/100) + Round(255 - Percent/100*255);
  R := Max(Min(Round(R*Percent/100), 255), 0) + Round(255 - Percent/100*255);
  G := Max(Min(Round(G*Percent/100), 255), 0) + Round(255 - Percent/100*255);
  B := Max(Min(Round(B*Percent/100), 255), 0) + Round(255 - Percent/100*255);
  Result := RGB(R, G, B);
end;


constructor TTemporaryFileStream.Create;
var
  TempPath: array[0..MAX_PATH] of AnsiChar;
  TempFile: array[0..MAX_PATH] of AnsiChar;
  TempHandle: THandle;
begin
  GetTempPathA(High(TempPath), TempPath);
  GetTempFileNameA(TempPath, 'DA', 0, TempFile);
  TempHandle := CreateFileA(TempFile, GENERIC_READ or GENERIC_WRITE, 0, nil,
    CREATE_ALWAYS, FILE_ATTRIBUTE_TEMPORARY or FILE_FLAG_RANDOM_ACCESS or
    FILE_FLAG_DELETE_ON_CLOSE, 0);
  Assert(TempHandle <> INVALID_HANDLE_VALUE, 'Unable to create temporary file');
  inherited Create(TempHandle);
end;


function WideStringToString(const ws: WideString; codePage: Word): AnsiString;
var
  l: integer;
begin
  if ws = '' then
    Result := ''
  else
  begin
    l := WideCharToMultiByte(codePage,
      WC_COMPOSITECHECK or WC_DISCARDNS or WC_SEPCHARS or WC_DEFAULTCHAR,
      @ws[1], - 1, nil, 0, nil, nil);
    SetLength(Result, l - 1);
    if l > 1 then
      WideCharToMultiByte(codePage,
        WC_COMPOSITECHECK or WC_DISCARDNS or WC_SEPCHARS or WC_DEFAULTCHAR,
        @ws[1], - 1, @Result[1], l - 1, nil, nil);
  end;
end; { WideStringToString }


{:Converts Ansi string to Unicode string using specified code page.
  @param   s        Ansi string.
  @param   codePage Code page to be used in conversion.
  @returns Converted wide string.
}
function StringToWideString(const s: AnsiString; codePage: Word): WideString;
var
  l: integer;
begin
  if s = '' then
    Result := ''
  else
  begin
    l := MultiByteToWideChar(codePage, MB_PRECOMPOSED, PAnsiChar(@s[1]), - 1, nil, 0);
    SetLength(Result, l - 1);
    if l > 1 then
      MultiByteToWideChar(CodePage, MB_PRECOMPOSED, PAnsiChar(@s[1]),
        - 1, PWideChar(@Result[1]), l - 1);
  end;
end; { StringToWideString }

function CompareStringsInPercent(Str1, Str2: string): Byte;
type
  TLink = array[0..1] of Byte;
var
  tmpPattern: TLink;
  PatternA, PatternB: array of TLink;
  IndexA, IndexB, LengthStr: Integer;
begin
  Result := 100;
  // Building pattern tables
  LengthStr := Max(Length(Str1), Length(Str2));
  for IndexA := 1 to LengthStr do
  begin
    if Length(Str1) >= IndexA then
    begin
      SetLength(PatternA, (Length(PatternA) + 1));
      PatternA[Length(PatternA) - 1][0] := Byte(Str1[IndexA]);
      PatternA[Length(PatternA) - 1][1] := IndexA;
    end;
    if Length(Str2) >= IndexA then
    begin
      SetLength(PatternB, (Length(PatternB) + 1));
      PatternB[Length(PatternB) - 1][0] := Byte(Str2[IndexA]);
      PatternB[Length(PatternB) - 1][1] := IndexA;
    end;
  end;
  // Quick Sort of pattern tables
  IndexA := 0;
  IndexB := 0;
  while ((IndexA < (Length(PatternA) - 1)) and (IndexB < (Length(PatternB) - 1))) do
  begin
    if Length(PatternA) > IndexA then
    begin
      if PatternA[IndexA][0] < PatternA[IndexA + 1][0] then
      begin
        tmpPattern[0]           := PatternA[IndexA][0];
        tmpPattern[1]           := PatternA[IndexA][1];
        PatternA[IndexA][0]     := PatternA[IndexA + 1][0];
        PatternA[IndexA][1]     := PatternA[IndexA + 1][1];
        PatternA[IndexA + 1][0] := tmpPattern[0];
        PatternA[IndexA + 1][1] := tmpPattern[1];
        if IndexA > 0 then Dec(IndexA);
      end
      else
        Inc(IndexA);
    end;
    if Length(PatternB) > IndexB then
    begin
      if PatternB[IndexB][0] < PatternB[IndexB + 1][0] then
      begin
        tmpPattern[0]           := PatternB[IndexB][0];
        tmpPattern[1]           := PatternB[IndexB][1];
        PatternB[IndexB][0]     := PatternB[IndexB + 1][0];
        PatternB[IndexB][1]     := PatternB[IndexB + 1][1];
        PatternB[IndexB + 1][0] := tmpPattern[0];
        PatternB[IndexB + 1][1] := tmpPattern[1];
        if IndexB > 0 then Dec(IndexB);
      end
      else
        Inc(IndexB);
    end;
  end;
  // Calculating simularity percentage
  LengthStr := Min(Length(PatternA), Length(PatternB));
  for IndexA := 0 to (LengthStr - 1) do
  begin
    if PatternA[IndexA][0] = PatternB[IndexA][0] then
    begin
      if Max(PatternA[IndexA][1], PatternB[IndexA][1]) - Min(PatternA[IndexA][1],
        PatternB[IndexA][1]) > 0 then Dec(Result,
        ((100 div LengthStr) div (Max(PatternA[IndexA][1], PatternB[IndexA][1]) -
          Min(PatternA[IndexA][1], PatternB[IndexA][1]))))
      else if Result < 100 then Inc(Result);
    end
    else
      Dec(Result, (100 div LengthStr))
  end;
  SetLength(PatternA, 0);
  SetLength(PatternB, 0);
end;


function IsWrongIP(ip: string): Boolean;
var
  z, i: byte;
  st: array[1..3] of byte;
const
  ziff = ['0'..'9'];
begin
  st[1]  := 0;
  st[2]  := 0;
  st[3]  := 0;
  z      := 0;
  Result := False;
  for i := 1 to Length(ip) do if ip[i] in ziff then
  else
  begin
    if ip[i] = '.' then
    begin
      Inc(z);
      if z < 4 then st[z] := i
      else
      begin
        IsWrongIP := True;
        Exit;
      end;
    end
    else
    begin
      IsWrongIP := True;
      Exit;
    end;
  end;
  if (z <> 3) or (st[1] < 2) or (st[3] = Length(ip)) or (st[1] + 2 > st[2]) or
    (st[2] + 2 > st[3]) or (st[1] > 4) or (st[2] > st[1] + 4) or (st[3] > st[2] + 4) then
  begin
    IsWrongIP := True;
    Exit;
  end;
  z := StrToInt(Copy(ip, 1, st[1] - 1));
  if (z > 255) or (ip[1] = '0') then
  begin
    IsWrongIP := True;
    Exit;
  end;
  z := StrToInt(Copy(ip, st[1] + 1, st[2] - st[1] - 1));
  if (z > 255) or ((z <> 0) and (ip[st[1] + 1] = '0')) then
  begin
    IsWrongIP := True;
    Exit;
  end;
  z := StrToInt(Copy(ip, st[2] + 1, st[3] - st[2] - 1));
  if (z > 255) or ((z <> 0) and (ip[st[2] + 1] = '0')) then
  begin
    IsWrongIP := True;
    Exit;
  end;
  z := StrToInt(Copy(ip, st[3] + 1, Length(ip) - st[3]));
  if (z > 255) or ((z <> 0) and (ip[st[3] + 1] = '0')) then
  begin
    IsWrongIP := True;
    Exit;
  end;
end;
function IsEqualNumber (v1,V2 : double) : boolean;
begin
  Result := (Abs(v1-V2)<0.0001);
end;

function OSType : TOSType;
var
  OsV : TOSVersionInfo;

begin
  Osv.dwOSVersionInfoSize := SizeOf(Osv);
  GetVersionEx (osv);
  case Osv.dwPlatformId of
    VER_PLATFORM_WIN32_NT : Result := OSWinNT;
    VER_PLATFORM_WIN32_WINDOWS :
      begin
       if (osv.dwMinorVersion >= 10) then       // Win98
          Result := OSWin98
        else
          Result := OSWin95;
      end;
  else
    Result := OSUnknown;
  end;
end;

function GetStringKeyValue (const KeyName,SubKeyBase, subKeyName : Ansistring; aKey : HKEY) : Ansistring;
var
  reg : TRegistry;

begin
  Result := '';

  Reg := TRegistry.Create (KEY_READ);
  try
    Reg.RootKey := aKey;
    try
      if Reg.KeyExists (subKeyName) then
         begin
           Reg.OpenKey (subKeyName, false);
           Result := Reg.ReadString(KeyName);
           if Result = '' then
              if Reg.KeyExists (subKeyBase) then
                 begin
                   Reg.OpenKey (subKeyBase, true);
                   Result := Reg.ReadString(KeyName);
                 end;
         end
       else
      if reg.KeyExists (subKeyBase) then
         begin
           reg.OpenKey (subKeyBase, true);
           Result := reg.ReadString(KeyName);
         end;
    except
    end;
  finally
    Reg.Free;
  end;
end;

function GetConnectionStringFromAlias (const AliasName : Ansistring;  aKey : HKEY; RegistrySubKey : Ansistring=''; DefaultRegistryKey : Ansistring = ''{stKeyAliasDatabase}) : Ansistring;
var
  subKey : Ansistring;
  s : Ansistring;
  i : integer;

begin
  if DefaultRegistryKey='' then
     DefaultRegistryKey := stKeyAliasDatabase;

  i := pos ('/',AliasName);
  if  i <> 0 then
     begin
       S := Copy (Aliasname,1,i-1);
       RegistrySubKey := copy (AliasName,i+1,length(Aliasname));
     end
   else
     S := AliasName;

  if RegistrySubKey <> '' then
     subKey := stKeyAliasDatabase+RegistrySubKey
   else
     subKey := stKeyAliasDatabase;
  Result := CheckAliasDatabase (Aliasname,GetStringKeyValue (S,DefaultRegistryKey,subKey,aKey),aKey,RegistrySubKey);
end;


function getKeyFromHectorlibRegistry(key:Ansistring): Ansistring;
var
  keyValue:Ansistring;

begin
  with TRegistry.Create  (KEY_READ) do
    try
      RootKey := HKEY_LOCAL_MACHINE;
      OpenKey(stKeyHectorLib, True);
      try
        keyValue := ReadString(key);
      except
        result := '';
      end;
    finally
      Free;
    end;
  result := keyValue;
end;

function FirstInstance (ATitle : Ansistring; AInstanceName: Ansistring) : boolean;
var
  hWin : THandle;
  hMutex : THandle;
  WinTitle : Ansistring;

begin
  result := false;
  try
    hMutex := CreateMutex (nil,false,pchar (AInstanceName));
    Result := (hMutex <> 0) and (GetLastError () <> ERROR_ALREADY_EXISTS);
    if not Result then
       begin
         WinTitle := ATitle;
         hWin := FindWindow (nil,PChar (WinTitle));
         if hWin <> 0 then
            if isIconic (hWin)  then
               ShowWindow (hWin,SW_RESTORE)
             else
               BringWindowToTop (hWin);


         CloseHandle (hMutex);
       end;
  except
  end;
end;

{********************** Info Debug ************************
 *****  Display a text (string)                       *****
 *****  in standard debug window.                     *****
 **********************************************************}
procedure InfoDebug (aStr : AnsiString);
var
  Buf : Array[0..255] of Ansichar;
begin
  StrPCopy (Buf, aStr+#13#10);
//  OutputDebugString (Buf);
end;

procedure ChangeOwner (AComponent,NewOwner : TComponent);
begin
  if not Assigned (AComponent) then exit;
  if Assigned (AComponent.Owner) then
     AComponent.Owner.RemoveComponent(AComponent);
  if Assigned (NewOwner) then
     NewOwner.InsertComponent(AComponent);
end;

procedure SetDataFieldProperty(Source: TObject; AValue : string);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataField',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'DataField');
  if Assigned(PropInfo) then
    SetStrProp(Source, PropInfo, AValue);
end;

function GetDataFieldProperty(Source: TObject) : string;
var PropInfo : PPropInfo;
begin
  Result := '';
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataField',
    on rend sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'DataField');
  if Assigned(PropInfo) then
    Result := GetStrProp(Source, PropInfo);
end;

function ExistProperty(Source: TObject; PropertyName : string) : boolean;
var PropInfo : PPropInfo;
begin
  Result := false;
  if not Assigned(Source) then Exit;
  PropInfo := GetPropInfo(Source.ClassInfo, PropertyName);
  result := Assigned(PropInfo);
end;

(*
procedure SetCtl3DProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'Ctl3D');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;
*)

procedure SetDataSourceProperty(Source: TObject; AValue : TDataSource);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'DataSource');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, LongInt(AValue));
end;

function GetDataSourceProperty(Source: TObject): TDataSource;
var
  PropInfo : PPropInfo;

begin
  Result := nil;
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'DataSource');
  if Assigned(PropInfo) then
    Result :=TDatasource (GetOrdProp(Source, PropInfo));
end;

(*
function GetFontProperty(Source: TObject): TFont;
var
  PropInfo : PPropInfo;

begin
  Result := nil;
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'Font',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Font');
  if Assigned(PropInfo) then
    Result :=TFont (GetOrdProp(Source, PropInfo));
end;

procedure SetColorProperty(Source: TObject; AValue : TColor);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'Color',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Color');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, integer(AValue));
end;

procedure SetFontColorProperty(Source: TObject; AValue : TColor);
var
  PropInfo : PPropInfo;
  aFont : TFont;
begin
  if not Assigned(Source) then Exit;

  { Recupération de obj font associé}
  aFont := GetFontProperty(Source);
  if not Assigned(aFont) then Exit;

  { Affectation valeur color }
  SetColorProperty(aFont, AValue);
end;
*)

(*
function GetBorderStyleProperty(Source: TObject) : TBorderStyle;
var
  PropInfo : PPropInfo;

begin
  Result := bsNone;
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'BorderStyle');
  if Assigned(PropInfo) then
    Result := TBorderStyle (GetOrdProp(Source, PropInfo));
end;

procedure SetBorderStyleProperty(Source: TObject; AValue : TBorderStyle);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  PropInfo := GetPropInfo(Source.ClassInfo, 'BorderStyle');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, LongInt(AValue));
end;

procedure SetReadOnlyProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'ReadOnly');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;

procedure SetEnabledProperty(Source: TObject; AValue : boolean);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'Enabled');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, ord(AValue));
end;
*)

function ExtractFieldName(const Fields: string; var Pos: Integer; Delimiter : string): string;
var
  I: Integer;

begin
  I := Pos;
  while (I <= Length(Fields)) and (Fields[I] <> delimiter) do Inc(I);
  Result := Trim(Copy(Fields, Pos, I - Pos));
  if (I <= Length(Fields)) and (Fields[I] = delimiter) then Inc(I);
  Pos := I;
end;

function LeftPart(const s : String; Delimiter : String=':') : String;
var
   i : integer;

begin
  i := system.pos (delimiter,s);
  if i = 0 then
     result := S
   else
     Result := copy (s,1,i-1);
end;

function RightPart(const s : String; Delimiter : String=':') : String;
var
   i : integer;

begin
  i := system.pos (delimiter,s);
  if i = 0 then
     result := ''
   else
     Result := copy (s,i+1,length(s));
end;

function TextIsSame(const A1, A2: string): Boolean;
begin
  Result := System.String.Compare(A1, A2, True) = 0;
end;

{This searches an array of string for an occurance of SearchStr}
function PosInStrArray(const SearchStr: string; const Contents: array of string; const CaseSensitive: Boolean = True): Integer;
begin
  for Result := Low(Contents) to High(Contents) do begin
    if CaseSensitive then begin
      if SearchStr = Contents[Result] then begin
        Exit;
      end;
    end else begin
      if TextIsSame(SearchStr, Contents[Result]) then begin
        Exit;
      end;
    end;
  end;
  Result := -1;
end;

procedure GetDelimitedText(List: TStrings; const S: string; Delimiter : string =';');
var
  Pos: Integer;
begin
  Pos := 1;
  while Pos <= Length(S) do
    List.Add(trim(ExtractFieldName(S, Pos,delimiter)));
end;

procedure GetDelimitedText(var list: array of String; const S: string;Delimiter : string =';');
var
  Pos: Integer;
  i : integer;
  st : String;

begin
  Pos := 1;
  i := 0;
  while Pos <= Length(S) do
  begin
    st := trim(ExtractFieldName(S, Pos,delimiter));
    if st <> '' then
       begin
         if length(list)> i then
            list[i] := st;
         inc(i);
       end;
  end;
end;

 {routines de trt des chaînes}
function ReadSubstring(Separ:CharSet; st : ansiString; numero:integer):ansiString;
var
 i,NbMotsLus,lgmot:integer;{i:position curseur}
 aux : ansiString;

begin
//  Result := ExtractWord(Numero, St, Separ);
  Result := ExtractWordSp2(Numero, St, Separ);
end;

function CountSubstrings (Separ:CharSet;St:ansiString):Integer;
var
  NbmotsLus,i:integer;
  ch : char;
  sch : ansiString;
  st3 : pchar;
  
begin
  Result := 0;
  try
   if separ=[] then
      begin
        Result:=Length(st);
        exit;
      end;
   i:=1;
   nbmotsLus:=0;
   st3 := pchar(st);
   while (i<=Length(st)) do
   begin
     sch := copy (st,i,1);
     if (sch[1] {St[i]} in Separ) and (i<=Length(st)) then
//     if (st3^ in Separ) and (i<=Length(st)) then
        begin
          inc(NbmotsLus);
        end;
     inc(i);
     inc(st3);
   end;
   if (NbMotsLus = 0) and (length(st) <> 0) then
      NbMotsLus := 1;
   result := NbmotsLus;
   except
   end;
end;

function DecryptColCount(sl,sc:AnsiChar; st:ansiString):integer;
var
  n1,n2:integer;
  Sc1,sc2:charset;

begin
  Result := 0;
  if st = '' then exit;
  sc1 := [Sl];
  Sc2:=[sl,sc];
  n1 := CountSubstrings(Sc1,St);
  n2 := CountSubstrings(SC2,st); {nb total}

  try
   if N1 = 0 then
      Result := 0
    else
      result := Round(N2/N1);
  except
  end;
end;

function DecryptRowCount(sl:Ansichar; st : ansiString) : integer;
var
  cs:charSet;

begin
  cs := [sl];
  result := CountSubstrings(cs,st);
end;

function ChangeSeparatorChar (St:ansiString; Ancien,Nouveau:AnsiChar):ansiString;
var
 i:integer;

begin
  Result := Ancien;
  try
   i:=1;
   while i<=Length(st) DO
   begin
     IF St[i]=ancien then st[i]:=nouveau;
        inc(i);
   end;
  except
  end;
  Result:=St;
end;

function WordCount(S : ansiString; WordDelims : CharSet) : integer;
  {-Given a set of word delimiters, return number of words in S}
var
  {I,} Count : integer;                       {!!.12}
  I : word;                                {!!.12}
  SLen : integer;

begin
  Result := jvjclUtils.WordCount(s,worddelims);
end;

function ExtractWord(N : integer; S : ansiString; WordDelims : CharSet) : ansiString;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : word;                 {!!.12}
  Count: integer;
  SLen : integer;

begin
  Result := jvjclUtils.ExtractWord(n,s,worddelims);
end;

function WordCountSp (S : ansiString; WordDelims : CharSet) : integer;
  {-Given a set of word delimiters, return number of words in S}
var
  {I,} Count : integer;                       {!!.12}
  I : Word;                                {!!.12}
  SLen : integer;
  DelimStr  : boolean;

begin
  Count := 0;
  I := 1;
  SLen := Length (S);
  if '"' in WordDelims then
     DelimStr := true
   else
     DelimStr := false;


  while I <= SLen do
  begin
    {skip over delimiters}
    while (I <= SLen) and (S [I] in WordDelims) do
      Inc(I);

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
       Inc (Count);

    {find the end of the current word}
    if DelimStr then
       while (I <= SLen) and not (S[I] = '"') do
         Inc(I)
     else
      {find the end of the current word}
      while (I <= SLen) and not (S[I] in WordDelims) do
       Inc(I);
  end;

  Result := Count;
end;

function ExtractWordSp (N : integer; S : ansiString; WordDelims : CharSet) : ansiString;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : Word;                 {!!.12}
  Count : integer;
  SLen : integer;
  DelimStr  : boolean;
  Ch : Ansichar;

begin
  ch:=chr(0);
  Count := 0;
  I := 1;
  Result:= '';
  Slen := Length (S);
  if '"' in WordDelims then
     DelimStr := true
   else
     DelimStr := false;

  while (I <= SLen) and (Count <> N) do
  begin
    {skip over delimiters}

    while (I <= SLen) and (S[I] in WordDelims) do
    begin
      Ch := S [I];
      Inc(I);
    end;

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
       Inc (Count);

    {find the end of the current word}
    if DelimStr and (Ch = '"') then
       while (I <= SLen) and not (S[I] = '"') do
       begin
         {if this is the N'th word, add the I'th character to Tmp}
         if Count = N then
            begin
              Result := Result + S[I];
//              Result [Len] := S[I];
            end;

         Inc(I);
       end
     else
      while (I <= SLen) and not(S[I] in WordDelims) do
      begin
        {if this is the N'th word, add the I'th character to Tmp}
        if Count = N then
           begin
             Result := Result + S[I];
//             Result [Len] := S[I];
           end;

        Inc(I);
    end;
  end;
end;

function ExtractWordSp3 (N : integer; S : ansiString; WordDelims : CharSet) : ansiString;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : Word;                 {!!.12}
  Count : integer;
  SLen : integer;
  DelimStr  : boolean;
  St3 : pchar;

begin
  Count := 0;
  I := 1;
  Result:= '';
  Slen := Length (S);
  if s= '' then exit;

  if '"' in WordDelims then
     DelimStr := true
   else
     DelimStr := false;

  st3 := pchar (s);
  if (st3^ in WordDelims)  then
     if (N = 1) then
        begin
          Result := '';
          exit;
        end
      else
       n := n-1;

  while (I <= SLen) and (Count <> N) do
  begin
    {skip over delimiters}

    while (I <= SLen) and (st3^ in WordDelims) do
    begin
      Inc(I);
      if st3^ in WordDelims then
         begin
           Break;
         end;
      Inc(st3);
    end;

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
       Inc (Count);

    {find the end of the current word}
    if DelimStr and (st3^ = '"') then
       while (I <= SLen) and not (st3^ = '"') do
       begin
            {if this is the N'th word, add the I'th character to Tmp}
         if Count = N then
            begin
              Result := Result + st3^;
            end;

         Inc(st3);
         Inc(I);
       end
     else
      while (I <= SLen) and not(st3^ in WordDelims) do
      begin

        {if this is the N'th word, add the I'th character to Tmp}
        if Count = N then
           begin
             Result := Result + St3^;
           end;

        Inc(st3);
        Inc(I);
    end;
  end;
end;
function ExtractWordSp2 (N : integer; S : ansiString; WordDelims : CharSet) : ansiString;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : Word;                 {!!.12}
  Count : integer;
  SLen : integer;
  DelimStr  : boolean;
  Ch : Ansichar;

begin
  ch:=chr(0);
  Count := 0;
  I := 1;
  Result:= '';
  if s= '' then exit;

  Slen := Length (S);

  if '"' in WordDelims then
     DelimStr := true
   else
     DelimStr := false;

  if (s[i] in WordDelims)  then
     if (N = 1) then
        begin
          Result := '';
          exit;
        end
      else
       n := n-1;

  while (I <= SLen) and (Count <> N) do
  begin
    {skip over delimiters}

    while (I <= SLen) and (S[I] in WordDelims) do
    begin
      Ch := S [I];
      Inc(I);
      if S[i] in WordDelims then
         begin
           ch := S[i];
           Break;
         end;
    end;

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
       Inc (Count);

    {find the end of the current word}
    if DelimStr and (Ch = '"') then
       while (I <= SLen) and not (S[I] = '"') do
       begin
         {if this is the N'th word, add the I'th character to Tmp}
         if Count = N then
            begin
              Result := Result + S[I];
//              Result [Len] := S[I];
            end;

         Inc(I);
       end
     else
      while (I <= SLen) and not(S[I] in WordDelims) do
      begin
        {if this is the N'th word, add the I'th character to Tmp}
        if Count = N then
           begin
             Result := Result + S[I];
//             Result [Len] := S[I];
           end;

        Inc(I);
    end;
  end;
end;

function ExtractWordSp1 (N : integer; S : ansiString; WordDelims : CharSet) : ansiString;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : Word;                 {!!.12}
  Count : integer;
  SLen : integer;
  DelimStr  : boolean;
  Ch : Ansichar;
  sch : ansiString;
  St3 : pAnsichar;

begin

  ch:=chr(0);
  Count := 0;
  I := 1;
  Result:= '';
  Slen := Length (S);
  if s= '' then exit;

  if '"' in WordDelims then
     DelimStr := true
   else
     DelimStr := false;

  st3 := pAnsichar (s);
//  inc (s,i);
//  St3^ <> '>'

  sch := copy (s,i,1);
  Ch := sch [1];
  if (ch {s[i]} in WordDelims)  then
//  if (st3^ in WordDelims)  then
     if (N = 1) then
        begin
          Result := '';
          exit;
        end
      else
       n := n-1;

  while (I <= SLen) and (Count <> N) do
  begin
    {skip over delimiters}

    while (I <= SLen) and (ch{S[I]} in WordDelims) do
//    while (I <= SLen) and (st3^ in WordDelims) do
    begin
//      Ch := S [I];
      Inc(I);
      sch := copy (s,i,1);
      if sch='' then break;
      Ch := sch [1];
      if ch {S[i]} in WordDelims then
//      if st3^ in WordDelims then
         begin
//           ch := S[i];
           ch := Sch[1];
           Break;
         end;
      Inc(st3);
    end;

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
       Inc (Count);

    {find the end of the current word}
    if DelimStr and (Ch = '"') then
       while (I <= SLen) and not (ch{S[I]} = '"') do
//       while (I <= SLen) and not (st3^ = '"') do
       begin
            {if this is the N'th word, add the I'th character to Tmp}
         if Count = N then
            begin
//              Result := Result + S[I];
              Result := Result + Sch[1];
            end;

         Inc(I);
         Inc(st3);
         sch := copy (s,i,1);
         if sch='' then break;
         Ch := sch [1];
       end
     else
      while (I <= SLen) and not(ch{S[I]} in WordDelims) do
//      while (I <= SLen) and not(st3^ in WordDelims) do
      begin

        {if this is the N'th word, add the I'th character to Tmp}
        if Count = N then
           begin
//             Result := Result + S[I];
              Result := Result + Sch[1];
//              Result := Result + St3^;
           end;

        Inc(I);
        Inc(st3);
        sch := copy (s,i,1);
        if sch='' then break;
        Ch := sch [1];
    end;
  end;
end;

  function Form(Mask : ansiString; R : double) : ansiString;
    {-Returns a formatted ansiString with digits from R merged into the Mask}
  type
    FillType = (Blank, Asterisk, Zero);
  const
//    FormChars : ansiString[8] = '#@*$-+,.';
    FormChars : ansiString = '#@*$-+,.';
    PlusArray : array[Boolean] of AnsiChar = ('+', '-');
    MinusArray : array[Boolean] of AnsiChar = (' ', '-');
    FillArray : array[FillType] of AnsiChar = (' ', '*', '0');
  var
    S : ansiString;              {temporary ansiString}
    Filler : FillType;       {char for unused digit slots: ' ', '*', '0'}
    WontFit,                 {true if number won't fit in the mask}
    AddMinus,                {true if minus sign needs to be added}
    Dollar,                  {true if floating dollar sign is desired}
    Negative : Boolean;      {true if B is negative}
    StartF,                  {starting point of the numeric field}
    EndF : Word;             {end of numeric field}
    DotPos,                  {position of '.' in Mask}
    Digits,                  {total # of digits}
    Places,                  {# of digits after the '.'}
    Blanks,                  {# of blanks returned by Str}
    FirstDigit,              {pos. of first digit returned by Str}
    Extras,                  {# of extra digits needed for special cases}
    DigitPtr : Byte;         {pointer into temporary ansiString of digits}
    I : Word;
    EndFF : integer;
  label
    EndFound,
    RedoCase,
    Done;
  begin
    {check for empty ansiString}
    if Length(Mask) = 0 then
      goto Done;

    {initialize variables}
    Filler := Blank;
    DotPos := 0;
    Places := 0;
    Digits := 0;
    Dollar := False;
    AddMinus := True;
    StartF := 1;
    EndFF := 1;

    {store the sign of the real and make it positive}
    Negative := (R < 0);
    R := Abs(R);

    {find the starting point for the field}
    while (StartF <= Length(Mask)) and (system.Pos(Mask[StartF], FormChars) = 0) do
      Inc(StartF);
    if StartF > Length(Mask) then
      goto Done;

    {find the end point for the field}
    for EndF := StartF to Length(Mask) do
    begin
      EndFF := EndF;
      case Mask[EndFF] of
        '*' : Filler := Asterisk;
        '@' : Filler := Zero;
        '$' : Dollar := True;
        '-',
        '+' : AddMinus := False;
        '#' : {ignore} ;
        ',' :
          begin
            DotPos := EndFF;
            if CommaForPeriod then
              Mask[EndFF] := '.';
          end;
        '.' :
          begin
            DotPos := EndFF;
            if CommaForPeriod then
              Mask[EndFF] := ',';
          end;
      else
        goto EndFound;
      end;
    end;
    {if we get here at all, the last char was part of the field}
    Inc(EndFF);

EndFound:
    {if we jumped to here instead, it wasn't}
    Dec(EndFF);

    {disallow Dollar if Filler is Zero}
    if Filler = Zero then
      Dollar := False;

    {we need an extra slot if Dollar is True}
    Extras := Ord(Dollar);

    {get total # of digits and # after the decimal point}
    for I := StartF to EndFF do
      case Mask[I] of
        '#', '@',
        '*', '$' :
          begin
            Inc(Digits);
            if (I > DotPos) and (DotPos <> 0) then
              Inc(Places);
          end;
      end;

    {need one more 'digit' if Places > 0}
    Inc(Digits, Ord(Places > 0));

    {also need an extra blank if (1) Negative is true, and (2) Filler is Blank,
     and (3) AddMinus is true}
    if Negative and AddMinus and (Filler = Blank) then
      Inc(Extras)
    else
      AddMinus := False;

    {translate the real to a ansiString}
    Str(R:Digits:Places, S);

    {count number of initial blanks}
    Blanks := 1;
    while S[Blanks] = ' ' do
      Inc(Blanks);
    FirstDigit := Blanks;
    Dec(Blanks);

    {the number won't fit if (a) S is longer than Digits or (b) the number of
     initial blanks is less than Extras}
    WontFit := (Length(S) > Digits) or (Blanks < Extras);

    {if it won't fit, fill decimal slots with '*'}
    if WontFit then begin
      for I := StartF to EndFF do
        case Mask[I] of
          '#', '@', '*', '$' : Mask[I] := '*';
          '+' : Mask[I] := PlusArray[Negative];
          '-' : Mask[I] := MinusArray[Negative];
        end;
      goto Done;
    end;

    {fill initial blanks in S with Filler; insert floating dollar sign}
    if Blanks > 0 then begin
      FillChar(S[1], Blanks, FillArray[Filler]);

      {put floating dollar sign in last blank slot if necessary}
      if Dollar then begin
        S[Blanks] := MoneySign;
//        Dec(Extras);
        Dec(Blanks);
      end;

      {insert a minus sign if necessary}
      if AddMinus then
        S[Blanks] := '-';
    end;

    {put in the digits / signs}
    DigitPtr := Length(S);
    for I := EndFF downto StartF do begin
RedoCase:
      case Mask[I] of
        '#', '@', '*', '$' :
          if DigitPtr <> 0 then begin
            Mask[I] := S[DigitPtr];
            Dec(DigitPtr);
            if (S[DigitPtr] = '.') and (DigitPtr <> 0) then
              Dec(DigitPtr);
          end
          else
            Mask[I] := FillArray[Filler];
        ',', '.' :
          if (I < DotPos) and (DigitPtr < FirstDigit) then begin
            Mask[I] := '#';
            goto RedoCase;
          end;
        '+' : Mask[I] := PlusArray[Negative];
        '-' : Mask[I] := MinusArray[Negative];
      end;
    end;

Done:
    Form := Mask;
  end;

function ValeurRound (Decimales : byte; Valeur : double) : double;
begin
  Result := round(Valeur*Power (10,decimales))/Power (10,decimales);
end;

function ValeurForm (Decimales : byte; Valeur : double) : ansiString;
const
  Precision = 8;

begin
  Result := FloatToStrF(Valeur,fffixed,Precision, Decimales);

(*
  if Decimales <> 0 then
     FCh := CharStr ('#',20-Decimales) + '.' + CharStr ('#',Decimales)
  else
     FCh := CharStr ('#',21);

  Result := Trim (Form (FCh,Valeur));
*)
end;

  function CharStr(Ch : AnsiChar; Len : integer) : ansiString;
    {-Return a ansiString of length len filled with ch}
  begin
    if Len = 0 then
      SetLength (Result,0)
    else
    begin
      SetLength (Result,Len);
      FillChar(Result[1], Len, Ch);
    end;
  end;

procedure MessageErreur (msg : ansiString);
begin
{$ifdef fmx}
//  fmx.Dialogs.MessageDlg(Msg, mtInformation, [mbOk], 0);
{$else}
  vcl.Dialogs.MessageDlg(Msg, mtInformation, [mbOk], 0);
{$endif}
end;

function LongEnChaine2(L : longint; NumDigits : Byte) : ansiString;
  {-Convertit un longint un chaŒne, justifi‚e … droite sur NumDigits}
var
  S : ansiString;

begin
  Str(L:NumDigits,S);
  Result := S;
end; {LongEnChaine2}

(*
function ChnBinEnLongEntier (St : ansiString) : longint;
  {-Retourne un entier long correspondant … la chaine binaire}
var
  I        : byte;
  L        : longint;
  Taille   : byte;
  FinSt    : byte;

function Puissance (Nombre, Exposant : word) : longint;
  {-Eleve nombre à la puissance exposant}
var
  EX : double ;
  NB : double ;
  P  : double;

begin
  Result := 1;
  EX := Exposant;
  NB := Nombre;
  P := Exp (EX * Ln (Abs(NB)));
  Result := trunc (P);
end; {Puissance}

begin
  L := longint (0);


  if Length (St) > 30 then
     St := copy (St,1,30);
  FinSt := Length (St);

  if St [1] = '1' then
     L := 1;

  for I := 1 to FinSt do
  begin
    if St [I] = '1' then
       L := L + Puissance (2, I);
  end;

  Result := L;
end; {ChnBinEnLongEntier}
*)


function LongEntierEnChnBin (Lg : longint) : ansiString;
  {-Renvoie une chaine codant un longint en binaire}
begin
  Result := Copy (BinaryL (Lg),1 ,30);
end; {LongEntierEnChnBin}



(*
procedure SetBitLongEntier (var Lg : longint; Index : byte; Bit : boolean);
var
  st : ansiString;

begin
  if (Index > 30) or (Index < 0)  then
     exit;

  St := LongEntierEnChnBin (Lg);
  if Length (St) < Index then
     SetLength (St,Index);
  if Bit then
     St [Index] := '1'
   else
     St [Index] := '0';

  Lg := ChnBinEnLongEntier (St);
end;

function BitLongEntier (Lg : longint; Index : byte) : boolean;
var
  st : ansiString;

begin
  Result := false;
  if (Index > 30) or (Index < 0)then
     exit;

  St := LongEntierEnChnBin (Lg);
  if Length (St) < Index then
     SetLength (St,Index);

  Result := (St [Index] = '1');
end;
*)

function ChaineOuiNon (B : boolean) : ansiString;
  {-Renvoie une chaine OUI ou NON }
begin
  if B then
     Result := 'OUI'
   else
     Result := 'NON';
end; {ChaineOuiNon}


  function PadCh(S : ansiString; Ch : AnsiChar; Len : Byte) : ansiString;
    {-Return a ansiString right-padded to length len with ch}
  var
    o : ansiString;
    SLen : integer;
  begin
    Slen := Length (S);
    if Length(S) >= Len then
      Result := S
    else
      begin
      Setlength (o,Len);
      Move(S[1], o[1], SLen);
      if SLen < 255 then
        FillChar(o[Succ(SLen)], Len-SLen, Ch);
      result := o;
    end;
  end;

function Pad(S : ansiString; Len : Byte) : ansiString;
  {-Return a ansiString right-padded to length len with blanks}
begin
  Result := PadCh(S, ' ', Len);
end;

  function BinaryL (L : LongInt) : ansiString;
    {-Return binary ansiString for LongInt}
  var
    I : LongInt;
    N : Byte;
    S : ansiString;

  begin
    N := 1;
    S := '';
    Setlength (S,30);
//    for I := 31 downto 0 do
    for I := 0 to 29 do
    begin
      S [N] := Digits [Ord(L and LongInt (1 shl I) <> 0)]; {0 or 1}
      Inc(N);
    end;
    Result := S;
  end;

function DateStringToDate(Picture, S : DateString) : TDatetime;
  {-Convert S, a ansiString of the form indicated by Picture, to a julian date.
    Picture and S must be of equal lengths}
begin
  try
    Result := JvJCLUtils.StrToDateFmt(picture,S)
  finally
  end;
end;

function DateToJulian (aYear : integer; aDate : TDateTime) : integer;
var
  d,d2 : double;

begin
  d := 0;
  if aYear <> 0 then
     d := DateTimeToModifiedJulianDate (EncodeDate (aYear,1,1));
  d2 := DateTimeToModifiedJulianDate (aDate);
  Result := trunc(d2-D)+1;
end;

function DateTimeStringToDate(Picture, S : DateString) : TDatetime;
  {-Convert S, a ansiString of the form indicated by Picture, to a julian date.
    Picture and S must be of equal lengths}
begin
  try
    Result := JvJCLUtils.SafeStrToDateTime(S)
  finally
  end;
end;

function DateToDateString(Picture : DateString; Julian : TDatetime) : DateString;
    {-Convert Julian to a ansiString of the form indicated by Picture}
var
  fs : TFormatSettings;

begin
  GetLocaleFormatSettings(GetThreadLocale,fs);
  fs.ShortDateFormat := Picture;
  Result := DateToStr (Julian,fs);
end;

function TimeToTimeString(Picture : DateString; T : TdateTime) : DateString;
  {-Convert T to a ansiString of the form indicated by Picture}
var
  fs : TFormatSettings;

begin
  GetLocaleFormatSettings(GetThreadLocale,fs);
  fs.ShortTimeFormat := Picture;
  fs.LongTimeFormat := Picture;
  if pos ('-',Picture) <> 0 then
     fs.TimeSeparator := '-';
  Result := TimeToStr (T,fs);
end;

function TodayString(Picture : DateString) : DateString;
  {-Returns today's date as a ansiString of the specified form}
begin
  Result := DateToDateString(Picture, Date);
end;

function CurrentTimeString(Picture : DateString) : DateString;
  {-Returns current time as a ansiString of the specified form}
begin
  Result := TimeToTimeString(Picture, Time);
end;

function DateTimeSecToStr_2 (ADate : TDateTime; aSeparator : string =''): string;
var
  myYear, myMonth, myDay : Word;
  myHour, myMin, mySec, myMilli : Word;

begin
  DecodeDateTime(aDate, myYear, myMonth, myDay,myHour, myMin, mySec, myMilli);
  Result := IntToStr(myYear)+aSeparator+IntToStr(myMonth)+aSeparator+IntToStr(myDay)+aSeparator+IntToStr(myHour)+aSeparator+IntToStr(myMin)+aSeparator+IntToStr(mysec);
end;

function DateToStr_2 (ADate : TDateTime; aSeparator : string =''): string;
var
  myYear, myMonth, myDay : Word;

begin
  DecodeDate(aDate, myYear, myMonth, myDay);
  Result := IntToStr(myYear)+aSeparator+IntToStr(myMonth)+aSeparator+IntToStr(myDay);
end;


  procedure ExtractFromPicture(var Picture, S : DateString;
                               Ch : AnsiChar; var I : Integer;
                               ErrorCode, Def : Integer);
    {-Extract the value of the subfield specified by Ch from S and return in I}
  var
    Tmp : DateString;
//    TLen : Byte absolute Tmp;
//    PLen : Byte absolute Picture;
    TLen : integer;
    PLen : integer;
    J, K : Integer;
    Code : integer;
  begin
    PLen := Length (Picture);
    {find the start of the subfield}
    I := Def;
    J := system.Pos(Ch, Picture);
    Ch := Upcase(Ch);
    K := system.Pos(Ch, Picture);
    if (J = 0) or ((K > 0) and (K < J)) then
      J := K;
    if (J = 0) or (Length(S) <> Length(Picture)) then
      Exit;

    {extract the substring}
    TLen := 0;
    Tmp := '';
    while (Upcase(Picture[J]) = Ch) and (J <= PLen) do begin
      if S[J] <> ' ' then
      begin
        inc (TLen);
        SetLength (Tmp,TLen);
        Tmp[TLen] := S[J];
      end;
      Inc(J);
    end;

    {convert to a value}
    Val(Tmp, I, Code);
    if Code <> 0 then
      I := ErrorCode;
  end;

  procedure SubstChar(var Picture : DateString; OldCh, NewCh : AnsiChar);
    {-Replace all instances of OldCh in Picture with NewCh}
  var
    I : Byte;
    UpCh : AnsiChar;
  begin
    UpCh := Upcase(OldCh);
    if (system.Pos(OldCh, Picture) <> 0) or (system.Pos(UpCh, Picture) <> 0) then
      for I := 1 to Length(Picture) do
        if Upcase(Picture[I]) = UpCh then
          Picture[I] := NewCh;
  end;
  procedure MergeIntoPicture(var Picture : DateString; Ch : AnsiChar; I : Integer);
    {-Merge I into location in Picture indicated by format character Ch}
  var
    Tmp : DateString;
    PLen : integer;
    J : Integer;
    CPJ, CTI : AnsiChar;
  begin
    PLen := Length (Picture);
    {find the start of the subfield}
    J := system.Pos(Ch, Picture);
    Ch := Upcase(Ch);
    if J = 0 then begin
      J := system.Pos(Ch, Picture);
      if J = 0 then
        Exit;
    end;

    {find the end of the subfield}
    while (J < PLen) and (Upcase(Picture[J+1]) = Ch) do
      Inc(J);

    {convert I to a ansiString}
    Str(I:DateLen, Tmp);
                                       
    {now merge}
    I := DateLen;
    CPJ := Picture[J];
    while (Upcase(CPJ) = Ch) and (J > 0) and (I > 0) do begin
      CTI := Tmp[I];
      {change spaces to 0's if desired}
      if (CPJ >= 'a') and (CTI = ' ') then
        CTI := '0';
      Picture[J] := CTI;
      Dec(J);
      Dec(I);
      CPJ := Picture[J];
    end;
  end;

function DMYtoDateString(Picture : DateString; Day, Month, Year : Integer) : DateString;
  {-Merge the month, day, and year into the picture}
begin
  if Word(Year) < 100 then
     begin {!!.08}
       Inc(Year, 1900);             {!!.08}
       if Year < Threshold2000 then
          Inc(Year, 100);
     end;

  MergeIntoPicture(Picture, MonthOnly, Month);
  MergeIntoPicture(Picture, DayOnly, Day);
  MergeIntoPicture(Picture, YearOnly, Year);

  {map slashes}
  SubstChar(Picture, DateSlash, SlashChar);

  Result := Picture;
end;

function DateVide : TDatetime;
begin
 try
   Result := EncodeDate (1901,01,01);
//   StrToDate('01/01/1901');
 except
   Result := 0;
 end;
end;

function ChangeYear (aDate : string; aYear : TDateTime) : TDate; overload;
var
  y,m,d : word;
  da : TDate;

begin
  try
    da := StrToDate (aDate);
    decodeDate (aYear,y,m,d);
    Result := changeYear (da,y);
  except
    Result := changeYear (1,y);
  end;
end;

function ChangeYear (aDate : TDate; aYear : TDateTime) : TDate; overload;
var
  y,m,d : word;

begin
  decodeDate (aYear,y,m,d);
  Result := changeYear (adate,y);
end;


function ChangeYear (aDate : TDate; aYear : word) : TDate; overload;
var
  y,m,d : word;

begin
  decodeDate (aDate,y,m,d);
  y := aYear;
  Result := EncodeDate(y,m,d);
end;

function ChangeYear (aDate : TDate; aYear : string) : TDate; overload;
begin
  Result := ChangeYear (aDate,strToInt(aYear));
end;

function YearToString (ADate : Tdatetime) : ansiString;
begin
  Result := FormatDateTime('yyyy',ADate);
end;

function YearToDate (Ayear : AnsiString) : TDate;
begin
  try
    if aYear = '' then
       begin
         Result := 0;
         exit;
       end;

    if (pos ('/',Ayear)<> 0) or (pos ('-',Ayear)<>0) then
       Result := strToDate2(aYear)
     else
       Result := YearToDate (StrToInt(aYear));
  except
    Result := 0;
  end;
end;

function YearToDate (Ayear : integer) : TDate;
begin
  Result := EncodeDate (aYear,01,01)
end;

function StrToDate2 (value : ansistring) : TDate;
var
  fs : TFormatSettings;
  w : TDate;

begin
 try
   if (Value = '01/01/1600') or (Value = '')
      or (Value = '00/00/0000')
      or (Value = '01/01/3000') then
      Value := '01/01/1901';

    fs := TFormatSettings.Create;
//   Result := StrTodate (Value);
     if pos ('-',value)<>0 then
        begin
          fs.DateSeparator := '-';
          fs.ShortDateFormat := 'yyyy-mm-dd';
        end
      else
        begin
          fs.DateSeparator := '/';
          if length(value) = 10 then
            fs.ShortDateFormat := 'dd/mm/yyyy'
          else
            fs.ShortDateFormat := 'dd/mm/yy';
          Result := StrToDate(value,fs);
        end;
 except
   try
     fs.DateSeparator := '-';
     fs.ShortDateFormat := 'yyyy-mm-dd';
     Result := StrToDate(value,fs);
   except
     Result := Date;
   end;
 end;
end;
function MonthToInteger (ADate : TDatetime) : integer;
var
 y,m,d :word;

begin
  try
    decodeDate(aDate,y,m,d);
    Result := m;
  except
    Result := 0;
  end;
end;

function MonthToString (ADate : TDatetime) : AnsiString;
begin
  try
    Result := FormatDateTime( 'mmmm', Now);
  except
    Result := '';
  end;
end;

function MonthToString2 (ADate : TDatetime) : AnsiString;
begin
  try
    Result := ReplaceAccentStr (FormatDateTime( 'mmmm', Now));
  except
    Result := '';
  end;
end;

function Year (ADate : Tdatetime) : word;
begin
  Result := StrToInt (YearToString (ADate));
end;

function Today : TDatetime;
begin
 Result := Now;// Date;
end;

  function LeftPadCh(S : ansiString; Ch : AnsiChar; Len : Byte) : ansiString;
    {-Return a ansiString left-padded to length len with ch}
  var
    o : ansiString;
    SLen : integer;
  begin
    SLen := Length (S);
    if Length(S) >= Len then
      LeftPadCh := S
    else if SLen < 255 then
    begin
      SetLength (o,Len);
      Move(S[1], o[Succ(Word(Len))-SLen], SLen);
      FillChar(o[1], Len-SLen, Ch);
      Result := o;
    end;
  end;

function Long2Str(L : longint) : ansiString;
  {-Convert a long/word/integer/byte/shortint to a ansiString}
var
  S : ansiString;

begin
  try
    Str (L, S);
  except
    S := '';
  end;
  Result := S;
end;

function TMultiSelRec.GetSelection (index : integer) : integer;
begin
  Result := fselections[index];
end;

procedure TMultiSelRec.SetSelection (index : integer; value : integer);
begin
  FSelections[index] := value;
end;

function AllocMultiSel(Size: Integer): TMultiSelRec;
var
  P: TMultiSelRec;
begin
  Result := nil;
//  if Size <> 0 then
  begin
    p := TMultiselRec.Create;
    if P <> nil then
    begin
      P.Count := Size;
      Result := P;
    end;
  end;
end;

procedure FreeMultiSel(var P: TMultiSelRec);
begin
  if P <> nil then
     p.Free;
  P := nil;
end;

function GetMultiSelRec (List : TCustomListBox) : TMultiselRec;
var
  i : integer;
  j : integer;
  k : integer;
{$ifdef fmx}
  it : integer;
{$endif}

begin
  Result := nil;
  if List = nil then exit;
{$ifdef fmx}
  for it := 0 to List.Count-1 do
    if List.ListItems[it].IsSelected then
       Inc(k);
{$else}
  k := List.SelCount;
{$endif}
  Result := AllocMultiSel (k);
  j := 0;
  for i := 0 to List.Items.Count -1 do
  begin
{$ifdef fmx}
    if List.ListItems[i].IsSelected then
{$else}
    if List.Selected [i] then
{$endif}
       begin
         Result[j] := i;
         inc (j);
       end;
  end;
end;

function TMultiSelRec.IsInMultiSelRec (index: Integer) : boolean;
var
  ISEL : integer;

begin
  Result := false;
  if self=nil then exit;
  for ISEL := 1 to Count do
    if Self [ISEL-1] = index then
       begin
         Result := true;
         Break;
       end;
end;

procedure TMultiSelRec.CopyMultiSelRecTo (var Destination : TMultiSelRec);
var
  ISEL : integer;

begin
  if Destination <> nil then
     FreeMultiSel (Destination);
  Destination := nil;
if self=nil then exit;
//  if Source <> nil then
     begin
       Destination := AllocMultiSel (Count);

       for ISEL := 1 to Count do
         Destination.Selections [ISEL-1] := Selections [ISEL-1];
     end;
end;


function incStr (const value,str : ansiString; Sep : ansiString = ';') : ansiString;
begin
  if value = '' then
     Result := str
   else
     Result := value+sep+str;
end;



{$IFDEF Ver120}
function Str2Int64 (const S: ansiString): Int64;
var
  S2: ansiString;
begin
  try
    S2 := StripThousandSep (S);
    Result := StrToInt64 (S2);
  except
    Result := 0;
  end;
end;
{$ENDIF}

function Str2LInt (const S: ansiString): LongInt;
var
  S2: ansiString;
{$IFDEF Ver120}
  L: Int64;
{$ENDIF}
begin
  S2 := StripThousandSep (S);
{$IFNDEF Ver120}
  try
    Result := StrToInt (S2);
  except
    Result := 0;
  end;
{$ELSE}
  try
    L := StrToInt64 (S2);
    if L > High (LongInt) then
       Result := High (LongInt)
     else
    if L < Low (LongInt) then
       Result := Low (LongInt)
     else
       Result := L;
  except
    Result := 0;
  end;
{$ENDIF}
end;

{$IFDEF VER120}
function Str2LWord (const S: ansiString): LongWord;
var
	S2: ansiString;
	L: Int64;
begin
	try
		S2 := StripThousandSep (S);
		L := StrToInt64 (S2);
		if L > High (LongWord) then
			Result := High (LongWord)
		else if L < Low (LongWord) then
			Result := Low (LongWord)
		else
			Result := L;
	except
		Result := 0;
	end;
end;
{$ENDIF}

function Str2Byte (const S: ansiString): Byte;
var
   L: LongInt;

begin
  L := Str2LInt (S);
  if L > High (Byte) then
     Result := High (Byte)
   else
  if L < Low (Byte) then
     Result := Low (Byte)
   else
     Result := L;
end;

function Str2SInt (const S: ansiString): ShortInt;
var
  L: LongInt;

begin
  L := Str2LInt (S);
  if L > High (ShortInt) then
     Result := High (ShortInt)
   else
     if L < Low (ShortInt) then
        Result := Low (ShortInt)
   else
     Result := L;
end;

function Str2Int (const S: ansiString): Integer;
begin
  Result := 0;
  if s = '' then exit;
  Result := Str2LInt (S);
end;

function Str2SmallInt (const S: ansiString): SmallInt;
var
	L: LongInt;
begin
	L := Str2LInt (S);
	if L > High (SmallInt) then
		Result := High (SmallInt)
	else if L < Low (SmallInt) then
		Result := Low (SmallInt)
	else
		Result := L;
end;

function Str2Word (const S: ansiString): Word;
var
  L: LongInt;
begin
  L := Str2LInt (S);
  if L > High (Word) then
     Result := High (Word)
    else
  if L < Low (Word) then
     Result := Low (Word)
    else
     Result := L;
end;

function LInt2EStr (const L: LongInt): ansiString;
begin
  try
    Result := IntToStr (L);
  except
    Result := '';
  end;
end;

function LInt2ZBEStr (const L: LongInt): ansiString;
begin
  if L = 0 then
     Result := ''
   else
     try
       Result := IntToStr (L);
     except
       Result := '';
     end;
end;

function Ext2EStr (const E: Extended; const Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (E, ffFixed, 18, Decimals)
  except
    Result := '';
  end;
end;

(*

function Ext2EStr2 (const E: Extended; const Decimals: Byte): ansiString;
begin
  Result := Ext2EStr (E, Decimals);
  Result := StripTChStr (Result, '0');
  if Length (Result) > 0 then
     if Result [Length (Result)] = DecimalSeparator then
     	Result := LeftStr (Result, Length (Result) - 1);
end;
*)

function Ext2CEStr (const E: Extended; const Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (E, ffNumber, 18, Decimals)
  except
    Result := '';
  end;
end;

function Double2EStr (const D: Double; const Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (D, ffFixed, 15, Decimals)
  except
    Result := '';
  end;
end;

function Single2EStr (const S: Single; const Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (S, ffFixed, 7, Decimals)
  except
    Result := '';
  end;
end;

function Comp2EStr (const C: Comp): ansiString;
begin
  try
    Result := FloatToStrF (C, ffFixed, 18, 0)
  except
    Result := '';
  end;
end;

function Str2Ext (const S: ansiString): Extended;
var
  S2: ansiString;
begin
  try
    S2 := StripThousandSep (S);
    Result := StrToFloat (S2);
  except
    Result := 0;
  end;
end;

function LInt2Str (const L: LongInt; const Len: Byte): ansiString;
begin
  try
    Result := IntToStr (L);
  except
    Result := '';
  end;
  Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function Byte2Str (const L: LongInt; const Len: Byte): ansiString;
begin
	try
		Result := IntToStr (L);
	except
		Result := '';
	end;
	Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function LInt2ZBStr (const L: LongInt; const Len: Byte): ansiString;
begin
	Result := LInt2ZBEStr (L);
	Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function LInt2ZStr (const L: LongInt; const Len: Byte): ansiString;
begin
	Result := LInt2EStr (L);
	Result := PadChLeftStr (LeftStr (Result, Len), '0', Len);
end;

function LInt2CStr (const L : LongInt; const Len : Byte): ansiString;
begin
	Result := LInt2CEStr (L);
	Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function LInt2CEStr (const L : LongInt): ansiString;
var
	LS, L2, I : Integer;
	Temp : ansiString;
begin
	Result := LInt2EStr (L);
	LS := Length (Result);
	L2 := (LS - 1) div 3;
	Temp := '';
	for I := 1 to L2 do
		Temp :=  formatsettings.ThousandSeparator + Copy (Result, LS - 3 * I + 1, 3) + Temp;
	Result := Copy (Result, 1, (LS - 1) mod 3 + 1) + Temp;
end;

function Comp2CStr (const C : Comp; const Len : Byte): ansiString;
begin
	Result := Comp2CEStr (C);
	Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function Comp2CEStr (const C : Comp): ansiString;
var
	LS, L, I : Integer;
	Temp : ansiString;
begin
	Result := Comp2EStr (C);
	LS := Length (Result);
	L := (LS - 1) div 3;
	Temp := '';
	for I := 1 to L do
		Temp :=  formatsettings.ThousandSeparator + Copy (Result, LS - 3 * I + 1, 3) + Temp;
	Result := Copy (Result, 1, (LS - 1) mod 3 + 1) + Temp;
end;

function Ext2Str (const E: Extended; const Len, Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (E, ffFixed, 18, Decimals)
  except
    Result := '';
  end;
  Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function Double2Str (const D: Double; const Len, Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (D, ffFixed, 15, Decimals)
  except
    Result := '';
  end;
  Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function _Double2Str (const v : double; const DecSep : char = '.') : string;
begin
  Result := FloatToStr(v);
  Result := Result.Replace (',',DecSep);
end;

function Single2Str (const S: Single; const Len, Decimals: Byte): ansiString;
begin
  try
    Result := FloatToStrF (S, ffFixed, 7, Decimals)
  except
    Result := '';
  end;
  Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function Comp2Str (const C: Comp; const Len: Byte): ansiString;
begin
  try
    Result := FloatToStrF (C, ffFixed, 18, 0)
  except
    Result := '';
  end;
  Result := PadChLeftStr (LeftStr (Result, Len), NumPadCh, Len);
end;

function LeftStr (const S : ansiString; const N : Integer): ansiString;
begin
  Result := StrUtils.LeftStr(s,n);
//  Result := Copy (S, 1, N);
end;

function LeftAlignStr (const S : ansiString; const N : Integer): ansiString;
begin
  Result := PadRightStr (Copy (S, 1, N), N);
end;

function RightAlignStr (const S : ansiString; const N : Integer): ansiString;
begin
  Result := PadLeftStr (Copy (S, 1, N), N);
end;

function RightStr (const S : ansiString; const N : Integer): ansiString;
var
  M: Integer;
begin
  M := Length (S) - N + 1;
  if M < 1 then
     M := 1;
  Result := Copy (S, M, N);
end;

function LeftTillStr (const S : ansiString; const Ch : AnsiChar): ansiString;
var
  M: Integer;
begin
  M := system.Pos (Ch, S);
  if M < 2 then
     Result := ''
   else
     Result := Copy (S, 1, M - 1);
end;

function RightAfterStr (const S : ansiString; const N : Integer): ansiString;
begin
  Result := Copy (S, N + 1, Length (S) - N );
end;

function RightAfterChStr (const S : ansiString; const Ch : AnsiChar): ansiString;
var
  M: Integer;
begin
  M := system.Pos (Ch, S);
  if M = 0 then
     Result := ''
   else
     Result := system.Copy (S, M + 1, Length (S) - M);
end;

function StripChStr (const S : ansiString; const Ch: AnsiChar): ansiString;
begin
  Result := StripTChStr (StripLChStr (S, Ch), Ch);
end;

function StripTChStr (const S : ansiString; const Ch: AnsiChar): ansiString;
var
  Len: Integer;
begin
  Len := Length (S);
  while (Len > 0) and (S [Len] = Ch) do
    Dec (Len);
  if Len = 0 then
     Result := ''
   else
     Result := Copy (S, 1, Len);
end;

function StripLChStr (const S : ansiString; const Ch: AnsiChar): ansiString;
var
  I, Len: Integer;
begin
  Len := Length (S);
  I := 1;
  while (I <= Len) and (S [I] = Ch) do
    Inc (I);
  if (I > Len) then
     Result := ''
   else
     Result := Copy (S, I, Len - I + 1);
end;

function ReplaceChStr (const S : ansiString; const OldCh, NewCh : AnsiChar): ansiString;
var
  I: Integer;
begin
  Result := S;
  if OldCh = NewCh then
     Exit;
  for I := 1 to Length (S) do
    if S [I] = OldCh then
       Result [I] := NewCh;
end;

function HtmlEncode (const s : ansiString) : ansiString;
var
  s2 : ansiString;

begin
  Result := s;
  s2 := ReplaceStrStr(S,'"','%22');
  s2 := ReplaceStrStr(S2,' ','%20');
  Result := s2;
end;

function HtmlDecode (const s : ansiString) : ansiString;
var
  s2 : ansiString;

begin
  Result := s;
  s2 := ReplaceStrStr(S,'%22','"');
  s2 := ReplaceStrStr(S2,'%20',' ');
  Result := s2;
end;

function SmartPos(const SearchStr,SourceStr : Ansistring;
                  const CaseSensitive : Boolean = TRUE;
                  const StartPos : Integer = 1;
                  const ForwardSearch : Boolean = TRUE) : Integer;
begin
  if not caseSensitive then
     Result := posex( AnsiUpperCase(searchstr),AnsiUpperCase(sourcestr),startpos)
   else
     Result := posex(searchstr,sourcestr,startpos);
end;

function ReplaceEspaceStr (const S : Ansistring; aSpace: ansistring='_'): Ansistring;
begin
  Result := _replaceChStr(S,' ',aSpace);
end;

function ReplaceAccentStr (const S : ansiString): ansiString;
begin
  Result := _replaceChStr(S,'éèêËÊàâûüùäïîÏÎÛÜôÔÖÂ°®€ç','eeeEEaauuuaiiIIUUoOOACREc');
(*
  Result := ReplaceStrStr (S,'é','e');
  Result := ReplaceStrStr (Result,'è','e');
  Result := ReplaceStrStr (Result,'ê','e');
  Result := ReplaceStrStr (Result,'à','a');
  Result := ReplaceStrStr (Result,'â','a');
  Result := ReplaceStrStr (Result,'û ','u');
  Result := ReplaceStrStr (Result,'ü ','u');
  Result := ReplaceStrStr (Result,'ä ','a');
*)
end;

function _ReplaceChStr (const S : ansiString; const OldChs, NewChs : ansiString): ansiString;
type
  CharSet = set of Char;
var
  j,I: Integer;
  CharSetOld : charset;

begin
  Result := S;
  if OldChs = NewChs then
     Exit;

  CharsetOld := [];
  for i := 1 to length (oldChs) do
    jclAnsiStrings.StrReplace(Result,oldChs[i],NewChs[i],[rfReplaceAll, rfIgnoreCase]);

(*
   Include(CharsetOld,oldCh[i]);


  i := 0;
  while S[i] <> #0 do
  begin
    if s[i] in CharSetOld then
       begin
         j := 1;
         for j := 1 to length(oldCh) do
         begin
           if oldCh[j] = S[i] then
              Break;
         end;
         S[i] := NewCh[j];
       end
     else
    if s[i] = ' ' then
       begin
       end;
    inc (i);
  end;
  Result := S;
*)
  Result := Trim (Result);
end;

function ReplaceStrStr (const S : ansiString; const OldCh, NewCh : ansiString): ansiString;
var
  St: ansiString;

begin
  St := s;
  jclAnsiStrings.StrReplace(st,oldCh,NewCh,[rfReplaceAll, rfIgnoreCase]);
  Result := st;
end;

function FillStr (const Ch : AnsiChar; const N : Integer): ansiString;
begin
  Result := JclAnsiStrings.StrRepeatChar(Ch,n);
end;

function BlankStr (const N : Integer): ansiString;
begin
  Result := FillStr (' ', N);
end;

function DashStr (const N : Integer): ansiString;
begin
  Result := FillStr ('-', N);
end;

function DDashStr (const N : Integer): ansiString;
begin
  Result := FillStr ('=', N);
end;

function LineStr (const N : Integer): ansiString;
begin
  Result := FillStr (#196, N);
end;

function DLineStr (const N : Integer): ansiString;
begin
  Result := FillStr (#205, N);
end;

function StarStr (const N : Integer): ansiString;
begin
  Result := FillStr ('*', N);
end;

function HashStr (const N : Integer): ansiString;
begin
  Result := FillStr ('#', N);
end;

function PadRightStr (const S : ansiString; const Len : Integer): ansiString;
var
	N: Integer;
begin
	N := Length (S);
	if N < Len then
		Result := S + BlankStr (Len - N)
	else
		Result := S;
end;

function PadLeftStr (const S : ansiString; const Len : Integer): ansiString;
var
	N: Integer;
begin
	N := Length (S);
	if N < Len then
		Result := BlankStr (Len - N) + S
	else
		Result := S;
end;

function CentreStr (const S : ansiString; const Len : Integer): ansiString;
var
	N, M: Integer;
begin
	N := Length (S);
	if N < Len then
	begin
		M := Len - N;
		if Odd (M) then
			Result := BlankStr (M div 2) + S
				+ BlankStr (M div 2 + 1)
		else
			Result := BlankStr (M div 2) + S
				+ BlankStr (M div 2);
	end
	else
		Result := S;
end;

function PadChRightStr (const S : ansiString; const Ch : AnsiChar;const Len : Integer): ansiString;
var
	N: Integer;
begin
  N := Length (S);
  if N < Len then
     Result := S + FillStr (Ch, Len - N)
   else
     Result := S;
end;

function PadChLeftStr (const S : ansiString; const Ch : AnsiChar; const Len : Integer): ansiString;
var
	N: Integer;
begin
  N := Length (S);
  if N < Len then
     Result := FillStr (Ch, Len - N) + S
   else
     Result := S;
end;

function CentreChStr (const S : ansiString; const Ch : AnsiChar; const Len : Integer): ansiString;
var
	N, M: Integer;
begin
	N := Length (S);
	if N < Len then
	begin
		M := Len - N;
		if Odd (M) then
			Result := FillStr (Ch, M div 2) + S
				+ FillStr (Ch, M div 2 + 1)
		else
			Result := FillStr (Ch, M div 2) + S
				+ FillStr (Ch, M div 2);
	end
	else
		Result := S;
end;

function Boolean2TF (const B : Boolean): AnsiChar;
begin
	if B then
		Result := 'T'
	else
		Result := 'F';
end;

function Boolean2YN (const B : Boolean): AnsiChar;
begin
	if B then
		Result := 'Y'
	else
		Result := 'N';
end;

function Boolean2Char (const B : Boolean;	TrueChar, FalseChar: AnsiChar): AnsiChar;
begin
	if B then
		Result := TrueChar
	else
		Result := FalseChar;
end;

function TF2Boolean (const Ch : AnsiChar): Boolean;
begin
	Result := Ch in ['T', 't'];
end;

function YN2Boolean (const Ch : AnsiChar): Boolean;
begin
	Result := Ch in ['Y', 'y'];
end;

{---- Bit Manipulation ----}
procedure ClearAllBits (var Body: TBitList);
begin
  Body:= $0000
end;

procedure SetAllBits (var Body: TBitList);
begin
  Body:= $FFFF
end;

procedure FlipAllBits (var Body: TBitList);
begin
  Body:= Body xor $FFFF
end;

procedure SetBitValue (var Body: TBitList; const I: Byte;const Value : boolean);
begin
  if Value then
     Setbit (body,i)
   else
     Clearbit (body,i);
end;

procedure SetBitValue (var Body: TLongBitList; const I: Byte;const Value : boolean);
begin
  if Value then
     Setbit (body,i)
   else
     Clearbit (body,i);
end;

procedure SetBitValue (var Body: TInt64BitList; const I: Byte;const Value : boolean);
begin
  if Value then
//     Setbit (body,i)
     Body := SetInt64Bit(body,i)
   else
//     Clearbit (body,i);
     Body := ClearInt64Bit(body,i);
end;

procedure ClearBit (var Body: TBitList; const I: Byte);
begin
  if i>15 then exit;
  Body:= Body and (not ($0001 shl I))
end;

procedure SetBit (var Body: TBitList; const I: Byte);
begin
  if i>15 then exit;
  Body:= Body or ($0001 shl I)
end;

procedure FlipBit (var Body: TBitList; const I: Byte);
begin
  if i>15 then exit;
  Body:= Body xor ($0001 shl I)
end;

function wBitIsSet (const Body: TBitList; const I: Byte): Boolean;
begin
  Result := (Body and ($0001 shl I)) <> 0;
end;

function Bits2String (const Body: TBitList): String16;
var
	I: Integer;
begin
	SetLength (Result, 16);
	for I := 0 to 15 do
		if wBitIsSet (Body, I) then
			Result [I + 1] := '1'
		else
			Result [I + 1] := '0';
end;

(*
procedure ReverseBits (var Body: TBitList); assembler;
asm
		push esi
		push ebx

		mov  esi, eax
		mov  bx, Word Ptr [esi]
		sub	ax, ax		// clear ax for out going bit list
		mov	cx, 16		// 16 iterations needed for a word
		sub	dx, dx		// clear dx for additions

	@1:
		shl	ax, 1		// move all of ax right
		shr	bx, 1		// move lsb into CF
		adc	ax, dx		// add in the carry bit
		loop @1

		mov Word Ptr [esi], ax

		pop 	ebx
		pop 	esi
end;

function Str2Bits16 (const S: String16): TBitList; assembler;
asm
		push esi
		push ebx
		mov	esi, eax

		lodsb			// Read Length
		sub	ah, ah
		mov	cx, ax		// & store in CX
		sub	bx, bx		// clear BX for bit list construction
		mov	dl, '0'		// for comparisons

	@1:	lodsb
		shl	bx, 1		// mov bx along
		cmp	al, dl
		je	@2
		add	bx, 1		// otherwise add 1
	@2:	loop @1;
		mov	ax, bx		// result must be in ax

		pop 	ebx
		pop 	esi
end;

function BitsSet (const Body: TBitList): Byte; assembler;
asm
		mov  dx, ax		// Place BitList into BX
		xor	ax, ax		// Clear AX
		mov  cx, 16		// Move 16 into CX
	@2:	shl  dx, 1		// Shift Left
		jnc	@1			// if no carry then no increment
		inc	ax
	@1:	loop @2
end;
*)

function Booleans2BitList (const B: array of Boolean): TBitList;
var
	I: Integer;
begin
	Result := 0;
	for I := 0 to High (B) do
		if B [I] then
			SetBit (Result, 0);
end;



procedure ClearAllBits (var Body: TLongBitList);
begin
  Body:= $00000000
end;

procedure SetAllBits (var Body: TLongBitList);
begin
  Body:= $FFFFFFF
end;

procedure FlipAllBits (var Body: TLongBitList);
begin
  Body:= Body xor $FFFFFFF
end;

procedure ClearBit (var Body: TLongBitList; const I: Byte);
begin
  Body:= Body and (not (longint($0000001) shl I))
end;

function ClearLongBit (Body: TLongBitList; const I: Byte):TLongBitList;
begin
  ClearBit (Body,I);
  Result := Body;
end;

procedure SetBit (var Body: TLongBitList; const I: Byte);
begin
  Body:= Body or (longint($00000001) shl I)
end;

function SetLongBit (Body: TLongBitList; const I: Byte):TLongBitList;
begin
  SetBit (Body,I);
  Result := Body;
end;

procedure FlipBit (var Body: TLongBitList; const I: Byte);
begin
  if i>31 then exit;
  Body:= Body xor (longint($0000001) shl I)
end;

function lBitIsSet (const Body: TLongBitList; const I: Byte): Boolean;
begin
  Result := (Body and (longint($00000001) shl I)) <> 0
end;

function Bits2String (const Body: TLongBitList): String32;
var
   I: Integer;
begin
  ;
  SetLength (Result, 32);
  for I := 0 to 31 do
    if lBitIsSet (Body, I) then
       Result [I + 1] := '1'
     else
       Result [I + 1] := '0';
end;

function BitsSet (const Body: TLongBitList): Byte;
var
  i : integer;

begin
  Result := 0;
  for I := 0 to 31 do
    if lBitIsSet (Body, I) then
       Result := Result +1;
end;

{: Converts a ansiString of '1' and '0' into a BitList. }
function Str2Bits32 (const S: String32): TLongBitList;
var
   I: Integer;
begin
  ClearAllBits (Result);
  for I := 0 to Length (S)-1 do
    if S [I + 1] = '1' then
       setBit (Result, I)
     else
       ClearBit (Result, I);
end;

//Int64
procedure ClearAllBits (var Body: TInt64BitList);
begin
  Body:= int64($0000000000000000);
end;

procedure SetAllBits (var Body: TInt64BitList);
begin
  Body:= -1; //$7FFFFFFFFFFFFFFF;
end;

procedure FlipAllBits (var Body: TInt64BitList);
begin
  Body:= Body xor $7FFFFFFFFFFFFFFF;
end;

procedure ClearBit (var Body: TInt64BitList; const I: Byte);
begin
  Body:= Body and (not (int64(1) shl I));
end;

function ClearLongBit (Body: TInt64BitList; const I: Byte):TInt64BitList;
begin
  ClearBit (Body,I);
  Result := Body;
end;

function ClearInt64Bit (Body: TInt64BitList; const I: Byte):TInt64BitList;
begin
  Body:= Body and (not (int64(1) shl I));
  Result := Body;
end;

procedure SetBit (var Body: TInt64BitList; const I: Byte);
begin
  Body:= Body or (int64(1) shl i)
end;

function SetInt64Bit (Body: TInt64BitList; const I: Byte):TInt64BitList;
begin
  Result := Body or (int64(1) shl i);
end;

function SetLongBit (Body: TInt64BitList; const I: Byte):TInt64BitList;
var
  v : int64;

begin
  v := int64(body);
  SetBit (v,I);
  Result := int64(v);
end;

procedure FlipBit (var Body: TInt64BitList; const I: Byte);
begin
  if i>63 then exit;
//  Body:= Body xor (TInt64BitList ($01) shl I);
  Body:= int64(Body) xor (int64(1) shl I);
end;

procedure FlipInt64Bit (var Body: TInt64BitList; const I: Byte);
begin
  if i>63 then exit;
//  Body:= Body xor (TInt64BitList ($01) shl I);
  Body:= int64(Body) xor (int64(1) shl I);
end;

function iBitIsSet (const Body: TInt64BitList; const I: Byte): Boolean;
begin
  Result := (int64(Body) and (int64(1) shl I)) <> 0;
end;

function Bits2String (const Body: TInt64BitList): String64;
var
   I: Integer;
begin
  SetLength (Result, 64);
  for I := 0 to 63 do
    if iBitIsSet (Body, I) then
       Result [I + 1] := '1'
     else
       Result [I + 1] := '0';
end;

function BitsSet (const Body: TInt64BitList): Byte;
var
  i : integer;

begin
  Result := 0;
  for I := 0 to 64 do
    if iBitIsSet (Body, I) then
       Result := Result +1;
end;

{: Converts a ansiString of '1' and '0' into a BitList. }
function Str2Bits64 (const S: String64): TInt64BitList;
var
   I: Integer;
begin
  ClearAllBits (Result);
  for I := 0 to Length (S)-1 do
    if S [I + 1] = '1' then
       setBit (Result, I)
     else
       ClearBit (Result, I);
end;

function StripChar (const S: ansiString; Ch: TArray<AnsiChar>): ansiString;
var
  c : ansichar;

begin
  Result := s;
  for c in ch do
  begin
    Result := StripChar(result,c);
  end;
end;

function StripChar (const S: ansiString; Ch: AnsiChar): ansiString;
var
	P: Integer;
begin
	Result := S;
	repeat
		P := system.Pos (Ch, Result);
		if P > 0 then
			Result := LeftStr (Result, P - 1) + Copy (Result, P + 1,
				Length (Result) - P);
	until P = 0;
end;

function StripThousandSep (const S: ansiString): ansiString;
begin
	Result := StripChar (s,AnsiChar(formatsettings.ThousandSeparator));
end;

function Int2Placing (I: Integer): String2;
begin
  case I mod 10 of
    1: Result := 'st';
    2: Result := 'nd';
    3: Result := 'rd';
   else
    Result := 'th';
  end;
  case I mod 100 of
    11, 12, 13: Result := 'th';
  end;
end;

{ Convert routines }

function ConvertAnsiToOem(const S : ansiString) : String;
{ ConvertAnsiToOem translates a ansiString into the OEM-defined
  character set }
{$IFNDEF WIN32}
var
  Source, Dest : array[0..255] of AnsiChar;
{$ENDIF}
begin
{$IFDEF WIN32}
  SetLength(Result, Length(S));
  if Length(Result) > 0 then
{$ifdef ver185}
    AnsiToOem(PChar(S), PChar(Result));
{$ELSE}
    AnsiToOem(PAnsiChar(S), PAnsiChar(Result));
{$endif}
{$ELSE}
  if Length(Result) > 0 then
  begin
    AnsiToOem(StrPCopy(Source, S), Dest);
    Result := StrPas(Dest);
  end;
{$ENDIF}
end; { ConvertAnsiToOem }

function ConvertOemToAnsi(const S : String) : ansiString;
{ ConvertOemToAnsi translates a ansiString from the OEM-defined
  character set into either an ANSI or a wide-character ansiString }
{$IFNDEF WIN32}
var
  Source, Dest : array[0..255] of AnsiChar;
{$ENDIF}
begin
{$IFDEF WIN32}
  SetLength(Result, Length(S));
  if Length(Result) > 0 then
{$ifdef ver185}
    OemToAnsi(PChar(S), PChar(Result));
{$ELSE}
    OemToAnsi(PAnsiChar(S), PAnsiChar(Result));
{$endif}
{$ELSE}
  if Length(Result) > 0 then
  begin
    OemToAnsi(StrPCopy(Source, S), Dest);
    Result := StrPas(Dest);
  end;
{$ENDIF}
end; { ConvertOemToAnsi }

function _IIF(expr: Boolean; caseTrue, caseFalse: variant): variant;
begin
  if expr then Result := caseTrue
  else Result := caseFalse;
end;

function _LBitIsSet (Annee : word; const Body: TLongBitList; const I: Byte): Boolean;
begin
  Result := lBitIsSet (Body,I)
end;

function _LongEntierEnMultiSelRec (Annee : word; Lg : int64) : TMultiSelRec;
  {-Renvoie une sélection codant un longint en binaire}
var
  NbSel : byte;
  Sel   : TMultiSelrec;
  ILIG  : byte;

begin
  Sel := nil;

  NbSel := BitsSet (lg);

  if NbSel <> 0 then
     begin
       Sel := AllocMultiSel (NbSel);
       NbSel := 0;
       for ILIG := 0 to 63 do
         if _LBitIsSet (Annee,lg,ilig) then
            begin
              Sel [NbSel] := ILIG;
              inc (NbSel);
            end;
     end;

  Result := Sel;
end;
function LongEntierEnMultiSelRec (Lg : int64) : TMultiSelRec;
  {-Renvoie une sélection codant un longint en binaire}
var
  NbSel : byte;
  Sel   : TMultiSelrec;
  ILIG  : byte;

begin
  Sel := nil;

  NbSel := BitsSet (lg);

  if NbSel <> 0 then
     begin
       Sel := AllocMultiSel (NbSel);
       NbSel := 0;
       for ILIG := 0 to 63 do
         if iBitIsSet (lg,ilig) then
            begin
              Sel [NbSel] := ILIG;
              inc (NbSel);
            end;
     end;

  Result := Sel;
end;

function MultiSelRecEnLongEntier (Sel : TMultiSelRec) : int64;
  {-Retourne un entier long correspondant à la sélection}
var
  Lg    : longint;
  ILIG  : byte;

begin
  Lg := 0;
  if Sel <> nil then
     for ILIG := 0 to Sel.Count-1 do
     begin
       setBit (lG,Sel [ILIG]);
     end;

  Result := Lg;
end;

  function DaysInMonth(Month, Year : Integer) : Integer;
    {-Return the number of days in the specified month of a given year}
  begin
    if Word(Year) < 100 then begin
      Inc(Year, 1900);
      if Year < Threshold2000 then
        Inc(Year, 100);
    end;
    case Month of
      1, 3, 5, 7, 8, 10, 12 :
        DaysInMonth := 31;
      4, 6, 9, 11 :
        DaysInMonth := 30;
      2 :
        DaysInMonth := 28+Ord(IsLeapYear(Year));
    else
      DaysInMonth := 0;
    end;
  end;


  function ValidDate(Day, Month, Year : Integer) : Boolean;
    {-Verify that day, month, year is a valid date}
  begin
    if Word(Year) < 100 then begin
      Inc(Year, 1900);
      if Year < Threshold2000 then
        Inc(Year, 100);
    end;

    if (Day < 1) or (Year < MinYear) or (Year > MaxYear) then
      ValidDate := False
    else case Month of
      1..12 :
        ValidDate := Day <= DaysInMonth(Month, Year);
    else
      ValidDate := False;
    end
  end;

function DMYtoDate(Day, Month, Year : Integer) : TDatetime;
  {-Convert from day, month, year to a julian date}
begin
  if Word(Year) < 100 then
     begin
       Inc(Year, 1900);
       if Year < Threshold2000 then
          Inc(Year, 100);
     end;

  if not ValidDate(Day, Month, Year) then
     DMYtoDate := BadDate
   else
   if (Year = MinYear) and (Month < 3) then
      if Month = 1 then
        DMYtoDate := Pred(Day)
      else
        DMYtoDate := Day+30
    else begin
      if Month > 2 then
        Dec(Month, 3)
      else begin
        Inc(Month, 9);
        Dec(Year);
      end;
      Dec(Year, MinYear);
      DMYtoDate :=
          ((LongInt(Year div 100)*146097) div 4)+
          ((LongInt(Year mod 100)*1461) div 4)+
          (((153*Month)+2) div 5)+Day+First2Months;
    end;
end;

function DateStringToDMY(Picture, S : DateString; var D, M, Y : Integer) : Boolean;
  {-Extract day, month, and year from S, returning true if ansiString is valid}
begin
  ExtractFromPicture(Picture, S, 'M', M, -1, DefaultMonth); {!!.09}
  ExtractFromPicture(Picture, S, DayOnly,   D, -1, 1);            {!!.09}
  ExtractFromPicture(Picture, S, YearOnly,  Y, -1, DefaultYear);  {!!.09}
  Result := ValidDate(D, M, Y);
end;


  procedure DateToDMY(Julian : TDatetime; var Day, Month, Year : Integer);
    {-Convert from a julian date to month, day, year}
  var
    I, J : LongInt;
  begin
    if Julian = BadDate then begin
      Day := 0;
      Month := 0;
      Year := 0;
    end
    else if Julian <= First2Months then begin
      Year := MinYear;
      if Julian <= 30 then begin
        Month := 1;
        Day := trunc(Julian-1);
      end
      else begin
        Month := 2;
        Day := trunc (Julian-30);
      end;
    end
    else begin
      I := (4*LongInt(trunc (Julian)-First2Months))-1;
      J := (4*((I mod 146097) div 4))+3;
      Year := (100*(I div 146097))+(J div 1461);
      I := (5*(((J mod 1461)+4) div 4))-3;
      Month := I div 153;
      Day := ((I mod 153)+5) div 5;
      if Month < 10 then
        Inc(Month, 3)
      else begin
        Dec(Month, 9);
        Inc(Year);
      end;
      Inc(Year, MinYear);
    end;
  end;

procedure TimeDiff(Time1, Time2 : TDateTime; var Hours, Minutes, Seconds,MilliSeconds : word);
  {-Return the difference in hours,minutes,seconds between two times}
var
  T : TDateTime;
  t1,t2 : TDateTime;
  
begin
  T1 := Time1-trunc(Time1);
  T2 := Time2-trunc(Time2);
  if T1 > T2 then
     T := T1-T2
  else
     T := T2-T1;

 DecodeTime(T, Hours, Minutes, Seconds,milliseconds);
end;

function IncStrDate(Date : ansiString; Days  : integer; Months : integer = 0;  Years : Integer =0 ) : ansiString;
begin
  Result := DateToStr(IncDate (StrToDate(Date),Days,Months,Years));
end;

function IncDate(Julian : TDatetime;  Days  : integer; Months : integer = 0;  Years : Integer =0 ) : TDatetime;
  {-Add (or subtract) the number of months, days, and years to a date.
    Months and years are added before days. No overflow/underflow
    checks are made}
var
  Day, Month, Year : word;

begin
  Julian := incMonth (julian,Months);
  DecodeDate(Julian, Year, Month, Day);
  Inc(Year, Years);

  Julian := EncodeDate(Year, Month, Day);
  if Julian <> BadDate then
     begin
       Julian := Julian+ Days;
     end;
  Result := Julian;
end;

function ChnEnWord (S : ansiString; var I : word) : Boolean;
  {-Convert a ansiString to a word, returning true if successful}
var
  code : integer;
  LongRech : integer;

begin
  LongRech := Length (S);
  while S [LongRech] = ' ' do
    Dec(LongRech);
  Val(S, I, code);
  if code <> 0 then
     begin
       I := code;
       Result := False;
     end
   else
     Result := True;
end; {ChnEnWord}

function ChnEnInteger (S : ansiString; var I : integer) : Boolean;
  {-Convert a ansiString to a integer, returning true if successful}
var
  code : integer;
  LongRech : integer;

begin
  LongRech := Length (S);
  while S [LongRech] = ' ' do
    Dec(LongRech);
  Val(S, I, code);
  if code <> 0 then
     begin
       I := code;
       Result := False;
     end
   else
     Result := True;
end; {ChnEnInteger}

function ChnEnByte (S : ansiString; var I : byte) : Boolean;
  {-Convert a ansiString to a byte, returning true if successful}
var
  code : integer;
  LongRech : integer;

begin
  LongRech := Length (S);
  while S [LongRech] = ' ' do
    Dec(LongRech);
  Val(S, I, code);
  if code <> 0 then begin
    I := code;
    Result := False;
  end else
    Result := True;
end; {ChnEnByte}

procedure SetDefaultYear;
  {-Initialize DefaultYear and DefaultMonth}
var
 y,m,d : Word;

begin
  DecodeDate(Now,y,m,d);
  DefaultYear := y;
  DefaultMonth := m;
end;

function _Str2Int (s : ansiString) : integer;
begin
  if Trim(S) = '' then
     begin
       Result := valeurVide;
       exit;
     end;
  Result := StrToint(s);
end;

function _Str2Real (const s : ansiString; const DecSep : Ansichar = '.') : double;
var
  OldSepDec : ansiString;
  i : integer;
  f : TFormatSettings;

begin
  if Trim(S) = '' then
     begin
       Result := ValeurVide;
       exit;
     end;

  f.DecimalSeparator := char(decSep);
  OldSepDec := decSep;
  if pos (',',S) <>0  then
     OldSepDec := ',';
  i := system.pos (OldSepDec,S);

  if f.DecimalSeparator <> OldSepDec then
     begin
       f.decimalSeparator := char(oldSepDec[1]);
(*
       if i <> 0 then
          S [i] := f.DecimalSeparator;
*)
     end;

  if i = 0 then
     try
       Result := StrToInt (S);
     except
       Result := ValeurVide;
     end
   else
     try
       Result := StrToFloat (S,f);
     except
       Result := ValeurVide;
     end;
end;


function _Str2Double (const s : ansiString; const DecSep : Ansichar = '.') : double;
var
  OldSepDec : ansiString;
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
       f.decimalSeparator := Char(oldSepDec[1]);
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
       Result := ValeurVide;
     end;
end;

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
       f.decimalSeparator := Char(oldSepDec[1]);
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
       Result := ValeurVide;
     end;
end;

function NomUtilisateurReseau (Key : HKey; const SubKey : ansiString): ansiString;
  {-Nom utilisateur réseau}
var
  st : array [0..60] of char;
  n : windows.dword;

begin
  Result := '';

  with TRegistry.Create  (KEY_READ) do
  try
    RootKey := Key;
    OpenKey(stKeyAliasDatabase+SubKey, True);
    Result := ReadString('username');
  finally
    Free;
  end; //try


(*
  if RegKeyExists(Key,stKeyAliasDatabase+SubKey) then
     try
       Result := RegReadString(Key,stKeyAliasDatabase+SubKey, 'username');
     except
     end;
*)

  if Result = '' then
     begin
       n :=61;
       if windows.GetUserName (St,n) then
          Result := StrPas (St)
     end;
end; {NomUtilisateurReseau}

function PasswordUtilisateurReseau (Key : HKey; const SubKey : ansiString = ''): ansiString;
begin
  Result := '';

  with TRegistry.Create  (KEY_READ) do
  try
    RootKey := Key;
    OpenKey(stKeyAliasDatabase+SubKey, True);
    Result := ReadString('password');
  finally
    Free;
  end; //try
end;

function RoleUtilisateurReseau (Key : HKey; const SubKey : ansiString = ''): ansiString;
begin
  Result := '';

  with TRegistry.Create  (KEY_READ) do
  try
    RootKey := Key;
    OpenKey(stKeyAliasDatabase+SubKey, True);
    Result := ReadString('rolename');    //stRoleName
  finally
    Free;
  end; //try
end;

function StringIsIn (value : String; SetOfString : array of String) : boolean;
var
  i : integer;

begin
  Result := false;
  for i := 0 to High(SetofString) do
  if AnsiCompareText(Value,SetofString[i]) = 0 then
     begin
       Result := true;
       Break
     end;
end;

function IntegerIsIn (value : integer; SetOfInteger : array of integer) : boolean;
var
  i : integer;

begin
  Result := false;
  for i := 0 to High(SetofInteger) do
  if Value = SetofInteger[i] then
     begin
       Result := true;
       Break
     end;
end;

function DerivesFrom(Sender:TObject; Sorted:boolean) : TStrings;
var
  ClassRef: TClass;
  Ancestorlist:TStringlist;
  SwitchList:TStringlist;
  Loopint:integer;

begin
  Ancestorlist := TStringlist.Create;
  ClassRef := Sender.ClassType;
  while ClassRef <> nil do
  begin
    Ancestorlist.Add(ClassRef.ClassName);
    ClassRef := ClassRef.ClassParent;
  end;
  if (not sorted) then
     begin
       Result:=Ancestorlist;
       exit;
     end
   else
     begin
       SwitchList:=TStringlist.create;
       for loopint:=Ancestorlist.Count-1 downto 0 do
         Switchlist.Add(Ancestorlist.Strings[loopint]);
       Ancestorlist.Free;
       Result:=SwitchList;
     end;
end;

(*
function GetActiveForm (AControl : TControl) : TForm;
begin
  if AControl.Parent is TForm then
     Result := AControl.Parent as TForm
   else
     begin
       if AControl.Parent = nil then
          Result := nil
        else
          Result := GetActiveForm (AControl.Parent);
     end;
end;
*)

function AddBackSlash (s : String) : String;
begin
  Result := AddSlash(s);
(*
  if Copy (S,1, Length (S)) <> '\' then
     Result := S+'\'
   else
     Result := S;
*)
end;

{$ifdef fmx}
{$else}
procedure FilesNameList (AFileName : String ; L : TStringList);
var
  AttrIndex: TFileAttr;
  sr: TSearchRec;
  MaskPtr: ansiString;
  FileType : TFileType;
  AttrWord: Word;
const
   Attributes: array[TFileAttr] of Word = (sysutils.faReadOnly, faHidden, faSysFile,
     faVolumeID, faDirectory, faArchive, 0);

begin
  if L = nil then exit;
  L.Clear;
  FileType := [ftNormal,ftDirectory]; { show only normal files by default }
//  FileAttrs := 0;
//  FileAttrs := FileAttrs + faDirectory;
//  FileAttrs := FileAttrs + faAnyFile;
  AttrWord := DDL_READWRITE;

  for AttrIndex := ftReadOnly to ftArchive do
    if AttrIndex in FileType then
       AttrWord := AttrWord or Attributes[AttrIndex];

  AFileName := AddSlash (AFileName);

  MaskPtr := AFilename+'*.*';
//  ChDir(AFilename); { go to the directory we want }
  if FindFirst(MaskPtr, AttrWord, sr) = 0 then
     begin
       with L do
       begin
         if (ftNormal in FileType) or (sr.Attr and AttrWord <> 0) then
//         if (sr.Attr and FileAttrs) = sr.Attr then
            begin
              L.Add (AFileName+sr.Name);
            end;
         while FindNext(sr) = 0 do
         begin
           if (ftNormal in FileType) or (sr.Attr and AttrWord <> 0) then
//           if (sr.Attr and FileAttrs) = sr.Attr then
              begin
                L.Add (AFileName+sr.Name);
              end;
         end;
         FindClose(sr);
       end;
     end;
end;
{$endif}

function ExtractSousDossier (AFileName : String) : String;
var
  i,j,k : integer;

begin
  K := 1;
  if AFileName [Length (AFilename)] = '\' then
     j := Length (AFilename)-1
   else
     j := Length (AFilename);
  for i := j downto 1 do
  begin
    if AFileName [i] = '\' then
       begin
         k := i+1;
         Break;
       end;
  end;
  Result := copy (AFileName,k,j-k+1);
end;

function ComponentToString(Component: TComponent): ansiString;
var
  BinStream:TMemoryStream;
  StrStream: TStringStream;
  s: ansiString;
begin
  BinStream := TMemoryStream.Create;
  try
    StrStream := TStringStream.Create(s);
    try
      BinStream.WriteComponent(Component);
      BinStream.Seek(0, soFromBeginning);
      ObjectBinaryToText(BinStream, StrStream);
      StrStream.Seek(0, soFromBeginning);
      Result:= StrStream.DataString;
    finally
      StrStream.Free;
    end;
  finally
    BinStream.Free
  end;
end;

function StringToComponent(Value: ansiString): TComponent;
var
  StrStream:TStringStream;
  BinStream: TMemoryStream;
begin
  Result := nil;
  if Value = '' then exit;
  StrStream := TStringStream.Create(Value);
  try
    BinStream := TMemoryStream.Create;
    try
      ObjectTextToBinary(StrStream, BinStream);
      BinStream.Seek(0, soFromBeginning);
      Result := BinStream.ReadComponent(nil);

    finally
      BinStream.Free;
    end;
  finally
    StrStream.Free;
  end;
end;


function CreateUniqueID : ansiString;
begin
  Result := CreateClassID;   //38 caractères
  Result := StripChar (Result,'{');
  Result := StripChar (Result,'}');
  Result := StripChar (Result,'-');
  //32 caratères
end;

(*
function getMd5HashString(value: string): string;
var
    hashMessageDigest5 : TIdHashMessageDigest5;
begin
    hashMessageDigest5 := nil;
    try
        hashMessageDigest5 := TIdHashMessageDigest5.Create;
        Result := IdGlobal.IndyLowerCase ( hashMessageDigest5.HashStringAsHex ( value ) );
    finally
        hashMessageDigest5.Free;
    end;
end;
*)

function MD5 (const value : string) : string;
 var
   idmd5 : TIdHashMessageDigest5;
   strStream : TStringStream;
   hash : T4x4LongWordRecord;

 begin
   idmd5 := TIdHashMessageDigest5.Create;
   StrStream := TStringStream.Create(value);
   try
     result := idmd5.HashStreamAsHex(StrStream) ;
   finally
     StrStream.Free;
     idmd5.Free;
   end;
 end;

function Crc16 (value : string) : Integer;
var
  strStream : TStringStream;
  i : Integer;
  crc : TIdHashCRC16;

begin
  StrStream := TStringStream.Create(CreateUniqueID);
  crc := TIdHashCRC16.Create;
  try
    i := crc.HashValue(strStream);
  finally
    StrStream.Free;
    crC.Free;
  end;
  Result:= i;
end;

function Crc32 (value : string) : Integer;
var
  strStream : TStringStream;
  i : Integer;
  crc : TIdHashCRC32;

begin
  StrStream := TStringStream.Create(CreateUniqueID);
  crc := TIdHashCRC32.Create;
  try
    i := crc.HashValue(strStream);
  finally
    StrStream.Free;
    crC.Free;
  end;
  Result:= i;
end;


function CreateUniqueID8Digit : Ansistring;
begin
  Result := CtnMathTools.RandomString2(8);
end;

function CrypteXOR(szCle :ansiString; szChaine : ansiString) : ansiString;
var
  i : longint;
  iXORval1 : Integer;
  iXORVal2 : Integer ;
  c : Ansichar;
  S : ansiString;

begin
  Result := '';
//'parcours de tous les caractères de la chaine de départ
  for i := 1 To Length(szChaine) do
  begin
//  ' la première opérande est la valeur ASCII du caractère n° lPtr
//  ' de la chaîne de départ
    S := copy(szChaine, i, 1);
    c := S[1];
    iXORval1 := ord(c);
//  ' la seconde opérande est la valeur ASCII de la clé de cryptage
//  ' de la chaîne de départ
    S := copy(szCle, ((i Mod Length(szCle)) + 1), 1);
    c := S[1];
    iXORVal2 := ord(c);
//  ' le caractère n° lPtr crypté est ajouté à la racine de la chaîne
//  ' en cours de cryptage
    Result := Result + Chr(iXORval1 Xor iXORVal2);
  end;
end;

(*
function IsAdmin: Boolean;
var
  hAccessToken: THandle;
  ptgGroups: PTokenGroups;
  dwInfoBufferSize: DWORD;
  psidAdministrators: PSID;
  x: Integer;
  bSuccess: BOOL;
begin
  Result := False;
  bSuccess := OpenThreadToken(GetCurrentThread, TOKEN_QUERY, True,
    hAccessToken);
  if not bSuccess then
  begin
    if GetLastError = ERROR_NO_TOKEN then
    bSuccess := OpenProcessToken(GetCurrentProcess, TOKEN_QUERY,
                                  hAccessToken);
  end; 
  if bSuccess then 
  begin
    GetMem(ptgGroups, 1024); 
    bSuccess := GetTokenInformation(hAccessToken, TokenGroups, 
                                    ptgGroups, 1024, dwInfoBufferSize);
    CloseHandle(hAccessToken);
    if bSuccess then
    begin
      AllocateAndInitializeSid(SECURITY_NT_AUTHORITY, 2,
        SECURITY_BUILTIN_DOMAIN_RID, DOMAIN_ALIAS_RID_ADMINS,
        0, 0, 0, 0, 0, 0, psidAdministrators);
      {$R-}
      for x := 0 to ptgGroups.GroupCount - 1 do
        if EqualSid(psidAdministrators, ptgGroups.Groups[x].Sid) then
        begin
          Result := True;
          Break;
        end;
      {$R+}
      FreeSid(psidAdministrators);
    end;
    FreeMem(ptgGroups);
  end;
end;
*)

(*
The MatchPattern function take 2 strings and compare them using simple pattern matching. Only '*' and '?' are implemented, range syntaxe '[]' are implemented.
Exemple : MatchPattern('autoexec.bat', '*.bat') = true, etc...
MatchPattern('johnny', 'j[aeiou]hnny') = true
MatchPattern('Yooha!', 'Y[a-z]oh[0-9]!') = false

Notes :
  14/11/00 the '15 <> 1*5' bug is corrected. Thank to Paramjeet.
  A more complete version is available at
    http://www.delphi3000.com/article.asp?ID=1561
*)

function  InternalMatchPattern(s : PCHAR; pattern : PCHAR) : boolean;
{* simple pattern matching
* metachar are :'*', '?', '[x-y]' (range), '[wxyz]'
* translated from MatchPattern() of common.c in MSDN Samples\VC98\sdk\sdktools\tlist
*}
var
  c : char;
  p : char;
  l : char;
begin
  while (true) do 
  begin 
    p := Pattern^;
    inc(Pattern); 
    case p of 
      #0 : begin // End of pattern 
             result := s^ = #0; // if end of ansiString TRUE
             exit; 
           end; 
      '*': begin 
             while(bool(s^)) do 
             begin // Match zero or more char
               if(MatchPattern(s, pattern)) then
               begin 
                 result := true; 
                 exit; 
                 inc(s); // Thanks to  Paramjeet 
               end; 
             end; 
             result := MatchPattern(s, pattern); 
             exit; 
           end; 
      '?': begin 
             if (s^ = #0) then 
             begin // match any one char
               result := false; // not end of ansiString
               exit; 
             end; 
             inc(s); 
           end;
      '[' : begin 
              c := s^; // c = *s++ 
              inc(s); // match char set [0123] or [0-3] 
              if (c = #0) then 
              begin 
                result := false; 
                exit;
              end; 
              l := #0; 
              p := pattern^;
              inc(pattern); 
              while (bool(p)) do 
              begin 
                if (p = ']') then 
                begin // if end of char set, then no match found 
                  result := false; 
                  exit; 
                end; 
                if (p = '-') then 
                begin // check a ronge of char ? 
                  p := pattern^; 
                  if (p = #0) or (p = ']') then 
                  begin // Get high limit of range 
                    result := false; 
                    exit; 
                  end; 
                  if (c >= l) and (c <= p) then
                  begin
                    break; // if in range, move on (redo while) 
                  end; 
                end; 
                l := p;
                if (c = p) then 
                  break; // if char matches this element, move on (redo while) 
                p := pattern^; 
                inc(pattern); 
              end;
              while (bool(p) and (p <> ']')) do 
              begin // got a match in char set 
                p := pattern^; 
                inc(pattern); // skip to end of set 
              end; 
            end; 
      else 
           begin 
             c := s^; 
             inc(s); 
             if (c <> p) then 
             begin // check for exact char 
               result := false; 
               exit; 
             end; 
           end; 
    end;
  end; 
end; 

function  MatchPattern(const s,pattern : ansiString) : boolean;
begin
  Result := InternalMatchPattern(pchar(s),pchar(pattern));
end;


(*
Sometimes we need to know if a ansiString matches a pattern, which is a
ansiString with wildcards (for example '?' and '*'). Here we implement a
function that returns True if the ansiString matches the pattern and
False if not.
Sample call
-----------

  if Like('Walter', 'WA?T*') then
    ShowMessage('It worked!');
*)

function Like(AString, Pattern: ansiString): boolean;
var
  i, n, n1, n2: integer;
  p1, p2: pAnsichar;
label
  match, nomatch;

begin
  AString := UpperCase(AString);
  Pattern := UpperCase(Pattern);
  n1 := Length(AString);
  n2 := Length(Pattern);
  if n1 < n2 then n := n1 else n := n2;
  p1 := pAnsichar(AString);
  p2 := pAnsichar(Pattern);
  for i := 1 to n do
  begin
    if p2^ = '*' then goto match;
    if (p2^ <> '?') and (p2^ <> p1^) then goto nomatch;
    inc(p1); inc(p2);
  end;
  if n1 > n2 then
     begin
       nomatch:
        Result := False;
        exit;
     end
   else
     if n1 < n2 then
        begin
          for i := n1 + 1 to n2 do
          begin
            if not (p2^ in ['*','?']) then goto nomatch;
            inc(p2);
          end;
        end;
  match:
    Result := True;
end;

(*
Sometimes we need to know if a file name matches a file specification
(a name with wildcards: '?' and '*'). Here we implement a function
that returns True if the given file name matches a specification and
False if not.
NOTE: The Like function has been featured in my article
      "A simple Like function"
      http://www.latiumsoftware.com/en/delphi/00018.html

Sample call
-----------

  if MatchesSpec('Document1.doc', 'DOC*.DO?') then
    ShowMessage('It worked!');
*)
function MatchesSpec(const FileName, Specification: ansiString): boolean;
var
  SName, SExt, FName, FExt: ansiString;

begin
  FName := ExtractFileName(FileName);
  SName := ExtractFileName(Specification);
  FExt := ExtractFileExt(FName);
  SExt := ExtractFileExt(SName);
  SetLength(FName, Length(FName) - Length(FExt));
  SetLength(SName, Length(SName) - Length(SExt));
  if SName = '' then SName := '*';
  if SExt = '' then SExt := '.*';
  if FExt = '' then FExt := '.';
  Result := Like(FName, SName) and Like(FExt, SExt);
end;

(*
function GetTempDir : ansiString;
begin
//  Result := PathGetTempPath;
end;
*)

function CreateTempFile  (fileExt : String = '.tmp'): TFileName;
begin
  Result := GenTempFileNameExt('',FileExt);
end;


const
  ws=3;                        //  weight for substitution
  wi=1;                        //  weight for insertion
  wd=6;                        //  weight for deleting
  th=4;

function DamerauLevenshteinLike(const s1,s2:ansiString;ws,wi,wd:integer):Integer;
var
  i,j:Integer;

function Pp(x,y:Integer):Integer;
begin
  if AnsiUpperCase(s1[x])=AnsiUpperCase(s2[y]) then Pp:=0 else Pp:=ws;
end;

var
  Wmax:integer;
  d:array of array of integer;

begin
  Wmax:=Max(length(s1),length(s2))+1;
  SetLength(d,Wmax,Wmax);
  dec(Wmax);
  d[0,0]:=0;
  for j:=1 TO Wmax DO d[0,j]:=d[0,Pred(j)]+wi;
  for i:=1 TO Wmax DO d[i,0]:=d[Pred(i),0]+wd;
  for i:=1 TO Length(s1) DO 
    for j:=1 TO Length(s2) DO 
      d[i,j]:=MinIntValue([ d[Pred(i),Pred(j)]+Pp(i,j),      //substitution 
                            d[     i ,Pred(j)]+wi,            //insertion 
                            d[Pred(i),     j ]+wd             //deletion 
                         ]); 
  result:=d[Length(s1),Length(s2)]; 
  SetLength(d,0); 
end{DamerauLevenshteinLike}; 

function StringsAreLike(const s1,s2:ansiString):boolean;
begin 
  result:= DamerauLevenshteinLike(s1,s2,ws,wi,wd)<=th; 
end; 

function GetVariantType(const v: variant): ansiString;
begin 
  case TVarData(v).vType of 
    varEmpty: result := 'Empty'; 
    varNull: result := 'Null'; 
    varSmallInt: result := 'SmallInt'; 
    varInteger: result := 'Integer'; 
    varSingle: result := 'Single'; 
    varDouble: result := 'Double'; 
    varCurrency: result := 'Currency'; 
    varDate: result := 'Date'; 
    varOleStr: result := 'OleStr'; 
    varDispatch: result := 'Dispatch'; 
    varError: result := 'Error'; 
    varBoolean: result := 'Boolean'; 
    varVariant: result := 'Variant'; 
    varUnknown: result := 'Unknown'; 
    varByte: result := 'Byte'; 
    varString: result := 'ansiString';
    varTypeMask: result := 'TypeMask'; 
    varArray: result := 'Array'; 
    varByRef: result := 'ByRef'; 
  end; // case 
end;


function IIF(Condition: Boolean; TrueResult, FalseResult: ansiString): ansiString;
begin 
  if Condition then Result := TrueResult else Result := FalseResult; 
end; 

function IIF(Condition: Boolean; TrueResult, FalseResult: Longint): Longint;
begin 
  if Condition then Result := TrueResult else Result := FalseResult; 
end; 

function IIF(Condition: Boolean; TrueResult, FalseResult: Currency): Currency; 
begin 
  if Condition then Result := TrueResult else Result := FalseResult; 
end; 

function IIF(Condition: Boolean; TrueResult, FalseResult: Variant): Variant; 
begin 
  if Condition then Result := TrueResult else Result := FalseResult; 
end; 


constructor TCtnFont.Create (AOwner:TComponent);
begin
  inherited Create (AOwner);
  FFont := TFont.Create;
end;

destructor TCtnFont.Destroy;
begin
  FFont.Free;
  inherited Destroy;
end;

procedure TCtnFont.SetFont(Value: TFont);
begin
  FFont.Assign(Value);
end;


function StringIndex(const SearchString: String; StrList: array of string): Integer;
var
  I: Integer;
begin
  Result:= -1;
  for I:= 0 to High(StrList) do
    if AnsiSameText(SearchString, StrList[I]) then
    begin
      Result:= I;
      Break;
    end;
end;

function StrInArray (const s: String; SArray : array of string): boolean;
 var
   i : integer;

begin
  for i := low(SArray) to High(sArray) do
    if AnsiSameText (s,sarray[i]) then
       begin
         Result := true;
         exit;
       end;
  Result := false;
end;



function IsInSelectionList (value : integer; SelectionList : TStringList) : boolean;
var
  i : integer;
  S : ansiString;
  NbMot : integer;
  Separ    : CharSet;
  PDebut,PFin : ansiString;
  vDebut,VFin : integer;
begin
  Result := true;
  if SelectionList = nil then exit;
  Result := false;
  Separ := ['-','.'];
  for i := 0 to SelectionList.Count -1 do
  begin
    S := SelectionList [i];
    NbMot := WordCount (S,Separ);
    if NbMot = 1 then
       begin
         try
           if Value = StrToInt(S) then
              begin
                Result := true;
                exit;
              end;
         except
         end;
       end
     else
    if NbMot = 2 then
       begin
         PDebut := Trim (ExtractWord (1,S,Separ));
         PFin := Trim (ExtractWord (2,S,Separ));
         try
           VDebut := StrToInt (pdebut);
           VFin := StrToInt (pFin);
           if (Value >= vdebut) and (value <=vFin) then
              begin
                Result := true;
                exit;
              end;
         except
         end;
       end;
  end;
end;

procedure CreateSelectionList (const Selection : ansiString; SelectionList : TStringList);
var
  NbMot : integer;
  Separ    : CharSet;
  iMot     : word;
  S1 : ansiString;

begin
  if SelectionList = nil then exit;
  if Selection <> '' then
     begin
       Separ := [',',';',' '];
       NbMot := WordCount (Selection,Separ);

       for iMot := 1 to NbMot do
       begin
         S1 := Trim (ExtractWord (iMot,Selection,Separ));
         SelectionList.Add (S1)
       end;
     end;
end;


// fonctions sur les stringlist
 Function StringIsInStringList(const aSl : Tstrings; aCH : String) : boolean;
 var
   i : Integer;
 begin
   Result := False;
   For I := 0 to aSl.count-1 do
   begin
     if (aSL.Strings[I] = aCH) then
       begin
         Result := true;
         Exit;
       end;
   end;
 end;

 Function StringIsInStringListApprox(const aSl : Tstrings; aCH : String;  MaxError: Integer = 0) : boolean;
 var
   i : Integer;
 begin
   Result := False;
   For I := 0 to aSl.count-1 do
   begin
     if ApproxContainsText(aSL.Strings[I], ACh, MaxError) then
      begin
         Result := true;
         Exit;
       end;
   end;
 end;

 Procedure AddIfNotStringIsInStringList(var aSl : Tstrings; const aCH : String);
 begin
   if (aCH <> '') then
     if Not(StringIsInStringList(aSl, aCh)) then
        aSl.Add(aCh);
 end;

Function StringsIsInStringList(const aSearch,aContent : String;  MaxError: Integer = 0) : boolean;
var
  l1, l2 : TStringList;

begin
  l1 := TStringList.Create;
  l2 := TStringList.Create;
  try
    jclStrings.StrToStrings(UpperCase(aSearch), ' ', L1);
    jclStrings.StrToStrings(UpperCase(aContent), ' ', L2);
    Result := StringsIsInStringList (l1,l2,MaxError);
  finally
    l1.Free;
    l2.Free;
  end;
end;

Function StringsIsInStringList(const aSearch,aContent : TStrings;  MaxError: Integer = 0) : boolean;
var
  s : string;

begin
  Result := true;
  for s in aSearch do
  begin
    if MaxError = 0 then
       Result := Result and StringisInStringList(aContent,s)
     else
       Result := Result and StringisInStringListApprox(aContent,s,MaxError);
  end;
end;

 // fin fonction stringlist

function IsInSelection (value : integer; Selection : ansiString) : boolean;
var
  l : TStringList;

begin
  Result := true;
  if trim(selection) = '' then exit;
  Result := false;
  l := TStringList.Create;
  try
    CreateSelectionList (Selection,l);
    Result := isInSelectionList (value,l);
  finally
    l.Free;
  end;
end;

function StrToBooleanFT (value : ansiString) : ansiString;
var
  s : ansiString;

begin
  S := lowercase (value);
  if S = 'true' then
     Result := 'T'
   else
  if S = 'false' then
     Result := 'F'
   else
     Result := value;
end;

function StrToBoolean (value : ansiString; defaut :boolean = false) : boolean;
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
     (ansiCompareText(value,strBooleanFT[false])=0) then
     Result := false
   else
  if (ansiCompareText(value,strBoolean[true])=0) or
     (ansiCompareText(value,strOuiNon[true])=0) or
     (ansiCompareText(value,strVraiFaux[true])=0) or
     (ansiCompareText(value,strBooleanFT[true])=0) then
     Result := true
   else
     Result := defaut;
//  Result := lowercase (value) = 'true';
end;

function StringToColorEX(const S: ansiString): TColor;
begin
{$ifdef vlc}
  if AnsiComparetext(s,'clltGray') = 0 then
     Result := clltGray
   else
  if AnsiComparetext(s,'cldkGray') = 0 then
     Result := cldkGray
   else
  Result := StringtoColor (S);
{$endif}
end;

function Min(a, b: Longint): Longint;
begin
  if a > b then Result := b
  else
    Result := a;
end;

function Max(a, b: Longint): Longint;
begin
  if a > b then Result := a
  else
    Result := b;
end;

{=======================================}
function GetHighlightColor(BaseColor: TColor): TColor;
begin
{$ifdef fmx}
{$else}
  Result := RGB(Min(GetRValue(ColorToRGB(BaseColor)) + 64, 255),
    Min(GetGValue(ColorToRGB(BaseColor)) + 64, 255),
    Min(GetBValue(ColorToRGB(BaseColor)) + 64, 255));
{$endif}
end;


function GetShadowColor(BaseColor: TColor): TColor;
begin
{$ifdef fmx}
{$else}
  Result := RGB(Max(GetRValue(ColorToRGB(BaseColor)) - 64, 0),
    Max(GetGValue(ColorToRGB(BaseColor)) - 64, 0),
    Max(GetBValue(ColorToRGB(BaseColor)) - 64, 0));
{$endif}
end;

function Encode64(const S: string): string;
begin
  Result := TNetEncoding.Base64.Encode (s);
  end;

function Decode64(const S: string): string;
var
  bytes : TBytes;

begin
  result := TNetEncoding.Base64.Decode (s);
//  bytes := TNetEncoding.Base64.DecodeStringToBytes(s);
//  Result := TEncoding.UTF8.GetString(bytes);
end;


function LBCryptString (const Key,aString : string) : string;
begin
//  Result := lockBoxRSA.CryptString(aString,key);
  Result := encode64 (lockBoxRSA.CryptString(aString,key));

//  Result := aString;
end;

function LBDeCryptString (const Key,aString : string) : string;
begin
  try
    Result := lockBoxRSA.DeCryptString(decode64(aString),key);
//    Result := lockBoxRSA.DeCryptString(aString,key);
  except
    Result := aString;
  end;
end;


function CEncryptString (const Key,s : ansiString):ansiString;
var
  Cipher : DCPCrypt2.TDCP_blockcipher;

begin
  Result := LBCryptString (Key,s);
(*
  try
    Cipher:= dcpBlowFish.TDCP_blowfish.Create(nil);
    try
      cipher.CipherMode := cmCFB8bit;
      Cipher.InitStr(Key,dcpsha1.TDCP_SHA1);
//      Cipher.InitStr(Key,dcphaval.TDCP_haval);
//      Cipher.InitStr(Key,dcpMd5.TDCP_md5);
//      Cipher.InitStr(Key,dcpMd4.TDCP_md4);
//      Cipher.InitStr(Key,dcpsha256.TDCP_sha256);
//      Cipher.InitStr(Key,dcpsha512.TDCP_sha512);
      Result:= Cipher.EncryptString(s);
      Cipher.Reset;
      Cipher.Burn;
    finally
      Cipher.Free;
    end;
  except
    Result := '';
  end;
*)
end;

function CDecryptString (const Key,s : ansiString):ansiString;
var
  Cipher: DCPCrypt2.TDCP_blockcipher;

begin
  Result := LBDeCryptString (Key,s);
(*
  try
    Cipher:= dcpBlowFish.TDCP_blowfish.Create(nil);
    try
      cipher.CipherMode := cmCFB8bit;
      Cipher.InitStr(key,TDCP_SHA1);
      Result := Cipher.DecryptString(s);
      Cipher.Reset;
      Cipher.Burn;
    finally
      Cipher.Free;
    end;
  except
    Result := '';
  end;
*)
end;

procedure CEncryptStream (const Key : ansiString; stream : TStream);
var
  S : ansiString;

begin
  setLength(S,stream.size);
  Stream.Position := 0;
  Stream.Read(pchar(S)^,Stream.Size);
  S := CEncryptString (Key,S);
  Stream.Size := 0;
  Stream.Write(PChar(S)^, length (s));
  Stream.Position := 0;
end;

procedure CDecryptStream(const Key : ansiString; stream : TStream);
var
  S : ansiString;

begin
  setLength(S,stream.size);
  Stream.Position := 0;
  Stream.Read(pchar(S)^,Stream.Size);
  S := CDecryptString (Key,S);
  Stream.Size := 0;
  Stream.Write(PChar(S)^, length (s));
  Stream.Position := 0;
end;

function SecurityKeyValid (const securityKey,IpHost : ansiString) : boolean;
var
//  Reg : TRegistry;
  l : TStringList;
  i : integer;
  s : ansiString;
  S2: ansiString;

begin
  Result := false;
  l := TStringList.Create;
  with TRegistry.Create  (KEY_READ) do
  try
    RootKey := HKEY_LOCAL_MACHINE;
    Access := KEY_READ;
    OpenKey(stKeySoapAuthentification+IPHost,false);
    GetValueNames (L);
//    RegGetValueNames(HKEY_LOCAL_MACHINE, stKeySoapAuthentification+IPHost, L);

    s2 := CDecryptString (keyconst,securityKey);
    for i := 0 to l.Count -1 do
    begin
      s := ReadString (l[i]);
//      s := RegReadString(HKEY_LOCAL_MACHINE, stKeySoapAuthentification+IPHost, l[i]);
      Result := (S2 = s);
      if Result then Break;
    end;
  finally
    Free;
    L.Free;
  end;
end;

function DecompressString (decompress,MimeDecode : boolean; const S : ansiString; Decrypt : boolean) : ansiString;
var
  Stream :TMemoryStream;
  size : integer;

begin
  Result := ReplaceStrStr(S,#13,'');
  Result := ReplaceStrStr(S,#10,'');

  try
  Stream := TMemoryStream.Create;
  try
    size := Length(Result);
    Stream.Write(PChar(Result)^, Size);
    Stream.Position := 0;
    DecompressStream (decompress,mimedecode,Stream,Decrypt);
    setLength(result,stream.size);
    Stream.Position := 0;
    Stream.Read(pchar(result)^,Stream.Size);
  finally
    stream.Free;
  end;
  except
  end;
end;

function CompressString (Compress,MimeEncode : boolean; const S : ansiString; Encrypt : boolean) : ansiString;
var
  Stream :TMemoryStream;
  size : integer;

begin
  Result := '';
  Stream := TMemoryStream.Create;
  try
    Size := Length(S);
    Stream.Write(PChar(S)^, Size);
    Stream.Position := 0;
    CompressStream (Compress,MimeEncode,Stream,Encrypt);
    setLength(result,stream.size);
    Stream.Position := 0;
    Stream.Read(pchar(result)^,Stream.Size);
  finally
    stream.Free;
  end;
end;

procedure CompressStream  (Compress,MimeEncode : boolean; const Stream : TMemoryStream; Encrypt : boolean; ShowProgressEvent : boolean = false;OnProgress: TNotifyEvent=nil);
var
  zStream :TcompressionStream;
  tmpStream : TMemoryStream;
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  TmpStream := TMemoryStream.Create;
  try
    if Compress then
       begin
         ZStream := TCompressionStream.Create(clmax,Tmpstream);
         try
{$ifdef fmx}
           Application.MainForm.Cursor := crHourGlass;
{$else}
           Screen.Cursor := crHourGlass;
{$endif}
           Stream.SaveToStream (ZStream);
         finally
{$ifdef fmx}
           Application.MainForm.Cursor := SaveCursor;
{$else}
           Screen.Cursor := SaveCursor;
{$endif}
           ZStream.Free;
         end;
       end
     else
       Stream.SaveToStream (TmpStream);
    stream.Size := 0;
    tmpStream.Position := 0;

    if Encrypt then
       begin
         CEncryptStream (keyconst,tmpStream);
         stream.LoadFromStream (tmpStream);
         Stream.Position := 0;
       end
     else
    if MimeEncode then
       begin
         MimeEncodeStream (tmpStream,Stream);
         Stream.Position := 0;
       end
     else
       stream.LoadFromStream (tmpStream);
  finally
    TmpStream.Free;
  end;
end;

procedure DecompressStream  (Decompress,MimeDecode : boolean;const Stream : TStream; Decrypt : boolean; ShowProgressEvent : boolean = false;OnProgress: TNotifyEvent=nil);
var
  fsize, buffersize : longint;
  count : integer;
  buffer : pointer;
  zStream :TDecompressionStream;
  tmpStream : TMemoryStream;
  SaveCursor: TCursor;

begin
  Stream.Position := 0;
  tmpStream := TMemoryStream.Create;
  try
    if Decrypt then
       begin
         CDecryptStream (keyconst,Stream);
         Stream.Position := 0;
       end
     else
    if MimeDecode then
       begin
         MimeDecodeStream (stream,tmpstream);
         stream.size := 0;
         tmpstream.position := 0;
         tmpstream.SaveToStream(stream);
         tmpstream.size := 0;
         stream.position := 0;
       end;

    if not Decompress then exit;

    zStream := TDecompressionStream.Create (stream);
{$ifdef fmx}
    SaveCursor := Application.MainForm.Cursor;
{$else}
    SaveCursor := Screen.Cursor;
{$endif}
    if Assigned(onProgress) then
       zStream.onprogress := OnProgress;//(tmpStream);
    fsize := Stream.Size;
//    if fsize >= 8192 then
       buffersize := 8192*32;
//      else
//       buffersize := fsize;
    getmem(buffer,buffersize);
    try
      count := buffersize; //8192*32;
{$ifdef fmx}
      Application.MainForm.Cursor := crHourGlass;
{$else}
      Screen.Cursor := crHourGlass;
{$endif}
      while True do
      begin
        try
          if count <= 0 then break;
          try
            try
              Count := zStream.Read(Buffer^, BufferSize);
              if Count <> 0 then
                 tmpStream.WriteBuffer(Buffer^, Count);
            except
            end;
          finally
          end;
          dec(count,buffersize-1);
        finally
        end;
      end;
      Stream.Size := 0;
      tmpStream.Position :=0;
      tmpStream.SaveToStream (stream);
    finally
{$ifdef fmx}
      Application.MainForm.Cursor := SaveCursor;
{$else}
      Screen.Cursor := SaveCursor;
{$ENDIF}
      freemem(buffer,buffersize);
      zStream.Free;
    end;
  finally
    tmpStream.Free;
  end;
end;


function getIpAdresse (HostName : ansiString) : ansiString;
var
(*
  IPAddr : u_long; 	{ 32 bit IP address }
  Phe: PHostEnt;
  szData  : array[0..256] of char;
*)
  i : integer;

begin
  Result := '255.255.255.255';
  i := pos (':',hostname);
  if i <> 0 then
     HostName := copy (hostname,1,i-1);
  Result := JclSysInfo.GetIPAddress(HostName);

{$ifdef ver210}
{$else}
(*
  i := pos (':',hostname);
  if i <> 0 then
     HostName := copy (hostname,1,i-1);
  StrPCopy(szData, Trim(HostName));

  Phe := WinSock.GetHostByName(szData);
  if Phe <> nil then
     begin
       IPAddr := PInAddr(Phe^.h_addr_list^)^.s_addr;
       with PInAddr(Phe^.h_addr_list^)^.s_un_b do
         Result := IntToStr (ord (s_b1))+'.'+IntToStr (ord(s_b2))+'.'+IntToStr (ord(s_b3))+'.'+IntToStr (ord (s_b4));
     end;
*)
{$endif}
end;


// NOTE : LongWord can be replaced with DWORD for Delphi
// versions lower than 6


function IpToInt(const AIpAddress : ansiString) : longword;
var Retvar,i,iShift : longword;
    sData,sSeg : ansiString;
begin
  Retvar := 0;
  iShift := 24;
  sData := trim(AIpAddress);

  while sData <> '' do begin
    i := pos('.',sData);

    if i <> 0 then begin
      sSeg := copy(sData,1,i - 1);
      sData := copy(sData,i+1,length(sData));
    end
    else begin 
      sSeg := sData; 
      sData := ''; 
    end; 

    Retvar := Retvar + (longword(StrToIntDef(sSeg,0)) shl iShift);
    dec(iShift,8); 
  end; 

  Result := Retvar; 
end; 


function IntToIp(AIpValue : longword) : ansiString;
var Retvar : ansiString;
    iSeg,iShift, 
    i,iMask : longword; 
begin 
  Retvar := ''; 
  iShift := 24; 
  iMask := $FF000000; 

  for i := 1 to 4 do begin 
    iSeg := (AIpValue and iMask) shr iShift; 
    Retvar := Retvar + IntToStr(iSeg); 
    if i <> 4 then Retvar := Retvar + '.'; 
    iMask := iMask shr 8; 
    dec(iShift,8); 
  end; 

  Result := Retvar; 
end; 

function CopyVarRec(const Item: TVarRec): TVarRec;
var
  W: WideString;
begin
  // Copy entire TVarRec first
  Result := Item;

  // Now handle special cases
  case Item.VType of
    vtExtended:
      begin
//        New(Result.VExtended);
        GetMem(Result.VExtended,SizeOf(Extended));
        Result.VExtended^ := Item.VExtended^;
      end;
    vtString:
      begin
        New(Result.VString);
        Result.VString^ := Item.VString^;
      end;
    vtPChar:
      Result.VPChar := StrNew(Item.VPChar);
    // there is no StrNew for PWideChar
    vtPWideChar:
      begin
        W := Item.VPWideChar;
        GetMem(Result.VPWideChar, 
               (Length(W) + 1) * SizeOf(WideChar));
        Move(PWideChar(W)^, Result.VPWideChar^, 
             (Length(W) + 1) * SizeOf(WideChar));
      end;
    // a little trickier: casting to ansiString will ensure
    // reference counting is done properly
    vtAnsiString:
      begin
        // nil out first, so no attempt to decrement
        // reference count
        Result.VAnsiString := nil;
        ansiString(Result.VAnsiString) := ansiString(Item.VAnsiString);
      end;
    vtCurrency:
      begin
//        New(Result.VCurrency);
        GetMem(Result.VCurrency,SizeOf(Currency));
        Result.VCurrency^ := Item.VCurrency^;
      end;
    vtVariant:
      begin
        New(Result.VVariant);
        Result.VVariant^ := Item.VVariant^;
      end;
    // casting ensures proper reference counting
    vtInterface:
      begin
        Result.VInterface := nil;
        IInterface(Result.VInterface) := IInterface(Item.VInterface);
      end;
    // casting ensures a proper copy is created
    vtWideString:
      begin
        Result.VWideString := nil;
        WideString(Result.VWideString) := WideString(Item.VWideString);
      end;
    vtInt64:
      begin
//        New(Result.VInt64);
        GetMem(Result.VInt64,SizeOf(int64));
        Result.VInt64^ := Item.VInt64^;
      end;
    // VPointer and VObject don't have proper copy semantics so it
    // is impossible to write generic code that copies the contents
  end;
end;

function CreateConstArray(const Elements: array of const): TConstArray;
var
  I: Integer;
begin
  SetLength(Result, Length(Elements));
  for I := Low(Elements) to High(Elements) do
    Result[I] := CopyVarRec(Elements[I]);
end;

// use this function on copied TVarRecs only!
procedure FinalizeVarRec(var Item: TVarRec);
begin
  case Item.VType of
//    vtExtended: Dispose(Item.VExtended);
    vtExtended: FreeMem(Item.VExtended,SizeOf(Extended));
    vtString: Dispose(Item.VString);
    vtPChar: StrDispose(Item.VPChar);
    vtPWideChar: FreeMem(Item.VPWideChar);
    vtAnsiString: ansiString(Item.VAnsiString) := '';
//    vtCurrency: Dispose(Item.VCurrency);
    vtCurrency: FreeMem(Item.VCurrency,SizeOf(Currency));
    vtVariant: Dispose(Item.VVariant);
    vtInterface: IInterface(Item.VInterface) := nil;
    vtWideString: WideString(Item.VWideString) := '';
//    vtInt64: Dispose(Item.VInt64);
    vtInt64: FreeMem(Item.VInt64,sizeOf(int64));
  end;
  Item.VInteger := 0;
end;

procedure FinalizeConstArray(var Arr: TConstArray);
var
  I: Integer;
begin
  for I := Low(Arr) to High(Arr) do
    FinalizeVarRec(Arr[I]);
  Finalize(Arr);
  Arr := nil;
end;

function  VarRecToString (const value : TVarRec; Quoted : boolean): ansiString;
var
  fs : TFormatSettings;

begin
  fs.decimalseparator := '.';
  fs.ThousandSeparator:=' ';
  case Value.VType of
    vtBoolean : result := StrBoolean[Value.VBoolean];
    vtInteger : Result := IntToStr(Value.VInteger);
    vtInt64 : Result := IntToStr(Value.VInt64^);
    vtChar : if Quoted then
                Result := QuotedStr(Value.VChar)
              else
                Result := Value.VChar;
    vtString : if Quoted then
                  Result := QuotedStr(Value.VString^)
                else
                  Result := Value.VString^;
    vtPChar : if Quoted then
                 Result := QuotedStr(Value.VPChar)
               else
                 Result := Value.VPChar;
    vtExtended : Result := FloatToStr(Value.VExtended^,fs);
    vtAnsiString : if Quoted then
                      Result := QuotedStr(ansiString(Value.VAnsiString))
                    else
                      Result := ansiString(Value.VAnsiString);
    vtWideString : if Quoted then
                      Result := QuotedStr(ansiString(Value.VWideString^))
                    else
                      Result := ansiString(Value.VWideString^);
    // TDateTime - otherwise comes thru as vtExtended
    vtVariant  : if Quoted then
                    Result := 'to_date(' +
                           QuotedStr(FormatdateTime('dd/mm/yyyy',
                           TDateTime(Value.VVariant^))) + ',' +
                           QuotedStr('dd/mm/yyyy') + ')'
                         else
                    Result := 'to_date(' +
                              FormatdateTime('dd/mm/yyyy',
                           TDateTime(Value.VVariant^)) + ',' +
                           'dd/mm/yyyy' + ')';
   else
    Result := '??????';
  end;
end;


function IntegerToVarRec (value : integer) : TVarRec;
begin
  fillChar (Result,SizeOf(tvarRec),#0);
  result.vtype := vtinteger;
  Result.VInteger := value;
end;

function  FieldToVarRec (Afield : TField): TVarRec;
begin
  fillChar (Result,SizeOf(tvarRec),#0);
  case Afield.DataType of
    ftBoolean :
      begin
        result.vboolean := AField.AsBoolean;
        Result.VType := vtboolean;
      end;
    ftAutoinc,ftLargeInt,ftInteger,ftSmallInt,ftWord :
      begin
        result.vtype := vtinteger;
        Result.VInteger := AField.AsInteger;
      end;
    ftBlob, ftMemo, ftGraphic, ftFmtMemo,ftWideMemo,ftFixedWideChar,
    ftWideString,ftString :
      begin
        result.vtype := vtAnsiString;
        Result.VAnsiString := nil;
        ansiString(Result.VAnsiString) := ansiString(AField.AsString);
      end;
    ftfloat,ftCurrency,ftBCD,
    ftDate, ftTime, ftDateTime :
      begin
        Result.VType := vtExtended;
        New(Result.VExtended);
        Result.VExtended^ := AField.AsFloat;
      end;
    ftVariant :
      begin
      end;
  end;
end;

function  ParamToVarRec (Aparam : TParam): TVarRec;
begin
  fillChar (Result,SizeOf(tvarRec),#0);
  case Aparam.DataType of
    ftBoolean :
      begin
        result.vboolean := Aparam.AsBoolean;
        Result.VType := vtboolean;
      end;
    ftAutoinc,ftLargeInt,ftInteger,ftSmallInt,ftWord :
      begin
        result.vtype := vtinteger;
        Result.VInteger := AParam.AsInteger;
      end;
    ftBlob, ftMemo, ftGraphic, ftFmtMemo,ftWideMemo,ftFixedWideChar,
    ftWideString,ftString :
      begin
        result.vtype := vtAnsiString;
        Result.VAnsiString := nil;
        ansiString(Result.VAnsiString) := ansiString(AParam.AsString);
      end;
    ftfloat,ftCurrency,ftBCD,
    ftDate, ftTime, ftDateTime :
      begin
        Result.VType := vtExtended;
        New(Result.VExtended);
        Result.VExtended^ := AParam.AsFloat;
      end;
    ftVariant :
      begin
      end;
  end;
end;


function  FieldToString (Afield : TField): ansiString;
var
  e : extended;
  i : integer;
  s : ansiString;
  p : variant;
  b : boolean;
  fs : TFormatSettings;


begin
  fs.decimalseparator := '.';
  fs.ThousandSeparator:=' ';
  case Afield.DataType of
    ftBoolean :
      begin
        b := AField.AsBoolean;
        result := QuotedStr(AField.AsString);
      end;
    ftAutoinc,ftLargeInt,ftInteger,ftSmallInt,ftWord :
      begin
        i := AField.AsInteger;
        result := AField.AsString;
      end;
    ftBlob, ftMemo, ftGraphic, ftFmtMemo,ftWideMemo,
    ftWideString,ftString,ftFixedWideChar :
      begin
        s := AField.AsString;
        result := QuotedStr(AField.AsString);
      end;
    ftfloat,ftCurrency,ftBCD :
      begin
        e := AField.AsFloat;
        result := FloatToStr(e,fs);
      end;
    ftDate, ftTime, ftDateTime :
      begin
        e := AField.AsDatetime;
        result := QuotedStr(AField.AsString);
      end;
    ftVariant :
      begin
        p := AField.AsVariant;
        result := QuotedStr(AField.AsString);
      end;
      ftFixedChar :;
  end;
end;

procedure SetStringKeyValue (const Value,KeyName,SubKeyBase, subKeyName : ansiString; aKey : HKEY);
begin
  with TRegistry.Create do
  try
    RootKey := aKey;
    Access := KEY_ALL_ACCESS;
    try
      if OpenKey (subKeyName, false) then
         begin
           WriteString(KeyName,value);
         end
       else
      if OpenKey (subKeyBase, true) then
         writeString(KeyName,value);
    except
    end;
  finally
    Free;
  end;
end;


function CheckAliasDatabase (const Aliasname,APath : ansiString; aKey : HKEY; RegistrySubKey : ansiString='') : ansiString;
var
  l : TStringList;

begin
  Result := APath;
  if APath = '' then exit;
  l := TStringList.Create;
  try
    l.CommaText := APath;
    if l.Values[stserverpath] <> '' then exit;
    l.Clear;
    l.Values[stserverpath] := APath;
    l.Values[stServertype] := stFirebird;
    Result := l.CommaText;

    with TRegistry.Create(KEY_ALL_ACCESS {or KEY_WOW64_32KEY}) do
    try
      RootKey := aKEY;
      OpenKey(stKeyAliasDatabase+RegistrySubKey, True);
      try
        WriteString(AliasName,l.CommaText);
      except
      end;
    finally
      Free;
    end;
  finally
    l.Free;
  end;
end;

procedure SetConnectionStringFromAlias (const ConnectionString ,AliasName : ansiString;  aKey : HKEY; RegistrySubKey : ansiString=''; DefaultRegistryKey : ansiString = ''{stKeyAliasDatabase});
var
  subKey : ansiString;
  s : ansiString;
  i : integer;

begin
  if DefaultRegistryKey='' then
     DefaultRegistryKey := stKeyAliasDatabase;

  i := pos ('/',AliasName);
  if  i <> 0 then
     begin
       S := Copy (Aliasname,0,i-1);
       RegistrySubKey := copy (AliasName,i+1,length(Aliasname));
     end
   else
     S := AliasName;

  if RegistrySubKey <> '' then
     subKey := stKeyAliasDatabase+RegistrySubKey
   else
     subKey := stKeyAliasDatabase;

  SetStringKeyValue (ConnectionString,S,DefaultRegistryKey,subKey,aKey);
end;


function GetServerPathFromAlias (const AliasName : ansiString;  aKey : HKEY; RegistrySubKey : ansiString=''; DefaultRegistryKey : ansiString = '' {stKeyAliasDatabase}) : ansiString;
var
  l : TStringList;

begin
  if DefaultRegistryKey= '' then
     DefaultRegistryKey := stKeyAliasDatabase;

  l := TStringList.Create;
  try
    l.CommaText := GetConnectionStringFromAlias (AliasName,aKey,RegistrySubKey,DefaultRegistryKey);
    Result := l.Values[stServerPath];
  finally
    l.Free;
  end;
end;

function GetServerTypeFromAlias (const AliasName : ansiString;  aKey : HKEY; RegistrySubKey : ansiString=''; DefaultRegistryKey : ansiString = '' {stKeyAliasDatabase}) : ansiString;
var
  l : TStringList;

begin
  if DefaultRegistryKey='' then
     DefaultRegistryKey := stKeyAliasDatabase;

  l := TStringList.Create;
  try
    l.CommaText := GetConnectionStringFromAlias (AliasName,aKey,RegistrySubKey,DefaultRegistryKey);
    Result := l.Values[stServerType];
  finally
    l.Free;
  end;
end;



procedure SetBufferToClipboard(Format: Word; var Buffer; Size: Integer);
var
  Data: THandle;
  DataPtr: Pointer;
begin
(*
  Open;
  try
    Data := GlobalAlloc(GMEM_MOVEABLE+GMEM_DDESHARE, Size);
    try
      DataPtr := GlobalLock(Data);
      try
        Move(Buffer, DataPtr^, Size);
        Adding;
        SetClipboardData(Format, Data);
      finally
        GlobalUnlock(Data);
      end;
    except
      GlobalFree(Data);
      raise;
    end;
  finally
    Close;
  end;
*)
end;

function GetAsTextFromClipboard (format : word) : ansiString;
var
  Data: THandle;
begin
(*
  Open;
  Data := GetClipboardData(format);
  try
    if Data <> 0 then
      Result := PChar(GlobalLock(Data))
    else
      Result := '';
  finally
    if Data <> 0 then GlobalUnlock(Data);
    Close;
  end;
*)
end;

procedure SetAsTextToClipboard(format : word; const Value: ansiString);
begin
  SetBufferToClipboard(format, PChar(Value)^, Length(Value) + 1);
end;

function DateAsEDIStr(aDate: TDateTime):String;
var
  AYear, AMonth, ADay: Word;
begin
  DecodeDate(aDate, AYear, AMonth, ADay);
	result := ' annee="'+ IntToStr(AYear) + '" mois="' + Format('%.2d', [aMonth]) + '" jour="' + Format( '%.2d', [aDay]) + '" ';
end;

Function DateAsXmlTag(TagName : String; aDate: TDateTime; Valeur : String = '') : String;
var
  AYear, AMonth, ADay: Word;
begin // EF
  If (Valeur = '') then
    Result := '<' + TagName + DateAsEDIStr(aDate)+' />'
  else
    Result := '<' + TagName + DateAsEDIStr(aDate)+'valeur="' + valeur + '" />';
end;

function DateAsXmlTag(TagName : String; aDate: TDateTime; Attributes : array of String; AttributesValues : array of String) : String; overload;
var
  AYear, AMonth, ADay: Word;
  i : integer;

begin
  DecodeDate(aDate, AYear, AMonth, ADay);
  Result := '<' + TagName + DateAsEDIStr(aDate);
  for i := low (Attributes) to high(Attributes) do
  begin
    Result := Result + Attributes [i]+'="';
    if i <= high(AttributesValues) then
       Result := Result +AttributesValues[i];
    Result := Result +'" ';
  end;
  Result := result + '/>';
end;

function TagStr(const TagValue,ContentValue : String; AttributeValue : String = ''): String;
begin
  Result := BeginTag(tagValue,AttributeValue)+ContentValue+EndTag(tagValue);
end;
function TagStr(const TagValue : String; ContentValue : double; AttributeValue : String = ''): string;
begin
  Result := BeginTag(tagValue,AttributeValue)+FloatToStr(ContentValue)+EndTag(tagValue);
end;
function TagStr(const TagValue : String; ContentValue : boolean; AttributeValue : String = ''): string;
begin
  Result := TagBooleanStr(TagValue,ContentValue,AttributeValue);
end;
function TagStr(const TagValue : String; ContentValue : integer; AttributeValue : String = ''): string;
begin
  Result := TagStr(TagValue,IntToStr(ContentValue),AttributeValue);
end;
function TagBooleanStr(const TagValue : string; ContentValue : Boolean; AttributeValue : String = ''): string;
begin
  Result := BeginTag(tagValue,AttributeValue)+strBoolean[ContentValue]+EndTag(tagValue);
end;

function TagDateStr(ADate : TDateTime; const TagValue : String; ContentValue : String) : String;
var
 m, j,a : word;

begin
  DecodeDate (ADate,a,m,j);
  if ContentValue = '' then
     ContentValue := DateToStr(aDate);
  Result := '<'+TagValue+' annee="'+IntToStr(a)+'" mois="'+IntToStr(m)+'" jour="'+IntToStr(j)+'">'+ContentValue+EndTag(tagValue);
end;

function TagDateTimeStr(ADate : TDateTime; const TagValue : String; ContentValue : String) : String;
var
 m, j,a : word;
 h,mn,s, ms : Word;
begin
  DecodeDate (ADate,a,m,j);
  DecodeTime (ADate,h,mn,s,ms);
  if ContentValue = '' then
     ContentValue := DateTimeToStr(aDate);
  Result := '<'+TagValue+' annee="'+IntToStr(a)+'" mois="'+IntToStr(m)+'" jour="'+IntToStr(j)+
   '" heure="'+IntToStr(h)+'" minute="'+intToStr(mn)+'" seconde="'+IntToStr(s)+'" milliseconde="'+IntToStr(ms)+
  '">'+ContentValue+EndTag(tagValue);
end;

function TagCodeStr(const TagValue,ContentValue,CodeValue : String) : String;
begin
  Result := '<'+TagValue+' code="'+codevalue+'">'+ContentValue+EndTag(tagValue);
end;
function BeginTagCode(const TagValue,CodeValue : String) : String;
begin
  Result := '<'+TagValue+' code="'+codevalue+'">';
end;

function CdataTagStr(const TagValue,ContentValue : String): String;
begin
  Result := BeginTag(tagValue)+CdataContentStr(ContentValue)+EndTag(tagValue);
end;

function CdataContentStr(const ContentValue : String): String;
begin
  Result := '<![CDATA['+ContentValue+']]>';
end;

function BeginTag (const tagValue : String; AttributeValue : String = '') : String;
begin
  if AttributeValue <> '' then
     Result := '<'+TagValue+' '+AttributeValue+'>'
   else
     Result := '<'+TagValue+'>';
end;

function EndTag (const tagValue : String) : String;
begin
  Result := '</'+TagValue+'>';
end;

function LicenceID (const CodeInstallation : ansiString; CodeApplication : integer) : ansiString;
var
 codeAppli : integer;

begin
//  ce.text := IntToHex(s.time,8);
//  code := IntToHex((s.time+regCodeAppli) div 2,8);
//  CodeAppli := HexToInt (Code
  try
    CodeAppli :=hex2dec(CodeInstallation);
    Result := IntToHex((CodeAppli+CodeApplication) div 2,8);
  except
    Result := '';
  end;
end;

function LicenceValide (const CodeActif,CodeInstallation : ansiString; CodeApplication : integer) : boolean;
begin
  Result := (LicenceID(CodeInstallation,CodeApplication)=CodeActif);
end;

function isInteger (value : string) : boolean;
var
  i : integer;

begin
  Result := TryStrToInt (value,i);
end;

function isNumeric2 (value : Ansichar) : Ansichar;
begin                                                       
  Result := value;
  if not (Value in ['0','1','2','3','4','5','6','7','8','9',#8]) then Result := #0;
end;

function isNumeric (value : char) : char;
begin
  Result := value;
  if not (Value in ['0','1','2','3','4','5','6','7','8','9',#8]) then Result := #0;
end;

{*******************************************************}


function stripafterdot(s:widestring):widestring;
var
  p:integer;
begin
  p:=pos('.',s);
  if p<>0 then
    s:=copy(s,1,p-1);
  Result:=s;
end;

{$ifndef serverBetadigitis}
{$ifndef UseGnuGetText}
function _(const aValue : ansiString) : ansiString;
begin
  Result := aValue;
end;
{$endif}
{$endif}

function IntToKeyStr(const SourceInt : integer): ansiString;
begin
  Result := '';
end;

function StrToKeyInt(const SourceStr : ansiString): Integer;
var
  i, x: Integer;
begin
  Result := 0;
  for i := 1 to Length(SourceStr) do
  begin
    Result := (Result shl 4) + Ord(SourceStr[i]);
    x := Result and 2013265920;
    if (x <> 0) then
      Result := Result xor (x shr 24);
    Result := Result and (not x);
  end;
end;

(*
function GetHostByAddr(IP: ansiString): ansiString;
  var
    WSData: TWSAData;
    SockAddrIn: TSockAddrIn;
    HostEnt: PHostEnt;
  begin
    Result := '';
    // Try to start a winsocks session
    if WSAStartup($101, WSData) = 0 then begin
      // Convert the IP ansiString into bytes in network byte order
      SockAddrIn.sin_addr.S_addr := inet_addr(PChar(IP));
      // Call GetHostByAddr
      HostEnt := WinSock.GetHostByAddr(@SockAddrIn.sin_addr.S_addr,
                 SizeOf(SockAddrIn.sin_addr.S_addr), AF_INET);
      // If successful...
      if HostEnt <> nil then
        // ...get the host name (return value)
        Result := StrPas(Hostent^.h_name);
      // Close the winsocks session
      WSACleanup;
    end;
  end;
*)

(*
function GetInstalledMailClients(AList: TStrings): Boolean; 
const
  RegClientsRoot = '\SOFTWARE\Clients';
  RegClientsMail = '\Mail';
  RegClientsOpenCmd = '\shell\open\command';
var
  reg: TRegistry;
begin
  Result := True;
  try
    AList.Clear;
    reg := nil;
    reg := TRegistry.Create;
    try
      with reg do
      begin
        CloseKey;
        RootKey := HKEY_LOCAL_MACHINE;
        if OpenKeyReadOnly(RegClientsroot + RegClientsMail) then
          if HasSubKeys then
            GetKeyNames(AList);
      end;
    finally
      if Assigned(reg) then reg.Free;
    end;
  except
    Result := False;
  end;
end;
*)

// ====================================================================== 
// Return the MAC address of Machine identified by AServerName 
// Format of AServerName is '\\ServerName' or 'ServerName' 
// If AServerName is a Null ansiString then local machine MAC address
// is returned. 
// Return ansiString is in format 'XX-XX-XX-XX-XX-XX'
// ====================================================================== 

function GetMacAddress(const AServerName : ansiString) : ansiString;
type 
     TNetTransportEnum = function(pszServer : PWideChar; 
                                  Level : DWORD; 
                                  var pbBuffer : pointer; 
                                  PrefMaxLen : LongInt; 
                                  var EntriesRead : DWORD; 
                                  var TotalEntries : DWORD; 
                                  var ResumeHandle : DWORD) : DWORD; stdcall; 

     TNetApiBufferFree = function(Buffer : pointer) : DWORD; stdcall; 

     PTransportInfo = ^TTransportInfo; 
     TTransportInfo = record 
                       quality_of_service : DWORD; 
                       number_of_vcs : DWORD; 
                       transport_name : PWChar; 
                       transport_address : PWChar; 
                       wan_ish : boolean; 
                     end; 

var E,ResumeHandle, 
    EntriesRead, 
    TotalEntries : DWORD; 
    FLibHandle : THandle; 
    sMachineName, 
    sMacAddr, 
    Retvar : ansiString;
    pBuffer : pointer; 
    pInfo : PTransportInfo; 
    FNetTransportEnum : TNetTransportEnum; 
    FNetApiBufferFree : TNetApiBufferFree; 
    pszServer : array[0..128] of WideChar; 
    i,ii,iIdx : integer; 
begin 
  sMachineName := trim(AServerName); 
  Retvar := '00-00-00-00-00-00'; 

  // Add leading \\ if missing 
  if (sMachineName <> '') and (length(sMachineName) >= 2) then begin 
    if copy(sMachineName,1,2) <> '\\' then 
      sMachineName := '\\' + sMachineName 
  end; 

  // Setup and load from DLL 
  pBuffer := nil;
  ResumeHandle := 0; 
  FLibHandle := LoadLibrary('NETAPI32.DLL'); 

  // Execute the external function 
  if FLibHandle <> 0 then begin 
    @FNetTransportEnum := GetProcAddress(FLibHandle,'NetWkstaTransportEnum'); 
    @FNetApiBufferFree := GetProcAddress(FLibHandle,'NetApiBufferFree'); 
    E := FNetTransportEnum(StringToWideChar(sMachineName,pszServer,129),0, 
                           pBuffer,-1,EntriesRead,TotalEntries,Resumehandle); 

    if E = 0 then begin 
      pInfo := pBuffer; 

      // Enumerate all protocols - look for TCPIP 
      for i := 1 to EntriesRead do begin 
        if pos('TCPIP',UpperCase(pInfo^.transport_name)) <> 0 then begin 
          // Got It - now format result 'xx-xx-xx-xx-xx-xx' 
          iIdx := 1; 
          sMacAddr := pInfo^.transport_address; 

          for ii := 1 to 12 do begin 
            Retvar[iIdx] := sMacAddr[ii]; 
            inc(iIdx); 
            if iIdx in [3,6,9,12,15] then inc(iIdx); 
          end; 
        end; 

        inc(pInfo); 
      end; 
      if pBuffer <> nil then FNetApiBufferFree(pBuffer); 
    end; 

    try 
      FreeLibrary(FLibHandle); 
    except 
      // Silent Error 
    end; 
  end; 

  Result := Retvar; 
end; 

Const
  //Winioctl.h stuff
  IOCTL_DISK_GET_DRIVE_GEOMETRY = $00070000;
  FSCTL_LOCK_VOLUME = $00090018;
  FSCTL_UNLOCK_VOLUME = $0009001C;
  FSCTL_DISMOUNT_VOLUME = $00090020;

//==============================================================================
//== Obtien la lettre associée d'un Numéro de disque physique via WMI
//== source des requêtes WMI dans cette fonction
//==  http://msdn2.microsoft.com/en-us/library/aa394592.aspx
//== L'avantage d'utilisé OLE Atomation avec WMI, c'est que la syntax
//== Delphi devient semblable à du VBScript...
//== et il exsite beaucoup d'exemple en VBScript.
//==
//== use urlMon,ActiveX,ComObj
//==============================================================================
Function GetLogicalDriveLetter(PhisicalDrive: Integer): ansiString;
Var
  //== Moniker stuff ==
  hr: HResult;
  wsWMIConnectionStr: widestring;
  oBindCtx: IBindCtx; // BindContext
  oIMoniker: IMoniker; // IMoniker interface
  oIDispatch: IDispatch; // WMI connection
  oleWMI: OleVariant;
  oDisks, oDisk: OleVariant; // Objet Disks (physique)
  oPartitions, oPartition: OleVariant; // Objets Partitions
  oLogicalDisks, oLogicalDisk: OleVariant; // Objets LogicalDisk
  oEnumDisk, oEnumPart, oEnumVolume: IEnumvariant; // Ennumerations
  ulParsed: ULONG;
  sDiskPhysique: ansiString;
  sPartition: ansiString;
  sDiskLogique: ansiString;
  query: ansiString;
  
Begin
  //== Utilise WMI a travers OLE et une Session Moniker...
  //== Source http://msdn2.microsoft.com/en-us/library/aa383539.aspx
  //==        http://msdn2.microsoft.com/en-us/library/aa389763.aspx
  //==        http://msdn2.microsoft.com/en-us/library/ms221192.aspx
  //== Initialise les objets COM ==
  CoInitialize(Nil);
  sDiskLogique := '';
  Try
  //== DEBUT Equivalent à GetObject de VBScript via OLE ==
  //== voir: http://support.microsoft.com/kb/122288 ==
    //== Obtient un bind Context ==
    hr := CreateBindCtx(0, oBindCtx);
    If hr <> 0 Then OleCheck(hr);
    //== Obtient IMoniker interface  ==
    wsWMIConnectionStr := 'winmgmts:\\.\root\cimv2';
    hr := MkParseDisplayNameEx(oBindCtx, PWideChar(wsWMIConnectionStr), ulParsed, oIMoniker);
    If hr <> 0 Then OleCheck(hr);
    //== Obtient un objet WMI  ==
    hr := oIMoniker.BindToObject(oBindCtx, Nil, IUnknown, oIDispatch);
    If hr <> 0 Then OleCheck(hr);
    oleWMI := oIDispatch;
  //== FIN Equivalent à GetObject de VBScript ==

    //== Trouve tous les disques Physiques ==
    query := 'SELECT Caption, DeviceID FROM Win32_DiskDrive';
    oDisks := oleWMI.ExecQuery(query);
    oEnumDisk := IUnknown(oDisks._NewEnum) As IEnumVariant;
    While oEnumDisk.Next(1, oDisk, ulParsed) = 0 Do
    Begin
      sDiskPhysique := oDisk.DeviceID;
      If StrToInt(sDiskPhysique[length(SDiskPhysique)]) = PhisicalDrive Then
      Begin
        //== Pour chaque disque, trouve toutes les partitions ==
        query := 'ASSOCIATORS OF {Win32_DiskDrive.DeviceID=''';
        query := query + sDiskPhysique;
        //uery := ''' OR Win32_DiskDrive.DeviceID=''';
        //query := query + sDiskPhysique+1;
        query := query + '''} WHERE AssocClass = Win32_DiskDriveToDiskPartition';
        oPartitions := oleWMI.ExecQuery(query);
        oEnumPart := IUnknown(oPartitions._NewEnum) As IEnumVariant;
        While oEnumPart.Next(1, oPartition, ulParsed) = 0 Do
        Begin
          sPartition := oPartition.DeviceID;
          //== Pour chaque partition, Trouve les Disques Logiques (lettre) ==
          query := 'ASSOCIATORS OF {Win32_DiskPartition.DeviceID="';
          query := query + sPartition;
          query := query + '"} WHERE AssocClass = Win32_LogicalDiskToPartition';
          oLogicalDisks := oleWMI.ExecQuery(query);
          oEnumVolume := IUnknown(oLogicalDisks._NewEnum) As IEnumVariant;
          While oEnumVolume.Next(1, oLogicalDisk, ulParsed) = 0 Do
          Begin
            //== Accumule les lettres associées au disque Physique demandé ==
            sDiskLogique := sDiskLogique + oLogicalDisk.DeviceID;
          End;
        End;
      End;
    End;
  Finally
    //== Liberatrion des objets COM ==
    CoUninitialize();
    result := sDiskLogique;
  End;
End;

procedure DeleteFilesList (aList : TStrings);
var
  i : integer;
begin
  for I := 0 to aList.Count - 1 do
    try
      deleteFile(alist[i]);
    except
    end;
end;

Procedure FillPossibleHardDisk(AList : TStrings);
Resourcestring
  strDisk = 'Disk';
Var
  i: integer;
  HDrive: THandle;

Begin
  AList.Clear;

  For i := 0 To 9 Do
  Begin
    //== Essaie d'ouvrire le disque physique i ==
    HDrive := CreateFile(PChar('\\.\PHYSICALDRIVE' + IntToStr(i))
      , GENERIC_READ
      , FILE_SHARE_READ Or FILE_SHARE_WRITE
      , Nil, OPEN_EXISTING, 0, 0);
    If HDrive <> INVALID_HANDLE_VALUE Then
    Begin
      //== On a reussi à ouvrir le disque physique.     ==
      //== Retrouve ses informations pour les affichers. ==
      Try
        AList.Add(GetLogicalDriveLetter(i));
      Finally
        CloseHandle(HDrive);
      End;
    End Else
    Begin
      //== Impossible d'ouvrire le disque physique i ...            ==
      //== Passe au suivant ==
    End;
  End;
End;



function NombreEnLettres(n : integer ; France : Boolean = True ) : ansiString;
Const
  unite   : array[1..19] of ansiString = ('un','deux','trois','quatre','cinq','six',
                                      'sept','huit','neuf','dix','onze','douze',
                                      'treize','quatorze','quinze','seize',
                                      'dix sept','dix huit','dix neuf');
  dizaineF: array[2.. 9] of ansiString = ('vingt','trente','quarante','cinquante',
                                     'soixante','','quatre-vingt','');
  dizaineB: array[2.. 9] of ansiString = ('vingt','trente','quarante','cinquante',
                                     'soixante','septante','octante','nonante');
  coefs   : array[0.. 3] of ansiString = ('cent','mille','million','milliard');
Var
  temp    : ansiString;
  c, d, u : Integer;
  coef    : Integer;
  i       : Integer;
  neg     : boolean;
Begin
  result := '';

  // Cas particulier de zéro
  If n = 0 then
  begin
    result := ' zero';
    exit;
  end;

  // Mémorisation du signe
  neg := n < 0;
  If neg then n := -n;

  coef:=0;
  Repeat
    // Récupération de l'unité du bloc de trois chiffres en cours
    u:=n mod 10; n:=n div 10;
    // Récupération de la dizaine du bloc de trois chiffres en cours
    d:=n mod 10; n:=n div 10;

    // Traitement des dizaines
    temp := '';
    // Passage sur la dizaine inférieure pour 10 à 19
    // et pour 70-79 90-99 dans le cas de la France
    If (d=1) Or ((d in [7,9])And France) then
    begin
      Dec(d);
      Inc(u,10);
    end;
    if d > 1 then
    begin
      If France Then
      Begin
        temp := ' ' + DizaineF[d];
        // Ajout du cas particulier de 'et' entre la dizaine et 1
        if (d < 8) and ((u = 1) or (u = 11)) then
          temp := temp + ' et';
      End Else
      Begin
        temp := ' ' + DizaineB[d];
        // Ajout du cas particulier de 'et' entre la dizaine et 1
        if (u = 1) then
          temp := temp + ' et';
      End;
    end;
    // ajout du texte de l'unité
    if u > 0 then temp := temp + ' ' + unite[u];
    // ajout du 's' à Quatre-vingt si rien ne suit
    If (result = '') and (d = 8) and (u = 0) and France then result := 's';
    result := temp + result;

    // Récupération de la centaine du bloc de trois chiffres en cours
    c := n mod 10; n := n div 10; {Récupère centaine}
    If c > 0 then
    begin
      temp := '';
      if c > 1 then temp := ' ' + unite[c] + temp;
      temp := temp + ' ' + coefs[0];
      // Traitement du cas particulier du 's' à cent si rien ne suit
      If (result = '') and (c > 1) then result := 's';
      result := temp + result;
    end;

    // Traitement du prochain groupe de 3 chiffres
    if n > 0 then
    begin
      Inc(coef);
      I := n mod 1000;
      If (i > 1) and (coef > 1) then result := 's' + result;
      If i > 0 then result := ' ' + coefs[coef] + result;
      // Traitement du cas particulier 'mille' ( non pas 'un mille' )
      If (i = 1) and (coef = 1) then Dec(n);
    end;
  until n = 0;
  result := Trim(result);

  // Ajout du signe en cas de besoin
  if neg then result := 'moins ' + result;
End;

function  Minimum( Val1, Val2, Cost: Integer): Integer;
begin
  Result := Cost;
  if Result > Val1 then
    Result := Val1;
  if Result > Val2 then
    Result := Val2;
end;

function FastLevensteinDistance( AText1: ansiString; AText2: ansiString; AMaxDistance: Integer): Integer;
var Matrix: array of Integer;
    Len1, Len2, i, j, ActualCost, NextCost, LastCost: Integer;
begin
  Len1 := Length( AText1);
  Len2 := Length( AText2);
  if Len1 = 0 then begin
      Result := Len2;
      Exit;
    end;
  if Len2 = 0 then begin
      Result := Len1;
      Exit;
    end;
  SetLength( Matrix, Len2 + 1);
  try
    LastCost := Len2;
    for j := 1 to Len2 - 1 do
      Matrix[ j] := j;
    for i := 1 to Len1 do begin
        LastCost := i;
        ActualCost := Len2;
        for j := 1 to Len2 do begin
            NextCost := Minimum( Matrix[ j] + 1, LastCost + 1, Matrix[ j - 1] + IfThen( AText1[ i] = AText2[ j], 0, 1));
            Matrix[ j - 1] := LastCost;
            LastCost := NextCost;
//            ActualCost := FastMin( ActualCost, LastCost);
            ActualCost := Min( ActualCost, LastCost);
          end;
        if ActualCost > AMaxDistance then begin
            Result := AMaxDistance + 1;
            Exit;
          end else
            Matrix[ Len2] := LastCost;
      end;
    Result := LastCost;
  finally
    SetLength( Matrix, 0);
  end;
end;

procedure InstallScreenSaver(const FileName: String);
begin
  { Set this screensaver as default screensaver and open the properties dialog}
  (*
  ShellExecute(Application.Handle, 'open', PChar('rundll32.exe'),
    PChar('desk.cpl,InstallScreenSaver ' + FileName), nil, SW_SHOWNORMAL);
*)

(*
procedure TForm1.FormCreate(Sender: TObject);
begin
  if ParamCount > 0 then
  begin
    if ParamStr(1) = '/c' then
    begin
      {start configuration form}
    end
    else
    begin
      if ParamStr(1) = '/s' then
      begin
        {start screensaver}
      end;
    end;
  end;
end;

  SendMessage(Handle, WM_SYSCOMMAND, SC_SCREENSAVE, 0);

*)


end;


initialization
  ApplicationID := '';
  RegistryKey := HKEY_CURRENT_USER;
  {initialize DefaultYear and DefaultMonth}
  SetDefaultYear;

  try
    RegisterClass (TCtnFont);
  except
  end;
end.

//------------------------------------------------------------------------------
class function TSliteModuleTool.GetClientComputer(): string;
begin
  if not GetClientComputerOfRemoteSession(Result) then
    Result := GetWindowsComputer();
end;

//------------------------------------------------------------------------------
class function TSliteModuleTool.GetClientComputerOfRemoteSession(out AClientComputer: string): Boolean;
// http://codeverge.com/embarcadero.delphi.non-tech/remote-desktop-question/1086940
const
  WTS_CURRENT_SERVER_HANDLE: THandle = 0;
  WTS_CURRENT_SESSION: DWORD = DWORD(-1);
type
  WTS_INFO_CLASS = (
    WTSInitialProgram, WTSApplicationName, WTSWorkingDirectory, WTSOEMId, WTSSessionId, WTSUserName, WTSWinStationName, WTSDomainName,
    WTSConnectState, WTSClientBuildNumber, WTSClientName, WTSClientDirectory, WTSClientProductId, WTSClientHardwareId, WTSClientAddress,
    WTSClientDisplay, WTSClientProtocolType, WTSIdleTime, WTSLogonTime, WTSIncomingBytes, WTSOutgoingBytes, WTSIncomingFrames, WTSOutgoingFrames,
    WTSClientInfo, WTSSessionInfo, WTSSessionInfoEx, WTSConfigInfo, WTSValidationInfo, WTSSessionAddressV4, WTSIsRemoteSession
  );
type
  TWTSQuerySessionInformationFunction = function(hServer: THandle; SessionId: DWORD; WTSInfoClass: WTS_INFO_CLASS; var ppBuffer: PChar; var pBytesReturned: DWORD): BOOL; stdcall;
  TWTSFreeMemoryProcedure = procedure(pMemory: Pointer); stdcall;
var
  LibHandle: HMODULE;
  WTSQuerySessionInformation: TWTSQuerySessionInformationFunction;
  WTSFreeMemory: TWTSFreeMemoryProcedure;
  Buffer: PChar;
  BytesReturned: DWORD;
begin
  Result := False;

  if IsRemoteSession() then
  begin
    LibHandle := LoadLibrary('wtsapi32.dll');
    if LibHandle <> 0 then
    begin
      try
        @WTSQuerySessionInformation := GetProcAddress(LibHandle, {$IFDEF UNICODE}'WTSQuerySessionInformationW'{$ELSE}'WTSQuerySessionInformationA'{$ENDIF});
        @WTSFreeMemory := GetProcAddress(LibHandle, 'WTSFreeMemory');

        if Assigned(WTSQuerySessionInformation) and Assigned(WTSFreeMemory) then
        begin
          if WTSQuerySessionInformation(WTS_CURRENT_SERVER_HANDLE, WTS_CURRENT_SESSION, WTSClientName, Buffer, BytesReturned) then
          begin
            try
              AClientComputer := Buffer;
              Result := True;
            finally
              WTSFreeMemory(Buffer);
            end;
          end;
        end;
      finally
        FreeLibrary(LibHandle);
      end;
    end;
  end;
end;

//------------------------------------------------------------------------------
class function TSliteModuleTool.GetWindowsSession(): string;
begin
  Result := GetCurrentUserName(NameUnknown);
end;

{* -----------------------------------------------------------------------------
la fonction GetCurrentUserName simplifie l'appel de GetUserName pour récupérer le nom de l'utilisateur courant
@return le nom de l'utilisateur courant
------------------------------------------------------------------------------ }
function GetCurrentUserName(NameFormat: TUserNameFormat = NameUnknown): string;
var
  AccountName: array[0..UNLEN] of WideChar;
  cbAccountName: DWORD;
  Secur32H: HMODULE;
  GetUserNameEx: function(NameFormat: TUserNameFormat; lpBuffer: PWideChar; var nSize: DWORD): BOOL; stdcall;
begin
  Result := '';
  cbAccountName := MAX_PATH;
  if NameFormat <> NameUnknown then
  begin
    Secur32H := LoadLibrary(Secur32);
    if Secur32H <> 0 then
    try
      GetUserNameEx := GetProcAddress(Secur32H, 'GetUserNameExW');
      if Assigned(GetUserNameEx) and GetUserNameEx(NameFormat, AccountName, cbAccountName) then
        Result := AccountName;
    finally
      FreeLibrary(Secur32H);
    end;
  end
  else
    if GetUserName(AccountName, cbAccountName) then
      Result := AccountName;
end;

//------------------------------------------------------------------------------
class function TSliteModuleTool.IsCitrix(ATransparentSeamlessModeActivated: PBoolean = nil; AIsRemotedSessionWithoutCitrix: PBoolean = nil): Boolean;
const
  WND_HOOK_CLASSNAME = 'Seamless Host Agent - Active Accessibility Hooking Window';
  WND_HOOK_CLASSTEXT = 'Agent de transparence hôte - Fenêtre de hook d''accessibilité active';
  WND_ICAATH_CLASSNAME = 'Seamless Host Agent - user mode support';
  WND_ICAATH_CLASSTEXT = 'Agent d''hôte transparent ICA';
  WND_SHELL_CLASSNAME = 'WFShell';
  WND_SHELL_CLASSTEXT = 'WFShell';
  WND_SHELLW_CLASSNAME = 'WFShellWnd';
  WND_SHELLW_CLASSTEXT = 'WFShellWindow';
  WND_ICACCS_CLASSNAME = 'ICA Control Channel support';
var
  RemotedSession, TransparentMode, CitrixFound: Boolean;
begin
  Result := False;

  RemotedSession := IsRemoteSession();
  if Assigned(AIsRemotedSessionWithoutCitrix) then
    AIsRemotedSessionWithoutCitrix^ := RemotedSession;

  if RemotedSession then
  begin
    // Si l'on détecte la transparence, c'est que c'est bien du Citrix
    TransparentMode := (FindWindow(WND_HOOK_CLASSNAME, WND_HOOK_CLASSTEXT) <> 0) or (FindWindow(WND_HOOK_CLASSNAME, nil) <> 0) or (FindWindow(nil, WND_HOOK_CLASSTEXT) <> 0);
    // On cherche toutes les autres fenêtres Citrix connue pour le moment
    CitrixFound := TransparentMode
      or (FindWindow(WND_SHELL_CLASSNAME, WND_SHELL_CLASSTEXT) <> 0) or (FindWindow(WND_SHELL_CLASSNAME, nil) <> 0) or (FindWindow(nil, WND_SHELL_CLASSTEXT) <> 0)
      or (FindWindow(WND_SHELLW_CLASSNAME, WND_SHELLW_CLASSTEXT) <> 0) or (FindWindow(WND_SHELLW_CLASSNAME, nil) <> 0) or (FindWindow(nil, WND_SHELLW_CLASSTEXT) <> 0)
      or (FindWindow(WND_ICACCS_CLASSNAME, nil) <> 0)
      or (FindWindow(WND_ICAATH_CLASSNAME, WND_ICAATH_CLASSTEXT) <> 0) or (FindWindow(WND_ICAATH_CLASSNAME, nil) <> 0) or (FindWindow(nil, WND_ICAATH_CLASSTEXT) <> 0);

    Result := CitrixFound;
    if CitrixFound and Assigned(ATransparentSeamlessModeActivated) then
      ATransparentSeamlessModeActivated^ := TransparentMode;
  end;
end;


//------------------------------------------------------------------------------
class function TSliteModuleTool.IsRemoteSession(): Boolean;
const
  TERMINAL_SERVER_KEY = 'SYSTEM\CurrentControlSet\Control\Terminal Server\';
  GLASS_SESSION_ID    = 'GlassSessionId';
var
  hRegKey: HKEY;
  dwGlassSessionId: DWORD;
  cbGlassSessionId: DWORD;
  dwCurrentSessionId: DWORD;
  dwType: DWORD;
begin
  if FSessionType = rsNone then
  begin
    if LongBool(GetSystemMetrics(SM_REMOTESESSION)) then
      FSessionType := rsRemoted;

    (* You should not use GetSystemMetrics(SM_REMOTESESSION) to determine
    if your application is running in a remote session in Windows 8 and later or Windows Server 2012 and later
    if the remote session may also be using the RemoteFX vGPU improvements to the Microsoft Remote Display Protocol (RDP).
    In this case, GetSystemMetrics(SM_REMOTESESSION) will identify the remote session as a local session.

    Your application can check the following registry key to determine whether the session is a remote session that uses RemoteFX vGPU.
    If a local session exists, this registry key provides the ID of the local session : HKEY_LOCAL_MACHINE\System\CurrentControlSet\Control\Terminal Server\GlassSessionId
    If the ID of the current session in which the application is running is the same as in the registry key, the application is running in a local session.
    Sessions identified as remote session in this way include remote sessions that use RemoteFX vGPU. *)
    if (FSessionType = rsNone) and CheckWin32Version(6, 2) then
    begin
      try
        if RegOpenKeyEx(HKEY_LOCAL_MACHINE, TERMINAL_SERVER_KEY, 0, KEY_READ, hRegKey) = ERROR_SUCCESS then
        begin
          cbGlassSessionId := SizeOf(dwGlassSessionId);

          if RegQueryValueEx(hRegKey, GLASS_SESSION_ID, nil, @dwType, PByte(@dwGlassSessionId), @cbGlassSessionId) = ERROR_SUCCESS then
            if ProcessIdToSessionId(GetCurrentProcessId(), &dwCurrentSessionId) then
              if dwCurrentSessionId <> dwGlassSessionId then
                FSessionType := rsRemoted;
        end;
      finally
        if hRegKey <> 0 then
          RegCloseKey(hRegKey);
      end;
    end;

    if FSessionType = rsNone then
      FSessionType := rsLocal;
  end;

  Result := FSessionType = rsRemoted;
end;

function PtInRgn(TestPolygon : array of TPoint; const P : TPoint): boolean; 
var 
  ToTheLeftofPoint, ToTheRightofPoint : byte; 
  np : integer; 
  OpenPolygon : boolean; 
  XIntersection : real; 
begin 
  ToTheLeftofPoint := 0; 
  ToTheRightofPoint := 0; 
  OpenPolygon := False; 

  {Prüfen ob das Polygon geschlossen ist} 
  {tests if the polygon is closed} 

  if not ((TestPolygon[0].X = TestPolygon[High(TestPolygon)].X) and 
    (TestPolygon[0].Y = TestPolygon[High(TestPolygon)].Y)) then 
    OpenPolygon := True; 

  {Tests für jedes Paar der Punkte, um zu sehen wenn die Seite zwischen 
   ihnen, die horizontale Linie schneidet, die TestPoint durchläuft} 
  {tests for each couple of points to see if the side between them 
   crosses the horizontal line going through TestPoint} 

  for np := 1 to High(TestPolygon) do 
    if ((TestPolygon[np - 1].Y <= P.Y) and 
      (TestPolygon[np].Y > P.Y)) or 
      ((TestPolygon[np - 1].Y > P.Y) and 
      (TestPolygon[np].Y <= P.Y)) 
      {Wenn es so ist}    {if it does} 
      then 
    begin 
      {berechnet die x Koordinate des Schnitts} 
      {computes the x coordinate of the intersection} 

      XIntersection := TestPolygon[np - 1].X + 
        ((TestPolygon[np].X - TestPolygon[np - 1].X) / 
        (TestPolygon[np].Y - TestPolygon[np - 1].Y)) * (P.Y - TestPolygon[np - 1].Y); 

      {Zähler entsprechend verringern} 
      {increments appropriate counter} 
      if XIntersection < P.X then Inc(ToTheLeftofPoint); 
      if XIntersection > P.X then Inc(ToTheRightofPoint); 
    end; 

  {Falls das Polygon offen ist, die letzte Seite testen} 
  {if the polygon is open, test for the last side} 

  if OpenPolygon then 
  begin 
    np := High(TestPolygon);  {Thanks to William Boyd - 03/06/2001} 
    if ((TestPolygon[np].Y <= P.Y) and 
      (TestPolygon[0].Y > P.Y)) or 
      ((TestPolygon[np].Y > P.Y) and 
      (TestPolygon[0].Y <= P.Y)) then 
    begin 
      XIntersection := TestPolygon[np].X + 
        ((TestPolygon[0].X - TestPolygon[np].X) / 
        (TestPolygon[0].Y - TestPolygon[np].Y)) * (P.Y - TestPolygon[np].Y); 

      if XIntersection < P.X then Inc(ToTheLeftofPoint); 
      if XIntersection > P.X then Inc(ToTheRightofPoint); 
    end; 
  end; 

  if (ToTheLeftofPoint mod 2 = 1) and (ToTheRightofPoint mod 2 = 1) then Result := True 
  else 
    Result := False; 
end; {PtInRgn} 

 
 This function performs a 2D convolution on an image. 
 It can be used for a very wide range of image processing operations 
 such as image smoothing, anti-aliasing, edge detection, 
 detail enhancment, etc. It is very fast. 
} 

uses 
  Graphics, Windows; 

type 
  TRGBTripleArray = array[0..10000] of TRGBTriple; 
  PRGBTripleArray = ^TRGBTripleArray; 

  T3x3FloatArray = array[0..2] of array[0..2] of Extended; 

implementation 

function Convolve(ABitmap: TBitmap; AMask: T3x3FloatArray; 
  ABias: Integer): TBitmap; 
var 
  LRow1, LRow2, LRow3, LRowOut: PRGBTripleArray; 
  LRow, LCol: integer; 
  LNewBlue, LNewGreen, LNewRed: Extended; 
  LCoef: Extended; 
begin 
  LCoef := 0; 
  for LRow := 0 to 2 do 
    for LCol := 0 to 2 do 
      LCoef := LCoef + AMask[LCol, LRow]; 
  if LCoef = 0 then LCoef := 1; 

  Result := TBitmap.Create; 

  Result.Width := ABitmap.Width - 2; 
  Result.Height := ABitmap.Height - 2; 
  Result.PixelFormat := pf24bit; 

  LRow2 := ABitmap.ScanLine[0]; 
  LRow3 := ABitmap.ScanLine[1]; 

  for LRow := 1 to ABitmap.Height - 2 do  
  begin 
    LRow1 := LRow2; 
    LRow2 := LRow3; 
    LRow3 := ABitmap.ScanLine[LRow + 1]; 

    LRowOut := Result.ScanLine[LRow - 1]; 

    for LCol := 1 to ABitmap.Width - 2 do  
    begin 
      LNewBlue := 
        (LRow1[LCol - 1].rgbtBlue * AMask[0,0]) + (LRow1[LCol].rgbtBlue * AMask[1,0]) + 
        (LRow1[LCol + 1].rgbtBlue * AMask[2,0]) + 
        (LRow2[LCol - 1].rgbtBlue * AMask[0,1]) + (LRow2[LCol].rgbtBlue * AMask[1,1]) + 
        (LRow2[LCol + 1].rgbtBlue * AMask[2,1]) + 
        (LRow3[LCol - 1].rgbtBlue * AMask[0,2]) + (LRow3[LCol].rgbtBlue * AMask[1,2]) + 
        (LRow3[LCol + 1].rgbtBlue * AMask[2,2]); 
      LNewBlue := (LNewBlue / LCoef) + ABias; 
      if LNewBlue > 255 then 
        LNewBlue := 255; 
      if LNewBlue < 0 then 
        LNewBlue := 0; 

      LNewGreen := 
        (LRow1[LCol - 1].rgbtGreen * AMask[0,0]) + (LRow1[LCol].rgbtGreen * AMask[1,0]) + 
        (LRow1[LCol + 1].rgbtGreen * AMask[2,0]) + 
        (LRow2[LCol - 1].rgbtGreen * AMask[0,1]) + (LRow2[LCol].rgbtGreen * AMask[1,1]) + 
        (LRow2[LCol + 1].rgbtGreen * AMask[2,1]) + 
        (LRow3[LCol - 1].rgbtGreen * AMask[0,2]) + (LRow3[LCol].rgbtGreen * AMask[1,2]) + 
        (LRow3[LCol + 1].rgbtGreen * AMask[2,2]); 
      LNewGreen := (LNewGreen / LCoef) + ABias; 
      if LNewGreen > 255 then 
        LNewGreen := 255; 
      if LNewGreen < 0 then 
        LNewGreen := 0; 

      LNewRed := 
        (LRow1[LCol - 1].rgbtRed * AMask[0,0]) + (LRow1[LCol].rgbtRed * AMask[1,0]) 
        + (LRow1[LCol + 1].rgbtRed * AMask[2,0]) + 
        (LRow2[LCol - 1].rgbtRed * AMask[0,1]) + (LRow2[LCol].rgbtRed * AMask[1,1]) 
        + (LRow2[LCol + 1].rgbtRed * AMask[2,1]) + 
        (LRow3[LCol - 1].rgbtRed * AMask[0,2]) + (LRow3[LCol].rgbtRed * AMask[1,2]) 
        + (LRow3[LCol + 1].rgbtRed * AMask[2,2]); 
      LNewRed := (LNewRed / LCoef) + ABias; 
      if LNewRed > 255 then 
        LNewRed := 255; 
      if LNewRed < 0 then 
        LNewRed := 0; 

      LRowOut[LCol - 1].rgbtBlue  := trunc(LNewBlue); 
      LRowOut[LCol - 1].rgbtGreen := trunc(LNewGreen); 
      LRowOut[LCol - 1].rgbtRed   := trunc(LNewRed); 
    end; 
  end; 
end; 

// example use 
// edge detection 
procedure TForm1.Button1Click(Sender: TObject); 
var 
  LMask: T3x3FloatArray; 
begin 
  LMask[0,0] := -1; 
  LMask[1,0] := -1; 
  LMask[2,0] := -1; 
  LMask[0,1] := -1; 
  LMask[1,1] := 8; 
  LMask[2,1] := -1; 
  LMask[0,2] := -1; 
  LMask[1,2] := -1; 
  LMask[2,2] := -1; 
  Image1.Picture.Bitmap := Convolve(Image1.Picture.Bitmap, LMask, 0); 
end; 

// Do the actual encryption of the message inside the picture. 
procedure TForm1.btnEncryptClick(Sender: TObject); 
var 
  x, y, i, j: Integer; 
  PixelData: TColor; 
  CharMask, CharData: Byte; 
begin 
  // Assign the original picture to both the target encrypted image 
  // and delta image. Also make sure thier resolution is sufficient to 
  // indicate the change in the LSB. 
  imgTarget.Picture.Assign(imgOrig.Picture); 
  imgDelta.Picture.Assign(imgOrig.Picture); 
  imgTarget.Picture.Bitmap.PixelFormat := pf32bit; 
  imgDelta.Picture.Bitmap.PixelFormat := pf32bit; 
  x := 0; 
  y := 0; 
  // The letter 'c' is identified by the binary representation of '10000011' 
  // for each '1' in this number change the current pixel's LSB value. 
  with imgTarget.Picture.Bitmap do 
    for i := 1 to Length(sourceMessage.Text) do 
    begin 
      CharMask := $80; 
      // 8 bytes for every letter to be encrypted. 
      for j := 1 to 8 do 
      begin 
        // See if the current byte in the character is either '1' or '0'. 
        CharData := Byte(sourceMessage.Text[i]) and CharMask; 
        //Data is not zero - change the LSB of the current pixel. 
        if (CharData <> 0) then 
        begin 
          // Xor the LSB value - hence change its value. 
          PixelData := Canvas.Pixels[x, y] xor $1; 
          // Store the changed pixel color back in the Pixels array. 
          Canvas.Pixels[x, y] := PixelData; 
        end; 

        // Move to the next pixel. 
        x := (x + 1) mod Width; 
        if (x = 0) then 
        begin 
          Inc(y); 
        end; 
        // Move the mask to be applied to the current character to the 
        // right, hence will now examine the next bit in the binary 
        // representation of the current letter to be encrypted. 
        CharMask := CharMask shr 1; 
      end; 
    end; 
  // Show the difference in the Delta image. 
  for y := 0 to imgOrig.Picture.Bitmap.Height -1 do 
    for x := 0 to imgOrig.Picture.Bitmap.Width -1 do 
      // Check for difference, the difference will show in the LSB of every 
      // pixel in the original and target images. 
      if (imgOrig.Picture.Bitmap.Canvas.Pixels[x, y] <> 
        imgTarget.Picture.Bitmap.Canvas.Pixels[x, y]) then 
        imgDelta.Picture.Bitmap.Canvas.Pixels[x, y] := clYellow; 
end; 


// Decryption ( by Lemy ) 
procedure TForm1.btnDecryptClick(Sender: TObject); 
Var 
  x, y: integer; 
  mask, ch: byte; 
begin 
  sourceMessage.Clear; 
  mask := $80; 
  ch := 0; 
  for y := 0 to imgOrig.Picture.Bitmap.Height -1 do 
  begin 
    for x := 0 to imgOrig.Picture.Bitmap.Width -1 do 
    begin 
      // if the pixel is different then set related bit 
      if (imgOrig.Picture.Bitmap.Canvas.Pixels[x, y] <> 
      imgTarget.Picture.Bitmap.Canvas.Pixels[x, y]) then 
        ch := ch or mask; 
      // shift the bit to the rigtht 
      mask := mask shr 1; 
      // if the mask is 0 then the dexryption of a char is completed 
      // so add to the Text and rest the highest bit 
      if mask = 0 Then 
      begin 
        sourceMessage.Text := sourceMessage.Text + char(ch); 
        mask := $80; 
        ch := 0; 
      end; 
    end; 
  end; 
end; 

// By implementing Interface we can set the cursor without restore it in the end. 
// Example: In convensional way... 
var 
  Cur: TCursor; 
begin 
  Cur := Screen.Cursor; 
  Screen.Cursor := crSQLWait;
  //do coding here 
  //What happend is that if your code did not finish, the screen cursor will 
  //remain as crSQLWait.. even with try..finally block (sometimes) 
  Screen.Cursor := Cur; 
end; 

// By using interface, we can implement as follows 
type 
  ImyCursor = interface 
    [(GUID - Ctrl - Shift - G)] 
  end; 
  TmyCursor = class(TInterfacedObjects, ImyCursor); 
  private 
  FCursor: TCursor; 
  public 
constructor Create; 
  destructor Destroy; override; 
    end; 

implementation 

TmyCursor.Create; 

begin 
  FCursor := Screen.Cursor; 
end; 

TmyCursor.Destroy; 

begin 
  Screen.Cursor := FCursor; 
  inherited; 
end; 

procedure....var 
  C: ImyCursor; 
begin 
  C := TmyCursor.Create; 
  Screen.Curosr := crSQLWait; // whatever cursor you like 
  // Do coding here without worring to free it. 
  // Screen Cursor will restore when the TMyCursor object get out of scope. 
end;

