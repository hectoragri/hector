{ 04/09/2006 11:34:12 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/01/2004 15:15:02 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnMasterHecPRO50Lib;
interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Informations,
{$else}
{$endif}
  Classes,
  HeCtn;

type
  TMasterCtnHECPRO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjLoc : longint;
    FIdObj : longint;
    FIdTypeTraitement : longint;
    Procedure setIdentobj(Value:string);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : string read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : longint read FIdObj Write FIdObj;
    Property IdTypeTraitement : longint read FIdTypeTraitement write FIdTypeTraitement;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : string read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj Write FIdObj;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    procedure DoReport (Report : TComponent); override;
  end;

procedure Register;

implementation

uses
  CtnConsts,Dictios,Constantes,
{$ifdef UseWpTools}
  WPrteDefs,
  WPToolsInterface,
{$endif}
  CtnHecPro50Lib,
  CtnHecLoc50Lib;

constructor TMasterCtnHECPRO50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3;
end;

procedure TMasterCtnHECPRO50.setIdentobj(Value: string);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Class procedure TMasterCtnHECPRO50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := true;
     ReadOnly := true;
   end;
   with FieldInfoByName (stIdObj) do
   begin
     Visible := true;
   end;
end;

procedure TMasterCtnHecPRO50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPro50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;IdObj:IdTraitement;';
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECPRO50.DoReport(Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
    if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHecLoc50 then
     CtnMasterSource.DoReport (Report); //???
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('Produits');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

class function TMasterCtnHECPRO50.GetCtnClassID: string;
begin
  Result := '{3AC92B89-AE2F-49C7-AA10-E130B55B0A74}';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECPRO50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECPRO50]);
  except
  end;
// Objet détail  RegisterInformationForm(IDInfoConditionTraitement,nil,tfGrand,'',TCtnHECPRO50);
finalization
//  UnRegisterInformationForm (IDInfoConditionTraitement);
end.

