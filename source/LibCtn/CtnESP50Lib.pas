unit CtnESP50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
  DB,
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECESP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjEssai : string;
    FIdRecord : longint;
    procedure SetIdentObj (value : string);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write SetIdentObj;
   Property IdObjEssai : string read FIdObjEssai write FIdObjEssai;
   Property IdRecord : longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property LoadResult;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write SetIdentObj;
   Property _01_IdObjEssai : string read FIdObjEssai write FIdObjEssai;
   Property _02_IdRecord : longint read FIdRecord write FIdRecord;
  end;


  (* Classe composant *)
type
  TCtnHECESP50 = class(TCustCtnHECESP50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetDatabaseName : string; override;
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
  CtnDBTools,CtnConsts,IDDictios;

constructor TCustCtnHECESP50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 2;
end;

procedure TCustctnHecEsp50.SetIdentObj (value : string);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := Value;
end;

class procedure TCustCtnHECESP50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdRecord') do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECESP50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHecESP50.GetTableName : string;
begin
  Result := 'HECESP50';
end;

function TCtnHECESP50.GetDatabaseName : string;
begin
  Result := stAliasHector_Base;
end;

function TCtnHECESP50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECESP50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECESP50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECESP50,TCtnHECESP50]);
  except
  end;
  try
  except
  end;
end.
