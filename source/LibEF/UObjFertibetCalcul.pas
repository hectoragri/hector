
unit UObjFertibetCalcul;

interface

uses
  HeCtn,HeCtnSession,
  classes,
  Collection,
  UObjFertibetAgroInput,
  UObjFertibet,
  UObjFertibetDB,
  CTNSYSTOOLS,
{$ifdef HectorLib}
  LibDictionnary,
{$endif}
  IdDictios,
  Dictios,
  UObjFertibetConstantes,
  CtnFtbPasseFert_ITB;

   (*
    <br/> Niveau 1 <br/>
    property DoseApportMineralPreconise : double read getDoseApportMineralPreconise;<br/>
    <br/> Niveau 2 <br/>
    property DoseApportP2O5 : double read getDoseApportP2O5;<br/>
    property FertilisationOrganiqueP2O5_AnneeN : double read getFertilisationOrganiqueP2O5_AnneeN;<br/>
    <br/> Niveau 3 <br/>
    property  Coef : Double read getCoefP2O5;<br/>
    property  Exportation_AnneeN : double read getExportationP2O5_AnneeN;<br/>
    <br/> Niveau 4 <br/>
    property  PasseFertilisation : integer read getPasseFertilisationP2O5;<br/>
    property  Exigence : integer read getExigenceP2O5;<br/>
    property  SS : integer read getSS;<br/>
    <br/> Niveau 5 <br/>
    property  PF : integer read getPF;<br/>
    property TypeSol : integer read getTypeSol;<br/>
    <br/>
    property  Trenforce : double read getTrenforce;<br/>
    property  Timpasse : double read getTimpasse;<br/>
    property  TeneurActuelleP2O5 : double read getTeneurActuelleP2O5;<br/>
    <br/> Niveau 6 <br/>
    property  BilanP2O5_Annees1et2 : double read getBilanP2O5_Annees1et2;<br/>
    <br/> Niveau 7 <br/>
    property  BilanP2O5_Annee1 : double read getBilanP2O5_Annee1;<br/>
    property  BilanP2O5_Annee2 : double read getBilanP2O5_Annee2;<br/>
    <br/> Niveau 8 <br/>
    property  FertilisationP2O5_Annee1 : double read getFertilisationP2O5_Annee1;<br/>
    property  ExportationP2O5_Annee1 : double read getExportationP2O5_Annee1;<br/>
    property  FertilisationP2O5_Annee2 : double read getFertilisationP2O5_Annee2;<br/>
    property  ExportationP2O5_Annee2 : double read getExportationP2O5_Annee2;<br/>
    <br/> Niveau 9 <br/>
    property  FertilisationP2O5_Minerale_Annee1 : double read getFertilisationP2O5_minerale_Annee1;<br/>
    property  FertilisationP2O5_Organique_Annee1 : double read getFertilisationP2O5_organique_Annee1;<br/>
    property  FertilisationP2O5_Ecumes_Annee1 : double read getFertilisationP2O5_ecumes_Annee1;<br/>
    property  FertilisationP2O5_Minerale_Annee2 : double read getFertilisationP2O5_minerale_Annee2;<br/>
    property  FertilisationP2O5_Organique_Annee2 : double read getFertilisationP2O5_organique_Annee2;<br/>
    property  FertilisationP2O5_Ecumes_Annee2 : double read getFertilisationP2O5_ecumes_Annee2;<br/>
    *)

    {*
type
  TPasseFert = class(TObject)
  private
    fVersion: integer;
    fQuery: TFIBDataset;
    procedure loadSeuil;
    procedure getSeuilName();
    function getNameForSeuilId(seuilId: integer): string;
    function isValueIncludedInInterval(seuilId: integer): boolean;
  public
  	property version: integer read fVersion write fVersion;
    function passeFertITB(bilan: double): integer;
  end;
  *}

type
	{Contient les fonctions}
  TObjFertibetCalcul = class(TobjFertibet)
  private

    FcultureN : integer;
    (*
    FanneeN_1 : integer;
    FanneeN_2 : integer;
    FAnneeN: integer;
    *)
    fVersion: integer;
    ErreurPendantCalculs : boolean;
    FSession: TCtnSession;
    FSeuilsPfITB: TMasterCtnFtbPasseFert_ITB;
    fCalculResults: TStringList;
    fCalculResultsComment: TStringList;
    function FertilisationOrganique_AnneeN (aTypeConseil : integer) : double;
    function Exportation_AnneeN (aTypeConseil : integer) : double;
    function classeSolFertibetVersion2(tTeneurSol : double; tImp, tRenf: double):integer; {classe sol (TIA, TIB... ,TIR) en fonction de Trenf/Timp}
    function classeSolFertibetVersion3(tTeneurSol : double; tImp, tRenf: double):integer;
    function Trenforce (aTypeConseil : integer) : double;
    function Timpasse (aTypeConseil : integer) : double;
    function TeneurActuelle (aTypeConseil : integer) : double;
    function Bilan_Annees1et2v3 (aTypeConseil : integer) : double;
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

    function getVersion: integer;
    procedure setVersion(tVersion: integer);

    // fonction avec année en paramètre
    function FertilisationMineraleFromYear( aTypeConseil : integer; aYear : integer) : double;
    function FertilisationOrganiqueFromYear( aTypeConseil : integer; aYear : integer) : double;
    function FertilisationEcumeFromYear( aTypeConseil : integer; aYear : integer) : double;

    //log
    procedure logCalculResult(tKey, tValue:string);
    procedure logPasseFertilisation(constTypeConseil, constPasseFertilisation:integer);
    procedure logBilanAnnee(constTypeConseil: integer; strAnnee: string; valeurBilan: double );
    procedure logExportAnnee(constTypeConseil: integer; strAnnee: string; valeurExport: double );
    procedure logFertilisationAnnee(constTypeConseil: integer; strAnnee: string; valeurFertilisation: double );
    function getLibelleTypeConseil(constTypeConseil:integer):string;
    procedure logDetailsCalcul(tYear, tTypeConseil, tIO: integer; tValue: double);
    function VerificationResidusExportable(tClt : TCulture; tTypeConseil: integer; tAnnee: integer): boolean;
  public
    constructor create;
    destructor destroy;
		function isLoadAndCheckParams(tAreParamsLoaded, tAreParamsValid: boolean):boolean;
    //  Commun
    {version de fertibet: 2 ou 3}
    property version: integer read getVersion write setVersion;
    property seuilsPfITB: TMasterCtnFtbPasseFert_ITB read FSeuilsPfITB write FSeuilsPfITB;
    procedure calculeBilanP2O5K2O;
    {verifie les parametres. Charge aussi quelques un dans ObjFertibetCalcul (dateConseil) }
    Function VerificationParametres : boolean;

    {calcul import, export et bilan}
    function exportationFromYear(aTypeConseil : integer; aYear : integer; tVersion:integer): TExportation;
    function fertilisationFromYear( aTypeConseil : integer; aYear : integer ): double;
  	function bilan_Annees1et2 (aTypeConseil : integer) : double;
    { determination du type de sol }
    function TypeSol : integer;
    {code passe de fertilisation (ITB) }
    function PF(aTypeFerti: integer): Integer;
    {passe fertilisation (COMIFER)}
    function PasseFertilisation (aTypeConseil : integer) : integer;
    {exigence de la culture}
    function Exigence (aTypeConseil : integer) : integer;
    {statut du sol}
    function SS (aTypeConseil : integer) : integer;
  	{calcul du coefficient}
    function Coef (aTypeConseil : integer) : Double;
	 { Calcul de la dose d'apport. Elle est exprimée en kg/ha, elle est fonction de l'exportation de la culture en cours et du coefficient }
    function DoseApport(aTypeConseil : integer) : double;
    function DoseApportMineralPreconise (aTypeConseil : integer) : double;
    function getXmlResults(): string;
    procedure ClearDatas;
  end;


implementation

uses
  DebugTools,
  JvJclUtils, sysutils, DateUtils, msxml, LibTools, CtnFibDB, HTMLTools;

{ TObjFertibetCalcul }
constructor TObjFertibetCalcul.create;
begin
  inherited create;
// Creation objet de stockage des conseils  2

(*
  FFertilisations := TFertilisations.Create;
  FCultures := TCulturesCalcul.Create;
  FAnalyses := TAnalyses.Create;
*)

// Definition Années N, N-1, N-2 :
(*
  FanneeN := GetCampagneConseil;
  FanneeN_1 := FanneeN-1;
  FanneeN_2 := FanneeN-2;
  *)
  ErreurPendantCalculs := false;
  FSession := TCtnSession.Create(nil);
  FSession.CurrentUser := false;
  seuilsPfITB := TMasterCtnFtbPasseFert_ITB.CreateWithDataset(nil, FSession);
  seuilsPfITB.CreateCtnLink := true;
  fCalculResults := TStringList.Create;
  fCalculResultsComment := TStringList.Create;
end;

destructor TObjFertibetCalcul.destroy;
begin
// Destruction de l'objet de stockage des conseils
(*
  FFertilisations.Free;
  FCultures.Free;
  FAnalyses.Free;
*)
	fCalculResultsComment.Free;
	fCalculResults.Free;
  seuilsPfITB.Free;
	FSession.free;
  inherited destroy;
end;

function TObjFertibetCalcul.exportationFromYear(aTypeconseil : integer; aYear: integer; tVersion:integer): TExportation;
var
  i : integer;
  aCulture : TCulture;
  expAnnee: TExportation;
begin
	expAnnee.expTotal := K_valeur_vide;
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;
  // balayage des cultures
  for i := 0 to FCultures.Count-1 do
  begin
    aCulture := TCulture(FCultures.Items[i]);
    with aCulture do
    // Si ayear = Année on cumule
    if (aCulture.AnneeCampagne = aYear) then
      begin
        expAnnee := aCulture.Exportation(aTypeconseil, tVersion);
        result := expAnnee;
        if ( expAnnee.expTotal = K_valeur_vide ) then
          begin
            fCalculResultsComment.Add(aCulture.CommentCulture+'<br/>');
            ErreurPendantCalculs := true;
            raise Exception.Create(self.classname + '.exportationFromYear: Erreur lors du calcul.');
            exit;
          end
      end;
  end;
