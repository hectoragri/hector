{ 15/02/2017 23:25:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.118)  }
{ 30/04/2016 17:48:21 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/04/2016 19:55:21 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 00:05:35 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/04/2016 07:07:04 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 10/03/2016 22:49:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 09/03/2016 21:53:26 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.190.161)  }
{ 16/03/2014 20:03:08 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/03/2014 10:17:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.190)  }
{ 11/03/2013 23:29:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/07/2012 22:55:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/07/2012 00:01:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 23:50:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 00:51:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/02/2012 00:33:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/02/2012 10:41:07 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 20:58:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 02/01/2011 23:30:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 02/01/2011 00:50:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.10)  }
{ 15/12/2010 23:11:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/12/2010 00:16:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 19/06/2010 16:49:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 21:40:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/03/2010 23:03:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 11/06/2008 18:48:51 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/08/2007 13:47:24 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 13/05/2005 18:00:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 19/03/2004 15:05:32 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/05/2003 18:18:45 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:15:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/05/2003 10:07:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$INCLUDE Directives.pas}
unit CtnHecPar50lib;

interface

uses
{$ifndef Android}
  Windows, Messages,
  Graphics,
  Controls,
{$ifndef UseSoapOnly}
{$ifdef Usefibfibplus}
  CtnFibDB,
{$endif}
  FIBQuery,
{$endif}
{$ifdef AppliHector}
    CtnLkupCommune,ctnDbCtrls,
{$endif}
  DB, StdCtrls,

{$else}
{$endif}
  SysUtils, Classes,
  HeCtn, CtnHecLoc50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPAR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObjEx : String;
    FIdentObjPar : String;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FCleDate : TDate;
    FAnnee : String;
    FNom : String;
    FIdTopologie : longint;
    FCadastre : String;
    FDescription : String;
    FCommune : String;
    FCodeInsee : String;
    FSurface : Double;
    FIdOrientation : longint;
    FIdPente : longint;
    FProfondeurSol : integer;
    FProfondeurArable : integer;
    fLongitude : double;
    flatitude : double;
    fAltitude : double;
    fZoom : integer;
(*
    fCarte : TCtnImageField;
    fWorldInfo : TCtnMemoField;
*)
    fReserveUtile : integer;
    fuuidRecord : String;
    fIdStationPluvio : integer;
    fIdStationEtp : integer;
    fIdAuteur : integer;
    fIdObjLocInfo : integer;
    fIdTypeAcces : longint;
    fIdTypeSol : longint;
    fIdUsage : longint;
    fIdInfo_irrigation : integer;
    FIdInfoMeteo_annee : integer;
    FIdInfoMeteo_mois : integer;
    FIdInfoMeteo_jour : integer;
    FIdInfoMeteo_Donnee : integer;
    procedure SetIdentObjEX (value : String);
    procedure SetIdentObjPar (value : String);
    procedure SetLatitude (value : double);
    procedure SetLongitude (value : double);
    procedure setZoom(const Value: longint);
    procedure setAltitude(const Value: double);
{$ifndef Android}
    function GetAsEdiXMl2: String;
{$else}
{$endif}
    procedure SetDescription (value : String);
    procedure SetAnnee (value : String);
    procedure SetNom (value : String);
    procedure SetCommune (value : String);
    procedure setIdUsage(const Value: longint);
    procedure setIdInfo_irrigation(const Value: integer);
    procedure setIdInfoMeteo_annee(const Value: integer);
    procedure setIdInfoMeteo_jour(const Value: integer);
    procedure setIdInfoMeteo_mois(const Value: integer);
    procedure setIdInfoMeteo_Donnee(const Value: integer);
    //function GetAsEdiXML2: AnsiString;
    //procedure SetAsEdiXML2(value: AnsiString);
  protected
    //function getInternal
   	//function GetAsEdiXML2 : AnsiString; override;
    //procedure SetAsEdiXML2 (value : AnsiString); override;
    //function GetInternalAsEdiXML2 : AnsiString; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObjEx : String read FIdentObjEx write SetIdentObjEx;
    Property IdentObjPar : String read FIdentObjPar write SetIdentObjPar;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property CleDate : TDate read FCleDate write FCleDate;
    Property Annee : String read FAnnee write setAnnee;
    Property Nom : String read FNom write setNom;
    Property IdTopologie : longint read FIdTopologie write FIdTopologie;
    Property Cadastre : String read FCadastre write FCadastre;
    Property Description : String read FDescription write setDescription;
    Property Commune : String read FCommune write setCommune;
    Property Surface : Double read FSurface write FSurface;
    Property IdOrientation : longint read FIdOrientation write FIdOrientation;
    Property IdPente : longint read FIdPente write FIdPente;
    Property ProfondeurSol : longint read FProfondeurSol write FProfondeurSol;
    Property ProfondeurArable : longint read FProfondeurArable write FProfondeurArable;
    property Latitude : double read flatitude write setlatitude;
    property Longitude : double read flongitude write setlongitude;
    property Altitude : double read fAltitude write setAltitude;
    Property CodeInsee : String read FCodeInsee write FCodeInsee;
    Property Zoom : longint read FZoom write setZoom;
    Property ReserveUtile : integer read FReserveUtile write FReserveUtile;
    Property IdStationPluvio : integer read FIdStationPluvio write FIdStationPluvio;
    Property IdStationEtp : integer read FIdStationEtp write FIdStationEtp;
    Property IdAuteur : integer read FIdAuteur write FIdAuteur;
    Property IdObjLocInfo : integer read FIdObjlocInfo write FIdObjlocInfo;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property IdTypedeSol : longint read FIdTypeSol write FIdTypeSol;
    Property IdUsage : longint read FIdUsage write setIdUsage;
