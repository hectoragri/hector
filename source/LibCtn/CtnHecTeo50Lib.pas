{ 23/11/2016 21:48:55 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/06/2016 00:08:18 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:58:56 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/04/2016 23:31:32 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.0.49)  }
{ 15/04/2016 08:33:36 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/01/2015 21:34:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.10)  }
{ 02/01/2015 00:12:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.10)  }
{ 13/02/2014 23:03:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 17:01:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 17/01/2011 23:08:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 17/05/2010 23:16:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/06/2005 16:15:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/09/2004 13:15:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/09/2004 11:52:45 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/03/2004 18:21:45 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 14:36:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 29/07/2003 15:26:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 03/06/2003 13:43:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/05/2003 11:04:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/05/2003 10:43:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 14/04/2003 17:32:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include directives.pas}
unit CtnHecTeo50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECTEO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDSTATION : longint;
(*
    fLatitude :double;
    fLongitude : double;
    fCommune : AnsiString;
    fDateDebut : TDate;
    fDateFin : TDate;
*)
    FANNEE : word;
    FMOIS : word;
    FHEURE : word;
    FJOUR : word;
    FANNEEFin : word;
    FMOISFin : word;
    FJOURFin : word;
    FChargePeriode : boolean;
    procedure SetChargePeriode (value : boolean);
    procedure SetMoisFin (value : word);
    procedure SetMois (value : word);
    procedure SetJour (value : word);
    procedure SetHeure (value : word);
    procedure SetJourFin (value : word);
    procedure SetDateDebut (value : TDate);
    function GetDateDebut : TDate;
    procedure SetDateFin (value : TDate);
    function GetDateFin : TDate;
    function GetPluvioAsSoap : AnsiString;
    function GetEvapoAsSoap : AnsiString;
  private
		FDateDebut: tDate;
		FLatitude: double;
		FLongitude: double;
		FDateFin: tDate;
	protected
		procedure SetCreateCtnLink (value : boolean); override;
		procedure setCreateCtnNodes (value : boolean); override;
	public
		{ Déclarations publiques }
		FOldValueCumulETP : Double;
		FOldValueCumulETP_P : Double;
		FOldValueCumulTemp0 : Double;
		FOldValueCumulTemp3 : Double;
		FOldValueCumulPluvio : Double;
		constructor Create (AOwner : TComponent); override;
		destructor Destroy; override;
		class procedure SetupFieldsProperties; override;
		Property IDSTATION : longint read FIDSTATION write FIDSTATION;
		Property ANNEE : word read FANNEE write FANNEE;
		Property MOIS : word read FMOIS write SetMOIS;
		Property JOUR : word read FJOUR write SetJOUR;
		Property HEURE : word read FHeure write SetHeure;
		Property ANNEEFin : word read FANNEEFin write FANNEEFin;
		Property MOISFin : word read FMOISFin write SetMOISFin;
		Property JOURFin : word read FJOURFin write SetJOURFin;
		Property Longitude : double read FLongitude write FLongitude;
		Property Latitude : double read FLatitude write FLatitude;
    property DateDebutDispo : tDate read fDateDebut write fDateDebut;
    property DateFinDispo : tDate read fDateFin write fDateFin;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property CtnMasterSource;
    property CtnMasterFields;
    property ReadWrite;
    property OnAfterLoad;
    property ChargePeriode : boolean read FChargePeriode write SetChargePeriode;
		Property _00_IDSTATION : longint read FIDSTATION write FIDSTATION;
    Property _01_ANNEE : word read FANNEE write FANNEE;
    Property _02_MOIS : word read FMOIS write FMOIS;
    Property _03_JOUR : word read FJOUR write FJOUR;
    Property _04_HEURE : word read FHeure write SetHeure;
    Property _07_ANNEEFin : word read FANNEEFin write FANNEEFin;
    Property _08_MOISFin : word read FMOISFin write FMOISFin;
    Property _09_JOURFin : word read FJOURFin write FJOURFin;
  private
    FListeVariable : TStringList;
    FDateDebutCumulTemp : TDate;
    FDateDebutCumulPluvio : TDate;
    procedure setVariable (id: integer; value : double);
    function GetVariable (id: integer) : double;
    function GetVariableCount (id: integer) : integer;
    function TitleAsString (Variables : array of integer; Separateur : string; JourCalendaire : boolean) : AnsiString;
    procedure LoadDataFromSoap(const Xml, TagName : AnsiString; DecSep : char);
  published
  public
    function ChercheDetail(jour, mois, annee : word): integer;
    procedure SaveTo (AFileName : AnsiString; Titre : boolean; CopytoClipboard : boolean; Variables : array of integer; Separateur : string; JourCalendaire : boolean);
    function Calcule (IdVariable : integer; DateDebut,DateFin : TDate;TypeCalcul : integer;Formule : AnsiString) : double;
    property DateDebut : TDate read GetDateDebut write SetDateDebut;
    property DateFin : TDate read GetDateFin write SetDateFin;
    property DateDebutCumulTemp : TDate read FDateDebutCumulTemp write FDateDebutCumulTemp;
    property DateDebutCumulPluvio : TDate read FDateDebutCumulPluvio write FDateDebutCumulPluvio;
    property Variable [id : integer] : double read GetVariable write setVariable;
    property VariableCount [id : integer] : integer read GetVariableCount;
    property PluvioAsSoap : AnsiString read GetPluvioAsSoap;
    property EvapoAsSoap : AnsiString read GetEvapoAsSoap;
    procedure LoadPluvioFromSoap (const Xml : AnsiString; const DecSep : char);
    procedure LoadEvapoFromSoap (const Xml : AnsiString; const DecSep : char);
    Function DateLastValue (IdVariable : integer)  : TDate;
  end;

  TCustCtnHECTEO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDSTATION : longint;
    FANNEE : word;
    FMOIS : word;
    FJOUR : word;
    FHEURE : word;
    FIDRECORD : longint;
    FTN : integer;
    FTX : integer;
    FRT : integer;
    FRJ : integer;
    FRN : integer;
    FDJ : integer;
    FDT : integer;
    FHMN : integer;
    FHMX : integer;
    FETP : integer;
    FINS : integer;
		FFFM : Double;
		FTSVM : Double;
    FGLOT : integer;
		FDD2  : Double;
    FTDM  : integer;
    FTNSOL : integer;
		FDXY : integer;
		FHXY : AnsiString;
    ftn_status : integer;
    ftx_status : integer;
    frt_status : integer;
    fetp_status : integer;
    fhmn_status : integer;
    fhmx_status : integer;
		procedure SetIdStation (value : longint);
    procedure SetAnnee (value : word);
    procedure SetMois (value : word);
		procedure SetJour (value : word);
		procedure SetHeure (value : word);
		function GetHeure : word;
    procedure SetDateDonnee (value : TDate);
    function GetDateDonnee : TDate;
    function GetDateDonneeAsString : String;
    procedure SetDateDonneeAsString (value : String);
    function GetRT_mm: double;
    procedure SetRT_mm(const Value: double);
    function GetETP_mm: double;
		procedure SetETP_mm(const Value: double);
    procedure setEtp_Status(const Value: integer);
    procedure setHmn_Status(const Value: integer);
    procedure setHmx_Status(const Value: integer);
    procedure setRt_Status(const Value: integer);
    procedure setTn_Status(const Value: integer);
    procedure setTx_Status(const Value: integer);
	public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDSTATION : longint read FIDSTATION write SetIDSTATION;
    Property ANNEE : word read FANNEE write setANNEE;
    Property MOIS : word read FMOIS write SetMOIS;
    Property JOUR : word read FJOUR write SetJOUR;
		Property HEURE : word read GetHEURE write SetHEURE;
		Property DateDonnee : TDate read GetDateDonnee write SetDateDonnee;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
		Property TN : integer read FTN write FTN;
    Property TX : integer read FTX write FTX;
    Property RT : integer read FRT write FRT;
		Property RJ : integer read FRJ write FRJ;
    Property RN : integer read FRN write FRN;
    Property DJ : integer read FDJ write FDJ;
    Property DT : integer read FDT write FDT;
    Property HMN : integer read FHMN write FHMN;
    Property HMX : integer read FHMX write FHMX;
    Property ETP : integer read FETP write FETP;
		Property INS : integer read FINS write FINS;
		Property FFM  : Double read FFFM write FFFM;
		Property TSVM : Double read FTSVM write FTSVM;
    property GLOT : integer read FGLOT write FGLOT;
		property DD2  : Double read FDD2 write FDD2;
    property TDM : integer read FTDM write FTDM;
    property TNSOL : integer read FTNSOL write FTNSOL;
    property DXY : integer read FDXY write FDXY;
    property HXY : AnsiString read FHXY write FHXY;
    property tn_Status : integer read Ftn_Status write settn_Status;
    property tx_Status : integer read Ftx_Status write settx_Status;
    property rt_Status : integer read Frt_Status write setrt_Status;
    property etp_Status : integer read Fetp_Status write setEtp_Status;
    property hmn_Status : integer read Fhmn_Status write sethmn_Status;
    property hmx_Status : integer read Fhmx_Status write sethmx_Status;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDSTATION : longint read FIDSTATION write SetIDSTATION;
    Property _01_ANNEE : word read FANNEE write SetANNEE;
    Property _02_MOIS : word read FMOIS write SetMOIS;
    Property _03_JOUR : word read FJOUR write SetJOUR;
    Property _04_HEURE : word read GetHEURE write SetHEURE;
    Property _05_IDRECORD : longint read FIDRECORD write FIDRECORD;
		Property _06_DateDonnee : TDate read GetDateDonnee write SetDateDonnee;
		Property _07_TN : integer read FTN write FTN;
		Property _08_TX : integer read FTX write FTX;
    Property _09_RT : integer read FRT write FRT;
		Property _10_RJ : integer read FRJ write FRJ;
    Property _11_RN : integer read FRN write FRN;
    Property _12_DJ : integer read FDJ write FDJ;
    Property _13_DT : integer read FDT write FDT;
    Property _14_HMN : integer read FHMN write FHMN;
    Property _15_HMX : integer read FHMX write FHMX;
    Property _16_ETP : integer read FETP write FETP;
		Property _17_INS : integer read FINS write FINS;
		Property _18_FFM  : Double read FFFM write FFFM;
		Property _19_TSVM : Double read FTSVM write FTSVM;
		Property _20_GLOT : integer read FGLOT write FGLOT;
		Property _21_DD2  : Double read FDD2 write FDD2;
		Property _22_TDM : integer read FTDM write FTDM;
		Property _23_TNSOL : integer read FTNSOL write FTNSOL;
		Property _24_DXY : integer read FDXY write FDXY;
		Property _25_HXY : AnsiString read FHXY write FHXY;
    Property _26_RT_mm : double read GetRT_mm write SetRT_mm;
    Property _27_ETP_mm : double read GetETP_mm write SetETP_mm;
    property _40_tn_Status : integer read Ftn_Status write setTn_Status;
    property _44_tx_Status : integer read Ftx_Status write setTx_Status;
    property _46_rt_Status : integer read Frt_Status write setRt_Status;
    property _48_etp_Status : integer read Fetp_Status write setEtp_Status;
    property _50_hmn_Status : integer read Fhmn_Status write setHmn_Status;
    property _52_hmx_Status : integer read Fhmx_Status write setHmx_Status;
  public
    procedure SetIdent (Station : longint;AAnnee,AMois,AJour : word);
    procedure ClearDonnee;
    function DataAsString (Variables : array of integer; Separateur : string; JourCalendaire : boolean) : AnsiString;
    property DateDonneeAsString : String read GetDateDonneeAsString write SetDateDonneeAsString;
		function ValeurDonnee (IdTypeDonnee : integer) : double;
  end;


  (* Classe composant *)
