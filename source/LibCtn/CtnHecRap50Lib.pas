{ 08/05/2018 22:32:24 (GMT+2:00) > [herve.escriou] checked in   }
{ 17/01/2011 23:07:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 18/03/2002 18:15:59 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:15:38 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecRap50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,
  CtnHecFac50Lib,CtnHecNiv50Lib,CtnHecDis50Lib,CtnHecOrd50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCtnHECRAP50 = class;
  TCustCtnHECRAP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FIdTestStatistique : longint;
    FSeuil : word;
    FEditionResidu : Boolean;
    FEditionStat : Boolean;
    FIndiceTableau : Boolean;
    FEditionClasse : Boolean;
    FIdRefDonneeClasser : longint;
    FIdDonneeClasser : longint;
    FIdRefDonneeIndicer : longint;
    FIdDonneeIndicer : longint;
    FEditionProtocole : Boolean;
    FEditionDispositif : Boolean;
    FEditionDonnees : Boolean;
    FEditionInformations : Boolean;
    FEditionImplantation : Boolean;
    FEditionExperimentateur : Boolean;
    FEditionNumeroObjet  : boolean;
    FEditionNomObtenteur : boolean;
    FEditionEtiquettes : Boolean;
    FEditionPlanVisite : Boolean;
    FEditionGrilleVisite : Boolean;
    FEditionNumeroLot  : boolean;
    FIdTypeAnalyse : longint;
    FIdDispositif : longint;

    procedure SetIdentObj (value : AnsiString);
    procedure SetIdTestStatistique (value: longint);
    procedure SetIdDonneeClasser (value: longint);
    procedure SetIdRefDonneeClasser (value: longint);
    procedure SetIdDonneeIndicer (value: longint);
    procedure SetIdRefDonneeIndicer (value: longint);
    function GetLibelleTest : AnsiString;
    procedure SetIdTypeAnalyse (value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure ClearContent; override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTestStatistique : longint read FIdTestStatistique write SetIdTestStatistique;
    Property Seuil : word read FSeuil write FSeuil;
    Property EditionResidu : Boolean read FEditionResidu write FEditionResidu;
    Property EditionStatistique : Boolean read FEditionStat write FEditionStat;
    Property IndiceTableau : Boolean read FIndiceTableau write FIndiceTableau;
    Property EditionClasse : Boolean read FEditionClasse write FEditionClasse;
    Property IdRefDonneeClasser : longint read FIdRefDonneeClasser write SetIdRefDonneeClasser;
    Property IdDonneeClasser : longint read FIdDonneeClasser write SetIdDonneeClasser;
    Property IdRefDonneeIndicer : longint read FIdRefDonneeIndicer write SetIdRefDonneeIndicer;
    Property IdDonneeIndicer : longint read FIdDonneeIndicer write SetIdDonneeIndicer;
    Property EditionProtocole : Boolean read FEditionProtocole write FEditionProtocole;
    Property EditionDispositif : Boolean read FEditionDispositif write FEditionDispositif;
    Property EditionDonnees : Boolean read FEditionDonnees write FEditionDonnees;
    Property EditionInformations : Boolean read FEditionInformations write FEditionInformations;
    Property EditionImplantation : Boolean read FEditionImplantation write FEditionImplantation;
    Property EditionExperimentateur : Boolean read FEditionExperimentateur write FEditionExperimentateur;
    Property EditionNumeroObjet : Boolean read FEditionNumeroObjet write FEditionNumeroObjet;
    Property EditionNomObtenteur : Boolean read FEditionNomObtenteur write FEditionNomObtenteur;
    Property EditionEtiquettes : Boolean read FEditionEtiquettes write FEditionEtiquettes;
    Property EditionPlanVisite : Boolean read FEditionPlanVisite write FEditionPlanVisite;
    Property EditionGrilleVisite : Boolean read FEditionGrilleVisite write FEditionGrilleVisite;
    property LibelleTest : AnsiString read GetLibelleTest;
    Property EditionNumeroLot : Boolean read FEditionNumeroLot write FEditionNumeroLot;
    Property IdTypeAnalyse : longint read FIdTypeAnalyse write SetIdTypeAnalyse;
    Property IdDispositif : longint read FIdDispositif write fIdDispositif;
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
    Property _10_IdTestStatistique : longint read FIdTestStatistique write SetIdTestStatistique;
    Property _11_Seuil : word read FSeuil write FSeuil;
    Property _12_EditionResidu : Boolean read FEditionResidu write FEditionResidu;
    Property _13_EditionStat : Boolean read FEditionStat write FEditionStat;
    Property _14_IndiceTableau : Boolean read FIndiceTableau write FIndiceTableau;
    Property _15_EditionClasse : Boolean read FEditionClasse write FEditionClasse;
    Property _18_IdRefDonneeClasser : longint read FIdRefDonneeClasser write FIdRefDonneeClasser;
    Property _19_IdDonneeClasser : longint read FIdDonneeClasser write FIdDonneeClasser;
    Property _20_IdRefDonneeIndicer : longint read FIdRefDonneeIndicer write FIdRefDonneeIndicer;
    Property _21_IdDonneeIndicer : longint read FIdDonneeIndicer write FIdDonneeIndicer;
    Property _22_EditionProtocole : Boolean read FEditionProtocole write FEditionProtocole;
    Property _23_EditionDispositif : Boolean read FEditionDispositif write FEditionDispositif;
    Property _24_EditionDonnees : Boolean read FEditionDonnees write FEditionDonnees;
    Property _25_EditionInformations : Boolean read FEditionInformations write FEditionInformations;
    Property _26_EditionImplantation : Boolean read FEditionImplantation write FEditionImplantation;
    Property _27_EditionExperimentateur : Boolean read FEditionExperimentateur write FEditionExperimentateur;
    Property _28_EditionNumeroObjet : Boolean read FEditionNumeroObjet write FEditionNumeroObjet;
    Property _29_EditionNomObtenteur : Boolean read FEditionNomObtenteur write FEditionNomObtenteur;
    Property _30_EditionNumeroLot : Boolean read FEditionNumeroLot write FEditionNumeroLot;
    Property _41_IdTypeAnalyse : longint read FIdTypeAnalyse write SetIdTypeAnalyse;
    Property _50_IdDispositif : longint read FIdDispositif write fIdDispositif;
  public
    SauveRapport : boolean;
  end;


  (* Classe composant *)
  TCtnHECRAP50 = class(TCustCtnHECRAP50)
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
   property CreateCtnLink;
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,Dictios,Constantes,ObjetsEssaiLib,CtnConsts;

constructor TCustCtnHECRAP50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  ClearContent;
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

procedure TCustCtnHECRAP50.ClearContent;
begin
  inherited ClearContent;
  FEditionResidu := true;
  FEditionStat := false;
  FEditionClasse := true;
  FSeuil := 5;
  FIdTestStatistique := IDTestNewmanKeuls;
end;

class procedure TCustCtnHECRAP50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTestStatistique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Test Statistique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTestStatistique;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Seuil') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Seuil (en %)';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('EditionResidu') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition Résidu';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionStat') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition détail analyse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IndiceTableau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Indice Tableau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionClasse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition Classe';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdRefDonneeClasser') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdDonneeClasser') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdRefDonneeIndicer') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdDonneeIndicer') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('EditionProtocole') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionDispositif') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionDonnees') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionInformations') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionImplantation') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionExperimentateur') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionNumeroObjet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition numéro objet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionNumeroLot') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition numéro de lot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('EditionNomObtenteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Edition nom obtenteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeAnalyse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Type statistique possible';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeAnalyseDispositif;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdDispositif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Type d''analyse du Dispositif';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDispositif;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECRAP50.SetIdentobj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := Value;
end;

