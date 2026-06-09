unit CtnMasterHecMET50Lib;

interface
uses
  Classes,HeCtn;

type
  TMasterCtnHECMET50 = class(TCustomCtnObject)
  Protected
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdObjLoc : longint;
   procedure Setidentobj(Value:string);
  public
    { Déclarations publiques }
   Property IdentObj : string read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
  
   property CtnDataSet;
   property CtnParentList;
   property CtnMasterSource;
   property CtnMasterFields;
   property CtnList;
   property ReadWrite;
   property OnAfterLoad;
  end;

procedure Register;

implementation

uses
  Informations,Constantes;

procedure Register;
begin
  RegisterComponents('Heobject',[TMasterCtnHECMET50]);
end;

{ TMasterCtnHECMET50 }

procedure TMasterCtnHECMET50.Setidentobj(Value: string);
begin
    if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECMET50]);
//    RegisterInformationClass ([TMasterCtnHECMET50]);
  except
  end;
//  RegisterInformationForm (IDInfoInfoMeteo,nil,tfPetit,'',TMasterCtnHECMET50,'Rapport météo');
finalization
//  UnRegisterInformationForm (IDInfoInfoMeteo);
end.
