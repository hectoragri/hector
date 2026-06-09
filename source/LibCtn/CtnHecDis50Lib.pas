{ 17/01/2011 23:06:19 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 18/03/2002 18:06:15 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecDis50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CtnHecDisp50_detailLib,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDIS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FDispNiveauFacteur : TCtnArrayOfByteField;
    FIdVersion : longint;
    FDateModification : TDate;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DispNiveauFacteur : TCtnArrayOfByteField read FDispNiveauFacteur write FDispNiveauFacteur;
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
//    Property _02_Taille : longint read FTaille write FTaille;
    Property _03_DispNiveauFacteur : TCtnArrayOfByteField read FDispNiveauFacteur write FDispNiveauFacteur;
  public
    function DispositifParcelle : TMasterCtnHecDis_Detail;
  end;


  (* Classe composant *)
type
  TCtnHECDIS50 = class(TCustCtnHECDIS50)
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
  CtnDbTools,IDDictios,CtnConsts;

constructor TCustCtnHECDIS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  FDispNiveauFacteur := TCtnArrayOfByteField.Create;
//  Attribute ('DispNiveauFacteur').Blob := FDispNiveauFacteur;
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

class procedure TCustCtnHECDIS50.SetupFieldsProperties;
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
   with FieldInfoByName ('Taille') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('DispNiveauFacteur') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECDIS50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECDIS50.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
  FIdrecord := 0;
end;

function TCtnHECDIS50.GetTableName : String;
begin
  Result := 'HECDIS50';
end;

function TCtnHECDIS50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECDis50.DispositifParcelle: TMasterCtnHecDis_Detail;
begin
  Result := GetNodeByClassName (TMasterCtnHecDis_detail.ClassName) as TMasterCtnHecDis_detail;
  if Result = nil then
     begin
       Result := InsertNode (TMasterCtnHecDis_detail.CreateWithDataset (self)) as TMasterCtnHecDis_detail;
       Result.CreateCtnLink := true;
     end;
end;



function TCtnHECDIS50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDIS50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECDIS50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDIS50,TCtnHECDIS50]);
  except
  end;
  try
  except
  end;
end.
