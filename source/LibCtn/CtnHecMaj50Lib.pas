unit CtnHecMaj50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMAJ50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdRecord : longint;
   FEtat : word;
   FIdAuteur : word;
   FDateRealisation : TDate;
   FHeure : TTime;
   FVersion : string;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property Etat : word read FEtat write FEtat;
   Property IdAuteur : word read FIdAuteur write FIdAuteur;
   Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
   Property Heure : TTime read FHeure write FHeure;
   Property Version : string read FVersion write FVersion;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
   Property _01_IdRecord : longint read FIdRecord write FIdRecord;
   Property _02_Etat : word read FEtat write FEtat;
   Property _03_IdAuteur : word read FIdAuteur write FIdAuteur;
   Property _04_DateRealisation : TDate read FDateRealisation write FDateRealisation;
   Property _05_Heure : TTime read FHeure write FHeure;
   Property _06_Version : string read FVersion write FVersion;
  end;


  (* Classe composant *)
type
  TCtnHECMAJ50 = class(TCustCtnHECMAJ50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure InternalCreateDataset; override;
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

constructor TCustCtnHECMAJ50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
end;

class procedure TCustCtnHECMAJ50.SetupFieldsProperties;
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
     Size :=20;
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
   with FieldInfoByName ('Etat') do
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
   with FieldInfoByName ('IdAuteur') do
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
   with FieldInfoByName ('Date') do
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
   with FieldInfoByName ('Heure') do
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
     DisplayFormat := 'hh:mm:ss';
   end;
   with FieldInfoByName ('Version') do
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
     Size :=5;
   end;
end;

procedure TCustCtnHECMAJ50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCtnHECMAJ50.InternalCreateDataset;
begin
  Dataset := CreateTable (self,Dataset,stAliasHector_Base,'HECMAJ50');
end;

function TCtnHECMAJ50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMAJ50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECMAJ50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMAJ50,TCtnHECMAJ50]);
  except
  end;
  try
  except
  end;
end.
