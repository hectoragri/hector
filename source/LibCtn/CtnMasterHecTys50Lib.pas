unit CtnMasterHecTys50Lib;

interface
uses
  Classes,HeCtn,CtnHecTys50Lib;

type
  TMasterCtnHECTYS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjEssai : string;
    FOrdreEdition   : word;         {Numéro d'ordre d'édition}
    procedure setIdentobj(Value: string);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : string read FIdentObj write SetIdentObj;
    Property IdObjEssai : string read FIdObjEssai write FIdObjEssai;
    Property OrdreEdition : word read FOrdreEdition write FOrdreEdition;
    function AtN (index : integer) : TCustCtnHECTys50;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : string read FIdentObj write FIdentObj;
    Property _01_IdObjEssai : string read FIdObjEssai write FIdObjEssai;
    Property _02_OrdreEdition : word read FOrdreEdition write FOrdreEdition;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  end;

procedure Register;

implementation


constructor TMasterCtnHECTYS50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECTys50.setIdentobj(Value: string);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


procedure TMasterCtnHecTys50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecTys50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

class procedure TMasterCtnHECTYS50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjEssai') do
   begin
     Visible := true;
     Size :=8;
   end;
end;

function TMasterCtnHECTYS50.AtN (index : integer) : TCustCtnHecTys50;
begin
  Result := TCustCtnHecTys50 (CtnList.ObjectItems [index+1]);
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TMasterCtnHECTYS50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECTYS50]);
  except
  end;
end.
