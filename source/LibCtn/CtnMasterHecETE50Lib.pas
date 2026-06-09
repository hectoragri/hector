{ 19/09/2016 22:45:56 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/01/2011 23:08:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnMasterHecETE50Lib;

interface

uses
  Classes,HeCtn;

type
  TMasterCtnHECETE50 = class(TCustomCtnObject)
  Protected
    Function getTableName:String;Override;
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  end;

procedure Register;

implementation

constructor TMasterCtnHECETE50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

function TMasterCtnHECETE50.getTableName: String;
begin
  Result:='HECETE50';
end;

procedure TMasterCtnHECETE50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Class procedure TMasterCtnHECETE50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TMasterCtnHECETE50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECETE50]);
  except
  end;
end.
