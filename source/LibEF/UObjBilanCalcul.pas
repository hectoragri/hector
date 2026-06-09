{ 01/12/2016 23:40:13 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 01/12/2016 00:08:22 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 14/04/2016 07:07:12 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/05/2015 18:06:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 29/04/2014 00:03:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 16:54:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 07/07/2011 21:45:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 26/05/2011 18:28:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 22/07/2010 10:34:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.61.6)  }
{ 05/07/2010 20:54:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/06/2010 22:54:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/06/2010 23:45:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.168)  }
{ 23/06/2010 21:35:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.2.155)  }
{ 22/06/2010 20:33:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.1.136)  }
{ 20/06/2010 17:51:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/06/2010 16:04:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 31/05/2010 22:52:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/05/2010 23:17:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 27/06/2005 16:59:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UObjBilanCalcul;

//Bugs
// lundi 12 Mai
//   date de couverture du sol, affichage même pour CouvertureDuSol = false.


interface

uses
  UObjBilan,
  UBilanHydrique,
  UBilanCroissance,
  CtnHecIrr50Lib,
  CtnHecIrd50Lib,
  CtnHecTeo50Lib,
  CtnIrrigation_kclib,
  CtnIrrigation_ccLib,
  CtnCroissance_MSRILib,
  Graphics,
  Chart,
  SysUtils,
  Controls,
  UPlageDates,
  HeCtn,
  Classes,
  UStockageBilanHydrique;


type
  TObjBilanCalcul = class(TObjBilan)
  private
    { Déclarations privées }
    FIrrigation : TCtnHECIRR50;
    FEvapo : TMasterCtnHECTEO50;
    FPluvio : TMasterCtnHECTEO50;
    FKc : TMasterCtnIrrigation_kc;
    FIrrigation_cc :  TCtnIrrigation_cc;
    FCroissance_MSRI : TCtnCroissance_MSRI;
    FStock : TStockageDonnees;
    FStockPrevi : TStockageDonnees;
    FNbJourPrevision : Integer;
    Function GetCoeficientCultural(idStade : Integer; aDateCourante, DateSemis, DateLevee, DateCouverture : Tdate) : double;
    Function GetDeclenchementIrrigation(aPlage : TPlageDateCollection; aDateDebutIrrigation, aDateFinIrrigation, aCurrentDate : Tdate) : boolean;
    Function GetRawData: string;
		Function GetRawData2: string;
		Function GetRawDataPerfBet: string;
    Function GetRawDataPrevibet: string;
    Function GetRawDataPrevibet2: string;
  protected
    Function CalculeSommeTemperatureDansNJour (const Datejour : integer; SommeInitiale : double; Seuil : Double; periode : integer) : Integer;
    function CalculElongationRacine (OneStep : Tbilanhydrique) : double;
  public
    { Déclarations publiques }
    Chart : TChart;
    Commentaire : String;
    ChartCAnvas : Tcanvas;
    RawDataFilter :integer;
		constructor Create;
		constructor CreateWithOwner (AOwner : TComponent);  //SL Code en développement
		destructor Destroy;
    procedure Reset;
    // ???  pourquoi en lect/ecriture ?
		property NbJourPrevision : Integer read FNbJourPrevision write FNbJourPrevision;
    property Irrigation : TCtnHECIRR50 read FIrrigation;
    property Evapo : TMasterCtnHECTEO50 read FEvapo;
    property Pluvio : TMasterCtnHECTEO50 read FPluvio;
    property Kc : TMasterCtnIrrigation_kc read FKc;
    Property ReserveEauInitiale : TCtnIrrigation_cc read FIrrigation_cc;
    procedure InternalLoadXML(aChart : TChart); overload;
    procedure InternalLoadXML; overload;
    Function IdStadeBetterave(value : Tdate) : Integer;
    Function RechercheMaxSaturationDuSol(Const RuMin, RuMax : Integer; IdStationPluvio, IDStationEvapo : Integer; DateDebutRecherche, DateFinRecherche : TDate ) : double;
    Procedure Chart100Pour100(aChart : TChart);
    property RawData : string read GetRawData;
		property RawData2 : string read GetRawData2;
		property RawDataPerfbet : string read GetRawDataPerfBet;
		property RawDataPrevibet : string read GetRawDataPrevibet;
    property RawDataPrevibet2 : string read GetRawDataPrevibet2;
		Function GetRawData3 (id : string): string;
		Function GetRawDataPrevibet3 (id : string): string;
    Procedure CalculePrevision(ACommentairePrevision : TStringlist; commentaireConduite : TStringlist; OneStep : Tbilanhydrique; aChart : Tchart; ObjDetailIrrigation : TCustCtnhecird50; const NbJourEstimationETutilise : integer; EtpSomDerjour : real; EtrSomDerjour : real; AfficheCurrentDate : boolean);
    // Fonctions découpées de génération du bilan hydrique
    procedure InternalSaveStockage(aStock : TStockageDonnees; OneStep : TBilanHydrique; OneStepCroissance : TBilanCroissance; OneStepCroissance_nostress : TBilanCroissance; var aNbJourEstimationETutilise : integer; var aEtrSomDerjour : double; var aEtpSomDerjour : double);
    procedure InternalLoadStockage(aChart : TChart; const aStock : TStockageDonnees);
    procedure InternalLoadCroissance(aChart : TChart; const aStock : TStockageDonnees);
    procedure InternalSaveStockagePrevi(aStock : TStockageDonnees; OneStep : TBilanHydrique; const NbJourEstimationETutilise : integer; const EtrSomDerjour : double; const EtpSomDerjour : double);
    procedure InternalSaveStockagePreviCroissance(aStock: TStockageDonnees; OneStep: TBilanHydrique;  const IDStationPluvio : integer; const IDStationEvapo : integer);
    procedure InternalLoadStockagePrevi(aChart : TChart; const aStock : TStockageDonnees);
    procedure InternalLoadStockagePreviCroissance(aChart : TChart; const aStock : TStockageDonnees);
  end;

implementation

uses
  UTeeChartTools,
{$ifdef VER185}
  TeeProcs,
  TeEngine,
{$else}
  vcltee.TeeProcs,
  vcltee.TeEngine,
{$endif}
  constantesMeteo,
{$ifdef  appliitbservices}
  Dictios,
{$else}
{$ifdef  applihector}
  Dictios,
{$else}
  LibDictionnary,
  {$endif}
{$endif}
  IdDictios,
  CtnSysTools,
  CtnConsts,
  constantes,
  ConstantesEF,
  variants,
{$ifndef  appliitbservices}
{$ifndef  applihector}
  UWebMeteoTools, ComObj,
{$endif}
{$endif}
  LibTools,
{$ifndef appliitbservices}
  pFIBDatabase, pFIBDataSet,
{$endif}
  sdl_Vector,
  Math;

const
 NbJourEstimationETP = 10;
 HauteurAffichagetriangle = 3;
 JourDebutBHDefault = 1;
 MoisDebutBHDefault = 2;
 JourFinBHDefault = 30;
 MoisFinBHDefault = 9;
 JourDebutAffichageDefault = 1;
 MoisDebutAffichageDefault = 3;
 JourFinAffichageDefault = 30;
 MoisFinAffichageDefault = 9;
 MoisFinKc  = 9;
 JourFinKc  = 30;
 MoisFinIrrigation  = 8;
 JourFinIrrigation  = 20;
 MoisDebutIrrigation  = 5;
 JourDebutIrrigation  = 15;

Function TObjBilanCalcul.GetCoeficientCultural(idStade : Integer; aDateCourante, DateSemis, DateLevee, DateCouverture : Tdate) : double;
var
  adouble : double;
begin
  adouble := 0;
  try
    adouble := Kc.GetKcFromStade(idStade, aDateCourante, DateSemis, DateLevee, DateCouverture);
  except
  end;
  Result := adouble;
end;

Function TObjBilanCalcul.GetDeclenchementIrrigation(aPlage : TPlageDateCollection;aDateDebutIrrigation, aDateFinIrrigation, aCurrentDate : Tdate) : boolean;
begin
  Result := False;
  if  (aPlage <> nil) then
     begin
       if (aPlage.DateHorsPlage(aCurrentDate)) then
          if ( (aCurrentDate >= aDateDebutIrrigation ) AND (aCurrentDate <= aDateFinIrrigation) )  then
             Result := True;
     end
   else
     Result := true;
    // Plage interdiction définie
    // On est hors plage d'interdiction d'irrigation
    // On est dans la période ou il est autorisé d'irriguer
end;

// Public
constructor TObjBilanCalcul.Create;
begin
	inherited Create;
	FIrrigation := TCtnHECIRR50.CreateWithDataset(nil,CtnSession);
	FIrrigation.CreateCtnLink := True;

	FEvapo := TMasterCtnHECTEO50.CreateWithDataset(nil,CtnSession);
	FEvapo.CreateCtnLink := True;
	FEvapo.CtnDetail.ResetDBFieldInfo (dbftnone);
	FEvapo.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','ETP'],dbftInputOutput);

	FPluvio := TMasterCtnHECTEO50.CreateWithDataset(nil,CtnSession);
	FPluvio.CreateCtnLink := True;
	FPluvio.CtnDetail.ResetDBFieldInfo (dbftnone);
	FPluvio.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','RT','TN','TX'],dbftInputOutput);

	// Coeficients culturaux
	// Associés à des stades pour l'année
	FKc := TMasterCtnIrrigation_kc.CreateWithDataset(nil,CtnSession);
	FKc.CreateCtnLink := True;

	// Eau initiale bilan
	FIrrigation_cc :=  TCtnIrrigation_cc.CreateWithDataset(nil,CtnSession);

	// Croissance ...
	FCroissance_MSRI := TCtnCroissance_MSRI.CreateWithDataset(nil,CtnSession);

	// Creation de l'objet de stockage
	FStock := TStockageDonnees.Create;
	FStockPrevi := TStockageDonnees.Create;


	Commentaire := '';
end;

 //SL Code en développement
constructor TObjBilanCalcul.CreateWithOwner(AOwner : Tcomponent);
begin
	inherited Create; //SL >? Peut-être pas besoin? Voir si on utilise paramètre xml ou non?
	FIrrigation := TCtnHECIRR50.CreateWithDataset(AOwner);
	FIrrigation.CreateCtnLink := True;

	FEvapo := TMasterCtnHECTEO50.CreateWithDataset(AOwner);
	FEvapo.CreateCtnLink := True;
	FEvapo.CtnDetail.ResetDBFieldInfo (dbftnone);
	FEvapo.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','ETP'],dbftInputOutput);

	FPluvio := TMasterCtnHECTEO50.CreateWithDataset(AOwner);
	FPluvio.CreateCtnLink := True;
	FPluvio.CtnDetail.ResetDBFieldInfo (dbftnone);
	FPluvio.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','RT','TN','TX'],dbftInputOutput);

	// Coeficients culturaux
	// Associés à des stades pour l'année
	FKc := TMasterCtnIrrigation_kc.CreateWithDataset(AOwner);
	FKc.CreateCtnLink := True;

	// Eau initiale bilan
	FIrrigation_cc :=  TCtnIrrigation_cc.CreateWithDataset(AOwner);

	// Croissance ...
	FCroissance_MSRI := TCtnCroissance_MSRI.CreateWithDataset(AOwner);

	// Creation de l'objet de stockage
	FStock := TStockageDonnees.Create;
	FStockPrevi := TStockageDonnees.Create;


	Commentaire := '';
end;
//SL Fin code en développement

destructor TObjBilanCalcul.Destroy;
begin
	FIrrigation.Free;
	FEvapo.Free;
	FPluvio.Free;
	Fkc.Free;
	FIrrigation_cc.Free;

	// Objet de Stockage
  FStock.Free;
  FStockPrevi.Free;

  FCroissance_MSRI.Free;

  inherited Destroy;
end;

procedure TObjBilanCalcul.Reset;
begin
  // Reset
  FIrrigation.ClearAllContent;
  FEvapo.ClearAllContent;
  FPluvio.ClearAllContent;
//  FKc.ClearAllContent;
  FIrrigation_cc.ClearContent;
  FStock.Reset;
  FStockPrevi.Reset;
  FCroissance_MSRI.ClearAllContent;
end;

{ Calcul du bilan hydrique }
procedure TObjBilanCalcul.InternalLoadXML(aChart : TChart);
var
  I : Integer;
// Variables de calcul
  EtpSomDerjour : double;
  NbJourEstimationETutilise : Integer;  // sert à calculer la moyenne des dernières ETR
  EtrSomDerjour : double;
// Objet bilan instantané
  ObjOneStep : TBilanHydrique;
  ObjOneStepCroissance : TBilanCroissance;

begin
  ObjOneStep := TBilanHydrique.Create(VersionIrribet);
  if (UseModelCroissance) then
    begin
      ObjOneStepcroissance := TBilanCroissance.create (objOneStep,VersionPrevibet);
    end;

  try
    // initialisation des commentaires
    fStock.ClearCommentaires;
    fStockPrevi.ClearCommentaires;

    // vide commentaires du graphique :
    ClearComment(aChart);

    // génération des bilans hydriques
    if (UseModelCroissance) then
      begin
        // Transmission paramètres
        ObjOneStepCroissance.K1 := CroissanceK1;
        ObjOneStepCroissance.K3 := CroissanceK3;
        ObjOneStepCroissance.StressThermique_seuil := StressThermique_seuil;
        ObjOneStepCroissance.StressThermique_plancher := StressThermique_plancher;
        ObjOneStepCroissance.StressThermique_coef := StressThermique_coef;

        // Save et Load pour les simulations de croissance
        InternalSaveStockage(fStock, ObjOneStep, ObjOneStepCroissance, nil, NbJourEstimationETutilise, EtrSomDerjour, EtpSomDerjour);
        InternalLoadCroissance(aChart, fStock);
      end
    else
      begin
        // Save et Load pour les bilans hydriques classiques
        InternalSaveStockage(fStock, ObjOneStep, nil, nil, NbJourEstimationETutilise, EtrSomDerjour, EtpSomDerjour);
        InternalLoadStockage(aChart, fStock);
      end;

    if Not(UseModelCroissance) then
      begin
        // Les prévisions BH classiques ...
        InternalSaveStockagePrevi(FStockPrevi, ObjOneStep, NbJourEstimationETutilise, EtrSomDerjour, EtpSomDerjour);
        InternalLoadStockagePrevi(aChart, FStockPrevi);
      end
    else
      begin
        // Prévisions de croissance ...
        // ... désactivées pour l'instant
        InternalSaveStockagePreviCroissance(FStockPrevi, ObjOneStep, PrecipitationIDStation, ETPIDStation);
        InternalLoadStockagePreviCroissance(aChart, FStockPrevi);
      end;

    // Commentaires dans le graphique
    AddComments(aChart,fstock.CommentaireDansGraphique);
    AddComments(aChart,FStockPrevi.CommentaireDansGraphique);

    // Commentaires sous graphique
    Commentaire := fStock.AsString+ fStockPrevi.AsString;

  finally
    ObjOneStep.Free;
    if (UseModelCroissance) then
      begin
        ObjOneStepCroissance.Free;
      end
  end;

  // pour dessiner dans le canvas du chart utiliser l'event on after Draw
  // aChart.Canvas.Sphere(50,50,50,0);
end;

procedure TObjBilanCalcul.InternalLoadXML;
var
  OneStep :  TBilanHydrique;
  OneStepCroissance : TBilanCroissance;
  OneStepCroissance_nostress : TBilanCroissance;

// Variables de calcul
  NbJourEstimationETutilise : Integer;  // sert à calculer la moyenne des dernières ETR
  EtpSomDerjour : double;
  EtrSomDerjour : double;

begin
  OneStep := TBilanHydrique.Create(VersionIrribet);
  try
    if (UseModelCroissance) then
      begin
        OneStepCroissance := TBilanCroissance.Create (OneStep,VersionPrevibet);
        OneStepCroissance_nostress := TBilanCroissance.Create (oneStep,VersionPrevibet);
        // Transmission paramètres
        OneStepCroissance.K1 := CroissanceK1;
        OneStepCroissance.K3 := CroissanceK3;
        OneStepCroissance.StressThermique_seuil := StressThermique_seuil;
        OneStepCroissance.StressThermique_plancher := StressThermique_plancher;
        OneStepCroissance.StressThermique_coef := StressThermique_coef;
        fStock.StockeCommentaires := false;
        fStockPrevi.StockeCommentaires := false;
        // calcul jusqu'a la date du jour de simulation
        InternalSaveStockage(fStock, OneStep, OneStepCroissance, OneStepCroissance_nostress, NbJourEstimationETutilise, EtrSomDerjour, EtpSomDerjour);
        //Ajout du 21/07/2010
        //MSRI := OneStepCroissance.MatiereSeche;
        MatiereSecheCouverture :=  OneStepCroissance.MatiereSeche;
        // prevision avec scenarios climatiques
        InternalSaveStockagePreviCroissance(FStockPrevi, OneStep, PrecipitationIDStation, ETPIDStation);
      end
    else
      InternalSaveStockage(fStock, OneStep, nil, nil, NbJourEstimationETutilise, EtrSomDerjour, EtpSomDerjour);

  finally
    OneStep.Free;
    if (UseModelCroissance) then
       begin
         OneStepCroissance.Free;
         OneStepCroissance_nostress.Free;
       end;
  end;
end;

function TObjBilanCalcul.CalculElongationRacine (OneStep : Tbilanhydrique) : double;
begin
//  Result := OneStep.RU;
  Result := (OneStep.CurrentDate-BetteraveLeveeDate)* k_croissance_racinaire (VersionIrribet);
  if Result <0 then Result := 0;
  
end;

Procedure TObjBilanCalcul.CalculePrevision(AcommentairePrevision : Tstringlist; commentaireConduite : Tstringlist; OneStep : Tbilanhydrique; aChart : Tchart; ObjDetailIrrigation : TCustCtnhecird50; const NbJourEstimationETutilise : integer; EtpSomDerjour : real; EtrSomDerjour : real; AfficheCurrentDate : boolean);
var
 // variables affichage
 // variables commentaires

 // mixte affichage - commentaires
  IrrigationAutorisee : boolean;
  DeclenchementIrrigation : boolean;

 // variables calcul
  EtrMoyDerjour : double;
  EtpMoyDerjour : double;
  DateDebutPrevision : integer;
  DateFinPrevision : integer;
  eaudisponibleDebutSimulation : double;
  NbJourReserves : integer;
  DateDernierTourDeauPrevision : integer;
  TourDeauPendantPrevisions : boolean;
  CurrentDate : integer;
  SommeEtrPrevision : double;
  aStade : integer;
  adouble : double;

begin

  //////////////////////////////////////
  //      Edition des prévisions
  //////////////////////////////////////

  if (not GraphePrevision) and (not CommentairePrevision) then Exit;

  // debut et fin de la prevision
  DateDebutprevision :=  trunc(DateCourante);
  DateFinprevision :=  trunc(DateCourante) + NbJourPrevision - 1;

  // Calcul ETR moyenne des n derniers jours ...
  if (NbJourEstimationETutilise = 0) then exit;
  EtrMoyDerjour := EtrSomDerjour / NbJourEstimationETutilise;
  EtpMoyDerjour := EtpSomDerjour / NbJourEstimationETutilise;

  // Commentaires Prevision
  // a déplacer
  AcommentairePrevision.Add('Prévision d''irrigation à ' +IntToStr(NbJourPrevision)+ ' jours pour la période du ' +FormatDateTime('dd/mm/yy',DateDebutprevision)+ ' au ' +FormatDateTime('dd/mm/yy', DateFinprevision)+ '.');
  AcommentairePrevision.Add('Moyenne des ETP calculée sur les ' +IntToStr(NbJourEstimationETutilise)+ ' derniers jours : ' + FloatToStr(RoundTo(EtpMoyDerjour, -1)) + ' mm.');

  if (EtrMoyDerJour = 0) then exit;

  // Calcul de nb de jour de réserves
  // Méthode raccourcis (on considère etr = cte)
  // mais suffisante pour savoir si on nbjourReserves > 0
   eaudisponibleDebutSimulation := OneStep.Rdisponible - OneStep.RS;
   NbJourReserves := round((eaudisponibleDebutSimulation) / (EtrMoyDerjour));

  // ------------------------
  // Irrigation tout de suite
  // ------------------------
  if (NbJourReserves <= 0) then
     begin
       // L'Irrigation est elle possible à cette date
       IrrigationAutorisee := GetDeclenchementIrrigation(PlageInterdictionIrrigation, DateDebutIrrigation, DateFinIrrigation, DateCourante);

       // utilisation reserves de survie
       if (GraphePrevision AND IrrigationAutorisee) then
          begin
            //Triangle prévision
            CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);

            //Bar prevision
            CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clRed, True);
            SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');

            If (AfficheCurrentDate) then
              begin
                AddValueSerie(aChart,'PointPrevIrr', trunc(DateDebutPrevision), HauteurAffichagetriangle);
                AddValueSerie(aChart,'EauDispoPrevBar', trunc(DateDebutPrevision), OneStep.RU);
                AddValueSerie(aChart,'EauDispoPrevBar', trunc(DateDebutPrevision), 0);
              end;
          end;
       if (CommentairePrevision AND IrrigationAutorisee) then
         begin
           AddComment(aChart,'Il est nécéssaire d''irriguer dès que possible.');
           AcommentairePrevision.Add('Necessité d''irriguer dès que posssible au ' + FormatDateTime('dd/mm/yy', DateDebutPrevision));
         end;
     end;

     // pas plus de prévision ???


  // ------------------------------------
  // irrigation  dans les prochains jours
  // ------------------------------------
  // Affichage des Prévisions
  // pas de déclenchement
  if ( (NbJourReserves > 0) Or Not(IrrigationAutorisee) ) then
     begin
       // date irr ok, conseil
       if GraphePrevision then
          begin
            // Fond de la zone de prévision
            CreateSerie(aChart, 'FondPrevision','','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1', TColor($FFFFFF), True);
            SetAreaSeriesGradient(aChart, 'FondPrevision', TColor($FFFFFF), clLtGray);
            // SetVertAxisSerieCustomAxes(achart,CustomAxisLeft1,'FondPrevision');

            //Bar prevision
            CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');
            // SetVertAxisSerieCustomAxes(achart,CustomAxisLeft1,'EauDispoPrevBar');

            //Triangle prévision
            CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);
            // SetVertAxisSerieCustomAxes(achart,CustomAxisRight1,'PointPrevIrr');

            //courbe prevision
            CreateSerie(aChart, 'EauDispoPrev','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoPrev');
            // SetVertAxisSerieCustomAxes(achart,CustomAxisLeft1,'EauDispoPrev');

            // Tours d'eau prévus
            CreateSerie(aChart, 'IrrigationProgrammee','Irrigation Programmée (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clFuchsia, True);
            HideLegend(aChart, 'IrrigationProgrammee');
            // SetVertAxisSerieCustomAxes(achart,CustomAxisRight1,'IrrigationProgrammee');

            // barre verticale début prévision
            CreateSerie(aChart, 'EauDispoVertBarDebut','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoVertBarDebut');
            AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), OneStep.RU);
            AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), 0);
            // SetVertAxisSerieCustomAxes(achart,CustomAxisLeft1,'FondPrevision');

            // barre verticale fin prévision
            CreateSerie(aChart, 'EauDispoVertBarFin','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoVertBarFin');
            AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), OneStep.RU);
            AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), 0);
            // SetVertAxisSerieCustomAxes(achart,CustomAxisLeft1,'EauDispoVertBarDebut');
          end;

          DeclenchementIrrigation := False;

           // date fin prévision dépend de la présence de tours d'eau programmés ...
           // 1. regarder si tdo programmés
           DateDernierTourDeauPrevision := 0;
           TourDeauPendantPrevisions := False;
           For CurrentDate := DateDebutPrevision to DateFinPrevision do
             begin
               ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
               If (ObjDetailIrrigation <> nil) then
                 begin
                   if (ObjDetailIrrigation.MmEau > 0) then
                    begin
                      // Un tours d'eau trouvé
                      DateDernierTourDeauPrevision := CurrentDate;
                      TourDeauPendantPrevisions := True;
                    end;
                 end;
             end;
             if (DateDernierTourDeauPrevision <> 0) then
               // fstock.commentaireConduite
               commentaireConduite.Add('Date de réalisation du dernier tours d''eau programmé pendant les prévisions : ' + FormatDateTime('dd/mm/yy', DateDernierTourDeauPrevision) +  '.');

           //  2.1 si oui : prévision jusqu'à date de fin, avec déclenchement ap le dernier tdo de dans la période ...
           //  2.2 si non : prévision jusqua'à date de fin

           // -------------------------------------------------------
           // Calcul de la simulation à pendant NbJourPrevision jours
           // -------------------------------------------------------
           SommeEtrPrevision := 0;

           // previsions à partir d'aujourd'hui, pendant NbJourPrevision
           For CurrentDate := DateDebutPrevision to DateFinPrevision do
