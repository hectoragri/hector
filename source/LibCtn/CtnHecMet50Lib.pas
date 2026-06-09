{ 24/05/2016 22:28:47 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 23/05/2016 23:07:12 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
unit CtnHecMet50Lib;

interface

uses
  Windows, Messages,
  SysUtils, Classes,
  Graphics, Controls,
  Forms, Dialogs,
  DB,CtnSysTools,
  Collection,WpToolsInterface,
  StdCtrls,Informations,
  HeCtn;

const
  TCustCtnHECMET50_gui= '{0D683183-D686-4521-8BC0-2086D7DA434C}';

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMET50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : string;
    FIdObjLoc : longint;
    FIdRecord : longint;
    fPROFONDEURSOL : INTEGER;
    fPROFONDEURARABLE : INTEGER;
    fRESERVEUTILE : INTEGER;
    fIDSTATIONPLUVIO : integer;
    fIDSTATIONETP : integer;
    fIDTYPEDESOL : integer;
    fIDINFO_IRRIGATION : INTEGER;
    fchoixStationPluvio : integer;
    fChoixStationETP : integer;
    fIdStationPluvio2 : integer;
    fidStationETP2 : integer;
    fDateDebutStationPluvio2 : TDate;
    fDateDebutStationETP2 : TDate;
    fDateDebutBilan : TDate;
    fDateFinBilan : TDate;
    fDateMSRI : Tdate;
    fMSRI : double;
    fIdUniteMSRI : integer;
    fIrrigationAuto : boolean;
    fQuantiteIrrigationAuto : double;
    fDateSemis : TDate;
    fDateLevee : TDate;
    fDateCouverture : TDate;
    Procedure SetIdentObj(Value:string);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   property PROFONDEURSOL : INTEGER read fPROFONDEURSOL write fPROFONDEURSOL ;
   property PROFONDEURARABLE : INTEGER read fPROFONDEURARABLE write fPROFONDEURARABLE;
   property RESERVEUTILE : INTEGER read fRESERVEUTILE write fRESERVEUTILE;
   property IDSTATIONPLUVIO : integer read fIDSTATIONPLUVIO write fIDSTATIONPLUVIO;
   property IDSTATIONETP : integer read fIDSTATIONETP write fIDSTATIONETP;
   property IDTYPEDESOL : integer read fIDTYPEDESOL write fIDTYPEDESOL;
   property IDINFO_IRRIGATION : INTEGER read fIDINFO_IRRIGATION write fIDINFO_IRRIGATION;
   property choixStationPluvio : integer read fchoixStationPluvio write fchoixStationPluvio;
   property ChoixStationETP : integer read fChoixStationETP write fChoixStationETP;
   property IdStationPluvio2 : integer read fIdStationPluvio2 write fIdStationPluvio2;
   property idStationETP2 : integer read fidStationETP2 write fidStationETP2;
   property DateDebutStationPluvio2 : TDate read fDateDebutStationPluvio2 write fDateDebutStationPluvio2;
   property DateDebutStationETP2 : TDate read fDateDebutStationETP2 write fDateDebutStationETP2;
   property DateDebutBilan : TDate read fDateDebutBilan write fDateDebutBilan;
   property DateFinBilan : TDate read fDateFinBilan write fDateFinBilan;
   property DateMSRI : Tdate read fDateMSRI write fDateMSRI;
   property MSRI : double read fMSRI write fMSRI;
   property IdUniteMSRI : integer read fIdUniteMSRI write fIdUniteMSRI;
   property IrrigationAuto : boolean read fIrrigationAuto write fIrrigationAuto;
   property QuantitIrrigationAuto : double read fQuantiteIrrigationAuto write fQuantiteIrrigationAuto;
   property DateSemis : Tdate read fDateSemis write fDateSemis;
   property DateLevee : Tdate read fDateLevee write fDateLevee;
   property DateCouverture : Tdate read fDateCouverture write fDateCouverture;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write SetIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _02_IdRecord : longint read FIdRecord write FIdRecord;
   property _10_IDTYPEDESOL : integer read fIDTYPEDESOL write fIDTYPEDESOL;
   property _12_PROFONDEURSOL : INTEGER read fPROFONDEURSOL write fPROFONDEURSOL ;
   property _14_PROFONDEURARABLE : INTEGER read fPROFONDEURARABLE write fPROFONDEURARABLE;
   property _16_RESERVEUTILE : INTEGER read fRESERVEUTILE write fRESERVEUTILE;
   property _18_IDSTATIONPLUVIO : integer read fIDSTATIONPLUVIO write fIDSTATIONPLUVIO;
   property _20_IDSTATIONETP : integer read fIDSTATIONETP write fIDSTATIONETP;
   property _22_IDINFO_IRRIGATION : INTEGER read fIDINFO_IRRIGATION write fIDINFO_IRRIGATION;
   property _24_choixStationPluvio : integer read fchoixStationPluvio write fchoixStationPluvio;
   property _26_ChoixStationETP : integer read fChoixStationETP write fChoixStationETP;
   property _28_IdStationPluvio2 : integer read fIdStationPluvio2 write fIdStationPluvio2;
   property _30_idStationETP2 : integer read fidStationETP2 write fidStationETP2;
   property _32_DateDebutStationPluvio2 : TDate read fDateDebutStationPluvio2 write fDateDebutStationPluvio2;
   property _34_DateDebutStationETP2 : TDate read fDateDebutStationETP2 write fDateDebutStationETP2;
   property _36_DateDebutBilan : TDate read fDateDebutBilan write fDateDebutBilan;
   property _38_DateFinBilan : TDate read fDateFinBilan write fDateFinBilan;
   property _40_DateSemis : Tdate read fDateSemis write fDateSemis;
   property _42_DateLevee : Tdate read fDateLevee write fDateLevee;
   property _44_DateCouverture : Tdate read fDateCouverture write fDateCouverture;
   property _46_DateMSRI : Tdate read fDateMSRI write fDateMSRI;
   property _48_MSRI : double read fMSRI write fMSRI;
   property _50_IdUniteMSRI : integer read fIdUniteMSRI write fIdUniteMSRI;
   property _52_IrrigationAuto : boolean read fIrrigationAuto write fIrrigationAuto;
   property _54_QuantitIrrigationAuto : double read fQuantiteIrrigationAuto write fQuantiteIrrigationAuto;
  private
//    FParam : TParamAnalyse;
  public
//    property ParamMeteo : TParamAnalyse read FParam;
  end;


  (* Classe composant *)
type
  TCtnHECMET50 = class(TCustCtnHECMET50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName:String;Override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
    procedure AfficheAnalyseDecadaire (Report : TComponent);
      {-Calcule les donnees statistiques decadaire pour un mois}
(*
    procedure AfficheAnalyseDecadeCalendrier (Report : TComponent);
      {-Calcule les donnees statistiques decadaire pour un mois}
    procedure AfficheAnalyseCalendrier (Report : TComponent);
      {-Calcule les donnees statistiques entre 2 dates}
    procedure AfficheSyntheseMensuelle (Report : TComponent);
     {-Affiche le rapport de synthese mensuel}
    procedure AfficheAnalyseMensuelle (Report : TComponent);
     {-Calcule les donnees statistiques journalieres pour un mois}
*)
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnHecTeo50Lib,ObjetsStatutLib,CtnDBTools,
  Dictios,IDDictios,Constantes,
  CtnHecEte50Lib;


constructor TCustCtnHECMET50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  keyFieldCount:=2;
end;

class function TCustCtnHECMET50.GetCtnClassID: string;
begin
  Result := TCustCtnHECMET50_gui;
end;

procedure TCustCtnHECMET50.SetIdentObj(Value: string);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECMET50.SetupFieldsProperties;
begin
   with FieldInfoByName ('profondeursol') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Profondeur en cm';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('profondeurarable') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Couche travaillée en cm';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('reserveutile') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Reserve utile en mm';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idstationpluvio') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo pluvio';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicStationMeteo;
   end;
   with FieldInfoByName ('idstationetp') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo ETP';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicStationMeteo;
   end;
   with FieldInfoByName ('idstationpluvio2') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo pluvio complément';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicStationMeteo;
   end;
   with FieldInfoByName ('idstationetp2') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Station météo ETP complément';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicStationMeteo;
   end;
   with FieldInfoByName ('IdTypedeSol') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeSol;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('msri') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'MS racine initiale';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
     ChildLinkDictionary := '';
     ChildLinkUnit := 'IdUniteMSRI';
   end;
   with FieldInfoByName ('datemsri') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date MS racine initiale';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('datesemis') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date semis';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('datelevee') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date levée';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('datecouverture') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date couverture';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('idunitemsri') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Unité MS racine initiale';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicUniteMesure;
   end;
   with FieldInfoByName ('datedebutbilan') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date début bilan';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('datefinbilan') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date fin bilan';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateDebutStationPluvio2') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date début station pluvio 2';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateDebutStationETP2') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Date début station ETP 2';
     Visible := true;
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('irrigationauto') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Irrigation automatique';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('quantitirrigationauto') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Quantité Irrigation automatique';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('choixStationPluvio') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Choix source données pluvio';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicSourceDonneesMeteo;
   end;
   with FieldInfoByName ('choixStationETP') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Choix source données ETP';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicSourceDonneesMeteo;
   end;
end;

procedure TCustCtnHECMET50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCtnHecMet50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecEte50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;

     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECMET50.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecMet50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecMet50;
end;

function TCtnHECMET50.GetTableName: String;
begin
  result:='HECMET50';
end;

procedure TCtnHecMet50.AfficheAnalyseDecadaire (Report : TComponent);
 {-Calcule les donnees statistiques decadaire pour un mois}
begin
//  ObjetsCalculMeteo.AfficheAnalyseDecadaire (FParam,Report as TAfficheur);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECMET50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMET50,TCtnHECMET50]);
    RegisterInformationClass ([TCtnHECMET50]);
  except
  end;
  RegisterInformationForm (IDInfoInfoMeteo,nil,tfPetit,'',TCtnHECMET50,'Rapport météo');
finalization
  UnRegisterInformationForm (IDInfoInfoMeteo);
end.
