{ 26/06/2010 23:45:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.168)  }
{ 31/05/2010 22:52:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 25/04/2007 17:13:59 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/05/2005 16:47:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 26/05/2005 10:36:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 23/05/2005 17:52:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/05/2005 18:33:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UBilanHydrique;
// Objet de calcul d'un Bilan hydrique "instantané"
// Méthode de calcule : allo l'ITB.

interface

uses UStockageBilanHydrique,CtnHecTeo50Lib,CtnHecIrd50Lib;

type
  TBilanHydrique = class
  private
// In
    FRUSurface : double; // Ru evaporable
    FRU : double;
    Fprecipitation : double;
    Firrigation : double;
    FETP : double;
    fStadeBetterave : integer;
    FCoefficientCultural : double;
    FRdisponible : double;
    FTemperatureMaxi : double;
    FTemperatureMini : double;
    FTemperatureMoyenne : double;
    fRapportRURFU : double;
    fPlancherStressHydrique : double;
    fseuilStressHydrique : double;
    fPhotoPeriode : double;
    fElongationRacine  : double;


// Variables calculées
    FETR,
    FETM,
    FRsurvie,
    Feaulessivee,
    FTotalapport,
    FcumulIrrigation,
    FcumulPrecipitation,
    FcumulTemperature : double;
    FBaseTemperature : double;
    FcumulTotalapport,
    Fcumuleaulessivee,
    FcumulETP,
    FcumulETM,
    FcumulETR,
    FRFU,
    FRS : double;
    fStressHydrique : double;
//  variable liée au temps
    FCurrentDate : integer;
    fVersion : integer;

    procedure SetRU(Value : double);
    function GetRU : double;
    procedure SetRUSurface(Value : double);
    function GetRUSurface : double;
    procedure SetRapportRURFU(Value : double);
    function GetRapportRURFU : double;
    procedure Setprecipitation(Value : double);
    function Getprecipitation : double;
    procedure Setirrigation(Value : double);
    function Getirrigation : double;
    procedure SetETP(Value : double);
    function GetETP : double;
    procedure SetKc(Value : double);
    function GetKc : double;
    function GetTemperatureMoyenne: double;
    procedure SetTemperatureMoyenne(const Value: double);
    function GetSeuilStressHydrique: double;
    procedure SetSeuilStressHydrique(const Value: double);
    function GetPlancherStressHydrique: double;
    procedure SetPlancherStressHydrique(const Value: double);
    function GetStadebetterave: integer;
    procedure setStadebetterave(const Value: integer);
    function GetTemperatureMaxi: double;
    function GetTemperatureMini: double;
    procedure SetTemperatureMaxi(const Value: double);
    procedure SetTemperatureMini(const Value: double);
    function GetRUSurfaceDisponible: double;
    function getElongationRacine: double;
    procedure setElongationRacine(const Value: double);
  Public
    ObjStockageBilanHydrique : TStockageDonnees; // Utilisé comme pointeur sur l'objet pas de create
    constructor Create (aVersion : integer);
    destructor Destroy; override;
    // variables in
    property Version : integer read fVersion write fVersion;
    property RU: double read GetRU write SetRU;
    property RUSurface: double read GetRUSurface write SetRUSurface;
    property RUSurfaceDisponible : double read GetRUSurfaceDisponible; // Ru explorable par les racines
    property RapportRURFU: double read GetRapportRURFU write SetRapportRURFU;
    property precipitation: double read Getprecipitation write Setprecipitation;
    property Irrigation: double read Getirrigation write Setirrigation;
    Property ETP: double read GetETP write SetETP;
    Property CoefficientCultural: double read GetKc write SetKc;
    Property Rdisponible: double read FRdisponible write FRdisponible;
    Property ETM: double read FETR;
    Property ETR: double read FETM;
    Property Rsurvie: double read FRsurvie;
    Property EauLessivee: double read Feaulessivee;
    Property Totalapport: double read FTotalapport;
    Property cumulIrrigation: double read FcumulIrrigation;
    Property cumulPrecipitation: double read FcumulPrecipitation;
    Property cumulTemperature: double read FcumulTemperature;
    Property BaseTemperature: double read FbaseTemperature write fBaseTemperature;
    Property cumulTotalapport: double read FcumulTotalapport;
    Property cumuleaulessivee: double read Fcumuleaulessivee;
    Property cumulETP: double read FcumulETP;
    Property cumulETM: double read FcumulETM;
    Property cumulETR: double read FcumulETR;
    Property RFU: double read FRFU;
    Property RS: double read FRS;
    Property CurrentDate: Integer read FCurrentDate write FCurrentDate;
    Property TemperatureMoyenne: double read GetTemperatureMoyenne write SetTemperatureMoyenne;
    Property TemperatureMaxi: double read GetTemperatureMaxi write SetTemperatureMaxi;
    Property TemperatureMini: double read GetTemperatureMini write SetTemperatureMini;
    Property SeuilStressHydrique: double read GetSeuilStressHydrique write SetSeuilStressHydrique;
    Property PlancherStressHydrique: double read GetPlancherStressHydrique write SetPlancherStressHydrique;
    Property PhotoPeriode : double read fPhotoPeriode write fPhotoPeriode;
    Property StressHydrique : double read fStressHydrique write fStressHydrique;
    property StadeBetterave : integer read GetStadebetterave write setStadebetterave;
    property ElongationRacine : double read getElongationRacine write setElongationRacine;
    function ChargePluvio (Meteo : TcustCtnHecTeo50) : boolean;
    function chargeEvapo (Meteo : TcustCtnHecTeo50) : boolean;
    function Chargeirrigation (TourDeauAuto : boolean; ObjIrrigation: TcustCtnHecIrd50) : boolean;

    Procedure InitProcess; //calcul valeurs initiales des variables
    Procedure Process (aStock : TStockageDonnees); //lance le calcul du bilan
  end;

implementation

uses
  Constantes,ConstantesEF,sysutils,ConstantesMeteo;

function TBilanHydrique.chargeEvapo(Meteo: TcustCtnHecTeo50): boolean;
begin
  If (Meteo <> nil) then
     begin
       if (Meteo.ValeurDonnee(LETP) < 0) then
          begin
            Result := false;
          end
        else
          begin
            Result := true;

            // Ecrétage des valeurs hautes d'evapotranspiration :
            //if (ObjDetailEvapo.ValeurDonnee(LETP) < EcretageEvapoSeuilMaxi) then
              ETP := Meteo.ValeurDonnee(LETP)
            //else
            //  OneStep.ETP := EcretageEvapoSeuilMaxi;

          end;
      end
    else
      begin
        Result := false;
        ETP  := 0;
      end;
end;

function TBilanHydrique.Chargeirrigation(TourDeauAuto : boolean; ObjIrrigation: TcustCtnHecIrd50): boolean;
begin
  //Irrigation pour ce jour
(*
  if not (TourDeauAuto) then
     begin
       // Récupération des tours d'eau déinis par l'agriculteur pour ce jour
       If (ObjIrrigation <> nil) then
          begin
            Irrigation := ObjIrrigation.MmEau;
            self.ObjStockageBilanHydrique.AddcommentaireEvent('Le '  + FormatDateTime('dd/mm/yy', CurrentDate) + ' : Irrigation apport de ' + FloatToStr(Irrigation) + ' mm.');
             end;
        end
      else
        begin
          // Si declenchement automatique
          // Rêgle de déclenchement à améliorer
          // FDateFinIrrigation ???
          DeclenchementIrrigation := False;
          if (Rdisponible < RS) then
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
                    self.ObjStockageBilanHydrique.AddcommentaireEvent('Le ' + FormatDateTime('dd/mm/yy', DateUtiliseReserveSurvie) + ' : Utilisation des réserves de survie.')
                  else
                    self.ObjStockageBilanHydrique.AddcommentaireEvent('Du ' + FormatDateTime('dd/mm/yy', DateUtiliseReserveSurvie) + ' au ' +  FormatDateTime('dd/mm/yy', CurrentDate-1) + ' : Utilisation des réserves de survie.');
                  UtiliseReserveSurvie := False;
                  DateUtiliseReserveSurvie := 0;
                end;
            end;

          If (DeclenchementIrrigation) then
            begin
              Irrigation := TourdeauAutoQuantite;
              // If (AfficheCurrentDate) then
              //   begin
                  self.ObjStockageBilanHydrique.AddcommentaireEvent('Irrigation en mode automatique : apport de ' + FloatToStr(Irrigation) + ' mm le ' + FormatDateTime('dd/mm/yy', CurrentDate));
              //   end;
              end;
            end;
*)
end;

function TBilanHydrique.ChargePluvio(Meteo: TcustCtnHecTeo50): boolean;
begin
  If (Meteo <> nil) then
      begin
        if (Meteo.ValeurDonnee(LRT) < 0) then
           begin
             Result := false;
           end
         else
           begin
             Result := true;
             precipitation := Meteo.ValeurDonnee(LRT);
             //TemperatureMoyenne := Meteo.ValeurDonnee(LTEMP);
             TemperatureMaxi := Meteo.ValeurDonnee(LTx);
             TemperatureMini := Meteo.ValeurDonnee(LTn);
             TemperatureMoyenne := CalculeTemperatureMoyenne(TemperatureMini,TemperatureMaxi);
           end;
      end
    else
      begin
        precipitation := 0;
        TemperatureMoyenne := 0;
        TemperatureMaxi := 0;
        TemperatureMini := 0;
        result := false;
      end;
end;

constructor TbilanHydrique.Create;
begin
  inherited Create;
  //initialisation des variables à 0 :
  Fprecipitation :=0;
  Firrigation :=0;
  FETP :=0;
  FRU := 0;
  fRUSurface := 10*1.8; //mm  d'eau pour 10 cm de sol
  fRapportRURFU := 0.6666666;
  fBaseTemperature := 0;

  //initialisation variables calculées :
  FETR :=0;
  FETM :=0;
  FRdisponible := FRU; // par hypo on demarre avec reserves pleines //
  FRsurvie :=0;
  Feaulessivee :=0;
  FTotalapport :=0;
  FcumulIrrigation :=0;
  FcumulPrecipitation :=0;
  FcumulTotalapport :=0;
  Fcumuleaulessivee :=0;
  FcumulETP :=0;
  FcumulETM :=0;
  FcumulETR :=0;
  FRFU :=0;
  FRS :=0;
  FCoefficientcultural :=0;
  FStadebetterave :=0;
end;

destructor TbilanHydrique.Destroy;
begin
  inherited Destroy;
end;

function TBilanHydrique.getElongationRacine: double;
begin
  Result := fElongationRacine
end;

procedure TbilanHydrique.SetRU(Value : double);
begin
  FRU := Value;
  FRFU := trunc(FRu*fRapportRURFU);
//  FRUSurface := trunc(FRu*(1-fRapportRURS));
  FRS  := trunc(FRu*(1-fRapportRURFU));

  // Stockage
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhRU, FRU);
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhRFU, FRFU);
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhRS, FRS);
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhStressHydrique, FStressHydrique);
    end;

