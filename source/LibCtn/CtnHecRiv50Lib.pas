{ 17/01/2011 23:07:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 21/04/2004 14:47:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:05:59 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:05:33 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
(*
CREATE TABLE HECRIV50 (
  IDENTOBJ VARCHAR(8),
  IDRECORD INTEGER,
  IDOBJFACTEUR SMALLINT,
  IDOBJNIVEAU SMALLINT,
  CORRESNIVEAU SMALLINT,
  UTILE VARCHAR(1)
)
/*  Index PRIMARY_HECRIV50  */
CREATE UNIQUE ASCENDING INDEX PRIMARY_HECRIV50 ON HECRIV50 (IDENTOBJ, IDRECORD, IDOBJFACTEUR, IDOBJNIVEAU)
*)
unit CtnHecRiv50lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECRiv50 = class;
  TMasterCtnHECRiv50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FIdObjEssai : AnsiString;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetIdObjEssai(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdObjEssai : AnsiString read FIdObjEssai write SetIdObjEssai;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
//    Property _02_IdObjEssai : AnsiString read FIdObjEssai write SetIdObjEssai;
  public
    function GetNiveauUtile (IdObjFact,IdObjNiv : integer) : TCustCtnHecRiv50;
  end;

  TCustCtnHECRiv50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjEssai : AnsiString;
    FIdObjFacteur : word;
    FIdObjNiveau : word;
    FIdRecord : longint;
    FCorresNiveau : word;
    FUtile : Boolean;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetUtile(Value:boolean);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
    Property IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property CorresNiveau : word read FCorresNiveau write FCorresNiveau;
    Property Utile : Boolean read FUtile write SetUtile;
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
//    Property _03_IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
    Property _04_IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property _05_IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property _07_CorresNiveau : word read FCorresNiveau write FCorresNiveau;
    Property _08_Utile : Boolean read FUtile write SetUtile;
  public
  end;


  (* Classe composant *)
type
  TCtnHECRIV50 = class(TCustCtnHECRIV50)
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
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,CtnConsts;

constructor TMasterCtnHECRIV50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount:=2;
end;

class procedure TMasterCtnHECRIV50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TMasterCtnHECRIV50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TMasterCtnHECRIV50.SetIdObjEssai(Value: AnsiString);
begin
  if FIdObjEssai <> value then Modified := true;
  FIdObjEssai := value;
end;

procedure TMasterCtnHECRIV50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecRIV50.CreateWithDataset (self);
//       CtnDetail.CtnMasterFields := 'Identobj:identobj;idobjessai:idobjessai;';
//       CtnList.CtnDetail.CtnMasterFields := 'Identobj:identobj;idrecord:idrecord;';
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := True;
     end;
  inherited SetCreateCtnLink (value);
end;

function TMasterCtnHECRIV50.GetNiveauUtile (IdObjFact,IdObjNiv : integer) : TCustCtnHecRiv50;
var
  i : integer;
  Obj : TCustCtnHecRiv50;

begin
  Result := nil;
  for i := 0 to CountElement -1 do
  begin
    Obj := ObjectItems [i] as TCustCtnHecRiv50;
    if (Obj.IdObjFacteur = IdObjFact ) and (Obj.IdObjNiveau = IdObjNiv) then
       begin
         Result := Obj;
         Break;
       end;
  end;
end;

constructor TCustCtnHECRIV50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 4;
end;

class procedure TCustCtnHECRIV50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjFacteur') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdObjNiveau') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('CorresNiveau') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Utile') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECRIV50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Procedure TCustCtnHECRIV50.SetUtile(Value:boolean);
begin
  if FUtile <> value then Modified := true;
  FUtile := value;
end;

procedure TCustCtnHECRIV50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECRIV50.GetTableName : String;
begin
  Result := 'HECRIV50';
end;

function TCtnHecRIV50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECRIV50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRIV50;
end;

procedure Register;
begin
//  RegisterComponents('Heobject',[TMasterCtnHECRIV50,TCtnHECRIV50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECRIV50,TCustCtnHECRIV50,TCtnHECRIV50]);
  except
  end;
end.
