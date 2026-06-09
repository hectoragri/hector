{ 17/01/2011 23:06:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHeceti50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECETI50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdRecord : longint;
   FIdOrdreImpression : longint;
   FIdOrdreNumerotation : longint;
   FIdDebutNumerotation : longint;
   FNbEtiquettes : word;
   FTypeCodeBarre : word;
   FIdTypeEtiquette : longint;
   FReprise : longint;
   FSelection : AnsiString;
   FCommentaire : AnsiString;
   FCouleur : TColor;
   FIdFormatEtiquette : integer;
   procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdOrdreImpression : longint read FIdOrdreImpression write FIdOrdreImpression;
   Property IdOrdreNumerotation : longint read FIdOrdreNumerotation write FIdOrdreNumerotation;
   Property IdDebutNumerotation : longint read FIdDebutNumerotation write FIdDebutNumerotation;
   Property NbEtiquettes : word read FNbEtiquettes write FNbEtiquettes;
   Property TypeCodeBarre : word read FTypeCodeBarre write FTypeCodeBarre;
   Property IdTypeEtiquette : longint read FIdTypeEtiquette write FIdTypeEtiquette;
   Property Reprise : longint read FReprise write FReprise;
   Property Selection : AnsiString read FSelection write FSelection;
   Property Commentaire : AnsiString read FCommentaire write FCommentaire;
   Property Couleur : TColor read FCouleur write FCouleur;
   property IdFormatEtiquette : integer read FIdFormatEtiquette write FIdformatEtiquette;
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
   Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property _01_IdRecord : longint read FIdRecord write FIdRecord;
   Property _02_IdOrdreImpression : longint read FIdOrdreImpression write FIdOrdreImpression;
   Property _03_IdOrdreNumerotation : longint read FIdOrdreNumerotation write FIdOrdreNumerotation;
   Property _04_IdDebutNumerotation : longint read FIdDebutNumerotation write FIdDebutNumerotation;
   Property _05_NbEtiquettes : word read FNbEtiquettes write FNbEtiquettes;
   Property _06_TypeCodeBarre : word read FTypeCodeBarre write FTypeCodeBarre;
   Property _07_IdTypeEtiquette : longint read FIdTypeEtiquette write FIdTypeEtiquette;
   Property _08_Reprise : longint read FReprise write FReprise;
   Property _09_Commentaire : AnsiString read FCommentaire write FCommentaire;
   Property _10_Couleur : TColor read FCouleur write FCouleur;
   property _11_IdFormatEtiquette : integer read FIdFormatEtiquette write FIdformatEtiquette;
  end;


  (* Classe composant *)
type
  TCtnHECETI50 = class(TCustCtnHECETI50)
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

constructor TCustCtnHECETI50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

class procedure TCustCtnHECETI50.SetupFieldsProperties;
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
   with FieldInfoByName ('IdOrdreImpression') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ordre impression';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrdreNumerotation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdOrdreNumerotation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ordre numérotation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrdreNumerotation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdDebutNumerotation') do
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
   with FieldInfoByName ('NbEtiquettes') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Nombre d''étiquettes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TypeCodeBarre') do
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
   with FieldInfoByName ('IdTypeEtiquette') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type Etiquette';
     Visible := true;
     Dictionary := diDicTypeEtiquette;
   end;
   with FieldInfoByName ('Reprise') do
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
   with FieldInfoByName ('Commentaire') do
   begin
     DisplayLabel := '';
     Visible := true;
     Size := 30;
   end;
   with FieldInfoByName ('Couleur') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('IdFormatEtiquette') do
   begin
     DisplayLabel := 'Format';
     EditMask := '';
     Visible := true;
     Dictionary := diDicFormatEtiquette;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECETI50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECEti50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

function TCtnHecETI50.GetTableName : String;
begin
  Result := 'HECETI50';
end;

function TCtnHECEti50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
//  Result := stAliasHector_Local;
end;

function TCtnHECETI50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECETI50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECETI50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECETI50,TCtnHECETI50]);
  except
  end;
 
end.
