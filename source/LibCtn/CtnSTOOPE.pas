unit CtnSTOOPE;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
//  DBTables, DbCtrls,StdCtrls, CtnDBCtrls,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnOperations = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdDelegation : longint;
   FNum : Longint;
   FIdTypeproduit : longint;
   FIdProduit : longint;
   FDateMvt : TDateTime;
   FOrigine : longint;
   FUtilisation : longint;
   FIdUnite : longint;
   FQuantiteTotale : Double;
   FQuantitePreparee : Double;
   FQuantiteUtilisee : Double;
   FErreur : Double;
   FIdEssai : string;
   FConditionnement : longint;
   FValide : Boolean;
   FStock : Double;
   FSensMvt : longint;
   FCoche : Boolean;
   FIdfirme : longint;
   FNumLot:String;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   Property IdDelegation : longint read FIdDelegation write FIdDelegation;
   Property Num : Longint read FNum write FNum;
   Property IdTypeproduit : longint read FIdTypeproduit write FIdTypeproduit;
   Property IdProduit : longint read FIdProduit write FIdProduit;
   Property DateMvt : TDateTime read FDateMvt write FDateMvt;
   Property Origine : longint read FOrigine write FOrigine;
   Property Utilisation : longint read FUtilisation write FUtilisation;
   Property IdUnite : longint read FIdUnite write FIdUnite;
   Property QuantiteTotale : Double read FQuantiteTotale write FQuantiteTotale;
   Property QuantitePreparee : Double read FQuantitePreparee write FQuantitePreparee;
   Property QuantiteUtilisee : Double read FQuantiteUtilisee write FQuantiteUtilisee;
   Property Erreur : Double read FErreur write FErreur;
   Property IdEssai : string read FIdEssai write FIdEssai;
   Property Conditionnement : longint read FConditionnement write FConditionnement;
   Property Valide : Boolean read FValide write FValide;
   Property Stock : Double read FStock write FStock;
   Property SensMvt : longint read FSensMvt write FSensMvt;
   Property Coche : Boolean read FCoche write FCoche;
   Property Idfirme : longint read FIdfirme write FIdfirme;
   Property NumLot:STRING Read FnumLot Write FNumLot;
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
   property OnAfterLoad;
   Property _00_IdDelegation : longint read FIdDelegation write FIdDelegation;
   Property _01_Num : Longint read FNum write FNum;
   Property _02_IdTypeproduit : longint read FIdTypeproduit write FIdTypeproduit;
   Property _03_IdProduit : longint read FIdProduit write FIdProduit;
   Property _04_DateMvt : TDateTime read FDateMvt write FDateMvt;
   Property _05_Origine : longint read FOrigine write FOrigine;
   Property _06_Utilisation : longint read FUtilisation write FUtilisation;
   Property _07_IdUnite : longint read FIdUnite write FIdUnite;
   Property _08_QuantiteTotale : Double read FQuantiteTotale write FQuantiteTotale;
   Property _09_QuantitePreparee : Double read FQuantitePreparee write FQuantitePreparee;
   Property _10_QuantiteUtilisee : Double read FQuantiteUtilisee write FQuantiteUtilisee;
   Property _11_Erreur : Double read FErreur write FErreur;
   Property _12_IdEssai : string read FIdEssai write FIdEssai;
   Property _13_Conditionnement : longint read FConditionnement write FConditionnement;
   Property _14_Valide : Boolean read FValide write FValide;
   Property _15_Stock : Double read FStock write FStock;
   Property _16_SensMvt : longint read FSensMvt write FSensMvt;
   Property _17_Coche : Boolean read FCoche write FCoche;
   Property _18_Idfirme : longint read FIdfirme write FIdfirme;
   Property _19_NumLot:String read FNumLot Write FNumlot;
  end;


  (* Classe composant *)
type
  TCtnOperations = class(TCustCtnOperations)
  private
    { Déclarations privées }
   FCtnSource  : TDatasource;
  protected
    { Déclarations protégées }
    function GetDatasource : TDatasource; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   function GetChildCtnClass : TCtnClass; override;
   Destructor Destroy; override;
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

constructor TCustCtnOperations.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  NameIdRecord := 'Num';
//  NameIdObject := 'IdDelegation';
end;

class procedure TCustCtnOperations.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdDelegation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur du mouvement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Num') do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeproduit') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de traitement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypetraitement;
     ChildLinkDictionary := 'Idproduit';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdProduit') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom du produit';
     EditMask := '';
     Visible := true;
     Dictionary := didicProduitPhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateMvt') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Date de l''opération';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Origine') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Origine';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Utilisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Utilisation ou destinataire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Unité de mesure';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QuantiteTotale') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Quantité totale';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QuantitePreparee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Quantité préparée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QuantiteUtilisee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Quantité utilisée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Erreur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Erreur de manipulation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro de l''essai ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Conditionnement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Conditionnement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicConditionnement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Valide') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Mouvement effectué';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Stock') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Stock à date';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SensMvt') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := FALSE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Coche') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := FALSE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Idfirme') do
   begin
     Alignment := taRightJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fournisseurs';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
    with FieldInfoByName ('NumLot') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro de lot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
end;


constructor TCtnOperations.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);

  Dataset := TTable.Create (self);
  with Dataset as TTable do
  begin
    DatabaseName := 'StockBid';
    TableName := 'Operations.DB';
  end;
end;

Destructor TCtnOperations.Destroy;
begin
  FCtnSource.Free;
  inherited Destroy;
end;

function TCtnOperations.GetDatasource : TDatasource;
begin
  if not Assigned (FCtnSource) then
     begin
       FCtnSource := TDatasource.Create (self);
       FCtnSource.Dataset := Dataset;
     end;
  Result := FCtnSource;
end;

function TCtnOperations.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnOperations;
end;



procedure Register;
begin
  RegisterComponents('Exemples',[TCtnOperations]);
end;

Initialization
  try
    RegisterClasses([TCustCtnOperations,TCtnOperations]);
  except
  end;
  try
  except
  end;
end.
