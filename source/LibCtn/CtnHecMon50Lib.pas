{ 14/07/2016 16:07:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/07/2016 22:58:13 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/07/2016 00:47:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/01/2011 23:07:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 18/03/2002 18:10:19 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:09:59 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecMon50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  ObjetsEssaiLib,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMON50 = class;
  TCtnHECMON50 = class;
  TMasterCtnHECMON50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FNombreElement   : word;
    FLigne : byte;
    FColonne : byte;
    procedure SetIdentObj (value : AnsiString);
    function AtIdRecord (Index : longint) : TCustCtnHecMon50;
    function GetObservations (Cle : longint) : TObservationsEssai;
  protected
    procedure SetModified (value : boolean); override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure Store; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    procedure SetNombreElement (nombreElement : word);
    function IndexIdRecord (Index : longint) : integer;
    function ListeTableauValeurDonnee : TCtnHecMon50;
    property Observations [Cle : longint] : TObservationsEssai read GetObservations;
    procedure SetLigneColonne (Lig,Col : byte);
  published
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
  end;

  TCustCtnHECMON50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FTabValeurDonnee : TCtnBlobField;
    FIdVersion : longint;
    FDateModification : TDate;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property TabValeurDonnee : TCtnBlobField read FTabValeurDonnee write FTabValeurDonnee;
    Property IdVersion : longint read FIdVersion write FIdVersion;
    Property DateModification : TDate read FDateModification write FDateModification;
  published
    { Déclarations publiées }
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
    Property _03_TabValeurDonnee : TCtnBlobField read FTabValeurDonnee write FTabValeurDonnee;
  private
    FObservations : TObservationsEssai;
    function GetObservations : TObservationsEssai;
  public
    function CreateObservations (aNbLig,aNbCol : integer) : TObservationsEssai;
    Property Observations : TObservationsEssai read GetObservations;
    procedure StoreObservations;
  end;


  (* Classe composant *)
  TCtnHECMON50 = class(TCustCtnHECMON50)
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
    function AtIdRecord (Index : longint) : TCustCtnHecMon50;
  public
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,CtnConsts;

constructor TMasterCtnHECMON50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

class procedure TMasterCtnHECMON50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TMasterCtnHecMon50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecMon50.CreateWithDataset (Self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := True;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECMON50.SetModified (value : boolean);
begin
  inherited SetModified (value);
//  ListeTableauValeurDonnee.SetModified (value);
end;

procedure TMasterCtnHECMON50.SetIdentobj (Value : AnsiString);
begin
  if Value = FIdentObj then exit;
  Modified := true;
  FIdentObj := Value;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        with CtnList.CtnDetail as TCtnHecMon50 do SetIdentobj (value);
end;

function TMasterCtnHECMON50.ListeTableauValeurDonnee : TCtnHecMon50;
begin
  Result := nil;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        Result := CtnList.CtnDetail as TCtnHecMon50;
end;

function TMasterCtnHECMON50.GetObservations (Cle : longint) : TObservationsEssai;
var
  TabTmp : TCustCtnHecMon50;

begin
  TabTmp := AtIdRecord(Cle);
  if TabTmp = nil then
     begin
       TabTmp := LCreateAndAddCtnObject as TCustCtnHecMon50;
       TabTmp.IdentObj := IdentObj;
       TabTmp.IdRecord := Cle;
       TabTmp.Observations.Doinit := true;
     end;
  Result := TabTmp.Observations;
end;

function TMasterCtnHECMON50.AtIdRecord (Index : longint) : TCustctnHecMon50;
begin
  Result := ListeTableauValeurDonnee.AtIdRecord (index);
end;

function TMasterCtnHECMON50.IndexIdRecord (Index : longint) : integer;
begin
  Result := ListeTableauValeurDonnee.IndexIdRecord (index);
end;

procedure TMasterCtnHECMON50.SetNombreElement (nombreElement : word);
begin
  FNombreElement := nombreElement;
end;

procedure TMasterCtnHECMON50.SetLigneColonne (Lig,Col : byte);
begin
  FLigne := Lig;
  FColonne := Col;
end;

procedure TMasterCtnHECMON50.Store;
var
  i : integer;
//  Obs : TObservationsEssai;
  Obj : TCustCtnHecMon50;

begin
  for i := 0 to CountElement-1 do
  begin
    Obj := ObjectItems [i] as TCustCtnHecMon50;
    obj.StoreObservations;

(*
    Obs := Obj.FObservations;
    if Assigned (Obs) then
       if Obs.Modified then
          begin
            Obs.SavetoStream (Obj.FTabValeurDonnee.Memory);
            Obj.Modified := true;
          end;
*)
  end;
  inherited Store;
end;

constructor TCustCtnHECMON50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  FTabValeurDonnee := TCtnBlobField.Create;
//  Attribute ('TabValeurDonnee').Blob := FTabValeurDonnee;
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 2;
end;

destructor TCustCtnHecMon50.Destroy;
begin
  if Assigned (FObservations) then
     FObservations.Free;
  inherited Destroy;
end;

class procedure TCustCtnHECMON50.SetupFieldsProperties;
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

procedure TCustCtnHECMON50.StoreObservations;
begin
  if Assigned (FObservations) then
     if FObservations.Modified then
        begin
          FObservations.SavetoStream (FTabValeurDonnee.Memory);
          Modified := true;
        end;
end;

procedure TCustCtnHECMON50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnHECMON50.GetObservations : TObservationsEssai;
begin
  if not Assigned (FObservations) then
     begin
       if CtnParentList.CtnMaster is TMasterCtnHecMon50 then
          with CtnParentList.CtnMaster as TMasterCtnHecMon50 do
          begin
            CreateObservations (FLigne,FColonne);
          end;
     end;
  Result := FObservations;
end;

function TCustCtnHECMON50.CreateObservations (aNbLig,aNbCol : integer) : TObservationsEssai;
begin
  if not Assigned (FObservations) then
     begin
       FObservations := TObservationsEssai.Create (aNbLig,aNbCol);
       FObservations.LoadFromStream (FTabValeurDonnee.Memory);
     end;
  Result := FObservations;
end;

procedure TCustCtnHECMON50.SetIdentObj (value : AnsiString);
begin
  if FIdentobj <> Value then Modified := true;
  FIdentobj := value;
end;

function TCtnHECMON50.GetTableName : String;
begin
  Result := 'HECMON50';
end;

function TCtnHECMon50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMON50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMON50;
end;


function TCtnHECMON50.AtIdRecord (Index : longint) : TCustCtnHECMON50;
var
  i : integer;

  function ChercheIdRecord (item : TCustCtnHECMON50) : boolean; far;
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
   if ChercheIdRecord (CtnParentList.ObjectItems [i] as TCustctnHecMon50) then
     begin
       Result := CtnParentList.ObjectItems [i] as TCustCtnHecMon50;
       Break;
     end;
end;

function TCtnHECMON50.IndexIdRecord (Index : longint) : integer;
var
  Id : integer;
  i : integer;


  function ChercheIdRecord (item : TCustCtnHECMON50) : boolean; far;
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
  if not Assigned (CtnParentList) then exit;
  for i := 1 to CtnParentList.Count-1 do
  if ChercheIdRecord (CtnParentList.Objectitems [i] as TCustctnHecMon50) then
     begin
       Result := Id;
       Break;
     end;
end;

procedure Register;
begin
//  RegisterComponents('Heobject',[TCtnHECMON50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECMON50,TCustCtnHECMON50,TCtnHECMON50]);
  except
  end;
end.
