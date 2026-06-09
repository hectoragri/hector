{ 19/09/2016 22:40:44 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/01/2011 23:07:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecOdo50lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECODO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FCleDate : TDate;
   FCleHeure : Double;
   FRefDonnee : Double;
   FIdRecord : longint;
   FOrdre : word;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   Property IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property CleDate : TDate read FCleDate write FCleDate;
   Property CleHeure : Double read FCleHeure write FCleHeure;
   Property RefDonnee : Double read FRefDonnee write FRefDonnee;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property Ordre : word read FOrdre write FOrdre;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property _01_CleDate : TDate read FCleDate write FCleDate;
   Property _02_CleHeure : Double read FCleHeure write FCleHeure;
   Property _03_RefDonnee : Double read FRefDonnee write FRefDonnee;
   Property _04_IdRecord : longint read FIdRecord write FIdRecord;
   Property _05_Ordre : word read FOrdre write FOrdre;
  end;


  (* Classe composant *)
type
  TCtnHECODO50 = class(TCustCtnHECODO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetAliasDatabase : String; override;
    function GetTableName : String; override;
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
  CtnConsts,CtnDBTools,IDDictios;

constructor TCustCtnHECODO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
end;

class procedure TCustCtnHECODO50.SetupFieldsProperties;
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
   with FieldInfoByName ('CleDate') do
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
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('CleHeure') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RefDonnee') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Ordre') do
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

function TCtnHECODO50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECODO50.GetTableName : String;
begin
  Result := 'HECODO50';
end;

function TCtnHECODO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECODO50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECODO50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECODO50,TCtnHECODO50]);
  except
  end;
  try
  except
  end;
end.
