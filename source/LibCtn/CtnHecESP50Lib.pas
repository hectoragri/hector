unit CtnHecESP50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECESP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdObjEssai : string;
   FIdRecord : longint;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property IdObjEssai : string read FIdObjEssai write FIdObjEssai;
   Property IdRecord : longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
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
  IDDictios;

constructor TCustCtnHECESP50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
end;

class procedure TCustCtnHECESP50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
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
     Size :=8;
   end;
   with FieldInfoByName ('IdObjEssai') do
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
