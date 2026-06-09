{ 13/11/2011 18:29:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 07/03/2006 10:58:52 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/06/2005 11:11:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 01/06/2005 18:18:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 14/06/2004 14:57:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/11/2003 18:14:50 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/07/2003 14:22:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit CtnIrrigation_ccLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, wpToolsInterface, HeCtn, ctnsystools;
  
type
  TMasterCtnIrrigation_cc = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : string;
    FIDOBJLOC : longint;
    procedure SetIdentobj (Value : string);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor destroy; override;
    Property Identobj : string read FIdentobj write SetIdentobj;
    Property IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_Identobj : string read FIdentobj write SetIdentobj;
    Property _01_IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  public
    procedure DoReport (Report:TComponent); override;
  private
  public
 end;

  TCustCtnIrrigation_cc = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : string;
    FIDOBJLOC : longint;
    FIDRECORD : longint;
    FIDAnnee : integer;
    FIDStation : integer;
    Fru : longint;
    Frfu : longint;
    Fremplissage : longint;
    FDateremplissage : TDate;
    FDateDebutCalcul : TDate;
    FDateFinCalcul : TDate;
    procedure SetIdentobj (Value : string);
    Procedure SetIdannee (Value : integer);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property Identobj : string read FIdentobj write SetIdentobj;
    Property IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDAnnee : integer read FIDAnnee write SetIdAnnee;
    Property IDStation : integer read FIDStation write FIDStation;
    Property Ru : integer read Fru write Fru;
    Property Rfu : integer read Frfu write Frfu;
    Property Remplissage : integer read FRemplissage write FRemplissage;
    Property DateRemplissage : TDate read FDateRemplissage write FDateRemplissage;
    Property DateDebutCalcul : TDate read FDateDebutCalcul write FDateDebutCalcul;
    Property DateFinCalcul : TDate read FDateFinCalcul write FDateFinCalcul;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_Identobj : string read FIdentobj write SetIdentobj;
    Property _01_IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDAnnee : integer read FIDAnnee write SetIdAnnee;
    Property _05_IDStation : integer read FIDStation write FIDStation;
    Property _06_Ru : integer read Fru write Fru;
    Property _07_Rfu : integer read Frfu write Frfu;
    Property _08_Remplissage : integer read FRemplissage write FRemplissage;
    Property _09_DateRemplissage : TDate read FDateRemplissage write FDateRemplissage;
    Property _10_DateDebutCalcul : TDate read FDateDebutCalcul write FDateDebutCalcul;
    Property _11_DateFinCalcul : TDate read FDateFinCalcul write FDateFinCalcul;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnIrrigation_cc = class(TCustCtnIrrigation_cc)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function getAliasDatabase: String; override;
    function GetTableName : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  private
    Function GetEauDisponible : Integer;
    Function IdStationPluvioToIdStationEvapo(idstation : Integer) : Integer;
    // Procedure SetIdentobjFromIdAnnee;
    Function GetComment : String;
  public
    Property EauDisponible : integer read GetEauDisponible;
    Property Comment : String read GetComment;
    Procedure CalculeEauInitiale;
    Procedure SauveEauInitiale;
    Procedure Calcule;
    Procedure CalculeSerie(RuMaximale, RuMinimale, RuPas : integer);
    Procedure LectureBaseEauInitiale;

    Procedure SetIdanneeFromDate(aDate : TDate);
  end;

procedure Register;

implementation

uses
  CtnDBTools,IDDictios,Dictios,CtnConsts,Variants,
  // Date100%
  UBilanHydrique,
  CtnHecTeo50Lib, CtnHecIrd50Lib,
  CtnHecStm50Lib,
  constantesMeteo, CtnIrrigation_kclib;

constructor TMasterCtnIrrigation_cc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

destructor TMasterCtnIrrigation_cc.Destroy;
begin
  inherited Destroy;
end;

procedure TMasterCtnIrrigation_cc.SetIdentobj (Value : string);
begin
  if not Modified then
     if Value <> FIdentobj then Modified := true;
  FIdentobj := Value;
end;

procedure TMasterCtnIrrigation_cc.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnIrrigation_cc.CreateWithDataset (self);
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnIrrigation_cc.Doreport(report:TComponent);
begin
  inherited Doreport (Report);
end;

constructor TCustCtnIrrigation_cc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'idannee,idstation'
end;

procedure TCustCtnIrrigation_cc.SetIdentobj (Value : string);
begin
  if not Modified then
     If Value <> FIdentobj then Modified:=True;
  FIdentobj := Value;
end;

class procedure TCustCtnIrrigation_cc.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdOrdre) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdAnnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Station météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ru') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Réserve utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('rfu') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Réserve facilement utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnIrrigation_cc.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject;
end;

