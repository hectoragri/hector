{ 17/01/2011 23:06:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 18/03/2002 18:09:43 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:09:19 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecDon50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  HeCtn,CtnHecMon50Lib,CtnHecDon_detailLib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDON50 = class;
  TCtnHECDON50 = class;
  TMasterCtnHECDON50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FNombreElement   : word;
    procedure SetIdentObj (value : AnsiString);
  protected
    procedure SetModified (value : boolean); override;
    procedure SetCreateCtnLink (value : boolean); override;
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    function IndexIdRecord (Index : longint) : integer;
    function AtIdRecord (Index : longint) : TCustCtnHecDon50;
    procedure SetNombreElement (nombreElement : word);
    function ListeTableauValeurDonnee : TCtnHecDon50;
    function Observations : TMasterCtnHecMON50;
  published
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
  end;

  TCustCtnHECDON50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FTabValeurDonnee : TCtnArrayOfReal48Field;
    FIdVersion : longint;
    FDateModification : TDate;
    fTypeValeur : integer;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property TabValeurDonnee : TCtnArrayOfReal48Field read FTabValeurDonnee write FTabValeurDonnee;
    Property IdVersion : longint read FIdVersion write FIdVersion;
    Property DateModification : TDate read FDateModification write FDateModification;
    Property TypeValeur : integer read FTypeValeur write FTypeValeur;
  published
    { Déclarations publiées }
    property Active;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_TabValeurDonnee : TCtnArrayofReal48Field read FTabValeurDonnee write FTabValeurDonnee;
    Property _05_TypeValeur : integer read FTypeValeur write FTypeValeur;
  public
    function DonneesParcelle : TMasterCtnHecDon_Detail;
    procedure store; override;
    procedure Load; override;
    procedure suppress; override;
  end;


  (* Classe composant *)
  TCtnHECDON50 = class(TCustCtnHECDON50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
        function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  private
    function IndexIdRecord (Index : longint) : integer;
    function AtIdRecord (Index : longint) : TCustCtnHecDon50;
  public
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,CtnConsts;

constructor TMasterCtnHECDON50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

class procedure TMasterCtnHECDON50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TMasterCtnHecDon50.SetCreateCtnNodes (value : boolean);
begin
  if Value then
     begin
//       InsertNode (TMasterCtnHecMon50.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

function TMasterCtnHecDon50.Observations : TMasterCtnHecMON50;
begin
  Result := GetNodeByClassName (TMasterCtnHecMon50.ClassName) as TMasterCtnHecMon50;
end;

procedure TMasterCtnHecDon50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDon50.CreateWithDataset (Self);
       CtnList.CtnDetail.LinkFieldbyName := False;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECDON50.SetModified (value : boolean);
begin
  inherited SetModified (value);
//  ListeTableauValeurDonnee.SetModified (value);
end;

procedure TMasterCtnHECDON50.SetIdentobj (Value : AnsiString);
begin
  if Value = FIdentObj then exit;
  Modified := true;
  FIdentObj := Value;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        with CtnList.CtnDetail as TCtnHecDon50 do SetIdentobj (value);
end;

function TMasterCtnHECDON50.ListeTableauValeurDonnee : TCtnHecDon50;
begin
  Result := nil;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        Result := CtnList.CtnDetail as TCtnHecDon50;
end;

function TMasterCtnHECDON50.AtIdRecord (Index : longint) : TCustctnHecdon50;
begin
  Result := ListeTableauValeurDonnee.AtIdRecord (index);
end;

function TMasterCtnHECDON50.IndexIdRecord (Index : longint) : integer;
begin
  Result := ListeTableauValeurDonnee.IndexIdRecord (index);
end;

procedure TMasterCtnHECDON50.SetNombreElement (nombreElement : word);
begin
  FNombreElement := nombreElement;
end;

constructor TCustCtnHECDON50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECDON50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('TabValeurDonnee') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECDON50.store;
begin
  inherited Store;

end;

procedure TCustCtnHECDON50.suppress;
begin
  inherited suppress;
end;

procedure TCustCtnHECDON50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECDON50.DonneesParcelle: TMasterCtnHecDon_Detail;
begin
  Result := GetNodeByClassName (TMasterCtnHecDon_detail.ClassName) as TMasterCtnHecDon_detail;
  if Result = nil then
     begin
       Result := InsertNode (TMasterCtnHecDon_detail.CreateWithDataset (self)) as TMasterCtnHecDon_detail;
       Result.CreateCtnLink := true;
     end;
end;

procedure TCustCtnHECDON50.Load;
begin
  inherited Load;
end;

procedure TCustCtnHECDON50.SetIdentObj (value : AnsiString);
var
  i : integer;

begin
  if FIdentobj = Value then exit;
  Modified := true;
  FIdentobj := value;
(*
  if ClassType = TCtnHecDon50 then
     if Assigned (CtnParentList) then
        for i := 0 to CtnParentlist.count-1 do
          with CtnParentlist.ObjectItems [i] as TCustCtnHecDon50 do
           Identobj := Value;
*)
end;

function TCtnHECDON50.GetTableName : String;
begin
  Result := 'HECDON50';
end;

function TCtnHECDon50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDON50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDON50;
end;


function TCtnHECDON50.AtIdRecord (Index : longint) : TCustCtnHECDON50;
var
  i : integer;

  function ChercheIdRecord (item : TCustCtnHECDON50) : boolean; far;
  begin
    with item do
      if FIdRecord = index then
         ChercheIdRecord := true
       else
         ChercheIdRecord := false;
  end;

begin
  Result := nil;
  for i := 0 to CtnParentList.Count-1 do
   if ChercheIdRecord (CtnParentList.ObjectItems [i] as TCustctnHecDon50) then
     begin
       Result := CtnParentList.ObjectItems [i] as TCustCtnHecDon50;
       Break;
     end;
end;

function TCtnHECDON50.IndexIdRecord (Index : longint) : integer;
var
  Id : integer;
  i : integer;


  function ChercheIdRecord (item : TCustCtnHECDON50) : boolean; far;
  begin
    with item do
      if FIdRecord = index then
         ChercheIdRecord := true
       else
         ChercheIdRecord := false;
    inc (Id);
  end;

begin
  Id := 0;
  Result := 0;
  if not Assigned (CtnPArentList) then exit;
  for i := 1 to CtnParentList.Count-1 do
  if ChercheIdRecord (CtnParentList.Objectitems [i] as TCustctnHecDon50) then
     begin
       Result := Id;
       Break;
     end;
end;

procedure Register;
begin
//  RegisterComponents('Heobject',[TCtnHECDON50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECDON50,TCustCtnHECDON50,TCtnHECDON50]);
  except
  end;
end.
