{ 17/01/2011 23:07:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:55:59 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecPbr50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPBR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdObj : word;
   FIdRecord : longint;
   FValeur : Double;
   FDescription : AnsiString;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj : word read FIdObj write FIdObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property Valeur : Double read FValeur write FValeur;
   Property Description : AnsiString read FDescription write FDescription;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdObj : word read FIdObj write FIdObj;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_Valeur : Double read FValeur write FValeur;
   Property _05_Description : AnsiString read FDescription write FDescription;
  end;


  (* Classe composant *)
type
  TCtnHECPBR50 = class(TCustCtnHECPBR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetAliasDatabase : String; override;
    function GetTableName : String; override;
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
  CtnConsts,CtnDBTools,IDDictios;

constructor TCustCtnHECPBR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
end;

class procedure TCustCtnHECPBR50.SetupFieldsProperties;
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
   with FieldInfoByName ('IdObjLoc') do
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Valeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
end;

procedure TCustCtnHECPBR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCtnHECPBR50.GetTableName : String;
begin
  Result := 'HECPBR50';
end;

function TCtnHECPBR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECPBR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPBR50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPBR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPBR50,TCtnHECPBR50]);
  except
  end;
  try
  except
  end;
end.
