{ 30/01/2006 17:34:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UObjMethodeComifer;

// Calcul de la Méthode Comifer

interface

uses
  classes, Collection;

const
  k_typefertilisation_minerale = 100;
  k_typefertilisation_organique = 200;
  k_typefertilisation_ecume = 300;

  // Type de conseils P2O5 / K2O :
  k_typeconseil_P2O5 = 100;
  k_typeconseil_K2O = 200;

type

  TCulture = class (TObject)
  private
    FDateImplantation : Tdatetime;
    FDateRecolte : Tdatetime;
    FEnfouissementResidus : boolean;
    function GetAnneeCampagne : integer;
     //

  public
    Nature : integer;
    ValeurRendement : double;
    UniteRendement : integer;

    function Exportation ( aTypeConseil : integer ) : double;
    function TauxExportation (aTypeConseil : integer) : double;

    property EnfouissementResidus : Boolean read FEnfouissementResidus write FEnfouissementResidus;
    property DateRecolte : TDateTime read FDateRecolte write FDateRecolte;
    property DateImplantation : TDateTime read FDateImplantation write FDateImplantation;
    // Année pour la quelle cette culture est prise en compte
    property Annee : integer read GetAnneeCampagne;

{
    property ExportationP2O5 : double read getExportationP2O5;
    property ExportationK2O : double read getExportationK2O;
    property RendementP2O5 : double read getRendementP2O5;
    property RendementK2O : double read getRendementK2O;
    property TauxExportationP2O5 : double read getTauxExportationP2O5;
    property TauxExportationK2O : double read getTauxExporationK2O;
}
  end;

  TCultures = class (TObjectList)
  private
  public
    procedure add(aNature : integer; aValeurRendement : double; aUniteRendement : integer; aEnfouissementResidus : boolean; aDateRecolte : TdateTime; aDateImplantation : Tdatetime); overload;
    function getEnfouissementResidus_fromAnnee(aAnnee : integer) : boolean;
  end;

  TAnalyse = class(TObject)
  private
  public
    TypeAnalyse : Integer;
    Analyse : Integer;
    Date : TDateTime;
    ValeurResultat : Double;
    UniteResultat : Integer;
  protected
  end;

  TAnalyses = class (TObjectList)
  private
  public
    procedure add(aTypeAnalyse : integer; aAnalyse : integer; aDate: Tdatetime; aValeurResultat : Double; aUniteResultat : integer);overload;
  end;

  TFertilisation = class(TObject)
  private
    function GetAnneeCampagne : integer;
    function Apport (aTypeConseil : integer) : double;
  public
    TypeFertilisation : integer;
    Fertilisation : integer;
    DateApport : tdatetime;
    UniteApport : integer;
    Composition : TAnalyses;
    QuantiteApportee : integer;
    {
    property ApportP2O5 : double read GetApportP2O5;
    property ApportK2O : double read GetApportK2O;
    }
    property Annee : integer read GetAnneeCampagne;
  end;

  TFertilisations = class (TObjectList)
  private
  public
    procedure add(aTypeFertilisation : Integer; aFertilisation : Integer; aDateApport : TDateTime; aUniteApport : Integer; aQuantiteApportee : Integer);overload;
  end;

  TObjMethodeComifer = class(TObject)
  private
    FFertilisations : TFertilisations;
    FCultures : TCultures;
    FAnalyses : TAnalyses;
    FDateConseil : tdatetime;
    Fcommune : integer;
    FanneeN : integer;
    FanneeN_1 : integer;
    FanneeN_2 : integer;
  private
    // Bilan K2O
    FDoseApportMineralPreconiseK2O : double;
    FDoseApportK2O : double;
    FFertilisationOrganiqueK2O_AnneeN : double;
    FCoefK2O : double;
    FDevenirPrecedentK2O_Anne1 : boolean;
    FPasseFertilisationK2O : integer;
    FExigenceK2O : integer;
    FSSK2O : integer;
    FPFK2O : integer;
    FTrenforceK2O : double;
    FTimpasseK2O : double;
    FTeneurActuelleK2O : double;

    FBilanK2O_Annees1et2 : double;
    FBilanK2O_Annee1 : double;
    FBilanK2O_Annee2 : double;

    FExportationK2O_AnneeN : double;
    FExportationK2O_Annee1 : double;
    FExportationK2O_Annee2 : double;

    FFertilisationK2O_Annee1 : double;
    FFertilisationK2O_minerale_Annee1 : double;
    FFertilisationK2O_organique_Annee1 : double;
    FFertilisationK2O_ecumes_Annee1 : double;

    FFertilisationK2O_Annee2 : double;
    FFertilisationK2O_minerale_Annee2 : double;
    FFertilisationK2O_organique_Annee2 : double;
    FFertilisationK2O_ecumes_Annee2 : double;

    function CalculeBilanK20: double;
  private
    //Bilan P2O5
    FDoseApportMineralPreconiseP2O5 : double;

    FDoseApportP2O5 : double;
    FFertilisationOrganiqueP2O5_AnneeN : double;

    FCoefP2O5 : double;
    FPasseFertilisationP2O5 : integer;
    FExigenceP2O5 : integer;
    FSSP2O5 : integer;
    FPFP2O5 : integer;
    FTrenforceP2O5 : double;
    FTimpasseP2O5 : double;
    FTeneurActuelleP2O5 : double;
    FBilanP2O5_Annees1et2 : double;
    FBilanP2O5_Annee1 : double;
    FBilanP2O5_Annee2 : double;
    FExportationP2O5_AnneeN : double;
    FExportationP2O5_Annee1 : double;
    FExportationP2O5_Annee2 : double;
    FFertilisationP2O5_Annee1 : double;
    FFertilisationP2O5_Annee2 : double;
    FFertilisationP2O5_organique_Annee1 : double;
    FFertilisationP2O5_organique_Annee2 : double;
    FFertilisationP2O5_ecumes_Annee1 : double;
    FFertilisationP2O5_ecumes_Annee2 : double;
    FFertilisationP2O5_minerale_Annee1 : double;
    FFertilisationP2O5_minerale_Annee2 : double;
    function CalculeBilanP2O5: double;
  private
    // commun P2O5 / K2O
    FTypeDeSol : integer;
    function getCampagneConseil : integer;
  private
    // fonction de calcul
    function DoseApportMineralPreconise (aTypeConseil : integer) : double;
    function DoseApport(aTypeConseil : integer) : double;
    function FertilisationOrganique_AnneeN (aTypeConseil : integer) : double;
    function Coef (aTypeConseil : integer) : Double;
    function Exportation_AnneeN (aTypeConseil : integer) : double;
    function PasseFertilisation (aTypeConseil : integer) : integer;
    function Exigence (aTypeConseil : integer) : integer;
    function SS (aTypeConseil : integer) : integer;
    function PF (aTypeConseil : integer) : Integer;
    function TypeSol : integer;
    function Trenforce (aTypeConseil : integer) : double;
    function Timpasse (aTypeConseil : integer) : double;
    function TeneurActuelle (aTypeConseil : integer) : double;
    function Bilan_Annees1et2 (aTypeConseil : integer) : double;
    function Bilan_Annee1 (aTypeConseil : integer) : double;
    function Bilan_Annee2 (aTypeConseil : integer) : double;
    function Fertilisation_Annee1 (aTypeConseil : integer) : double;
    function Exportation_Annee1 (aTypeConseil : integer) : double;
    function Fertilisation_Annee2 (aTypeConseil : integer) : double;
    function Exportation_Annee2 (aTypeConseil : integer) : double;
    function Fertilisation_minerale_Annee1 (aTypeConseil : integer) : double;
    function Fertilisation_minerale_Annee2 (aTypeConseil : integer) : double;
    function Fertilisation_ecumes_Annee1 (aTypeConseil : integer) : double;
    function Fertilisation_ecumes_Annee2 (aTypeConseil : integer) : double;
    function Fertilisation_organique_Annee1 (aTypeConseil : integer) : double;
    function Fertilisation_organique_Annee2 (aTypeConseil : integer) : double;

    // fonction avec année en paramètre
    function FertilisationFromYear( aTypeConseil : integer; aYear : integer )  : double;
    function FertilisationMineraleFromYear( aTypeConseil : integer; aYear : integer) : double;
    function FertilisationOrganiqueFromYear( aTypeConseil : integer; aYear : integer) : double;
    function FertilisationEcumeFromYear( aTypeConseil : integer; aYear : integer) : double;
    function ExportationFromYear( aTypeConseil : integer; aYear : integer) : double;


    {
    // Lecture - Ecriture
    // Niveau 1
    property DoseApportMineralPreconise : double read getDoseApportMineralPreconise;
    // Niveau 2
    property DoseApportP2O5 : double read getDoseApportP2O5;
    property FertilisationOrganiqueP2O5_AnneeN : double read getFertilisationOrganiqueP2O5_AnneeN;
    // Niveau 3
    property  Coef : Double read getCoefP2O5;
    //property  Exportation_AnneeN : double read getExportationP2O5_AnneeN;
    // Niveau 4
    property  PasseFertilisation : integer read getPasseFertilisationP2O5;
    property  Exigence : integer read getExigenceP2O5;
    property  SS : integer read getSS;
    // Niveau 5
    property  PF : integer read getPF;
    property TypeSol : integer read getTypeSol;
    // --
    property  Trenforce : double read getTrenforce;
    property  Timpasse : double read getTimpasse;
    property  TeneurActuelleP2O5 : double read getTeneurActuelleP2O5;
    // Niveau 6
    property  BilanP2O5_Annees1et2 : double read getBilanP2O5_Annees1et2;
    // Niveau 7
    property  BilanP2O5_Annee1 : double read getBilanP2O5_Annee1;
    property  BilanP2O5_Annee2 : double read getBilanP2O5_Annee2;
    // niveau 8
    property  FertilisationP2O5_Annee1 : double read getFertilisationP2O5_Annee1;
    property  ExportationP2O5_Annee1 : double read getExportationP2O5_Annee1;
    property  FertilisationP2O5_Annee2 : double read getFertilisationP2O5_Annee2;
    property  ExportationP2O5_Annee2 : double read getExportationP2O5_Annee2;
    // niveau 9
    property  FertilisationP2O5_Minerale_Annee1 : double read getFertilisationP2O5_minerale_Annee1;
    property  FertilisationP2O5_Organique_Annee1 : double read getFertilisationP2O5_organique_Annee1;
    property  FertilisationP2O5_Ecumes_Annee1 : double read getFertilisationP2O5_ecumes_Annee1;
    property  FertilisationP2O5_Minerale_Annee2 : double read getFertilisationP2O5_minerale_Annee2;
    property  FertilisationP2O5_Organique_Annee2 : double read getFertilisationP2O5_organique_Annee2;
    property  FertilisationP2O5_Ecumes_Annee2 : double read getFertilisationP2O5_ecumes_Annee2;
    }

  public
    constructor create;
    destructor destroy;

    // K2O
    property  DoseApportMineralPreconiseK2O : double read FDoseApportMineralPreconiseK2O;

    // P2O5
    // Variables de calcul intermédiaire
    // Niveau 1
    property  DoseApportMineralPreconiseP2O5 : double read FDoseApportMineralPreconiseP2O5;
    // Niveau 2
    property DoseApportP2O5 : double read FDoseApportP2O5;
    property FertilisationOrganiqueP2O5_AnneeN : double read FFertilisationOrganiqueP2O5_AnneeN;
    // Niveau 3
    property  CoefP2O5 : Double read FCoefP2O5;
    //property  Exportation_AnneeN : double read getExportationP2O5_AnneeN;
    // Niveau 4
    property  PasseFertilisationP2O5 : integer read FPasseFertilisationP2O5;
    property  ExigenceP2O5 : integer read FExigenceP2O5;
    property  SSP2O5 : integer read FSSP2O5;
    // Niveau 5
    property  PFP2O5 : integer read FPFP2O5;
    //property TypeSol : integer read getTypeSol;
    // --
    property  TrenforceP2O5 : double read FTrenforceP2O5;
    property  TimpasseP2O5 : double read FTimpasseP2O5;
    property  TeneurActuelleP2O5 : double read FTeneurActuelleP2O5;
    // Niveau 6
    property  BilanP2O5_Annees1et2 : double read FBilanP2O5_Annees1et2;
    // Niveau 7
    property  BilanP2O5_Annee1 : double read FBilanP2O5_Annee1;
    property  BilanP2O5_Annee2 : double read FBilanP2O5_Annee2;
    // niveau 8
    property  FertilisationP2O5_Annee1 : double read FFertilisationP2O5_Annee1;
    property  ExportationP2O5_Annee1 : double read FExportationP2O5_Annee1;
    property  FertilisationP2O5_Annee2 : double read FFertilisationP2O5_Annee2;
    property  ExportationP2O5_Annee2 : double read FExportationP2O5_Annee2;
    // niveau 9
    property  FertilisationP2O5_Minerale_Annee1 : double read FFertilisationP2O5_minerale_Annee1;
    property  FertilisationP2O5_Organique_Annee1 : double read FFertilisationP2O5_organique_Annee1;
    property  FertilisationP2O5_Ecumes_Annee1 : double read FFertilisationP2O5_ecumes_Annee1;
    property  FertilisationP2O5_Minerale_Annee2 : double read FFertilisationP2O5_minerale_Annee2;
    property  FertilisationP2O5_Organique_Annee2 : double read FFertilisationP2O5_organique_Annee2;
    property  FertilisationP2O5_Ecumes_Annee2 : double read FFertilisationP2O5_ecumes_Annee2;

    // COMMUN
    property CampagneConseil : integer read GetCampagneConseil;
    procedure CalculeBilanP2O5K2O;
    Function VerificationParametres : boolean; // a compléter
  end;

implementation

uses JvJclUtils,uStockageMethodeComifer, sysutils;

{ TObjMethodeComifer }

constructor TObjMethodeComifer.create;
begin
// Creation objet de stockage des conseils
  FFertilisations := TFertilisations.Create;
  FCultures := TCultures.Create;
  FAnalyses := TAnalyses.Create;
// Definition Années N, N-1, N-2 :
  FanneeN := GetCampagneConseil;
  FanneeN_1 := FanneeN-1;
  FanneeN_2 := FanneeN-2;
end;

destructor TObjMethodeComifer.destroy;
begin
// Destruction de l'objet de stockage des conseils
  FFertilisations.Free;
  FCultures.Free;
  FAnalyses.Free;
end;

function TObjMethodeComifer.GetCampagneConseil: integer;
begin
  // A quelle Campagne appartient ce conseil ?
  if ( (ExtractMonth(FDateConseil) >= 7) and (ExtractMonth(FDateConseil) <= 3) )  then
    result := ExtractYear(FDateConseil) + 1
  else
    result := ExtractYear(FDateConseil);
end;

function TObjMethodeComifer.ExportationFromYear(aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TCulture;
begin
  result := 0;
  // balayage des cultures
  for i := 0 to FCultures.Count-1 do
  begin
    item := TCulture(self.FCultures.items[i]);
    with item do
      // Si ayear = Année on cumule
      if (item.GetAnneeCampagne = aYear) then
        begin
          // exprimées en kg de P2O5/ha
          result := result + item. Exportation(aTypeconseil);
        end;
  end;
end;

function TObjMethodeComifer.FertilisationFromYear(aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TFertilisation;
begin
  // Calcul la somme des fertilisations minérales, organiques et ecumes
  result := FertilisationMineraleFromYear(aTypeconseil, aYear) + FertilisationOrganiqueFromYear(aTypeconseil, aYear) + FertilisationEcumeFromYear(aTypeconseil, aYear);
end;

function TObjMethodeComifer.FertilisationMineraleFromYear(
  aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TFertilisation;
begin
  result := 0;
  // balayage de la collection des cultures
  for i := 0 to Ffertilisations.Count-1 do
  begin
    item := Tfertilisation(self.FFertilisations.items[i]);
    with item do
      // si ayear = Année on cumule
      if ( (item.GetAnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_minerale) )  then
        begin
          // attention conversions d'unité à faire ...
          result := result + item.QuantiteApportee;
        end;
  end;
end;

function TObjMethodeComifer.FertilisationOrganiqueFromYear(
  aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TFertilisation;
begin
  result := 0;
  // balayage de la collection des cultures
  for i := 0 to Ffertilisations.Count-1 do
  begin
    item := Tfertilisation(self.FFertilisations.items[i]);
    with item do
      // si ayear = Année on cumule
      if ( (item.GetAnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_organique) )  then
        begin
          // attention conversions d'unité à faire ...
          // convertir vers des kg de P2O5 / ha
          result := result + item.QuantiteApportee;
        end;
  end;
end;

function TObjMethodeComifer.FertilisationEcumeFromYear(
  aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TFertilisation;
begin
  result := 0;
  // balayage de la collection des cultures
  for i := 0 to Ffertilisations.Count-1 do
  begin
    item := Tfertilisation(self.FFertilisations.items[i]);
    with item do
      // si ayear = Année on cumule
      if ( (item.GetAnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_minerale) )  then
        begin
          if (aTypeconseil = k_typeconseil_P2O5) then
          begin
            // attention conversions d'unité à faire ...
            result := result + item.apport(aTypeconseil);
          end
        else
          begin
            // attention conversions d'unité à faire ...
            result := result + item.apport(aTypeconseil);
          end
        end;
  end;
end;


function TObjMethodeComifer.VerificationParametres: boolean;
begin
  // Vérification des données :

    // Date apport envisagé / calendrier des cultures :
       // Déduction de l'année correspondant à la campagne N

    // Deux campagnes avec culture avant la culture à fertiliser
       // trous dans une campagne ???
       // bloquant

    // Continuité de l'enchaînement des cultures :
       // Il ne doit pas y avoir d'année sans culture
       // bloquant

    // 1 betterave dans la rotation  (N-2, N-1, N) :
       // bloquant

    // Pour chaque campagne respect du nb d'information maxi :
       // - 2 FM,
       // - 3 FO,
       // - 1 EC,
       // - 2 cultures.
       // bloquant

    // Analyse de sol récente :
      // Moins de 3 mois / date du conseil
       // non bloquant

  // Bilan des données :
    // Récapitulatif pour les années N-1, et N-2
    // Récapitulatif pour l'années N
end;

function TObjMethodeComifer.DoseApportMineralPreconise (aTypeconseil : integer) : double;
begin
  //  la dose d'apport mineral preconisé
  // elle est exprimée en kg de P205 / ha
  // est égale à la différence entre la dose d' apport
  // et les fournitures organiques de l'année
  result := DoseApport(aTypeConseil) - FertilisationOrganique_AnneeN(aTypeConseil);
end;

function TObjMethodeComifer.FertilisationOrganique_AnneeN (aTypeconseil : integer) : double;
begin
  // Fertilisation organique année n :
  // elle est exprimée en kg de P205 / ha
  result := FertilisationOrganiqueFromYear(aTypeconseil, FanneeN);

end;

function TObjMethodeComifer.DoseApport(aTypeConseil : integer): double;
begin
  // calcul de la dose d'apport
  // elle est exprimée en kg de P205 / ha
  // elle est fonction de l'exportation de la culture en cours
  // et du coefficient
  if (aTypeConseil = k_typeconseil_P2O5) then
    begin
      FDoseApportP2O5 := Exportation_AnneeN(aTypeConseil) * Coef(aTypeConseil);
    end
  else
    begin
      FDoseApportK2O := Exportation_AnneeN(aTypeConseil) * Coef(aTypeConseil);
    end;
end;

function TObjMethodeComifer.Coef (aTypeConseil : integer) : Double;
begin
  //  tableau 6
  //  ---------
  // - dépend du Passé de fertilisation
  // - des exigneces de la culture
  // - du SS
  // (- Devenir Précédents n-1) seulement pour K2O

  // renvoi un double
  // faire une version simplifiée pour les tests ...
  if ( aTypeConseil = k_typeconseil_P2O5 ) then
    begin
      // P2O5
      if (PasseFertilisation(aTypeConseil) = 100) and (Exigence(aTypeConseil) = 100) and (SS(aTypeConseil) = 100) then
        result := 0.5;
        FCoefP2O5 := result;
    end
  else
    begin
      // K2O

      // Devenir du précedent n-1
      FDevenirPrecedentK2O_Anne1 := Fcultures.getEnfouissementResidus_fromAnnee(FanneeN_1);
      
      if (PasseFertilisation(aTypeConseil) = 100) and (Exigence(aTypeConseil) = 100) and (SS(aTypeConseil) = 100) then
        result := 0.6;
        FCoefK2O := result;
    end;
end;

function TObjMethodeComifer.PasseFertilisation (aTypeConseil : integer) : integer;
begin
  // correspond au tableau 8
  //   Passe fertilisation = f(Type de sol, PF)
  if (aTypeConseil = k_typeconseil_P2O5) then
    begin
      // P2O5
      // calcul du passe de fertilisation :
      // calcul pour test en dur
      // après sera calculé à partir des valeurs d'une table
      if ( TypeSol = 100 ) and ( PF(aTypeConseil) = 100 ) then
        result := 100;
      // stockage des données intermédiares
      FPasseFertilisationP2O5 := result;
    end
  else
    begin
      //  K2O
      if ( TypeSol = 100 ) and ( PF(aTypeConseil) = 100 ) then
        result := 100;
      // stockage des données intermédiares
      FPasseFertilisationK2O := result;
    end;
end;

function TObjMethodeComifer.PF (aTypeConseil : integer) : Integer;
var
  seuilB1 : double;
  seuilB2 : double;
  seuilB3 : double;
  seuilB4 : double;
begin
  // Tableau 4.1
  // dépend :
  // - seuils
  // - bilan 2 ans

  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      // Calcul P2O5

      //chargement des seuils :
      seuilB1 := 100;
      seuilB2 := 200;
      seuilB3 := 100;
      seuilB4 := 200;

      // Resultat
      if (seuilB1 > Bilan_Annees1et2(aTypeConseil) ) and (seuilB2 > Bilan_Annees1et2(aTypeConseil) ) and (seuilB3 > Bilan_Annees1et2(aTypeConseil) ) and (seuilB4 > Bilan_Annees1et2(aTypeConseil) ) then
        result := 100;
        // stockage résultat intermédiaire
        FPFP2O5 := result;
    end
  else
    begin
      // Calcul K2O
      result := 200;
      FPFK2O := result;
    end;

end;

function TObjMethodeComifer.Bilan_Annees1et2 (aTypeConseil : integer) : double;
begin
  // le bilan sur deux ans
  // prend en compte les bilan n-1 et n-2 avec des coefficients differents

  result := (2 * Bilan_Annee1(aTypeConseil) + Bilan_Annee2(aTypeConseil)) / 3;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FBilanP2O5_Annees1et2 := result;
    end
  else
    begin
      FBilanK2O_Annees1et2 := result;
    end;
end;

function TObjMethodeComifer.Bilan_Annee1 (aTypeConseil : integer) : double;
begin
  // différence entre les fournitures et les exportations
  result := ( Fertilisation_Annee1(aTypeConseil) - Exportation_Annee1(aTypeConseil) );

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FBilanP2O5_Annee1 := result;
    end
  else
    begin
      FBilanK2O_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Bilan_Annee2 (aTypeConseil : integer) : double;
begin
  // différence entre les fournitures et les exportations
  result := ( Fertilisation_Annee2(aTypeConseil) - Exportation_Annee2(aTypeConseil) );

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FBilanP2O5_Annee2 := result;
    end
  else
    begin
      FBilanK2O_Annee2 := result;
    end;

 end;

function TObjMethodeComifer.Fertilisation_Annee1 (aTypeConseil : integer) : double;
begin
  // Somme des fetilisation de l'année n-1
  result := FertilisationFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_Annee1 := result;
    end
  else
    begin
      FFertilisationK2O_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Exigence (aTypeConseil : integer) : integer;
begin
  if (aTypeConseil = k_typeconseil_P2O5) then
    begin
      // P2O5

      // dépend de la nature de la culture
      // Tableau 5
      result := 100;
    end
  else
    begin
      // K2O
      result := 100;
    end;
end;


function TObjMethodeComifer.Exportation_Annee1 (aTypeConseil : integer) : double;
begin
  //  Exportations de l'année N-1
  result := ExportationFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FExportationP2O5_Annee1 := result;
    end
  else
    begin
      FExportationK2O_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Exportation_Annee2 (aTypeConseil : integer) : double;
begin
  //  Exportations de l'année N-2
  result := ExportationFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FExportationP2O5_Annee2 := result;
    end
  else
    begin
      FExportationK2O_Annee2 := result;
    end;

end;

function TObjMethodeComifer.Exportation_AnneeN (aTypeConseil : integer) : double;
begin
  //  Exportations de l'année N
  result := ExportationFromYear(aTypeConseil, FanneeN);
  if (aTypeConseil = k_typeconseil_p2O5) then
    FExportationP2O5_AnneeN := result
  else
    FExportationK2O_AnneeN := result;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FExportationP2O5_AnneeN := result;
    end
  else
    begin
      FExportationK2O_AnneeN := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_Annee2 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_Annee2 := result;
    end
  else
    begin
      FFertilisationK2O_Annee2 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_ecumes_Annee1 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationEcumeFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_ecumes_Annee1 := result;
    end
  else
    begin
      FFertilisationK2O_ecumes_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_ecumes_Annee2 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationEcumeFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_ecumes_Annee2 := result;
    end
  else
    begin
      FFertilisationK2O_ecumes_Annee2 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_minerale_Annee1 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationMineraleFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_minerale_Annee1 := result;
    end
  else
    begin
      FFertilisationK2O_minerale_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_minerale_Annee2 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationMineraleFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_minerale_Annee2 := result;
    end
  else
    begin
      FFertilisationK2O_minerale_Annee2 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_organique_Annee1 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationOrganiqueFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_organique_Annee1 := result;
    end
  else
    begin
      FFertilisationK2O_organique_Annee1 := result;
    end;

end;

function TObjMethodeComifer.Fertilisation_organique_Annee2 (aTypeConseil : integer) : double;
begin
  //
  result :=  FertilisationOrganiqueFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FFertilisationP2O5_organique_Annee2 := result;
    end
  else
    begin
      FFertilisationK2O_organique_Annee2 := result;
    end;

end;

function TObjMethodeComifer.SS (aTypeConseil : integer) : integer;
begin
  // relation définie dans le tableau 9
  //  dépend :
  // - T
  // - Trenf
  // - Timp

  result := 100;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FSSP2O5 := result;
    end
  else
    begin
      FSSK2O := result;
    end;

end;

function TObjMethodeComifer.Timpasse (aTypeConseil : integer) : double;
begin
  // Dépend :
  // - type d'analyse
  // - type de sol
  // - exigences de la culture

  // relation dans le tableau 3
  result := 100;
  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FTimpasseP2O5 := result;
    end
  else
    begin
      FTimpasseK2O := result;
    end;

end;

function TObjMethodeComifer.Trenforce (aTypeConseil : integer) : double;
begin
  // Dépend :
  // - type d'analyse
  // - type de sol
  // - exigences de la culture

  // relation dans le tableau 2
  result := 100;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FTrenforceP2O5 := result;
    end
  else
    begin
      FTrenforceK2O := result;
    end;

end;


function TObjMethodeComifer.TypeSol: integer;
begin
  // type de sol ...

  // extrait d'ou ?
  result := 100;
  FTypeDeSol := result;

end;

function TObjMethodeComifer.TeneurActuelle (aTypeConseil : integer): double;
var
  I : integer;
  item : TAnalyse;
begin
  // Teneur actuelle :
  // Attention aux unité traduction possible ...

  // balayage arret sur la première ligne pour P2O5
  for i := 0 to FAnalyses.Count-1 do
  begin
    item := Tanalyse(FAnalyses.items[i]);
    with item do
       if (aTypeConseil = k_typeconseil_P2O5) then
         begin
           // si analyse en P2O5 :
           if (item.TypeAnalyse = 100 )  then
             begin
               // attention conversions d'unité à faire ...
               //result := result + item.FQuantiteApportee;
               if (item.UniteResultat = 100) then
                 result := item.ValeurResultat /100;
               if (item.UniteResultat = 200) then
                 result := item.ValeurResultat;
             end;
         end
       else
         begin
           // si analyse en K2O :

         end
  end;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      FTeneurActuelleP2O5 := result;
    end
  else
    begin
      FTeneurActuelleK2O := result;
    end;

end;

procedure TObjMethodeComifer.CalculeBilanP2O5K2O;
begin
//

  // Réalisation du calcul

  // Calculs :
  // Calcul bilan N-1

    // get fertilisation from year (N-1)
    // get exportations from year (N-1)


  // Calcul bilan N-2

    // get fertilisation from year (N-2)
    // get exportations from year (N-2)

  // Bilan N-1 et N-2

    // 2/3 B1 - 1/3 B2

  // Bilan pour l'année N

    // get fertilisations from year (N)
    // get exportations from year (N)

{
  // Dose conseillée
  // calcul :
    // bilan n-1
    Fertilisation_Annee1 := ;
    Exportation_Annee1 := getExportationFromYear(FanneeN_1);
    Bilan_Annee1 := Fertilisation_Annee1 - Exportation_Annee1;

    // bilan n-2
    Fertilisation_Annee2 := getfertilisationFromYear(FanneeN_2);
    Exportation_Annee2 := getExportationFromYear(FanneeN_2);
    Bilan_Annee2 := Fertilisation_Annee2 - Exportation_Annee2;

    // bilan n-1 et n-2
    Bilan_Annees1et2 := (2 * Bilan_Annee1 + Bilan_Annee2) / 3;

    // PF
    PF := 0;

    // Passe de fertilisation :
}


  // Essai création :
    FCultures.add(100,100,100,true,100,100);
    FFertilisations.add(100,100,100,100,100);
    FAnalyses.add(100,100,100,100,100);

  //  Calcule Bilan P2O5 K2O
    FDoseApportMineralPreconiseK2O := DoseApport(k_typeconseil_K2O) - FertilisationOrganique_AnneeN(k_typeconseil_K2O);
    FDoseApportMineralPreconiseP2O5 := DoseApport(k_typeconseil_P2O5) - FertilisationOrganique_AnneeN(k_typeconseil_P2O5);
end;


function TObjMethodeComifer.CalculeBilanK20: double;
begin

end;

function TObjMethodeComifer.CalculeBilanP2O5: double;
begin

end;

{ TCulture }

function TCulture.getAnneeCampagne: integer;
begin
  // A quelle campagne est associé cette culture ?
  // Date de récolte  ?    (validé par RD)
  // ( majorité des mois en culture ? )
  result := ExtractYear(FDateRecolte);
end;


function TCulture.Exportation ( aTypeConseil : integer ) : double;
var
  ExportationEnRendement : double;
begin
  // dépend :
  // ValeurRendement ( t de ms / ha) ???
  // taux d'exportation en kg P2O5 / t ms de la culture

  result :=  ValeurRendement * TauxExportation( aTypeConseil );
end;


function TCulture.TauxExportation ( aTypeConseil : integer ) : double;
begin

  // Dépend de la nature de la culture
  // Valeur de rendement
  // Relation du tableau 10

  if ( aTypeConseil = k_Typeconseil_P2O5 ) then
    begin
      // >> P2O5
      result := 100;
    end
  else
    begin
      // >> K2O
      result := 200;
    end;
end;


{ TFertilisation }

function TFertilisation.GetAnneeCampagne: integer;
begin
  // A quelle campagne est associé cette fertilisation ?
  // Jan - Jt : n
  // Jt - Mars : n+1

  if ( (ExtractMonth(DateApport) >= 7) and  (ExtractMonth(DateApport) <= 3) )  then
    result := ExtractYear(DateApport) + 1
  else
    result := ExtractYear(DateApport);
end;

function TFertilisation.Apport ( aTypeConseil : integer ) : double;
var
  compositionP2O5 : double;
  i : integer;
  item : TAnalyse;
begin
  if ( aTypeConseil = k_Typeconseil_P2O5 ) then
    begin
      // - Fertilisation organique :
      // Dépend de la quantité apportée
      // et de la nature du fertilisant (via tab 7)

      // - Fertilisation minérale :
      // Dépend de la quantité apportée
      // et de la composition N/P/K (via tab 11)

      // - Fertilisation ecume :
      // Dépend de la quantité apportée
      // et de la nature du fertilisant (via tab 7)

      // renvoi apport exprimé en Kg de P2O5 :

      if (TypeFertilisation = 100) or (TypeFertilisation = 200) then
        begin
          // remplacé par accès à la table
          // composition fonction de la nature
          if (TypeFertilisation = 100) then
            compositionP2O5 := 25;
        end;

      if (TypeFertilisation = 300) then
        begin
          // Remplacé par accès à la table
          // Relation fonction de la composition N/P/K

          // Balayage de l'objet composition pour récupére la teneur en N, P, K

    //
    // A retravailler quand Rémis aura donné la relation ...
    //


          for i := 0 to Composition.Count-1 do
          begin
            item := Tanalyse(composition.items[i]);
            with item do
              // si analyse en N :
              if (item.TypeAnalyse = 100 )  then
              begin
                // attention conversions d'unité à faire ...

                // quantité engrais apporté t / ha
                // composition  kg P2O5 / t
                // >> resultat = kg P2O5 / ha

                result := result + (QuantiteApportee) * (item.ValeurResultat * 333);
              end;
              // si analyse en P :
              if (item.TypeAnalyse = 200 )  then
              begin
                // attention conversions d'unité à faire ...
                result := result + (QuantiteApportee) * (item.ValeurResultat * 333);
              end;
              // si analyse en K :
              if (item.TypeAnalyse = 300 )  then
              begin
                // attention conversions d'unité à faire ...
                result := result + (QuantiteApportee) * (item.ValeurResultat * 333);
              end;
          end;
    end;

  end;
end;
{ TCultures }

procedure TCultures.add(aNature: integer; aValeurRendement: double;
  aUniteRendement: integer; aEnfouissementResidus: boolean; aDateRecolte,
  aDateImplantation: Tdatetime);
var
  c : TCulture;
begin
// Ajout d'une culture
  c := TCulture.Create;
  c.Nature := aNature;
  c.ValeurRendement := aValeurRendement;
  c.UniteRendement := aUniteRendement;
  c.EnfouissementResidus := aEnfouissementResidus;
  c.DateRecolte := aDateRecolte;
  c.DateImplantation := aDateImplantation;
  add(c);
end;

function TCultures.getEnfouissementResidus_fromAnnee(
  aAnnee: integer): boolean;
var
  c : TCulture;
  i : integer;
begin
  // Recherche si les residus de la culture n ont été enfouis
  // renvoie true ou false
  // comment faire si plusieurs cultures la même année ? 
  result := false;
  for i := 0 to Count-1 do
  begin
    c := Tculture(items[i]);
    with c do
       if ( Annee = aAnnee) then
         begin
           result := EnfouissementResidus;
         end
  end;
end;

{ TAnalyses }

procedure TAnalyses.add(aTypeAnalyse, aAnalyse: integer; aDate: Tdatetime;
  aValeurResultat: Double; aUniteResultat: integer);
var
  a : TAnalyse;
begin
// Ajout d'une analyse
  a := TAnalyse.Create;
  a.TypeAnalyse := aTypeAnalyse;
  a.Analyse := aAnalyse;
  a.Date := aDate;
  a.ValeurResultat := aValeurResultat;
  a.UniteResultat := aUniteResultat;
  add(a);
end;

{ TFertilisations }

procedure TFertilisations.add(aTypeFertilisation, aFertilisation: Integer;
  aDateApport: TDateTime; aUniteApport, aQuantiteApportee: Integer);
var
  f : TFertilisation;
begin
// ajout d'une fertilisation
  f := TFertilisation.Create;
  f.TypeFertilisation := aTypeFertilisation;
  f.Fertilisation := aFertilisation;
  f.DateApport := aDateApport;
  f.UniteApport := aUniteApport;
  f.QuantiteApportee := aQuantiteApportee;
  add(f);
end;

end.
