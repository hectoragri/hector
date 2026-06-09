{ 24/02/2017 21:52:39 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.126)  }
{ 18/02/2016 00:39:54 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/08/2014 13:40:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 17/01/2011 23:08:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 16/04/2007 18:18:58 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/03/2004 15:21:27 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecTys50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  DB,
{$ifndef HectorLib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTYS50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FIdTypeDonnee : longint;
    FCleFichier : word;
    FDateRealisation : TDate;
    FOrdre : word;
    FRepUtile : largeint;
    FNom : AnsiString;
    FEntete_Ligne1 : AnsiString;
    FEntete_Ligne2 : AnsiString;
    FEntete_Ligne3 : AnsiString;
    FEntete_Ligne4 : AnsiString;
    FUnite : AnsiString;
    FStat : Boolean;
    FDonManq : Boolean;
    FValDM : Double;
    FLgParc : Double;
    FNbRg : word;
    FEcartRg : Double;
    FEspSem : Double;
    FCoefCalc : Double;
    FActif : Boolean;
    FSomme : Boolean;
    FCalcul : Boolean;
    FOrdreTri : Boolean;
    FAddition : Boolean;
    FNotGenere : Boolean;
    FTransf : Boolean;
    FTypeTransf : longint;
    FDecSaisie : word;
    FValMax : Double;
    FIndicCree : Boolean;
    FDecimale : word;
    FIdUniteSaisie : longint;
    FIdUniteCalcul : longint;
    FIdTypeMesure : longint;
    FInternet : Boolean;
    FLectureSeule : Boolean;
//    FIDENTVALIDATION : AnsiString;
    FFormuleCalcMesure : AnsiString;
    FValidation : Boolean;
    FIdIDENTVALIDATION : longint;
    fIdTypeAnalyse : longint;
    FIdVersion : longint;
    FDateModification : TDate;
//    FIdOrdreCreation : integer;
    FRepUtile2 : int64;
    fIdTypeAcces : integer;
    fFormuleCalculeTransformation : boolean;
//    fValMin : Double;
//    fValMinChart : Double;
//    fValMaxChart : Double;
    fNbDonneeManquante : integer;
    fMinRepetition : integer;
    fUtiliseFormuleTemoin : Boolean;
    fIdInformation_Stade : integer;
    procedure SetIdTypeAnalyse (value : longint);
    function GetIdTypeAnalyse : longint;
    procedure SetLectureSeule (value : boolean);
    procedure SetValidation (value : boolean);
    function GetUtiliseFormuleTemoin : boolean;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property CleFichier : word read FCleFichier write FCleFichier;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property Ordre : word read FOrdre write FOrdre;
    Property RepUtile : largeint read FRepUtile write FRepUtile;
    Property Nom : AnsiString read FNom write FNom;
    Property Entete_Ligne1 : AnsiString read FEntete_Ligne1 write FEntete_Ligne1;
    Property Entete_Ligne2 : AnsiString read FEntete_Ligne2 write FEntete_Ligne2;
    Property Entete_Ligne3 : AnsiString read FEntete_Ligne3 write FEntete_Ligne3;
    Property Entete_Ligne4 : AnsiString read FEntete_Ligne4 write FEntete_Ligne4;
    Property Unite : AnsiString read FUnite write FUnite;
    Property Stat : Boolean read FStat write FStat;
    Property DonManq : Boolean read FDonManq write FDonManq;
    Property ValDM : Double read FValDM write FValDM;
    Property LgParc : Double read FLgParc write FLgParc;
    Property NbRg : word read FNbRg write FNbRg;
    Property EcartRg : Double read FEcartRg write FEcartRg;
    Property EspSem : Double read FEspSem write FEspSem;
    Property CoefCalc : Double read FCoefCalc write FCoefCalc;
    Property Actif : Boolean read FActif write FActif;
    Property Somme : Boolean read FSomme write FSomme;
    Property Calcul : Boolean read FCalcul write FCalcul;
    Property OrdreTri : Boolean read FOrdreTri write FOrdreTri;
    Property Addition : Boolean read FAddition write FAddition;
    Property NotGenere : Boolean read FNotGenere write FNotGenere;
    Property Transf : Boolean read FTransf write FTransf;
    Property TypeTransf : longint read FTypeTransf write FTypeTransf;
    Property DecSaisie : word read FDecSaisie write FDecSaisie;
    Property ValMax : Double read FValMax write FValMax;
    Property IndicCree : Boolean read FIndicCree write FIndicCree;
    Property Decimale : word read FDecimale write FDecimale;
    Property IdUniteSaisie : longint read FIdUniteSaisie write FIdUniteSaisie;
    Property IdUniteCalcul : longint read FIdUniteCalcul write FIdUniteCalcul;
    Property IdTypeMesure : longint read FIdTypeMesure write FIdTypeMesure;
    Property Internet : Boolean read FInternet write FInternet;
    Property LectureSeule : Boolean read FLectureSeule write SetLectureSeule;
//    property IDENTVALIDATION : AnsiString read FIdentValidation write fIdentValidation;
    property FormuleCalcMesure : AnsiString read FFormuleCalcMesure write fFormuleCalcMesure;
    Property Validation : Boolean read FValidation write SetValidation;
    property IdIDENTVALIDATION : longint read FIdIdentValidation write fIdIdentValidation;
    property IdTypeAnalyse : longint read getIdTypeAnalyse write setIdTypeAnalyse;
    Property DateModification : TDate read FDateModification write FDateModification;
    property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    property FormuleCalculeTransformation : boolean read fFormuleCalculeTransformation write fFormuleCalculeTransformation;
    property NbDonneeManquante : integer read fNbDonneeManquante write fNbDonneeManquante;
    property MinRepetition : integer read fMinRepetition write fMinRepetition;
    property UtiliseFormuleTemoin  : Boolean read GetUtiliseFormuleTemoin write fUtiliseFormuleTemoin;
    property IdInformation_stade : integer read fIdInformation_Stade write fIdInformation_Stade;
  published
    { Déclarations publiées }
    property CtnMaster;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property _03_CleFichier : word read FCleFichier write FCleFichier;
    Property _04_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _05_Ordre : word read FOrdre write FOrdre;
    Property _06_RepUtile : largeint read FRepUtile write FRepUtile;
    Property _07_Nom : AnsiString read FNom write FNom;
    Property _08_Entete_Ligne1 : AnsiString read FEntete_Ligne1 write FEntete_Ligne1;
    Property _09_Entete_Ligne2 : AnsiString read FEntete_Ligne2 write FEntete_Ligne2;
    Property _10_Entete_Ligne3 : AnsiString read FEntete_Ligne3 write FEntete_Ligne3;
    Property _11_Entete_Ligne4 : AnsiString read FEntete_Ligne4 write FEntete_Ligne4;
    Property _12_Unite : AnsiString read FUnite write FUnite;
    Property _13_Stat : Boolean read FStat write FStat;
    Property _14_DonManq : Boolean read FDonManq write FDonManq;
    Property _15_ValDM : Double read FValDM write FValDM;
    Property _16_LgParc : Double read FLgParc write FLgParc;
    Property _17_NbRg : word read FNbRg write FNbRg;
    Property _18_EcartRg : Double read FEcartRg write FEcartRg;
    Property _19_EspSem : Double read FEspSem write FEspSem;
    Property _20_CoefCalc : Double read FCoefCalc write FCoefCalc;
    Property _21_Actif : Boolean read FActif write FActif;
    Property _22_Somme : Boolean read FSomme write FSomme;
    Property _23_Calcul : Boolean read FCalcul write FCalcul;
    Property _24_OrdreTri : Boolean read FOrdreTri write FOrdreTri;
    Property _25_Addition : Boolean read FAddition write FAddition;
    Property _26_NotGenere : Boolean read FNotGenere write FNotGenere;
    Property _27_Transf : Boolean read FTransf write FTransf;
    Property _28_TypeTransf : longint read FTypeTransf write FTypeTransf;
    Property _29_DecSaisie : word read FDecSaisie write FDecSaisie;
    Property _30_ValMax : Double read FValMax write FValMax;
    Property _31_IndicCree : Boolean read FIndicCree write FIndicCree;
    Property _32_Decimale : word read FDecimale write FDecimale;
    Property _33_IdUniteSaisie : longint read FIdUniteSaisie write FIdUniteSaisie;
    Property _34_IdUniteCalcul : longint read FIdUniteCalcul write FIdUniteCalcul;
    Property _35_IdTypeMesure : longint read FIdTypeMesure write FIdTypeMesure;
    Property _37_Internet : Boolean read FInternet write FInternet;
    Property _130_DateModification : TDate read FDateModification write FDateModification;
    Property _140_RepUtile2 : int64 read FRepUtile2 write FRepUtile2;
    property _150_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    property _160_FormuleCalculeTransformation : boolean read fFormuleCalculeTransformation write fFormuleCalculeTransformation;
    property _170_NbDonneeManquante : integer read fNbDonneeManquante write fNbDonneeManquante;
    property _180_MinRepetition : integer read fMinRepetition write fMinRepetition;
    property _190_UtiliseFormuleTemoin  : Boolean read GetUtiliseFormuleTemoin write fUtiliseFormuleTemoin;
    property _200_IdInformation_stade : integer read fIdInformation_Stade write fIdInformation_Stade;
  end;


  (* Classe composant *)
type
  TCtnHECTYS50 = class(TCustCtnHECTYS50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure InternalCreateModel; override;
    function GetChildCtnClass : TCtnClass; override;
    function getTableName: String; override;
    function getAliasDatabase: String; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHECTYS502 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    procedure SetIdentObj (value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property CreateCtnLink;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
  private
  end;

  TCustCtnHECTYS502 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FIdTypeDonnee : longint;
    FCleFichier : word;
    FOrdre : word;
    FIdOrdreEdition : integer;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property CleFichier : word read FCleFichier write FCleFichier;
    Property Ordre : word read FOrdre write FOrdre;
    Property IdOrdreEdition : integer read FIdOrdreEdition write FIdOrdreEdition;
  published
    { Déclarations publiées }
    property CtnMaster;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_IdTypeDonnee : longint read FIdTypeDonnee write FIdTypeDonnee;
    Property _03_CleFichier : word read FCleFichier write FCleFichier;
    Property _05_Ordre : word read FOrdre write FOrdre;
  end;


  (* Classe composant *)
type
  TCtnHECTYS502 = class(TCustCtnHECTYS502)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function getTableName: String; override;
    function getAliasDatabase: String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Constantes;

constructor TCustCtnHECTYS50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECTYS50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTypeDonnee') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('CleFichier') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('DateRealisation') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('Ordre') do
   begin
     Visible := true;
   end;
   with FieldInfoByName ('RepUtile') do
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
   with FieldInfoByName ('Nom') do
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
     Size :=100;
   end;
   with FieldInfoByName ('Entete_Ligne1') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Entete_Ligne2') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Entete_Ligne3') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Entete_Ligne4') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Unite') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Stat') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('DonManq') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('ValDM') do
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
   with FieldInfoByName ('LgParc') do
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
   with FieldInfoByName ('NbRg') do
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
   with FieldInfoByName ('EcartRg') do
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
   with FieldInfoByName ('EspSem') do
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
   with FieldInfoByName ('CoefCalc') do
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
   with FieldInfoByName ('Actif') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('Somme') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('Calcul') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('OrdreTri') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('Addition') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('NotGenere') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('Transf') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('TypeTransf') do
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
   with FieldInfoByName ('DecSaisie') do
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
   with FieldInfoByName ('ValMax') do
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
   with FieldInfoByName ('IndicCree') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('Decimale') do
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
   with FieldInfoByName ('IdUniteSaisie') do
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
   with FieldInfoByName ('IdUniteCalcul') do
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
   with FieldInfoByName ('NbDonneeManquante') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre maxi données manquantes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 0;
     MaxValue := 0;
   end;
   with FieldInfoByName ('minRepetition') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre mini de répétitions';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 0;
     MaxValue := 99;
   end;
end;

procedure TCustCtnHECTYS50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;


procedure TCtnHECTYS50.InternalCreateModel;
begin
  // Pas de dataset
//  Dataset := CreateTable (self,Dataset,'Hector_Base','HECTYS50');
end;

function TCtnHECTYS50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTYS50.getTableName: String;
begin
   Result:='HECTYS50';
end;

function TCtnHECTYS50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTYS50;
end;

procedure TCustCtnHECTYs50.SetIdTypeAnalyse(value: Integer);
begin
(*
  if value = 0  then
     fIdTypeAnalyse := idAnalyseSansAjustement
   else
*)
     fIdTypeAnalyse := value;
end;

function TCustCtnHECTYs50.GetIdTypeAnalyse: longint;
begin
  if fIdTypeAnalyse = 0  then
     Result := idAnalyseSansAjustement
   else
     Result := fIdTypeAnalyse;
end;
function TCustCtnHECTYS50.GetUtiliseFormuleTemoin: boolean;
begin
  Result := fUtiliseFormuleTemoin;
  Result := True;
end;

procedure TCustCtnHecTys50.SetLectureSeule (value : boolean);
begin
  if not Modified then
     if FLectureSeule <> Value then Modified := true;
  FLectureSeule := value;
end;

procedure TCustCtnHecTys50.SetValidation (value : boolean);
begin
  if not Modified then
     if FValidation <> Value then Modified := true;
  FValidation := value;
end;

constructor TMasterCtnHECTYS502.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHecTys502.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.RenumIncIdObject := 10;
       CtnList.CtnDetail := TCtnHectys502.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
     end;
  inherited SetCreateCtnLink (value);
end;

class procedure TMasterCtnHECTYS502.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
end;

procedure TMasterCtnHECTYs502.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;


constructor TCustCtnHECTYS502.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

class procedure TCustCtnHECTYS502.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
end;

procedure TCustCtnHECTYS502.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECTYS502.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTYS502.getTableName: String;
begin
   Result:='HECTYS50';
end;

function TCtnHECTYS502.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTYS502;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECTYS502,TCtnHECTYS50,TCtnHECTYS502]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTYS50,TCtnHECTYS50,TCustCtnHECTYS502,TCtnHECTYS502,TMasterCtnHECTYS502]);
  except
  end;
end.