type
  TCtnHECTEO50 = class(TCustCtnHECTEO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject): String; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
    function QueryForLocate : boolean; override;
  public
    { Déclarations publiques }
   function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;


implementation

uses
  CtnSysTools,CtnConsts,
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
  CtnFIbDB,
{$endif}
{$endif}
  CtnDBTools,IDDictios,Constantes,ConstantesMeteo,
  ClipBrd,
//  ParserPlus,
  Parser10,
  xmltools,
{$ifdef VER180}
  xdomCore,
{$else}
{$ifdef ver185}
XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
  XMLDataset;

type
  TVariable = class
  private
    FValue : double;
    FCount : integer;
  end;

(*
function CalculeVariable(Value : double; TypeVar:integer):double;
begin
  case TypeVar of
   LTN,LTX,LTemp,LCumulTemp0,LCumulTemp3,LRT,LETP : Result := Value/10;//cols comptées en dixièmes...
   else
   Result := Value;
  end;
end;
*)

constructor TMasterCtnHECTEO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 4;
end;

destructor TMasterCtnHecTeo50.Destroy;
var
  i : integer;

begin
  if FListeVariable <> nil then
     begin
       for i := 0 to FListeVariable.Count-1 do
       begin
         FListeVariable.Objects[i].Free;
       end;
       FListeVariable.Free;
     end;
  inherited Destroy;