procedure TCustCtnHECRAP50.SetIdTestStatistique (value : longint);
begin
  if Value < NewID then
     FIdTestStatistique := Value +1800000
    else
     FIdTestStatistique := Value;
end;

procedure TCustCtnHECRAP50.SetIdDonneeClasser (value: longint);
begin
  if FIdDonneeClasser <> Value then Modified := true;
  FIdDonneeClasser := Value;
end;

procedure TCustCtnHECRAP50.SetIdRefDonneeClasser (value: longint);
begin
  if FIdRefDonneeClasser <> Value then Modified := true;
  FIdRefDonneeClasser := Value;
end;

procedure TCustCtnHECRAP50.SetIdDonneeIndicer (value: longint);
begin
  if FIdDonneeIndicer <> Value then Modified := true;
  FIdDonneeIndicer := Value;
end;

procedure TCustCtnHECRAP50.SetIdRefDonneeIndicer (value: longint);
begin
  if FIdRefDonneeIndicer <> Value then Modified := true;
  FIdRefDonneeIndicer := Value;
end;

procedure TCustCtnHECRAP50.SetIdTypeAnalyse (value: longint);
begin
  if fIdTypeAnalyse <> value then Modified := true;
  FIdTypeAnalyse := Value;
end;

function TCustCtnHECRAP50.GetLibelleTest : AnsiString;
begin
  if Dictionnaires = nil then exit;
  Result := Dictionnaires.IdToLibelle (idDic [diDicTestStatistique],cLangage,0,IdTestStatistique,Self.AliasDatabase);
end;

{TCtnHecRAp50}
function TCtnHECRAP50.GetTableName : String;
begin
  Result := 'HECRAP50';
end;

function TCtnHECRap50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Local;
end;

function TCtnHECRAp50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRAp50;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECRAP50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECRAP50,TCtnHECRAP50]);
  except
  end;
 
end.
