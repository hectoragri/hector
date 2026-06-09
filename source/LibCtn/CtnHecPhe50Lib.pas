{ 19/09/2016 22:43:18 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
unit CtnHecPhe50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPHE50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FIdObjLoc : longint;
   FIdRecord : Longint;
   FIdObjOrgane : longint;
   FOrgane : string;
   FSurface : Double;
   FCouleur : Double;
   FAspect : Double;
   FHauteur : Double;
   FLargeur : Double;
   FYLargeur : Double;
   FXHauteur : Double;
   FImage : TCtnBlobStream;
   FCoordContour : TCtnBlobField;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : Longint read FIdRecord write FIdRecord;
   Property IdObjOrgane : longint read FIdObjOrgane write FIdObjOrgane;
   Property Organe : string read FOrgane write FOrgane;
   Property Surface : Double read FSurface write FSurface;
   Property Couleur : Double read FCouleur write FCouleur;
   Property Aspect : Double read FAspect write FAspect;
   Property Hauteur : Double read FHauteur write FHauteur;
   Property Largeur : Double read FLargeur write FLargeur;
   Property YLargeur : Double read FYLargeur write FYLargeur;
   Property XHauteur : Double read FXHauteur write FXHauteur;
   Property Image : TCtnBlobStream read FImage write FImage;
   Property CoordContour : TCtnBlobField read FCoordContour write FCoordContour;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdRecord : Longint read FIdRecord write FIdRecord;
   Property _03_IdObjOrgane : longint read FIdObjOrgane write FIdObjOrgane;
   Property _04_Organe : string read FOrgane write FOrgane;
   Property _05_Surface : Double read FSurface write FSurface;
   Property _06_Couleur : Double read FCouleur write FCouleur;
   Property _07_Aspect : Double read FAspect write FAspect;
   Property _08_Hauteur : Double read FHauteur write FHauteur;
   Property _09_Largeur : Double read FLargeur write FLargeur;
   Property _10_YLargeur : Double read FYLargeur write FYLargeur;
   Property _11_XHauteur : Double read FXHauteur write FXHauteur;
   Property _12_Image : TCtnBlobStream read FImage write FImage;
   Property _13_CoordContour : TCtnBlobField read FCoordContour write FCoordContour;
  end;


  (* Classe composant *)
type
  TCtnHECPHE50 = class(TCustCtnHECPHE50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  CtnDBTools,CtnConsts,IDDictios;

constructor TCustCtnHECPHE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
end;

class procedure TCustCtnHECPHE50.SetupFieldsProperties;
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
   with FieldInfoByName ('IdObjOrgane') do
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
   with FieldInfoByName ('Organe') do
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
     Size :=30;
   end;
   with FieldInfoByName ('Surface') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Couleur') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Aspect') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Hauteur') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Largeur') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('YLargeur') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('XHauteur') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Image') do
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
   end;
   with FieldInfoByName ('CoordContour') do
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
   end;
end;

class function TCustCtnHECPHE50.GetCtnClassID: string;
begin
  Result := '{4046D5DE-424D-47A5-BC0C-FF4333CBDFA2}';
end;

procedure TCustCtnHECPHE50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECPHE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPHE50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECPHE50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPHE50,TCtnHECPHE50]);
  except
  end;
  try
  except
  end;
end.
