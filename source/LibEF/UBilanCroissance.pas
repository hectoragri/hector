{ 26/06/2010 23:45:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.168)  }
{ 22/06/2010 20:33:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.1.136)  }
{ 20/06/2010 16:05:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/05/2010 00:01:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit UBilanCroissance;

// Objet de calcul de la matière sèche instantanée
// méthode de calcul d'après fabienne maupas et alii

interface

uses
  UstockageBilanHydrique,UBilanHydrique;

type
  TBilanCroissance = class
  private
// In
    FK1 : string;    //paramètre température
    FK3 : string;    // paramètre photopériode
    fformule : string;

    FVariete : integer; //VAR

    FPhotoperiode : double; //PHOTO
    FCivilPhotoperiode : double;
    FMatiereSeche : double;
    FMatiereSecheSansStress : double;
// Variables calculées
    FMatiereSecheJour : double;
    FMatiereSecheJourSansStress : double;
    FvalueK1 : double;
    FvalueK3 : double;
    fBilanHydrique : TBilanHydrique;
    fStressThermique_seuil : double;
    fStressThermique_plancher : double;
    fStressThermique_coef : double;

    fVersion : integer;

// Acces aux variables privees
    function GetTemperature : double;
    procedure SetK1(Value : string);
    function GetK1 : string;
    procedure SetK3(Value : string);
    function GetK3 : string;
    function GetStressHydrique : double;
    procedure SetPhotoperiode(Value : double);
    function GetPhotoperiode : double;
    procedure SetVariete(Value : integer);
    function GetVariete : integer;
    function GetCurrentdate : integer;
    procedure SetMatiereSeche(Value : double);
    function GetMatiereSeche : double;
    function GetMatiereSecheSansStress: double;
    procedure SetMatiereSecheSansStress(const Value: double);
    function GetCivilPhotoperiode: double;
    procedure SetCivilPhotoperiode(const Value: double);
    function CalculePhotoPeriode  (lat,long : double) : double;
    function CalculeCivilPhotoPeriode (lat,long : double) : double;

  Public
    ObjStockageBilanHydrique : TStockageDonnees; // Utilisé comme pointeur sur l'objet pas de create
    constructor Create (ABilanHydrique : TBilanHydrique;aVersion : integer);
    destructor Destroy; override;
    property BilanHydrique : TBilanHydrique read fBilanHydrique;
    // lecture ecriture
    property Version : integer read fVersion write fVersion;
    property K1: string read FK1 write FK1;
    property K3: string read FK3 write FK3;
    property Temperature: double read GetTemperature;
    property StressHydrique: double read GetStressHydrique;
    property Photoperiode: double read GetPhotoperiode write SetPhotoperiode;
    property CivilPhotoperiode: double read GetCivilPhotoperiode write SetCivilPhotoperiode;
    property Variete: integer read GetVariete write SetVariete;
    property CurrentDate: integer read GetCurrentDate;
    property MatiereSeche: double read GetMatiereSeche write SetMatiereSeche;
    property MatiereSecheSansStress: double read GetMatiereSecheSansStress write SetMatiereSecheSansStress;
    property StressThermique_seuil : double read fStressThermique_seuil write fStressThermique_seuil;
    property StressThermique_plancher : double read fStressThermique_plancher write fStressThermique_plancher;
    property StressThermique_coef : double read fStressThermique_coef write fStressThermique_coef;
    // lecture seule
    property MatiereSecheJour: double read FMatiereSecheJour;
    property MatiereSecheJourSansStress: double read FMatiereSecheJour;
    // methodes
    Procedure InitProcess; // Calcul valeurs initiales des variables
    function EvalueParametres : double; // Evaluation de K1, K3 et formule
    Procedure Process(aStock : TStockageDonnees; lat,long : double); // Lance le calcul du bilan
  end;


implementation

uses
  ConstantesEF,
  ParserPlus,
  ctnSysTools,
  jcldatetime,
  SunTime,SysUtils;
{ TBilanCroissance }


constructor TBilanCroissance.Create(ABilanHydrique : TBilanHydrique;aVersion : integer);
begin
  inherited Create;
  fBilanHydrique := ABilanHydrique;
  fVersion := aVersion;
end;

destructor TBilanCroissance.Destroy;
begin
//
  inherited;
end;

function TBilanCroissance.EvalueParametres : double;
{$ifndef UseLocalParser}
var
  fparser : TArtFormulaPlus;
{$endif}
begin
  Result := -5;
  if Version<> -99 then
     begin
       if (FK1 = '') then
          FK1 := k1_Croissance(version);
//       FvalueK1 := StrToFloat(Fk1);
       FvalueK1 := _Str2Double (fK1,'.');
       if (FK3 = '') then
          FK3 := k3_Croissance(version);
//       FvalueK3 := StrTofloat(fK3);
       FvalueK3 := _Str2Double (fK3,'.');
       exit;
    end;
    
{$ifndef UseLocalParser}
  fparser := TArtFormulaPlus.Create (nil);
{$endif}
  try
    with fparser do
    begin
           Variable['matiere_seche_initiale'] := self.FvalueK1;
           Variable['k1'] := self.FvalueK1;
           Variable['k3'] := self.FvalueK3;
           Variable['TEMP'] := Temperature;
           Variable['TEMP_max'] := fBilanHydrique.TemperatureMini;
           Variable['TEMP_min'] := fBilanHydrique.TemperatureMaxi;
           Variable['SH'] := StressHydrique;
           Variable['Stress_hydrique'] := StressHydrique;
           Variable['PHOTO'] := FPhotoperiode;
           Variable['CIVIL_PHOTO'] := FCivilPhotoperiode;
           Variable['VAR'] := FVariete;
           Variable['MS'] := FMatiereSeche;
           Variable['MS_sans_stress'] := FMatiereSecheSansStress;
           Variable['MS_jour'] := FMatiereSecheJour;
           Variable['MS_jour_sans_stress'] := FMatiereSecheJourSansStress;
           Variable['ru'] := fBilanHydrique.RU;
           Variable['ru_surface'] := fBilanHydrique.RUSurface;
           Variable['rapport_ru_rfu'] := fBilanHydrique.RapportRURFU;
           Variable['pluie'] := fBilanHydrique.precipitation;
           Variable['irrigation'] := fBilanHydrique.Irrigation;
           Variable['etp'] := fBilanHydrique.ETP;
           Variable['kc'] := fBilanHydrique.CoefficientCultural;
           Variable['seuil_Stress_hydrique'] := fBilanHydrique.SeuilStressHydrique;
           Variable['reserve_disponible'] := fBilanHydrique.Rdisponible;
           Variable['etm'] := fBilanHydrique.ETM;
           Variable['etr'] := fBilanHydrique.etr;
           Variable['reserve_survie'] := fBilanHydrique.Rsurvie;
           Variable['eau_lessivee'] := fBilanHydrique.EauLessivee;
           Variable['total_apport'] := fBilanHydrique.Totalapport;
           Variable['base_temperature'] := fBilanHydrique.BaseTemperature;
           Variable['rfu'] := fBilanHydrique.RFU;
           Variable['rs'] := fBilanHydrique.Rs;
           Variable['plancher_stress_hydrique'] := fBilanHydrique.PlancherStressHydrique;
           Variable['date_en_cours'] := fBilanHydrique.CurrentDate;
           Variable['stade_betterave'] := fBilanHydrique.StadeBetterave;

     // Si pas de paramètre reçu
    // utilisation de la valeur par défault
      if (FK1 = '') then
          FK1 := k1_Croissance(version);
      Expression := Uppercase (FK1);
      try
        FvalueK1 := Value;
        Variable['k1'] := fValueK1;
{$ifndef UseLocalParser}
        Expression := '';
{$endif}
      except
        FvalueK1 := -5;
      end;

      // Si pas de paramètre reçu
      // utilisation de la valeur par défault
      if (FK3 = '') then
         FK3 := k3_Croissance (Version);
      Expression := Uppercase (FK3);
      try
        FvalueK3 := Value;
        Variable['k3'] := fValueK3;
{$ifndef UseLocalParser}
        Expression := '';
{$endif}
      except
        FvalueK3 := -5;
      end;

      if (FFormule <> '') then
         begin
           Expression := Uppercase (FFormule);
           try
             Result := Value;
             fBilanHydrique.StressHydrique := Variable['stress_hydrique'];
{$ifndef UseLocalParser}
             Expression := '';
{$endif}
           except

           end;
        Result := -5;
      end;

    end;
  finally
{$ifdef UseLocalParser}
    fparser.free;
{$endif}
  end;
end;

function TBilanCroissance.CalculePhotoPeriode (lat,long : double) : double;
var
 dj : integer;

begin
    // Calcul de la durée du jour pour la station de référence
    // de pluviométrie ...
    with TSunTime.Create (nil) do
    begin
      try
        UseSysTimeZone := true;
        Date := CurrentDate;
        //90°50'  	   	Sunrise & Sunset (default)
        //96° 	  	Beginning Morning & End Evening Civil Twilight
//        ZenithDistance.Value := 96;
        Latitude.Value := Lat;
        Longitude.Value := Long;
        // Resultat
        dj := trunc(TimeOfDateTimeToSeconds(Sunset - Sunrise)/60);
//        fPhotoperiode := Sunset - Sunrise;
        fPhotoperiode := dj/((24*60)-dj);
        result := fPhotoPeriode;
      finally
        Free;
      end
    end;
end;

function TBilanCroissance.CalculeCivilPhotoPeriode (lat,long : double) : double;
var
 dj : integer;

begin
    // Calcul de la durée du jour pour la station de référence
    // de pluviométrie ...
    with TSunTime.Create (nil) do
    begin
      try
        UseSysTimeZone := true;
        Date := CurrentDate;
        //90°50'  	   	Sunrise & Sunset (default)
        //96° 	  	Beginning Morning & End Evening Civil Twilight
        ZenithDistance.Value := 96;
        Latitude.Value := Lat;
        Longitude.Value := long;
        // Resultat
//        dj := trunc(TimeOfDateTimeToSeconds(Sunset - Sunrise)/60);
//        fCivilPhotoperiode := dj/((24*60)-dj);

//        fCivilPhotoperiode := (Sunset - Sunrise);
        fCivilPhotoperiode := CivilTwilightSunSet-CivilTwilightSunrise;
        result := fcivilPhotoPeriode;
      finally
        Free;
      end
    end;
end;

function TBilanCroissance.GetCivilPhotoperiode: double;
begin
  result := FCivilPhotoperiode;
end;

function TBilanCroissance.GetCurrentdate: integer;
begin
  Result := fBilanHydrique.CurrentDate;
end;

function TBilanCroissance.GetK1: string;
begin
  result := FK1;
end;

function TBilanCroissance.GetK3: string;
begin
  result := FK3;
end;

function TBilanCroissance.GetMatiereSeche: double;
begin
  result := FMatiereSeche;
end;

function TBilanCroissance.GetMatiereSecheSansStress: double;
begin
  result := FMatiereSecheSansStress;
end;

function TBilanCroissance.GetPhotoperiode: double;
begin
  result := FPhotoperiode;
end;

function TBilanCroissance.GetStressHydrique: double;
begin
  Result := fBilanHydrique.StressHydrique;
end;

function TBilanCroissance.GetTemperature: double;
begin
//  result := FTemperature;
  Result := fBilanHydrique.TemperatureMoyenne;
end;

function TBilanCroissance.GetVariete: integer;
begin
  result := FVariete;
end;

procedure TBilanCroissance.InitProcess;
begin
  // Initialisation
  FMatiereSecheSansStress :=   FMatiereSeche;
end;

procedure TBilanCroissance.Process (aStock : TStockageDonnees;lat,Long : double);
var
  ms : double;
  k : double;

   // Calcul de la matiere seche
  begin
  if (Temperature = -999) then
    begin
      if (aStock <> nil) then
         aStock.AddCommentaireTemperature('Donnée manquante de température le : ' + FormatDateTime('dd/mm/yy', CurrentDate));
    end
    else
    begin
      self.CalculePhotoPeriode (lat,long);
      self.CalculeCivilPhotoPeriode (lat,long);

      // Evaluation K1, K3 et formule
      ms := EvalueParametres;

      if ms = -5 then
         begin
           case fVersion of 3 :
             begin
               if fBilanHydrique.TemperatureMaxi > Stressthermique_seuil then
                  begin
                    //k := fBilanHydrique.TemperatureMaxi * Stressthermique_coef;
                    //k := (Stressthermique_plancher - fBilanHydrique.TemperatureMaxi)/(Stressthermique_plancher - Stressthermique_seuil);
                    StressThermique_coef := (Stressthermique_plancher - fBilanHydrique.TemperatureMaxi)/(Stressthermique_plancher - Stressthermique_seuil);
                  end;
                  if fBilanHydrique.TemperatureMaxi < Stressthermique_seuil then
                    begin
                    StressThermique_coef := 1;
                   (* if
                    k < Stressthermique_plancher then
                      k := Stressthermique_plancher; *)
                    // Calcul de la matière sèche sans stress hydrique, mais avec stress thermique Tmax)
                    end;

                    FMatiereSecheJourSansStress := (Temperature * FvalueK1 * FvalueK3 * FCivilPhotoperiode)*StressThermique_coef;

             end
         else
             FMatiereSecheJourSansStress := (Temperature * FvalueK1 * FvalueK3 * FCivilPhotoperiode);

         end;
         end
         else
           FMatiereSecheJourSansStress := ms;
    end;

  // Calcul de la matiere seche
  FMatiereSecheJour := (FMatiereSecheJourSansStress * StressHydrique);

  // Croissance
  FMatiereSeche := FMatiereSeche + FMatiereSecheJour;
  FMatiereSecheSansStress := FMatiereSecheSansStress + FMatiereSecheJourSansStress;


   if ( (aStock <> nil) and (FMatiereSeche <> 0) ) then
  begin
    AStock.Add(CurrentDate, sdbhMatiereSecheJour, FMatiereSecheJour);
    AStock.Add(CurrentDate, sdbhMatiereSeche, FMatiereSeche);
    aStock.Add(CurrentDate, sdbhMatiereSecheJour_nostress, FMatiereSecheJourSansStress);
    aStock.Add(CurrentDate, sdbhMatiereSeche_nostress, FMatiereSecheSansStress);
    aStock.Add(CurrentDate, sdbhPhotoperiode, FCivilPhotoperiode);
    aStock.Add(CurrentDate, sdbhStressThermique, FStressThermique_coef);
    //Valeurs déjà stocker dans UObjBilanCalcul (--Irribet--)
    //aStock.Add(CurrentDate, sdbhT, Temperature);
    //aStock.Add(CurrentDate, sdbhStressHydrique, StressHydrique);
  end;
end;

procedure TBilanCroissance.SetCivilPhotoperiode(const Value: double);
begin
  FCivilPhotoperiode := Value;
end;

procedure TBilanCroissance.SetK1(Value: string);
begin
  FK1 := Value;
end;

procedure TBilanCroissance.SetK3(Value: string);
begin
  FK3 := Value;
end;

procedure TBilanCroissance.SetMatiereSeche(Value: double);
begin
  FMatiereSeche := Value;
end;

procedure TBilanCroissance.SetMatiereSecheSansStress(const Value: double);
begin
  FMatiereSecheSansStress := value;
end;

procedure TBilanCroissance.SetPhotoperiode(Value: double);
begin
  FPhotoperiode := Value;
end;

procedure TBilanCroissance.SetVariete(Value: integer);
begin
  FVariete := Value;
end;

end.