end;

function TMasterCtnHecteo50.ChercheDetail(jour, mois, annee : word): integer;
var
  i : integer;
  obj : TCustCtnHecTeo50;

begin
  Result := -1;
  for i := 0 to CountElement-1 do
  begin
    Obj := ObjectItems[i] as TCustCtnHecTeo50;
    if (Obj.Jour = Jour) and (Obj.Mois = mois)
        and (Obj.Annee = annee) then
        begin
          Result := i;
          Break;
        end;
  end;
end;

procedure TMasterCtnHECTEO50.setVariable (id: integer; value : double);
var
  Obj : TVariable;
  i : integer;

begin
  if FListeVariable = nil then
     FListeVariable := TStringList.Create;
  i := FListeVariable.IndexOf (IntToStr(id));
  if i < 0 then
     i := FListeVariable.AddObject (IntToStr(id),TVariable.Create);
  Obj := FListeVariable.Objects[i] as TVariable;
  Obj.FValue := Obj.FValue+value;
  inc (Obj.FCount);
end;

function TMasterCtnHECTEO50.GetVariable (id: integer) : double;
var
  Obj : TVariable;
  i : integer;

begin
  Result := 0;
  if FListeVariable = nil then exit;
  i := FListeVariable.IndexOf (IntToStr(id));
  if i >= 0 then
     begin
       Obj := FListeVariable.Objects[i] as TVariable;
       Result := Obj.FValue;
     end;
end;

function TMasterCtnHECTEO50.GetVariableCount (id: integer) : integer;
var
  Obj : TVariable;
  i : integer;

begin
  Result := 0;
  if FListeVariable = nil then exit;
  i := FListeVariable.IndexOf (IntToStr(id));
  if i >= 0 then
     begin
       Obj := FListeVariable.Objects[i] as TVariable;
       Result := Obj.FCount;
     end;
end;

procedure TMasterCtnHECTEO50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecTeo50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECTEO50.setCreateCtnNodes(value: boolean);
begin
  inherited;
  if value then
     self.AddNode('TCtnHecStm50',true);
end;

procedure TMasterCtnHECTEO50.SetChargePeriode (value : boolean);
begin
  if FChargePeriode <> value then
     begin
       if CtnDetail <> nil then
          CtnDetail.QueryUnPrepare;
     end;
  FChargePeriode := value;
end;

procedure TMasterCtnHECTEO50.SetMoisFin (value : word);
begin
  if FMoisFin = Value then exit;
  if Value > 12 then
     FMoisFin := 12
   else
     FMoisFin := Value;
end;

procedure TMasterCtnHECTEO50.SetMois (value : word);
begin
  if FMois = Value then exit;
  if Value > 12 then
     FMois := 12
   else
     FMois := Value;
end;

procedure TMasterCtnHECTEO50.SetJour (value : word);
begin
  if FJour = Value then exit;
  FJour := Value;
end;

procedure TMasterCtnHECTEO50.SetHeure (value : word);
begin
  if FHeure = Value then exit;
  FHeure := Value;
end;

procedure TMasterCtnHECTEO50.SetJourFin (value : word);
begin
  if FJourFin = Value then exit;
  FJourFin := Value;
end;

procedure TMasterCtnHECTEO50.SetDateDebut (value : TDate);
begin
  DecodeDate (value,FAnnee,FMois,FJour);
end;

function TMasterCtnHECTEO50.GetDateDebut : TDate;
begin
  Result := EncodeDate (FAnnee,FMois,FJour);
end;

procedure TMasterCtnHECTEO50.SetDateFin (value : TDate);
begin
  DecodeDate (value,FAnneeFin,FMoisFin,FJourFin);
end;

function TMasterCtnHECTEO50.GetDateFin : TDate;
begin
  Result := EncodeDate (FAnneeFin,FMoisFin,FJourFin);
end;