end;

function TObjFertibetCalcul.FertilisationFromYear(aTypeconseil : integer; aYear: integer): double;
var
  aFertilisationMineraleFromYear : double;
  aFertilisationOrganiqueFromYear : double;
  aFertilisationEcumeFromYear : double;
begin
try
    // Une erreur est survenue pendant les calculs !
    if (ErreurPendantCalculs) then exit;
  
    // Calcul la somme des fertilisations minérales, organiques et ecumes
    aFertilisationMineraleFromYear := FertilisationMineraleFromYear(aTypeconseil, aYear);
    aFertilisationOrganiqueFromYear := FertilisationOrganiqueFromYear(aTypeconseil, aYear);
    aFertilisationEcumeFromYear := FertilisationEcumeFromYear(aTypeconseil, aYear);
  
    if ( aFertilisationMineraleFromYear < 0 ) then
      begin
        fCalculResultsComment.Add('<b>Problème lors de l''évaluation des fertilisations minérales de l''année : ' + inttostr(aYear) + '</b>');
        ErreurPendantCalculs := true;
        exit;
      end
    else if ( aFertilisationOrganiqueFromYear < 0 ) then
      begin
        fCalculResultsComment.Add('<b>Problème lors de l''évaluation des fertilisations organiques de l''année : ' + inttostr(aYear) + '</b>');
        ErreurPendantCalculs := true;
        exit;
      end
    else if ( aFertilisationEcumeFromYear < 0 ) then
      begin
        fCalculResultsComment.Add('<b>Problème lors de l''évaluation des autres fertilisations de l''année : ' + inttostr(aYear) + '</b>');
        ErreurPendantCalculs := true;
        exit;
      end;
    result :=  aFertilisationMineraleFromYear +  aFertilisationOrganiqueFromYear + aFertilisationEcumeFromYear;
  except on E: Exception do
  	begin
      ShowDebugInfo(self.ClassName+'.FertilisationFromYear: Warning: mauvais calcul ');
    	result := valeurVide;
    end;
	end;
end;