(*
    property Carte : TCtnImageField read fCarte write fCarte;
    property WorldInfo : TCtnMemoField read fWorldInfo write fWorldInfo;
*)
    Property IdInfo_irrigation : integer read FIdInfo_irrigation write setIdInfo_irrigation;
    Property IdInfoMeteo_Annee : integer read FIdInfoMeteo_annee write setIdInfoMeteo_annee;
    Property IdInfoMeteo_mois : integer read FIdInfoMeteo_mois write setIdInfoMeteo_mois;
    Property IdInfoMeteo_jour : integer read FIdInfoMeteo_jour write setIdInfoMeteo_jour;
    Property IdInfoMeteo_Donnee : integer read FIdInfoMeteo_Donnee write setIdInfoMeteo_Donnee;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    property OnAfterLoad;
    Property _00_IdentObjEx : String read FIdentObjEx write SetIdentObjEx;
    Property _01_IdentObjPar : String read FIdentObjPar write SetIdentObjPar;
    Property _02_IdObj : word read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_CleDate : TDate read FCleDate write FCleDate;
    Property _06_Annee : String read FAnnee write FAnnee;
    Property _07_Nom : String read FNom write setNom;
    Property _08_IdTopologie : longint read FIdTopologie write FIdTopologie;
    Property _09_Cadastre : String read FCadastre write FCadastre;
    Property _10_Description : String read FDescription write setDescription;
    Property _11_Commune : String read FCommune write setCommune;
    Property _12_Surface : Double read FSurface write FSurface;
    Property _13_IdOrientation : longint read FIdOrientation write FIdOrientation;
    Property _14_IdPente : longint read FIdPente write FIdPente;
    Property _15_ProfondeurSol : longint read FProfondeurSol write FProfondeurSol;
    Property _16_ProfondeurArable : longint read FProfondeurArable write FProfondeurArable;
    property _17_Latitude : double read flatitude write setlatitude;
    property _18_Longitude : double read flongitude write setlongitude;
    Property _19_CodeInsee : String read FCodeInsee write FCodeInsee;
    property _20_Altitude : double read fAltitude write fAltitude;
    Property _24_Zoom : longint read FZoom write setZoom;
    Property _28_ReserveUtile : integer read FReserveUtile write FReserveUtile;
    Property _29_IdStationPluvio : integer read FIdStationPluvio write FIdStationPluvio;
    Property _30_IdStationEtp : integer read FIdStationEtp write FIdStationEtp;
    Property _32_IdAuteur : integer read FIdAuteur write FIdAuteur;
    Property _35_IdObjLocInfo : integer read FIdObjlocInfo write FIdObjlocInfo;
    Property _38_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _40_IdTypedeSol : longint read FIdTypeSol write FIdTypeSol;
    Property _46_IdUsage : longint read FIdUsage write setIdUsage;
