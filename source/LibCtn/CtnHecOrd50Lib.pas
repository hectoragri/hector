{ 17/01/2011 23:07:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 14/08/2010 20:00:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/03/2002 18:07:08 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:06:50 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecOrd50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CtnHecDisp50_detailLib,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECORD50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FTaille : longint;
    FDispNiveauFacteur : TCtnArrayOfByteField;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Taille : longint read FTaille write FTaille;
    Property DispNiveauFacteur : TCtnArrayOfByteField read FDispNiveauFacteur write FDispNiveauFacteur;
  published
    { Déclarations publiées }
//    property Active;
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
    Property _02_Taille : longint read FTaille write FTaille;
    Property _03_DispNiveauFacteur : TCtnArrayofByteField read FDispNiveauFacteur write FDispNiveauFacteur;
  public
    function DispositifParcelle : TMasterCtnHecDis_Detail;
  end;


  (* Classe composant *)
type
  TCtnHECORD50 = class(TCustCtnHECORD50)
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

constructor TCustCtnHECORD50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

class procedure TCustCtnHECORD50.SetupFieldsProperties;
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
     Visible := false;
   end;
   with FieldInfoByName ('DispNiveauFacteur') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECORD50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECORD50.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
  FIdRecord := 0;
end;

function TCustCtnHECOrd50.DispositifParcelle: TMasterCtnHecDis_Detail;
begin
  Result := GetNodeByClassName (TMasterCtnHecDis_detail.ClassName) as TMasterCtnHecDis_detail;
  if Result = nil then
     begin
       Result := InsertNode (TMasterCtnHecDis_detail.CreateWithDataset (self)) as TMasterCtnHecDis_detail;
       Result.CreateCtnLink := true;
     end;
end;


function TCtnHECORD50.GetTableName : String;
begin
  Result := 'HECORD50';
end;

function TCtnHECORD50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECORD50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECORD50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECORD50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECORD50,TCtnHECORD50]);
  except
  end;
end.