//           For CurrentDate := trunc(DateCourante + 1 ) to trunc(DateCourante + NbJourPrevision + 1) do
           begin
             // Affichage des points
             If ((CurrentDate >= DateDebutAffichage) And (CurrentDate <= DateFinAffichage)) then
               AfficheCurrentDate := True
             else
               AfficheCurrentDate := False;

             // Tracé des courbes
             If ( (AfficheCurrentDate) AND (GraphePrevision) ) then
               begin
                 // fond prévisions
                 AddValueSerie(aChart,'FondPrevision', trunc(CurrentDate) , OneStep.RU);
                 // Eau disponible
                 AddValueSerie(aChart,'EauDispoPrev', trunc(CurrentDate) , OneStep.Rdisponible);
               end;

             // instanciation du bilan
               // OneStep.ETP := EtrMoyDerjour; // retiré : on travail sur l'ETP
               OneStep.ETP := EtpMoyDerjour;
               OneStep.precipitation := 0;

             // application du Kc si évolution prévue / ex : date de récolte programmée
             aStade := IdStadeBetterave(CurrentDate);
             OneStep.Stadebetterave := aStade;

             // Commentaire si changement de Kc pendant les prévisions
             OneStep.CurrentDate := CurrentDate;
             adouble := GetCoeficientCultural(aStade,CurrentDate, BetteraveSemisDate, BetteraveLeveeDate, BetteraveCouvertureDate);

             if (adouble<> 0) and (OneStep.CoefficientCultural <> adouble) then
               begin
                 OneStep.CoefficientCultural := adouble;
                 AcommentairePrevision.Add('Changement de coefficient cultural pendant les prévisions : au ' + FormatDateTime('dd/mm/yy', CurrentDate) +  ' Kc = ' + floatToStr(OneStep.CoefficientCultural) );
               end;
             
             // un ou des tours d'eau manuel est défini pour cette date
             // pendant les prévisions
             if (TourDeauPendantPrevisions) then
               begin
                 // Récupération des tours d'eau pour ce jour
                 ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
                 If (ObjDetailIrrigation <> nil) then
                   begin
                    OneStep.Irrigation := ObjDetailIrrigation.MmEau;
                    If (AfficheCurrentDate) then
                      begin
                        AddValueSerie(aChart,'IrrigationProgrammee', CurrentDate, OneStep.Irrigation);
                        AddValueSerie(aChart,'PointIrr', CurrentDate, HauteurAffichagetriangle);
                        ShowLegend(aChart, 'IrrigationProgrammee');
                        ShowLegend(aChart, 'PointIrr');
                      end;
                   end;
               end;

             // profondeur enracinement
             OneStep.ElongationRacine := CalculElongationRacine(oneStep);

             // Calcul du modele
             OneStep.Process (OneStep.ObjStockageBilanHydrique);

             // mise de coté de la Somme des Etr
             SommeEtrPrevision := SommeEtrPrevision + OneStep.ETR;

             // irrigation autorisée
             IrrigationAutorisee := GetDeclenchementIrrigation(PlageInterdictionIrrigation, DateDebutIrrigation, DateFinIrrigation, CurrentDate);

             // il est necessaire d'irriguer
             if ( (OneStep.RS >= OneStep.Rdisponible) AND (IrrigationAutorisee)
               AND ( Not(TourDeauPendantPrevisions) AND (CurrentDate > DateDernierTourDeauPrevision) ) AND not(DeclenchementIrrigation) ) then
                  begin
                    NbJourReserves := OneStep.CurrentDate - DateDebutPrevision + 1;

                    DeclenchementIrrigation := True;
                    // Graphique ne représenatant pas l'au ajoutée
                    // OneStep.Irrigation := TourdeauAutoQuantite;
                    if GraphePrevision then
                       begin
                         If ( (AfficheCurrentDate) AND (GraphePrevision) ) then
                           begin
                             AddValueSerie(aChart,'PointPrevIrr', trunc(CurrentDate)+1, HauteurAffichagetriangle);
                             AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate)+1, OneStep.RS*0.95);
                             AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate)+1, 0);
                           end;
                       end;
                    if CommentairePrevision then
                      begin
                        // Commentaire en pied de graphique ...
                        AddComment(aChart, 'Déclenchement de l''irrigation dans ' + IntToStr(NbJourReserves) + ' jours environ sous l''hypothèse d''une stabilité ');
                        AddComment(aChart, 'des conditions météo : pas de nouvelles précipitations et évapotranspiration constante.');
                      end;
                  end;
           end;

           // Réserves suffisantes
           // ou il n'est pas possible d'irriguer (lié aux conttaintes temporelles)
           If ( not(DeclenchementIrrigation) AND (CommentairePrevision) ) then
             begin
               NbJourReserves := round((eaudisponibleDebutSimulation) / (SommeEtrPrevision / NbJourEstimationETutilise));
               AddComment(aChart,'Pas d''irrigation à prévoir pour les '+ IntToStr(NbJourPrevision) + ' prochains jours.');
               // section de commentaires prévision
               AcommentairePrevision.Add('Nombre de jours de réserve au ' + FormatDateTime('dd/mm/yy', DateDebutPrevision) +  ' : ' + IntToStr(NbJourReserves) + ' jours.  (calcul dans l''hypothèse d''une stabilité des conditions météo (ETP = cte), et en l''absence des nouvelles précipitations)');
             end;
         end;

end;

Function TObjBilanCalcul.IdStadeBetterave(value : Tdate) : Integer;
// renvoi du stade à la date Tdate...
begin
  result := 0;
  If (value = 0) then exit;
  If (value < BetteraveSemisDate ) then
    begin
      // Avant semi
      result := 0;
      Exit;
    end
  else
    if ( ( Value >= BetteraveSemisDate ) And ( (value < BetteraveLeveeDate ) Or (BetteraveLeveeDate <= 0)) ) then
      begin
        // [semis, levée[
        result := idltStadeSemis ;
        Exit;
      end
    else
      if ( ( Value >= BetteraveLeveeDate ) And ( (value < BetteraveCouvertureDate) Or (BetteraveCouvertureDate <= 0)) ) then
        begin
          // [levée, couverture[
          result :=idltStadeLevee ;
          Exit;
        end
      else
        If ( ( Value >= BetteraveCouvertureDate ) And ( (value < BetteraveSenescenceDate) Or (BetteraveSenescenceDate <= 0)) ) then
          begin
            // [couverture, "senescence"[
            result := idltStadeCouverture ;
            Exit;
          end
        else
          If ( ( Value >= BetteraveSenescenceDate ) And ( (value < BetteraveRecolteDate) Or (BetteraveRecolteDate <= 0)) ) then
            begin
              // ["senescence", récolte[
              result := idltStadeSenescence ;
              Exit;
            end
          else
            // [récolte, après récolte[
            result := idltStaderecolte;

 // idltStaderecolte = 15122956;

end;

Function TObjBilanCalcul.RechercheMaxSaturationDuSol(Const RuMin, RuMax : Integer; IdStationPluvio, IDStationEvapo : Integer; DateDebutRecherche, DateFinRecherche : TDate ) : double;
// Recherche la première date entre DateDebutRecherche, DateFinRecherche
// en remontant dans le temps ou il ya saturation du sol en eau
// renvoi 0 si pas de date trouvée
// Hypothèse abscence de betterave sur la parcelle
// Période : hiver - début de printemps 
var
  OneStep :  TBilanHydrique;    // a rendre privé à chaque procedure
  CurrentDate, CurrentRu, DateReservePleine, RuReservePleine, RuMaxReservePleine : Integer;
  AYear, AMonth, ADay : Word;

  ObjDetailEvapo  : TCustCtnHECTEO50;
  ObjDetailPluvio : TCustCtnHECTEO50;
  ObjDetailIrrigation : TCustCtnhecird50;