class procedure TMasterCtnHECTEO50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDSTATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('ANNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('MOIS') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('JOUR') do
   begin
     Visible := false;
   end;
end;

function TMasterCtnHecTEO50.TitleAsString  (Variables : array of integer; Separateur : string; JourCalendaire : boolean) : AnsiString;
var
	S : AnsiString;

begin
	S := 'IdStation' + Separateur + 'Année' + Separateur + 'Mois' + Separateur + 'Jour' + Separateur;
  if JourCalendaire then
     s := s+'Julien'+Separateur;

	if IntegerIsIn (LTN,Variables) then
		 S := S + StTN + Separateur;
	if IntegerIsIn (LTX,Variables) then
		 S := S + StTX + Separateur;
	if IntegerIsIn (LTemp,Variables) then
		 S := S + StTemp + Separateur;
	if IntegerIsIn (LCumulTemp0,Variables) then
		 S := S + StCumulTemp0 + Separateur;
	if IntegerIsIn (LCumulTemp3,Variables) then
		 S := S + StCumulTemp3 + Separateur;
	if IntegerIsIn (LRT,Variables) then
		 S := S + StRT + Separateur;
	if IntegerIsIn (LCumulPluvio,Variables) then
		 S := S + StCumulPluvio + Separateur;
	if IntegerIsIn (LHMN,Variables) then
		 S := S + StHMN + Separateur;
	if IntegerIsIn (LHMX,Variables) then
		 S := S + StHMX + Separateur;
	if IntegerIsIn (LHygro,Variables) then
		 S := S + StHygro + Separateur;
	if IntegerIsIn (LETP,Variables) then
		 S := S + StETP + Separateur;
	if IntegerIsIn (LCumulETP,Variables) then
		 S := S + StCumulETP + Separateur;
	if IntegerIsIn (LETP_P,Variables) then
		 S := S + stETP_P + Separateur;
	if IntegerIsIn (LCumulETP_P,Variables) then
		 S := S + stCumulETP_P + Separateur;
	if IntegerIsIn (LINST,Variables) then
		 S := S + StINST + Separateur;
	if IntegerIsIn (LFFM,Variables) then
		 S := S + StFFM + Separateur;
	if IntegerIsIn (LTSVM,Variables) then
		 S := S + StTSVM + Separateur;
	if IntegerIsIn (LGLOT,Variables) then
		 S := S + StGLOT + Separateur;
	if IntegerIsIn (LTDM,Variables) then
		 S := S + StTDM + Separateur;
	if IntegerIsIn (LTNSOL,Variables) then
		 S := S + StTNSOL + Separateur;
	if IntegerIsIn (LDXY,Variables) then
		 S := S + StDXY + Separateur;
	Result := s;
end;

//  if IntegerIsIn (LRJ,Variables) then
//     S := S + IntToStr (RJ)+TAB;
//  if IntegerIsIn (LRN,Variables) then
//     S := S + IntToStr (RN)+TAB;
//  if IntegerIsIn (LDJ,Variables) then
//     S := S + IntToStr (DJ)+TAB;
//  if IntegerIsIn (LDT,Variables) then
//     S := S + IntToStr (DT)+TAB;
//	if IntegerIsIn (LDD2,Variables) then
//		 S := S + StDD2+TAB;
//  if IntegerIsIn (LHXY,Variables) then
//		 S := S + StHXY+TAB;

function TMasterCtnHECTEO50.Calcule (IdVariable : integer; DateDebut,DateFin : TDate;TypeCalcul : integer;Formule : AnsiString) : double;
var
  j,i : integer;
  ObjDeb,ObjFin : TCustomCtnObject;
  Obj : TCustCtnHECTEO50;
  d,m,a : word;
  y,x : double;
//  Parser : TParserPlus;
  Parser : TParser;

begin
  result := 0;
  Parser := nil;
  DecodeDate(DateFin,A, M, d);
  j := ChercheDetail (d,m,a);
  if j <> -1 then
     ObjFin := ObjectItems [j]
   else
     ObjFin := ObjectItems[CountElement-1];

  DecodeDate(DateDebut,A, M, d);
  j := ChercheDetail (d,m,a);
  if j <> -1 then
     ObjDeb := ObjectItems [j]
   else
     ObjDeb := ObjectItems[0];

  Variable [0] := 0;
  if Formule <> '' then
     begin
//       Parser := TParserPlus.Create (self);
       Parser := TParser.Create (self);
       Parser.Expression := Formule;
       try
       except
         Parser.Free;
         Parser := nil;
         Formule := '';
       end;
     end;

  for i := j to CountElement -1 do
  begin
    Obj := TCustCtnHecTeo50(self.ObjectItems [i]);
    x := Obj.ValeurDonnee (IdVariable);
    if Formule <> '' then
       begin
         try
           Parser.X := x;
           Y := Parser.Value;
         except
           Y := X;
         end;
       end
     else
       Y := X;

    case TypeCalcul of
      tcAucune : ;
      tcNombre,
      tcSomme,
      tcMoyenne : Variable [0] := y;
      tcEcartType :;
    end;
    if Obj = ObjFin then
       Break;
  end;

  if Parser <> nil then
		 Parser.Free;

  case TypeCalcul of
    tcAucune : ;
    tcMoyenne :Result := Variable[0]/VariableCount[0];
    tcEcartType :;
    tcSomme  : Result := Variable[0];
    tcNombre : Result := VariableCount[0];
  end;
end;

procedure TMasterCtnHECTEO50.SaveTo (AFileName : AnsiString; Titre : boolean; CopytoClipboard : boolean; Variables : array of integer; Separateur : string; JourCalendaire : boolean);
var
  i : integer;
  l : TStringList;
  Obj : TCustCtnHECTEO50;

begin
  if length (Variables) = 0 then exit;
  l := TStringList.create;
  try
    if titre then
       l.Add (TitleAsString (Variables,Separateur,JourCalendaire));

    for i := 0 to CountElement -1 do
    begin
      Obj := TCustCtnHecTeo50(self.ObjectItems [i]);
      l.Add (Obj.DataAsString (Variables,separateur,JourCalendaire));
    end;

    if CopytoClipboard then
       Clipboard.AsText := l.Text
     else
       l.SaveToFile (AFileName);
  finally
    l.Free;
  end;
end;

procedure TMasterCtnHECTEO50.LoadDataFromSoap(const Xml, TagName : AnsiString; DecSep : char);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;
  I : Integer;
  aValue : Double;
  aDate : TDate;
  str : AnsiString;
  ObjTeo : TCustCtnHECTEO50;

begin
  // 1. Creation d'une liste et d'un detail "vide"
  CreateCtnLink := True;
  if Trim(Xml)= '' then exit;
  try
    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlversion + Xml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + Xml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlversion + Xml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

      aListe := TDomNodeList.create(nil);
      aListe := GetListeFromTagName(XMLdocument, TagName);
      For I:= 0 to aListe.length-1 Do
         begin
           // 2. Création d'un pointeur vers le détail
           ObjTeo := Self.LCreateAndAddCtnObject As TCustCtnHECTEO50;
           // 3. et affectation de valeurs
           // aux propriétés du detail ...
           If (TagName = stPluvioData) then
//             ObjTeo.RT := StrToInt(NodeToAttributeValue(aListe.Item(i),stValeur));
             ObjTeo.RT := NodeToIntegerAttributeValue(aListe.Item(i),stValeur); // En dixièmes
           If (TagName = stEvapoData) then
//             ObjTeo.ETP := StrToInt(NodeToAttributeValue(aListe.Item(i),stValeur));
             ObjTeo.ETP := NodeToIntegerAttributeValue(aListe.Item(i),stValeur); // En dixièmes
           ObjTeo.ANNEE := StrToInt(NodeToAttributeValue(aListe.Item(i),stAnnee));
           ObjTeo.MOIS := StrToInt(NodeToAttributeValue(aListe.Item(i),stMois));
           ObjTeo.JOUR := StrToInt(NodeToAttributeValue(aListe.Item(i),stJour));
         end;
    finally
      // aListe.Free;
      XMLparser.Free;
    end;
  finally
  end;
end;

procedure TMasterCtnHECTEO50.LoadPluvioFromSoap(const Xml : AnsiString; const DecSep : char);
begin
	LoadDataFromSoap(Xml,stPluvioData,DecSep);
end;

procedure TMasterCtnHECTEO50.LoadEvapoFromSoap(const Xml : AnsiString; const DecSep : char);
begin
  LoadDataFromSoap(Xml,stEvapoData,DecSep);
end;

Function TMasterCtnHECTEO50.DateLastValue (IdVariable : integer)  : TDate;
var
  I, J : integer;
  obj : TCustCtnHECTEO50;
  aYear, aMonth, aDay : Word;
  DateMax, DateMin : Integer;
  Initialisation : Boolean;
begin
  result := 0;
  // Recherche du max et du min
  datemax := 0;
  dateMin := -1;
  Initialisation := True;
  for i := 0 to CountElement -1 do
  begin
    obj := ObjectItems[I] as TCustCtnHECTEO50;
    if (obj <> nil) then
      if ( (DateMax < obj.DateDonnee) Or Initialisation ) then
        begin
          DateMax := Trunc(obj.DateDonnee);
        end;
      if ( (DateMin > obj.DateDonnee) Or Initialisation ) then
        begin
          DateMin := Trunc(obj.DateDonnee);
        end;
      Initialisation := False;
  end;

  // balayage de Max à Min pour touver la dernière date
  // à la quelle on a une valeur (pas de données manquantes) et quelle soit non nulle
  for I := trunc(DateMax) downto trunc(DateMin) do
    begin
      DecodeDate(I, aYear, aMonth, aDay);
      J := ChercheDetail( aDay, aMonth, aYear);
      obj := ObjectItems[J] as TCustCtnHECTEO50;
      if (obj <> nil) then
        if ( obj.ValeurDonnee(IdVariable) > 0) then
          begin
            Result := I;
            Exit;
          end;

    end;
end;

Function TMasterCtnHECTEO50.GetPluvioAsSoap;
var
  I : Integer;
  Obj : TCustCtnHecTeo50;
begin
  //
  Result := BeginTag(stPluvioDatas);
  for I := 0 to CountElement -1 do
  begin
    Obj := TCustCtnHecTeo50(self.ObjectItems [i]);
    Result := Result + DateAsXmlTag(stPluvioData, Obj.GetDateDonnee, IntToStr(Obj.FRT));
    //Result := Result + '<' + stPluvioData + ' annee="' + IntToStr(Obj.FANNEE) + '" mois="' +IntToStr(Obj.FMOIS) + '" jour="' +IntToStr(Obj.FJOUR) + '" valeur="' + IntToStr(Obj.FRT) + '" />';
  end;
  Result := Result + EndTag(stPluvioDatas);
end;

Function TMasterCtnHECTEO50.GetEvapoAsSoap;
var
  I : Integer;
  Obj : TCustCtnHecTeo50;
begin
  //
  Result := BeginTag(stEvapoDatas);
  for I := 0 to CountElement -1 do
  begin
    Obj := TCustCtnHecTeo50(self.ObjectItems [i]);
    Result := Result + DateAsXmlTag(stEvapoData, Obj.GetDateDonnee, IntToStr(Obj.FETP));
    //Result := Result + '<' +stEvapoData+ ' annee="' + IntToStr(Obj.FANNEE) + '" mois="' +IntToStr(Obj.FMOIS) + '" jour="' +IntToStr(Obj.FJOUR) + '" valeur="' + IntToStr(Obj.FETP) + '" />';
  end;
  Result := Result + EndTag(stEvapoDatas);
end;

constructor TCustCtnHECTEO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
//  NameIdObject := 'Idobj';
  KeyFieldCount := 5;
  SQLOrderByStatement := 'annee,mois,jour,heure';
//  SetDBFieldInfo (['datedonnee'],dbftNone);
end;

procedure TCustCtnHECTEO50.SetIdStation (value : longint);
begin
  if Value = FIdStation then exit;
  Modified := true;
  FIdStation := value;
end;

procedure TCustCtnHECTEO50.SetAnnee (value : word);
begin
  if Value = FAnnee then exit;
  Modified := true;
  FAnnee := value;
end;

procedure TCustCtnHECTEO50.SetMois (value : word);
begin
  if Value = FMois then exit;
  Modified := true;
  FMois := value;
end;

procedure TCustCtnHECTEO50.SetJour (value : word);
begin
  if Value = FJour then exit;
  Modified := true;
  FJour := value;
end;

procedure TCustCtnHECTEO50.SetHeure (value : word);
begin
	if Value = FHeure then exit;
	Modified := true;
	FHeure := value;
end;


procedure TCustCtnHECTEO50.setHmn_Status(const Value: integer);
begin
  if Fhmn_Status <> Value then modified := true;
  Fhmn_Status := Value;
end;

procedure TCustCtnHECTEO50.setHmx_Status(const Value: integer);
begin
  if Fhmx_Status <> Value then modified := true;
  Fhmx_Status := Value;
end;

function TCustCtnHECTEO50.GetHeure : word;
begin
  if (FHeure > 24) or (FHeure < 0) then
     Result := 0
   else
     Result := FHeure;
end;

procedure TCustCtnHECTEO50.SetDateDonnee (value : TDate);
var
  a,m,j : Word;

begin
	If (Value=0) then
     begin
       FANNEE := 0;
       FMOIS := 0;
       FJOUR := 0;
       exit;
     end;
  try
    DecodeDate (value,a,m,j);
    SetAnnee(a);
    SetMois(m);
    SetJour(j);
  except
  end;
end;

function TCustCtnHECTEO50.GetDateDonnee : TDate;
begin
  Result := 0;
  If (FAnnee=0) or (FMois=0) or (FJour=0) then exit;
  try
    Result := EncodeDate (FAnnee,FMois,FJour);
  except
  end;
end;

function TCustCtnHECTEO50.GetDateDonneeAsString : String;
begin
  Result := DateToStr(EncodeDate (FAnnee,FMois,FJour));
end;

procedure TCustCtnHECTEO50.SetDateDonneeAsString (value : String);
var
  a,m,j : Word;

begin
  DecodeDate (StrToDate(value),a,m,j);
  SetAnnee(a);
  SetMois(m);
  SetJour(j);
end;

procedure TCustCtnHecTEO50.ClearDonnee;
begin
  TN :=0;
  TX := 0;
  RT :=0;
  RJ := 0;
  RN := 0;
  DJ := 0;
  DT := 0;
  HMN := 0;
  HMX := 0;
  ETP := 0;
  INS := 0;
  FFFM  := 0;
  FTSVM := 0;
  FGLOT := 0;
  FDD2  := 0;
  FTDM  := 0;
  FTNSOL  := 0;
  FHXY  := '0000';
  FDXY  := 0;
end;

function TCustCtnHecTEO50.DataAsString  (Variables : array of integer; Separateur : string; JourCalendaire : boolean) : AnsiString;

function VerifieValeurVide(ListValues : Array of Integer; AFormule : String) : String;
var i, AValue : integer;

begin
	for I := 0 to Length(ListValues)-1 do
	 begin
		 AValue := ListValues[i];
		 if AValue = valeurVide then
			begin
				Result := Separateur; //TAB;
				Break;
			end
		 else
			 Result := AFormule + Separateur; //TAB;
	 end;
end;

var
  s : String;
	Obj : TMasterCtnHecTeo50;
	IntTemp : Integer;
	ValueTemp : Double;

begin
  Obj := nil;
  if CtnParentList <> nil then
     if CtnParentList.CtnMaster <> nil then
				if CtnParentList.CtnMaster is TMasterCtnHecTeo50 then
					 Obj := TMasterCtnHecTeo50 (CtnParentList.CtnMaster);

  S := IntToStr(idStation)+Separateur+
       IntToStr(Annee)+Separateur+
       IntToStr (Mois)+Separateur+
			 IntToStr (JOUR)+Separateur;
  if JourCalendaire then
     s := s + IntToStr(DateToJulian (annee,EncodeDate(Annee,mois,jour)))+separateur;
	{* Température Minimale *}
	if IntegerIsIn (LTN,Variables) then
		S := S +	VerifieValeurVide( TN ,ValeurForm (2, CalculeVariable (LTN,TN)));
	{* Température Maximale *}
	if IntegerIsIn (LTX,Variables) then
		S := S + VerifieValeurVide(TX, ValeurForm (2,CalculeVariable (LTX,TX)));
	{* Température Moyenne *}
	if IntegerIsIn (LTemp,Variables) then
		S := S + VerifieValeurVide([TX,TN],ValeurForm (2,(((CalculeVariable (LTX,TX)) + (CalculeVariable (LTN,TN)))/2)));
	{* Cumul des Températures base 0°C *}
	if IntegerIsIn (LCumulTemp0,Variables) then
		 begin
			 if Obj <> nil then
					begin
						if self.DateDonnee >= Obj.DateDebutCumulTemp then
						 if (TN <> valeurVide) and (TX <> valeurVide) then
							begin
							 ValueTemp := (((CalculeVariable (LTX,TX)) +(CalculeVariable (LTN,TN)))/2);
								if ValueTemp > 0 then
								 begin
									 Obj.Variable [LCumulTemp0] := ValueTemp;
									 Obj.FOldValueCumulTemp0 := ValueTemp;
								 end
								else
								 Obj.FOldValueCumulTemp0 := 0;
							end
						else
							Obj.Variable [LCumulTemp0] := Obj.FOldValueCumulTemp0;
						S := S + ValeurForm (2,Obj.Variable [LCumulTemp0]) + Separateur;
					end
				else
					S := S + Separateur;
		 end;
	{* Cumul des Températures base 3°C *}
	if IntegerIsIn (LCumulTemp3,Variables) then
		 begin
			 if Obj <> nil then
					begin
						if self.DateDonnee >= Obj.DateDebutCumulTemp then
						 if (TN <> valeurVide) and (TX <> valeurVide) then
							begin
							 ValueTemp := (((CalculeVariable (LTX,TX)) +(CalculeVariable (LTN,TN)))/3);
								if ValueTemp > 0 then
								 begin
									 Obj.Variable [LCumulTemp3] := ValueTemp;
									 Obj.FOldValueCumulTemp3 := ValueTemp;
								 end
								else
								 Obj.FOldValueCumulTemp3 := 0;
							end
						else
						 Obj.Variable [LCumulTemp3] := Obj.FOldValueCumulTemp3;
						S := S + ValeurForm (2,Obj.Variable [LCumulTemp3]) + Separateur;
					end
				else
					S := S + Separateur;
		 end;
	{* Pluviométrie *}
	if IntegerIsIn (LRT,Variables) then
		S := S + VerifieValeurVide(RT, ValeurForm(2,CalculeVariable (LRT,RT)));
	{* Cumul des Pluies *}
	if IntegerIsIn (LCumulPluvio,Variables) then
		 begin
			 if Obj <> nil then
          begin
						if self.DateDonnee >= Obj.DateDebutCumulPluvio then
						 if RT <> ValeurVide then
							begin
								Obj.FOldValueCumulPluvio := CalculeVariable (LRT,RT);
								Obj.Variable [LCumulPluvio] := CalculeVariable (LRT,RT);
							end
						 else
							 Obj.Variable [LCumulPluvio] := 0;
						 S := S + ValeurForm (2,Obj.Variable [LCumulPluvio]) + Separateur;
					end
        else
          S := S + Separateur;
     end;
	{* Hygrométrie Minimale *}
	if IntegerIsIn (LHMN,Variables) then
		 S := S + VerifieValeurVide(HMN, ValeurForm (2,CalculeVariable (LHMN,HMN)));
	{* Hygrométrie Maximale *}
	if IntegerIsIn (LHMX,Variables) then
		 S := S + VerifieValeurVide(HMX, ValeurForm (2,CalculeVariable (LHMX,HMX)));
	{* Hygrométrie Moyenne *}
	if IntegerIsIn (LHygro,Variables) then
		 S := S + VerifieValeurVide([HMN,HMX], ValeurForm (2,(CalculeVariable (LHMX,HMX)+CalculeVariable (LHMN,HMN))/2));
	{* Evapo-Transpiration Potentiel *}
	if IntegerIsIn (LETP,Variables) then
		 S := S + VerifieValeurVide(ETP, ValeurForm (2,CalculeVariable (LETP,ETP)));
	{* Cumul Evapo-Transpiration Potentiel *}
	if IntegerIsIn (LCumulETP,Variables) then
		 begin
			 if Obj <> nil then
					begin
						if self.DateDonnee >= Obj.DateDebutCumulPluvio then
						 if ETP <> valeurVide then
							begin
								Obj.FOldValueCumulETP := CalculeVariable (LETP,ETP);
								Obj.Variable [LCumulETP] := CalculeVariable (LETP,ETP);
							end
						 else
							 Obj.Variable [LCumulETP] := Obj.FOldValueCumulETP;
						S := S + ValeurForm (2,Obj.Variable [LCumulETP]) + Separateur;
					end
				else
					S := S + Separateur;
		 end;
	{* Evapo-Transpiration Potentiel - Pluie  *}
	if IntegerIsIn (LETP_P,Variables) then
		 S := S + VerifieValeurVide([ETP,RT],ValeurForm (2,(CalculeVariable (LETP,ETP))-(CalculeVariable(LRT,RT))));
	{* Cumul Evapo-Transpiration Potentiel - Pluie *}
	if IntegerIsIn (LCumulETP_P,Variables) then
		 begin
			 if Obj <> nil then
          begin
						if self.DateDonnee >= Obj.DateDebutCumulPluvio then
							if (ETP <> valeurVide) and (RT <> valeurVide) then
							 begin
								 Obj.FOldValueCumulETP_P := (CalculeVariable (LETP,ETP))-(CalculeVariable(LRT,RT));
								 Obj.Variable [LCumulETP_P] := (CalculeVariable (LETP,ETP))-(CalculeVariable(LRT,RT));
							 end
							else
								 Obj.Variable [LCumulETP_P] := Obj.FOldValueCumulETP_P;
						S := S + ValeurForm (2,Obj.Variable [LCumulETP_P]) + Separateur;
					end
        else
          S := S + Separateur;
		 end;
	{* Insolation *}
  if IntegerIsIn (LINST,Variables) then
		 S := S + VerifieValeurVide(INS, ValeurForm(2,CalculeVariable (LINST,INS)));
	{* Force du Vent *}
	IntTemp := Trunc(FFM);
	if IntegerIsIn (LFFM,Variables) then
		 S := S + VerifieValeurVide(IntTemp, ValeurForm (2,CalculeVariable (LFFM,FFM)));
	{* Tension de vapeur *}
	IntTemp := Trunc(TSVM);
	if IntegerIsIn (LTSVM,Variables) then
		 S := S + VerifieValeurVide(IntTemp, ValeurForm (2,CalculeVariable (LTSVM,TSVM)));
	{* Rayonnement Global *}
	if IntegerIsIn (LGLOT,Variables) then
		 S := S + VerifieValeurVide(GLOT, ValeurForm (2,CalculeVariable (LGLOT,GLOT)));
	{* Température de Rosée *}
	if IntegerIsIn (LTDM,Variables) then
		 S := S + VerifieValeurVide(TDM, ValeurForm (2,CalculeVariable (LTDM,TDM)));
	{* Température minimal à 10 cm du Sol *}
	if IntegerIsIn (LTNSOL,Variables) then
		 S := S + VerifieValeurVide(TNSOL,ValeurForm (2,CalculeVariable (LTNSOL,TNSOL)));
	{* Direction du vent Maximal *}
	if IntegerIsIn (LDXY,Variables) then
		 S := S + VerifieValeurVide(DXY,ValeurForm (2,CalculeVariable (LDXY,DXY)));

	Result := S;
end;

//  if IntegerIsIn (LRJ,Variables) then
//     S := S + IntToStr (RJ)+TAB;
//  if IntegerIsIn (LRN,Variables) then
//     S := S + IntToStr (RN)+TAB;
//  if IntegerIsIn (LDJ,Variables) then
//     S := S + IntToStr (DJ)+TAB;
//  if IntegerIsIn (LDT,Variables) then
//     S := S + IntToStr (DT)+TAB;
//  if IntegerIsIn (LDD2,Variables) then
//     S := S + ValeurForm (2,CalculeVariable (DD2,LDD2))+TAB;

function TCustCtnHECTEO50.ValeurDonnee (IdTypeDonnee : integer) : double;
begin
  case IdTypeDonnee of
    LTN : Result := CalculeVariable (IdTypeDonnee,FTN);
    LTX : Result := CalculeVariable (IdTypeDonnee,FTX);
    LRT : Result := CalculeVariable (IdTypeDonnee,FRT);
		LHMN : Result := CalculeVariable (IdTypeDonnee,FHMN);
    LHMX : Result := CalculeVariable (IdTypeDonnee,FHMX);
    LETP : Result := CalculeVariable (IdTypeDonnee,FETP);
    LINST : Result := CalculeVariable (IdTypeDonnee,FINS);
		LGLOT : Result := CalculeVariable (IdTypeDonnee,FGLOT);
    LTSVM : Result := CalculeVariable (IdTypeDonnee,FTSVM);
		LFFM : Result := CalculeVariable (IdTypeDonnee,FFFM);
		LDD2 : Result := CalculeVariable (IdTypeDonnee,FDD2);
    LTemp  : Result := (CalculeVariable (LTN,FTN)+CalculeVariable (LTX,FTX))/2;
    LHygro  : Result := (CalculeVariable (LHMN,FHMN)+CalculeVariable (LHMX,FHMX))/2;
		LTDM : Result := CalculeVariable (IdTypeDonnee,FTDM);
    LTNSOL : Result := CalculeVariable (IdTypeDonnee,FTNSOL);
    LDXY : Result := CalculeVariable (IdTypeDonnee,FDXY);
  else
    Result := 0;
  end;
end;

//    LRJ : Result := CalculeVariable (FRJ,IdTypeDonnee);
//    LRN : Result := CalculeVariable (FRN,IdTypeDonnee);
//    LDJ : Result := CalculeVariable (FDJ,IdTypeDonnee);
//    LDT : Result := CalculeVariable (FDT,IdTypeDonnee);

class procedure TCustCtnHECTEO50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDSTATION') do
   begin
     Visible := true;
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Station';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ANNEE') do
   begin
     Visible := true;
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('MOIS') do
   begin
     Visible := true;
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Mois';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('JOUR') do
   begin
     Visible := true;
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Jour';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDRECORD') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('TN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Température mini';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateDonnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 18;
     DisplayLabel := 'Date donnée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     DatabaseAccess := false;
   end;
   with FieldInfoByName ('TX') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Température Maxi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Pluviométrie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RT_mm') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Pluviométrie (mm)';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     DatabaseAccess := false;
   end;
   with FieldInfoByName ('RJ') do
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
   with FieldInfoByName ('RN') do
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
   with FieldInfoByName ('DJ') do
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
   with FieldInfoByName ('DT') do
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
   with FieldInfoByName ('HMN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Humidité mini';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('HMX') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Humidité maxi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ETP') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'ETP';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ETP_mm') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'ETP (mm)';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     DatabaseAccess := false;
   end;
   with FieldInfoByName ('INS') do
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
   with FieldInfoByName ('GLOT') do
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
   with FieldInfoByName ('FFM') do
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
     Precision := 5;
   end;
   with FieldInfoByName ('DD2') do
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
     Precision := 5;
   end;
   with FieldInfoByName ('TSVM') do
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
     Precision := 5;
   end;
end;

procedure TCustCtnHECTEO50.SetIdent (Station : longint;AAnnee,AMois,AJour : word);
begin
  IdStation := Station;
  Annee := AAnnee;
  Mois := AMois;
  Jour := AJour;
  Heure := 0;
end;

function TCtnHecTeo50.QueryForLocate : boolean;
begin
  Result := true;
end;

function TCtnHecTeo50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
begin
  if ACtnMasterSource is TMasterCtnHecTeo50 then
     begin
       if TMasterCtnHecTeo50 (ACtnMasterSource).ChargePeriode then
          Result := ' where idstation=:idstation and Heure=0 '
          +' and ((annee*10000)+(mois*100)+jour) >=((:annee*10000)+(:mois*100)+:jour)'
          +' and ((annee*10000)+(mois*100)+jour) <=((:anneefin*10000)+(:moisfin*100)+:jourfin)'

        else
          Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
     end
   else
     Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
end;

procedure TCtnHecTeo50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
  if ACtnMasterSource is TMasterCtnHecTeo50 then
     begin
       if TMasterCtnHecTeo50 (ACtnMasterSource).ChargePeriode then
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
          with TCtnFIBDataset(Dataset).Params do
          begin
            AddName('IdStation',0);
            AddName('Annee',1);
            AddName('AnneeFin',2);
            AddName('Mois',3);
            AddName('MoisFin',4);
            AddName('Jour',5);
            AddName('JourFin',6);
          end
{$endif}
{$endif}
        else
          inherited CreateSQLParams (ACtnMasterSource);
     end
   else
     inherited CreateSQLParams (ACtnMasterSource);
end;


function TCtnHECTEO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTEO50;
end;

function TCtnHECTEO50.GetTableName : String;
begin
  Result := 'HECTEO50';
end;

function TCtnHECTEO50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECTEO50.GetRT_mm: double;
begin
  Result := FRT/10;
end;

procedure TCustCtnHECTEO50.SetRT_mm(const Value: double);
begin
  FRT := round(value*10);
end;

procedure TCustCtnHECTEO50.setRt_Status(const Value: integer);
begin
  if Frt_Status <> Value then modified := true;
  Frt_Status := Value;
end;

procedure TCustCtnHECTEO50.setTn_Status(const Value: integer);
begin
  if Ftn_Status <> Value then modified := true;
  Ftn_Status := Value;
end;

procedure TCustCtnHECTEO50.setTx_Status(const Value: integer);
begin
  if Ftx_Status <> Value then modified := true;
  Ftx_Status := Value;
end;

function TCustCtnHECTEO50.GetETP_mm: double;
begin
  // permettre la saisie de réels dans ETP
  Result := FETP/10;
end;

procedure TCustCtnHECTEO50.SetETP_mm(const Value: double);
begin
  // permettre la saisie de réels dans ETP
  FETP := round(Value*10);
end;

procedure TCustCtnHECTEO50.setEtp_Status(const Value: integer);
begin
  if Fetp_Status <> Value then Modified := true;
  Fetp_Status := Value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHecTeo50,TCtnHECTEO50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHecTeo50,TCustCtnHECTEO50,TCtnHECTEO50]);
  except
  end;
end.
