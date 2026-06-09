{ 21/12/2014 21:05:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 05/04/2013 15:57:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.160)  }
{ 17/01/2011 23:07:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:22:41 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:14:42 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:14:18 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecIpr50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows, Messages,
  Graphics, Controls, Forms, Dialogs,
{$else}
{$endif}
  SysUtils, Classes,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECIPR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   fIdentobjToc : String;
   FIdentObj : String;
   FIdProtocole : longint;
   FIdRecord : longint;
   FAnnee : String;
   FCleAnnee : integer;
   FCodeProtocole : String;
   FCodeImplantation : String;
   FCodeRegion : String;
   FRubrique : String;
   FTypeExperimentation : String;
   FTypeEssai : String;
   FPermutation : Boolean;
   FIdTypeEssai : longint;
   procedure SetIdProtocole (value : longint);
   procedure SetIdentobj (value : String);
   procedure SetIdentobjToc (value : String);
    procedure SetRubrique(const Value: String);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObjToc : String read fIdentObjToc write SetIdentObjToc;
   Property IdentObj : String read FIdentObj write SetIdentObj;
   Property IdProtocole : longint read FIdProtocole write SetIdProtocole;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property Annee : String read FAnnee write FAnnee;
   Property CleAnnee : integer read FCleAnnee write FCleAnnee;
   Property CodeProtocole : String read FCodeProtocole write FCodeProtocole;
   Property CodeImplantation : String read FCodeImplantation write FCodeImplantation;
   Property CodeRegion : String read FCodeRegion write FCodeRegion;
   Property Rubrique : String read FRubrique write SetRubrique;
   Property TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
   Property TypeEssai : String read FTypeEssai write FTypeEssai;
   Property Permutation : Boolean read FPermutation write FPermutation;
    Property IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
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
   Property _00_IdentObjToc : String read FIdentObjToc write SetIdentObjToc;
   Property _01_IdentObj : String read FIdentObj write setIdentObj;
   Property _12_IdProtocole : longint read FIdProtocole write SetIdProtocole;
   Property _02_IdRecord : longint read FIdRecord write FIdRecord;
   Property _03_Annee : String read FAnnee write FAnnee;
   Property _04_CleAnnee : integer read FCleAnnee write FCleAnnee;
   Property _05_CodeProtocole : String read FCodeProtocole write FCodeProtocole;
   Property _06_CodeImplantation : String read FCodeImplantation write FCodeImplantation;
   Property _07_CodeRegion : String read FCodeRegion write FCodeRegion;
   Property _08_Rubrique : String read FRubrique write FRubrique;
   Property _09_TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
   Property _10_TypeEssai : String read FTypeEssai write FTypeEssai;
   Property _11_Permutation : Boolean read FPermutation write FPermutation;
    Property _15_IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
  public
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnHECIPR50 = class(TCustCtnHECIPR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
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
{$ifndef android}
  CtnDBTools,
{$ifdef AppliHector}
  ObjetsBlocDefEssai,
{$endif}

{$else}
{$endif}
  IDDictios,
  CtnConsts;

constructor TCustCtnHECIPR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECIPR50.SetIdProtocole (value : longint);
begin
  if FIdProtocole <> Value then Modified := true;
  FIdProtocole := value;
end;

procedure TCustCtnHECIPR50.SetRubrique(const Value: String);
begin
  If uppercase(Value)<>FRubrique then Modified:=True;
  FRubrique := uppercase(Value);
end;

procedure TCustCtnHECIPR50.SetIdentobj (value : String);
begin
  if FIdentobj <> Value then Modified := true;
  FIdentobj := value;
end;

procedure TCustCtnHECIPR50.SetIdentobjToc (value : String);
begin
  if FIdentobjToc <> Value then Modified := true;
  FIdentobjToc := value;
end;

class procedure TCustCtnHECIPR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdProtocole') do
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
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Annee';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('CleAnnee') do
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
   with FieldInfoByName ('CodeProtocole') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=3;
   end;
   with FieldInfoByName ('CodeImplantation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=1;
   end;
   with FieldInfoByName ('CodeRegion') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=1;
   end;
   with FieldInfoByName ('Rubrique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicRubrique;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('TypeExperimentation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Expérimentation';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('TypeEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type d''Essai';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Permutation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Permutation interdite';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Usage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEssai;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECIPR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECIPR50.Suppress;
{$ifdef AppliHector}
var
  Essai : TCtnDefEssai;
{$endif}

begin
{$ifdef AppliHector}
  if ReadWrite then
     begin
       Essai := TCtnDefEssai.Create (self);
       Essai.IdentObj := IdentObj;
       Essai.LoadAll;
       Essai.Suppress;
       Essai.Free;
     end;
{$endif}
  inherited Suppress;
end;

function TCtnHECIPR50.GetTableName : String;
begin
  Result := 'HECIPR50';
end;

function TCtnHECIPR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIPR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIPR50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECIPR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECIPR50,TCtnHECIPR50]);
  except
  end;
  try
  except
  end;
end.
