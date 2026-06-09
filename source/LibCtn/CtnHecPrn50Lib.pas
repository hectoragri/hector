{ 21/09/2004 15:19:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecPrn50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPRN50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdObjLoc : longint;
   FIdObj : longint;
   FIdRecord : longint;
   FAnnee : string;
   FIdPrecedent : longint;
   FDateSemisPrecedent : TDate;
   FDateRecoltePrecedent : TDate;
   FRendement : Double;
   FPailleEnfouie : word;
   FDatedestruction : TDate;
   FIdModeDestruction : longint;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj : longint read FIdObj write FIdObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property Annee : string read FAnnee write FAnnee;
   Property IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
   Property DateSemisPrecedent : TDate read FDateSemisPrecedent write FDateSemisPrecedent;
   Property DateRecoltePrecedent : TDate read FDateRecoltePrecedent write FDateRecoltePrecedent;
   Property Rendement : Double read FRendement write FRendement;
   Property PailleEnfouie : word read FPailleEnfouie write FPailleEnfouie;
   Property Datedestruction : TDate read FDatedestruction write FDatedestruction;
   Property IdModeDestruction : longint read FIdModeDestruction write FIdModeDestruction;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdObj : longint read FIdObj write FIdObj;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_Annee : string read FAnnee write FAnnee;
   Property _05_IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
   Property _06_DateSemisPrecedent : TDate read FDateSemisPrecedent write FDateSemisPrecedent;
   Property _07_DateRecoltePrecedent : TDate read FDateRecoltePrecedent write FDateRecoltePrecedent;
   Property _08_Rendement : Double read FRendement write FRendement;
   Property _09_PailleEnfouie : word read FPailleEnfouie write FPailleEnfouie;
   Property _10_Datedestruction : TDate read FDatedestruction write FDatedestruction;
   Property _11_IdModeDestruction : longint read FIdModeDestruction write FIdModeDestruction;
  end;


  (* Classe composant *)
type
  TCtnHECPRN50 = class(TCustCtnHECPRN50)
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
  CtnDBTools,CtnConsts,IDDictios;

constructor TCustCtnHECPRN50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'Idobj';
end;

class procedure TCustCtnHECPRN50.SetupFieldsProperties;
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
   with FieldInfoByName ('IdObj') do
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
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('IdPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateSemisPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date semis précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DateRecoltePrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date récolte précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Rendement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Rendement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PailleEnfouie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Paille enfouie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Datedestruction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date destruction';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdModeDestruction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Mode Destruction';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypedestructionInter;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Attribut') do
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
   end;
   with FieldInfoByName ('Texte') do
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
   end;
end;

procedure TCustCtnHECPRN50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCtnHECPRN50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPRN50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECPRN50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPRN50,TCtnHECPRN50]);
  except
  end;
  try
  except
  end;
end.
