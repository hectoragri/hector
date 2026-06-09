{ 21/03/2016 21:16:57 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/01/2011 23:07:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecIar50Lib;

interface

uses
{$ifndef android}
  Windows, Messages,
  Graphics, Controls, Forms, Dialogs,
  DB, StdCtrls,
{$else}
{$endif}
  SysUtils, Classes,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECIAR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdRecord : longint;
    fIdUsage : longint;
    FNumParcelle : word;
    procedure SetIdentObj (value : String);
    procedure SetNumParcelle (value : word);
    procedure setIdUsage(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property NumParcelle : word read FNumParcelle write SetNumParcelle;
    Property IdUsage : longint read FIdUsage write setIdUsage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
//    Property _04_IdUsage : longint read FIdUsage write setIdUsage;
    Property _06_IdRecord : longint read FIdRecord write FIdRecord;
    Property _08_NumParcelle : word read FNumParcelle write SetNumParcelle;
  public
    function GetNomFromIdentObj (value : String) : String;
  end;


  (* Classe composant *)
type
  TCtnHECIAR50 = class(TCustCtnHECIAR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName:String; override;
    function GetAliasDatabase:String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
    property OnAfterLoad;
  end;


  TCustCtnHECIAR50_usage = class(TCustCtnHECIAR50)
  private
    { Déclarations privées }
    fIdUsage : longint;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdUsage : longint read FIdUsage write setIdUsage;
  published
    { Déclarations publiées }
    Property _04_IdUsage : longint read FIdUsage write setIdUsage;
  public
  end;


  (* Classe composant *)
type
  TCtnHECIAR50_usage = class(TCustCtnHECIAR50_usage)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
    property OnAfterLoad;
  end;


procedure Register;

implementation

uses
  CtnConsts,
{$ifndef android}
  CtnDBTools,
{$else}
{$endif}
  IDDictios,
  CtnHecPar50Lib;

constructor TCustCtnHECIAR50_usage.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;



procedure TCtnHecIAR50_usage.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPar50.CreateWithDataset (self);
       CtnList.CtnDetail.CtnMasterFields := 'IdentObjEx;identobjpar;idusage';
       CtnList.CtnDetail.LinkFieldbyName := true;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECIAR50_usage.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIAR50_usage;
end;


constructor TCustCtnHECIAR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

procedure TCustCtnHECIAR50.SetIdentObj (value : String);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECIAR50.setIdUsage(const Value: Integer);
begin
  if FIdUsage <> Value then Modified := true;
  FIdUsage := value;
end;

procedure TCustCtnHECIAR50.SetNumParcelle (value : word);
begin
  if not Modified then
     if FNumParcelle <> Value then Modified := true;
  FNumParcelle := value;
end;

function TCustCtnHECIAR50.GetNomFromIdentObj (value : String) : String;
var
  i : integer;
  st : String;

begin
  Result := '';
  if not Assigned (CtnList) then exit;
  for i := 0 to CtnList.Count -1 do
  begin
    St := TCustCtnHecPar50(CtnList.ObjectItems [i]).Nom;
    if  St = Value then
       begin
         Result := St;
         break;
       end;
  end;
end;

class procedure TCustCtnHECIAR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NumParcelle') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('idusage') do
   begin
     Visible := false;
   end;
end;

function TCtnHECIAR50.GetTableName: String;
begin
  Result := 'HECIAR50';
end;

function TCtnHECIAR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecIAR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPar50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECIAR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIAR50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECIAR50,TCtnHECIAR50_usage]);
end;

{ TCustCtnHECIAR50_usage }


Initialization
  try
    RegisterClasses([TCustCtnHECIAR50,TCtnHECIAR50,TCustCtnHECIAR50_usage,TCtnHECIAR50_usage]);
  except
  end;
end.
