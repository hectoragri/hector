{ 17/01/2011 23:08:08 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/04/2005 17:36:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/01/2004 15:24:14 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecTbr50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTBR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdentObjEx : AnsiString;
    FIdRecord : longint;
    FDateHiver : TDate;
    FHumPoidsSec : word;
    Procedure SetIdentObj(Value:AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateHiver : TDate read FDateHiver write FDateHiver;
    Property HumPoidsSec : word read FHumPoidsSec write FHumPoidsSec;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_DateHiver : TDate read FDateHiver write FDateHiver;
    Property _05_HumPoidsSec : word read FHumPoidsSec write FHumPoidsSec;
  public
    function ParametreCalcul (NumParam : word) : real;
    function ParametreCalculId (idParam,idElem : longint) : real;
    function AvantHiver (valeur : TDate) : boolean;
  end;


  (* Classe composant *)
type
  TCtnHECTBR50 = class(TCustCtnHECTBR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnSysTools,CtnDBTools,IDDictios,CtnHecRbr50Lib;

constructor TCustCtnHECTBR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
end;

procedure TCustCtnHECTBR50.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECTBR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdentObjEx') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DateHiver') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('HumPoidsSec') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECTBR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECTBR50.ParametreCalcul (NumParam : word) : real;
var
  i : integer;

  function Param (item : TCustCtnHecRBR50) : boolean; far;
  begin
    Param := false;
    with Item do
      if IdObj = numParam then
         Param := true;
  end;

begin
  Result := -1;
  for i := 0 to CountElement -1 do
    if Param(ObjectItems [i] as TCustCtnHecRBR50) then
       begin
         Result := (ObjectItems [i] as TCustCtnHecRBR50).Valeur;
         Break;
       end;
end;

function TCustCtnHECTBR50.ParametreCalculId (idParam,idElem : longint) : real;
var
  i : integer;

  function Param (item : TCustCtnHecRBR50) : boolean; far;
  begin
    Result := false;
    with Item do
     if IdParametre = IdParam then
        if IdElement = IdElem then
           Result := true;
  end;

begin
  Result := -1;
  for i := 0 to CountElement -1 do
    if Param(ObjectItems [i] as TCustCtnHecRBR50) then
       begin
         Result := (ObjectItems [i] as TCustCtnHecRBR50).Valeur;
         Break;
       end;
end;

function TCustCtnHECTBR50.AvantHiver (valeur : TDate) : boolean;
begin
  if valeur < StrToDate('31/12/'+ YearToString (Today)) then
     AvantHiver := true
   else
     AvantHiver := false;
end;

function TCtnHECTBR50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_local;
end;

function TCtnHECTBR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTBR50;
end;

function TCtnHECTBR50.GetTablename: String;
begin
  Result:= 'HECTBR50';
end;

procedure TCtnHecTBR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecRbr50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTBR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTBR50,TCtnHECTBR50]);
  except
  end;
end.