end;

function TbilanHydrique.GetRU : double;
begin
  Result := FRU;
end;

function TBilanHydrique.GetRapportRURFU: double;
begin
  Result := FRapportRURFU;
end;

function TBilanHydrique.GetRUSurface: double;
begin
  Result := FRUSurface;
end;

function TBilanHydrique.GetRUSurfaceDisponible: double;
begin
  Result := RUSurface;
// faire un calcul en tenant compte du développement des racines
// a activer et tester : activée au 24/05/2011
  if fStadeBetterave=0 then
  fElongationRacine:=0;
  if fElongationRacine<10 then
     Result := RUSurface
   else
     Result := fElongationRacine*1.8;

  if Result > fru then result := fru;
end;

procedure TBilanHydrique.SetRapportRURFU(Value: double);
begin
  fRapportRURFU := value;
  setRu(fRu);
end;

procedure TBilanHydrique.SetRUSurface(Value: double);
begin
  fRUSurface := value;
end;


procedure TbilanHydrique.Setprecipitation(Value : double);
begin
  Fprecipitation := Value;
  FTotalapport := FTotalapport + Fprecipitation;
  // Stockage
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhP, Fprecipitation);
    end;
end;

function TbilanHydrique.Getprecipitation : double;
begin
  Result := Fprecipitation;
