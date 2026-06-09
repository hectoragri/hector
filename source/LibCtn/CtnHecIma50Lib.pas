{ 17/01/2011 23:07:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecIma50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecima50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdRecord : longint;
   FDateObservation : TDate;
   FDescription : AnsiString;
   FSurfaceMm2 : Double;
   FSurfacePixels : longint;
   FCouleur : Double;
   FAspect : Double;
   FHauteur : Double;
   FLargeur : Double;
   FYLargeur : Double;
   FXHauteur : Double;
   FEchellePixels : word;
   FEchelleCm : word;
   FPasMm : word;
   FImage : TCtnBlobStream;
   FTaille : longint;
   FCoordContour : TCtnBlobField;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property DateObservation : TDate read FDateObservation write FDateObservation;
   Property Description : AnsiString read FDescription write FDescription;
   Property SurfaceMm2 : Double read FSurfaceMm2 write FSurfaceMm2;
   Property SurfacePixels : longint read FSurfacePixels write FSurfacePixels;
   Property Couleur : Double read FCouleur write FCouleur;
   Property Aspect : Double read FAspect write FAspect;
   Property Hauteur : Double read FHauteur write FHauteur;
   Property Largeur : Double read FLargeur write FLargeur;
   Property YLargeur : Double read FYLargeur write FYLargeur;
   Property XHauteur : Double read FXHauteur write FXHauteur;
   Property EchellePixels : word read FEchellePixels write FEchellePixels;
   Property EchelleCm : word read FEchelleCm write FEchelleCm;
   Property PasMm : word read FPasMm write FPasMm;
   Property Image : TCtnBlobStream read FImage write FImage;
   Property Taille : longint read FTaille write FTaille;
   Property CoordContour : TCtnBlobField read FCoordContour write FCoordContour;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdRecord : longint read FIdRecord write FIdRecord;
   Property _03_DateObservation : TDate read FDateObservation write FDateObservation;
   Property _04_Description : AnsiString read FDescription write FDescription;
   Property _05_SurfaceMm2 : Double read FSurfaceMm2 write FSurfaceMm2;
   Property _06_SurfacePixels : longint read FSurfacePixels write FSurfacePixels;
   Property _07_Couleur : Double read FCouleur write FCouleur;
   Property _08_Aspect : Double read FAspect write FAspect;
   Property _09_Hauteur : Double read FHauteur write FHauteur;
   Property _10_Largeur : Double read FLargeur write FLargeur;
   Property _11_YLargeur : Double read FYLargeur write FYLargeur;
   Property _12_XHauteur : Double read FXHauteur write FXHauteur;
   Property _13_EchellePixels : word read FEchellePixels write FEchellePixels;
   Property _14_EchelleCm : word read FEchelleCm write FEchelleCm;
   Property _15_PasMm : word read FPasMm write FPasMm;
   Property _16_Image : TCtnBlobStream read FImage write FImage;
   Property _17_Taille : longint read FTaille write FTaille;
   Property _18_CoordContour : TCtnBlobField read FCoordContour write FCoordContour;
  end;


  (* Classe composant *)
type
  TCtnHecima50 = class(TCustCtnHecima50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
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

constructor TCustCtnHecima50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
end;

class procedure TCustCtnHecima50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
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
   with FieldInfoByName (stIdRecord) do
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
   with FieldInfoByName ('DateObservation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date Observation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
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
     Size :=30;
   end;
   with FieldInfoByName ('SurfaceMm2') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Surface Mm2';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SurfacePixels') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Surface Pixels';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Couleur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Couleur';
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
     DisplayWidth := 10;
     DisplayLabel := 'Aspect';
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
     DisplayWidth := 10;
     DisplayLabel := 'Hauteur';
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
     DisplayWidth := 10;
     DisplayLabel := 'Largeur';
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
     DisplayWidth := 10;
     DisplayLabel := 'YLargeur';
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
     DisplayWidth := 10;
     DisplayLabel := 'XHauteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('EchellePixels') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Echelle Pixels';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('EchelleCm') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Echelle Cm';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PasMm') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Pas Mm';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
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
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('Taille') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Taille';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CoordContour') do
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

procedure TCustCtnHecima50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECIma50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIma50.GettableName : String;
begin
  Result := 'HECIMA50';
end;

function TCtnHecima50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecima50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHecima50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHecima50,TCtnHecima50]);
  except
  end;
  try
  except
  end;
end.