function TObjFertibetCalcul.FertilisationMineraleFromYear(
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
      if ( (item.AnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_minerale) )  then
        begin
          // Attention conversions d'unité à faire ...
          // Result := result + item.QuantiteApportee;
          result := result + item.Apport(aTypeconseil);
        end;
  end;
end;


function TObjFertibetCalcul.FertilisationOrganiqueFromYear(
  aTypeconseil : integer; aYear: integer): double;
var
  i : integer;
  item : TFertilisation;
  aValue : double;
begin
  result := 0;
  // balayage de la collection des cultures
  for i := 0 to Ffertilisations.Count-1 do
  begin
    item := Tfertilisation(self.FFertilisations.items[i]);
    with item do
      // si ayear = Année on cumule
      if ( (item.AnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_organique) )  then
        begin
          if (aTypeconseil = k_typeconseil_P2O5) then
            begin
              // Attention conversions d'unité à faire ...
              // Convertir vers des kg de P2O5 / ha
              aValue := DbGet_Composition_P2O5(item.NatureFertilisation, k_valeur_vide);
              if (k_valeur_vide <> aValue) then
                begin
                  // coeficient d'equivalence trouvé
                  result := result + (item.QuantiteApportee * aValue);
                  fCalculResultsComment.Add('Coeficient d''équivalence en P2O5 défini pour la fertilisation organique : '+ Dictionnaires.IdToLibelle (iddic[diDicAmendementORG], item.NatureFertilisation, AliasDatabaseName) +'<br/>');
                  fCalculResultsComment.Add('Valeur du Coef : '+ ValeurForm (1, aValue)+'<br/>' );
                end
              else
                begin
                  // coeficient d'equivalence non trouvé
                  fCalculResultsComment.Add('<b>Pas de coeficient d''équivalence en P2O5 défini pour la fertilisation organique : '+ inttostr(item.NatureFertilisation)+'</b><br/>' );
                end;
            end
          else
            begin
              // Attention conversions d'unité à faire ...
              // Convertir vers des kg de K2O / ha
              aValue := DbGet_Composition_K2O(item.NatureFertilisation, k_valeur_vide);
              if (k_valeur_vide <> aValue) then
                begin
                  // coeficient d'equivalence trouvé
                  result := result + (item.QuantiteApportee * aValue);
                  fCalculResultsComment.Add('Coeficient d''équivalence en K2O défini pour la fertilisation organique : '+ Dictionnaires.IdToLibelle (iddic[diDicAmendementORG], item.NatureFertilisation, AliasDatabaseName) +'<br/>');
                  fCalculResultsComment.Add('Valeur du Coef : '+ ValeurForm (1, aValue)+'<br/>' );
                end
              else
                begin
                  // coeficient d'equivalence non trouvé
                  fCalculResultsComment.Add('<b>Pas de coeficient d''équivalence en K2O défini pour la fertilisation organique : '+ inttostr(item.NatureFertilisation)+'</b><br/>' );
                end;
              //aValue := DbGet_Composition_P2O5();
            end;
            // Rechercher dans la table le coef d'équivalence ...
        end;
  end;
end;

function TObjFertibetCalcul.FertilisationEcumeFromYear(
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
      if ( (item.AnneeCampagne = aYear) and (item.TypeFertilisation = k_typefertilisation_ecume) )  then
        begin
          if (aTypeconseil = k_typeconseil_P2O5) then
          begin
            // attention conversions d'unité à faire ...
            result := result + item.QuantiteApportee * item.apport(aTypeconseil);
          end
        else
          begin
            // attention conversions d'unité à faire ...
            result := result + item.QuantiteApportee * item.apport(aTypeconseil);
          end
        end;
  end;
end;

function TObjFertibetCalcul.VerificationParametres: boolean;
const
  k_idculture_betterave = 1300029;
var
 i,j : integer;
 aCulture : Tculture;
 aAnalyse : Tanalyse;
 aFertilisation : Tfertilisation;
 aComposition : Tcomposition;

 curseurDateImplantation : TDateTime;
 curseurDateRecolte : TDateTime;
 ordreOk : boolean;
 cultureIndex : integer;
 CompteCultures : integer;
 ListeCulture : Tcultures;
 ListeAnalyses : Tanalyses;
 Interculture : integer;
 IndexCulture_N : integer;
 IndexCulture_N_1 : integer;
 IndexCulture_N_2 : integer;
 JourAnalyseSol : integer;
 JourAnalyseSolP2O5 : integer;
 JourAnalyseSolK2O : integer;
 TeneurP2O5 : real;
 TeneurK2O : real;
 MethodeAnalyseP2O5 : integer;
begin
   // Initialisation :
   result := true;
   // ne pas vider fcomment ici : il contient les résultats du chargement ...
   fcomment.Add('<' + sResultattestparametres + '>');
   fcomment.Add('Début vérification des paramètres'+'<br/>');
   try
  	// 1. Date de conseil
    if (FDateConseil = 0) then
      begin
        fComment.Add('<b>Vous n''avez pas défini la date prévue pour votre apport de P2O5 - K2O'+'</b><br/>');
        result := false;
        exit;
      end
     else
       begin
         FanneeN :=  GetCampagneConseil;
         fcomment.Add('Année de la campagne en cours : ' + inttostr(FanneeN)+'<br/>' );
       end;

  // 2. Dates de campages
    FanneeN_1 := FanneeN-1;
    FanneeN_2 := FanneeN_1-1;
    fComment.Add('Campagnes à décrire pour les calculs :' + inttostr(FanneeN) + '-' + inttostr(FanneeN_2)+'<br/>');

  // -1. Type de sol :
  // >> chargement
   if (FTypeSol = 0) then
     FTypeSol := TypeSol;

   if (FTypeSol = 0) then
     begin
       fComment.Add('<b>Type de sol non défini'+'</b><br/>');
       result := false;
       exit;
     end;

  // 0. Localisation géographique :
  // non pris en compte pour l'instant ...


  // 0. Analyse récente :
  // On fait l'hypothèse qu'une seule analyse est définie par nature élément P2O5 / K2O
  JourAnalyseSol := K_valeur_vide;
  TeneurP2O5 := K_valeur_vide;
  TeneurK2O := K_valeur_vide;
  for i := 0 to FAnalyses.Count-1 do
  begin
    aAnalyse := TAnalyse(FAnalyses.Items[i]);
    with aAnalyse do
      begin
        // Pour les analyses en p2o5
        if (aAnalyse.TypeMethode = k_TypeMethode_p2o5)
          then
            begin
              if ( (JourAnalyseSol = K_valeur_vide) OR ( (JourAnalyseSol <> K_valeur_vide) AND (trunc(Self.FDateConseil - aAnalyse.DateAnalyse) < JourAnalyseSol) ) ) then
                begin
                  JourAnalyseSolP2O5 := trunc(Self.FDateConseil - aAnalyse.DateAnalyse);
                  if (Tcomposition(Tcompositions(aAnalyse.Compositions).items[0]) <> nil) then
                    begin
                      TeneurP2O5 := Tcomposition(Tcompositions(aAnalyse.Compositions).items[0]).ValeurResultat;
                      MethodeAnalyseP2O5 := aAnalyse.MethodeAnalyse;
                      fComment.Add('Teneur en P2O5 :'+ floattostr(TeneurP2O5)+'<br/>');
                    end
                end
            end
        else if (aAnalyse.TypeMethode = k_TypeMethode_k2o)
          then
            begin
              if ( (JourAnalyseSol = K_valeur_vide) OR ( (JourAnalyseSol <> K_valeur_vide) AND (trunc(Self.FDateConseil - aAnalyse.DateAnalyse) < JourAnalyseSol) ) ) then
                begin
                  JourAnalyseSolk2O := trunc(Self.FDateConseil - aAnalyse.DateAnalyse);
                  if (Tcomposition(Tcompositions(aAnalyse.Compositions).items[0]) <> nil) then
                    begin
                      TeneurK2O := Tcomposition(Tcompositions(aAnalyse.Compositions).items[0]).ValeurResultat;
                      fComment.Add('Teneur en K2O :'+ floattostr(TeneurK2O)+'<br/>');
                    end
                end
            end
      end
  end;

  // on retient la date la plus anciène
  if (JourAnalyseSolP2O5 <> JourAnalyseSolk2O) then
    begin
      if (JourAnalyseSolP2O5 > JourAnalyseSolk2O) then
        JourAnalyseSol := JourAnalyseSolp2O5
      else
        JourAnalyseSol := JourAnalyseSolk2O
    end
  else
    JourAnalyseSol := JourAnalyseSolk2O;

  //  L'analyse doit dater de moins de 5 ans
  If ( JourAnalyseSol = K_valeur_vide )then
    begin
      fComment.Add('<b>Pas d''analyse récente définie ...'+'</b><br/>');
      result := false;
    end
  else
    begin
      if (JourAnalyseSol < 0) then
        begin
          fComment.Add('<b>Date analyse récente postérieure au conseil.'+'</b><br/>');
          result := false;
          exit;
        end
      else if (JourAnalyseSol > K_NbjoursAnalyseSol) then
        begin
          fComment.Add('<b>Fertibet à besion d''une analyse récente (moins de 5 ans).'+'</b><br/>');
          result := false;
          exit;
        end
      else
        begin
          // Teneurs définies pour P205 / K20
          // Arret si aucune valeurs définies
          If ( ( TeneurP2O5 = K_valeur_vide ) and ( TeneurK2O = K_valeur_vide ) )then
            begin
              // Aucune teneur définie ...
              fComment.Add('<b>Aucun résultat d''analyse défini.'+'</b><br/>');
              result := false;
              exit;
            end
          else If ( TeneurP2O5 = K_valeur_vide ) then
            begin
              // Aucune teneur définie pour p2o5
              fComment.Add('<b>Aucun résultat d''analyse défini pour P2O5.'+'</b><br/>');
            end
          else If ( Teneurk2O = K_valeur_vide ) then
            begin
              // Aucune teneur définie pour p2o5
              fComment.Add('<b>Aucun résultat d''analyse défini pour K2O.'+'</b><br/>');
            end;
        end
    end;

    // affectation à l'objet fertibet
    FTeneurActuelleP2O5 := TeneurP2O5;
    FTeneurActuelleK2O  := Teneurk2O;
    FAnalyseRecenteMethodeAnalyse := MethodeAnalyseP2O5;

  // tri des cultures par date d'implantation ...
  // Vérification Continuité de l'enchaînement des cultures :
  // Il ne doit pas y avoir d'année sans culture
  // bloquant
  // CultureBilanDonnees;

  // 1. Compte les cultures définies
  // il faut au moins 3 cultures
  CompteCultures := 0;
  for i := 0 to FCultures.Count-1 do
  begin
    aCulture := TCulture(FCultures.Items[i]);
    with aCulture do
        if (Nature <> 0)
          then
            begin
              CompteCultures := CompteCultures +1;
              // Controle de la durée de culture
              // sauf pour la luzerne et la prairie naturelle
              // doit être inf à 365 jours

              if ( (aCulture.DateRecolte - aCulture.DateImplantation > 365) and (aCulture.Nature <> 1300033) and (aCulture.Nature <> 1300038) ) then
                begin
                  fComment.Add('Attention : ' + aCulture.getCultureDescription +' à une durée de mise en culture de plus d''an ...<br/>') ;
                  fComment.Add('<b>Véfifiez les dates de semis et de récolte pour cette culture !</b><br/>');
                  result := false;
                end;
            end;
  end;
  fComment.Add('Nombre de cultures définies : ' + inttostr(CompteCultures) +'<br/>');
  if (CompteCultures < 3) then
    begin
      fComment.Add('<b>Pas assez de culture(s) définies pour permettre un conseil'+'</b><br/>');
      result := false;
      exit;
    end;

  // 3. Recherche de la culture présente au conseil

  // date d'implantation inférieure
  // la plus proche de l'apport

  // 3.1 Recherche culture la plus proche dans le futur :
  IndexCulture_N := Fcultures.getIndexCulture_JusteApresDate(FDateConseil,0);
  if (IndexCulture_N = 999) then
      // 3.2 get culture annee N : culture présente au moment de Dateapport (DA) ???
      // culture pour la quelle date comprise entre date implantation et date récolte
      IndexCulture_N := Fcultures.getIndexCulture_fromDate(FDateConseil);

  if (IndexCulture_N <> 999) then
    begin
      aCulture := TCulture(FCultures.Items[IndexCulture_N]);
      fComment.Add('Cultures utiles pour les calculs  : ' + '<br/>') ;
      fComment.Add('Culture à fertiliser (année N) : ' + aCulture.getCultureDescription +'<br/>') ;
      FcultureN := aCulture.Nature;
    	if not VerificationResidusExportable(aCulture, k_typeconseil_P2O5, FAnneeN) then result := false;
    	if not VerificationResidusExportable(aCulture, k_typeconseil_K2O, FAnneeN) then result := false;
      curseurDateImplantation := aCulture.DateImplantation;
      // mis de coté pour les calculs :
      FCultureAnneeN := aCulture.Nature;
    end
  else
    begin
    	//la culture se trouve avant la date de conseil
      result := false;
      fComment.Add('<b>Aucune culture à fertiliser après la date d''apport prévue</b><br/>');
      exit;
    end;

  // >> Recherche culture N-1
  // sur la date de récolte précédent date implantation :
  // culture dont la date de récolte est la plus proche de la culture précédente !
  Interculture := 300;
  for i := 0 to FCultures.Count-1 do
  begin
    aCulture := TCulture(FCultures.Items[i]);
    with aCulture do
      begin
        // Comment.Add('delta : ' +inttostr(trunc(curseurDateImplantation - item.DateRecolte))+ '<br>');
        if ( (I <> IndexCulture_N) and (curseurDateImplantation > aCulture.DateRecolte) and (curseurDateImplantation - aCulture.DateRecolte < Interculture) )
          then
            begin
              cultureIndex := I;
              Interculture := trunc(curseurDateImplantation - aCulture.DateRecolte);
            end
      end
  end;

  if (Interculture = 300) then
    begin
      fComment.Add('<b>Culture année N-1 non définie (' + inttostr(FanneeN_1) + ')' +'</b><br/>');
      result := false;
    end
  else
    begin
      fComment.Add('Interculture (en jours) : ' + inttostr(Interculture) +'<br/>');
      IndexCulture_N_1 := cultureIndex;
      aCulture := TCulture(FCultures.Items[IndexCulture_N_1]);
      fComment.Add('Culture année N-1 : ' + aCulture.getCultureDescription +'<br/>');
      if not VerificationResidusExportable(aCulture, k_typeconseil_P2O5, FAnneeN_1) then result := false;
    	if not VerificationResidusExportable(aCulture, k_typeconseil_K2O, FAnneeN_1) then result := false;
      curseurDateImplantation := aCulture.DateImplantation;
    end;

  // >> Recherche culture N-2
  // >> Recherche sur la date de récolte précédent date implantation :
  // culture dont la date de récolte est la plus proche de la culture précédente !
  Interculture := 300;
  for i := 0 to FCultures.Count-1 do
  begin
    aCulture := TCulture(FCultures.Items[i]);
    with aCulture do
      begin
        // Comment.Add('delta : ' +inttostr(trunc(curseurDateImplantation - item.DateRecolte))+ '<br>');
        if ( (I <> IndexCulture_N) and (I <> IndexCulture_N_1) and (curseurDateImplantation > aCulture.DateRecolte) and (curseurDateImplantation - aCulture.DateRecolte < Interculture) )
          then
            begin
              cultureIndex := I;
              Interculture := trunc(curseurDateImplantation - aCulture.DateRecolte);
            end
      end
  end;

  if (Interculture = 300) then
    begin
      fComment.Add('<b>Culture de l''année N-2 non définie (' + inttostr(FanneeN_2) + ')' +'</b><br/>');
      result := false;
    end
  else
    begin
      fComment.Add('Interculture (en jours) : ' + inttostr(Interculture) +'<br/>') ;
      IndexCulture_N_2 := cultureIndex;
      aCulture := TCulture(FCultures.Items[IndexCulture_N_2]);
    	if not VerificationResidusExportable(aCulture, k_typeconseil_P2O5, FAnneeN_2) then result := false;
    	if not VerificationResidusExportable(aCulture, k_typeconseil_K2O, FAnneeN_2) then result := false;
      fComment.Add('Culture année N-2 : ' + aCulture.getCultureDescription +'<br/>') ;
    end;

// 5. Présence de la betterave dans ces cultures
// sur ces 3 campagnes :
      if ( TCulture(FCultures.Items[IndexCulture_N]).nature = k_idculture_betterave) then
        fComment.Add('Betterave dans la rotation : cette année' +'<br/>')
      else if ( TCulture(FCultures.Items[IndexCulture_N_1]).nature = k_idculture_betterave) then
        fComment.Add('Betterave dans la rotation : l''année dernière' +'<br/>')
      else if ( TCulture(FCultures.Items[IndexCulture_N_2]).nature = k_idculture_betterave) then
        fComment.Add('Betterave dans la rotation : l''année anté-précédente' +'<br/>')
        else
          begin
            result := false;
            fComment.Add('<b>Pas de betterave dans la rotation'+'</b><br/>');
          end;
          
// 6. Bilan sur les fertilisations Organiques et Minérales :
// 6.1 Bilan sur les fertilisations Organiques :
// 6.2 Bilan sur les fertilisations Minérales :
  for i := 0 to FFertilisations.Count-1 do
  begin
    aFertilisation := TFertilisation(FFertilisations.Items[i]);
    with aFertilisation do
      begin
          fComment.Add('Fertilisation ' + inttostr(I+1) + ' - ' + aFertilisation.getFertilisationDescription +'<br/>');
          // Détail de la composition :
          for j := 0 to aFertilisation.compositions.Count-1 do
          begin
            aComposition := TComposition(aFertilisation.compositions.Items[j]);
            fComment.Add('Elément ' + inttostr(j+1) + ' - '+ aComposition.getCompositionDescription +'<br/>');
          end;

          // fertilisation minérale l'année N ?
          // mettre un message d'avertissement comme quoi elle ne sera pas prise en compte !

          if ( (aFertilisation.TypeFertilisation = k_typefertilisation_minerale) and (aFertilisation.AnneeCampagne = FanneeN) ) then
          begin
            fComment.Add('<b>La fertilisation ' + inttostr(I+1) + ' ne sera pas prise en compte dans les calculs (fertilisation minérale de l''année N) ' + '</b><br/>');
          end;

      end
  end;



  // Composition définie :
  // Somme des constituants > à 100 ?
  // Conseil méthodes de calcule employées .sans tenir compte des caco3 ...

    // 1 betterave dans la rotation  (N-2, N-1, N) :
       // bloquant


    // Deux campagnes avec culture avant la culture à fertiliser
       // trous dans une campagne ???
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
  finally
  	areParamsCorrect := result;
    if result = true then
	  	logCalculResult('areParamsCorrect', 'true')
    else
			logCalculResult('areParamsCorrect', 'false');
    fcomment.Add('Fin vérification des paramètres' +'<br/>');
    fcomment.Add('</' + sResultattestparametres + '>');
  end;
end;

function TObjFertibetCalcul.VerificationResidusExportable(tClt : TCulture; tTypeConseil: integer; tAnnee: integer): boolean;
var
	tRes: double;
  tStrRes: string;
begin
  //La valeur du devenir des résidus est-elle définie:
  result := true;
  tRes := DbGet_Fertibet_Exportation_For_Type(tTypeConseil, tClt.nature, tClt.EnfouissementResidus, K_VERSION3, K_VALEUR_VIDE);
  if tClt.EnfouissementResidus = true then
    tStrRes := 'incorporés'
  else
  	tStrRes := 'exportés';

  if tRes = K_VALEUR_VIDE then
  begin
    fComment.Add('<b>Aucune valeur définie pour les résidus '+tStrRes+' de la culture ' + inttostr(tAnnee) + '</b><br/>');
    result := false;
  end;
end;

function TObjFertibetCalcul.DoseApportMineralPreconise (aTypeconseil : integer) : double;
var
  tValue: TStringList;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;
  //  la dose d'apport mineral preconisé
  // elle est exprimée en kg de P205 / ha
  // est égale à la différence entre la dose d' apport
  // et les fournitures organiques de l'année
  result := DoseApport(aTypeConseil) - FertilisationOrganique_AnneeN(aTypeConseil);
  if result < 0 then
  	result := 0;
  if aTypeConseil = k_typeconseil_P2O5 then
		logCalculResult(sDoseApportMineralPreconiseP2O5, intToStr(round(result)))
  else
		logCalculResult(sDoseApportMineralPreconiseK2O, intToStr(round(result)));
end;

function TObjFertibetCalcul.FertilisationOrganique_AnneeN (aTypeconseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Fertilisation organique année n :
  // elle est exprimée en kg de P205 / ha
  result := FertilisationOrganiqueFromYear(aTypeconseil, FanneeN);
  // edition du commentaire :
  fCalculResultsComment.Add('Fertilisation organique de l''année N : ' + ValeurForm (1, result) +'<br/>');
end;

function TObjFertibetCalcul.DoseApport(aTypeConseil : integer): double;
var
	expAnneeN_1: TExportation; 	
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  if (aTypeConseil = k_typeconseil_P2O5) then
    begin
      fDoseApportP2O5 := Exportation_AnneeN(aTypeConseil) * Coef(aTypeConseil);
      if cultures.getEnfouissementResidus_fromAnnee(FanneeN_1) = false and (TeneurActuelle(k_typeconseil_P2O5) >= Timpasse(k_typeconseil_P2O5)) then //residus exportés
        begin
          expAnneeN_1 := ExportationFromYear(aTypeConseil, FanneeN_1, self.version);
          fDoseApportP2O5 := fDoseApportP2O5+ expAnneeN_1.expResidus;
        end;

      result := fDoseApportP2O5;
      logCalculResult(sDoseApportP2O5, floatToStr(result));
      // Une erreur est survenue pendant les calculs !
      if (ErreurPendantCalculs) then exit;

      // edition du commentaire :
      fCalculResultsComment.Add('Besoin de la culture en P2O5 (kg/ha) : ' + ValeurForm (1, result) +'<br/>');
    end
  else
    begin
      fDoseApportK2O := Exportation_AnneeN(aTypeConseil) * Coef(aTypeConseil);
      if cultures.getEnfouissementResidus_fromAnnee(FanneeN_1) = false and (TeneurActuelle(k_typeconseil_K2O) >= Timpasse(k_typeconseil_K2O))then
        begin
          expAnneeN_1 := ExportationFromYear(aTypeConseil, FanneeN_1, self.version);
          fDoseApportK2O := fDoseApportK2O+ expAnneeN_1.expResidus;
        end;
      result := fDoseApportK2O;
      logCalculResult(sDoseApportK2O, floatToStr(result));
      // Une erreur est survenue pendant les calculs !
      if (ErreurPendantCalculs) then exit;

      // edition du commentaire :
      fCalculResultsComment.Add('Besoin de la culture en K2O (kg/ha) : ' + ValeurForm (1, result) +'<br/>');
    end;
end;

procedure TObjFertibetCalcul.ClearDatas;
begin
  inherited;
  self.ErreurPendantCalculs := false;
  fCalculResults.Clear;
  fCalculResultsComment.Clear;
end;

function TObjFertibetCalcul.Coef (aTypeConseil : integer) : Double;
var
  aPasseFertilisation : integer;
  aExigence : integer;
  aSS : integer;
  aDevenirResidus : integer;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //  tableau 6
  //  ---------
  // - dépend du Passé de fertilisation
  // - des exigences de la culture
  // - du SS
  // (- Devenir Précédents n-1) seulement pour K2O
  aPasseFertilisation := PasseFertilisation(aTypeConseil);
  aExigence := Exigence(aTypeConseil);
  aSS := SS(aTypeConseil);
  if ( aTypeConseil = k_typeconseil_P2O5 ) then
    begin
      fCoefP2O5 := DbGet_Coef_P2O5(aPasseFertilisation, aExigence, aSS, version, K_valeur_vide);
      if ( fCoefP2O5 = K_valeur_vide ) then
        begin
          // Relation non défine :
          fCalculResultsComment.Add('<b>Relation Coef_P2O5 non défine pour les paramètres d''entrée : PasseFertilisation='+inttostr(aPasseFertilisation)+ ', Exigence=' + inttostr(aExigence) +  ' SS=' +inttostr(aSS) + '</b><br/>');
        end
      else
        begin
          // Valeur trouvée :
          fCalculResultsComment.Add('Coefficient en P2O5 : ' +ValeurForm (1, fCoefP2O5) +'<br/>');
          result := fCoefP2O5;
          logCalculResult(sCoefP2O5, floatToStr(result));
        	logCalculResult(sPFP2O5, Dictionnaires.IDToLibelle( iddic[diDicPf], aPasseFertilisation, ''));
          logCalculResult(sExigenceP2O5, Dictionnaires.IDToLibelle( iddic[diDicExigenceCt], aExigence, ''));
          logCalculResult(sSSP2O5, Dictionnaires.IDToLibelle(idDic[diDicClasseTeneurSol], aSS, ''));
        end;
    end
  else
    begin
      // K2O
      if (TCultures(FCultures) <> nil) then
        begin
          if (TCultures(FCultures).getEnfouissementResidus_fromAnnee(FanneeN_1)) then
            // Enfouissement des résidus
            aDevenirResidus := K_DevRes_Incorpore
          else
            // Exportation des résidus
            aDevenirResidus := K_DevRes_Exporte;
        end;

      fCoefK2O := DbGet_Coef_K2O(aPasseFertilisation, aExigence, aSS, aDevenirResidus, version, K_valeur_vide);
      if ( fCoefK2O = K_valeur_vide ) then
        begin
          // Relation non défine :
          fCalculResultsComment.Add('<b>Relation Coef_K2O non défine pour les paramètres d''entrée : PasseFertilisation='+inttostr(aPasseFertilisation)+ ', Exigence=' + inttostr(aExigence) +  ' SS=' +inttostr(aSS)  + ' DR=' +inttostr(aDevenirResidus)+'</b><br/>');
        end
      else
        begin
          // Valeur trouvée :
          fCalculResultsComment.Add('Coefficient en K2O : ' +ValeurForm (1, fCoefK2O) +'<br/>');
          result := fCoefK2O;
          logCalculResult(sCoefK2O, floatToStr(result));
        	logCalculResult(sPFK2O, Dictionnaires.IDToLibelle( iddic[diDicPf], aPasseFertilisation, ''));
          logCalculResult(sExigenceK2O, Dictionnaires.IDToLibelle( iddic[diDicExigenceCt], aExigence, ''));
          logCalculResult(sSSK2O, Dictionnaires.IDToLibelle(idDic[diDicClasseTeneurSol], aSS, ''));
        end;

      {
      // K2O
      // Devenir du précedent n-1
      if (PasseFertilisation(aTypeConseil) = 100) and (Exigence(aTypeConseil) = 100) and (SS(aTypeConseil) = 100) then
        begin
          result := 0.6;
          fCoefK2O := result;
          // edition du commentaire :
          fcomment.Add('Coef K2O : ' +ValeurForm (1, fCoefP2O5) +'<br/>');
        end
      }
    end;
end;

function TObjFertibetCalcul.PasseFertilisation (aTypeConseil : integer) : integer;
var
  aPF : integer;
  aTypeSol : integer;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Calcul du passe de fertilisation :
  aPF := PF(aTypeConseil);	//pF ITB
  aTypeSol := TypeSol;
  // aRegion = 0 non employé pour l'instant

  Result := trunc( DbGet_PasseFertilisation(0, aTypeSol, aPF, aTypeConseil, self.version, K_valeur_vide) );	//result = pf Comifer
	logPasseFertilisation(aTypeConseil, Result);
end;

function TObjFertibetCalcul.getLibelleTypeConseil(constTypeConseil:integer):string;
begin
  if (constTypeConseil = k_typeconseil_P2O5) then
      result := 'P2O5'
  else
      result := 'K2O';
end;

function TObjFertibetCalcul.getVersion: integer;
begin
    if fVersion = 0 then
      fVersion := K_VERSION2; //chercher la version dans la base de registre
    result := fVersion;
end;

function TObjFertibetCalcul.getXmlResults: string;
var
  strResults, strResultsComment : string;
  i: Integer;
  tValue, tTag: string;
begin
	strResults := '';
  for i:= 0 to fCalculResults.Count - 1 do
  begin
  	tValue := TextToHTML(TStringList(fCalculResults.Objects[i]).text);
    tTag := fCalculResults.Strings[i];
    strResults := strResults + TagStr(tTag, tValue);
  end;

  strResultsComment := '';
  for i:= 0 to fCalculResultsComment.Count - 1 do
  begin
    strResultsComment := strResultsComment + fCalculResultsComment[i];
  end;

  result := tagStr(sDetailscalculs, strResults) + tagStr('resultsComment', strResultsComment);
end;

procedure TObjFertibetCalcul.logBilanAnnee(constTypeConseil: integer; strAnnee: string; valeurBilan: double);
var
	strTypeConseil:string;
begin
	strTypeConseil := getLibelleTypeConseil(constTypeConseil);
  if (valeurBilan > 0) then
    fCalculResultsComment.Add('Bilan '+strAnnee+' en '+strTypeConseil+' (kg/ha) : +' + ValeurForm (1,valeurBilan) +'<br/>')
  else
    fCalculResultsComment.Add('Bilan '+strAnnee+' en '+strTypeConseil+' (kg/ha) : ' + ValeurForm (1,valeurBilan) +'<br/>');
end;

procedure TObjFertibetCalcul.logCalculResult(tKey, tValue: string);
var
	tPaire: TStringList;
begin
  tPaire := TStringList.Create;
  tPaire.Add(tValue);
  fCalculResults.AddObject(tKey, tPaire);
end;

procedure TObjFertibetCalcul.logDetailsCalcul(tYear, tTypeConseil, tIO: integer; tValue: double);
var
	tNode: IXMLDOMNode;
begin
(*
  xmlDetails.async :=false;
  xmlDetails.documentElement := xmlDetails.createElement('root');  //création de l'élément racine
  tNode := xmlDetails.createNode('element','node',''); //méthode globale, le premier argument peut être
  xmlDetails.documentElement.appendChild(tNode);
*)
end;

procedure TObjFertibetCalcul.logExportAnnee(constTypeConseil: integer; strAnnee: string; valeurExport: double);
var
	strTypeConseil:string;
begin
	strTypeConseil := getLibelleTypeConseil(constTypeConseil);
  if (valeurExport > 0) then
  	fCalculResultsComment.Add('Export de l''''année '+strAnnee+' en '+strTypeConseil+' (kg/ha) : ' + ValeurForm (1,valeurExport) +'<br/>')
  else
  	fCalculResultsComment.Add('Export de l''''année '+strAnnee+' en '+strTypeConseil+' (kg/ha) : ' + ValeurForm (1,valeurExport) +'<br/>');
end;

procedure TObjFertibetCalcul.logFertilisationAnnee(constTypeConseil: integer; strAnnee: string; valeurFertilisation: double);
var
	strTypeConseil:string;
begin
	strTypeConseil := getLibelleTypeConseil(constTypeConseil);
  if (valeurFertilisation > 0) then
		fCalculResultsComment.Add('Fertilisation de l''''année '+strAnnee+' en '+strTypeConseil+' (kg/ha) : ' + ValeurForm (1,valeurFertilisation) +'<br/>')
  else
		fCalculResultsComment.Add('Fertilisation de l''''année '+strAnnee+' en '+strTypeConseil+' (kg/ha) : ' + ValeurForm (1,valeurFertilisation) +'<br/>');
end;

procedure TObjFertibetCalcul.logPasseFertilisation(constTypeConseil, constPasseFertilisation:integer);
var
  strTypeConseil: string;
begin
  if constTypeConseil <> 0 then
  begin
    strTypeConseil := getLibelleTypeConseil(constTypeConseil);

    if ( constPasseFertilisation = trunc(K_valeur_vide) ) then
      begin
        fCalculResultsComment.Add('<b>Pb dans la relation du PasseFertilisation en fonction des paramètres : TypeSol='
	        +inttostr(TypeSol)+ ' PF=' +inttostr(constPasseFertilisation) +' pour '+strTypeConseil+'</b><br/>');
      end
    else
      begin
        if (constPasseFertilisation = K_Passefert_fav) then
         fCalculResultsComment.Add('Passé de fertilisation en '+strTypeConseil+' : Favorable'+'<br/>')
        else if (constPasseFertilisation = K_Passefert_moy) then
         fCalculResultsComment.Add('Passé de fertilisation en '+strTypeConseil+' : Moyen'+'<br/>')
        else if (constPasseFertilisation = K_Passefert_def) then
         fCalculResultsComment.Add('Passé de fertilisation en '+strTypeConseil+' : Défavorable'+'<br/>');
        fPasseFertilisationK2O := constPasseFertilisation;
      end;
  end;
end;

{ calcule le bilan exportation/fertilisation, puis determine le passé de fertilisation en fonction du bilan et des seuils COMIFER }
function TObjFertibetCalcul.PF (aTypeFerti : integer) : Integer;
var
  aBilan_Annees1et2 : double;
  aMasterPasseFert: TMasterCtnFtbPasseFert_ITB;
  aDetailPasseFert: TCtnFtbPasseFert_ITB;
begin
  if (ErreurPendantCalculs) then exit;
  	aBilan_Annees1et2 := Bilan_Annees1et2(aTypeFerti);
    seuilsPfITB.NumVersion := self.version;
    seuilsPfITB.TypeFerti := aTypeFerti;
    seuilsPfITB.Load;
    if seuilsPfITB.LoadResult = false then
    	begin
	    	ShowDebugError('Erreur lors du chargement des seuilsPbITB:sql= '+ TCtnFIBDATASET(seuilsPfITB.ctnDetail.Model.dataset).selectSQL.text );
        ShowDebugError('Erreur lors du chargement des seuilsPbITB:params[0]= '+string(TCtnFIBDATASET(seuilsPfITB.ctnDetail.Model.dataset).params[0]));
        ShowDebugError('Erreur lors du chargement des seuilsPbITB:params[1]= '+string(TCtnFIBDATASET(seuilsPfITB.ctnDetail.Model.dataset).params[1]));
        result := 0;
      end
    else
    	begin
	    result := seuilsPfITB.getPfItb(aBilan_Annees1et2);
      end
  {*
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      // Calcul P2O5
      // Resultat
      if ( aBilan_Annees1et2 < k_seuilB1_P2O5 )  then
          result := K_PF5
        else if ( (k_seuilB1_P2O5 <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB2_P2O5 ) ) then
          result := K_PF4
        else if ( (k_seuilB2_P2O5 <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB3_P2O5) ) then
          result := K_PF3
        else if ( (k_seuilB3_P2O5 <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB4_P2O5) ) then
          result := K_PF2
        else if (k_seuilB4_P2O5 <= aBilan_Annees1et2) then
          result := K_PF1;

        // edition du commentaire :
        if ( result = K_PF1 )  then
          fcomment.Add('PF P2O5 : B2ans supérieur ou égal à B4 (PF1)' +'<br/>')
        else if ( result = K_PF2 )  then
          fcomment.Add('PF P2O5 : B2ans compris entre B4 et B3 (PF2) - B3 inclus - B4 exclus' +'<br/>')
        else if ( result = K_PF3 )  then
          fcomment.Add('PF P2O5 : B2ans compris entre B3 et B2 (PF3) - B2 inclus - B3 exclus' +'<br/>')
        else if ( result = K_PF4 )  then
          fcomment.Add('PF P2O5 : B2ans compris entre B2 et B1 (PF4) - B1 inclus - B2 exclus' +'<br/>')
        else if ( result = K_PF5 )  then
          fcomment.Add('PF P2O5 : B2ans strictement inférieur à B1 (PF5)' +'<br/>');
    end
  else
    begin
      // Calcul K2O
      // Resultat
      if ( aBilan_Annees1et2 < k_seuilB1_K2O   )  then
          result := K_PF5
        else if ( (k_seuilB1_K2O <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB2_K2O ) ) then
          result := K_PF4
        else if ( (k_seuilB2_K2O <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB3_K2O) ) then
          result := K_PF3
        else if ( (k_seuilB3_K2O <= aBilan_Annees1et2) and (aBilan_Annees1et2 < k_seuilB4_K2O) ) then
          result := K_PF2
        else if (k_seuilB4_K2O <= aBilan_Annees1et2) then
          result := K_PF1;

        // edition du commentaire :
        if ( result = K_PF1 )  then
          fcomment.Add('PF K2O : B2ans supérieur ou égal à B4 (PF1)' +'<br/>')
        else if ( result = K_PF2 )  then
          fcomment.Add('PF K2O : B2ans compris entre B4 et B3 (PF2) - B3 inclus - B4 exclus' +'<br/>')
        else if ( result = K_PF3 )  then
          fcomment.Add('PF K2O : B2ans compris entre B3 et B2 (PF3) - B2 inclus - B3 exclus' +'<br/>')
        else if ( result = K_PF4 )  then
          fcomment.Add('PF K2O : B2ans compris entre B2 et B1 (PF4) - B1 inclus - B2 exclus' +'<br/>')
        else if ( result = K_PF5 )  then
          fcomment.Add('PF K2O : B2ans strictement inférieur à B1 (PF5)' +'<br/>');
    end;
    *}
end;

procedure TObjFertibetCalcul.setVersion(tVersion: integer);
begin
	if (tVersion = K_VERSION2) or (tVersion = K_VERSION3) then
	  fVersion := tVersion;
end;

function TObjFertibetCalcul.bilan_Annees1et2(aTypeConseil: integer): double;
begin
  if version = K_VERSION2 then
    begin
        // Une erreur est survenue pendant les calculs !
        if (ErreurPendantCalculs) then exit;
        // le bilan sur deux ans
        // prend en compte les bilan n-1 et n-2 avec des coefficients differents
        result := (2 * Bilan_Annee1(aTypeConseil) + Bilan_Annee2(aTypeConseil)) / 3;
        logBilanAnnee(aTypeConseil, 'N-2 et N-1', result);
    end
  else
    begin
      result := Bilan_Annees1et2v3(aTypeConseil);
    end;
end;

function TObjFertibetCalcul.Bilan_Annees1et2v3(aTypeConseil: integer): double;
var
  expAnnee_1, expAnnee_2: TExportation;
begin
	if (ErreurPendantCalculs) then exit;
  if (aTypeConseil = K_TypeConseil_P2O5) then
  begin
    fFertilisationP2O5_Annee1 := FertilisationFromYear(aTypeConseil, FanneeN_1);
    expAnnee_1 := ExportationFromYear(aTypeConseil, FanneeN_1, K_VERSION3);
    if expAnnee_1.isResidusEnfouis then
      begin
        fExportationP2O5_Annee1 := expAnnee_1.expNoble;
      	fFertilisationP2O5_Annee1 := fFertilisationP2O5_Annee1 + expAnnee_1.expResidus;
      end
    else
      begin
        fExportationP2O5_Annee1 := expAnnee_1.expNoble + expAnnee_1.expResidus;
      end;
    fBilanP2O5_Annee1 := fFertilisationP2O5_Annee1 - fExportationP2O5_Annee1;

    fFertilisationP2O5_Annee2:= FertilisationFromYear(aTypeConseil, FanneeN_2);
    expAnnee_2 := ExportationFromYear(aTypeConseil, FanneeN_2, K_VERSION3);
    if expAnnee_2.isResidusEnfouis then
      begin
        fExportationP2O5_Annee2 := expAnnee_2.expNoble;
      	fFertilisationP2O5_Annee2 := fFertilisationP2O5_Annee2 + expAnnee_2.expResidus;
      end
    else
      begin
        fExportationP2O5_Annee2 := expAnnee_2.expNoble + expAnnee_2.expResidus;
      end;
    fBilanP2O5_Annee2 := fFertilisationP2O5_Annee2 - fExportationP2O5_Annee2;

    result := (2/3)*fBilanP2O5_Annee1 + (1/3)*fBilanP2O5_Annee2;

    logFertilisationAnnee(aTypeConseil, 'N-1', fFertilisationP2O5_Annee1);
    logExportAnnee(aTypeConseil, 'N-1', fExportationP2O5_Annee1);
    logBilanAnnee(aTypeConseil, 'N-1', fBilanP2O5_Annee1);
    logFertilisationAnnee(aTypeConseil, 'N-2', fFertilisationP2O5_Annee2);
    logExportAnnee(aTypeConseil, 'N-2', fExportationP2O5_Annee2);
    logBilanAnnee(aTypeConseil, 'N-2', fBilanP2O5_Annee2);
    logBilanAnnee(aTypeConseil, 'N-2 et N-1', result);
  end
else
  begin
    fFertilisationK2O_Annee1 := FertilisationFromYear(aTypeConseil, FanneeN_1);
    expAnnee_1 := ExportationFromYear(aTypeConseil, FanneeN_1, K_VERSION3);
    if expAnnee_1.isResidusEnfouis then
      begin
        fExportationK2O_Annee1 := expAnnee_1.expNoble;
      	fFertilisationK2O_Annee1 := fFertilisationK2O_Annee1 + expAnnee_1.expResidus;
      end
    else
      begin
        fExportationK2O_Annee1 := expAnnee_1.expNoble + expAnnee_1.expResidus;
      end;
    fBilanK2O_Annee1 := fFertilisationK2O_Annee1 - fExportationK2O_Annee1;

    fFertilisationK2O_Annee2:= FertilisationFromYear(aTypeConseil, FanneeN_2);
    expAnnee_2 := ExportationFromYear(aTypeConseil, FanneeN_2, K_VERSION3);
    if expAnnee_2.isResidusEnfouis then
      begin
        fExportationK2O_Annee2 := expAnnee_2.expNoble;
      	fFertilisationK2O_Annee2 := fFertilisationK2O_Annee2 + expAnnee_2.expResidus;
      end
    else
      begin
        fExportationK2O_Annee2 := expAnnee_2.expNoble + expAnnee_2.expResidus;
      end;
    fBilanK2O_Annee2 := fFertilisationK2O_Annee2 - fExportationK2O_Annee2;

    result := (2/3)*fBilanK2O_Annee1 + (1/3)*fBilanK2O_Annee2;

    logFertilisationAnnee(aTypeConseil, 'N-1', fFertilisationK2O_Annee1);
    logExportAnnee(aTypeConseil, 'N-1', fExportationK2O_Annee1);
    logBilanAnnee(aTypeConseil, 'N-1', fBilanK2O_Annee1);
    logFertilisationAnnee(aTypeConseil, 'N-2', fFertilisationK2O_Annee2);
    logExportAnnee(aTypeConseil, 'N-2', fExportationK2O_Annee2);
    logBilanAnnee(aTypeConseil, 'N-2', fBilanK2O_Annee2);
    logBilanAnnee(aTypeConseil, 'N-2 et N-1', result);
  end
end;

function TObjFertibetCalcul.Bilan_Annee1 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // différence entre les fournitures et les exportations
  result := ( Fertilisation_Annee1(aTypeConseil) - Exportation_Annee1(aTypeConseil) );

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fBilanP2O5_Annee1 := result;
    end
  else
    begin
      fBilanK2O_Annee1 := result;
    end;
	logBilanAnnee(aTypeConseil, 'N-1', result);
end;

function TObjFertibetCalcul.Bilan_Annee2 (aTypeConseil : integer) : double;
var
	expAnnee_2: TExportation;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // différence entre les fournitures et les exportations
  result := ( Fertilisation_Annee2(aTypeConseil) - Exportation_Annee2(aTypeConseil) );

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fBilanP2O5_Annee2 := result;
			logBilanAnnee(aTypeConseil, 'N-2', result);
    end
  else
    begin
      fBilanK2O_Annee2 := result;
			logBilanAnnee(aTypeConseil, 'N-2', result);
    end;

 end;



function TObjFertibetCalcul.Fertilisation_Annee1 (aTypeConseil : integer) : double;
begin
  if (ErreurPendantCalculs) then exit;
  result := FertilisationFromYear(aTypeConseil, FanneeN_1);
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_Annee1 := result;
      fCalculResultsComment.Add('Fertilisation de l''année N-1 en P2O5 (kg/ha) : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_Annee1 := result;
      fCalculResultsComment.Add('Fertilisation de l''année N-1 en K2O (kg/ha) : ' + ValeurForm (1,result) +'<br/>');
    end;
end;

function TObjFertibetCalcul.Exigence (aTypeConseil : integer) : integer;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  if (aTypeConseil = k_typeconseil_P2O5) then
    begin
      // P2O5
      // dépend de la nature de la culture de l'annee N
      // Tableau 5

       result := DbGet_Exigence_P2O5(FCultureAnneeN, version, K_valeur_vide);
      // edition du commentaire :
      if (result = K_ExigenceCulture_eleve) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en P2O5 : Elevée'+'<br/>')
      else if (result = K_ExigenceCulture_moyen) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en P2O5 : Moyenne'+'<br/>')
      else if (result = K_ExigenceCulture_faible) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en P2O5 : Faible'+'<br/>');
    end
  else
    begin if (aTypeConseil = k_typeconseil_K2O) then
      // K2O
       result := DbGet_Exigence_K2O(FCultureAnneeN, version, K_valeur_vide);
      // edition du commentaire :
      if (result = K_ExigenceCulture_eleve) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en K2O : Elevée'+'<br/>')
      else if (result = K_ExigenceCulture_moyen) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en K2O : Moyenne'+'<br/>')
      else if (result = K_ExigenceCulture_faible) then
        fCalculResultsComment.Add('Exigence de la culture de l''année N en K2O : Faible'+'<br/>');
    end;
end;


function TObjFertibetCalcul.Exportation_Annee1 (aTypeConseil : integer) : double;
var
  expAnnee_1: TExportation;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //  Exportations de l'année N-1
  expAnnee_1 := ExportationFromYear(aTypeConseil, FanneeN_1, self.version);
  result := expAnnee_1.expTotal;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fExportationP2O5_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''année N-1 en P205: ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fExportationK2O_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''année N-1 en K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Exportation_Annee2 (aTypeConseil : integer) : double;
var
  expAnnee_2: TExportation;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //  Exportations de l'année N-2
  expAnnee_2 := ExportationFromYear(aTypeConseil, FanneeN_2, self.version);
  result := expAnnee_2.expTotal;
  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fExportationP2O5_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''année N-2 en P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fExportationK2O_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''année N-2 en K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Exportation_AnneeN (aTypeConseil : integer) : double;
var
	expAnnee_N:TExportation;
begin
	result := 0;
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //  Exportations de l'année N
  expAnnee_N := ExportationFromYear(aTypeConseil, FanneeN, self.version);

  result := expAnnee_N.expTotal;
  if (aTypeConseil = k_typeconseil_p2O5) then
    fExportationP2O5_AnneeN := result
  else
    fExportationK2O_AnneeN := result;

  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fExportationP2O5_AnneeN := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''année N en P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fExportationK2O_AnneeN := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Exportation de l''annee N en K2O : ' + ValeurForm (1,result) +'<br/>');
    end;
end;

function TObjFertibetCalcul.Fertilisation_Annee2 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

 //
  result :=  FertilisationFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation de l''année N-2 en P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation de l''année N-2 en K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_ecumes_Annee1 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationEcumeFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_ecumes_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_ecumes_Annee1 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_ecumes_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_ecumes_Annee1 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_ecumes_Annee2 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationEcumeFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_ecumes_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_ecumes_Annee2 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_ecumes_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_ecumes_Annee2 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_minerale_Annee1 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationMineraleFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_minerale_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_minerale_Annee1 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_minerale_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_minerale_Annee1 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_minerale_Annee2 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationMineraleFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_minerale_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_minerale_Annee2 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_minerale_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_minerale_Annee2 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_organique_Annee1 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationOrganiqueFromYear(aTypeConseil, FanneeN_1);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_organique_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_organique_Annee1 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_organique_Annee1 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_organique_Annee1 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Fertilisation_organique_Annee2 (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  //
  result :=  FertilisationOrganiqueFromYear(aTypeConseil, FanneeN_2);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fFertilisationP2O5_organique_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_organique_Annee2 P2O5 : ' + ValeurForm (1,result) +'<br/>');
    end
  else
    begin
      fFertilisationK2O_organique_Annee2 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Fertilisation_organique_Annee2 K2O : ' + ValeurForm (1,result) +'<br/>');
    end;

end;



function TObjFertibetCalcul.SS (aTypeConseil : integer) : integer;
var
 aT : double;
 aTrenf : double;
 aTimp : double;
 aTypeSol : integer;
begin
  // Relation définie dans le tableau 9
  //  dépend :
  // - T
  // - Trenf
  // - Timp

  result := 0;

  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  aTypeSol := TypeSol;

  // Chargement de T, Trenf, Timp
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      aT := FTeneurActuelleP2O5;
      aTrenf := DbGet_TRenf (0, FCultureAnneeN, aTypeSol, k_TypeMethode_P2O5, FAnalyseRecenteMethodeAnalyse, K_valeur_vide);
      aTimp := DbGet_TImp (0, FCultureAnneeN, aTypeSol, k_TypeMethode_P2O5, FAnalyseRecenteMethodeAnalyse, K_valeur_vide);
      fCalculResultsComment.Add('Trenf P2O5 : ' +floattostr(aTrenf)+ '<br/>');
      fCalculResultsComment.Add('Timp P2O5 : ' +floattostr(aTimp)+ '<br/>');
    end
  else if (aTypeConseil = K_TypeConseil_K2O) then
    begin
      aT := FTeneurActuelleK2O;
      aTrenf := DbGet_TRenf (0, FCultureAnneeN, aTypeSol, k_TypeMethode_K2O, k_MethodeAnalyse_K2O, K_valeur_vide);
      aTimp := DbGet_TImp (0, FCultureAnneeN, aTypeSol, k_TypeMethode_K2O, k_MethodeAnalyse_K2O, K_valeur_vide);
      fCalculResultsComment.Add('Trenf K2O : ' +floattostr(aTrenf)+ '<br/>');
      fCalculResultsComment.Add('Timp K2O : ' +floattostr(aTimp)+ '<br/>');
    end;

  if version = K_VERSION2 then
		result := classeSolFertibetVersion2(aT, aTimp, aTrenf)
  else if version = K_VERSION3 then
	  result := classeSolFertibetVersion3(aT, aTimp, aTrenf);

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
     fSSP2O5 := result
  else if (aTypeConseil = K_TypeConseil_K2O) then
     fSSK2O := result;



  // Chargement de T, Trenf, Timp
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      // edition des commentaires :
      if ( result = K_Class_TRA )  then
        fCalculResultsComment.Add('SS P2O5 : t strictement inférieur à 0.5 Tr (TRA)'+'<br/>')
      else if ( result = K_Class_TRB )  then
        fCalculResultsComment.Add('SS P2O5 : t compris entre 0,5Tr et 0,9Tr (TRB) - 0,5Tr inclu - 0,9Tr exclu'+'<br/>')
      else if ( result = K_Class_TRC )  then
        fCalculResultsComment.Add('SS P2O5 : t compris entre 0,9Tr et 1,1Tr (TRC) - 0,9Tr inclu - 1,1Tr exclu'+'<br/>')
      else if ( result = K_Class_TIR )  then
        fCalculResultsComment.Add('SS P2O5 : t compris entre 1,1Tr et 0,9Ti (TIR) - 1,1Tr inclu - 0,9Ti exclu'+'<br/>')
      else if ( result = K_Class_TIC )  then
        fCalculResultsComment.Add('SS P2O5 : t compris entre 0,9Ti et 1,1Ti (TIC) - 0,9Ti inclu - 1,1Ti exclu'+'<br/>')
      else if ( result = K_Class_TIB )  then
        fCalculResultsComment.Add('SS P2O5 : t compris entre 1,1Ti et 1,5Ti (TIB) - 1,1Ti inclu - 1,5Ti exclu'+'<br/>')
      else if ( result = K_Class_TIA )  then
        fCalculResultsComment.Add('SS P2O5 : t supérieur à 0.5 Ti (TIA)'+'<br/>');
    end
  else if (aTypeConseil = K_TypeConseil_K2O) then
    begin
      // edition des commentaires :
      if ( result = K_Class_TRA )  then
        fCalculResultsComment.Add('SS K2O : t strictement inférieur à 0.5 Tr (TRA)'+'<br/>')
      else if ( result = K_Class_TRB )  then
        fCalculResultsComment.Add('SS K2O : t compris entre 0,5Tr et 0,9Tr (TRB) - 0,5Tr inclu - 0,9Tr exclu'+'<br/>')
      else if ( result = K_Class_TRC )  then
        fCalculResultsComment.Add('SS K2O : t compris entre 0,9Tr et 1,1Tr (TRC) - 0,9Tr inclu - 1,1Tr exclu'+'<br/>')
      else if ( result = K_Class_TIR )  then
        fCalculResultsComment.Add('SS K2O : t compris entre 1,1Tr et 0,9Ti (TIR) - 1,1Tr inclu - 0,9Ti exclu'+'<br/>')
      else if ( result = K_Class_TIC )  then
        fCalculResultsComment.Add('SS K2O : t compris entre 0,9Ti et 1,1Ti (TIC) - 0,9Ti inclu - 1,1Ti exclu'+'<br/>')
      else if ( result = K_Class_TIB )  then
        fCalculResultsComment.Add('SS K2O : t compris entre 1,1Ti et 1,5Ti (TIB) - 1,1Ti inclu - 1,5Ti exclu'+'<br/>')
      else if ( result = K_Class_TIA )  then
        fCalculResultsComment.Add('SS K2O : t supérieur à 0.5 Ti (TIA)'+'<br/>');
    end

end;

function TObjFertibetCalcul.Timpasse (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Dépend :
  // - type d'analyse
  // - type de sol
  // - exigences de la culture

  // relation dans le tableau 3
  result := 100;
  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fTimpasseP2O5 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Timpasse P2O5 : ' + ValeurForm (1, result) +'<br/>');
    end
  else
    begin
      fTimpasseK2O := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Timpasse K2O : ' + ValeurForm (1, result) +'<br/>');
    end;

end;

function TObjFertibetCalcul.Trenforce (aTypeConseil : integer) : double;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Dépend :
  // - type d'analyse
  // - type de sol
  // - exigences de la culture

  // relation dans le tableau 2
  result := 100;

  // stockage du résultat intermédiaire
  if (aTypeConseil = K_TypeConseil_P2O5) then
    begin
      fTrenforceP2O5 := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Trenforce P2O5 : ' + ValeurForm (1, result) +'<br/>');
    end
  else
    begin
      fTrenforceK2O := result;
      // edition du commentaire :
      fCalculResultsComment.Add('Trenforce K2O : ' + ValeurForm (1, result) +'<br/>');
    end;

end;


function TObjFertibetCalcul.TypeSol: integer;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Type de sol :
  // soit définit de manière explicite
  // soit déduit de la composition

  if (FTypeSol <> 0) then
    begin
      // Type de sol définit
      result := FTypeSol;
    end
  else
    begin
      // Recherche du type de sol à partir de la composition
      // Argile, Sable, CaCo3
      result := GetTypeSol (fCaCo3, fArgile, fSable, K_valeur_vide);
      if (FTypeSol <> K_valeur_vide) then
        begin
          // Type de sol
          FTypeSol := result;
          fCalculResultsComment.Add('Type de sol trouvé : ' +Dictionnaires.IdToLibelle (iddic[diDicTypeSol], FTypeSol, AliasDatabaseName) +'<br/>');
          fCalculResultsComment.Add('pour la composition : CaCo3=' + inttostr(fCaCo3) + ' Argile=' + inttostr(fArgile) + ' Sable=' + inttostr(fSable) +'<br/>');
        end
      else
        begin
          fCalculResultsComment.Add('<b>Pas de type de sol trouvé pour la composition : CaCo3=' + inttostr(fCaCo3) + ' Argile=' + inttostr(fArgile) + ' Sable =' + inttostr(fSable) +'</b><br/>');
        end;
    end;
end;

function TObjFertibetCalcul.TeneurActuelle (aTypeConseil : integer): double;
var
  i, j : integer;
  itemAnalyse : TAnalyse;
  listCompositions : Tcompositions;
  itemComposition : Tcomposition;
begin
  // Une erreur est survenue pendant les calculs !
  if (ErreurPendantCalculs) then exit;

  // Teneur actuelle :
  // Attention aux unité traduction possible ...

  // balayage arret sur la première ligne pour P2O5
  for i := 0 to FAnalyses.Count-1 do
  begin
    itemAnalyse := Tanalyse(FAnalyses.items[i]);
    with itemAnalyse do
       if (aTypeConseil = k_typeconseil_P2O5) then
         begin
           // si analyse en P2O5 :
           if ( itemAnalyse.TypeMethode = k_TypeMethode_P2O5 )  then
             begin
               // Récupération composition
               listCompositions := itemAnalyse.Compositions;

               // Balayage de la composition :
               for j := 0 to listCompositions.Count-1 do
               begin

                 itemComposition := Tcomposition(listCompositions.items[i]);

                 // attention conversions d'unité à faire ...
                 //result := result + item.FQuantiteApportee;
                 if (itemComposition.UniteResultat = 100) then
                   result := itemComposition.ValeurResultat /100;
                 if (itemComposition.UniteResultat = 200) then
                   result := itemComposition.ValeurResultat;

                 // edition du commentaire :
                 fCalculResultsComment.Add('TeneurActuelle P2O5 : ' + ValeurForm (1, result) +'<br/>');
               end;
             end;
         end
       else
         begin
           // si analyse en K2O :

               // edition du commentaire :
               fCalculResultsComment.Add('TeneurActuelle K2O  : ' + ValeurForm (1, result) +'<br/>');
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

function TObjFertibetCalcul.isLoadAndCheckParams(tAreParamsLoaded, tAreParamsValid: boolean):boolean;
begin
  result := true;
  if not(tAreParamsLoaded) then
    begin
      fcomment.Add('<' + sResultattestparametres + '>');
      fcomment.Add('<b>Chargement des paramètres impossible !</b>');
      fcomment.Add('</' + sResultattestparametres + '>');
      fcomment.Add('<' + sResultatconseils + '>');
      fcomment.Add('Pas de conseil');
      fcomment.Add('</' + sResultatconseils + '>');
      fcomment.Add('<' + sResultatcalculs + '>');
      fcomment.Add('Pas de calcul');
      fcomment.Add('</' + sResultatcalculs + '>');
      result := false;
    end;

  if ( tAreParamsLoaded and tAreParamsValid ) then
    begin
      fcomment.Add('<' + sResultattestparametres + '>');
      fcomment.Add('Les paramètres sont corrects !'+'<br/>');
      fcomment.Add('</' + sResultattestparametres + '>');
    end
  else
    begin
      fcomment.Add('<' + sResultatconseils + '>');
      fcomment.Add('<b>Pas de conseil : Pb lors de la vérification des paramètres !'+'</b><br/>');
      fcomment.Add('</' + sResultatconseils + '>');
      fcomment.Add('<' + sResultatcalculs + '>');
      fcomment.Add('Pas de calcul');
      fcomment.Add('</' + sResultatcalculs + '>');
      result := false;
    end;
end;

procedure TObjFertibetCalcul.CalculeBilanP2O5K2O;
begin
    //fcomment.Clear;
    //verifie dans script appelant
    //if not isLoadAndCheckParams(ChargementParametres, VerificationParametres) then exit;
  //  Calcule Bilan P2O5 K2O
    try
     	fCalculResultsComment.Add('<' + sResultatcalculs + '>');
      FDoseApportMineralPreconiseP2O5 := DoseApportMineralPreconise(k_typeconseil_P2O5);
      if not(ErreurPendantCalculs) then
       begin
         if ( FDoseApportMineralPreconiseP2O5 > 0) then
           fCalculResultsComment.Add('Dose apport minéral préconisé en P2O5 (kg/ha) : ' + ValeurForm (1, FDoseApportMineralPreconiseP2O5) +'<br/>')
         else
         	begin
	        	fCalculResultsComment.Add('Dose apport minéral préconisé en P2O5 (kg/ha) : 0.0 <br/>');
          end;
       end;
      // Calcule Bilan K2O
      FDoseApportMineralPreconiseK2O := DoseApportMineralPreconise(k_typeconseil_K2O);
      if not(ErreurPendantCalculs) then
       begin
         if ( FDoseApportMineralPreconiseK2O > 0) then
           fCalculResultsComment.Add('Dose apport minéral préconisé en K2O (kg/ha) : ' + ValeurForm (1, FDoseApportMineralPreconiseK2O) +'<br/>')
         else
         	 begin
             fCalculResultsComment.Add('Dose apport minéral préconisé en K2O (kg/ha) : 0.0 <br/>');
           end;
       end;
    finally
      fCalculResultsComment.Add('</' + sResultatcalculs + '>');
    end;

    try
     fCalculResultsComment.Add('<' + sResultatconseils + '>');
     if (ErreurPendantCalculs) then
       begin
         fCalculResultsComment.Add('<b>Une erreur est survenue lors du calcul, nous ne pouvons réaliser de conseil à partir de vos paramètres.</b><br/>' )
       end
     else
       begin
         if ( FDoseApportMineralPreconiseP2O5 > 0) then
           fCalculResultsComment.Add('<b> Apport conseillé en P2O5 pour la culture de ' + Dictionnaires.IdToLibelle (iddic[diDicCulture], FcultureN, AliasDatabaseName) + ' / ' + inttostr(FanneeN) + ' (kg/ha) : ' + ValeurForm (0, FDoseApportMineralPreconiseP2O5) + '</b><br/>' )
         else
         	begin
           fCalculResultsComment.Add('<b> Il n''est pas nécesssaire de réaliser un apport en P2O5' +'</b><br/>');
          end;
       end;

     // Une erreur est survenue pendant les calculs K2O!
     if (ErreurPendantCalculs) then
       begin
         fCalculResultsComment.Add('<b>Une erreur est survenue lors du calcul, nous ne pouvons réaliser de conseil à partir de vos paramètres.</b><br/>' )
       end
     else
       begin
         if ( FDoseApportMineralPreconiseK2O > 0) then
           fCalculResultsComment.Add('<b> Apport conseillé en K2O pour la culture de ' + Dictionnaires.IdToLibelle (iddic[diDicCulture], FcultureN, AliasDatabaseName) + ' / ' + inttostr(FanneeN) + ' (kg/ha) : ' + ValeurForm (0, FDoseApportMineralPreconiseK2O) + '</b><br/>' )
         else
         	begin
           fCalculResultsComment.Add('<b> Il n''est pas nécesssaire de réaliser un apport en K2O' +'</b><br/>');
          end;
       end;
    finally
      fCalculResultsComment.Add('</' + sResultatconseils + '>');
    end;

    try
      fCalculResultsComment.Add('<' + sResultatdescriptionparametres + '>');
      Params_to_comment;
    finally
      fCalculResultsComment.Add('</' + sResultatdescriptionparametres + '>');
    end;

end;

function TObjFertibetCalcul.classeSolFertibetVersion2(tTeneurSol : double; tImp, tRenf: double): integer;
const
  //definition des seuils V2
  K_Coef_CR1 = 0.5;
  K_Coef_CR2 = 0.9;
  K_Coef_CR3 = 1.1;
  K_Coef_CI1 = 0.9;
  K_Coef_CI2 = 1.1;
  K_Coef_CI3 = 1.5;
var
 aCI1, aCI2, aCI3 : double;
 aCR1, aCR2, aCR3 : double;
begin
    // Calculs des seuils :
    aCI1 := K_Coef_CR1 * tRenf;
    aCI2 := K_Coef_CR2 * tRenf;
    aCI3 := K_Coef_CR3 * tRenf;
    aCR1 := K_Coef_CI1 * tImp;
    aCR2 := K_Coef_CI2 * tImp;
    aCR3 := K_Coef_CI3 * tImp;

    // Comparaison des seuils :
    if ( tTeneurSol < aCI1 ) then
      result := K_Class_TRA
    else if ( (aCI1 <= tTeneurSol) and ( tTeneurSol < aCI2) ) then
      result := K_Class_TRB
    else if ( (aCI2 <= tTeneurSol) and ( tTeneurSol < aCI3) ) then
      result := K_Class_TRC
    else if ( (aCI3 <= tTeneurSol) and ( tTeneurSol < aCR1) ) then
      result := K_Class_TIR
    else if ( (aCR1 <= tTeneurSol) and ( tTeneurSol < aCR2) ) then
      result := K_Class_TIC
    else if ( (aCR2 <= tTeneurSol) and ( tTeneurSol < aCR3) ) then
      result := K_Class_TIB
    else if ( aCR3 <= tTeneurSol ) then
      result := K_Class_TIA;
end;

function TObjFertibetCalcul.classeSolFertibetVersion3(tTeneurSol, tImp,tRenf: double): integer;
begin
    // Comparaison des seuils :
    if ( (tImp <= tTeneurSol) and (tTeneurSol < 1.1*tImp) ) then
      result := K_Class_TRA
    else if ( (0.9*tImp <= tTeneurSol) and ( tTeneurSol < tImp) ) then
      result := K_Class_TRB
    else if ( (tRenf <= tTeneurSol) and ( tTeneurSol < 0.9*tImp) ) then
      result := K_Class_TRC
    else if ( tTeneurSol < tRenf ) then
      result := K_Class_TIR
    else if ( (1.1*tImp <= tTeneurSol) and ( tTeneurSol < 2*tImp) ) then
      result := K_Class_TIC
    else if ( ( 2*tImp <= tTeneurSol) and ( tTeneurSol < 3*tImp) ) then
      result := K_Class_TIB
    else if ( tTeneurSol >= 3*tImp ) then
      result := K_Class_TIA;
end;

{ TPasseFert }

{*
function TPasseFert.getNameForSeuilId(seuilId: integer): string;
begin

end;

procedure TPasseFert.getSeuilName;
begin

end;

function TPasseFert.isValueIncludedInInterval(seuilId: integer): boolean;
begin

end;

procedure TPasseFert.loadSeuil;
var
  fQuery : TFIBDataset;
begin
  result := 0;
  try
    fQuery.Transaction:= TFIBTransaction.Create (fQuery);
    try
      if not ConnectQuery (fQuery, AliasDatabaseName,false,'','0',false) then Abort;
    except
      on E: Exception do
       begin
         ShowDebugError ('except'+self.ClassName+ 'loadSeuil:' +E.Message);
         Raise;
       end;
    end;

    fQuery.SelectSQL.Text := aSql;
    TransactionActive(fQuery.Transaction);
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName(aFieldName).Asfloat
      else
      	begin
	        WriteDebugInfo('Aucun résultat:'+aSql);
          Result := aK_valeur_vide;
        end;
      fQuery.Close;
    except
    end;
  finally
    DisconnectQuery(fQuery,false);
    fQuery.Free;
  end;
end;

function TPasseFert.passeFertITB(bilan: double): integer;
begin

end;
*}

end.