end;

procedure TbilanHydrique.Setirrigation(Value : double);
begin
  Firrigation := Value;
  FTotalapport := FTotalapport + Firrigation;
  // Stockage
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhIrrigation, Firrigation);
    end;
end;

function TbilanHydrique.Getirrigation : double;
begin
  Result := Firrigation;
end;

procedure TbilanHydrique.SetETP(Value : double);
begin
  FETP := Value;
  // Stockage
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhETP, FETP);
    end;
end;

function TbilanHydrique.GetETP : double;
begin
  Result := FETP;
end;

procedure TbilanHydrique.SetKc(Value : double);
begin
  FCoefficientCultural := Value;
  // Stockage
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhKc, FcoefficientCultural);
    end;
end;
function TbilanHydrique.GetKc : double;
begin
  Result := FCoefficientCultural;
end;

procedure TbilanHydrique.InitProcess;
begin
  If (FRdisponible = 0) then
    // Sol saturé en eau
    FRDisponible := FRu;
  // Sinon réserves en eau non saturées (Rdisponible < RU)
  // on laisse la valeur de Rdisponible
    fElongationRacine := 0;
end;

procedure TbilanHydrique.Process (aStock : TStockageDonnees);
begin
  // Données manquantes = valeur nulle
  if FPrecipitation = -999 then
     FPrecipitation := 0;
  if FETP = -999 then
     FETP := 0;

  //1. Conversion ETP --> ETM
  FETM := FETP*CoefficientCultural;

  // Epuisement de la réserve de surface évaporable
  if (CoefficientCultural<=0.55) and ((FRu-fRdisponible) > RuSurfaceDisponible) then
     begin
