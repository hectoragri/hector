unit CtnDbAutoincLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, DBTables,
  DbCtrls,StdCtrls, CtnDBCtrls, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnDBAUTOINC = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdRecord : longint;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
   Property _01_IdRecord : longint read FIdRecord write FIdRecord;
  end;


  (* Classe composant *)
type
  TCtnDBAUTOINC = class(TCustCtnDBAUTOINC)
  private
    { Déclarations privées }
   FCtnTable  : TTable;
   FCtnSource  : TDatasource;
  protected
    { Déclarations protégées }
    function GetDatasource : TDatasource; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   function GetChildCtnClass : TCtnClass; override;
   Destructor Destroy; override;
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  IDDictios;

constructor TCustCtnDBAUTOINC.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
end;

class procedure TCustCtnDBAUTOINC.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=255;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnDBAUTOINC.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;


constructor TCtnDBAUTOINC.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);

  FCtnTable := TTable.Create (self);
  FCtnTable.DatabaseName := 'Hector_Admin';
  FCtnTable.TableName := 'DBAUTOINC.DB';
  Dataset := FCtnTable;
end;

Destructor TCtnDBAUTOINC.Destroy;
begin
  FCtnSource.Free;
  FCtnTable.Free;
  inherited Destroy;
end;

function TCtnDBAUTOINC.GetDatasource : TDatasource;
begin
  if not Assigned (FCtnSource) then
     begin
       FCtnSource := TDatasource.Create (self);
       FCtnSource.Dataset := Dataset;
     end;
  Result := FCtnSource;
end;

function TCtnDBAUTOINC.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnDBAUTOINC;
end;



procedure Register;
begin
  //RegisterComponents('Heobject',[TCtnDBAUTOINC]);
end;

Initialization
  try
    RegisterClasses([TCustCtnDBAUTOINC,TCtnDBAUTOINC]);
  except
  end;
  try
  except
  end;
end.
