unit CtnHecDol50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDOL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjLoc : longint;
    FIdRecord : longint;
    Procedure SetIdentObj(Value:string);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : string read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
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
    Property _00_IdentObj : string read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDOL50 = class(TCustCtnHECDOL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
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
  CtnDbTools,IDDictios,Dictios,Constantes,CtnSysTools,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnConsts,CtnHecSol50Lib,CtnHecLoc50Lib;

procedure  TCustCtnHECDOL50.DoReport(report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnMasterSource is TCustCtnHecLoc50 then
  CtnMasterSource.DoReport (Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Travail du sol ');
    Tabulation :=TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (7,TkLeft);
      InsertTab (10,TkLeft);
      InsertTab (13,TkLeft);
    end;
    EcritTabulation (Tabulation);
    if Assigned (CtnList) then
       CtnList.DoReport (Report);
  end;
{$endif}
end;


class function TCustCtnHECDOL50.GetCtnClassID: string;
begin
  Result := '{8F21E828-0947-41C9-A950-A82847988F67}';
end;

constructor TCustCtnHECDOL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECDOL50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECDOL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCtnHecDOL50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSol50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECDOL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDOL50;
end;

procedure TCustCtnHECDOL50.SetIdentObj(Value: string);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDOL50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDOL50,TCtnHECDOL50]);
  except
  end;

  RegisterInformationForm (IDInfoTravailSol,nil,tfGrand,'',TCtnHecdol50);
finalization
  UnRegisterInformationForm (IDInfoTravailSol);
end.