procedure TCustCtnIrrigation_cc.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);
end;

function TCtnIrrigation_cc.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnIrrigation_cc;
end;

function TCtnIrrigation_cc.getAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;


function TCtnIrrigation_cc.GetTableName : String;
begin
  Result := 'IRRIGATION_CC';
end;


function TCtnIrrigation_cc.GetEauDisponible : Integer;
begin
  if (Remplissage = 100) then
    result := Ru
  else
    result := trunc(Ru * Remplissage /100);
end;

{ Correspondance pour les stations de pluvio vers la station evapo associée}
function TCtnIrrigation_cc.IdStationPluvioToIdStationEvapo(idstation : Integer) : Integer;
var
  stm : TCtnHECSTM50;

begin
  Result := 0;
      // correspondance station météo utilisées pour l'évapo
      // si la station sélectionnée ne possède pas ces données
  stm := TCtnHECSTM50.CreateWithDataset(nil,Self.CtnSession);
  try
    stm.IDSTATION := idstation;
    stm.Load;
    if stm.IDSTATION_ETP = 0 then
       Result := stm.IDSTATION
     else
       Result := stm.IDSTATION_ETP;
  finally
    stm.Free;
  end;

  if Result = 0 then
  case idstation of
    2037002 :
     // AULNOIS SOUS LAON (02) - METEO FRANCE --> SAINT QUENTIN (02) - METEO FRANCE
     Result := 2320001;
    62298001 :
       // CAMBRAI (62) - METEO FRANCE --> SAINT QUENTIN (02) - METEO FRANCE
     Result := 2320001;
    28300002 :
         // POINVILLE (28) - METEO FRANCE --> ORLEANS (45) - METEO FRANCE
     Result := 45055001;
    39526003 :
           // TAVAUX (39) - METEO FRANCE	--> DIJON (21) - METEO FRANCE
     Result := 21473001;
    91103001 :
           // BRETIGNY (91) - METEO FRANCE	--> MELUN ( 77 Montereau/Jard) - METEO FRANC
     Result := 77306001
    else
      // Cas général
      Result := IdStation;
  end;

(*
  If (IDStation = 2037002) then
     // AULNOIS SOUS LAON (02) - METEO FRANCE --> SAINT QUENTIN (02) - METEO FRANCE
     Result := 2320001
  else
     If (IDStation = 62298001) then
       // CAMBRAI (62) - METEO FRANCE --> SAINT QUENTIN (02) - METEO FRANCE
        Result := 2320001
     else
       If (IDStation = 28300002) then
         // POINVILLE (28) - METEO FRANCE --> ORLEANS (45) - METEO FRANCE
         Result := 45055001
       else
         If (IDStation = 39526003) then
           // TAVAUX (39) - METEO FRANCE	--> DIJON (21) - METEO FRANCE
           Result := 21473001
       else
         If (IDStation = 91103001) then
           // BRETIGNY (91) - METEO FRANCE	--> MELUN ( 77 Montereau/Jard) - METEO FRANC
           Result := 77306001
         else
           // Cas général
           Result := IdStation;
*)
end;


Procedure TCtnIrrigation_cc.SauveEauInitiale;
begin
  // Load;
  // Vérification si existe déjà ...
  //if (IDRECORD = 0) then
  //begin

    // Ajout nouvel enregistrement
    Modified := True;

    // Pour génération automatique de l'IdRecord
    // retiré temporairement le temps que la fonction GetNewId soit opérationelle ...
 //   IDRECORD := GetNewId;
 //   IDOBJLoc := IDRECORD * 100;

    // Attention laisser à 0
    // L'objet s'occupe de calculer une valeur unique ...
    // dans le pire des cas le trigger s'en chargera !
    IDRECORD := 0;
    // Permet d'avoir un idobjloc unique ...
    // car le idstation ne fait pas partie des CP
    IDOBJLoc := IdStation+Ru;

    // Stockage
    StoreCurrent;
  //end
end;

{
Calcule la date à la quelle un sol de ru définie sera à capacité au champ
si on atteint pas la capacité au champ on calcule la date à la quelle le remplissage est le plus important
ainsi que la quantité d'eau présente dans le sol à cette date
}

