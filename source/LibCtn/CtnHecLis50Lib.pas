{ 17/01/2011 23:07:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:13:17 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:08:46 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:08:27 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecLis50lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECLIS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjEssai_new : integer;
    FIdObjEssai : AnsiString;
    FIdRecord : longint;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetIdObjEssai(Value:AnsiString);
    Procedure SetIdObjEssai_new(Value:integer);
    Procedure SetIdRecord(Value:longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjEssai_new : integer read FIdObjEssai_new write SetIdObjEssai_new;
    Property IdObjEssai : AnsiString read FIdObjEssai write SetIdObjEssai;
    Property IdRecord : longint read FIdRecord write SetIdRecord;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _03_IdObjEssai_new : integer read FIdObjEssai_new write SetIdObjEssai_new;
    Property _06_IdObjEssai : AnsiString read FIdObjEssai write SetIdObjEssai;
    Property _08_IdRecord : longint read FIdRecord write SetIdRecord;
  end;

  TCustCtnHECLIS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjEssai : AnsiString;
    FOrdre : word;
    FIdRecord : longint;
    FIdRecordDonnee : longint;
    FCleFichier : word;
    FIdTypeDonnee : longint;
    fIdVersion : longint;
    fUtile : boolean;
    FIdObjEssai_new : integer;
    Procedure SetIdentObj(Value:AnsiString);
    procedure SetUtile (value : boolean);
    Procedure SetIdObjEssai_new(Value:integer);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjEssai_new : integer read FIdObjEssai_new write SetIdObjEssai_new;
    Property IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
    Property Ordre : word read FOrdre write FOrdre;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdRecordDonnee : longint read FIdRecordDonnee write FIdRecordDonnee;
    Property CleFichier : word read FCleFichier write FCleFichier;
    Property IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property IdVersion : longint read FIdVersion write FIdVersion;
    Property Utile : boolean read FUtile write SetUtile;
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
    Property _02_IdObjEssai_new : integer read FIdObjEssai_new write SetIdObjEssai_new;
    Property _04_Ordre : word read FOrdre write FOrdre;
    Property _06_IdObjEssai : AnsiString read FIdObjEssai write FIdObjEssai;
    Property _10_IdRecord : longint read FIdRecord write FIdRecord;
    Property _11_IdRecordDonnee : longint read FIdRecordDonnee write FIdRecordDonnee;
    Property _12_CleFichier : word read FCleFichier write FCleFichier;
    Property _13_IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property _14_IdVersion : longint read FIdVersion write FIdVersion;
    Property _15_Utile : boolean read FUtile write SetUtile;
  public
  end;


  (* Classe composant *)
type
  TCtnHECLIS50 = class(TCustCtnHECLIS50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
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

constructor TMasterCtnHECLIS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

class procedure TMasterCtnHECLIS50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TMasterCtnHECLIS50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TMasterCtnHECLIS50.SetIdObjEssai(Value: AnsiString);
begin
  if FIdObjEssai <> value then Modified := true;
  FIdObjEssai := value;
end;

procedure TMasterCtnHECLIS50.SetIdObjEssai_new(Value: integer);
begin
  if FIdObjEssai_new <> value then Modified := true;
  FIdObjEssai_new := value;
  IdObjEssai := IntToStr(value);
end;

procedure TMasterCtnHECLIS50.SetIdRecord(Value: longint);
begin
  if FIdRecord <> value then Modified := true;
  FIdRecord := value;
end;

procedure TMasterCtnHecLIS50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecLis50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnHECLIS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount:=3;
end;

class procedure TCustCtnHECLIS50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TCustCtnHECLIS50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECLIS50.SetUtile (value : boolean);
begin
  if FUtile <> value then Modified := true;
  FUtile := value;
end;

procedure TCustCtnHECLIS50.SetIdObjEssai_new(Value: integer);
begin
  if FIdObjEssai_new <> value then Modified := true;
  FIdObjEssai_new := value;
  IdObjEssai := IntToStr(value);
end;

procedure TCustCtnHECLIS50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;
function TCtnHECLIS50.GetTableName : String;
begin
  Result := 'HECLIS50';
end;

function TCtnHecLIS50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECLIS50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECLIS50;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TMasterCtnHECLIS50,TCtnHECLIS50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECLIS50,TCustCtnHECLIS50,TCtnHECLIS50]);
  except
  end;
end.