(*
       if (FRuSurfaceDisponible) > 0 then
           FRuSurfaceDisponible := (FRu-fRdisponible)*((FRu-fRdisponible)/FRuSurfaceDisponible)
         else
           FRuSurfaceDisponible := 0;
*)
//       FETR := FETM * (FRuSurfaceDisponible/FRuSurface);

       if (FRuSurface-(FRu-fRdisponible)) > 0 then
          FETR := FETM * ((FRuSurface-FRu-fRdisponible)/RuSurfaceDisponible)
        else
          FETR := FETM * 0;//((FRuSurface-FRu-fRdisponible)/FRu);
     end
   else
     begin
      //2. passage ETM --> ETR
      if (FRS > FRdisponible) then
         // si on a utilisé réserve de survie : ETR = ETM * (Rdispo/RS)
         FETR := FETM * (FRdisponible / RS)
       else
         // si reserve de survie complète : ETR = ETM
         FETR := FETM;
     end;

  //3. Calcul de la nouvelle Réserve disponible
  FRdisponible := FRdisponible + Fprecipitation + Firrigation - FETR;
  if (FRdisponible > FRU) then
    begin
      // Calcul qté eau lessivée
      Feaulessivee :=  FRdisponible - FRU;
      // toute la Ru est disponible
      FRdisponible := FRU;
    end
  else
    Feaulessivee := 0;

  // pas de reserve en eau negative...
  if (FRdisponible < 0) then
     FRdisponible := 0;

  // Edition des cumuls
  FcumulIrrigation := FcumulIrrigation + FIrrigation;
  FcumulPrecipitation := FcumulPrecipitation + FPrecipitation;
  if fTemperatureMoyenne > fBaseTemperature then
     FcumulTemperature := FcumulTemperature + (FTemperatureMoyenne-fBaseTemperature);
  FcumulTotalApport := FcumulTotalApport + FTotalApport;
  FcumulETP := FcumulETP + FETP;
  FcumulETM := FcumulETM + FETM;
  FcumulETR := FcumulETR + FETR;
  Fcumuleaulessivee := Fcumuleaulessivee + Feaulessivee;

  // calcul du stress hydrique

  if fRDisponible >= trunc(FRu*fSeuilStressHydrique) then
     fStressHydrique := 1
   else
     begin
     (*  fStressHydrique := frdisponible*((1-fPlancherStressHydrique)/trunc(FRu*(1-fSeuilStressHydrique)))+
                          fPlancherStressHydrique;   *)
      //Modification au 15/07/2010
     fStressHydrique := frdisponible*((1-fPlancherStressHydrique)/trunc(FRu*fSeuilStressHydrique))+
                          fPlancherStressHydrique;
     end;

  // Stockage
  if (aStock <> nil) then
    begin
      // Données simples :
      aStock.Add(FCurrentDate, sdbhETM, FETM);
      aStock.Add(FCurrentDate, sdbhETR, FETR);
			aStock.Add(FCurrentDate, sdbhLessivage, Feaulessivee);
			aStock.Add(FCurrentDate, sdbhEauSol, FRdisponible);
      aStock.Add(FCurrentDate, sdbhStressHydrique, FStressHydrique);

			if FRdisponible=FRU then
				aStock.Add(FCurrentDate, sdbhJourDisponible, 0)
			else
			 begin
				 if FRdisponible>FRU*0.9 then
					 aStock.Add(FCurrentDate, sdbhJourDisponible, 2)
				 else
					 aStock.Add(FCurrentDate, sdbhJourDisponible, 1)
			 end;

			// Cumul :
      aStock.Add(FCurrentDate, sdbhSommePLuviometrie, FcumulPrecipitation);
      aStock.Add(FCurrentDate, sdbhSommeLessivage, Fcumuleaulessivee);
      aStock.Add(FCurrentDate, sdbhSommeIrrigation, FcumulIrrigation);
      aStock.Add(FCurrentDate, sdbhSommeTemperature, FcumulTemperature);

  // si Semis raz du cumul de temperature
  if aStock.DateValeur(sdbhOperation,IdSemis) = fCurrentDate then
     fCumulTemperature := 0;
    end;


  //RAZ apports
  if (Firrigation > 0) then Firrigation := 0;