// 
Procedure TCustCtnIrrigation_cc.SetIdannee(value : integer);
begin
  FIDAnnee := value;
  FIdentobj := 'PACC' + IntToStr(FIDAnnee)
end;

{
simulations de reconstitution de la réserve
en eau du sol
}
Procedure TCtnIrrigation_cc.CalculeEauInitiale;
var
  AYear, AMonth, ADay: Word;
  aReal : Real;
  CurrentDate, DebutDate, FinDate : Integer;
  B1, B2, B3, B4, B5, B6, B7, B8, B9, B10 : TBilanHydrique;
  Ecart, MinEauDispoMoy, MinEauDispoET : real;
//  ObjSession : TCtnSession;

  ObjEvapo : TMasterCtnHECTEO50;
  ObjPluvio : TMasterCtnHECTEO50;

  ObjDetailEvapo  : TCustCtnHECTEO50;
  ObjDetailPluvio : TCustCtnHECTEO50;
  ObjDetailIrrigation : TCustCtnhecird50;

  ObjKc : TMasterCtnIrrigation_kc;

  EauDispoMoy, EauDispoET : real;

begin

//  ObjSession := TCtnSession.Create(nil);
//  ObjSession.CurrentUser := false;

  ObjEvapo := TMasterCtnHECTEO50.Create(nil);
  ObjPluvio := TMasterCtnHECTEO50.Create(nil);
  ObjKc := TMasterCtnIrrigation_kc.create(nil);
  try

  ObjEvapo.CtnSession := self.CtnSession;
  ObjEvapo.CreateCtnLink := True;
  ObjEvapo.CtnDetail.ResetDBFieldInfo (dbftnone);
  ObjEvapo.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','ETP'],dbftInputOutput);

  ObjPluvio.CtnSession := self.CtnSession;
  ObjPluvio.CreateCtnLink := True;
  ObjPluvio.CtnDetail.ResetDBFieldInfo (dbftnone);
  ObjPluvio.CtnDetail.SetDBFieldInfo (['idstation','annee','mois','jour','heure','RT'],dbftInputOutput);

  ObjKc.CtnSession := self.CtnSession;
  ObjKc.CreateCtnLink := True;

   // Années antérieures à 2003 non def ...
   // utilise valeurs de 2003 ...
   if (FIDAnnee < 2003) then
     ObjKc.Identobj := 'PAKC' + IntToStr(2003)
   else
     ObjKc.Identobj := 'PAKC' + IntToStr(FIDAnnee);

  ObjKC.Load;

  // MinEcartDate := 0;
  EauDispoMoy := 0;
  EauDispoET := FRU * FRU * 10;  // etre sur > à la pemière somme des écarts
  MinEauDispoMoy := 0;