begin
  OneStep :=  TBilanHydrique.Create(VersionIrribet);
  result := 0;
  If (DateFinRecherche < DateDebutRecherche) then Exit;
  // chargement données irrigation
      FPluvio.ChargePeriode := True;
      FPluvio.IDSTATION := IdStationPluvio;
      // Date Debut bilan
      DecodeDate(DateFinRecherche, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FPluvio.ANNEE := AYear;
      FPluvio.MOIS := AMonth;
      FPluvio.JOUR := ADay;
      // Date Fin bilan
      DecodeDate(DateDebutRecherche, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FPluvio.ANNEEFin := AYear;
      FPluvio.MOISFin := AMonth;
      FPluvio.JOURFin := ADay;
      // Chargement
      FPluvio.Load;

  // Chargement donnés Précipitation
      FEvapo.ChargePeriode := True;
      FEvapo.IDSTATION := IDStationEvapo;
      // Date Debut bilan
      DecodeDate(DateFinRecherche, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FEvapo.ANNEE := AYear;
      FEvapo.MOIS := AMonth;
      FEvapo.JOUR := ADay;
      // Date Fin bilan
      DecodeDate(DateDebutRecherche, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FEvapo.ANNEEFin := AYear;
      FEvapo.MOISFin := AMonth;
      FEvapo.JOURFin := ADay;
      // Chargement
      FEvapo.Load;

  RuReservePleine := 0;

  For CurrentRu := RuMin to RuMax Do
    begin
      OneStep.RU := CurrentRu;
      OneStep.Rdisponible := 0;
      OneStep.CoefficientCultural := 0.5;

  //chargement données évaporation
  For Currentdate := Trunc(DateDebutRecherche) downto Trunc(DateFinRecherche) do
  begin
    DecodeDate(CurrentDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }

    ObjDetailPluvio := FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
    If (ObjDetailPluvio <> nil) then
      begin
        OneStep.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      end;

    // Recuperation Evapo de ce jour
    ObjDetailEvapo := FEvapo.ObjectItems[FEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
    If (ObjDetailEvapo <> nil) then
      begin
        OneStep.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      end;

    // profondeur enracinement
    OneStep.ElongationRacine := CalculElongationRacine(oneStep);

    OneStep.Process (nil);

    If (OneStep.RU <= OneStep.Rdisponible) then
      begin
        DateReservePleine := Currentdate;
        RuReservePleine := Trunc(OneStep.Rdisponible);
        Break;
      end;
  end;
  If (Result < RuReservePleine) then
    Result := RuReservePleine;
  end;
  OneStep.Free;
end;

{
Function TObjBilanCalcul.DateCentPourCent(Const aRu : Integer; IdStationPluvio, IDStationEvapo : Integer; DateDebutRecherche, DateFinRecherche : TDate ) : TDate;
// Recherche la première date entre DateDebutRecherche, DateFinRecherche
// en remontant dans le temps ou il ya saturation du sol en eau
// renvoi 0 si pas de date trouvée
// Hypothèse abscence de betterave sur la parcelle
// Période : hiver - début de printemps 
var
 CurrentDate, CurrentRu, DateReservePleine, RuReservePleine, RuMaxReservePleine : Integer;
 AYear, AMonth, ADay : Word;

begin
{  result := 0;
  If (DateFinRecherche > DateDebutRecherche) then Exit;
  // chargement données irrigation
      FPluvio.ChargePeriode := True;
      FPluvio.IDSTATION := IdStationPluvio;
      // Date Debut bilan
      DecodeDate(DateFinRecherche, AYear, AMonth, ADay);
      FPluvio.ANNEE := AYear;
      FPluvio.MOIS := AMonth;
      FPluvio.JOUR := ADay;
      // Date Fin bilan
      DecodeDate(DateDebutRecherche, AYear, AMonth, ADay);
      FPluvio.ANNEEFin := AYear;
      FPluvio.MOISFin := AMonth;
      FPluvio.JOURFin := ADay;
      // Chargement
      FPluvio.Load;

  // Chargement donnés Précipitation
      FEvapo.ChargePeriode := True;
      FEvapo.IDSTATION := IDStationEvapo;
      // Date Debut bilan
      DecodeDate(DateFinRecherche, AYear, AMonth, ADay);
      FEvapo.ANNEE := AYear;
      FEvapo.MOIS := AMonth;
      FEvapo.JOUR := ADay;
      // Date Fin bilan
      DecodeDate(DateDebutRecherche, AYear, AMonth, ADay);
      FEvapo.ANNEEFin := AYear;
      FEvapo.MOISFin := AMonth;
      FEvapo.JOURFin := ADay;
      // Chargement
      FEvapo.Load;

  RuReservePleine := 0;
  
  For CurrentRu := RuMin to RuMax Do
    begin
      OneStep.RU := CurrentRu;
      OneStep.Rdisponible := 0;
      OneStep.CoefficientCultural := 0.5;

  //chargement données évaporation
  For Currentdate := Trunc(DateDebutRecherche) downto Trunc(DateFinRecherche) do
  begin
    DecodeDate(CurrentDate, AYear, AMonth, ADay);

    FDetailPluvio := FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
    If (FDetailPluvio <> nil) then
      begin
        OneStep.precipitation := FDetailPluvio.ValeurDonnee(LRT);
      end;

    // Recuperation Evapo de ce jour
    FDetailEvapo := FEvapo.ObjectItems[FEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
    If (FDetailEvapo <> nil) then
      begin
        OneStep.ETP := FDetailPluvio.ValeurDonnee(LETP);
      end;

    OneStep.Process;

    If (OneStep.RU <= OneStep.Rdisponible) then
      begin
        DateReservePleine := Currentdate;
        RuReservePleine := Trunc(OneStep.Rdisponible);
        Break;
      end;
  end;
  If (Result < RuReservePleine) then
    Result := RuReservePleine;
end; 
end;
}

procedure TObjBilanCalcul.Chart100Pour100(aChart : TChart);
// Recherche de la date de saturation du sol en eau par la méthode des scenari
// sol contenant : 0% -> 100%
var
  OneStep :  TBilanHydrique;    // a rendre privé à chaque procedure
  EtpMoyDerjour : double;
  NbJourreserves : integer;
  AYear, AMonth, ADay: Word;
  CurrentDate : Integer;
  DeclenchementIrrigation : Boolean;
  B1, B2, B3, B4, B5, B6, B7, B8, B9, B10 : TBilanHydrique;
  MoyenneEauDispo, Ecart : double;

  ObjDetailEvapo  : TCustCtnHECTEO50;
  ObjDetailPluvio : TCustCtnHECTEO50;
  ObjDetailIrrigation : TCustCtnhecird50;

const
 NbJourEstimationETP = 5;
 HauteurAffichagetriangle = 3;
 MaxEchellePrecipitationJournaliere = 70;

begin
  OneStep :=  TBilanHydrique.Create(VersionIrribet);
  //Create Bilans
  B1:= TBilanHydrique.Create(VersionIrribet);
  B2:= TBilanHydrique.Create(VersionIrribet);
  B3:= TBilanHydrique.Create(VersionIrribet);
  B4:= TBilanHydrique.Create(VersionIrribet);
  B5:= TBilanHydrique.Create(VersionIrribet);
  B6:= TBilanHydrique.Create(VersionIrribet);
  B7:= TBilanHydrique.Create(VersionIrribet);
  B8:= TBilanHydrique.Create(VersionIrribet);
  B9:= TBilanHydrique.Create(VersionIrribet);
  B10 := TBilanHydrique.Create(VersionIrribet);
  
  // initialise variables de Internal load
  EtpMoyDerjour := 0;
  NbJourreserves := 0;
  
  // initialise chart
  InitBilanHydriqueStyle(aChart);
  aChart.Title.Text.Clear;

    SetTitle(aChart,'Recherche date 100% réserves en eau Ru=');
  //Chart size
  aChart.Width := GraphWidth;
  aChart.Height := GraphHeight;

  // Title / Subtitle
  aChart.SubTitle.Text.Clear;
  aChart.SubTitle.Text.add('Sol avec '+ IntToStr(RU) + ' mm de réserve utile');
  aChart.SubTitle.Text.add('Bilan du : ' + FormatDateTime('dd/mm/yy',DateDebutBilan) + ' au ' + FormatDateTime('dd/mm/yy',DateFinBilan));
  aChart.SubTitle.Text.add('Ce bilan est élaboré à partir de données Météo France');

  // Creation des axes
  // Axe1
  aChart.LeftAxis.Title.Caption := 'Eau disponible (mm)';
  SetColorLeftAxis(aChart,clBlack);
  SetAxisMinMax(aChart.LeftAxis, '0', '0', FloatToStr(RU+1));

  // Axe 2
  aChart.BottomAxis.Title.Caption := 'Axe du temps (jour)';
  SetColorBottomAxis(aChart,clBlack);
  //SetAxisMinMax(aChart.BottomAxis, 'dd/mm', '1/5/2002', '30/09/2002');
  SetAxisMinMax(aChart.BottomAxis, 'dd/mm', FormatDateTime('dd/mm/yy',DateDebutBilan), FormatDateTime('dd/mm/yy',DateFinBilan+NbJourPrevision));

    //datetime date
  // Axe 3
  aChart.RightAxis.Title.Caption := 'Précipitations journalières (mm)';
  SetColorRightAxis(aChart,clBlue);
  SetAxisMinMax(aChart.RightAxis, '0', '0', FloatToStr(MaxEchellePrecipitationJournaliere));

  // Creation des series
  //CreateSerie(aChart, 'RU','chlegende', 'tbarseries', 'BottomAxis', 'RightAxis','dd/mm/yy',clYellow);
  // tAreaSeries
  //procedure CreateSerie(aChart : TChart; const NomSerie, chLegende, NomType, chHoriz, chVert : String; const aColor : TColor; const  XFormatDateTime: Boolean);
  CreateSerie(aChart, 'RU','Réserve utile (mm)','TAreaSeries',  'BottomAxis', 'LeftAxis', clLtGray, True);
  CreateSerie(aChart, 'RS','Réserve de survie (mm)','TAreaSeries',  'BottomAxis', 'LeftAxis',clDkGray, True);
  // tBarSeries
  CreateSerie(aChart, 'Pluie','Précipitations (mm)','TBarSeries',  'BottomAxis', 'RightAxis', clBlue, False);
  CreateSerie(aChart, 'Ecart','Irrigation (mm)','TBarSeries',  'BottomAxis', 'RightAxis', clRed, True);
  // tLineSeries
  CreateSerie(aChart, 'EauDispo1','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clYellow, True);
  CreateSerie(aChart, 'EauDispo2','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clGreen, True);
  CreateSerie(aChart, 'EauDispo3','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clYellow, True);
  CreateSerie(aChart, 'EauDispo4','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clGreen, True);
  CreateSerie(aChart, 'EauDispo5','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clYellow, True);
  CreateSerie(aChart, 'EauDispo6','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clGreen, True);
  CreateSerie(aChart, 'EauDispo7','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clYellow, True);
  CreateSerie(aChart, 'EauDispo8','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clGreen, True);
  CreateSerie(aChart, 'EauDispo9','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clYellow, True);
  CreateSerie(aChart, 'EauDispo10','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'LeftAxis', clGreen, True);
  // TpointSeries
  CreateSerie(aChart, 'PointIrr','Déclenchement irrigation','TPointSeries',  'BottomAxis', 'RightAxis', clYellow, True);
  if self.BetteraveStadeCouvertureAutomatique then
     CreateSerie(aChart, 'PointCouv','Couverture complète du sol prévue','TPointSeries',  'BottomAxis', 'RightAxis', clGreen, True)
   else
     CreateSerie(aChart, 'PointCouv','Couverture complète du sol','TPointSeries',  'BottomAxis', 'RightAxis', clGreen, True);
  CreateSerie(aChart, 'LigneCouv','','TLineSeries', 'BottomAxis', 'RightAxis', clGreen, True);
  SetLineSerieDotStyle(aChart, 'LigneCouv');

  CreateSerie(aChart, 'PointSemis','Semis','TPointSeries',  'BottomAxis', 'RightAxis', clMaroon, True);
  CreateSerie(aChart, 'LigneSemis','','TLineSeries', 'BottomAxis', 'RightAxis', clMaroon, True);
  SetLineSerieDotStyle(aChart, 'LigneSemis');

  CreateSerie(aChart, 'PointLevee','Levée','TPointSeries',  'BottomAxis', 'RightAxis', clMoneyGreen, True);
  CreateSerie(aChart, 'LigneLevee','','TLineSeries', 'BottomAxis', 'RightAxis', clMoneyGreen, True);
  SetLineSerieDotStyle(aChart, 'LigneLevee');

  // Chargement des données
  // Pluvio
  if (PrecipitationAuto) then
    begin
      FPluvio.ChargePeriode := True;
      FPluvio.IDSTATION := PrecipitationIDStation;
      // Date Debut bilan
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FPluvio.ANNEE := AYear;
      FPluvio.MOIS := AMonth;
      FPluvio.JOUR := ADay;

      // Date Fin bilan
      DecodeDate(DateFinBilan, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FPluvio.ANNEEFin := AYear;
      FPluvio.MOISFin := AMonth;
      FPluvio.JOURFin := ADay;

      FPluvio.Load;
    end
  else
    FPluvio.LoadPluvioFromSoap(PrecipitationXML,localDecimalSeparator);

  // Chargement données Evapotranspiration
  if (ETPAuto) then
    begin
      FEvapo.ChargePeriode := True;
      FEvapo.IDSTATION := ETPIDStation;
      // Date Debut bilan
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FEvapo.ANNEE := AYear;
      FEvapo.MOIS := AMonth;
      FEvapo.JOUR := ADay;

      // Date Fin bilan
      DecodeDate(DateFinBilan, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      FEvapo.ANNEEFin := AYear;
      FEvapo.MOISFin := AMonth;
      FEvapo.JOURFin := ADay;

      FEvapo.Load;
    end
  else
    FEvapo.LoadEvapoFromSoap(ETPXml,localDecimalSeparator);

  // Chargement des tours d'eau
  if (TourDeauAuto) then
  FIrrigation.LoadFromSoap(TourDeauXML);


// commentaire source des données ETP / Pluvio
  if (ETPAuto) AND (PrecipitationAuto) then
      AddComment(aChart,'Pluviométrie et évapotranspiration de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],ETPIDStation,AliasDatabaseName))
  else
    if (ETPAuto) then
        AddComment(aChart,'Evapotranspiration de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],ETPIDStation,AliasDatabaseName))
    else
      if (PrecipitationAuto) then
          AddComment(aChart,'Pluviométrie de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],PrecipitationIDStation,AliasDatabaseName));

    B1.Ru := Self.Ru;
    B1.Rdisponible := Self.Ru*0.1;
    B1.InitProcess;

    B2.Ru := Self.Ru;
    B2.Rdisponible := Self.Ru*0.2;
    B2.InitProcess;

    B3.Ru := Self.Ru;
    B3.Rdisponible := Self.Ru*0.3;
    B3.InitProcess;

    B4.Ru := Self.Ru;
    B4.Rdisponible := Self.Ru*0.4;
    B4.InitProcess;

    B5.Ru := Self.Ru;
    B5.Rdisponible := Self.Ru*0.5;
    B5.InitProcess;

    B6.Ru := Self.Ru;
    B6.Rdisponible := Self.Ru*0.6;
    B6.InitProcess;

    B7.Ru := Self.Ru;
    B7.Rdisponible := Self.Ru*0.7;
    B7.InitProcess;

    B8.Ru := Self.Ru;
    B8.Rdisponible := Self.Ru*0.8;
    B8.InitProcess;

    B9.Ru := Self.Ru;
    B9.Rdisponible := Self.Ru*0.9;
    B9.InitProcess;

    B10.Ru := Self.Ru;
    B10.Rdisponible := Self.Ru;
    B10.InitProcess;

    ///////////////////////////////////////////
    //      Balayage Obj Bilan Hydrique      //
    ///////////////////////////////////////////

For CurrentDate := trunc(DateDebutBilan) to trunc(DateFinBilan) do
// balayage des jours de la date de début à la date de fin de bilan
begin
  DecodeDate(CurrentDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }

  // Recuperation Pluvio de ce jour
  ObjDetailPluvio := FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
  If (ObjDetailPluvio <> nil) then
    begin
      //OneStep.precipitation := FDetailPluvio.ValeurDonnee(LRT);
      B1.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B2.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B3.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B4.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B5.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B6.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B7.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B8.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B9.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
      B10.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);

      AddValueSerie(aChart, 'Pluie',  CurrentDate, ObjDetailPluvio.ValeurDonnee(LRT));
    end
  else
    OneStep.precipitation := 0;

  // Recuperation Evapo de ce jour
  ObjDetailEvapo := FEvapo.ObjectItems[FEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
  If (ObjDetailEvapo <> nil) then
    begin
      OneStep.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B1.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B2.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B3.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B4.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B5.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B6.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B7.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B8.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B9.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      B10.ETP := ObjDetailPluvio.ValeurDonnee(LETP);
      //AddValueSerie(aChart, '',  CurrentDate, FDetailEvapo.ValeurDonnee(LRT));
    end
  else
    OneStep.ETP := 0;

      //Irrigation pour de jour
      if not (TourDeauAuto) then
        begin
           // Récupération des tours d'eau pour ce jour
           ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
           If (ObjDetailIrrigation <> nil) then
             begin
               OneStep.Irrigation := ObjDetailIrrigation.MmEau;
               AddValueSerie(aChart,'Irrigation', CurrentDate, OneStep.Irrigation);
               AddValueSerie(aChart,'PointIrr', CurrentDate, HauteurAffichagetriangle);
               ShowLegend(aChart, 'Irrigation');
               ShowLegend(aChart, 'PointIrr');
             end;
        end
      else
        begin
          //si declenchement automatique
          if (OneStep.Rdisponible < OneStep.RS) and
            // Rêgle de déclenchement à améliorer
            (CurrentDate < DateFinIrrigation) then
            begin
              OneStep.Irrigation := TourdeauAutoQuantite;
              AddValueSerie(aChart,'Irrigation', CurrentDate, OneStep.Irrigation);
              AddValueSerie(aChart,'PointIrr', CurrentDate , HauteurAffichagetriangle);
              ShowLegend(aChart, 'Irrigation');
              ShowLegend(aChart, 'PointIrr');
            end;
        end;

      // Couverture du sol
      if (CurrentDate = Trunc(BetteraveCouvertureDate)) then
        begin
          AddValueSerie(aChart,'PointCouv', CurrentDate, HauteurAffichagetriangle);
          AddValueSerie(aChart,'LigneCouv', CurrentDate, 0);
          AddValueSerie(aChart,'LigneCouv', CurrentDate, OneStep.RU);

          AddComment(aChart,'Couverture du sol au '+FormatDateTime('dd/mm/yy',CurrentDate));
        end;

      // Semis
      if (CurrentDate = Trunc(BetteraveSemisDate)) then
        begin
          AddValueSerie(aChart,'PointSemis', CurrentDate, HauteurAffichagetriangle);
          AddValueSerie(aChart,'LigneSemis', CurrentDate, 0);
          AddValueSerie(aChart,'LigneSemis', CurrentDate, OneStep.RU);

          AddComment(aChart,'Semis des betteraves au '+FormatDateTime('dd/mm/yy',CurrentDate));
        end;

      // Levee
      if (CurrentDate = Trunc(BetteraveLeveeDate)) then
        begin
          AddValueSerie(aChart,'PointLevee', CurrentDate, HauteurAffichagetriangle);
          AddValueSerie(aChart,'LigneLevee', CurrentDate, 0);
          AddValueSerie(aChart,'LigneLevee', CurrentDate, OneStep.RU);

          AddComment(aChart,'Levée des betteraves au '+FormatDateTime('dd/mm/yy',CurrentDate));
        end;
      // Envoi du nouveau kc au model

   //   B1.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B2.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B4.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B5.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B6.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B7.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B8.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B9.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);
   //   B10.CoefficientCultural := CalculCoeficientCultural(CurrentDate, BetteraveCouvertureDate, FDateFinKc);

      AddValueSerie(aChart,'EauDispo1', CurrentDate, B1.Rdisponible);
      AddValueSerie(aChart,'EauDispo2', CurrentDate, B2.Rdisponible);
      AddValueSerie(aChart,'EauDispo3', CurrentDate, B3.Rdisponible);
      AddValueSerie(aChart,'EauDispo4', CurrentDate, B4.Rdisponible);
      AddValueSerie(aChart,'EauDispo5', CurrentDate, B5.Rdisponible);
      AddValueSerie(aChart,'EauDispo6', CurrentDate, B6.Rdisponible);
      AddValueSerie(aChart,'EauDispo7', CurrentDate, B7.Rdisponible);
      AddValueSerie(aChart,'EauDispo8', CurrentDate, B8.Rdisponible);
      AddValueSerie(aChart,'EauDispo9', CurrentDate, B9.Rdisponible);
      AddValueSerie(aChart,'EauDispo10', CurrentDate, B10.Rdisponible);

      MoyenneEauDispo := (B1.Rdisponible + B2.Rdisponible + B3.Rdisponible + B4.Rdisponible + B5.Rdisponible + B6.Rdisponible + B7.Rdisponible + B8.Rdisponible  + B9.Rdisponible + B10.Rdisponible)/10;
      Ecart := (MoyenneEauDispo - B1.Rdisponible) * (MoyenneEauDispo - B1.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B2.Rdisponible) * (MoyenneEauDispo - B2.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B3.Rdisponible) * (MoyenneEauDispo - B3.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B4.Rdisponible) * (MoyenneEauDispo - B4.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B5.Rdisponible) * (MoyenneEauDispo - B5.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B6.Rdisponible) * (MoyenneEauDispo - B6.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B7.Rdisponible) * (MoyenneEauDispo - B7.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B8.Rdisponible) * (MoyenneEauDispo - B8.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B9.Rdisponible) * (MoyenneEauDispo - B9.Rdisponible);
      Ecart := Ecart + (MoyenneEauDispo - B10.Rdisponible) * (MoyenneEauDispo - B10.Rdisponible);

      AddValueSerie (aChart,'Ecart', CurrentDate, Ecart / MoyenneEauDispo);

      //AddValueSerie(aChart,'EauDispo', CurrentDate, OneStep.Rdisponible);
      AddValueSerie (aChart,'RU', CurrentDate, B1.RU);
      AddValueSerie (aChart,'RS', CurrentDate, B1.RS);

      // Calcul du model
      OneStep.Process (nil);
      B1.Process (nil);
      B2.Process (nil);
      B3.Process (nil);
      B4.Process (nil);
      B5.Process (nil);
      B6.Process (nil);
      B7.Process (nil);
      B8.Process (nil);
      B9.Process (nil);
      B10.Process (nil);

      // Cumul des n dernières ETP pour prévision
      if (CurrentDate > DateFinBilan-1-NbJourEstimationETP ) then
       EtpMoyDerjour := EtpMoyDerjour + OneStep.etr;
      
end; // fin balayage date

  // Calcul du point pour dernière occurence
  AddValueSerie(aChart,'EauDispo', trunc(DateFinBilan) +1 , OneStep.Rdisponible);
  AddValueSerie (aChart,'RU', trunc(DateFinBilan) +1, OneStep.RU);
  AddValueSerie (aChart,'RS', trunc(DateFinBilan) +1, OneStep.RS);


  //////////////////////////////////////
  //      Edition des prévisions
  //////////////////////////////////////
  if (not(GraphePrevision) and not(CommentairePrevision)) then Exit;


  // Calcul Evapo moyenne
  EtpMoyDerjour := EtpMoyDerjour / NbJourEstimationETP;
  if (EtpMoyDerJour = 0) then exit;

  NbJourReserves := trunc((OneStep.Rdisponible - OneStep.RS)/ EtpMoyDerjour);
 //  Plus d'irrigations possibles
 If (DateFinBilan + 1 + NbJourReserves > DateFinIrrigation) then
   begin
     AddComment(aChart,'Pas d''irrigation après le '+ FormatDateTime('dd/mm/yy',DateFinIrrigation)+ '.');
     Exit;
   end;

 // Réserves suffisantes
 If (NbJourReserves > NbJourPrevision) then
   begin
     AddComment(aChart,'Pas d''irrigation à prévoir pour les '+ IntToStr(NbJourPrevision) + ' prochains jours.');
     Exit;
   end;

  if (NbJourReserves <= 0) then
     begin
       // utilisation reserves de survie
       if GraphePrevision then
          begin
            //Bar prevision
            CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'LeftAxis', clBlack, True);
             SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');
            //Triangle prévision
            CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'RightAxis', clRed, True);
            AddValueSerie(aChart,'PointPrevIrr', DateFinBilan + 1, HauteurAffichagetriangle);
            AddValueSerie(aChart,'EauDispoPrevBar', DateFinBilan + 1, OneStep.Rsurvie);
            AddValueSerie(aChart,'EauDispoPrevBar', DateFinBilan + 1, 0);
          end;

       if CommentairePrevision then
          AddComment(aChart,'Il est nécéssaire d''irriguer dès que possible.');
     end;

  if (NbJourReserves > 0) then
     begin
       // date irr ok, conseil
       if GraphePrevision then
          begin
            //Bar prevision
            CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'LeftAxis', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');
            //Triangle prévision
            CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'RightAxis', clRed, True);
            //courbe prevision
            CreateSerie(aChart, 'EauDispoPrev','','TLineSeries',  'BottomAxis', 'LeftAxis', clBlack, True);
            SetLineSerieDotStyle(aChart, 'EauDispoPrev');

           // Simulation
           For CurrentDate := trunc(DateFinBilan + 1) to trunc(DateFinBilan + NbJourPrevision + 1) do
             // balayage des jours de la date de début à la date de fin de bilan
           begin
             // Tracé des courbes
             AddValueSerie(aChart,'EauDispoPrev', trunc(CurrentDate) , OneStep.Rdisponible);
             AddValueSerie (aChart,'RU', trunc(CurrentDate), OneStep.RU);
             AddValueSerie (aChart,'RS', trunc(CurrentDate), OneStep.RS);

             // instanciation
             OneStep.ETP := EtpMoyDerjour;
             OneStep.precipitation := 0;
             // Calcul du model
             B1.Process (nil);
             B2.Process (nil);
             B3.Process (nil);
             B4.Process (nil);
             B5.Process (nil);
             B6.Process (nil);
             B7.Process (nil);
             B8.Process (nil);
             B9.Process (nil);
             B10.Process (nil);

             if ((OneStep.RS >= OneStep.Rdisponible) and
                  not(DeclenchementIrrigation) ) then
                  begin
                    DeclenchementIrrigation := True;
                    if GraphePrevision then
                       begin
                         AddValueSerie(aChart,'PointPrevIrr', trunc(CurrentDate), HauteurAffichagetriangle);
                         AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), OneStep.RS*0.95);
                         AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), 0);
                       end;
                    if CommentairePrevision then
                      AddComment(aChart,'Déclenchement de l''irrigation dans '+IntToStr( trunc(CurrentDate) -  trunc(DateFinBilan))+' jours environ.');
                  end;
           end;
          end;
     end;

     // libération des bilans
     B1.Free;
     B2.Free;
     B3.Free;
     B4.Free;
     B5.Free;
     B6.Free;
     B7.Free;
     B8.Free;
     B9.Free;
     B10.Free;
  OneStep.Free;
end;

function TObjBilanCalcul.GetRawData: string;
begin
  FStock.DoSort;

  if RawDataFilter <> 0 then
     begin
       fStock.Filter := RawDataFilter;
       fStock.ActiveFilter := true;
     end
   else
     fStock.ActiveFilter := false;

  Result := FStock.AsXML;
end;

function TObjBilanCalcul.GetRawData2: string;
begin
	FStock.DoSort;

	if RawDataFilter <> 0 then
		 begin
			 fStock.Filter := RawDataFilter;
			 fStock.ActiveFilter := true;
		 end
	 else
		 fStock.ActiveFilter := false;

	Result := FStock.AsText;
end;

function TObjBilanCalcul.GetRawData3(id: string): string;
begin
	FStock.DoSort;

	if RawDataFilter <> 0 then
		 begin
			 fStock.Filter := RawDataFilter;
			 fStock.ActiveFilter := true;
		 end
	 else
		 fStock.ActiveFilter := false;

  Result := fStock.GetAsText2 (Id);
end;

function TObjBilanCalcul.GetRawDataPerfbet: string;
begin
	FStock.DoSort;

	if RawDataFilter <> 0 then
		 begin
			 fStock.Filter := RawDataFilter;
			 fStock.ActiveFilter := true;
		 end
	 else
		 fStock.ActiveFilter := false;

  Result := FStock.AsJson;
end;

function TObjBilanCalcul.GetRawDataPrevibet: string;
begin
  FStock.DoSort;

  if RawDataFilter <> 0 then
     begin
       fStockPrevi.Filter := RawDataFilter;
       fStockPrevi.ActiveFilter := true;
     end
   else
     fStockPrevi.ActiveFilter := false;

  Result := FStockPrevi.AsXML;
end;

function TObjBilanCalcul.GetRawDataPrevibet2: string;
begin
  FStock.DoSort;

  if RawDataFilter <> 0 then
     begin
       fStockPrevi.Filter := RawDataFilter;
       fStockPrevi.ActiveFilter := true;
     end
   else
     fStockPrevi.ActiveFilter := false;

  Result := FStockPrevi.Astext;
end;

function TObjBilanCalcul.GetRawDataPrevibet3 (id : string): string;
begin
  FStock.DoSort;

  if RawDataFilter <> 0 then
     begin
       fStockPrevi.Filter := RawDataFilter;
       fStockPrevi.ActiveFilter := true;
     end
   else
     fStockPrevi.ActiveFilter := false;

  Result := FStockPrevi.GetAstext2 (id);
end;

function TObjBilanCalcul.CalculeSommeTemperatureDansNJour(const Datejour: integer; SommeInitiale, Seuil: Double; periode: integer): Integer;
var
  i : integer;
  aDay : word;
  aMonth : word;
  aYear : word;
  ObjDetailPluvio : TCustCtnHECTEO50;
  sommeTemp : double;

begin
 if (SommeInitiale > Seuil) then exit;
 sommeTemp := SommeInitiale;
 for i := Datejour to Datejour+periode-1 do
 begin
   Result := 0;
   DecodeDate(I, AYear, AMonth, ADay);
   ObjDetailPluvio := FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
   If (ObjDetailPluvio <> nil) then
   begin
     if (ObjDetailPluvio.ValeurDonnee(LTemp) > 0) then
       sommeTemp := sommeTemp + ObjDetailPluvio.ValeurDonnee(LTemp);
     if (sommeTemp >= Seuil) then
       begin
         Result := I;
         exit
       end
   end
 end
end;


procedure TObjBilanCalcul.InternalSaveStockage(aStock : TStockageDonnees; OneStep : TBilanHydrique; OneStepCroissance : TBilanCroissance; OneStepCroissance_nostress : TBilanCroissance; var aNbJourEstimationETutilise : integer; var aEtrSomDerjour : double; var aEtpSomDerjour : double);
  // Calcul du bilan hydrique et remplissage de l'objet de stockage
var
  I ,kd,ld: Integer;
  st : String;
  CurrentDate : Integer;
// Variables génération dans les commentaires
  DateUtiliseReserveSurvie : TDate;
  UtiliseReserveSurvie : Boolean;
// Variables de calcul
  CalculeBilanCurrentDate : Boolean;
  AYear : word;
  AMonth : word;
  ADay: Word;
  PluvioManquant : boolean;
  EvapoManquant : Boolean;
  DeclenchementIrrigation : Boolean; // un tours d'eau est déclenché
  stade : Integer;
  adouble : double;
  decalage : integer;


// Objets
  ObjMasterTeo : TMasterCtnHECTEO50;
  ObjDetailEvapo  : TCustCtnHECTEO50;
  ObjDetailPluvio : TCustCtnHECTEO50;
  ObjCustTeo : TCustCtnHECTEO50;
  ObjDetailIrrigation : TCustCtnhecird50;

begin
  // init variables Calcul
  UtiliseReserveSurvie := false;
  DateUtiliseReserveSurvie := 0;
  aNbJourEstimationETutilise := 0;
  aEtpSomDerjour := 0;
  aEtrSomDerjour := 0;
  CalculeBilanCurrentDate := true;

  // pourquoi ?
  if aStock <> nil then
     begin
       AStock.Ru := RU;

  // CommentaireTitre.text := 'Commentaires : ';
  AStock.AddCommentaireTitre('Commentaires : ');
  AStock.AddcommentaireDate('');
  AStock.AddcommentaireDate('- Paramètres de temps -');
  AStock.AddcommentairePlante('');
  AStock.AddcommentairePlante ('- Plante -');
  AStock.AddcommentaireSol('');
  AStock.AddcommentaireSol('- Sol -');
  AStock.AddcommentairePluviometrie('');
  AStock.AddcommentairePluviometrie('- Données de pluviométrie -');
  AStock.AddcommentaireEvapotranspiration('');
  AStock.AddcommentaireEvapotranspiration('- Données d''évapotranspiration -');
  AStock.AddcommentaireTemperature('');
  AStock.AddcommentaireTemperature('- Données de température -');
  AStock.AddcommentaireEvent('');
  AStock.AddcommentaireEvent('- Evénements du bilan hydrique -');
  Astock.AddCommentairePrevision('');
  Astock.AddCommentairePrevision('- Prévisions -');
  AStock.AddcommentaireInitialisation('');
  AStock.AddcommentaireInitialisation('- Initialisation du bilan -');
  end;

  if (UseModelCroissance) then
    begin
      if aStock <> nil then
         begin
           AStock.AddcommentaireCroissance('');
           AStock.AddcommentaireCroissance('- Simulation de la croissance -');
         end;
      (* modification du 16/07/2010:
       retrait de la gestion des paramètres du stress hydrique en fonction de la version de previbet
       on suppose que les paramètres sont renseigner par le client... *)
      //StressHydrique_plancher :=  k_StressHydrique_plancher(VersionPrevibet);
    end;

  // Set Default Values
  If (NbJourPrevision <= 0) then
    NbJourPrevision := 10;

  // Correction date début de bilan avec Irribet v1.00 v1.10
  // valeur 1/3/2003 par défault ...  remplacé par 0
  // pour les graphiques web DestinationFormat = 'web'
  if ( (DestinationFormat = sDestFormClientLeger) AND (DateDebutBilan <> 0) ) then
     DateDebutBilan := 0;

  // 1. Définition date de début de bilan
  // En fonction de la station précipitation
  // de la RU et de l'année

  if (DateDebutBilan = 0) then
    // date de début de bilan non définie
    // recherche de la date d'initialisation
    begin
      if (DateDebutAffichage = 0) then
        // date de début affichage non définie
        FIrrigation_cc.SetIdanneeFromDate(now)
      else
        // initialisation bilan
        FIrrigation_cc.SetIdanneeFromDate(DateDebutAffichage);

      // Recherche date de remplissage
      // FIrrigation_cc.Locate('IDANNEE;IDSTATION;RU',VarArrayOf([FIrrigation_cc.IDAnnee,PrecipitationIDStation,RU]));
      FIrrigation_cc.Ru := RU;
      FIrrigation_cc.IDStation := PrecipitationIDStation;
      FIrrigation_cc.LectureBaseEauInitiale;

      // Affectation à la date de début de bilan
      DateDebutBilan := FIrrigation_cc.DateRemplissage;
      AStock.AddcommentaireInitialisation('Initialisation du bilan hydrique par simulation du remplissage hivernal.');

      // Stockage  date de remplissage
      AStock.Add(FIrrigation_cc.DateRemplissage, sdbhRemplissageInitial, FIrrigation_cc.Remplissage);

      // pb si eau début de bilan reste 0 !!!!!
      // ex : paramètres d'intialisation non def ...
      if (DateDebutBilan = 0) then
        begin
          AStock.AddcommentaireInitialisation('Pb lors de l''initialisation ... Aucune valeur trouvée dans la base');
          exit;
        end;

      // Niveau des réserves à cette date
      if (FIrrigation_cc.Remplissage < 100) then
        begin
          EauDebutBilan := trunc(Ru * FIrrigation_cc.Remplissage /100);
          AStock.AddcommentaireInitialisation('Réserve non remplie à l''initialisation du bilan.');
          AStock.AddcommentaireInitialisation('Au ' + FormatDateTime('dd/mm/yy', FIrrigation_cc.DateRemplissage) + ' la réserve utile contient ' + IntToStr(EauDebutBilan) + ' mm.');
        end
      else
        begin
          EauDebutBilan := Ru;
          AStock.AddCommentaireInitialisation('Au ' + FormatDateTime('dd/mm/yy', FIrrigation_cc.DateRemplissage) + ' la réserve utile du sol est complètement remplie.');
        end
    end
  else
    begin
      // 2. Date de début de bilan définie
      // Aucune action : mode forcé
      // paramètres "date de début de bilan" / "quantité d'eau dans le sol" définis dans le xml
      AStock.AddcommentaireInitialisation('Initialisation du bilan en mode forcé :');
      AStock.AddcommentaireInitialisation('Au ' + FormatDateTime('dd/mm/yy', DateDebutBilan) + ' la réserve utile du sol contient ' + IntToStr(EauDebutBilan) + ' mm.');
    end;

  // Définition date de fin de bilan
  // le 30 septembre de l'année en cours
  If (DateFinBilan = 0) then
    begin
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
      If (AMonth <= 6 ) then
        // Début de bilan en début d'année...
        DateFinBilan := EncodeDate(AYear, MoisFinBHDefault, JourFinBHDefault)
      else
        // debut de bilan en fin de l'année précédente...
        DateFinBilan := EncodeDate(AYear + 1, MoisFinBHDefault, JourFinBHDefault);
    end;

  // Définition date début affichage
  If (DateDebutAffichage = 0) then
        DateDebutAffichage := EncodeDate(Year(DateFinBilan), MoisDebutAffichageDefault, JourDebutAffichageDefault);

  // Définition date fin affichage
  If (DateFinAffichage = 0) then
        DateFinAffichage := EncodeDate(Year(DateFinBilan), MoisFinAffichageDefault, JourFinAffichageDefault);

  // Définition de la période pendant la quelle on irrigue
  if (DateDebutIrrigation = 0) then
        DateDebutIrrigation := EncodeDate(Year(DateFinBilan), MoisDebutIrrigation, JourDebutIrrigation);
  if (DateFinIrrigation = 0) then
        DateFinIrrigation := EncodeDate(Year(DateFinBilan), MoisFinIrrigation, JourFinIrrigation);

  // Vérification Dates
     // ordre de priorité :
     // 1. DateBilan / 2.DateAffichage / 3.DteCourante
  if (DateFinAffichage > DateFinBilan) then
    DateFinAffichage := DateFinBilan;
  if (DateDebutAffichage < DateDebutBilan) then
    DateDebutAffichage := DateDebutBilan;

  // Date courante
  if (DateCourante = 0) then
    DateCourante := Now; // date courante du serveur

  if (DateCourante > DateFinAffichage) then
    DateCourante := DateFinAffichage;
  if (DateCourante < DateDebutAffichage) then
    DateCourante := DateDebutAffichage;
  //AnneeEncours := Year(DateCourante);

  // Commentaires dates :
  AStock.AddCommentaireDate('Date de début de bilan : ' + FormatDateTime('dd/mm/yy', DateDebutBilan));
  AStock.AddCommentaireDate('Date de fin de bilan : ' + FormatDateTime('dd/mm/yy', DateFinBilan));
  AStock.AddCommentaireDate('Date de début d''affichage du bilan : ' + FormatDateTime('dd/mm/yy', DateDebutAffichage));
  AStock.AddCommentaireDate('Date de fin d''affichage du bilan : ' + FormatDateTime('dd/mm/yy', DateFinAffichage));
  // Période irrigation
  AStock.AddcommentaireDate('Irrigation déclenchée entre le '  + FormatDateTime('dd/mm/yy', DateDebutIrrigation)+ ' et le ' + FormatDateTime('dd/mm/yy', DateFinIrrigation));

  // Debut kc à 0.7
  // Chargement année
  FKc.Identobj := 'PAKC' + IntToStr(Campagne);
  // Modeles Kc
  FKc.IDOBJLoc := 1; // Kc variation de transition
   // FKc.IDOBJLoc := 0;
  FKC.Load;
  if fKC.CountElement = 0 then
     begin
       FKc.Identobj := 'PAKC';
       FKC.Load;
     end;

  if (BetteraveSenescenceDate = 0) then
    BetteraveSenescenceDate :=  EncodeDate(Campagne, MoisFinKc, JourFinKc);

  // Chargement des données
  // A ajouter chargement des données de température ...

  // Pluvio
  if (PrecipitationAuto) then
    // chargement des données de pluviométrie à partir de la station de référence
    begin
      FPluvio.ChargePeriode := True;
      FPluvio.IDSTATION := PrecipitationIDStation;
      // Date Debut bilan
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
      FPluvio.ANNEE := AYear;
      FPluvio.MOIS := AMonth;
      FPluvio.JOUR := ADay;
      // Date Fin bilan
      DecodeDate(DateFinBilan, AYear, AMonth, ADay);
      FPluvio.ANNEEFin := AYear;
      FPluvio.MOISFin := AMonth;
      FPluvio.JOURFin := ADay;
      FPluvio.Load;
      AStock.AddCommentairePluviometrie('Données de précipitation du : ' + FormatDateTime('dd/mm/yy', FPluvio.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', FPluvio.DateFin));
      AStock.AddCommentairePluviometrie('Dernière donnée de pluviométrie : ' + FormatDateTime('dd/mm/yy', Fpluvio.DateLastValue(LRT)));
      if (UseModelCroissance) then
        begin
          AStock.AddCommentaireTemperature('Données de température du : ' + FormatDateTime('dd/mm/yy', FPluvio.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', FPluvio.DateFin));
          AStock.AddCommentaireTemperature('Dernière donnée de température : ' + FormatDateTime('dd/mm/yy', Fpluvio.DateLastValue(LTN)));
        end;
    end
  else
    // chargement des données du relevé
    if Not(PrecipitationReleveEtStation) then
      begin
        // chargement des données du relevé seulement
        FPluvio.LoadPluvioFromSoap(PrecipitationXML,localDecimalSeparator);
        // dernière precipitation :
        AStock.AddCommentairePluviometrie ('Dernière valeur de pluviométrie de votre relevé : ' + FormatDateTime('dd/mm/yy', Fpluvio.DateLastValue(LRT)));
      end
    else
    // chargement des données de la station puis des données du relevé
      // Chargement mixte :
      begin
        // chargement des données de la station ...
        FPluvio.ChargePeriode := True;
        FPluvio.IDSTATION := PrecipitationIDStation;
        // Date Debut bilan
        DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
        FPluvio.ANNEE := AYear;
        FPluvio.MOIS := AMonth;
        FPluvio.JOUR := ADay;
        // Dernier jour de chargement :
        if PrecipitationReleveEtStation then
           DecodeDate(PrecipitationDateDebutReleve-1, AYear, AMonth, ADay);
        if PrecipitationRelevePonctuelEtStation then
           DecodeDate(DateFinBilan, AYear, AMonth, ADay);
        FPluvio.ANNEEFin := AYear;
        FPluvio.MOISFin := AMonth;
        FPluvio.JOURFin := ADay;
        FPluvio.Load;

        // insertion des données du relevé ...
        try
          ObjMasterTeo := TMasterCtnHecTeo50.Create(nil);
          ObjMasterTeo.LoadPluvioFromSoap(PrecipitationXML,localDecimalSeparator);

          if PrecipitationReleveEtStation then
             begin
               kd := trunc(PrecipitationDateDebutReleve);
               ld := trunc(ObjMasterTeo.DateLastValue(LRT));
             end;
          if PrecipitationRelevePonctuelEtStation then
             begin
               kd := 0;
               ld := ObjMasterTeo.CountElement-1;
             end;
          For I := kd to ld do
          begin
            ObjDetailPluvio := ObjMasterTeo.ObjectItems[i] as TCustCtnHECTEO50;
            if PrecipitationReleveEtStation then
               begin
                 DecodeDate(ObjDetailPluvio.DateDonnee, AYear, AMonth, ADay);
                 ObjDetailPluvio := ObjMasterTeo.ObjectItems[ObjMasterTeo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
               end;
            If (ObjDetailPluvio <> nil) then
            begin
              ObjCustTeo := fpluvio.ObjectItems[fPluvio.ChercheDetail(ADay,AMonth,aYear)] As TCustCtnHECTEO50;
              if ObjCustTeo= nil then
                 // Insertion du detail dans la liste de données
                 ObjCustTeo := FPluvio.LCreateAndAddCtnObject As TCustCtnHECTEO50;
              ObjCustTeo.RT := ObjDetailPluvio.RT;
              ObjCustTeo.ANNEE := ObjDetailPluvio.ANNEE;
              ObjCustTeo.MOIS := ObjDetailPluvio.MOIS;
              ObjCustTeo.JOUR := ObjDetailPluvio.JOUR;
            end;
          end;
        finally
          ObjMasterTeo.Free;
        end;

        // Commentaires
        // fstock.commentairePluviometrie := AddChaine(fstock.commentairePluviometrie, 'Données de précipitation du : ' + FormatDateTime('dd/mm/yy', FPluvio.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', FPluvio.DateLastValue(LRT)));
        AStock.AddCommentairePluviometrie(' - Utilisation des données de la station du '+ FormatDateTime('dd/mm/yy', DateDebutBilan)+ ' au ' +FormatDateTime('dd/mm/yy', PrecipitationDateDebutReleve-1));
        AStock.AddCommentairePluviometrie(' - Utilisation des données de votre relevé à partir du : ' + FormatDateTime('dd/mm/yy', PrecipitationDateDebutReleve));

      end;

//    Fpluvio.ChercheDetail()

  // Chargement donnés Précipitation
  if (ETPAuto) then
    begin
      FEvapo.ChargePeriode := True;
      FEvapo.IDSTATION := ETPIDStation;
      // Date Debut bilan
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
      FEvapo.ANNEE := AYear;
      FEvapo.MOIS := AMonth;
      FEvapo.JOUR := ADay;

      // Date Fin bilan
      DecodeDate(DateFinBilan, AYear, AMonth, ADay);
      FEvapo.ANNEEFin := AYear;
      FEvapo.MOISFin := AMonth;
      FEvapo.JOURFin := ADay;

      FEvapo.Load;
      // fstock.commentaireEvapotranspiration := AddChaine(fstock.commentaireEvapotranspiration, 'Données d''évapotranspiration du : ' + FormatDateTime('dd/mm/yy', FEvapo.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', FEvapo.DateFin));
      AStock.AddCommentaireEvapotranspiration('Dernière donnée d''évapotranspiration : ' + FormatDateTime('dd/mm/yy', FEvapo.DateLastValue(LETP)));
    end
  else
    if Not(ETPReleveEtStation) then
      begin
        FEvapo.LoadEvapoFromSoap(ETPXml,localDecimalSeparator);
        // commentaire derniere valeur ETP
        FStock.AddCommentaireEvapotranspiration('Dernière valeur d''évapotranspiration de votre relevé : ' + FormatDateTime('dd/mm/yy', FEvapo.DateLastValue(LETP)));
      end
    else
      // Chargement mixte :
      begin
        // chargement des données de la station ...
        FEvapo.ChargePeriode := True;
        FEvapo.IDSTATION := ETPIDStation;
        // Date Debut bilan
        DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
        FEvapo.ANNEE := AYear;
        FEvapo.MOIS := AMonth;
        FEvapo.JOUR := ADay;
        // Dernier jour de chargement :
        DecodeDate(ETPDateDebutReleve-1, AYear, AMonth, ADay);
        FEvapo.ANNEEFin := AYear;
        FEvapo.MOISFin := AMonth;
        FEvapo.JOURFin := ADay;
        FEvapo.Load;

        // insertion des données du relevé ...
        try
          ObjMasterTeo := TMasterCtnHecTeo50.Create(nil);
          ObjMasterTeo.LoadEvapoFromSoap(ETPXml,localDecimalSeparator);

          For I := trunc(ETPDateDebutReleve) to trunc(ObjMasterTeo.DateLastValue(LETP)) do
          begin
            DecodeDate(I, AYear, AMonth, ADay);
            ObjDetailEvapo := ObjMasterTeo.ObjectItems[ObjMasterTeo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
            If (ObjDetailEvapo <> nil) then
               begin
                 // Insertion du detail dans la liste de données
                 ObjCustTeo := FEvapo.LCreateAndAddCtnObject As TCustCtnHECTEO50;
                 ObjCustTeo.ETP := ObjDetailEvapo.ETP;
                 ObjCustTeo.ANNEE := ObjDetailEvapo.ANNEE;
                 ObjCustTeo.MOIS := ObjDetailEvapo.MOIS;
                 ObjCustTeo.JOUR := ObjDetailEvapo.JOUR;
               end;
          end;
        finally
          ObjMasterTeo.Free;
        end;

        // Commentaires
        // fstock.commentaireEvapotranspiration := AddChaine(fstock.commentaireEvapotranspiration, 'Données d''évapotranspiration du : ' + FormatDateTime('dd/mm/yy', FEvapo.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', FEvapo.DateLastValue(LETP)));
        AStock.AddCommentaireEvapotranspiration('Utilisation des données de la station du ' + FormatDateTime('dd/mm/yy', DateDebutBilan)+ ' au ' +FormatDateTime('dd/mm/yy', ETPDateDebutReleve-1));
        AStock.AddCommentaireEvapotranspiration('Utilisation des données de votre relevé à partir du : ' + FormatDateTime('dd/mm/yy', ETPDateDebutReleve));
      end;

  // Chargement des tours d'eau
  if Not(TourDeauAuto) then     //  si TourDeauAuto : pas besoin de xml
     FIrrigation.LoadFromSoap(TourDeauXML);
  // Commentaires tours d'eau
  AStock.AddCommentaireConduite(FIrrigation.Comment);

  // Commentaire source des données ETP / Pluvio
  st := '';
  if (ETPAuto) then
    st := 'Evapotranspiration de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],ETPIDStation,AliasDatabaseName)
  else
    If (ETPReleve <> '') then
      st := 'Nom du relevé d''évapotranspiration : '+ ETPReleve;
  AStock.AddCommentaireEvapotranspiration(st);
  // AddComment(aChart,st);
  AStock.AddCommentaireDansGraphique(st);

  if (PrecipitationAuto) then
    st := 'Pluviométrie de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],PrecipitationIDStation,AliasDatabaseName)
  else
    If (PrecipitationReleve <> '') then
      st := 'Nom du relevé de pluviométrie : '+ PrecipitationReleve;
  AStock.AddCommentairePluviometrie(st);
//  AddComment(aChart,st);
  AStock.AddCommentaireDansGraphique(st);

  if (UseModelCroissance) then
    begin
      st := 'Température de la station : '+ Dictionnaires.IdToLibelle (iddic[diDicStationMeteo],PrecipitationIDStation,AliasDatabaseName);
      AStock.AddCommentaireTemperature(st);
      AStock.AddCommentaireDansGraphique(st);
    end;


  // Vérification de Saisie de la date de levée ...
  // en fonction de la somme de températures
  if ( (BetteraveSemisDate <> 0) and (BetteraveLeveeDate = 0) and not(self.BetteraveStadeLeveeAutomatique) ) then
  begin
    // Calcul somme des températures ...
    // Semis - - - > Levée : 150 °J (pour arriver à 70% de betteraves levées
    if ( DateCourante - BetteraveSemisDate > 30 ) then
      begin
        st := 'Vos betteraves sont semées depuis plus de 30 jours et ne sont toujours pas levées... Avez-vous bien saisi la date de levée ???';
        AStock.AddcommentairePlante(st);
        // AddComment(aChart,'Problème de saisie de la date de levée (cf. ci dessous Commentaires / Plante)');
        AStock.AddCommentaireDansGraphique(st);
      end;
  end;

// Commentaire de description des interdictions d'irrigations :
  // st := 'Il n''y a pas de période d''interdiction d''irrigation des betteraves définie à ce jour.';
  st := '';
  For I:=0 to  PlageInterdictionIrrigation.Count-1 do
  begin
      If ((PlageInterdictionIrrigation.Items[I].DateDebut = 0) and (PlageInterdictionIrrigation.Items[I].DateFin = 0)) then
        st := 'Aucune irrigation autorisée sur betterave pendant toute la durée du bilan.';
      If ((PlageInterdictionIrrigation.Items[I].DateDebut <> 0) and (PlageInterdictionIrrigation.Items[I].DateFin = 0)) then
        st := 'Aucune irrigation n''est autorisée sur betterave à compter du '+ FormatDateTime('dd/mm/yy', PlageInterdictionIrrigation.Items[I].DateDebut)+ ' et jusqu''à nouvel ordre.';
      If ((PlageInterdictionIrrigation.Items[I].DateDebut = 0) and (PlageInterdictionIrrigation.Items[I].DateFin <> 0)) then
        st := 'Aucune irrigation n''est autorisée sur betterave avant le '+ FormatDateTime('dd/mm/yy', PlageInterdictionIrrigation.Items[I].DateFin)+ '.';
      If ((PlageInterdictionIrrigation.Items[I].DateDebut <> 0) and (PlageInterdictionIrrigation.Items[I].DateFin <> 0)) then
        st := 'Aucune irrigation n''est autorisée sur betterave du '+ FormatDateTime('dd/mm/yy', PlageInterdictionIrrigation.Items[I].DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', PlageInterdictionIrrigation.Items[I].DateFin) + '.';
    end;
    if (st <> '') then
      begin
        // AddComment(aChart,st);
        AStock.AddCommentaireDansGraphique(st);
        AStock.AddcommentaireDate(st);
      end;

    ///////////////////////////////////////////
    //      Balayage Obj Bilan Hydrique      //
    ///////////////////////////////////////////

    // affectation de l'objet de stockage à l'objet d'état
    // qui va le remplir tout seul en partie
    OneStep.ObjStockageBilanHydrique :=   FStock;
    if (UseModelCroissance) then
      begin
        OneStepCroissance.ObjStockageBilanHydrique := FStock;
//        OneStep.RapportRURS := self.SeuilStressHydrique; //  self.RapportRURS ;//0.666666666667;
//        OneStep.SeuilStressHydrique := OneStep.RapportRURS;
        OneStep.RapportRURFU := self.RapportRuRfu;
        OneStep.SeuilStressHydrique := StressHydrique_seuil;
        OneStep.PlancherStressHydrique := StressHydrique_plancher; //k_PlancherStressHydrique(VersionPrevibet);
      end
    else
      begin
        OneStep.SeuilStressHydrique := StressHydrique_seuil;
        OneStep.PlancherStressHydrique := StressHydrique_plancher;
      end;

    OneStep.RU := RU;
    OneStep.Rdisponible := EauDebutBilan;
    OneStep.InitProcess;

    // Stockage des stades et dates d'opérations culturales:
    if ( (BetteraveSemisDate <> 0))  then
      OneStep.ObjStockageBilanHydrique.Add(BetteraveSemisDate, sdbhOperation, IdSemis);
    // IdRecolte

    if ( (BetteraveLeveeDate <> 0))   then
       OneStep.ObjStockageBilanHydrique.Add(BetteraveLeveeDate,sdbhStade, idLevee);

    if ( (BetteraveCouvertureDate <> 0))   then
       OneStep.ObjStockageBilanHydrique.Add(BetteraveCouvertureDate,sdbhStade, idCouverture);

    if ( (BetteraveSenescenceDate <> 0))   then
       OneStep.ObjStockageBilanHydrique.Add(BetteraveSenescenceDate,sdbhStade, idSenescence);

    // Commentaires sol
    AStock.AddcommentaireSol('Réserve utile du sol en eau : ' + FloatToStr(OneStep.RU) + ' mm');
    aStock.AddcommentaireSol('Eau disponible en début de bilan : ' + FloatToStr(OneStep.Rdisponible) + ' mm');
    aStock.AddcommentaireSol('Réserve facilement utilisable : '+ FloatToStr(OneStep.RFU)+ ' mm' );
    aStock.AddcommentaireSol('Réserve de survie : '+ FloatToStr(OneStep.RS)+ ' mm' );

    // Stockage remplissage initial
    if (OneStep <> nil)  then
      OneStep.ObjStockageBilanHydrique.Add(DateDebutBilan, sdbhRemplissageInitial, OneStep.Rdisponible);

    // MS à la couverture non définie ...
    if ( (MatiereSecheCouverture = 0) and (UseModelCroissance) ) then
    begin
      // FStock.commentaireCroissance.Add('Debug >> Pas de matière sèche surchargée !');
      // Recherche dans la table Croissance_MSRI
      // à partir de la commune / année / valeur
      DecodeDate(DateDebutBilan, AYear, AMonth, ADay);
      FCroissance_MSRI.IDAnnee := AYear;//  2006;
      FCroissance_MSRI.IDCommune := 0;
      FCroissance_MSRI.Load;
      MatiereSecheCouverture := FCroissance_MSRI.MSRI;
      if ( MatiereSecheCouverture = 0 ) then
        begin
          UseModelCroissance := false;
//          aStock.AddcommentaireCroissance('Debug >> Matière sèche racinaire initiale non definie !');
        end;
    end;

{
    ////////////////////////////////////
             Balayage obj. Meteo
    ////////////////////////////////////
    AMonth := FPluvio.MOIS;
    ADay := FPluvio.JOUR;
    for i:=0 to FPluvio.CountElement -1 do
    begin
      FDetailPluvio := FPluvio.ObjectItems[i] as TCustCtnHECTEO50;
      if (ADay > FDetailPluvio.JOUR) then
        inc(Amonth);
      ADAy := FDetailPluvio.JOUR;
      AddValueSerie(aChart, 'Pluie',  StrToDate(IntToStr(FDetailPluvio.JOUR) + '/' + IntToStr(Amonth) + '/' + IntToStr(FDetailPluvio.ANNEE)), FDetailPluvio.ValeurDonnee(LRT));
    end;
}

    ///////////////////////////////////////////
    //      Balayage Obj Bilan Hydrique      //
    ///////////////////////////////////////////
    ///

  Decalage := 2;
  if DateCourante = trunc(today) then
    Decalage := 2
  else
    decalage := 0;

  For CurrentDate := trunc(DateDebutBilan) to trunc(DateCourante - decalage) do
  // Calcul du bilan hydrique de la date de début de bilan à la date
  // pour laquelle on calcule le bilan ...
  begin

    // Affectation de la date courante à l'objet de stockage
    OneStep.CurrentDate := CurrentDate;

    (*
    If ((CurrentDate >= DateDebutAffichage) And (CurrentDate <= DateFinAffichage)) then
       AfficheCurrentDate := True
     else
       AfficheCurrentDate := False;
    *)

    // Pas de calcul du bilan après la date courante
    // Le bilan est calculé pour cette date
    (*
    If (CurrentDate > DateCourante) then
       CalculeBilanCurrentDate := False;
    *)

    DecodeDate(CurrentDate, AYear, AMonth, ADay);
    // affiche RU / RS de fin bilan à début bilan

     If (CalculeBilanCurrentDate) then
        begin
          // Chargement des variables météo
          // A ajouter chargement des températures

          // Recuperation Pluvio de ce jour
(*
         // ne prend pas en compte le relevé local : a vérifier
          PluvioManquant := not OneStep.ChargePluvio (FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50);
          if PluvioManquant then
             aStock.AddcommentairePluviometrie('Données manquantes de pluviométrie le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
*)


          ObjDetailPluvio := FPluvio.ObjectItems[FPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
          If (ObjDetailPluvio <> nil) then
             begin
               if (ObjDetailPluvio.ValeurDonnee(LRT) < 0) then
                  begin
                    PluvioManquant := True;
                    // commentaire données manquantes :
                    aStock.AddcommentairePluviometrie('Données manquantes de pluviométrie le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                  end
                else
                  begin
                    PluvioManquant := False;
                    OneStep.precipitation := ObjDetailPluvio.ValeurDonnee(LRT);
                    OneStep.TemperatureMoyenne := ObjDetailPluvio.ValeurDonnee(LTEMP);
                    OneStep.TemperatureMaxi := ObjDetailPluvio.ValeurDonnee(LTx);
                    OneStep.TemperatureMini := ObjDetailPluvio.ValeurDonnee(LTn);
                  end;
             end
          else

      If (PrecipitationAuto) then
        // ou mixte et on est avant date relevé ...
        PluvioManquant := True
      else
        begin
          PluvioManquant := False;
          OneStep.precipitation := 0;
          OneStep.TemperatureMoyenne := 0;
          oneStep.TemperatureMaxi := 0;
          OneStep.TemperatureMini := 0;
        end;


    // Recuperation Evapo de ce jour
(*
         // ne prend pas en compte le relevé local : a vérifier
    EvapoManquant := not OneStep.chargeEvapo(FEvapo.ObjectItems[FEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50);
    if EvapoManquant then
       aStock.AddcommentaireEvapotranspiration('Données manquantes d''évapotranspiration le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
*)


    ObjDetailEvapo := FEvapo.ObjectItems[FEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
    If (ObjDetailEvapo <> nil) then
      begin
        if (ObjDetailEvapo.ValeurDonnee(LETP) < 0) then
          begin
            EvapoManquant := True;
            // commentaire données manquantes :
            aStock.AddcommentaireEvapotranspiration('Données manquantes d''évapotranspiration le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
          end
        else
          begin
            EvapoManquant := False;

            // Ecrétage des valeurs hautes d'evapotranspiration :
            //if (ObjDetailEvapo.ValeurDonnee(LETP) < EcretageEvapoSeuilMaxi) then
              OneStep.ETP := ObjDetailEvapo.ValeurDonnee(LETP)
            //else
            //  OneStep.ETP := EcretageEvapoSeuilMaxi;

          end;
      end
    else
      If (ETPAuto) then
        EvapoManquant := True
      else
        begin
          EvapoManquant := False;
          OneStep.ETP  := 0;
        end;


      //Irrigation pour ce jour
      if not (TourDeauAuto) then
        begin
           // Récupération des tours d'eau déinis par l'agriculteur pour ce jour
           ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
           If (ObjDetailIrrigation <> nil) then
             begin
               OneStep.Irrigation := ObjDetailIrrigation.MmEau;
               aStock.AddcommentaireEvent('Le '  + FormatDateTime('dd/mm/yy', CurrentDate) + ' : Irrigation apport de ' + FloatToStr(OneStep.Irrigation) + ' mm.');
             end;
        end
      else
        begin
          // Si declenchement automatique
          // Rêgle de déclenchement à améliorer
          // FDateFinIrrigation ???
          DeclenchementIrrigation := False;
          if (OneStep.Rdisponible < OneStep.RS) then
            begin
              // pour ne pas répéter le commentaire de multiples fois
              if Not(UtiliseReserveSurvie) then
                begin
                  UtiliseReserveSurvie := True;
                  DateUtiliseReserveSurvie := CurrentDate;
                end;

              DeclenchementIrrigation := GetDeclenchementIrrigation(PlageInterdictionIrrigation, DateDebutIrrigation, DateFinIrrigation, CurrentDate)
                  // Pas d'irrigation
                  // commentaire retiré car prend beaucoup de place ...
                  // AddComment(aChart,'Un tours d''eau aurait du être déclenché le '+ FormatDateTime('dd/mm/yy', CurrentDate)+ '. Cependant il est interdit d''irriguer à cette date.')
            end
          else
            begin
              if (UtiliseReserveSurvie) then
                begin
                  // Plage d'utilisation de la RS
                  if (DateUtiliseReserveSurvie = CurrentDate-1) then
                    aStock.AddcommentaireEvent('Le ' + FormatDateTime('dd/mm/yy', DateUtiliseReserveSurvie) + ' : Utilisation des réserves de survie.')
                  else
                    aStock.AddcommentaireEvent('Du ' + FormatDateTime('dd/mm/yy', DateUtiliseReserveSurvie) + ' au ' +  FormatDateTime('dd/mm/yy', CurrentDate-1) + ' : Utilisation des réserves de survie.');
                  UtiliseReserveSurvie := False;
                  DateUtiliseReserveSurvie := 0;
                end;
            end;

          If (DeclenchementIrrigation) then
            begin
              OneStep.Irrigation := TourdeauAutoQuantite;
              // If (AfficheCurrentDate) then
              //   begin
                  aStock.AddcommentaireEvent('Irrigation en mode automatique : apport de ' + FloatToStr(OneStep.Irrigation) + ' mm le ' + FormatDateTime('dd/mm/yy', CurrentDate));
              //   end;
              end;
            end;

      If ( (Not(EvapoManquant) And Not(PluvioManquant))
        Or (OneStep.Irrigation > 0)
        Or (OneStep.precipitation > 0)
        Or (OneStep.TemperatureMoyenne > 0) ) then
        // si tour d'eau déclenché alors on fait le bilan meme si pas d'info météo ...
        // si pluie seule et pas d'etp on fait quand m^me le calcul
        begin
          // Calcul auto des stades à partir des somme de températures
          if (BetteraveSemisDate <> 0) and (currentDate > BetteraveSemisDate) then
             begin
               if (BetteraveLeveeDate = 0) then
                  begin
                    BetteraveLeveeDate := CalculeSommeTemperatureDansNJour(CurrentDate, OneStep.cumulTemperature, BetteraveSeuilLevee, 10);
                    if ( (BetteraveLeveeDate <> 0) and (self.BetteraveStadeLeveeAutomatique) ) then
                       begin
                         // Le stade levée est atteint dans n jours ...
                         OneStep.ObjStockageBilanHydrique.Add(BetteraveLeveeDate, sdbhStade, idLevee);
                         aStock.AddCommentairePrevision('Stade "levée" prévu le : ' + FormatDateTime('dd/mm/yy', BetteraveLeveeDate) + ' (date obtenue par le calcul de la sommes des températures)' )
                       end;
                  end
                else
                  if ( (BetteraveCouvertureDate = 0)  and (self.BetteraveStadeCouvertureAutomatique) ) then
                     begin
                       BetteraveCouvertureDate := CalculeSommeTemperatureDansNJour(CurrentDate, OneStep.cumulTemperature, BetteraveSeuilCouverture, 10);
                       if ( (BetteraveCouvertureDate <> 0) and self.BetteraveStadeCouvertureAutomatique ) then
                          begin
                           // Le stade couverture est atteint dans n jours ...
                            OneStep.ObjStockageBilanHydrique.Add(BetteraveCouvertureDate, sdbhStade, idCouverture);
                            aStock.AddCommentairePrevision('Stade "couverture" prévu le : ' + FormatDateTime('dd/mm/yy', BetteraveCouvertureDate) + ' (date obtenue par le calcul de la sommes des températures)' )
                          end;
                     end;
             end;

          // Envoi du nouveau kc au model
          // Changement de stade de la betterave ...
          if ( Stade <> IdStadeBetterave(CurrentDate) ) then
            begin
              Stade := IdStadeBetterave(CurrentDate);
              aStock.AddcommentairePlante('Au ' + FormatDateTime('dd/mm/yy', CurrentDate) +  ' la betterave est au stade : ' + Dictionnaires.IdToLibelle (iddic[diDicStadeBetterave],Stade,AliasDatabaseName) );
              // dans le cas de la couverture, on peut initialiser
              // la simulation de croissance
              if ( (Stade = idltStadeCouverture) and UseModelCroissance ) then
                begin
                  // Passage au stade couverture
                  OneStepCroissance.MatiereSeche := matieresechecouverture;
                  OneStepCroissance.InitProcess;
                  aStock.AddcommentaireCroissance('Matière sèche à la couverture : ' + floattostr(matieresechecouverture) + ' t/ha');
                end;
            end;

           // Changement de kc ...
          adouble := GetCoeficientCultural(Stade, CurrentDate, BetteraveSemisDate, BetteraveLeveeDate, BetteraveCouvertureDate);
          if ( (adouble <> 0) and (OneStep.CoefficientCultural <> adouble) ) then
              begin
                 OneStep.CoefficientCultural := adouble;
                 // Commentaire
                 aStock.AddcommentairePlante('Changement de coefficient cultural au ' + FormatDateTime('dd/mm/yy', CurrentDate) +  ' ( Kc=' +FloatToStr(adouble) + ' )');
               end;


          // Calcul du modele
          oneStep.Stadebetterave := stade;

          // profondeur enracinement
          OneStep.ElongationRacine := CalculElongationRacine(oneStep);

          OneStep.Process(OneStep.ObjStockageBilanHydrique);
          if ( (UseModelCroissance) and (CurrentDate >= BetteraveCouvertureDate) and (CurrentDate>msriDate)) then
            begin

          // Transmission de paramètres aux simulations de croissance
              // Simulation de la matière sèche après couverture

              // croissance process
              OneStepCroissance.Process (aStock,self.latitude,self.longitude);
              // Journal des calculs pour debug :
              // FStock.commentaireCroissance.Add(FormatDateTime('dd/mm/yy', CurrentDate) + ';'  + floattostr(OneStep.Rdisponible) + ';' +floattostr(OneStepCroissance.StressHydrique)+ ';' + floattostr(OneStepCroissance.Temperature)+ ';' + floattostr(OneStepCroissance.MatiereSecheJour) + ';' + floattostr(OneStepCroissance.MatiereSeche) + ';' + floattostr(OneStepCroissance.CivilPhotoperiode) );
              // Journal des BH / debug :
              // FStock.commentaireCroissance.Add(FormatDateTime('dd/mm/yy', CurrentDate) + ';'  +floattostr(OneStep.precipitation)+ ';' + floattostr(OneStep.ETP)+ ';' + floattostr(OneStep.Rdisponible) + ';' + floattostr(OneStep.PlancherStressHydrique) + ';' + floattostr(OneStep.SeuilStressHydrique)+ ';' + floattostr(OneStep.StressHydrique) );

              // pour dernier jour de calcul de la MSR
              if (CurrentDate = trunc(DateCourante)) then
                 begin
                   aStock.AddCommentaireCroissance('Au ' + FormatDateTime('dd/mm/yy', CurrentDate) + ' la matière sèche racinaire produite est de : ' + FormatFloat('##.#',OneStepCroissance.MatiereSeche) + ' t / ha.' );
                   aStock.AddCommentaireCroissance('Au ' + FormatDateTime('dd/mm/yy', CurrentDate) + ' la matière sèche racinaire produite en l''absence de stress hydrique est de : ' + FormatFloat('##.#',OneStepCroissance.MatiereSecheSansStress) + ' t / ha.' );

                 end
            end;
        end;

      // Evaluation etp moyen
      If ( Not(EvapoManquant) And (CurrentDate > DateCourante-1-NbJourEstimationETP) And (OneStep.ETP <> 0) ) then
         begin
           aEtrSomDerjour := aEtrSomDerjour + OneStep.ETR;
           aEtpSomDerjour := aEtpSomDerjour + OneStep.ETP;
           aNbJourEstimationETutilise := aNbJourEstimationETutilise + 1;
         end;
    end;
  //pour la prevision fréquentiel, MSRcouverture = MSRdernière date de simulation
  if ((UseModelCroissance) and (CurrentDate = trunc(DateCourante - decalage))) then
                begin
                  MatiereSecheCouverture := OneStepCroissance.MatiereSeche;
                end;

  end; // fin balayage date

  // Commentaires :
  Commentaire := aStock.AsString;
end;

procedure TObjBilanCalcul.InternalLoadStockage(aChart: TChart; const aStock: TStockageDonnees);
var
// Variables d'affichage Graphique
  AffichageKc : boolean; // active l'ajout d'un deuxième graphique affichant le Kc
  AfficheCurrentDate : Boolean;
  CustAxisLeft1 : TChartAxis;
  CustAxisLeft2 : TChartAxis;
  CustAxisRight1 : TChartAxis;
  CustAxisRight2 : TChartAxis;
  CustAxisBottom1 : TChartAxis;
  Maxprecipitationjournaliere : integer;

  CurrentDate : integer;
  aDouble : double;

 function AddChaine(MainCH : string; const aCh : string) : STring;
  begin
    if (aCh <> '') then
      result :=  MAinCh + aCh + chr(13)
  end;

begin

  // init variables affichage
  AffichageKc := False;
  Maxprecipitationjournaliere := 70;

  // initialise chart
  If (SystemeDexploitation = OSWinNT) then
    // ajout mention copyright
    InitBilanHydriqueStyle(aChart)
  else
    InitBilanHydriqueStyleSimple(aChart);

  // 1. Génération du graphique à partir l'objet Bilan
  SetTitle(aChart,'IRRIBET - Aide à la conduite de l’irrigation des betteraves sucrières');
  Commentaire := aChart.Title.Text.Text;

  //Chart size
  aChart.Width := GraphWidth;
  aChart.Height := GraphHeight + 50 ;

  // Largeur Marge corrigée pour recentrage
  aChart.MarginLeft := 7; //4
  aChart.MarginRight := 9; //8
  aChart.Width := aChart.Width + aChart.MarginLeft + aChart.MarginRight;

  // Title / Subtitle
  aChart.SubTitle.Text.Clear;
  aChart.SubTitle.Text.add('Bilan hydrique pour la parcelle : ' + ParcelleName);
  aChart.SubTitle.Text.add('Sol avec '+ IntToStr(RU) + ' mm de réserve utile');
  aChart.SubTitle.Text.add('Bilan du : ' + FormatDateTime('dd/mm/yy', DateDebutBilan) + ' au ' + FormatDateTime('dd/mm/yy', DateCourante));
  aChart.SubTitle.Font.Color := clGreen;

  // Commentaire
  Commentaire := AddChaine(Commentaire, aChart.SubTitle.Text.Text);


// -----------------
// Creation des axes
// -----------------

  // Axes "Classiques" :
    // Axe Left
    //
    with aChart.LeftAxis do
    begin
      Automatic := False;
    end;
    // Axe Right
    //
    with aChart.RightAxis do
    begin
      Automatic := False;
    end;
    // Axe Bottom
    aChart.BottomAxis.Title.Caption := 'Axe du temps (jour)';
    SetColorAxis(aChart.BottomAxis, clBlack); // SetColorBottomAxis(aChart,clBlack);
    if leftStr(DateToStr(DateDebutAffichage),5)='01/01' then
       DateDebutAffichage := DateDebutAffichage+1;
    SetAxisMinMax(aChart.BottomAxis, 'dd/mm', DateToStr(DateDebutAffichage-1), DateToStr(DateFinAffichage+1));   // pour affichage barres à la date  DateDebutAffichage, DateFinAffichage
    //SetAxisMinMax(aChart.BottomAxis, 'dd/mm', FormatDateTime('dd/mm/yy', DateDebutAffichage), FormatDateTime('dd/mm/yy', DateFinAffichage));
    // attention au formatage des dates US sur samba

    // Axe custom Haut / Gauche
    CustAxisLeft1 := (aChart.CustomAxes.Add as TChartAxis);
    With CustAxisLeft1 do
    begin
      // Visible := False;
      Automatic := False;
      OtherSide := False;
      StartPosition := 0;
      EndPosition := 70;
      // EndPosition := 100;
      PositionPercent := 0;
      Horizontal := False;
      With Title do
      begin
        Angle := 90;
        Caption := 'Eau disponible (mm)';
        Font.Color := clDkGray;
        Font.Shadow.vertSize := 1;
        Font.Shadow.HorizSize := 0;
        Font.Shadow.Color := clYellow;
        Font.Style := [fsBold];
        Font.InterCharSize := 1;
        Visible := True;
      end;
    end;
    SetCustomAxisAsLeftAxis(achart,CustAxisLeft1);
    SetAxisMinMax(CustAxisLeft1, '0', '0', FloatToStr(RU + (RU/100)));

    // Axe custom Bas / Gauche
    // Création de l'axe dans tous les cas
    CustAxisLeft2 := (aChart.CustomAxes.Add as TChartAxis);
    if (AffichageKc) then
    begin
      // Parametrage que si affichage du kc
      With CustAxisLeft2 do
      begin
        // Masqué pour l'instant ...
        Visible := True;
        Automatic := False;
        OtherSide := False;
        StartPosition := 80;
        EndPosition := 100;
        PositionPercent := 0;
        Horizontal := False;
        CustAxisLeft2.Grid.Visible := True;
        CustAxisLeft2.Grid.Color := clLtGray;

        // mise en forme
        With Title do
        begin
          Angle := 90;
          Caption := 'Kc';
          Font.Shadow.vertSize := 1;
          Font.Shadow.HorizSize := 0;
          //Font.Shadow.Color := clGray;
          //Font.Color := clGreen;
          Font.Style := [fsBold];
          Font.InterCharSize := 1;
        end;
      end;
      SetColorAxis(CustAxisLeft2, clGreen);
      // Chaine formatage des données ne marche pas ...
      SetAxisMinMax(CustAxisLeft2, '#.#', '0', '1');
    end;
    // pas d'affichage des titres axes ...
    SetCustomAxisAsLeftAxis(achart,CustAxisLeft2);

    // Custom Axis Haut / Droit
    CustAxisRight1 := (aChart.CustomAxes.Add as TChartAxis);
    // aChart.RightAxis := CustAxisRight1;
    With CustAxisRight1 do
    begin
      Automatic := False;
      OtherSide := True;
      StartPosition := 0;
      EndPosition := 70;
      PositionPercent := 0;
      Horizontal := False;
      with Title do
      begin
        Angle := 90;
        Caption := 'Précipitations journalières (mm)' + Chr(13) + 'Irrigation (mm)';
        with font do
        begin
          Shadow.vertSize := 1;
          Shadow.HorizSize := 0;
          Shadow.Color := clRed;
          Style := [fsBold];
          InterCharSize := 1;
        end;
      end;
    end;
    SetColorAxis(CustAxisRight1,clBlue);
    SetAxisMinMax(CustAxisRight1, '0', '0', inttostr(MaxPrecipitationJournaliere) );
    SetCustomAxisAsRightAxis(achart,CustAxisRight1);

    // Création axe dans tous les cas
    CustAxisRight2 := (aChart.CustomAxes.Add as TChartAxis);
    // Custom axis Bas / Droit
    if (AffichageKc) then
    begin
      // parametrage que dans le cas de l'affichage du kc ...
      //CustAxisRight2.Visible := False;
      With CustAxisRight2 do
      begin
        Visible := True;
        Automatic := False;
        OtherSide := True;
        StartPosition := 80;
        EndPosition := 100;
        PositionPercent := 0;
        Horizontal := False;
        with Title do
        begin
          Angle := 90;
          Caption := '';
          with font do
          begin
            Shadow.vertSize := 1;
            Shadow.HorizSize := 0;
            Shadow.Color := clGreen;
            Style := [fsBold];
            InterCharSize := 1;
          end;
        end;
      end;

      // mise en forme axes
      CustAxisRight2.Grid.Visible := True;
      CustAxisRight2.Grid.Color := clGreen;
      CustAxisRight2.Grid.Style := psDot;
      CustAxisRight2.MinorGrid.Visible := True;
      CustAxisRight2.MinorGrid.Color := clGreen;
      CustAxisRight2.MinorGrid.Style := psDot;

      SetColorAxis(CustAxisRight2, clGreen);
      SetAxisMinMax(CustAxisRight2, '#,#', '0', '1');
    end;
    // pas d'affichage automatique des légendes d'axes ...
    SetCustomAxisAsRightAxis(achart, CustAxisRight2);

    // Custom Bottom
    CustAxisBottom1 := (aChart.CustomAxes.Add as TChartAxis);
    With CustAxisBottom1 do
    begin
      // Visible := False;
      Automatic := False;
      OtherSide := False;
      // StartPosition := 0;
      // EndPosition := 100;
      PositionPercent := 50;
      Horizontal := True;
      With Title do
      begin
        Angle := 0;
        Caption := '';
        Font.Color := clDkGray;
        Font.Shadow.vertSize := 1;
        Font.Shadow.HorizSize := 0;
        Font.Shadow.Color := clYellow;
        Font.Style := [fsBold];
        Font.InterCharSize := 1;
        Visible := True;
      end;
    end;
// Fin des axes

// initialise les axes
 if (AffichageKc) then
   begin
     // Affichage du kc ...
     // CustAxisLeft2.Visible := True;
   end
 else
   begin
     // Masque les chiffres des axes principaux :
     aChart.RightAxis.Ticks.Visible := False;
     aChart.RightAxis.Labels := False;
     aChart.LeftAxis.Ticks.Visible := False;
     aChart.LeftAxis.Labels := False;

     // Position des axes customs ...
     // pour couvrir la totalité du graph
     CustAxisRight1.EndPosition := 100;
     CustAxisRight1.StartPosition := 0;
     CustAxisLeft1.EndPosition := 100;
     CustAxisLeft1.StartPosition := 0;
   end;

  // Creation des series
  CreateSerie(aChart, 'RU','Réserve utile (mm)','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1', clLtGray, True);
  SetAreaSeriesGradient(aChart, 'RU', clLtGray, clDkGray);

  CreateSerie(aChart, 'RS','Réserve de survie (mm)','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1',clMedGray, True);
  HideLegend(aChart, 'RS');

(*
  CreateSerie(aChart, 'RUS','Réserve de surface (mm)','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1',clWebSalmon, True);
  HideLegend(aChart, 'RUS');
  SetAreaSeriesGradient(aChart, 'RUS', clDkGray,clWebSalmon);
*)

(*
  CreateSerie(aChart, 'RUS','Réserve de surface (mm)','TChartShape',  'BottomAxis', 'CustomAxisLeft1',clSilver, True);
//  HideLegend(aChart, 'RUS');
  SetAreaSeriesGradient(aChart, 'RUS', clDkGray,clSilver);
  SetAreaSeriesBorder(aChart,'RUS',false);
*)

  CreateSerie(aChart, 'RUS','Couche de surface (mm)','TLineSeries',  'BottomAxis', 'CustomAxisLeft1',clDkGray, True);
  SetLineSerieDotStyle(aChart, 'RUS');
  SetLineLinePenWidth(aChart,'RUS',2);

  CreateSerie(aChart, 'RSline','Réserve de survie (mm)','TLineSeries',  'BottomAxis', 'CustomAxisLeft1',clDkGray, True);
  SetLineSerieDotStyle(aChart, 'RSline');
  SetLineLinePenWidth(aChart,'RSline',6);

 // série de prévision
  // Pour affichage en dessous de la RSline

  // Fond de la zone de prévision
  CreateSerie(aChart, 'FondPrevision','','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1', TColor($FFFFFF), True);
  SetAreaSeriesGradient(aChart, 'FondPrevision', TColor($FFFFFF), clLtGray);

  // Barre verticale début prévision
  CreateSerie(aChart, 'EauDispoVertBarDebut','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoVertBarDebut');

  // Barre verticale fin prévision
  CreateSerie(aChart, 'EauDispoVertBarFin','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoVertBarFin');
 // fin série de prévision

  // tBarSeries
  CreateSerie(aChart, 'Pluie','Précipitations journalières (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clBlue, True);
  CreateSerie(aChart, 'Irrigation','Irrigation (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);

  // tLineSeries
  CreateSerie(aChart, 'EauDispo','Eau disponible (mm)','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clYellow, True);
  SetLineLinePenWidth(aChart,'EauDispo',2);

  // epaisseur de trait
  // TpointSeries
  CreateSerie(aChart, 'PointIrr','Déclenchement irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clYellow, True);
  HideLegend(aChart, 'PointIrr');
  HideLegend(aChart, 'Irrigation');

   if (AffichageKc) then
   begin
    // Kc
    CreateSerie(aChart, 'Kc','Coefficient cultural','TLineSeries',  'BottomAxis', 'CustomAxisLeft2', clGreen, True);
    SetLineLinePenWidth(aChart,'Kc',3);
   end;


  // 2. Génération du graphique à partir l'objet stockage

  // Valeurs fixes
  AddValueSerie (aChart,'RSline', Self.DateDebutAffichage, self.RU * (1-self.RapportRURfu) );
  AddValueSerie (aChart,'RSline', self.DateFinAffichage, self.RU * (1-self.RapportRURfu) );

  AddValueSerie (aChart,'RU', Self.DateDebutAffichage, self.RU);
  AddValueSerie (aChart,'RU', Self.DateFinAffichage, self.RU);

  // Couche de surface
  AddValueSerie (aChart,'RUS', Self.DateDebutAffichage, self.RU- self.RUSurface);
  AddValueSerie (aChart,'RUS', Self.DateFinAffichage, self.RU- self.RUSurface);

  // dans boucle de parcours des objets
  // de début affichage à fin affichage
  for CurrentDate := trunc(Self.DateDebutAffichage) to trunc(self.DateFinAffichage) do
  begin

     // Pluviométrie
     aDouble := aStock.Valeur(CurrentDate, sdbhP);
     If (aDouble <> 0) then
       begin
         AddValueSerie (aChart,'Pluie', CurrentDate, aDouble);
       end;

     // Eau disponible
     aDouble := aStock.Valeur(CurrentDate, sdbhEauSol);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'EauDispo', CurrentDate, aDouble);

     if (AffichageKc) then
        begin
          AddValueSerie (aChart,'Kc', CurrentDate, aStock.Valeur(CurrentDate, sdbhKc));
        end;

     // irrigation
     aDouble := aStock.Valeur(CurrentDate, sdbhIrrigation);
     If (aDouble <> 0) then
       begin
         AddValueSerie(aChart,'Irrigation', CurrentDate, aDouble);
         AddValueSerie(aChart,'PointIrr', CurrentDate, HauteurAffichagetriangle);
         ShowLegend(aChart, 'Irrigation');
         ShowLegend(aChart, 'PointIrr');
       end;

     // Stade couverture
     aDouble := aStock.Valeur(CurrentDate, sdbhStade);
     If ( aDouble = idCouverture ) then
     begin
       if self.BetteraveStadeCouvertureAutomatique then
          CreateSerie(aChart, 'PointCouv','Couverture complète du sol prévue','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clGreen, True)
        else
          CreateSerie(aChart, 'PointCouv','Couverture complète du sol','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clGreen, True);
       CreateSerie(aChart, 'LigneCouv','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneCouv');
       AddValueSerie(aChart,'PointCouv', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneCouv', CurrentDate, 0);
       AddValueSerie(aChart,'LigneCouv', CurrentDate, Self.RU);
     end
   else
     // Stade levee
     If ( aDouble = idLevee ) then
     begin
       if self.BetteraveStadeLeveeAutomatique then
          CreateSerie(aChart, 'PointLevee','Levée des betteraves prévue','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clMoneyGreen, True)
        else
          CreateSerie(aChart, 'PointLevee','Levée des betteraves','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clMoneyGreen, True);
       CreateSerie(aChart, 'LigneLevee','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clMoneyGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneLevee');
       AddValueSerie(aChart,'PointLevee', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneLevee', CurrentDate, 0);
       AddValueSerie(aChart,'LigneLevee', CurrentDate, Self.RU);
     end;
     // Semis
//    aDouble := aStock.Valeur(CurrentDate, sdbhOperation);
//     If ( aDouble = idSemis ) then
     If ( self.BetteraveSemisDate = Currentdate ) then
     begin
       CreateSerie(aChart, 'PointSemis','Semis des betteraves','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clMaroon, True);
       CreateSerie(aChart, 'LigneSemis','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clMoneyGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneSemis');
       AddValueSerie(aChart,'PointSemis', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneSemis', CurrentDate, 0);
       AddValueSerie(aChart,'LigneSemis', CurrentDate, Self.RU);
     end;

  end; //fin de la boucle


end;


procedure TObjBilanCalcul.InternalLoadCroissance(aChart: TChart; const aStock: TStockageDonnees);
var
// Variables d'affichage Graphique
  AffichageKc : boolean; // active l'ajout d'un deuxième graphique affichant le Kc
  AfficheCurrentDate : Boolean;
  CustAxisLeft1 : TChartAxis;
  CustAxisLeft2 : TChartAxis;
  CustAxisRight1 : TChartAxis;
  CustAxisRight2 : TChartAxis;
  CustAxisBottom1 : TChartAxis;
  Maxprecipitationjournaliere : integer;

  CurrentDate : integer;
  aDouble : double;

 function AddChaine(MainCH : string; const aCh : string) : STring;
  begin
    if (aCh <> '') then
      result :=  MAinCh + aCh + chr(13)
  end;

begin

  // init variables affichage
  AffichageKc := False;
  Maxprecipitationjournaliere := 70;

  // initialise chart
  If (SystemeDexploitation = OSWinNT) then
    // ajout mention copyright
    InitBilanHydriqueStyle(aChart)
  else
    InitBilanHydriqueStyleSimple(aChart);

  // 1. Génération du graphique à partir l'objet Bilan
  SetTitle(aChart,'PREVIBET - Simulation de la croissance des betteraves');
  Commentaire := aChart.Title.Text.Text;

  //Chart size
  aChart.Width := GraphWidth;
  aChart.Height := GraphHeight + 50 ;

  // Largeur Marge corrigée pour recentrage
  aChart.MarginLeft := 7; //4
  aChart.MarginRight := 9; //8
  aChart.Width := aChart.Width + aChart.MarginLeft + aChart.MarginRight;

  // Title / Subtitle
  aChart.SubTitle.Text.Clear;
//  aChart.SubTitle.Text.add('Bilan hydrique pour la parcelle : ' + ParcelleName);
//  aChart.SubTitle.Text.add('Sol avec '+ IntToStr(RU) + ' mm de réserve utile');
//  aChart.SubTitle.Text.add('Bilan du : ' + FormatDateTime('dd/mm/yy', DateDebutBilan) + ' au ' + FormatDateTime('dd/mm/yy', DateCourante));
//  aChart.SubTitle.Font.Color := clGreen;

  // Commentaire
//  Comment := AddChaine(Comment, aChart.SubTitle.Text.Text);


// -----------------
// Creation des axes
// -----------------

  // Axes "Classiques" :
    // Axe Left
    //
    with aChart.LeftAxis do
    begin
      Automatic := False;
    end;
    // Axe Right
    //
    with aChart.RightAxis do
    begin
      Automatic := False;
    end;
    // Axe Bottom
    aChart.BottomAxis.Title.Caption := 'Axe du temps (jour)';
    SetColorAxis(aChart.BottomAxis, clBlack); // SetColorBottomAxis(aChart,clBlack);
    SetAxisMinMax(aChart.BottomAxis, 'dd/mm', DateToStr(DateDebutAffichage-1), DateToStr(DateFinAffichage+1));   // pour affichage barres à la date  DateDebutAffichage, DateFinAffichage
    //SetAxisMinMax(aChart.BottomAxis, 'dd/mm', FormatDateTime('dd/mm/yy', DateDebutAffichage), FormatDateTime('dd/mm/yy', DateFinAffichage));
    // attention au formatage des dates US sur samba

    // Axe custom Haut / Gauche
    CustAxisLeft1 := (aChart.CustomAxes.Add as TChartAxis);
    With CustAxisLeft1 do
    begin
      // Visible := False;
      Automatic := False;
      OtherSide := False;
      StartPosition := 0;
      EndPosition := 100;
      // EndPosition := 100;
      PositionPercent := 0;
      Horizontal := False;
      With Title do
      begin
        Angle := 90;
        Caption := 'Indice de stress hydrique (%)';
        Font.Color := clDkGray;
        Font.Shadow.vertSize := 1;
        Font.Shadow.HorizSize := 0;
        Font.Shadow.Color := clYellow;
        Font.Style := [fsBold];
        Font.InterCharSize := 1;
        Visible := True;
      end;
    end;
    SetCustomAxisAsLeftAxis(achart,CustAxisLeft1);
    SetAxisMinMax(CustAxisLeft1, '0', '0', '100');

    // Axe custom Bas / Gauche
    // Création de l'axe dans tous les cas
    CustAxisLeft2 := (aChart.CustomAxes.Add as TChartAxis);
    if (AffichageKc) then
    begin
      // Parametrage que si affichage du kc
      With CustAxisLeft2 do
      begin
        // Masqué pour l'instant ...
        Visible := True;
        Automatic := False;
        OtherSide := False;
        StartPosition := 80;
        EndPosition := 100;
        PositionPercent := 0;
        Horizontal := False;
        CustAxisLeft2.Grid.Visible := True;
        CustAxisLeft2.Grid.Color := clLtGray;

        // mise en forme
        With Title do
        begin
          Angle := 90;
          Caption := 'Kc';
          Font.Shadow.vertSize := 1;
          Font.Shadow.HorizSize := 0;
          //Font.Shadow.Color := clGray;
          //Font.Color := clGreen;
          Font.Style := [fsBold];
          Font.InterCharSize := 1;
        end;
      end;
      SetColorAxis(CustAxisLeft2, clGreen);
      // Chaine formatage des données ne marche pas ...
      SetAxisMinMax(CustAxisLeft2, '#.#', '0', '1');
    end;
    // pas d'affichage des titres axes ...
    SetCustomAxisAsLeftAxis(achart,CustAxisLeft2);

    // Custom Axis Haut / Droit
    CustAxisRight1 := (aChart.CustomAxes.Add as TChartAxis);
    // aChart.RightAxis := CustAxisRight1;
    With CustAxisRight1 do
    begin
      Automatic := False;
      OtherSide := True;
      StartPosition := 0;
      EndPosition := 70;
      PositionPercent := 0;
      Horizontal := False;
      with Title do
      begin
        Angle := 90;
        Caption := 'Matière sèche racinaire produite (t / ha)';
        with font do
        begin
          Shadow.vertSize := 1;
          Shadow.HorizSize := 0;
          Shadow.Color := clRed;
          Style := [fsBold];
          InterCharSize := 1;
        end;
      end;
    end;
    SetColorAxis(CustAxisRight1,clBlue);
    SetAxisMinMax(CustAxisRight1, '0', '0', '50' );
    SetCustomAxisAsRightAxis(achart,CustAxisRight1);

    // Création axe dans tous les cas
    CustAxisRight2 := (aChart.CustomAxes.Add as TChartAxis);
    // Custom axis Bas / Droit
    if (AffichageKc) then
    begin
      // parametrage que dans le cas de l'affichage du kc ...
      //CustAxisRight2.Visible := False;
      With CustAxisRight2 do
      begin
        Visible := True;
        Automatic := False;
        OtherSide := True;
        StartPosition := 80;
        EndPosition := 100;
        PositionPercent := 0;
        Horizontal := False;
        with Title do
        begin
          Angle := 90;
          Caption := '';
          with font do
          begin
            Shadow.vertSize := 1;
            Shadow.HorizSize := 0;
            Shadow.Color := clGreen;
            Style := [fsBold];
            InterCharSize := 1;
          end;
        end;
      end;

      // mise en forme axes
      CustAxisRight2.Grid.Visible := True;
      CustAxisRight2.Grid.Color := clGreen;
      CustAxisRight2.Grid.Style := psDot;
      CustAxisRight2.MinorGrid.Visible := True;
      CustAxisRight2.MinorGrid.Color := clGreen;
      CustAxisRight2.MinorGrid.Style := psDot;

      SetColorAxis(CustAxisRight2, clGreen);
      SetAxisMinMax(CustAxisRight2, '#,#', '0', '1');
    end;
    // pas d'affichage automatique des légendes d'axes ...
    SetCustomAxisAsRightAxis(achart, CustAxisRight2);

    // Custom Bottom
    CustAxisBottom1 := (aChart.CustomAxes.Add as TChartAxis);
    With CustAxisBottom1 do
    begin
      // Visible := False;
      Automatic := False;
      OtherSide := False;
      // StartPosition := 0;
      // EndPosition := 100;
      PositionPercent := 50;
      Horizontal := True;
      With Title do
      begin
        Angle := 0;
        Caption := '';
        Font.Color := clDkGray;
        Font.Shadow.vertSize := 1;
        Font.Shadow.HorizSize := 0;
        Font.Shadow.Color := clYellow;
        Font.Style := [fsBold];
        Font.InterCharSize := 1;
        Visible := True;
      end;
    end;
// Fin des axes

// initialise les axes
 if (AffichageKc) then
   begin
     // Affichage du kc ...
     // CustAxisLeft2.Visible := True;
   end
 else
   begin
     // Masque les chiffres des axes principaux :
     aChart.RightAxis.Ticks.Visible := False;
     aChart.RightAxis.Labels := False;
     aChart.LeftAxis.Ticks.Visible := False;
     aChart.LeftAxis.Labels := False;

     // Position des axes customs ...
     // pour couvrir la totalité du graph
     CustAxisRight1.EndPosition := 100;
     CustAxisRight1.StartPosition := 0;
     CustAxisLeft1.EndPosition := 100;
     CustAxisLeft1.StartPosition := 0;
   end;

  // Creation des series
(*
  CreateSerie(aChart, 'RU','Réserve utile (mm)','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1', clLtGray, True);
  SetAreaSeriesGradient(aChart, 'RU', clLtGray, clDkGray);

  CreateSerie(aChart, 'RS','Réserve de survie (mm)','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1',clMedGray, True);
  HideLegend(aChart, 'RS');
*)

(*
  CreateSerie(aChart, 'RUS','Réserve de surface (mm)','TChartShape',  'BottomAxis', 'CustomAxisLeft1',clSilver, True);
//  HideLegend(aChart, 'RUS');
  SetAreaSeriesGradient(aChart, 'RUS', clDkGray,clSilver);
*)

// Ligne de la réserve de survie
//  CreateSerie(aChart, 'RSline','Réserve de survie (mm)','TLineSeries',  'BottomAxis', 'CustomAxisLeft1',clDkGray, True);
//  SetLineSerieDotStyle(aChart, 'RSline');
//  SetLineLinePenWidth(aChart,'RSline',6);

 // série de prévision
  // Pour affichage en dessous de la RSline

  // Fond de la zone de prévision
  CreateSerie(aChart, 'FondPrevision','','TAreaSeries',  'BottomAxis', 'CustomAxisLeft1', TColor($FFFFFF), True);
  SetAreaSeriesGradient(aChart, 'FondPrevision', TColor($FFFFFF), clLtGray);
  AddValueSerie (aChart,'FondPrevision', Self.DateDebutAffichage, 100);
  AddValueSerie (aChart,'FondPrevision', Self.DateFinAffichage, 100);

(*
  // Barre verticale début prévision
  CreateSerie(aChart, 'EauDispoVertBarDebut','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoVertBarDebut');

  // Barre verticale fin prévision
  CreateSerie(aChart, 'EauDispoVertBarFin','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoVertBarFin');
 // fin série de prévision
*)

  // tBarSeries
  CreateSerie(aChart, 'Pluie','Précipitations journalières (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clBlue, True);
  CreateSerie(aChart, 'Irrigation','Irrigation (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);

  // tLineSeries
  CreateSerie(aChart, 'IS','Indice de stress hydrique (%)','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clYellow, True);
  SetLineLinePenWidth(aChart,'IS',2);
  // tLineSeries
  CreateSerie(aChart, 'MS','Matière sèche racinaire produite (t / ha) avec stress hydrique','TLineSeries',  'BottomAxis', 'CustomAxisRight1', clBlack, True);
  SetLineLinePenWidth(aChart,'MS',2);
  // tLineSeries
  CreateSerie(aChart, 'MSNS','Matière sèche racinaire produite (t / ha) sans stress hydrique','TLineSeries',  'BottomAxis', 'CustomAxisRight1', clBlack, True);
  SetLineLinePenWidth(aChart,'MSNS',2);
  SetLineSerieDotStyle(aChart, 'MSNS');

  // epaisseur de trait
  // TpointSeries
  CreateSerie(aChart, 'PointIrr','Déclenchement irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clYellow, True);
  HideLegend(aChart, 'PointIrr');
  HideLegend(aChart, 'Irrigation');

   if (AffichageKc) then
   begin
    // Kc
    CreateSerie(aChart, 'Kc','Coefficient cultural','TLineSeries',  'BottomAxis', 'CustomAxisLeft2', clGreen, True);
    SetLineLinePenWidth(aChart,'Kc',3);
   end;


  // 2. Génération du graphique à partir l'objet stockage

  // Valeurs fixes
(*
  AddValueSerie (aChart,'RSline', Self.DateDebutAffichage, self.RU * (1-self.RapportRURS) );
  AddValueSerie (aChart,'RSline', self.DateFinAffichage, self.RU * (1-self.RapportRURS) );

  AddValueSerie (aChart,'RU', Self.DateDebutAffichage, self.RU);
  AddValueSerie (aChart,'RU', Self.DateFinAffichage, self.RU);
*)

  // dans boucle de parcours des objets
  // de début affichage à fin affichage
  for CurrentDate := trunc(Self.DateDebutAffichage) to trunc(self.DateFinAffichage) do
  begin

     // Pluviométrie
(*
     aDouble := aStock.Valeur(CurrentDate, sdbhP);
     If (aDouble <> 0) then
       begin
         AddValueSerie (aChart,'Pluie', CurrentDate, aDouble);
       end;
*)

     // Indice se stress
     aDouble := ( aStock.Valeur(CurrentDate, sdbhStressHydrique) * 100);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'IS', CurrentDate, aDouble);

     if (AffichageKc) then
        begin
          AddValueSerie (aChart,'Kc', CurrentDate, aStock.Valeur(CurrentDate, sdbhKc)*20);
        end;

     // MS produite avec sress
     aDouble := aStock.Valeur(CurrentDate, sdbhMatiereSeche);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'MS', CurrentDate, aDouble);
     // MS sans stress
     aDouble := aStock.Valeur(CurrentDate, sdbhMatiereSeche_nostress);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'MSNS', CurrentDate, aDouble);

     // Pluviométrie
(*
     aDouble := aStock.Valeur(CurrentDate, sdbhP);
     If (aDouble <> 0) then
       begin
         AddValueSerie (aChart,'Pluie', CurrentDate, aDouble);
       end;
*)

     // Eau disponible
(*
     aDouble := aStock.Valeur(CurrentDate, sdbhEauSol);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'EauDispo', CurrentDate, aDouble);
*)

     // irrigation
     aDouble := aStock.Valeur(CurrentDate, sdbhIrrigation);
     If (aDouble <> 0) then
       begin
         AddValueSerie(aChart,'Irrigation', CurrentDate, aDouble);
         AddValueSerie(aChart,'PointIrr', CurrentDate, HauteurAffichagetriangle);
         ShowLegend(aChart, 'Irrigation');
         ShowLegend(aChart, 'PointIrr');
       end;

     // Stade couverture
     aDouble := aStock.Valeur(CurrentDate, sdbhStade);
     If ( trunc(aDouble) = idCouverture ) then
     begin
       if self.BetteraveStadeCouvertureAutomatique then
          CreateSerie(aChart, 'PointCouv','Couverture complète du sol prévue','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clGreen, True)
        else
       CreateSerie(aChart, 'PointCouv','Couverture complète du sol','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clGreen, True);
       CreateSerie(aChart, 'LigneCouv','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneCouv');
       AddValueSerie(aChart,'PointCouv', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneCouv', CurrentDate, 0);
       AddValueSerie(aChart,'LigneCouv', CurrentDate, Self.RU);
     end
   else
     // Stade levee
     If ( trunc(aDouble) = idLevee ) then
     begin
       CreateSerie(aChart, 'PointLevee','Levée des betteraves','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clMoneyGreen, True);
       CreateSerie(aChart, 'LigneLevee','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clMoneyGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneLevee');
       AddValueSerie(aChart,'PointLevee', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneLevee', CurrentDate, 0);
       AddValueSerie(aChart,'LigneLevee', CurrentDate, Self.RU);
     end;

     // Semis
//     aDouble := aStock.Valeur(CurrentDate, sdbhOperation);
//     If ( trunc(aDouble) = idSemis ) then
     If ( self.BetteraveSemisDate = Currentdate ) then
     begin
       CreateSerie(aChart, 'PointSemis','Semis des betteraves','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clMaroon, True);
       CreateSerie(aChart, 'LigneSemis','','TLineSeries', 'BottomAxis', 'CustomAxisLeft1', clMoneyGreen, True);
       SetLineSerieDotStyle(aChart, 'LigneSemis');
       AddValueSerie(aChart,'PointSemis', CurrentDate, HauteurAffichagetriangle);
       AddValueSerie(aChart,'LigneSemis', CurrentDate, 0);
       AddValueSerie(aChart,'LigneSemis', CurrentDate, Self.RU);
     end;
   end;

end;

{Fonction de calcul de la prevision }
procedure TObjBilanCalcul.InternalSaveStockagePrevi(aStock : TStockageDonnees; OneStep : TBilanHydrique; const NbJourEstimationETutilise : integer; const EtrSomDerjour : double; const EtpSomDerjour : double);
var
 // variables affichage
 // variables commentaires

 // mixte affichage - commentaires
  IrrigationAutorisee : boolean;
  DeclenchementIrrigation : boolean;

 // variables calcul
  EtrMoyDerjour : double;
  EtpMoyDerjour : double;
  DateDebutPrevision : integer;
  DateFinPrevision : integer;
  NbJourReserves : integer;
  //DateDernierTourDeauPrevision : integer;
  NbTourDeauAgri : Integer;
  CurrentDate : integer;
  SommeEtrPrevision : double;
  aStade : integer;
  adouble : double;
  eaudisponibleDebutSimulation : double;

  ObjDetailIrrigation : TCustCtnhecird50;


begin
  eaudisponibleDebutSimulation := OneStep.Rdisponible;
  NbTourdeauAgri := 0;

  //////////////////////////////////////
  //      Edition des prévisions
  //////////////////////////////////////

  // debut et fin de la prevision
  DateDebutprevision :=  trunc(DateCourante) -1;
  DateFinprevision :=  trunc(DateCourante) + NbJourPrevision - 2;

  // Calcul ETR moyenne des n derniers jours ...
  if (NbJourEstimationETutilise = 0) then
    begin
      FStockPrevi.AddCommentairePrevision('Vos données d''évapotranspiration ne nous permettent pas de réaliser de prévisions.');
      exit;
    end;

  EtrMoyDerjour := EtrSomDerjour / NbJourEstimationETutilise;
  EtpMoyDerjour := EtpSomDerjour / NbJourEstimationETutilise;

  // Commentaires Prevision
  if ( CommentairePrevision ) then
    begin
      FStockPrevi.AddCommentairePrevision('Prévision d''irrigation à ' +IntToStr(NbJourPrevision)+ ' jours pour la période du ' +FormatDateTime('dd/mm/yy',DateDebutprevision)+ ' au ' +FormatDateTime('dd/mm/yy', DateFinprevision)+ '.');
      FStockPrevi.AddCommentairePrevision('Moyenne des ETP calculée sur les ' +IntToStr(NbJourEstimationETutilise)+ ' derniers jours : ' + FloatToStr(RoundTo(EtpMoyDerjour, -1)) + ' mm.');
    end;

  if (EtrMoyDerJour = 0) then exit;

  // Calcul de nb de jour de réserves
  // Méthode raccourcis (on considère etr = cte)
  // mais suffisante pour savoir si on nbjourReserves > 0
  // COrrection 23/8/2005 pb évaluation eau restante ...
   NbJourReserves := round((OneStep.Rdisponible - OneStep.RS) / (EtrMoyDerjour));

  // ------------------------
  // Irrigation immédiate
  // ------------------------
  if (NbJourReserves <= 0) then
     begin
       // L'Irrigation est elle possible à cette date
       IrrigationAutorisee := GetDeclenchementIrrigation(PlageInterdictionIrrigation, DateDebutIrrigation, DateFinIrrigation, DateCourante);

       // utilisation reserves de survie
       if (IrrigationAutorisee) then
          begin
            // Prevision irrigation :
            // Cette valeur doit être <> 0
            aStock.Add(trunc(DateDebutPrevision), sdbhIrrigation, -99);
            if ( CommentairePrevision ) then
            begin
              FStockPrevi.AddCommentaireDansGraphique('Il est nécéssaire d''irriguer dès que possible.');
              FStockPrevi.AddCommentairePrevision('Necessité d''irriguer dès que posssible au ' + FormatDateTime('dd/mm/yy', DateDebutPrevision));
            end;
          end;
     end;

  // ------------------------------------
  // irrigation  dans les prochains jours
  // ------------------------------------

  // pour ne prévoir qu'une seule fois une irrigation
  DeclenchementIrrigation := False;

  // -------------------------------------------------------
  // Calcul de la simulation à pendant NbJourPrevision jours
  // -------------------------------------------------------

  // previsions à partir d'aujourd'hui, pendant NbJourPrevision
  For CurrentDate := DateDebutPrevision to DateFinPrevision do
    begin
      aStock.Add(trunc(CurrentDate), sdbhEauSol, OneStep.Rdisponible);

      // instanciation du bilan
      OneStep.ETP := EtpMoyDerjour;
      OneStep.precipitation := 0;

      // application du Kc si évolution prévue / ex : date de récolte programmée
      aStade := IdStadeBetterave(CurrentDate);
      oneStep.Stadebetterave := aStade;
      
      // Commentaire si changement de Kc pendant les prévisions
      OneStep.CurrentDate := CurrentDate;
      adouble := GetCoeficientCultural(aStade,CurrentDate, BetteraveSemisDate, BetteraveLeveeDate, BetteraveCouvertureDate);

      if (adouble <> 0) and (OneStep.CoefficientCultural <> adouble) then
      begin
        OneStep.CoefficientCultural := adouble;
        if ( CommentairePrevision ) then
          begin
            FStockPrevi.AddCommentairePrevision('Changement de coefficient cultural pendant les prévisions : au ' + FormatDateTime('dd/mm/yy', CurrentDate) +  ' Kc = ' + floatToStr(OneStep.CoefficientCultural) );
          end;
      end;

      // Récupération des tours d'eau pour ce jour
      ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
      If (ObjDetailIrrigation <> nil) then
        begin
          OneStep.Irrigation := ObjDetailIrrigation.MmEau;
          // stockage tours d'eau prevu par l'agriculteur
          aStock.Add(trunc(CurrentDate), sdbhIrrigationPrevuAgriculteur, ObjDetailIrrigation.MmEau);
          FStockPrevi.AddCommentairePrevision('Le '  + FormatDateTime('dd/mm/yy', CurrentDate) + ' : Irrigation programmée pendant les prévisions apport de ' + FloatToStr(ObjDetailIrrigation.MmEau) + ' mm.');
          Inc(NbTourdeauAgri);
        end;

      // profondeur enracinement
      OneStep.ElongationRacine := CalculElongationRacine(oneStep);

      // Calcul du modele
      OneStep.Process(OneStep.ObjStockageBilanHydrique);

      // mise de coté de la Somme des Etr
      SommeEtrPrevision := SommeEtrPrevision + OneStep.ETR;

      // irrigation autorisée
      IrrigationAutorisee := GetDeclenchementIrrigation(PlageInterdictionIrrigation, DateDebutIrrigation, DateFinIrrigation, CurrentDate);

      // il est necessaire d'irriguer
      if ( (OneStep.RS >= OneStep.Rdisponible) AND (IrrigationAutorisee)
      AND not(DeclenchementIrrigation) ) then
        begin
          NbJourReserves := OneStep.CurrentDate - DateDebutPrevision + 1;
          DeclenchementIrrigation := True;

          // Prévision d' irrigation :
          // seule  la date est importante
          aStock.Add(trunc(CurrentDate), sdbhIrrigation, -99);

          if ( CommentairePrevision ) then
            begin
              // Commentaires
              FStockPrevi.AddCommentaireDansGraphique('Déclenchement de l''irrigation dans ' + IntToStr(NbJourReserves) + ' jours environ,');
            end;
        end;
    end; // fin for

    // Réserves suffisantes
    // ou il n'est pas possible d'irriguer (lié aux conttaintes temporelles)
    If ( not(DeclenchementIrrigation) AND (CommentairePrevision) ) then
      begin
        NbJourReserves := round( (eaudisponibleDebutSimulation - OneStep.RS) / (SommeEtrPrevision / NbJourEstimationETutilise) );
        if ( CommentairePrevision ) then
          begin
            FStockPrevi.AddCommentaireDansGraphique('Pas d''irrigation à prévoir pour les '+ IntToStr(NbJourPrevision) + ' prochains jours.');
            // section de commentaires prévision
            FStockPrevi.AddCommentairePrevision('Nombre de jours de réserve avant d''atteindre la réserve de survie (RS) au ' + FormatDateTime('dd/mm/yy', DateDebutPrevision) +  ' : ' + IntToStr(NbJourReserves) + ' jours.  (calcul dans l''hypothèse d''une stabilité des conditions météo : ETP constante et pas de nouvelles précipitations).');
          end;
      end;

    if ( CommentairePrevision ) then
    // fin des commentaires dans le graphique ...
    begin
      if (NbTourdeauAgri = 1) then
        FStockPrevi.AddCommentaireDansGraphique('compte tenu de l''irrigation programmée,')
      else
        if (NbTourdeauAgri > 1) then
          FStockPrevi.AddCommentaireDansGraphique('compte tenu des irrigations programmées,');
      FStockPrevi.AddCommentaireDansGraphique('sous l''hypothèse d''une stabilité des conditions météo :');
      FStockPrevi.AddCommentaireDansGraphique('pas de nouvelles précipitations et évapotranspiration constante.');
    end

end;

procedure TObjBilanCalcul.InternalLoadStockagePrevi(aChart: TChart; const aStock: TStockageDonnees);
var
  DateDebutprevision : integer;
  DateFinprevision : integer;
  CurrentDate : integer;
  aDouble : double;

begin
  if not GraphePrevision then exit;

  (*
  // Jonction courbe eau disponible et courbe prévision
    aDouble :=  aStock.Valeur(CurrentDate, sdbhEauSol);
    If ( aDouble <> 0 ) then
    begin
      //AddValueSerie(aChart, 'EauDispoPrev', trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'EauDispo', trunc(CurrentDate) , aDouble);
    end;
  *)
  
  // Debut et fin de la prevision
  DateDebutprevision :=  trunc(DateCourante) - 1;
  DateFinprevision :=  trunc(DateCourante) + NbJourPrevision - 2;

  // Données fixes :
  // série crées dans le load du bilan
  AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), self.RU);
  AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), 0);
  AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), Self.RU);
  AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), 0);

  //Bare verticale prevision
  CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clRed, True);
  SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');

  //Triangle prévision
  CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);
  HideLegend(aChart, 'PointPrevIrr');

  //courbe prevision
  CreateSerie(aChart, 'EauDispoPrev','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoPrev');

  // Tours d'eau prévus par l'agri
  CreateSerie(aChart, 'IrrigationProgrammee','Irrigation Programmée (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clFuchsia, True);
  HideLegend(aChart, 'IrrigationProgrammee');

  //Triangles tours d'eau agriculteur
  CreateSerie(aChart, 'PointPrevIrrAgri','','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clFuchsia, True);
  HideLegend(aChart, 'PointPrevIrr');

//  Ajout au Chart des informations de prévisions
//  à partir de l'objet de stockage :

  for CurrentDate := DateDebutprevision to DateFinprevision do
  begin
    // fond Prévisions
    AddValueSerie(aChart,'FondPrevision', trunc(CurrentDate) , Self.RU);

// ...

    // prolongation RS
    // AddValueSerie(aChart,'RSlinePrevi', trunc(CurrentDate) , Self.RU * ( 1 - self.RapportRURS) );

    // Eau disponible
    aDouble :=  aStock.Valeur(CurrentDate, sdbhEauSol);
    If ( aDouble <> 0 ) then
    begin
      AddValueSerie(aChart, 'EauDispoPrev', trunc(CurrentDate), aDouble);
    end;
// ...

    // Prévision irrigation
    aDouble :=  aStock.Valeur(CurrentDate, sdbhIrrigation);
    If ( aDouble <> 0 ) then
    begin
      // AddValueSerie(aChart, sdbhEauSol, trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'PointPrevIrr', trunc(CurrentDate), HauteurAffichagetriangle);
      AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), Self.RU );
      AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), 0);
    end;

    // Irrigation prévue par l'agriculteur
    aDouble :=  aStock.Valeur(CurrentDate, sdbhIrrigationPrevuAgriculteur);
    If ( aDouble <> 0 ) then
    begin
      //AddValueSerie(aChart, sdbhEauSol, trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'IrrigationProgrammee', CurrentDate, aDouble);
      AddValueSerie(aChart,'PointPrevIrrAgri', CurrentDate, HauteurAffichagetriangle);
      ShowLegend(aChart, 'IrrigationProgrammee');
    end;

  end;
end;

{$ifndef UseSoapOnly}
{$define meteodataset}
{$endif}

{Fonction de calcul des scénarios climatique de croissance}
procedure TObjBilanCalcul.InternalSaveStockagePreviCroissance(aStock: TStockageDonnees;  OneStep: TBilanHydrique;  const IDStationPluvio : integer; const IDStationEvapo : integer);

const
  VecLeng = 40;

var
  fBH1 : TBilanHydrique;
  ObjOneStepCroissance  : TBilanCroissance;
  tObj : TobjBilan;

  fMeteoPluvio : TMasterCtnHECTEO50;
  fMeteoEvapo : TMasterCtnHECTEO50;
  fMeteoDetailPluvio : TCustCtnHECTEO50;
  fMeteoDetailEvapo : TCustCtnHECTEO50;
  CurrentDate : integer;
  AYear, AMonth, ADay : Word;
  y,d,m,mTemp : word;
  PluvioManquant : boolean;
  EvapoManquant : boolean;
  TemperatureManquant : boolean;
  OneObjetMeteo : boolean;
  Vec1 : sdl_Vector.TVector;
  i : integer;
  Q1, Q2, Q3 : double;
  Vecteur_minimum, Vecteur_maximum : double;
  DateDebutSimulation,DateFinSimulation : TDate;
  aDouble : double;
  oldStocke : boolean;
  nbAnneeSimulation : integer;
{$ifndef appliitbservices}
  MeteoDataset : TpFibDataset;
  strQuery : string;
{$endif}
  DonneeMeteoOk : boolean;

  s: string;
  AnneesSimulation : TStringList;

begin
 OneObjetMeteo := false;
 // nombre d'objet(s) météo nécessaires
 if (IDstationEvapo = IDSTationPluvio) then
   begin
     OneObjetMeteo := true;
   end;
  oldStocke := aStock.StockeCommentaires;

  aStock.StockeCommentaires := false;

 // Recherche des années disponibles pour la station météo
 DateDebutSimulation := OneStep.CurrentDate+1;
 DecodeDate(DateDebutSimulation, Y, M, d);
 DateDebutSimulation := EncodeDate (y-1,m,d);
 DateFinSimulation := self.BetteraveRecolteDate;
 DecodeDate(DateFinSimulation, Y, M, d);
 nbAnneeSimulation := y-1998;
 DateFinSimulation := EncodeDate (y-nbAnneeSimulation-1,m,d);
 AnneesSimulation := TStringList.Create;
 // Chargement des données météo ...

{$ifdef meteoDataset}
 MeteoDataSet:= TpFIBDataSet.Create(nil);
 fMeteoDetailPLuvio := TCustCtnHECTEO50.Create (nil);
 fMeteoDetailEvapo := fMeteoDetailPluvio;
{$else}
 fMeteoPluvio := TMasterCtnHECTEO50.createWithDataset(nil,ctnSession);
{$endif}
 try
{$ifdef meteoDataset}
   strQuery := 'select p.annee, p.mois,p.jour,p.tn,t.tx,t.rt,t.etp from hecteo50 p '+
               'left join hecteo50 t on t.annee=p.annee and t.mois = p.mois and t.jour = p.jour and t.heure = p.heure and t.idstation =:idstationEtp '+
               'where p.annee = :annee and p.mois >= :moisdebut and p.mois <= :moisfin and p.heure = 0 and p.idstation=:idstationPluvio order by p.annee desc , p.mois asc, p.jour asc ';

   MeteodataSet.SelectSQL.Text := strQuery;
   ConnectQuery (Meteodataset,stAliasInternet_base,true,CtnSession.IPSite,'0',CtnSession.CurrentUser);
{$else}
   FMeteoPluvio.CreateCtnLink := True;
   FMeteoPluvio.CtnDetail.ResetDBFieldInfo (dbftnone);
   FMeteoPluvio.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','RT','TN','TX','ETP'],dbftInputOutput);
{$endif}

      // 1 seul objet météo utile


(*
   fMeteoPluvio.ChargePeriode := True;
   fMeteoPluvio.IDSTATION := IdStationPluvio;
      // Date Debut bilan
   DecodeDate(DateDebutSimulation, y, m, d);
   fMeteoPluvio.MOIS := m;
   fMeteoPluvio.JOUR := d;
   DecodeDate(DateFinSimulation, y, m, d);
   fMeteoPluvio.ANNEE := y;
      // Date Fin bilan
   fMeteoPluvio.MOISFin := m;
   fMeteoPluvio.JOURFin := d;
   DecodeDate(DateDebutSimulation, y, m, d);
   fMeteoPluvio.ANNEEFin := y;
   fMeteoPluvio.Load;
   FStock.AddcommentairePluviometrie('Données météo du : ' + FormatDateTime('dd/mm/yy', fMeteoPluvio.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', fMeteoPluvio.DateFin));

   if NOT(OneObjetMeteo) then
     begin
       fMeteoEvapo := TMasterCtnHECTEO50.createWithDataset(nil,CtnSession);
       FMeteoEvapo.CreateCtnLink := True;
       FMeteoEvapo.CtnDetail.ResetDBFieldInfo (dbftnone);
       FMeteoEvapo.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','ETP'],dbftInputOutput);
       // 1 seul objet météo utile

       fMeteoEvapo.ChargePeriode := True;
       fMeteoEvapo.IDSTATION := IdStationPluvio;
       // Date Debut bilan
       fMeteoEvapo.ANNEE := fMeteoPluvio.Annee;
       fMeteoEvapo.MOIS := fMeteoPluvio.Mois;
       fMeteoEvapo.JOUR := fMeteoPluvio.Jour;
       // Date Fin bilan
       fMeteoEvapo.ANNEEFin := fMeteoPluvio.AnneeFin;
       fMeteoEvapo.MOISFin := fMeteoPluvio.moisFin;
       fMeteoEvapo.JOURFin := fMeteoPluvio.JourFin;
       fMeteoEvapo.Load;
       fStock.AddCommentairePluviometrie('Données météo du : ' + FormatDateTime('dd/mm/yy', fMeteoEvapo.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', fMeteoEvapo.DateFin));
     end;
*)

   fBH1 := TBilanHydrique.create(VersionIrribet);

   ObjOneStepCroissance := TBilanCroissance.Create (fBh1,VersionPrevibet);
   ObjOneStepCroissance.K1 := CroissanceK1;
   ObjOneStepCroissance.K3 := CroissanceK3;
   ObjOneStepCroissance.StressThermique_seuil := StressThermique_seuil;
   ObjOneStepCroissance.StressThermique_plancher := StressThermique_plancher;
   ObjOneStepCroissance.StressThermique_coef := StressThermique_coef;

     // Edition des bilan hydriques + Croissance

    // balaie les années
  // Balayage ...
  DecodeDate(DateDebutSimulation, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
  for I := 0 to NbAnneeSimulation - 1 do
    AnneesSimulation.Add(IntToStr(aYear-i));
//  AnneesSimulation.Add('1976');

  Vec1 := sdl_Vector.TVector.Create (nil);           { create vector 1 }
  Vec1.NrOfElem  := AnneesSimulation.count;

//  for I := 0 to NbAnneeSimulation-1 do
  for I := 0 to AnneesSimulation.count-1 do
  begin
    aYear := StrToInt(AnneesSimulation[i]);

    // chargement des données météo de l'année
{$ifdef MeteoDataset}
   MeteoDataSet.Active := false;
   MeteoDataset.ParamByName('idstationPluvio').AsInteger := IdStationPluvio;
   MeteoDataset.ParamByName('idstationEtp').AsInteger := IdStationEvapo;
   DecodeDate(DateDebutSimulation, Y, M, D);
   MeteoDataset.ParamByName('MoisDebut').AsInteger := m;

   DecodeDate(DateFinSimulation, Y, M, D);
   MeteoDataset.ParamByName('Annee').AsInteger := aYear;
   MeteoDataset.ParamByName('MoisFin').AsInteger := m;
   MeteoDataset.FetchAll;
   MeteoDataSet.Active := true;
{$else}
   fMeteoPluvio.ChargePeriode := True;
   fMeteoPluvio.IDSTATION := IdStationPluvio;
      // Date Debut bilan
   DecodeDate(DateDebutSimulation, Y, M, D);
   fMeteoPluvio.ANNEE := AYear;
   fMeteoPluvio.MOIS := m;
   fMeteoPluvio.JOUR := d;
//   MeteoDataset.ParamByName('MoisDebut').AsInteger := m;
      // Date Fin bilan
   DecodeDate(DateFinSimulation, Y, M, D);
   fMeteoPluvio.ANNEEFin := AYear;
   fMeteoPluvio.MOISFin := m;
   fMeteoPluvio.JOURFin := d;
   fMeteoPluvio.Load;

   FStock.AddcommentairePluviometrie('Données météo du : ' + FormatDateTime('dd/mm/yy', fMeteoPluvio.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', fMeteoPluvio.DateFin));

   if NOT(OneObjetMeteo) then
     begin
       fMeteoEvapo := TMasterCtnHECTEO50.createWithDataset(nil,CtnSession);
       FMeteoEvapo.CreateCtnLink := True;
       FMeteoEvapo.CtnDetail.ResetDBFieldInfo (dbftnone);
       FMeteoEvapo.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','ETP'],dbftInputOutput);

       fMeteoEvapo.ChargePeriode := True;
       fMeteoEvapo.IDSTATION := IDStationEvapo;
       // Date Debut bilan
       DecodeDate(DateDebutSimulation, Y, M, D);
       fMeteoEvapo.ANNEE := AYear;
       fMeteoEvapo.MOIS := m;
       fMeteoEvapo.JOUR := d;
       // Date Fin bilan
       DecodeDate(DateFinSimulation, Y, M, D);
       fMeteoEvapo.ANNEEFin := AYear;
       fMeteoEvapo.MOISFin := m;
       fMeteoEvapo.JOURFin := d;
       fMeteoEvapo.Load;
       fStock.AddCommentairePluviometrie('Données météo du : ' + FormatDateTime('dd/mm/yy', fMeteoEvapo.DateDebut)+ ' au ' +FormatDateTime('dd/mm/yy', fMeteoEvapo.DateFin));
     end;
{$endif}


    // Stockage de la prevision
    ChangeAnneeDates(aYear);
    OneStep.ObjStockageBilanHydrique := aStock;

    // Transmission au bilan hydrique
      // bilan n'ayant pas besoin de stockage ...
    fBH1.RU := OneStep.RU;
    fBh1.ObjStockageBilanHydrique := OneStep.ObjStockageBilanHydrique;
    fBH1.Rdisponible := OneStep.Rdisponible;
    //fBH1.Rdisponible := self.EauDebutBilan;
    fBH1.SeuilStressHydrique := OneStep.SeuilStressHydrique;
    fBH1.PlancherStressHydrique := OneStep.PlancherStressHydrique;
    fBH1.InitProcess;
    fBh1.StadeBetterave := OneStep.StadeBetterave;

    ObjOneStepCroissance.ObjStockageBilanHydrique := OneStep.ObjStockageBilanHydrique;
    ObjOneStepCroissance.MatiereSeche := matieresechecouverture;

  //  ObjOneStepCroissance.MatiereSeche := ;
    ObjOneStepCroissance.InitProcess;

   // Debut et fin de la prevision
   DateDebutSimulation := OneStep.CurrentDate+1;
   DecodeDate(DateDebutSimulation, Y, M, d);
   DateDebutSimulation := EncodeDate (Ayear,m,d);
   DateFinSimulation := self.BetteraveRecolteDate;
   DecodeDate(DateFinSimulation, Y, M, d);
   DateFinSimulation := EncodeDate (Ayear,m,d);

    for CurrentDate := trunc(DateDebutSimulation) to trunc(DateFinSimulation) do
    begin
      // Chargement des données météo pour le jour en cours
      DecodeDate(CurrentDate, Y, M, D);  { éclate la date encodée en éléments }

{$ifdef MeteoDataset}
      fMeteoDetailPluvio.TransferFromDataset(MeteoDataset);
      DonneeMeteoOk := false;
      if (fMeteoDetailPluvio.ANNEE<>y) or
         (fMeteoDetailPluvio.mois<>m) or
         (fMeteoDetailPluvio.jour<>d) then
         begin
           if MeteoDataset.Locate('annee;mois;jour',VarArrayOf([y,m,d]),[]) then
              begin
                fMeteoDetailPluvio.TransferFromDataset(MeteoDataset);
                DonneeMeteoOk := true;
              end;
          end
        else
        DonneeMeteoOk := true;

   if DonneeMeteoOk then
      begin
{$else}
      fMeteoDetailPLuvio := fMeteoPluvio.ObjectItems[fMeteoPluvio.ChercheDetail(D, M, Y)] as TCustCtnHECTEO50;
      if Not(OneObjetMeteo) then
         fMeteoDetailEvapo := fMeteoEvapo.ObjectItems[fMeteoEvapo.ChercheDetail(D, M, Y)] as TCustCtnHECTEO50
       else
         fMeteoDetailEvapo := fMeteoDetailPluvio;
    If (fMeteoDetailPluvio <> nil) then
       begin
{$endif}

         if (OneObjetMeteo) then
            begin
              // Vérification de la disponibilité des données météo ...
              if (fMeteoDetailPluvio.ValeurDonnee(LRT) < 0) then
                 begin
                   PluvioManquant := True;
                   // Commentaire données manquantes :
                   aStock.AddCommentairePluviometrie('Données manquantes de pluviométrie le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;

              if (fMeteoDetailPLuvio.ValeurDonnee(LETP) < 0) then
                 begin
                   EvapoManquant := True;
                   // Commentaire données manquantes :
                   aStock.AddCommentaireEvapotranspiration('Données manquantes d''évapotranspiration le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;

              if (fMeteoDetailPluvio.ValeurDonnee(LTEMP) < 0) then
                 begin
                   TemperatureManquant := False;
                   // OneStep.photoperiode :=  ObjDetailPluvio.ValeurDonnee(LTEMP)
                   aStock.AddCommentairePluviometrie('Données manquantes de tempétature le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;
            end
          else
            begin
              // Vérification de la disponibilité des données météo ...
              if (fMeteoDetailPluvio.ValeurDonnee(LRT) < 0) then
                 begin
                   PluvioManquant := True;
                   // Commentaire données manquantes :
                   aStock.AddCommentairePluviometrie('Données manquantes de pluviométrie le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;

              if (fMeteoDetailEvapo.ValeurDonnee(LETP) < 0) then
                 begin
                   EvapoManquant := True;
                   // Commentaire données manquantes :
                   aStock.AddCommentaireEvapotranspiration('Données manquantes d''évapotranspiration le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;

              if (fMeteoDetailPluvio.ValeurDonnee(LTEMP) < 0) then
                 begin
                   TemperatureManquant := False;
                   // OneStep.photoperiode :=  ObjDetailPluvio.ValeurDonnee(LTEMP)
                   aStock.AddCommentairePluviometrie('Données manquantes de tempétature le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
                 end;
            end
       end;


    // Simulation de la matière sèche après couverture

    fbh1.CurrentDate := CurrentDate;

    fBh1.ChargePluvio (fMeteoDetailPluvio);
    fBh1.chargeEvapo(fMeteoDetailEvapo);

    // Changement de kc ...
    adouble := GetCoeficientCultural(fBh1.StadeBetterave, CurrentDate, BetteraveSemisDate, BetteraveLeveeDate, BetteraveCouvertureDate);
    if ( (adouble <> 0) and (fBh1.CoefficientCultural <> adouble) ) then
       begin
         fBh1.CoefficientCultural := adouble;
       end;


      //Irrigation pour de jour
      if not (TourDeauAuto) then
        begin
(*
           // Récupération des tours d'eau pour ce jour
           ObjDetailIrrigation := FIrrigation.ObjectItems[FIrrigation.ChercheDetail(CurrentDate)] as TCustCtnhecird50;
           If (ObjDetailIrrigation <> nil) then
             begin
               OneStep.Irrigation := ObjDetailIrrigation.MmEau;
             end;
*)
        end
      else
        begin
          //si declenchement automatique
          if (fbh1.Rdisponible < fbh1.RS) and
            // Rêgle de déclenchement à améliorer
            (CurrentDate < DateFinIrrigation) then
            begin
              fbh1.Irrigation := TourdeauAutoQuantite;
            end;
        end;


    // profondeur enracinement
    fBH1.ElongationRacine := CalculElongationRacine(fBH1);
    
    // Calcul du modele
    fBH1.Process(aStock); // si le paramétre astock  est nil pas de stockage des données de calcul
    // croissance process

    //ObjOneStepCroissance.Process (aStock,self.Latitude,self.Longitude); // si le paramétre astock  est nil pas de stockage des données de calcul
     ObjOneStepCroissance.Process (NIL,self.Latitude,self.Longitude);

   //  Fin du balayage ...
   // Stockage des données par quinzaine depuis le 1/09
     DecodeDate(CurrentDate,y,m,d);
     case TypeResultat of
      trPrevision :
        begin
          if Self.VersionPrevibet>2 then
             // désactiver en attente de modif pour le cliensoap mTemp := 8
             mTemp := 9
            else
             mTemp := 9;
          if (m>=mTemp) and ((d=1) or (d=15)) then
             begin
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche, ObjOneStepCroissance.MatiereSeche);
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche_nostress, ObjOneStepCroissance.MatiereSecheSansStress);
             end;
        end;
      trRecolte :
        begin
          if (CurrentDate = BetteraveRecolteDate) then
             begin
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche, ObjOneStepCroissance.MatiereSeche);
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche_nostress, ObjOneStepCroissance.MatiereSecheSansStress);
             end;
        end;
      trSimulation :
        begin
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche, ObjOneStepCroissance.MatiereSeche);
               aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche_nostress, ObjOneStepCroissance.MatiereSecheSansStress);
        end;

     end;
{$ifdef MeteoDataset}
     MeteoDataset.Next;
{$endif}
   end; // balayage année

   // récupération des données finales
     case TypeResultat of
      trRecolte :
        begin
          if (CurrentDate = BetteraveRecolteDate+1) then
             begin
               //aStock.Add(BetteraveRecolteDate, sdbhMatiereSeche, ObjOneStepCroissance.MatiereSeche);
               //aStock.Add(BetteraveRecolteDate, sdbhMatiereSeche_nostress, ObjOneStepCroissance.MatiereSecheSansStress);
             end;
        end;
      trSimulation :;
     end;

      Vec1.Elem[i+1]:= ObjOneStepCroissance.MatiereSeche;
      Astock.StockeCommentaires:=True;
      Astock.AddCommentaireCroissance('');
      Astock.AddCommentaireCroissance('- Croissance -');
      AStock.AddCommentaireCroissance ('Année climatique : '+IntToStr (aYear) +' récolte le  '+FormatDateTime('dd mmmm', DateFinSimulation)+' '+ValeurForm (2,ObjOneStepCroissance.MatiereSeche)+' matière sèche racine t/ha');

      Astock.AsString;
      //aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche, ObjOneStepCroissance.MatiereSeche);
//      aStock.Add(ObjOneStepCroissance.CurrentDate, sdbhMatiereSeche_nostress, ObjOneStepCroissance.MatiereSecheSansStress);


    aYear := aYear-1;
  end; // fin balayage année

    // Recherche du minimum et du maximum
    Vec1.MinMax (1, VecLeng, Vecteur_minimum, Vecteur_maximum);

      // calcul de la médiane et des quartiles
      // pour les 10 bilans calculés
    Vec1.Quartiles (1, VecLeng, Q1, Q2, Q3);

    aStock.Add(CurrentDate, sdbhMatiereSecheMediane, q2);
    aStock.Add(CurrentDate, sdbhMatiereSecheMin, Vecteur_minimum);
    aStock.Add(CurrentDate, sdbhMatiereSecheMax, vecteur_maximum);

    AStock.AddcommentaireCroissance('Prévision ' + FormatDateTime('dd mmmm',DateFinSimulation) + ' premier quartile:'  +ValeurForm (2,Q1)+ ' mediane : ' +ValeurForm (2,Q2)+ ' 3ème quartile:' + ValeurForm(2,Q3)+ ' Minimum:' + ValeurForm(2,Vecteur_minimum)+ ' Maximum:' + ValeurForm(2,Vecteur_maximum) );
//      AStock.AddCommentaireCroissance (FloatToStr(q1)+'-'+FloatToStr(q2)+'-'+FloatToStr(q3)+'-'+FloatToStr(Vecteur_minimum)+'-'+FloatToStr(Vecteur_maximum));
    Commentaire:=  astock.AsString;
   finally
     AnneesSimulation.Free;
{$ifdef MeteoDataset}
     DisconnectQuery(MeteoDataset,true);
     MeteodataSet.Active:=false;
     MeteodataSet.Free;
     fMeteoDetailPLuvio.Free;
{$else}
     fMeteoPluvio.free;
     if (OneObjetMeteo) then
       fMeteoEvapo.free;
{$endif}
     Vec1.free;
     fBH1.Free;
     ObjOneStepCroissance.Free;
     aStock.StockeCommentaires := oldStocke;
   end;
end;

procedure TObjBilanCalcul.InternalLoadStockagePreviCroissance(aChart: TChart; const aStock: TStockageDonnees);
var
  DateDebutprevision : integer;
  DateFinprevision : integer;
  CurrentDate : integer;
  aDouble : double;
begin
//
  if not GraphePrevision then exit;

  (*
  // Jonction courbe eau disponible et courbe prévision
    aDouble :=  aStock.Valeur(CurrentDate, sdbhEauSol);
    If ( aDouble <> 0 ) then
    begin
      //AddValueSerie(aChart, 'EauDispoPrev', trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'EauDispo', trunc(CurrentDate) , aDouble);
    end;
  *)
  
  // Debut et fin de la prevision
  DateDebutprevision :=  trunc(DateCourante) - 1;
  DateFinprevision :=  trunc(DateCourante) + NbJourPrevision - 2;

  // Données fixes :
  // série crées dans le load du bilan
  AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), self.RU);
  AddValueSerie(aChart,'EauDispoVertBarDebut', trunc(DateDebutPrevision), 0);
  AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), Self.RU);
  AddValueSerie(aChart,'EauDispoVertBarFin', trunc(DateFinPrevision), 0);

  (*
  // prolongation de la RS
  CreateSerie(aChart, 'RSlinePrevi','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1',clDkGray, True);
  SetLineSerieDotStyle(aChart, 'RSlinePrevi');
  SetLineLinePenWidth(aChart,'RSlinePrevi',6);
  *)

  //Bare verticale prevision
  CreateSerie(aChart, 'EauDispoPrevBar','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clRed, True);
  SetLineSerieDotStyle(aChart, 'EauDispoPrevBar');

  //Triangle prévision
  CreateSerie(aChart, 'PointPrevIrr','Prévision de la prochaine irrigation','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);
  HideLegend(aChart, 'PointPrevIrr');

  //courbe prevision
  CreateSerie(aChart, 'EauDispoPrev','','TLineSeries',  'BottomAxis', 'CustomAxisLeft1', clBlack, True);
  SetLineSerieDotStyle(aChart, 'EauDispoPrev');

  // Tours d'eau prévus par l'agri
  CreateSerie(aChart, 'IrrigationProgrammee','Irrigation Programmée (mm)','TBarSeries',  'BottomAxis', 'CustomAxisRight1', clFuchsia, True);
  HideLegend(aChart, 'IrrigationProgrammee');

  //Triangles tours d'eau agriculteur
  CreateSerie(aChart, 'PointPrevIrrAgri','','TPointSeries',  'BottomAxis', 'CustomAxisRight1', clFuchsia, True);
  HideLegend(aChart, 'PointPrevIrr');


  // tracé des prévisions
  // tLineSeries
  CreateSerie(aChart, 'MSR','Matière sèche racinaire simulée médiane (t / ha)','TLineSeries',  'BottomAxis', 'CustomAxisRight1', clBlack, True);
  SetLineLinePenWidth(aChart,'MSR',2);

  // tLineSeries
  CreateSerie(aChart, 'MSRMIN','Matière sèche racinaire simulée minimum (t / ha)','TLineSeries',  'BottomAxis', 'CustomAxisRight1', clBlue, True);
  SetLineLinePenWidth(aChart,'MSRMIN',2);
  SetLineSerieDotStyle(aChart, 'MSRMIN');
  //
  CreateSerie(aChart, 'MSRMAX','Matière sèche racinire simulée maximum (t / ha)','TLineSeries',  'BottomAxis', 'CustomAxisRight1', clRed, True);
  SetLineLinePenWidth(aChart,'MSRMAX',2);
  SetLineSerieDotStyle(aChart, 'MSRMAX');


//  Ajout au Chart des informations de prévisions
//  à partir de l'objet de stockage :

  for CurrentDate := DateDebutprevision to DateFinprevision do
  begin
    // fond Prévisions
    AddValueSerie(aChart,'FondPrevision', trunc(CurrentDate) , Self.RU);

    // prolongation RS
    // AddValueSerie(aChart,'RSlinePrevi', trunc(CurrentDate) , Self.RU * ( 1 - self.RapportRURS) );

 // debut affichages croissance

     // Indice se stress
     aDouble := ( aStock.Valeur(CurrentDate, sdbhStressHydrique) * 100);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'IS', CurrentDate, aDouble);

     // Chargement Mediane
     aDouble := aStock.Valeur(CurrentDate, sdbhMatiereSecheMediane);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'MSR', CurrentDate, aDouble);

     // MSR mini
     aDouble := aStock.Valeur(CurrentDate, sdbhMatiereSecheMin);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'MSRMAX', CurrentDate, aDouble);

     // MSR maxi
     aDouble := aStock.Valeur(CurrentDate, sdbhMatiereSecheMax);
     If (aDouble <> 0) then
       AddValueSerie (aChart,'MSRMIN', CurrentDate, aDouble);

 // fin affichages croissance


    // Prévision irrigation
    aDouble :=  aStock.Valeur(CurrentDate, sdbhIrrigation);
    If ( aDouble <> 0 ) then
    begin
      // AddValueSerie(aChart, sdbhEauSol, trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'PointPrevIrr', trunc(CurrentDate), HauteurAffichagetriangle);
      AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), Self.RU );
      AddValueSerie(aChart,'EauDispoPrevBar', trunc(CurrentDate), 0);
    end;

    // Irrigation prévue par l'agriculteur
    aDouble :=  aStock.Valeur(CurrentDate, sdbhIrrigationPrevuAgriculteur);
    If ( aDouble <> 0 ) then
    begin
      //AddValueSerie(aChart, sdbhEauSol, trunc(CurrentDate), aDouble);
      AddValueSerie(aChart,'IrrigationProgrammee', CurrentDate, aDouble);
      AddValueSerie(aChart,'PointPrevIrrAgri', CurrentDate, HauteurAffichagetriangle);
      ShowLegend(aChart, 'IrrigationProgrammee');
    end;

  end;


end;

end.