end;

procedure TBilanHydrique.setElongationRacine(const Value: double);
begin
  fElongationRacine := value;

end;

function TBilanHydrique.GetTemperatureMaxi: double;
begin
  Result := FTemperatureMaxi;
end;

function TBilanHydrique.GetTemperatureMini: double;
begin
  Result := FTemperatureMini;
end;

function TBilanHydrique.GetTemperatureMoyenne: double;
begin
  Result := FTemperatureMoyenne;
end;

procedure TBilanHydrique.SetTemperatureMaxi(const Value: double);
begin
  FTemperatureMaxi := Value;
  // Stockage de la température
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhTMax, FTemperatureMaxi);
    end;
end;

procedure TBilanHydrique.SetTemperatureMini(const Value: double);
begin
  FTemperatureMini := Value;
  // Stockage de la température
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhTMin, FTemperatureMini);
    end;
end;

procedure TBilanHydrique.SetTemperatureMoyenne(const Value: double);
begin
  FTemperatureMoyenne := Value;
  // Stockage de la température
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhT, FTemperatureMoyenne);
    end;
end;


function TBilanHydrique.GetPlancherStressHydrique: double;
begin
  Result := fPlancherStressHydrique;
end;

function TBilanHydrique.GetSeuilStressHydrique: double;
begin
  Result := fSeuilStressHydrique;
end;

function TBilanHydrique.GetStadebetterave: integer;
begin
  Result := fStadebetterave
end;

procedure TBilanHydrique.SetPlancherStressHydrique(const Value: double);
begin
  fPlancherStressHydrique := value;
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhPlancherStressHydrique, FPlancherStressHydrique);
    end;
end;

procedure TBilanHydrique.SetSeuilStressHydrique(const Value: double);
begin
  fSeuilStressHydrique := value;
  if (ObjStockageBilanHydrique <> nil) then
    begin
      ObjStockageBilanHydrique.Add(FCurrentDate, sdbhSeuilStressHydrique, FSeuilStressHydrique);
    end;
end;

procedure TBilanHydrique.setStadebetterave(const Value: integer);
begin
  fStadebetterave := value;
end;

end.