(*
    property _20_Carte : TCtnImageField read fCarte write fCarte;
    property _22_WorldInfo : TCtnMemoField read fWorldInfo write fWorldInfo;
*)
    Property _48_IdInfo_irrigation : integer read FIdInfo_irrigation write FIdInfo_irrigation;
    Property _50_IdInfoMeteo_Annee : integer read FIdInfoMeteo_annee write FIdInfoMeteo_annee;
    Property _52_IdInfoMeteo_mois : integer read FIdInfoMeteo_mois write FIdInfoMeteo_mois;
    Property _54_IdInfoMeteo_jour : integer read FIdInfoMeteo_jour write FIdInfoMeteo_jour;
    Property _56_IdInfoMeteo_Donnee : integer read FIdInfoMeteo_Donnee write setIdInfoMeteo_Donnee;
    public
{$ifndef Android}
    	property AsEdiXML2 : String read GetAsEdiXMl2;
      function GetGoogleMapUrl  (aWidth,aHeight : integer) : String;
    function XMLSummary : String;
{$else}
{$endif}
  end;


  (* Classe composant *)
type
  TCtnHECPAR50 = class(TCustCtnHECPAR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
//    procedure InternalCreateDataset; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
  end;

  T_CtnHECPAR50 = class(TCtnHECPAR50)
  protected
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
    function QueryForLocate : boolean; override;
  public
  end;


type
  TCustCtnHECPAR_usage = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdobj : longint;
    FIdRecord : longint;
    FIdUsage : longint;
    procedure SetIdentObj (value:String);
    procedure setIdObj(const Value: longint);
    procedure setidUsage (value : integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
//    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObj : longint read FIdobj write setIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdUsage : longint read FIdUsage write setIdUsage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _02_IdObj : longint read FIdobj write setIdObj;
    Property _05_IdRecord : longint read FIdRecord write FIdRecord;
    Property _06_IdUsage : longint read FIdUsage write setIdUsage;
  private
    { Déclarations privées }
  public
  end;


  (* Classe composant *)
type
  TCtnHECPAR_usage = class(TCustCtnHECPAR_usage)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHECPAR_usage = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    procedure SetIdentObj(value:String);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
  private
    { Déclarations privées }
  published
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCtnHECPAR_usage_selection = class(TCustCtnHECPAR_usage)
  private
    FIdSelection : longint;
    procedure SetIdselection(value:integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdSelection : longint read FIdSelection write setIdSelection;
  published
    Property _05_IdSelection : longint read FIdSelection write setIdSelection;
  end;

type
  TMasterCtnHECPAR_usage_Selection = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    procedure SetIdentObj(value:String);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
  private
    { Déclarations privées }
  published
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


{$ifndef Android}
{$ifdef AppliHector}
type
  TDBLookupCommuneParcelle = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}
{$endif}

procedure Register;

implementation

uses
{$ifndef Android}
   CtnDBTools,
   CtnsysTools,
{$else}
   Android.CtnsysTools,
{$endif}
   IDDictios,
   ctnConsts,
   CtnHecBib50Lib,
   CtnHecIar50Lib;

constructor TCustCtnHECPAR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
//  NameIdObject := 'IdentobjPar';
  NameIdObject := 'IDObj';
  NameIdOrdre := 'IdOrdre';
  SQLOrderByStatement := 'CLEDATE desc,nom asc';
  KeyFieldCount := 2;
end;

procedure TCustCtnHECPAR50.SetAnnee(value: String);
var
  m,d,y : word;
begin
  if FAnnee <> Value then Modified := true;
  FAnnee := value;
  try
    DecodeDate (cledate,y,m,d);
    y := StrToInt(annee);
    CleDate := EncodeDate (y,m,d);
  except
  end;
end;

procedure TCustCtnHECPAR50.SetCommune(value: String);
begin
  if FCommune <> Value then Modified := true;
  FCommune := value;
end;

procedure TCustCtnHECPAR50.SetDescription(value: String);
begin
  if FDescription <> Value then Modified := true;
  FDescription := value;
end;

procedure TCustCtnHECPAR50.SetIdentObjEx (value : String);
begin
  if FIdentObjEx <> Value then Modified := true;
  FIdentObjEx := value;
end;

procedure TCustCtnHECPAR50.SetIdentObjPar (value : String);
begin
  if FIdentObjPar <> Value then Modified := true;
  FIdentObjPar := value;
end;

procedure TCustCtnHECPAR50.setIdInfoMeteo_annee(const Value: integer);
begin
  if FIdInfoMeteo_Annee <> Value then Modified := true;
  FIdInfoMeteo_annee := Value;
end;

procedure TCustCtnHECPAR50.setIdInfoMeteo_Donnee(const Value: integer);
begin
  if FIdInfoMeteo_Donnee <> Value then Modified := true;
  FIdInfoMeteo_Donnee := Value;
end;

procedure TCustCtnHECPAR50.setIdInfoMeteo_jour(const Value: integer);
begin
  if FIdInfoMeteo_Jour <> Value then Modified := true;
  FIdInfoMeteo_jour := Value;
end;

procedure TCustCtnHECPAR50.setIdInfoMeteo_mois(const Value: integer);
begin
  if FIdInfoMeteo_Mois <> Value then Modified := true;
  FIdInfoMeteo_mois := Value;
end;

procedure TCustCtnHECPAR50.setIdInfo_irrigation(const Value: integer);
begin
  if FIdInfo_Irrigation <> Value then Modified := true;
  FIdInfo_irrigation := Value;
end;

procedure TCustCtnHECPAR50.setIdUsage(const Value: longint);
begin
  if FIdUsage <> Value then Modified := true;
  FIdUsage := Value;
end;

procedure TCustCtnHECPAR50.SetLatitude(value: double);
begin
  if FLatitude <> Value then Modified := true;
  FLatitude := value;
end;

procedure TCustCtnHECPAR50.SetLongitude(value: double);
begin
  if FLongitude <> Value then Modified := true;
  FLongitude := value;
end;
procedure TCustCtnHECPAR50.SetNom(value: String);
begin
  if FNom <> Value then Modified := true;
  FNom := value;
end;

procedure TCustCtnHECPAR50.setAltitude(const Value: double);
begin
  if FAltitude <> Value then Modified := true;
  fAltitude := Value;
end;

(*
function TCustCtnHECPAR50.GetAsEdiXML2: AnsiString;
var
	I:integer;
  anAttr: TAttribute;
begin
  //Result := self.GetInternalAsEdiXML2;
	result := '<CtnObject type="'+self.ClassName+'" nbFields="'+IntToStr(Attributes.Count)+'">';
  for I := 0 to Attributes.Count - 1 do
	begin
  	anAttr :=  TAttribute(Attributes.Items[I]);
  	result := result + '<field name="'+anAttr.Name+ '" value="'+anAttr.AsString+'"/>'
  end;
  result := result + '</CtnObject>'
end;


procedure TCustCtnHECPAR50.SetAsEdiXML2(value: AnsiString);
begin
  inherited;

end;

*)

class procedure TCustCtnHECPAR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObjEx') do
   begin
     ReadOnly := true;
     Required := false;
     DisplayWidth := 9;
     DisplayLabel := 'Code exploitation';
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('IdentObjPar') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 9;
     DisplayLabel := 'Code parcelle';
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     DisplayWidth := 6;
     DisplayLabel := 'Année';
     Visible := true;
     Size :=4;
   end;
   with FieldInfoByName ('Nom') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 100;
     DisplayLabel := 'Nom';
     Visible := true;
     Size :=100;
   end;
   with FieldInfoByName ('IdTopologie') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 60;
     DisplayLabel := 'Topologie';
     Visible := true;
     Dictionary := diDicTopologieParcelle;
   end;
   with FieldInfoByName ('Cadastre') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Cadastre';
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 100;
     DisplayLabel := 'Description';
     Visible := true;
     Size :=100;
   end;
   with FieldInfoByName ('Commune') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 100;
     DisplayLabel := 'Commune';
     Visible := true;
     Size :=100;
   end;
   with FieldInfoByName ('CodeInsee') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 30;
     DisplayLabel := 'Code insee';
     Visible := false;
     Size :=10;
   end;
   with FieldInfoByName ('Surface') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Surface en ha';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdOrientation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Orientation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrientation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdPente') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 30;
     DisplayLabel := 'Pente';
     Visible := true;
     Dictionary := diDicPenteParcelle;
   end;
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
   with FieldInfoByName ('longitude') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Longitude';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('latitude') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Latitude';
     Visible := true;
     Precision := 5;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('altitude') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Altitude';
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
   with FieldInfoByName ('idAuteur') do
   begin
     Alignment := taLeftJustify;
     DisplayWidth := 0;
     DisplayLabel := 'Auteur parcelle';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ReadOnly := true;
   end;
   with FieldInfoByName ('IdTypeacces') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''accès';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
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
     DisplayOrder := 16;
   end;
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Usage parcelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECPAR50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;

begin
//  Idobj := Owner.CreateNewIdObject(nil);
  if owner <> nil then
     o := Owner.CtnMaster;
  if (o<> nil) and (o is TCustCtnHecIAR50) then
     begin
       IdObj := TCustCtnHecIAR50(o).NumParcelle*100;
     end
   else
     inherited;
end;

procedure TCustCtnHECPAR50.setZoom(const Value: longint);
begin
  if Fzoom <> Value then Modified := true;
  FZoom := Value;
end;

{$ifndef Android}
function TCustCtnHECPAR50.GetAsEdiXMl2: String;
begin
  result := inherited GetAsEdiXMl2;
end;
{$endif}

class function TCustCtnHECPAR50.GetCtnClassID: string;
begin
  Result := '{A39374C0-D6F1-40A3-8919-57852B503BA7}';
end;

{$ifndef Android}
function TCustCtnHECPAR50.GetGoogleMapUrl (aWidth,aHeight : integer) : String;
var
  f : TFormatSettings;

begin
  f.DecimalSeparator := '.';
  Result := 'http://www.itbfr.org/apps/hector/googlemap.asp?adresse='+
      HtmlEncode(ReplaceStrStr(Commune,'''',' '));
       if CodeInsee<> '' then
          Result := Result+','+ CodeInsee;
       Result:= Result+
       '&lat='+floattostr(Latitude)+
       '&long='+floattostr(Longitude)+
       '&width='+inttostr(aWidth-50)+
       '&height='+intToStr(aHeight-40)+
       '&zoom='+IntToStr(zoom);

end;
{$endif}



(*   genere par la classe ancetre
function TCustCtnHECPAR50.GetInternalAsEdiXML2: AnsiString;
var
	I:integer;
  anAttr: TAttribute;
begin
	result := '<CtnObject type="'+self.ClassName+'" nbFields="'+IntToStr(Attributes.Count)+'">';
  for I := 0 to Attributes.Count - 1 do
	begin
  	anAttr :=  TAttribute(Attributes.Items[I]);
  	result := result + '<field name="'+anAttr.Name+ '" value="'+anAttr.AsString+'"/>'
  end;
  result := result + '</CtnObject>'
end;
*)

{$ifndef Android}
function TCustCtnHECPAR50.XMLSummary: String;
var
  iLoc: Integer;
  objInfo: TCustCtnHecLoc50;
  obj : TCustomCtnObject;
  xmlForAnObs, xmlInfo: String;
  strEditURL:String;
begin
  Result := '';
  xmlForAnObs := '';
  for iLoc := 0 to self.CountElement - 1 do
  begin
    objInfo := self.ObjectItems[iLoc] as TCustCtnHecLoc50;
    if objinfo.CtnObjectNodes <> nil then
    begin
      obj := objinfo.CtnObjectNodes[0];
      result := result + xmlForAnObs;
    end;
  end;
  result := result + xmlForAnObs;
end;
{$endif}


function TCtnHECPAR50.GetTableName : String;
begin
  Result := 'HECPAR50';
end;

function TCtnHECPAR50.CreateSQLSelectWhere(ACtnMasterSource: TCustomCtnObject): String;
begin
  Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
end;

function TCtnHECPAR50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

(*
procedure TCtnHECPAR50.InternalCreateDataset;
begin
  Dataset := CreateQuery (self,Dataset,stAliasHector_Base,CtnSession);
end;
*)

function TCtnHECPAR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPAR50;
end;

function T_CtnHecPar50.QueryForLocate : boolean;
begin
  Result := true;
end;

function T_CtnHecPar50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
begin
  Result := ' where IdentObjPar=:IdentObjPar';
end;

procedure T_CtnHecPar50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
  with TFIBDataset(Dataset).Params do
  begin
    AddName('IdentObjPar',0);
  end;
{$endif}
{$endif}
end;

{ TCtnHECPAR_usage }

function TCtnHECPAR_usage.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECPAR_usage.GetChildCtnClass: TCtnClass;
begin
  Result := TCtnHECPAR_usage;
end;

function TCtnHECPAR_usage.GetTableName: String;
begin
  Result := 'HECPARUSAGE';
end;


{ TCustCtnHECPAR_usage }

constructor TCustCtnHECPAR_usage.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount := 2;
end;

class function TCustCtnHECPAR_usage.GetCtnClassID: string;
begin
  Result := '{672DF91B-3D80-408E-ACE8-00DD3238549E}';
end;

procedure TCustCtnHECPAR_usage.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

procedure TCustCtnHECPAR_usage.setIdObj(const Value: longint);
begin
  if not Modified then
     If Value<>FIdObj then Modified:=True;
  FIdobj := Value;
end;

procedure TCustCtnHECPAR_usage.setidUsage(value: integer);
begin
  if not Modified then
     If Value<>FIdUsage then Modified:=True;
  FIdUsage:=Value;
end;

(*
procedure TCustCtnHECPAR_usage.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject (nil);
end;
*)

class procedure TCustCtnHECPAR_usage.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Usage Exploitation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

{ TCtnHECPAR_usage_selection }

constructor TCtnHECPAR_usage_selection.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
end;

class function TCtnHECPAR_usage_selection.GetCtnClassID: string;
begin
  Result := '{9858145C-BE8E-4350-9D8C-0DE11381D736}';
end;

procedure TCtnHECPAR_usage_selection.SetIdselection(value: integer);
begin
  if not Modified then
     If Value<>FIdselection then Modified:=True;
  FIdSelection:=Value;
end;

class procedure TCtnHECPAR_usage_selection.SetupFieldsProperties;
begin
  inherited;
   with FieldInfoByName ('Idselection') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Condition';
     EditMask := '';
     Visible := true;
     Dictionary := diDicConditionsRecherche;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


{ TMasterCtnHECPAR_usage_Selection }

constructor TMasterCtnHECPAR_usage_Selection.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

class function TMasterCtnHECPAR_usage_Selection.GetCtnClassID: string;
begin
  Result := '{CA5E5C0D-1579-47A7-80FC-DE92E7E6CCFF}';
end;

procedure TMasterCtnHECPAR_usage_Selection.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECPAR_usage_Selection.Create (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECPAR_usage_Selection.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;


{ TMasterCtnHECPAR_usage }

constructor TMasterCtnHECPAR_usage.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

class function TMasterCtnHECPAR_usage.GetCtnClassID: string;
begin
  Result := '{7DA17793-B975-4D95-B126-86579E2BD3E5}';
end;

procedure TMasterCtnHECPAR_usage.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECPAR_usage.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECPAR_usage.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;




{$ifndef Android}
{$ifdef AppliHector}
procedure TDBLookupCommuneParcelle.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:8;codepostal:8;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    AndSearch :=true;
    ReadOnly := false;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
        self.datasource.dataset.fieldByName('codeinsee').AsInteger := LkupDataset.fieldbyname('codeinsee').AsInteger;
        self.datasource.dataset.fieldByName('commune').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.datasource.dataset.fieldByName('idstationpluvio').AsInteger := LkupDataset.fieldbyname('idstation_pluvio').AsInteger;
        self.datasource.dataset.fieldByName('idstationetp').AsInteger := LkupDataset.fieldbyname('idstation_etp').AsInteger;
        if self.datasource.dataset.fieldByName('longitude').AsFloat = 0 then
           self.datasource.dataset.fieldByName('longitude').AsFloat := LkupDataset.fieldbyname('longitude').AsFloat;
        if self.datasource.dataset.fieldByName('latitude').AsFloat = 0 then
           self.datasource.dataset.fieldByName('latitude').AsFloat := LkupDataset.fieldbyname('latitude').AsFloat;
//        if self.datasource.dataset.fieldByName('altitude').AsFloat = 0 then
//           self.datasource.dataset.fieldByName('altitude').AsFloat := LkupDataset.fieldbyname('altitude').AsFloat;
       end;
  finally
    freeForm;
  end;
end;

 {$endif}
{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPAR50,TCtnHECPAR_usage,TCtnHECPAR_usage_selection,TMasterCtnHECPAR_usage_selection,TMasterCtnHECPAR_usage]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPAR50,TCtnHECPAR50,T_CtnHECPAR50]);
    RegisterClasses([TMasterCtnHECPAR_usage,TCtnHECPAR_usage,TCustCtnHECPAR_usage,TCtnHECPAR_usage_selection,TMasterCtnHECPAR_usage_selection,TMasterCtnHECPAR_usage_selection]);
//    RegisterInformationClass ([TCtnHECPAR_usage,TCtnHECPAR_usage_selection]);
  except
  end;
  try
{$ifndef Android}
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECPar50','Commune',TDBLookupCommuneParcelle);
    RegisterCtnPropertyEditor('TCtnHECPar50','Codeinsee',TDBLookupCommuneParcelle);
    RegisterCtnPropertyEditor('TCtnHECPar50','IdentObjEx',TDBLookupExperimentateur);
{$endif}
{$endif}
  except
  end;
end.
