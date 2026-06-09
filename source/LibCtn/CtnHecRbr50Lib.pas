{ 17/01/2011 23:07:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/04/2005 17:36:16 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:55:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:24:09 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecRbr50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECRBR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdObj : word;
   FIdRecord : Longint;
   FIdParametre : longint;
   FIdElement : longint;
   FValeur : Double;
   FDescription : AnsiString;
   Procedure SetIdentObj(Value:AnsiString);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write setIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj : word read FIdObj write FIdObj;
   Property IdRecord : Longint read FIdRecord write FIdRecord;
   Property IdParametre : longint read FIdParametre write FIdParametre;
   Property IdElement : longint read FIdElement write FIdElement;
   Property Valeur : Double read FValeur write FValeur;
   Property Description : AnsiString read FDescription write FDescription;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdObj : word read FIdObj write FIdObj;
   Property _03_IdRecord : Longint read FIdRecord write FIdRecord;
   Property _04_IdParametre : longint read FIdParametre write FIdParametre;
   Property _05_IdElement : longint read FIdElement write FIdElement;
   Property _06_Valeur : Double read FValeur write FValeur;
   Property _07_Description : AnsiString read FDescription write FDescription;
  end;


  (* Classe composant *)
type
  TCtnHECRBR50 = class(TCustCtnHECRBR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function getTableName: String; override;
    function getAliasDatabase: String; override;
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

constructor TCustCtnHECRBR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  KeyFieldCount:=3;
end;

procedure TCustCtnHECRBR50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


class procedure TCustCtnHECRBR50.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdParametre') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdElement') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Valeur') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Description') do
   begin
     Visible := false;
     Size :=40;
   end;
end;

procedure TCustCtnHECRBR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject (nil);
end;

function TCtnHECRBR50.GetTableName: String;
begin
  result:='HECRBR50';
end;

function TCtnHECRBR50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_local;
end;

function TCtnHECRBR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRBR50;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECRBR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECRBR50,TCtnHECRBR50]);
  except
  end;

end.