//  MinEauDispoET
  // en dur
  DebutDate := trunc(EncodeDate(FIDAnnee-1, 11, 1));
  FinDate := trunc(EncodeDate(FIDAnnee, 4, 1));

  DateDebutCalcul := DebutDate;
  DateFinCalcul := FinDate;

  //Create Bilans
  B1:= TBilanHydrique.Create(1);
  B2:= TBilanHydrique.Create(1);
  B3:= TBilanHydrique.Create(1);
  B4:= TBilanHydrique.Create(1);
  B5:= TBilanHydrique.Create(1);
  B6:= TBilanHydrique.Create(1);
  B7:= TBilanHydrique.Create(1);
  B8:= TBilanHydrique.Create(1);
  B9:= TBilanHydrique.Create(1);
  B10 := TBilanHydrique.Create(1);
  try
  // Chargement des donnés
  // Pluvio
      ObjPluvio.ChargePeriode := True;
      ObjPluvio.IDSTATION := FIDStation;
      // Date Debut bilan
      DecodeDate(DebutDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      ObjPluvio.ANNEE := AYear;
      ObjPluvio.MOIS := AMonth;
      ObjPluvio.JOUR := ADay;

      // Date Fin bilan
      DecodeDate(FinDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      ObjPluvio.ANNEEFin := AYear;
      ObjPluvio.MOISFin := AMonth;
      ObjPluvio.JOURFin := ADay;

      ObjPluvio.Load;

  // Evapo
      ObjEvapo.ChargePeriode := True;

      // En dur à modifier ...
      ObjEvapo.IDSTATION := IdStationPluvioToIdStationEvapo(ObjPluvio.IDSTATION);

      // Date Debut bilan
      DecodeDate(DebutDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      ObjEvapo.ANNEE := AYear;
      ObjEvapo.MOIS := AMonth;
      ObjEvapo.JOUR := ADay;

      // Date Fin bilan
      DecodeDate(FinDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }
      ObjEvapo.ANNEEFin := AYear;
      ObjEvapo.MOISFin := AMonth;
      ObjEvapo.JOURFin := ADay;

      ObjEvapo.Load;

    // initialisation des BH
    B1.Ru := Ru;
    B1.Rdisponible := FRu*0.1;
    B1.InitProcess;

    B2.Ru := Ru;
    B2.Rdisponible := FRu*0.2;
    B2.InitProcess;

    B3.Ru := Ru;
    B3.Rdisponible := FRu*0.3;
    B3.InitProcess;

    B4.Ru := Ru;
    B4.Rdisponible := FRu*0.4;
    B4.InitProcess;

    B5.Ru := Ru;
    B5.Rdisponible := FRu*0.5;
    B5.InitProcess;

    B6.Ru := Ru;
    B6.Rdisponible := FRu*0.6;
    B6.InitProcess;

    B7.Ru := Ru;
    B7.Rdisponible := FRu*0.7;
    B7.InitProcess;

    B8.Ru := Ru;
    B8.Rdisponible := FRu*0.8;
    B8.InitProcess;

    B9.Ru := Ru;
    B9.Rdisponible := FRu*0.9;
    B9.InitProcess;

    B10.Ru := Ru;
    B10.Rdisponible := FRu;
    B10.InitProcess;

    ///////////////////////////////////////////
    //      Balayage Obj Bilan Hydrique      //
    ///////////////////////////////////////////

  For CurrentDate := DebutDate to  FinDate do
  // balayage des jours de la date de début à la date de fin de bilan
  begin
    DecodeDate(CurrentDate, AYear, AMonth, ADay);  { éclate la date encodée en éléments }

  // Recuperation Pluvio de ce jour
  ObjDetailPluvio := ObjPluvio.ObjectItems[ObjPluvio.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
  If (ObjDetailPluvio <> nil) then
    begin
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
    end
  else
    begin
      B1.precipitation := 0;
      B2.precipitation := 0;
      B3.precipitation := 0;
      B4.precipitation := 0;
      B5.precipitation := 0;
      B6.precipitation := 0;
      B7.precipitation := 0;
      B8.precipitation := 0;
      B9.precipitation := 0;
      B10.precipitation := 0;
    end;
    
    // Envoi du nouveau kc au model
    try
      aReal := 0;
      // Kc sol nu ap récolte
      aReal := ObjKC.GetKcFromStade(1512956,0,0,0,0);
    finally
      B1.CoefficientCultural := aReal;
      B2.CoefficientCultural := aReal;
      B3.CoefficientCultural := aReal;
      B4.CoefficientCultural := aReal;
      B5.CoefficientCultural := aReal;
      B6.CoefficientCultural := aReal;
      B7.CoefficientCultural := aReal;
      B8.CoefficientCultural := aReal;
      B9.CoefficientCultural := aReal;
      B10.CoefficientCultural := aReal;
    end;

  // Recuperation Evapo de ce jour
  ObjDetailEvapo := ObjEvapo.ObjectItems[ObjEvapo.ChercheDetail(ADay, AMonth, AYear)] as TCustCtnHECTEO50;
  If (ObjDetailEvapo <> nil) then
    begin
      B1.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B2.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B3.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B4.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B5.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B6.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B7.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B8.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B9.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      B10.ETP := ObjDetailEvapo.ValeurDonnee(LETP);
      //AddValueSerie(aChart, '',  CurrentDate, FDetailEvapo.ValeurDonnee(LRT));
    end
  else
    begin
      B1.Etp := 0;
      B2.Etp := 0;
      B3.Etp := 0;
      B4.Etp := 0;
      B5.Etp := 0;
      B6.Etp := 0;
      B7.Etp := 0;
      B8.Etp := 0;
      B9.Etp := 0;
      B10.Etp := 0;
    end;

      MinEauDispoMoy := (B1.Rdisponible + B2.Rdisponible + B3.Rdisponible + B4.Rdisponible + B5.Rdisponible + B6.Rdisponible + B7.Rdisponible + B8.Rdisponible  + B9.Rdisponible + B10.Rdisponible)/10;
      Ecart := (MinEauDispoMoy - B1.Rdisponible) * (MinEauDispoMoy - B1.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B2.Rdisponible) * (MinEauDispoMoy - B2.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B3.Rdisponible) * (MinEauDispoMoy - B3.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B4.Rdisponible) * (MinEauDispoMoy - B4.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B5.Rdisponible) * (MinEauDispoMoy - B5.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B6.Rdisponible) * (MinEauDispoMoy - B6.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B7.Rdisponible) * (MinEauDispoMoy - B7.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B8.Rdisponible) * (MinEauDispoMoy - B8.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B9.Rdisponible) * (MinEauDispoMoy - B9.Rdisponible);
      Ecart := Ecart + (MinEauDispoMoy - B10.Rdisponible) * (MinEauDispoMoy - B10.Rdisponible);

//    '  If (Ecart < EauDispoET) then
//    '    begin
//    '      FDateremplissage := CurrentDate;
//    '      EauDispoMoy := MinEauDispoMoy;
//    '      EauDispoET := Ecart;
//    '    end;

      If (EauDispoMoy < MinEauDispoMoy) then
        begin
          FDateremplissage := CurrentDate;
          EauDispoMoy := MinEauDispoMoy;
          EauDispoET := Ecart;
        end;

      If (Ecart = 0) then
      begin
        FDateremplissage := CurrentDate;
        break;
      end;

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
    end; // fin balayage date

    // Résultats
    if (EauDispoMoy < Fru ) then
      Fremplissage := trunc( EauDispoMoy / Fru * 100)
    else
      Fremplissage := 100;

     // libération des bilans
     finally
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
     end;

  finally
    ObjEvapo.Free;
    ObjPluvio.Free;
    ObjKc.Free;
  end;
  // Pour que le store soit efficace
  Modified := True;
end;

{ de Ru = RuMaximale à RuMinimale par pas de RuPas
 Fait les simulations de reconstitution des réserves en eau
 s'arrète pour la première simulation ou Ru = 100%
 Stocke les valeurs calculées }
Procedure TCtnIrrigation_cc.CalculeSerie(RuMaximale, RuMinimale, RuPas : integer);
var
  I : Integer;
begin
  I := RuMaximale;
  while (I >= RuMinimale) do
    begin
      Ru := I;
      Calcule;
      // stocke les valeur jusqu'à 100
      if (Remplissage = 100) then
        Exit;
      Dec(I, RuPas);
    end;
end;

Procedure TCtnIrrigation_cc.Calcule;
begin
  CalculeEauInitiale;
  SauveEauInitiale;
end;

{ pour une Ru / Année
 Recherche la valeur de remplissage / date du remplissage 
 correspondante }
Procedure TCtnIrrigation_cc.LectureBaseEauInitiale;
var
  aRu : Integer;

begin
  aRu := Ru;
  // Recherche de lapremière Ru pour laquelle Remplissage = 100
  Locate('IDANNEE;IDSTATION;REMPLISSAGE', VarArrayOf([IDAnnee, IDStation, 100]));
  if (aRu <= Ru) then
     else
    // Remplissage incomplet des réserves ...
    // Recherche des données pour la RU juste supérieure
    if (aRu mod 10 = 0) then
      // Ru doit être dans la base
      Locate('IDANNEE;IDSTATION;RU', VarArrayOf([IDAnnee, IDStation, (aRu div 10)  * 10 ]))
    else
      // Arrondi à la Ru supérieure
      Locate('IDANNEE;IDSTATION;RU', VarArrayOf([IDAnnee, IDStation, ((aRu div 10) + 1) * 10 ]));

  // Expression du résultat pour Ru envoyée
  Ru := aRu
end;

Procedure TCtnIrrigation_cc.SetIdanneeFromDate(aDate : TDate);
var
  aDay, AMonth, aYear : word;
begin
  DecodeDate(aDate, aYear, aMonth, aDay);
  FIDAnnee := aYear;
end;

Function TCtnIrrigation_cc.GetComment : String;
begin
  Result := 'test';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnIrrigation_cc]);
  RegisterComponents(stHeobject,[TMasterCtnIrrigation_cc]);
end;


Initialization
  try
    RegisterClasses([TCustCtnIrrigation_cc,TCtnIrrigation_cc]);
    RegisterClasses([TMasterCtnIrrigation_cc]);
  except
  end;
end.
