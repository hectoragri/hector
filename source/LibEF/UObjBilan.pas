{ 24/03/2016 23:20:31 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/03/2016 23:36:33 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/08/2015 08:36:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.144)  }
{ 02/06/2015 23:06:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.78)  }
{ 02/06/2015 19:58:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.78)  }
{ 31/05/2015 23:08:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.22)  }
{ 24/05/2015 18:06:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 28/12/2014 00:51:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 13/11/2011 18:30:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 01/07/2011 20:07:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 28/06/2010 22:54:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/06/2010 23:45:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.168)  }
{ 23/06/2010 21:35:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.2.155)  }
{ 23/06/2010 13:46:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.43.2.155)  }
{ 20/06/2010 16:05:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/05/2010 00:01:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/05/2010 23:17:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit UObjBilan;
// codage / decodage sous forme de xml
// de fichiers

interface

uses
  Windows, SysUtils, Classes,
  Graphics, Controls,
  Forms, Dialogs,
  StdCtrls, UPlageDates,
  HeCtn,HeCtnSession,
  constantesEF,
  ctnSystools;

type
{Description de l'objet et de ses fonctionalités}
  TobjBilan = class(TObject)
  private
    { Déclarations privées }
    FAliasDatabaseName : Ansistring;
    FIpSite : Ansistring;
    FSession : TCtnSession;
    FCommune : AnsiString;
    FSucrerie : AnsiString;
    FCodeInsee : AnsiString;
    FLambert2X : double;
    flatitude : double;
    fLongitude : double;
    fZoom : integer;
    FLambert2Y : double;
    fDecimalSeparator : char;
    FBilanFilename : String;
    FDateDebutBilan : Tdate;
    FEauDebutBilan : Integer;
    FDateFinBilan : Tdate;
    FDateDebutAffichage : Tdate;
    FDateFinAffichage : Tdate;
    FDateCourante : Tdate;
    FDateDebutSimulation : Tdate;
    FDateFinSimulation : Tdate;
    FJourDebutSimulation : Tdate;
    // Date pour la quelle on calcule le bilan
    // bilan du 1er janv 2002 - sept 2002 calculé à DateCourante = 15 juillet 2002
    FTourDeauAuto : Boolean;
    FTourdeauAutoQuantite : Integer;
    FDateDebutIrrigation : Tdate;
    FDateFinIrrigation : Tdate;
    FPlageInterdictionIrrigation : TPlageDateCollection;
    FParcelleName : String;
    FRU : Integer;   // params de sol
    FTextureSol : String;
    FRUSurface : double;   // params de sol
    FRapportRURFU : double;   // params de sol
    FCouvertureDuSol : Boolean;
    FBetteraveSemisDate : Tdate;
    FBetteraveLeveeDate : Tdate;
    fBetteraveSeuilLevee : integer;
    fBetteraveStadeLeveeAutomatique : Boolean;
    FBetteraveCouvertureDate : Tdate;
    fBetteraveSeuilCouverture : integer;
    fBetteraveStadeCouvertureAutomatique : Boolean;
    FBetteraveSenescenceDate : Tdate;
    FBetteraveRecolteDate : Tdate;
    FIDBetteraveVariete : integer;
    FTourDeauFilename : String;
    FTourDeauXML : String;
    FPrecipitationAuto : Boolean;
    FPrecipitationFilename : String;
    FPrecipitationReleve : String;
    FPrecipitationXML : String;
    FPrecipitationIDStation : integer;
    FPrecipitationReleveEtStation : Boolean;
    FPrecipitationDateDebutReleve : Tdate;
    FPrecipitationRelevePonctuelEtStation : Boolean;
    FETPAuto : Boolean;
    FETPFilename : String;
    FETPReleve : String;
    FETPXml : String;
    FETPIDStation : integer;
    FETPReleveEtStation : Boolean;
    FETPDateDebutReleve : Tdate;
    FEtpSeuilMaxi : real;
    //FAnneeEncours : Integer;
    FGraphWidth : Integer;
    FGraphHeight : Integer;
    FGraphePrevision,
    FCommentairePrevision : boolean;
    FSystemeDexploitation : TOsType;
    FDestinationFormat : String;

    FuseModelCroissance : boolean;
    FCroissanceK1: string;
    FCroissanceK3: string;
    FLaiToMSK0: string;
    fCalculStressHydrique : boolean;

    fStressHydrique_seuil : double;
    fStressHydrique_plancher : double;

    fStressThermique_seuil : double;
    fStressThermique_plancher : double;
    fStressThermique_coef : double;

    fUniteMSRI: longint;
    fMSRI: double;
    fDateMSRI: TDate;
    fIntegraleCouverture : double;
    fDateIntegraleCouverture : TDate;

    FValeurLAI1 : double;
    FDateLAI1 : Tdate;
    FValeurLAI2 : double;
    FDateLAI2 : Tdate;
    FValeurLAI3 : double;
    FDateLAI3 : Tdate;
    FValeurLAI4 : double;
    FDateLAI4 : Tdate;

    fVersionPrevibet : integer;
    fVersionIrribet : integer;

//    fRendTerre :boolean;
    fTypeResultat : tTypeResultat;

    procedure SetBetteraveSeuilCouverture (value : integer);
    Procedure SetTourdeauAutoQuantite(value : Integer);
    Procedure SetRU(value : Integer);
    Procedure SetRUSurface(value : double);
    Procedure SetRapportRURFU(value : double);
    Function GetAsXmlFileString : String;
    Procedure SetAsXmlFileString(value : String);
    Function  GetCampagne : Integer;
    function getPrecipitationLatitude : double;
    function getPrecipitationLongitude : double;
{$ifdef HectorLib}
    function GetStationMeteo (const Codeinsee,Variable : string) : integer;
    function InternalStationMeteo2 (Codepostal : string; const Variable : string) : longint;
    function InternalGetStationLatitude (IdStationMeteo : integer) : double;
    function InternalGetStationLongitude (IdStationMeteo : integer) : double;
{$endif}
    function GetDateCourante: Tdate;
    procedure SetDateCourante(const Value: Tdate);
    function GetLatitude: double;
    function GetLongitude: double;
    function GetZoom: integer;
  public
    constructor Create;
    destructor Destroy;
    property AliasDatabaseName : Ansistring read FAliasDatabaseName Write fAliasDatabaseName;
    property IpSite : Ansistring read FIpSite Write fIpSite;
    property CtnSession :TCtnSession read fSession;
    { Déclarations publiques }
    function LocalDecimalSeparator : char;
    property BilanFilename : String read FBilanFilename write FBilanFilename;
    property DateDebutBilan : Tdate read FDateDebutBilan write FDateDebutBilan;
    property EauDebutBilan : Integer read FEauDebutBilan write FEauDebutBilan;
    property DateFinBilan : Tdate read FDateFinBilan write FDateFinBilan;
    property DateDebutAffichage : Tdate read FDateDebutAffichage write FDateDebutAffichage;
    property DateFinAffichage : Tdate read FDateFinAffichage write FDateFinAffichage;
    property DateCourante : Tdate read GetDateCourante write SetDateCourante;
    property DateDebutSimulation : Tdate read FDateDebutSimulation write FDateDebutSimulation;
    property DateFinSimulation : Tdate read FDateFinSimulation write FDateFinSimulation;
    property JourDebutSimulation : Tdate read FJourDebutSimulation write FJourDebutSimulation;
    property TourDeauAuto : Boolean read FTourDeauAuto write FTourDeauAuto;
    property IrrigationAuto : Boolean read FTourDeauAuto write FTourDeauAuto;
    property TourdeauAutoQuantite : Integer read FTourdeauAutoQuantite write SetTourdeauAutoQuantite;
    property DateDebutIrrigation : Tdate read FDateDebutIrrigation write FDateDebutIrrigation;
    property DateFinIrrigation : Tdate read FDateFinIrrigation write FDateFinIrrigation;
    property ParcelleName : String read FParcelleName write FParcelleName;
    property RU : Integer read FRU write SetRU ;
    property RapportRURFU : double read FRapportRURFU write SetRapportRURFU ;
    property RUSurface : double read FRUSurface write SetRUSurface ;
    property StressHydrique_seuil : double read fStressHydrique_seuil write fStressHydrique_seuil;
    property StressHydrique_plancher : double read fStressHydrique_plancher write fStressHydrique_plancher;
    property StressThermique_seuil : double read fStressThermique_seuil write fStressThermique_seuil;
    property StressThermique_plancher : double read fStressThermique_plancher write fStressThermique_plancher;
    property StressThermique_coef : double read fStressThermique_coef write fStressThermique_coef;
    property TextureSol : String read FTextureSol write FTextureSol;
    property CouvertureDuSol : Boolean read FCouvertureDuSol write FCouvertureDuSol;
    property BetteraveSemisDate : Tdate read FBetteraveSemisDate write FBetteraveSemisDate;
    property BetteraveLeveeDate : Tdate read FBetteraveLeveeDate write FBetteraveLeveeDate;
    property BetteraveSeuilLevee : integer read FBetteraveSeuilLevee write FBetteraveSeuilLevee;
    property BetteraveStadeLeveeAutomatique : boolean read FBetteraveStadeLeveeAutomatique write FBetteraveStadeLeveeAutomatique;
    property BetteraveCouvertureDate : Tdate read FBetteraveCouvertureDate write FBetteraveCouvertureDate;
    property BetteraveSeuilCouverture : integer read FBetteraveSeuilCouverture write SetBetteraveSeuilCouverture;
    property BetteraveStadeCouvertureAutomatique : boolean read FBetteraveStadeCouvertureAutomatique write FBetteraveStadeCouvertureAutomatique;
    property BetteraveSenescenceDate : Tdate read FBetteraveSenescenceDate write FBetteraveSenescenceDate;
    property BetteraveRecolteDate : Tdate read FBetteraveRecolteDate write FBetteraveRecolteDate;
    property IDBetteraveVariete : integer read FIDBetteraveVariete write FIDBetteraveVariete;

    property TourDeauFilename : String read FTourDeauFilename write FTourDeauFilename;
    property TourDeauXml : String read FTourDeauXml write FTourDeauXml;
    property PrecipitationAuto : Boolean read FPrecipitationAuto write FPrecipitationAuto;
    property PrecipitationFilename : String read FPrecipitationFilename write FPrecipitationFilename;
    property PrecipitationReleve : String read FPrecipitationReleve write FPrecipitationReleve;
    property PrecipitationXml : String read FPrecipitationXml write FPrecipitationXml;
    property PrecipitationIDStation : integer read FPrecipitationIDStation write FPrecipitationIDStation;

    property PrecipitationLongitude : double read getPrecipitationLongitude;
    property PrecipitationLatitude : double read getPrecipitationLatitude;

    property sucrerie : AnsiString read FSucrerie write FSucrerie;
    property Commune : AnsiString read FCommune write FCommune;
    property CodeInsee : AnsiString read FCodeInsee write FCodeInsee;
    property Lambert2X : double read FLambert2X write FLambert2X;
    property Lambert2Y : double read FLambert2Y write FLambert2Y;
    property Latitude : double read GetLatitude write FLatitude;
    property Longitude : double read GetLongitude write FLongitude;
    property Zoom : integer read GetZoom write FZoom;
    property PrecipitationReleveEtStation : Boolean read FPrecipitationReleveEtStation write FPrecipitationReleveEtStation;
    property PrecipitationDateDebutReleve : Tdate read FPrecipitationDateDebutReleve write FPrecipitationDateDebutReleve;
    property PrecipitationRelevePonctuelEtStation : Boolean read FPrecipitationRelevePonctuelEtStation write FPrecipitationRelevePonctuelEtStation;
    property ETPAuto : Boolean read FETPAuto write FETPAuto ;
    property ETPFilename : String read FETPFilename write FETPFilename;
    property ETPReleve : String read FETPReleve write FETPReleve;
    property ETPXml : String read FETPXml write FETPXml;
    property ETPIDStation : integer read FETPIDStation write FETPIDStation;
    property ETPReleveEtStation : Boolean read FETPReleveEtStation write FETPReleveEtStation;
    property ETPDateDebutReleve : Tdate read FETPDateDebutReleve write FETPDateDebutReleve;
    property ETPSeuilMaxi : real read FEtpSeuilMaxi write FEtpSeuilMaxi;

    property UseModelCroissance : boolean read FuseModelCroissance write FuseModelCroissance;
    property CroissanceK1: string read FCroissanceK1 write FCroissanceK1;
    property CroissanceK3: string read FCroissanceK3 write FCroissanceK3;
    property LaiToMSK0: string read FLaiToMSK0 write FLaiToMSK0;
    property MatiereSecheCouverture : double read FMSRI write FMSRI;
    property MSRI : double read FMSRI write FMSRI;
    property MSRIUnite : longint read fUniteMSRI write fUniteMSRI;
    property MSRIDate : TDate read fDateMSRI write fDateMSRI;
    property IntegraleCouverture : double read FIntegraleCouverture write FIntegraleCouverture;
    property IntegraleCouvertureDate : TDate read fDateIntegraleCouverture write fDateIntegraleCouverture;
    property CalculStressHydrique: boolean read FCalculStresshydrique write FCalculStressHydrique;

    property ValeurLAI1 : double read FValeurLAI1 write FValeurLAI1;
    property DateLAI1 : Tdate read FDateLAI1 write FDateLAI1;
    property ValeurLAI2 : double read FValeurLAI2 write FValeurLAI2;
    property DateLAI2 : Tdate read FDateLAI2 write FDateLAI2;
    property ValeurLAI3 : double read FValeurLAI3 write FValeurLAI3;
    property DateLAI3 : Tdate read FDateLAI3 write FDateLAI3;
    property ValeurLAI4 : double read FValeurLAI4 write FValeurLAI4;
    property DateLAI4 : Tdate read FDateLAI4 write FDateLAI4;

    property DestinationFormat : String read FDestinationFormat write FDestinationFormat;
    property GraphWidth : Integer read FGraphWidth write FGraphWidth;
    property GraphHeight : Integer read FGraphHeight write FGraphHeight;
    property GraphePrevision : Boolean read FGraphePrevision write FGraphePrevision;
    property CommentairePrevision : Boolean read FCommentairePrevision write FCommentairePrevision;
    property asXmlFileString : String read GetAsXmlFileString write SetAsXmlFileString ;
    property PlageInterdictionIrrigation : TPlageDateCollection read FPlageInterdictionIrrigation write FPlageInterdictionIrrigation;
    property SystemeDexploitation : TosType read FSystemeDexploitation write FSystemeDexploitation;
    property Campagne : Integer read GetCampagne;
    property VersionPrevibet : integer read fVersionPrevibet write fVersionPrevibet;
    property VersionIrribet : integer read fVersionIrribet write fVersionIrribet;

//    property RendTerre : boolean read fRendTerre write fRendTerre;
    property TypeResultat : tTypeResultat read fTypeResultat write fTypeResultat;
    
    Procedure LoadFromFileString(const Str : string);
    Procedure LoadFromSoapString(const Xml : String);
    Procedure Clear;
//    Function  LoadDataFromFileName(Dialog : Boolean; var Filename : String) : string;
    Function  SaveAsSoapString(const xmlPluvio, xmlEvapo, xmlTourdeau : string) : String; overload;
    Function  SaveAsSoapString(const xmlPluvio, xmlEvapo, xmlTourdeau, xmlLibre : string) : String; overload;

    Function  SaveAsFileString(const aFilename : string) : string;

    //    Procedure SaveDataToFileName(Dialog : Boolean; XML : String; var Filename: string);
    Function  StringListToStr(SL: TStringList) : String; // not usefull
    Function  CheckData : string;
    Function  CheckObjects : Boolean;
    procedure ChangeAnneeDates (aAnnee : integer);
  protected
end;

implementation

uses
  comctrls,  ctnconsts,
{$ifdef HectorLib}
  ComObj,
{$ifndef UseSoapOnly}
  FIBDatabase,FIBDataset,FIBQuery,
  DebugTools,
  LibTools,ctnFibDb,
{$endif}
{$endif}
  xmltools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
  XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
  XMLDataset;

constructor TObjBilan.Create;
begin
  inherited Create;
  FGraphWidth := 400;
  FGraphHeight := 400;
  FPlageInterdictionIrrigation := TPlageDateCollection.Create;
  fDecimalSeparator := formatSettings.decimalSeparator;
  FSession := TCtnSession.Create(nil);
{$ifdef appliitbservices}
  FSession.CurrentUser := true;
{$else}
  FSession.CurrentUser := false;
{$endif}
end;

destructor TObjBilan.Destroy;
begin
  FPlageInterdictionIrrigation.Free;
  FSession.Free;
  inherited Destroy;
end;

{$ifdef HectorLib}
function TObjBilan.GetStationMeteo (const Codeinsee, Variable : string) : integer;
var
  WebMeteoTools : variant;

begin
  Result := InternalStationMeteo2 (codeinsee,variable);
exit;
  if (CodeInsee = '') then exit;
  try
    WebMeteoTools := CreateOleobject (stWebMeteoTools);
    WebMeteoTools.IpSite := fipSite;
//      WebMeteoTools.AliasDatabase := DatabaseName;
    Result := WebMeteoTools.Station2(codeInsee,variable);
  except
  end;
end;

function TObjBilan.InternalStationMeteo2 (Codepostal : string; const Variable : string) : longint;
var
  st : string;
  fQuery : TCtnFIBCustomDataset;

begin
  result := 0;
  fQuery := TCtnFIBCustomDataset.Create(nil);
  try
    fQuery.Transaction:= TFIBTransaction.Create (fQuery);
    try
//      if ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false,FIPSite,'0',FSession.CurrentUser) then
      if fSession.ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false) then
       else
         Abort;
    except
      on E: Exception do
         begin
           ShowDebugError ('except:'+self.classname+'.GetStationMeteo '+E.Message);
           Raise;
         end;
    end;

    st := 'select * from meteo_getstation_from_cpt ('''+Codepostal+''','''+Variable+''')';
    fQuery.SelectSQL.Text := st;
    fQuery.Transaction.Active := true;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('station').AsInteger;
      fQuery.Close;
    except
    end;
  finally
    DisconnectQuery(fQuery,false);
//    fQuery.Transaction.Free;
    fQuery.Free;
  end;
end;


function TObjBilan.InternalGetStationLatitude (IdStationMeteo : integer) : double;
var
  st : string;
  fQuery : TCtnFIBCustomDataset;

begin
  result := 0;
  if  IdStationMeteo = 0 then exit;
  fQuery := TCtnFIBCustomDataset.Create(nil);
  try
    fQuery.Transaction:= TFIBTransaction.Create (fQuery);
    try
//      if ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false,FIPSite,'0',fSession.CurrentUser) then
      if fSession.ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false) then
       else
         Abort;
    except
      on E: Exception do
         begin
           ShowDebugError ('except:'+self.classname+'.GetStationMeteo '+E.Message);
           Raise;
         end;
    end;

    st := 'select latitude from hecstm50 where idstation = '''+inttostr(IdStationMeteo)+'''';
    fQuery.SelectSQL.Text := st;
    fQuery.Transaction.Active := true;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('latitude').AsFloat;
      fQuery.Close;
    except
    end;
  finally
    DisconnectQuery(fQuery,false);
//    fQuery.Transaction.Free;
    fQuery.Free;
  end;
end;

function TObjBilan.InternalGetStationLongitude (IdStationMeteo : integer) : double;
var
  st : string;
  fQuery : TCtnFIBCustomDataset;

begin
  result := 0;
  if  IdStationMeteo = 0 then exit;
  fQuery := TCtnFIBCustomDataset.Create(nil);
  try
    fQuery.Transaction:= TFIBTransaction.Create (fQuery);
    try
//      if ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false,FIPSite,'0',fSession.CurrentUser) then
      if fSession.ConnectQuery (fQuery,self.AliasDatabaseName,{Createtransaction}false) then
       else
         Abort;
    except
      on E: Exception do
         begin
           ShowDebugError ('except:'+self.classname+'.GetStationMeteo '+E.Message);
           Raise;
         end;
    end;

    st := 'select longitude from hecstm50 where idstation = '''+inttostr(IdStationMeteo)+'''';
    fQuery.SelectSQL.Text := st;
    fQuery.Transaction.Active := true;
    fQuery.Open;
    try
      if FQuery.RecordCount <> 0 then
         Result := FQuery.FieldByName('longitude').AsFloat;
      fQuery.Close;
    except
    end;
  finally
    DisconnectQuery(fQuery,false);
//    fQuery.Transaction.Free;
    fQuery.Free;
  end;
end;

{$endif}


function TobjBilan.LocalDecimalSeparator : char;
begin
  Result := fDecimalSeparator;
end;

Procedure TobjBilan.SetTourdeauAutoQuantite(value : Integer);
begin
  If (Value < 0 ) then
    FTourdeauAutoQuantite := 0
  else
    FTourdeauAutoQuantite := Value;
end;

Procedure TobjBilan.SetRu(value : Integer);
begin
  If (value < 0 ) then
    FRU := 0
  else
    FRU := Value;
end;

procedure TobjBilan.SetRapportRURFU(value: double);
begin
  if value = 0 then
     value := k_RapportRURFU(VersionIrribet);
  fRapportRURFU := value;
end;

procedure TobjBilan.SetRUSurface(value: double);
begin
  fRUSurface := value;
end;

Procedure TobjBilan.SetAsXmlFileString(value : String);
begin
  //  décompostion xml et affectation ...
  LoadFromFileString(Value);
end;

Function TobjBilan.GetAsXmlFileString : String;
begin
    // Génération xml à partir des valeur de l'obj
   Result := SaveAsSoapString('','',FTourDeauXML);
   // attention aux tours d'eau ... (dernier paramètre) 
end;

Function TobjBilan.GetCampagne : integer;
var
 a,m,d :word;
 a2,m2,d2 :word;

begin
  Result := 0;
  if (FDateDebutBilan = 0) then
    Result := Year(FDateFinBilan)
  else
    if (Year(FDateDebutBilan) = Year(FDateFinBilan)) then
      begin
        Result := Year(FDateDebutBilan);
      end
    else
      if ( Year(FDateFinBilan) - Year(FDateDebutBilan) = 1) then
        begin
          // Bilan sur une campagne (1 année + qq mois)
          Result := Year( trunc((FDateFinBilan + FDateDebutBilan) /2) );
        end
      else
        begin
          // Bilan sur + eur mois
          // Pas d'années de campagne ...
          // Change l'année de début par l'année de fin
          decodeDate(fdateFinBilan,a,m,d);
          decodeDate(fdateDebutBilan,a2,m2,d2);
          fDateDebutBilan := encodeDate(a-1,m2,d2);
          Result := a;
        end;
end;

function TobjBilan.GetDateCourante: Tdate;
begin
  Result := fDateCourante
end;

function TobjBilan.GetLatitude: double;
begin
  if fLatitude = 0 then
     fLatitude := PrecipitationLatitude;
  Result := FLatitude;
end;

function TobjBilan.GetLongitude: double;
begin
  if fLongitude = 0 then
     fLongitude := PrecipitationLongitude;
  Result := FLongitude;
end;

function TobjBilan.GetZoom: integer;
begin
  Result := FZoom;
end;

// public

Procedure TobjBilan.LoadFromFileString(const Str : string);
// Str : xml from a file stored on client
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodelist;
  anode : TDomNode;
  ch : string;


begin
    if Trim(Str)= '' then
     // Bilan clear; exit;
     Clear
    else
    try
(*
      // remplacement des virgules par des points
      if ( Pos(',', str) > 0 ) then
        str := ReplaceStrStr(str, ',', '.');
*)
      // parse xml
      XMLparser := TxmlToDomParser.Create(nil);
      try
        XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
        XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + str,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
        XMLdocument := XMLparser.ParseString(xmlversion + Str,'','',nil) as TDomDocument;
{$else}
        XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + str,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
        ch := XmlTagToString (XMLdocument, stDecimalSeparator);
        if ch <> '' then
           fDecimalSeparator := ch[1];

        CodeInsee := XmlTagToString (XMLdocument, stCodeInsee);
        Commune := XmlTagToString (XMLdocument, stCommune);
        Sucrerie := XmlTagToString (XMLdocument, sSucrerie);
        Lambert2X := XmlTagToFloat (XMLdocument, stLambert2X,fDecimalSeparator,0);
        Lambert2Y := XmlTagToFloat (XMLdocument, stLambert2Y,fDecimalSeparator,0);

        Latitude := XmlTagToFloat (XMLdocument, stLatitude,fDecimalSeparator,0);
        Longitude := XmlTagToFloat (XMLdocument, stLongitude,fDecimalSeparator,0);

        Zoom := XmlTagToInteger (XMLdocument, stZoom,0);

        VersionPrevibet := XmlTagToInteger (XMLdocument, sVersionPrevibet, 1);
        VersionIrribet := XmlTagToInteger (XMLdocument, sVersionIrribet, 1);

        // Internal destination format
        // Sert à identifier le type de client utilisé (version irribet / pages web)
        DestinationFormat := XmlTagToAttributeValue (XMLdocument, sDestinationFormat, sValue);

        // Date calcul du bilan hydrique
        DateDebutBilan := XmlTagToDate(XMLdocument, sDateDebutBilan);
        DateFinBilan := XmlTagToDate(XMLdocument,  sDateFinBilan);

        // quantité d'eau en début de bilan
        EauDebutBilan := XmlTagToInteger (XMLdocument, sEauDebutBilan,0);

        // Dates affichage du bilan
        DateDebutAffichage := XmlTagToDate(XMLdocument, sDateDebutAffichage);
        DateFinAffichage := XmlTagToDate(XMLdocument, sDateFinAffichage);

        // Date courante
        DateCourante := XmlTagToDate(XMLdocument,  sDateCourante,Now);

        // Nom de la parcelle
        ParcelleName := XmlTagToString (XMLdocument, sParcelleName);

        // Sol
        TextureSol := XmlTagToString (XMLdocument, stexturesol);
        RUSurface := XmlTagToFloat(XMLdocument, sRUSurface,fDecimalSeparator,10*1.8);
        RU := XmlTagToInteger (XMLdocument, sRU,0);
        // sEvapoSeuilMaxi
        ETPSeuilMaxi := XmlTagToFloat(XMLdocument,sEvapoSeuilMaxi,fDecimalSeparator);

        RapportRURFU := XmlTagToFloat(XMLdocument, sRapportRURS,fDecimalSeparator,k_RapportRURFU(VersionIrribet));
        if RapportRURFU = k_RapportRURFU(VersionIrribet) then
           RapportRURFU := XmlTagToFloat(XMLdocument, sRapportRURFU,fDecimalSeparator,k_RapportRURFU(VersionIrribet));

        StressHydrique_seuil := XmlTagToFloat(XMLdocument, sSeuilStressHydrique,fDecimalSeparator,k_Stresshydrique_seuil (VersionPrevibet));
        StressHydrique_plancher := XmlTagToFloat(XMLdocument, sPlancherStressHydrique,fDecimalSeparator,k_StressHydrique_plancher(VersionPrevibet));

        StressThermique_plancher := XmlTagToFloat(XMLdocument, sPlancherStressThermique,fDecimalSeparator,k_StressThermique_plancher(VersionPrevibet));
        StressThermique_seuil := XmlTagToFloat(XMLdocument, sSeuilStressThermique,fDecimalSeparator,k_StressThermique_seuil(VersionPrevibet));
        StressThermique_coef := XmlTagToFloat(XMLdocument, sCoefStressThermique,fDecimalSeparator,k_StressThermique_coef(VersionPrevibet));

        // Culture
        CouvertureDuSol := XmlTagToBoolean (XMLdocument, sCouvertureDuSol);
(*
        CouvertureDuSol := StrToBoolean (ch);
        if (ch = sTrue) then
           CouvertureDuSol := True
          else
           CouvertureDuSol := False;
*)

        // Dates betterave
        BetteraveSemisDate := XmlTagToDate(XMLdocument, sBetteraveSemisDate);
        BetteraveLeveeDate := XmlTagToDate(XMLdocument, sBetteraveLeveeDate);
        BetteraveSeuilLevee := XmlTagToInteger (XMLdocument, sBetteraveLeveeSeuil,150);
        BetteraveStadeLeveeAutomatique := StrToBoolDef(XmlTagToAttributeValue(XMLdocument,sBetteraveLeveeDate, 'auto'),false);
        if BetteraveStadeLeveeAutomatique then
           BetteraveLeveeDate := 0
         else
           if BetteraveLeveeDate = 0 then
              BetteraveStadeLeveeAutomatique := true;


        BetteraveCouvertureDate := XmlTagToDate(XMLdocument, sBetteraveCouvertureDate);
        BetteraveSeuilCouverture := XmlTagToInteger (XMLdocument, sBetteraveCouvertureSeuil,800);
        BetteraveStadeCouvertureAutomatique := StrToBoolDef(XmlTagToAttributeValue(XMLdocument,sBetteraveCouvertureDate, 'auto'),false);
        if BetteraveStadeCouvertureAutomatique then
           BetteraveCouvertureDate := 0
         else
           if BetteraveCouvertureDate = 0 then
              BetteraveStadeCouvertureAutomatique := true;

        BetteraveSenescenceDate := XmlTagToDate(XMLdocument, sBetteraveSenescenceDate);
        BetteraveRecolteDate := XmlTagToDate(XMLdocument, sBetteraveRecolteDate,EncodeDate (Year(betteraveSemisDate),10,20));

        // ID Variétés de betteraves (optionnel si pas de valeurs 0) :
        IDBetteraveVariete := XmlTagToInteger (XMLdocument, sIDBetteraveVariete, 0);

        // affichage automatique des Tours d'eau
        // possible que pour les clients web
        if (DestinationFormat = sDestFormClientLegerWeb) or
           (DestinationFormat= sDestFormClientSoap) then
          begin
            TourDeauAuto := XmlTagToBoolean(XMLdocument, sTourDeauAuto);
(*
            TourDeauAuto := StrToBoolean (ch);
            if (ch = sTrue) then
               TourDeauAuto := True
              else
               TourDeauAuto := False;
*)
            TourdeauAutoQuantite := XmlTagToInteger (XMLdocument, sTourdeauAutoQuantite ,35);
          end
        else
          begin
            TourDeauAuto := False;
            TourdeauAutoQuantite := 0;
          end;

        // Date debut et fin irrigation
        DateDebutIrrigation := XmlTagToDate(XMLdocument, sDateDebutIrrigation);
        DateFinIrrigation := XmlTagToDate(XMLdocument, sDateFinIrrigation);

        //Données tours d'eau
        aListe := GetListeFromTagName(XMLdocument, sTourdeauDatas);
        If (aListe = nil) then Exit;
        if (aListe.length > 0) then
           FTourDeauXML := _ListToCodeContent(aListe);

        // Pluvio
        PrecipitationAuto := XmlTagToBoolean (XMLdocument, sPluvioAuto);
(*
        PrecipitationAuto := StrToBoolean (ch);
        if (ch = sTrue) then PrecipitationAuto := True
          else
            PrecipitationAuto := False;
*)

        PrecipitationReleve := XmlTagToString (XMLdocument, sPluvioReleve);
        PrecipitationIDStation := XmlTagToInteger (XMLdocument, sPluvioIDStation);

{$ifdef HectorLib}
        if PrecipitationIDStation = 0 then
           PrecipitationIDStation :=  GetStationMeteo (CodeInsee,'PLUVIO');
{$endif}

        PrecipitationDateDebutReleve := XmlTagToDate(XMLdocument, sPluvioDateDebutReleve);
        PrecipitationReleveEtStation := XmlTagToBoolean (XMLdocument, sPluvioReleveEtStation);
(*
        PrecipitationReleveEtStation := StrToBoolean (ch);
        if (ch = sTrue) then
          PrecipitationReleveEtStation := True
        else
          PrecipitationReleveEtStation := False;
*)

        PrecipitationRelevePonctuelEtStation := XmlTagToBoolean (XMLdocument, sPluvioRelevePonctuelEtStation);
(*
        PrecipitationRelevePonctuelEtStation := StrToBoolean (ch);
        if (ch = sTrue) then
          PrecipitationRelevePonctuelEtStation := True
        else
          PrecipitationRelevePonctuelEtStation := False;
*)
        // ETP
        ETPAuto := XmlTagToBoolean (XMLdocument, sEvapoAuto);
(*
        ETPAuto := StrToBoolean (ch);
        if (ch = sTrue) then
           ETPAuto := True
          else
           ETPAuto := False;
*)
        ETPReleve := XmlTagToString (XMLdocument, sEvapoReleve);
        ETPIDStation := XmlTagToInteger (XMLdocument, sEvapoIDStation);

{$ifdef HectorLib}
        if ETPIDStation = 0 then
           ETPIDStation :=  GetStationMeteo (CodeInsee,'ETP');
{$endif}
        if ETPIDStation = 0 then ETPIdStation := PrecipitationIdStation;

        ETPDateDebutReleve := XmlTagToDate(XMLdocument, sEvapoDateDebutReleve);
        ETPReleveEtStation := XmlTagToBoolean (XMLdocument, sEvapoReleveEtStation);
(*
        ETPReleveEtStation := StrToBoolean (ch);
        if (ch = sTrue) then
          ETPReleveEtStation := True
        else
          ETPReleveEtStation := False;
*)

        // Taille Graphique
        GraphWidth := XmlTagToInteger (XMLdocument, sGraphWidth,400);
        GraphHeight := XmlTagToInteger (XMLdocument, sGraphHeight,400);

        // Prevision
        GraphePrevision := XmlTagToBoolean (XMLdocument, sGraphePrevision,true);
        CommentairePrevision := XmlTagToBoolean (XMLdocument, sCommentairePrevision,true);

        // date interdiction irrigation
        FPlageInterdictionIrrigation.Clear;
        aNode := DocToNode(XMLdocument, sPlageDateInterdictionIrrigation);
        if (aNode <> nil) then
          Ch := _NodeToCodeContent(aNode);
        if (ch <> '') then
          FPlageInterdictionIrrigation.asXML  := Ch;

        // Système d'exploitation
        ch := XmlTagToString(XMLdocument, sSystemeDexploitation);
        If (Ch <> '') then
          SystemeDexploitation := TosType(StrToIntDef(Ch,0))
        else
          // par défault si non défini
          SystemeDexploitation := OSWinNT;

        // Date calcul du bilan
        DateDebutBilan := XmlTagToDate(XMLdocument, sDateDebutSimulation,DateDebutBilan);
        DateFinBilan := XmlTagToDate(XMLdocument,  sDateFinSimulation,DateFinBilan);

        DateDebutAffichage := XmlTagToDate(XMLdocument, sDateDebutSimulation,DateDebutAffichage);
        DateFinAffichage := XmlTagToDate(XMLdocument,  sDateFinSimulation,DateFinAffichage);

        JourDebutSimulation := XmlTagToDate(XMLdocument, sJourDebutSimulation,DateCourante);
        DateCourante := JourdebutSimulation;

        // Matière sèche à la couverture
        // Chargement - dans table pour les valeurs par def comme Kc ...
        MatiereSecheCouverture := XmlTagToFloat (XMLdocument, sMatiereSecheCouverture, fDecimalSeparator, 0);
        MSRI := XmlTagToFloat (XMLdocument, sMSRI, fDecimalSeparator, 0);
        MSRIDate := XmlTagToDate(XMLdocument, sMSRIDate);
        MSRIUnite := XmlTagToInteger (XMLdocument, sMSRIUnite, 0);

        if msri = 0 then
           begin
             MSRI := XmlTagToFloat (XMLdocument, sMSRIData, fDecimalSeparator, 0);
             MSRIDate := XmlTagToDate(XMLdocument, sMSRIData);
//             MSRIUnite := XmlTagToInteger (XMLdocument, sMSRIUnite, 0);
           end;
        IntegraleCouverture := XmlTagToFloat (XMLdocument, sIntegraleLaiData, fDecimalSeparator, 0);
        IntegraleCouvertureDate := XmlTagToDate(XMLdocument, sIntegraleLaiData);
        IrrigationAuto := XmlTagToBoolean(XMLDocument,sIrrigationAuto,false);
        CalculStresshydrique := XmlTagToBoolean(XMLDocument,sCalculStressHydrique,true);

        // Model croissance
        useModelCroissance :=  XmlTagToBoolean (XMLdocument, sUseModelCroissance, False);

//        RendTerre := XmlTagToBoolean (XMLdocument, sRendTerre , False);
        typeResultat  :=  StrToTypeResultat (XmlTagToString (XMLdocument, sTypeResultat,sPrevision));

        //Coef température moyenne
        CroissanceK1 := XmlTagToString (XMLdocument, sCroissanceK1,k1_Croissance(VersionPrevibet));
        //Coef photopériode (peut être =1, car se compense avec k1, coef multiplicatifs)
        CroissanceK3 := XmlTagToString (XMLdocument, sCroissanceK3,k3_Croissance(VersionPrevibet));

        LaiToMsK0 := XmlTagToString (XMLdocument, sLaiToMsK0);

        ValeurLAI1 :=  XmlTagToFloat (XMLdocument, sValeurLAI1, fDecimalSeparator, 0);
        DateLAI1 := XmlTagToDate(XMLdocument, sDateLAI1);

        ValeurLAI2 := XmlTagToFloat (XMLdocument, sValeurLAI2, fDecimalSeparator, 0);
        DateLAI2 := XmlTagToDate(XMLdocument, sDateLAI2);

        ValeurLAI3 := XmlTagToFloat (XMLdocument, sValeurLAI3, fDecimalSeparator, 0);
        DateLAI3 := XmlTagToDate(XMLdocument, sDateLAI3);

        ValeurLAI4 := XmlTagToFloat (XMLdocument, sValeurLAI4, fDecimalSeparator, 0);
        DateLAI4 := XmlTagToDate(XMLdocument, sDateLAI4);

      finally
      end;
    finally
      XMLParser.Free;
    end;
end;

Procedure TobjBilan.LoadFromSoapString(const Xml : String);
// xml : xml in soap format ....
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;
  Ch : String;
begin
    if Trim(xml)= '' then exit;
    // Recupération Paramètres FileString
    LoadFromFileString(Xml);

    // Recupération Irrigation / Pluvio / Evapo
    if (TourDeauAuto Or PrecipitationAuto Or ETPAuto) then
    begin
    XMLparser := TxmlToDomParser.Create(nil);
    aListe := TDomNodeList.create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlVersion + Xml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
      try
        if (Not(PrecipitationAuto) or (PrecipitationReleveEtStation) or (PrecipitationRelevePonctuelEtStation) ) then
          begin
           aListe := GetListeFromTagName(XMLdocument, stPluvioDatas);
            if (aListe.length >0) then
              begin
                PrecipitationAuto := False;
                FPrecipitationXML := _ListToCodeContent(aListe);
              end
            else
              if (PrecipitationFilename = '') then PrecipitationAuto := True;
            //PrecipitationIDStation := DocToTextContent (XMLdocument, sPluvioIDStation);
          end;

        // climat:evapo
        if (Not(ETPAuto) or (ETPReleveEtStation) ) then
          begin
            aListe := GetListeFromTagName(XMLdocument, stEvapoDatas);
            if (aListe.length >0) then
              begin
                ETPAuto := False;
                FEtpXml := _ListToCodeContent(aListe);
              end
            else
              if (ETPFilename = '') then ETPAuto := True;
          end;

        // conduite agriculteur
        {
        }
      finally
      end;
    finally
      XMLParser.Free;
    end;
    end;
end;

procedure TobjBilan.Clear;
begin
  // mise à 0 des propriétés du bilan ...
  // Dates debut - fin bilan
  DateDebutBilan := 0;
  DateFinBilan := 0;
  // Dates betteraves
  BetteraveSemisDate := 0;
  BetteraveLeveeDate := 0;
  BetteraveCouvertureDate := 0;
  //BetteraveSenescenceDate := Now;

  // Date début de relevé quand données mixtes
  PrecipitationDateDebutReleve := Now;
  ETPDateDebutReleve := Now;
end;

function TobjBilan.SaveAsSoapString(const xmlPluvio, xmlEvapo, xmlTourdeau : string) : String;
begin
    result := SaveAsSoapString(xmlPluvio, xmlEvapo, xmlTourdeau, '');
end;

function TobjBilan.SaveAsSoapString(const xmlPluvio, xmlEvapo, xmlTourdeau, xmlLibre: string): String;
var
  s : TStringBuilder;

begin
    //  write object content into a xml scheme
    S := TStringBuilder.Create;
    try
      S.Clear;
      S.Append('<' + SParamBilanHydrique + '>');

      // xml contenant les paramètres de croissances
      // sans persistance
      S.Append(xmlLibre);

      // sol
      S.Append('<' + sSol + '>');
      S.Append(TagStr(sParcelleName,ParcelleName));
      S.Append(TagStr(sRU,IntToStr(RU)));
      S.Append(TagStr(stexturesol, TextureSol));
      S.Append(TagStr(srapportrurfu, FloatToStr(RapportRuRfu)));
      S.Append(TagStr(sCommune,commune));
      S.Append(TagStr(sSucrerie,Sucrerie));
      S.Append(TagStr(slatitude, FloatToStr(Latitude)));
      S.Append(TagStr(slongitude, FloatToStr(Longitude)));
      S.Append(TagStr(sZoom, IntToStr(zoom)));
      S.Append(TagStr(sCodeInsee, codeinsee));
      S.Append('</' + sSol + '>');

      // crop
      S.Append('<' + sPlante + '>');
        // boolean couverture du sol ??
      S.Append(TagBooleanStr(sCouvertureDuSol, CouvertureDuSol));

        //S.Add('<' + sBetteraveCouvertureDate + '>' +  FormatDateTime('dd/mm/yyyy', BetteraveCouvertureDate) + '</' + sBetteraveCouvertureDate + '>');

        S.Append(DateAsXmlTag(sBetteraveSemisDate, BetteraveSemisDate));
        S.Append(DateAsXmlTag(sBetteraveLeveeDate, BetteraveLeveeDate));
        S.Append(DateAsXmlTag(sBetteraveCouvertureDate, BetteraveCouvertureDate));
        S.Append(DateAsXmlTag(sBetteraveRecolteDate, BetteraveRecolteDate));

        // stade automatiques non écrits
        // ils sont rechergés avec leur valeur par defaut

        // ID variete :
        S.Append(TagStr(sIDBetteraveVariete,IntToStr(IDBetteraveVariete)));

      S.Append('</' + sPlante + '>');

      // climate
      S.Append('<' + sClimat + '>');
        // rainfall
      S.Append('<' + sPluvio + '>');
      S.Append(TagStr(sPluvioIDStation,IntToStr(PrecipitationIDStation)));
      S.Append(TagStr(sPluvioReleve,PrecipitationReleve));
      S.Append(xmlPluvio);

      S.Append(DateAsXmlTag(sPluvioDateDebutReleve, PrecipitationDateDebutReleve));
      S.Append(TagBooleanStr(sPluvioReleveEtStation, PrecipitationReleveEtStation));
      S.Append(TagBooleanStr(sPluvioRelevePonctuelEtStation, PrecipitationRelevePonctuelEtStation));
      S.Append('</' + sPluvio + '>');

        // ETP
      S.Append('<' + sEvapo + '>');
      S.Append(TagStr(sEvapoIDStation,IntToStr(ETPIDStation)));
      S.Append(TagStr(sEvapoReleve,ETPReleve));
      S.Append(xmlEvapo);

      S.Append(DateAsXmlTag(sEvapoDateDebutReleve, ETPDateDebutReleve));
      S.Append(TagBooleanStr(sEvapoReleveEtStation, ETPReleveEtStation));
      S.Append('</' + sEvapo + '>');

      S.Append('</' + sClimat + '>');

      // irrigation
      S.Append(TagStr(sConduiteAgriculteur,xmlTourdeau));

      // time

      // file name
      // S.Add('<' + sBilanFilename + '>' + BilanFilename + '</' + sBilanFilename + '>');

      // Graphique
      S.Append('<' + sGraph + '>');
        S.Append('<!-- donnees mises en forme du graphique -->');
        S.Append(TagStr(sGraphWidth, IntToStr(FGraphWidth)));
        S.Append(TagStr(sGraphHeight,IntToStr(FgraphHeight)));
      S.Append('</' + sGraph + '>');

      // ?? séparateur décimal ??   fDecimalSeparator
      S.Append(TagStr(sMatiereSecheCouverture, floatToStr(MSRI)));
      S.Append(TagStr(sMSRI, floatToStr(MSRI)));
      S.Append(TagStr(sMSRIUnite,IntToStr(MSRIUnite)));
      S.Append(DateAsXmlTag(sMSRIDate, MSRIDate));

       // Modele croissance
      S.Append('<' + sModeleCroissance + '>');

        S.Append(TagStr(sUseModelCroissance, sFalse));

        S.Append(TagStr(sCroissanceK1, FCroissanceK1));
        S.Append(TagStr(sCroissanceK3, FCroissanceK3));
        S.Append(TagStr(sLaiToMsK0, FLaiToMsK0));

        S.Append(TagStr(sValeurLAI1, floatToStr(FValeurLAI1)));
        S.Append(DateAsXmlTag(sDateLAI1, FDateLAI1));

        S.Append(TagStr(sValeurLAI2, floatToStr(FValeurLAI2)));
        S.Append(DateAsXmlTag(sDateLAI2, FDateLAI2));

        S.Append(TagStr(sValeurLAI3, floatToStr(FValeurLAI3)));
        S.Append(DateAsXmlTag(sDateLAI3, FDateLAI3));

        S.Append(TagStr(sValeurLAI4, floatToStr(FValeurLAI4)));
        S.Append(DateAsXmlTag(sDateLAI4, FDateLAI4));
      S.Append('</' + sModeleCroissance + '>');

      //
      // Données Internes
      //
      S.Append('<' + sInternal + '>');
      S.Append('<!-- donnees envoyees par l application -->');
      // output format
      S.Append('<' + sDestinationFormat + ' value="' + DestinationFormat + '" />');
      // year of the client ...
      S.Append('<' + sAnneeEncours + ' value="' + IntToStr(Year(Now)) + '" />');

      S.Append(DateAsXmlTag(sDateDebutBilan, DateDebutBilan));
      S.Append(TagStr(sEauDebutBilan, IntToStr(EauDebutBilan)));

      S.Append(DateAsXmlTag(sDateFinBilan, DateFinBilan));
      S.Append(DateAsXmlTag(sDateDebutAffichage, DateDebutAffichage));
      S.Append(DateAsXmlTag(sDateFinAffichage, DateFinAffichage));
      //
      S.Append(DateAsXmlTag(sDateCourante, DateCourante));

      S.Append(TagBooleanStr(sTourDeauAuto, TourDeauAuto));
      S.Append(TagStr(sTourdeauAutoQuantite, IntToStr(TourdeauAutoQuantite)));


      S.Append(TagBooleanStr(sCouvertureDuSol, CouvertureDuSol));
//      S.Add('<' + sTourDeauFilename + '>' + TourDeauFilename + '</' + sTourDeauFilename + '>');
      S.Append(TagBooleanStr(sPluvioAuto, PrecipitationAuto));
//      S.Add('<' + sPrecipitationFilename + '>' + PrecipitationFilename + '</' +  sPrecipitationFilename + '>');
      S.Append(TagBooleanStr(sEvapoAuto, ETPAuto));
//      S.Add('<' + sETPFilename + '>' + ETPFilename + '</' + sETPFilename + '>');

        //S.Add('<' + sEvapoFilename + '>' + ETPFilename + '</' + sEvapoFilename + '>');
        //S.Add('<' + sTourDeauFilename + '>' + TourDeauFilename + '</' + sTourDeauFilename + '>');
        //S.Add('<' + sPluvioFilename + '>' + PrecipitationFilename + '</' +  sPluvioFilename + '>');

      // prevision et comment
      S.Append(TagBooleanStr(sGraphePrevision, GraphePrevision));
      S.Append(TagBooleanStr(sCommentairePrevision, CommentairePrevision));
      // type systeme d'exploitation
      S.Append(TagStr(sSystemeDexploitation,IntToStr(Ord(OSType))));

      // date mise a jour flux
      S.Append(TagDatetimeStr(now,'lastmodified',DateTimeToStr(now)));

      S.Append('</' + sInternal + '>');

      S.Append('</' + SParamBilanHydrique + '>');
      //S.Add('</' + SIrrigation + '>');
    finally
      result := S.ToString;
      s.Free;
    end;
end;


Function TobjBilan.SaveAsFileString(const afilename : string) : string;
var
  s : TStringBuilder;

begin
// ??? à utiliser encore ???
// mise en forme des dates à l'anciène ...

 // savetofile
    S := TStringBuilder.Create;
    try
      S.Clear;
      S.Append('<' + Sbilanhydrique + '>');
      //S.Add('<' + sBilanFilename + '>' + afilename + '</' + sBilanFilename + '>');
      // Dates bilan
      S.Append(TagStr(sDateDebutBilan,FormatDateTime('dd/mm/yyyy', DateDebutBilan)));
      S.Append(TagStr(sDateFinBilan,FormatDateTime('dd/mm/yyyy', DateFinBilan)));
      // Dates affichage
      S.Append(TagStr(sDateDebutAffichage,FormatDateTime('dd/mm/yyyy', DateDebutAffichage)));
      S.Append(TagStr(sDateFinAffichage,FormatDateTime('dd/mm/yyyy', DateFinAffichage)));
      // Date courante
      S.Append(TagStr(sDateCourante,FormatDateTime('dd/mm/yyyy', DateCourante)));

      S.Append(TagBooleanStr(sTourDeauAuto, TourDeauAuto));
      S.Append(tagStr(sTourdeauAutoQuantite,IntToStr(TourdeauAutoQuantite)));

      S.Append(tagStr(sParcelleName,ParcelleName));
      S.Append(TagStr(sRU, IntToStr(RU)));
      S.Append(TagStr(stexturesol,TextureSol));

      S.Append(TagBooleanStr(sCouvertureDuSol, CouvertureDuSol));
      S.Append(TagStr(sBetteraveCouvertureDate,FormatDateTime('dd/mm/yyyy', BetteraveCouvertureDate)));
      // TDO
      //S.Add('<' + sTourDeauFilename + '>' + TourDeauFilename + '</' + sTourDeauFilename + '>');
      // Pluvio
      S.Append(TagBooleanStr(sPluvioAuto, PrecipitationAuto));
        //S.Add('<' + sTourDeau + '>' + TourDeauFilename + '</' + sTourDeauFilename + '>');
      S.Append(TagStr(sPluvioReleve, PrecipitationReleve));
      S.Append(TagStr(sPluvioIDStation, IntToStr(PrecipitationIDStation)));
      // Evapo
      S.Append(TagBooleanStr(sEvapoAuto, ETPAuto));
      S.Append('<' + sEvapoReleve + '>' + ETPReleve + '</' + sEvapoReleve + '>');
      S.Append(TagStr(sEvapoIDStation, IntToStr(ETPIDStation)));
      S.Append('</' + Sbilanhydrique + '>');

      Result := S.ToString;
    finally
      S.Free;
    end;
end;



function TobjBilan.StringListToStr(SL: TStringList) : String;
var
  I : Integer;
begin
   Result := '';
   For I:= 0 to SL.Count-1 do
   begin
      Result := Result + LeftStr (SL.Strings[I],Length(SL.Strings[I]));
   end;
end;

procedure TobjBilan.ChangeAnneeDates(aAnnee: integer);
var
  y,d,m : word;

begin
  decodeDate(FBetteraveSemisDate,y,m,d);
  FBetteraveSemisDate := EncodeDate(aAnnee,m,d);
  decodeDate(FBetteraveLeveeDate,y,m,d);
  FBetteraveLeveeDate := EncodeDate(aAnnee,m,d);
  decodeDate(FBetteraveCouvertureDate,y,m,d);
  FBetteraveCouvertureDate := EncodeDate(aAnnee,m,d);
  decodeDate(FBetteraveSenescenceDate,y,m,d);
  FBetteraveSenescenceDate := EncodeDate(aAnnee,m,d);
  decodeDate(FBetteraveRecolteDate,y,m,d);
  FBetteraveRecolteDate := EncodeDate(aAnnee,m,d);
  decodeDate(FDateDebutIrrigation,y,m,d);
  FDateDebutIrrigation := EncodeDate(aAnnee,m,d);
  decodeDate(FDateFinIrrigation,y,m,d);
  FDateFinIrrigation := EncodeDate(aAnnee,m,d);
end;

Function TobjBilan.CheckData : string;
begin
  // check all properties of object
  // send error message as result
  // missing data for process
    Result := '';
    // affichage
    If (FDateDebutAffichage = 0) then
      Result := stDateDebutBilanAffichage
    Else if (FDateFinAffichage = 0) then
      Result := stDateFinBilanAffichage

    Else if (FRU = 0) then
      Result := stRU

    // Stades betterave

    // Station de référence :
    Else if (Not(FPrecipitationAuto) AND (FPrecipitationReleve = '')) then
      Result := stPrecipitationReleve
    // calcul mixte station + relevé
    Else if ( (FPrecipitationReleveEtStation) AND (FPrecipitationReleve = '')) then
      Result := stPrecipitationReleve
    Else if ( (FPrecipitationRelevePonctuelEtStation) AND (FPrecipitationReleve = '')) then
      Result := stPrecipitationReleve
    Else if (FPrecipitationAuto AND (FPrecipitationIDStation = 0)) then
      Result := stPrecipitationIDStation
(*
    Else if ((FPrecipitationIDStation = 0) )  then
      Result := stPrecipitationIDStation
*)
    Else if ( (FETPIDStation = 0) ) then
      Result := stETPIDStation

    //  Date intermediaire non définie
    Else if ( (FBetteraveCouvertureDate > 0) And (FBetteraveLeveeDate = 0)) then
      Result := stBetteraveleveeDate

    Else if (FCouvertureDuSol AND (FBetteraveCouvertureDate = 0)) then
      Result := stBetteraveCouvertureDate

    // relevé de précipitation absent
    // calcul à partir du relevé

    // Relevé d'ETP absent
    // Relevé seul
    Else if (Not(FETPAuto) AND (FETPReleve  = '')) then
      Result := stETPReleve
    // Relevé + station
    Else if ( (FETPReleveEtStation) AND (FETPReleve  = '')) then
      Result := stETPReleve

    Else if (FETPAuto AND (FETPIDStation = 0)) then
      Result := stETPIDStation
    Else if (FTourDeauAuto AND (FTourdeauAutoQuantite = 0)) then
      Result := stTourdeauAutoQuantite
    Else if (FDateFinBilan < FDateDebutBilan) then
      Result := stDateFinBilanSUPDateDebutBilan;
end;

Function TobjBilan.CheckObjects : Boolean;
var
  Str1, Str2 : String;
begin
  // Check if we need to save files associates with objects :
  Result := False;
{
  ////// Object Irrigation //////
  // Post object to update Modified properties
  // for only "return" key pressed
  MadBH.MCtnIRR.Post;
  if (MadBH.MCtnIRR.OneModified) then
    begin
      // string to char
      Str1 := stSauveFichierBeg + MadBH.ObjBilanHydrique.TourDeauFilename + stSauveFichierEnd;
      Str2 := stApplication;
      if (MadBH.ObjBilanHydrique.TourDeauFilename <> '') then
        if (Application.MessageBox(Pchar(Str1),Pchar(Str2),MB_YESNO) = IDYES) then
          begin
            // Save this file
            Result := True;
            MadBH.ObjBilanHydrique.SaveDataToFileName(False, MadBH.MCtnIRR.AsXML, MadBH.ObjBilanHydrique.FTourDeauFilename);
            // Warning : doyouwanasavedata? - no filename defined
            // MadBH.ObjBilanHydrique.LoadDataFromFileName(False,Str);
          end
      else
        begin
          // No, I dont wana save
          // refresh grid from object
          Result := True;
        end
    end;  }
end;


procedure TobjBilan.SetBetteraveSeuilCouverture(value: integer);
begin
  fBetteraveSeuilCouverture := value;
end;

procedure TobjBilan.SetDateCourante(const Value: Tdate);
begin
  fDateCourante := value;
end;

function TobjBilan.getPrecipitationLatitude: double;
begin
  result := 0;
  // Déduction de l'IDstation >> Latitude
{$ifdef HectorLib}
  result := InternalGetStationLatitude(FPrecipitationIDStation);
{$endif}
end;

function TobjBilan.getPrecipitationLongitude: double;
begin
  result := 0;
  // Déduction de l'IDstation >> Longitude
{$ifdef HectorLib}
  result := InternalGetStationLongitude(FPrecipitationIDStation);
{$endif}
end;

end.
