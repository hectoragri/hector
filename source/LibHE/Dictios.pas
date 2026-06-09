{ 03/05/2018 18:00:47 (GMT+2:00) > [herve.escriou] checked in   }
{ 20/04/2018 15:36:21 (GMT+2:00) > [herve.escriou] checked in   }
{ 20/04/2018 00:47:46 (GMT+2:00) > [herve.escriou] checked in   }
{ 29/03/2018 09:06:55 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 22:47:31 (GMT+2:00) > [herve.escriou] checked in   }
{$INCLUDE Directives.pas}
{   PROJET : BETADIGITIS
    Unité Dictios.pas
    Mise à jour le 31/03/2019
    Copyright (c) 89,19 Hervé Escriou  Ver 7.0}

Unit Dictios;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
   Classes,SysUtils,Db,
{$ifdef Android}
{$else}
   Windows,
   StdCtrls,
   HeCtnSession,
{$endif}
{$ifndef UseSoapOnly}
   CtnFibDB,
{$endif}
{$ifdef AppliHector}
  CtnDbCtrls,
{$endif}
   HeCtn,
   xSuperObject,
   Collection,
   IDDictios;

type
  TCustCtnHecDic50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    FLCID : integer;
    FIDCulture : integer;
    FIdElement : longint;
    FIdOrdre : integer;
    FIdRecord : Longint;
    FLibelle : string;
    FLibelleReduit : string;
    FIdUnite : longint;
    FVisible : Boolean;
    FIdSousDictionnaire : longint;
    FIdSociete : longint;
    FUsage : longint;
    FAgroEdi : String;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdSousDictionnaire (value : longint);
    procedure SetLibelle (value : string);
    procedure SetLibelleReduit (value : string);
    procedure SetIdSociete(const Value: longint);
    procedure SetIdUnite(const Value: longint);
    procedure SetUsage(const Value: longint);
    procedure SetVisible(const Value: Boolean);
    procedure SetAgroEdi(const Value: String);
    procedure setLCId(const Value: longint);
    procedure setIdCulture(const Value: longint);
   protected
    FSelected : boolean;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : string; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
    function QueryForLocate : boolean; override;
    function CreateSQLSelect : string; override;
    procedure DoBeforeLoadDictio (Sender: TObject; List: TCtnObjectList);
   public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LCId : longint read FLCId write setLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdElement : longint read FIdElement write FIdElement;
    Property IdOrdre : integer read FIdOrdre write FIdOrdre;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property Libelle : string read FLibelle write SetLibelle;
    Property LibelleReduit : string read FLibelleReduit write SetLibelleReduit;
    Property IdUnite : longint read FIdUnite write SetIdUnite;
    Property Visible : Boolean read FVisible write SetVisible;
    Property IdSousDictionnaire : longint read FIdSousDictionnaire write setIdSousDictionnaire;
    Property IdSociete : longint read FIdSociete write SetIdSociete;
    Property Usage : longint read FUsage write SetUsage;
    Property AgroEdi : String read FagroEdi write SetAgroEdi;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCId : longint read FLCId write setLCId;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    Property _04_IdElement : longint read FIdElement write FIdElement;
    Property _06_IdOrdre : integer read FIdOrdre write FIdOrdre;
    Property _10_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _14_Libelle : string read FLibelle write SetLibelle;
    Property _15_LibelleReduit : string read FLibelleReduit write SetLibelleReduit;
    Property _16_IdUnite : longint read FIdUnite write FIdUnite;
    Property _17_Visible : Boolean read FVisible write FVisible;
    Property _18_IdSousDictionnaire : longint read FIdSousDictionnaire write setIdSousDictionnaire;
    Property _19_IdSociete : longint read FIdSociete write FIdSociete;
    Property _20_AgroEdi : String read FAgroEdi write SetAgroEdi;
//   Property _10_Usage : longint read FUsage write FUsage;
  end;

type
  TCustCtnHecdicmemodetail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    FLCID : integer;
    FIdCulture : longint;
    FIdElement : longint;
    FIdRecord : Longint;
    FMemo : TCtnMemoField;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdElement (value : longint);
    procedure setLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
   protected
   public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LCID : longint read FLCId write setLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdElement : longint read FIdElement write setIdElement;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property Memo : TCtnMemoField read FMemo write fMemo;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCId write setLCID;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    Property _04_IdElement : longint read FIdElement write setIdElement;
    Property _06_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _10_Memo : TCtnMemoField read FMemo write fMemo;
  end;

  TCtnHecdicmemodetail = class(TCustCtnHecdicmemodetail)
  private
  protected
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    class procedure SetupFieldsProperties; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


type
  TObjectCtnHecDic50 = class(TObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    fLCID : integer;
    FIdCulture : longint;
    FIdElement : longint;
    FIdOrdre : integer;
    FIdRecord : Longint;
    FLibelle : String;
    FLibelleReduit : String;
    FIdUnite : longint;
    FVisible : Boolean;
    FIdSousDictionnaire : longint;
    FIdSociete : longint;
    FUsage : longint;
    procedure setIdCulture(const Value: longint);
   protected
    FSelected : boolean;
   public
    { Déclarations publiques }
    Property IdDictionnaire : longint read FIdDictionnaire write FIdDictionnaire;
    Property LCID : longint read FLCId write fLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdElement : longint read FIdElement write FIdElement;
    Property IdOrdre : integer read FIdOrdre write FIdOrdre;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property Libelle : String read FLibelle write FLibelle;
    Property LibelleReduit : String read FLibelleReduit write FLibelleReduit;
    Property IdUnite : longint read FIdUnite write FIdUnite;
    Property Visible : Boolean read FVisible write FVisible;
    Property IdSousDictionnaire : longint read FIdSousDictionnaire write FIdSousDictionnaire;
    Property IdSociete : longint read FIdSociete write FIdSociete;
    Property Usage : longint read FUsage write FUsage;
  end;

  (* Classe composant *)
type
  TDistantCtnHecDic50 = class(TCustCtnHecDic50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure InternalCreateModel; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

  TLocalCtnHecDic50 = class(TDistantCtnHecDic50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure InternalCreateModel; override;
    function GetAliasDatabase : string; override;
  end;

  TCtnHecDic50 = class(TCustCtnHecDic50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure FreeDataset;
    procedure InternalCreateModel; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHecDid50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdObj : longint;
    flcid : longint;
    fIdCulture : longint;
    FIdRecord : Longint;
    FFamille : string;
    FSousFamille : string;
    FDescription : string;
    FOrdreAlpha : boolean;
    FFiltreSQL : TCtnMemoField;
    fIdobjSource : longint;
    fSaufDetail : boolean;
    fActif : boolean;
    fDateModification : TDateTime;
    FDateExport : TDateTime;
    fCountry : boolean;
    procedure SetIdObj (value : longint);
    procedure SetIdObjSource (value : longint);
    function GetDictio (Index : integer) : TCustCtnHecDic50;
    procedure SetSaufDetail(const Value: boolean);
    procedure SetLCId(const Value: longint);
    procedure setDateExport(const Value: TdateTime);
    procedure setDatemodification(const Value: TDateTime);
    procedure setIdCulture(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdObj : longint read FIdObj write SetIdObj;
    Property LcId : longint read FLCId write SetLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property Famille : string read FFamille write FFamille;
    Property SousFamille : string read FSousFamille write FSousFamille;
    Property Description : string read FDescription write FDescription;
    property OrdreAlpha : boolean read FOrdreAlpha write FOrdreAlpha;
    Property filtreSQL : TCtnMemoField read FFiltreSQL write FFiltreSQL;
    Property IdObjSource : longint read FIdObjSource write SetIdObjSource;
    Property SaufDetail : boolean read FSaufDetail write SetSaufDetail;
    Property Actif : boolean read FActif write factif;
    Property DateModification : TDateTime read FDateModification write setDatemodification;
    Property DateExport : TDateTime read FDateExport write setDateExport;
    procedure ControlTransferListe (var Strings : TStringList; var Taille : word);
    procedure Selectionne (const Selection : String; onlyLeft : boolean);
    procedure DoBeforeLoadDictio (Sender: TObject; List: TCtnObjectList);
    function LCIDStr : string;
    Property Country : boolean read FCountry write fCountry;
  protected
    Property _04_Famille : string read FFamille write FFamille;
    Property _05_SousFamille : string read FSousFamille write FSousFamille;
    Property _06_Description : string read FDescription write FDescription;
    Property _09_IdRecord : Longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
    property _00_IdObj : longint read FIdObj write SetIdObj;
    Property _01_LcId : longint read FLCId write SetLCId;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;

    property _07_OrdreAlpha : boolean read FOrdreAlpha write FOrdreAlpha;
    Property _10_filtreSQL : TCtnMemoField read FFiltreSQL write FFiltreSQL;
    Property _12_IdObjSource : longint read FIdObjSource write SetIdObjSource;
    Property _14_SaufDetail : boolean read FSaufDetail write SetSaufDetail;
    Property _15_Actif : boolean read FActif write factif;
    Property _25_DateModification : TDateTime read FDateModification write setDatemodification;
    Property _30_DateExport : TDateTime read FDateExport write setDateExport;
    Property _35_Country : boolean read FCountry write fCountry;
  public
    property Dictio [index : integer] : TCustCtnHecDic50 read GetDictio; default;
  end;

{$ifdef AppliHector}
type
  TDBLookupIdObjSource = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
  end;
{$endif}

  (* Classe composant *)
type
  TCtnHecDid50 = class(TCustCtnHecDid50)
  private
    { Déclarations privées }
    procedure InternalLoadWithSoap (Reset : boolean; const ASoapHost : String; backGround:Boolean=false);
  protected
    { Déclarations protégées }
    procedure FreeDataset;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    function GetChildCtnClass : TCtnClass; override;
    procedure Load; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHecDid_culture = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIddictionnaire : longint;
    flcid : longint;
    fIdCulture : longint;
    procedure SetIdDictionnaire (value : longint);
    procedure SetLCId(const Value: longint);
    procedure setIdCulture(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LcId : longint read FLCId write SetLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
  protected
    procedure SetCreateCtnLink(value: boolean); override;
  published
    { Déclarations publiées }
    property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LcId : longint read FLCId write SetLCId;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHecDid_culture = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIddictionnaire : longint;
    flcid : longint;
    fIdCulture : longint;
    fIdobj : longint;
    FIdRecord : Longint;
    fIdCulture_eq : longint;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdObj (value : longint);
    procedure SetLCId(const Value: longint);
    procedure setIdCulture(const Value: longint);
    procedure setIdCulture_eq(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LcId : longint read FLCId write SetLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdObj : longint read FIdObj write SetIdObj;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property IdCulture_eq : longint read FIdCulture_eq write setIdCulture_eq;
  protected
  published
    { Déclarations publiées }
    property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LcId : longint read FLCId write SetLCId;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;
    property _06_IdObj : longint read FIdObj write SetIdObj;
    Property _08_IdCulture_eq : longint read FIdCulture_eq write setIdCulture_eq;
  end;

  (* Classe composant *)
type
  TCtnHecDid_culture = class(TCustCtnHecDid_culture)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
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
  TMasterCtnHecDid_langue = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIddictionnaire : longint;
    flcid : longint;
    fIdCulture : longint;
    procedure SetIdDictionnaire (value : longint);
    procedure SetLCId(const Value: longint);
    procedure setIdCulture(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LcId : longint read FLCId write SetLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
  protected
    procedure SetCreateCtnLink(value: boolean); override;
  published
    { Déclarations publiées }
    property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LcId : longint read FLCId write SetLCId;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHecDid_langue = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIddictionnaire : longint;
    flcid : longint;
    fIdCulture : longint;
    fIdobj : longint;
    FIdRecord : Longint;
    flcid_eq : longint;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdObj (value : longint);
    procedure SetLCId(const Value: longint);
    procedure setIdCulture(const Value: longint);
    procedure setlcid_eq(const Value: longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LcId : longint read FLCId write SetLCId;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdObj : longint read FIdObj write SetIdObj;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property lcid_eq : longint read Flcid_eq write setLcid_eq;
  protected
  published
    { Déclarations publiées }
    property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LcId : longint read FLCId write SetLCId;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;
    property _06_IdObj : longint read FIdObj write SetIdObj;
    Property _08_lcid_eq : longint read FLcid_eq write setLcid_eq;
  end;

  (* Classe composant *)
type
  TCtnHecDid_langue = class(TCustCtnHecDid_langue)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

(*
    IDDICTIONNAIRE   HEC$IDITEMDICTIO NOT NULL /* HEC$IDITEMDICTIO = INTEGER DEFAULT 0 */,
    IDORDRE          HEC$SMALLINT NOT NULL /* HEC$SMALLINT = SMALLINT */,
    IDRECORD         HEC$IDRECORD /* HEC$IDRECORD = INTEGER NOT NULL */,
    IDELEMENT        HEC$IDITEMDICTIO NOT NULL /* HEC$IDITEMDICTIO = INTEGER DEFAULT 0 */,
    VISIBLE          HEC$BOOLEAN /* HEC$BOOLEAN = VARCHAR(1) DEFAULT 'F' NOT NULL CHECK (VALUE IN ('F','T')) */,
    ACTIF
*)
type
  TCustCtnHecDic_visible = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    fLCID : integer;
    fIdCulture : integer;
    FIdElement : longint;
    FIdRecord : Longint;
    FIdOrdre : integer;
    FVisible : Boolean;
    FActif : boolean;
    procedure SetIdDictionnaire (value : longint);
    procedure setLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
  protected
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LCID : longint read FLCId write setLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property IdElement : longint read FIdElement write FIdElement;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property IdOrdre : integer read FIdOrdre write FIdOrdre;
    Property Visible : Boolean read FVisible write FVisible;
    Property Actif : Boolean read FActif write FActif;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCId write setLCID;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    Property _03_IdElement : longint read FIdElement write FIdElement;
    Property _04_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : integer read FIdOrdre write FIdOrdre;
    Property _07_Visible : Boolean read FVisible write FVisible;
    Property _08_Actif : Boolean read FActif write FActif;
  end;

  TCtnHecDic_visible = class(TCustCtnHecDic_visible)
  protected
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  end;

type
  TMasterCtnHecDic_visible = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    fLCID : integer;
    fIdCulture : integer;
    procedure SetIdDictionnaire (value : longint);
    procedure SetLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property LCID : longint read FLCID write SetLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCID write SetLCID;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHecDicsyn = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire_p : longint;
    FIdElement_p : longint;
    FLCID_p : longint;
    FIdCulture_p : longint;
    FIdObj : integer;
    FIdRecord : integer;
    FIdDictionnaire_f : longint;
    FIdElement_f : longint;
    FLCID_f : longint;
    FIdCulture_f : longint;
    procedure SetIdDictionnaire_p (value : longint);
    procedure SetIdDictionnaire_f (value : longint);
    procedure SetIdElement_p(value: Integer);
    procedure SetIdElement_f(value: Integer);
    procedure SetLCId_p(value: Integer);
    procedure SetLCId_f(value: Integer);
    procedure setIdCulture_f(const Value: longint);
    procedure setIdCulture_p(const Value: longint);
  protected
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire_p : longint read FIdDictionnaire_p write SetIdDictionnaire_p;
    Property LCID_p : longint read FLCId_p write setLCID_p;
    Property IdCulture_p : longint read FIdCulture_p write setIdCulture_p;
    Property IdElement_p : longint read FIdElement_p write setIdElement_p;
    Property Idobj : Longint read FIdobj write FIdobj;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property IdDictionnaire_f : longint read FIdDictionnaire_f write setIdDictionnaire_f;
    Property IdElement_f : longint read FIdElement_f write setIdElement_f;
    Property LCID_f : longint read FLCId_f write setLCID_f;
    Property IdCulture_f : longint read FIdCulture_f write setIdCulture_f;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire_p : longint read FIdDictionnaire_p write SetIdDictionnaire_p;
    Property _01_LCID_p : longint read FLCId_p write setLCID_p;
    Property _02_IdElement_p : longint read FIdElement_p write setIdElement_p;
    Property _03_IdCulture_p : longint read FIdCulture_p write setIdCulture_p;
    Property _03_Idobj : Longint read FIdobj write FIdobj;
    Property _04_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _10_IdDictionnaire_f : longint read FIdDictionnaire_f write setIdDictionnaire_f;
    Property _11_IdElement_f : longint read FIdElement_f write setIdElement_f;
    Property _12_LCID_f : longint read FLCId_f write setLCID_f;
    Property _14_IdCulture_f : longint read FIdCulture_f write setIdCulture_f;
  end;

  TCtnHecDicsyn = class(TCustCtnHecDicsyn)
  protected
//    function GetTableName : Ansistring; override;
//    function GetAliasDatabase : Ansistring; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHecDicsyn = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    FIdElement : longint;
    fLCID : integer;
    fIdCulture : integer;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdElement (value : longint);
    procedure setLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property IdElement : longint read FIdElement write setIdElement;
    Property LCID : longint read FLCId write setLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCId write setLCID;
    Property _03_IdCulture : longint read FIdCulture write setIdCulture;
    Property _05_IdElement : longint read FIdElement write setIdElement;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHecDicAgroEdi= class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    FIdElement : longint;
    fLCID : integer;
    fIdCulture : integer;
    FIdObj : integer;
    FIdRecord : integer;
    FIdUnite : longint;
    FAgroEdi : String;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdUnite (value : longint);
    procedure SetIdElement(value: Integer);
    procedure SetAgroEdi(value: String);
    procedure setLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
  protected
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property IdElement : longint read FIdElement write setIdElement;
    Property LCID : longint read FLCId write setLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
    Property Idobj : Longint read FIdobj write FIdobj;
    Property IdRecord : Longint read FIdRecord write FIdRecord;
    Property IdUnite : longint read FIdUnite write setIdUnite;
    Property AgroEdi : String read FAgroEdi write SetAgroEdi;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCId write setLCID;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    Property _04_IdElement : longint read FIdElement write setIdElement;
    Property _06_Idobj : Longint read FIdobj write FIdobj;
    Property _08_IdRecord : Longint read FIdRecord write FIdRecord;
    Property _10_IdUnite : longint read FIdUnite write setIdUnite;
    Property _11_AgroEdi : String read FAgroEdi write setAgroEdi;
  end;

  TCtnHecDicAgroEdi = class(TCustCtnHecDicAgroEdi)
  protected
//    function GetTableName : Ansistring; override;
//    function GetAliasDatabase : Ansistring; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHecDicAgroEdi = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdDictionnaire : longint;
    FIdElement : longint;
    fLCID : integer;
    fIdCulture : integer;
    procedure SetIdDictionnaire (value : longint);
    procedure SetIdElement (value : longint);
    procedure setLCID(const Value: longint);
    procedure setIdCulture(const Value: longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property IdElement : longint read FIdElement write FIdElement;
    Property LCID : longint read FLCId write setLCID;
    Property IdCulture : longint read FIdCulture write setIdCulture;
  published
    { Déclarations publiées }
    Property _00_IdDictionnaire : longint read FIdDictionnaire write SetIdDictionnaire;
    Property _01_LCID : longint read FLCId write setLCID;
    Property _02_IdCulture : longint read FIdCulture write setIdCulture;
    Property _04_IdElement : longint read FIdElement write setIdElement;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TypeID = (tidUnite,tidSousDictio,tidSociete,tidElement);

type
  TRessource = class (TObject)
  private
    FTypeDico : longint;
    fLCID : integer;
    fIdCulture : integer;
    FIpSession : string;
    FCount : integer;
    FListeItem : TStringList;
    FDictionnaire : TCtnHecDid50;
    FSelection : String;
    FTaille : word;
    FDicTabbed : String;
    FDerniereUtilisation : TDatetime;
    FDerniereModification : TDatetime;
    fEncodeItems : boolean;
    fLibelleExiste : Boolean;
    function GetObjetDictio (index : integer):TCustCtnHecDic50;
    function GetObjetDictionnaire :TCustCtnHecDid50;
  public
    constructor Create (AOwner : TComponent; IDDico,lcid, aIdCulture : integer; const AliasDatabaseName,IpSession : string);
    destructor Destroy; override;
    function IndexElement (const Nom : String) : integer;
    function LibelleToIndexDictio (const nom : string) : integer;
    function MatchLibelleToIndexDictio (const nom : string) : integer;
    function LibelleReduitToIndexDictio (const nom : string) : integer;
    function ItemAsXML (I : word) : string;
    function AsXML : string;
    function ItemAsXML2 (I : word) : string;
    function ItemAsXMLForVigicultures (I : word) : string;
    function AsXML2 : string;
    function AsXMLForVigicultures : string;
    function ItemAsCSV (I : word) : string;
    function AsCSV : string;
    function ItemAsCSV2 (I : word) : string;
    function AsCSV2 : string;
    function ItemAsJSON (I : word) : string;
    function AsJSON : string;
    function ItemAsJSON2 (I : word) : string;
    function AsJSON2 : string;
    function AsJSON3 : string;
    function ItemAsJSON3 (I : word) : string;
    function IndexToChaine (I : integer) : String;
    function LibelleReduit (I : integer) : String;
    function LibelleEntierDic (i : integer) : string;
    function IdSousDictionnaire (i : integer) : longint;

    function LibelleToLibelleReduit (const nom : string) : string;
    function LibelleReduitToLibelle (const nom : string) : string;

    function IdElementDic (I : integer) : longint;
    function IdElementListe (I : integer) : longint;
    function IdToLibelle (aIDelement : longint) : string;
    function IdToIndex (aIDElement : longint) : integer;
    function IdToReduit (aIDElement : longint) : string;
    function OrdreDic (I : integer) : longint;

    function LibelleReduitToIDXXX (AID : TypeID; const nom : string) : longint;
    function LibelleToIDXXX (AID : TypeID; const nom : string) : longint;
    function IDToIDXXX (AID : TypeID; ID : longint) : longint;

    function IdToIdSousDictio (aIDElement : longint) : longint;
    function IdToIdSociete (aIDElement : longint) : longint;

    //Ajt 09.03.2012 #642
    function IdToAgroEdi(id:Longint):String;
    function libelleToAgroEdi(nom:String):String;
    //Fin Ajt 09.03.2012 #642

    function NombreElement : integer;
    procedure DecCompteur;
    procedure IncCompteur;
    function Compteur : integer;
    function ChargeDictionnaire(reset : boolean; backGround:Boolean=false) : boolean;
    function DicTabbed : String;
    procedure FreeDicTabbed;
    property ObjetDictio [index : integer] : TCustCtnHecDic50 read GetObjetDictio;
    property ObjetDictionnaire : TCustCtnHecDid50 read GetObjetDictionnaire;
    function FlagModification : TDateTime;
    function IdObjSource : integer;
  end;

type
  TInternalRessource = class;
  TListeRessource = class
  private
    class var fInstance: TListeRessource;
{$ifdef HectorLib}
    FLock: TRTLCriticalSection;
{$endif}
    FListeRessource : TInternalRessource;
    function GetUseSoap : boolean;
    procedure SetUseSoap (value : boolean);
    function GetSoapHost : string;
    procedure SetSoapHost (value : string);
    function GetDatabaseName : string;
    procedure SetDatabasename (value : string);
    function GetDistantDatabaseName : string;
    procedure SetDistantDatabasename (value : string);
    function GetLocalDatabaseName : string;
    procedure SetLocalDatabasename (value : string);
//    function GetDictionnaireGeneral : TStringList;
    function GetDicTable : TIBCtnDataset;
    procedure SetDicTable (value : TIBCtnDataset);
    function  Lock: TInternalRessource;
    procedure Unlock;
    function getReleaseTimeOut : integer;
    procedure SetReleaseTimeout (value : integer);
    function getLCID : integer;
    procedure SetLCID (const value : integer);
    function getIdCulture: integer;
    procedure setIDCulture(const Value: integer);
  protected
    class function GetInstance: TListeRessource; static;
{$ifdef UseFIBFibPlus}
    property DicTable : TIBCtnDataset read GetDicTable write SetDicTable;
{$endif}
  public
    constructor Create (AOwner : TComponent; const DefaultDatabaseName : string; UserRegistry : boolean);
    destructor Destroy; override;
    class property Instance: TListeRessource read GetInstance;
    property Databasename : string read GetDatabasename write SetDatabasename;
    property LocalDatabasename : string read GetLocalDatabasename write SetLocalDatabasename;
    property SoapHost : string read GetSoapHost write SetSoapHost;
    property UseSoap : boolean read GetUseSoap write SetUseSoap;
    property DistantDatabasename : string read GetDistantDatabasename write SetDistantDatabasename;
    function LibelleToOrdre (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
    function LibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint; overload;
    function LibelleToID (aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint; overload;
    {utilise la valeur de l'objet pour l'attribut afieldname si nom = '-1'}
    function LibelleToID ( aLCID, aIdCulture : integer; aCtnObject : TCustomCtnObject; const aFieldName, nom : String; const AliasDatabaseName : string) : longint; overload;
    function MatchLibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
    function LibelleToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint; overload;
    {utilise la valeur de l'objet pour l'attribut afieldname si nom = '-1'}
    function LibelleToIDUnite ( aLCID, aIdCulture : integer; aCtnObject : TCustomCtnObject; const aFieldName, nom : String; const AliasDatabaseName : string) : longint; overload;
    function LibelleReduitToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function IdToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : longint;
    function LibelleToUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : string;
    function LibelleToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : string;
    function LibelleReduitToLibelle (IDDico : integer; aLCID , aIdCulture: integer; const nom : string; const AliasDatabaseName : string) : string;
    function LibelleReduitToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
    function IDToLibelle (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string; overload;
    {utilise la valeur de l'objet pour l'attribut afieldname si id = -1}
    function IDToLibelle (aLCID, aIdCulture : integer; aCtnObject : TCustomCtnObject;const aFieldName : String;  ID : longint; const AliasDatabaseName : string) : string; overload;
    function IDToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string; overload;
    {utilise la valeur de l'objet pour l'attribut afieldname si id = -1}
    function IDToLibelleReduit (aLCID, aIdCulture : integer; aCtnObject : TCustomCtnObject;const aFieldName : String; ID : longint; const AliasDatabaseName : string) : string; overload;
    function IDToIdSousDictio (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : longint;
    function LibelleToIdSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function IndexToID (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : longint;
    function IndexToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : longint;
    function IndexToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : String;
    function IndexToLibelle (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : String;
    function IDToIndex (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : integer;

     //Ajt 09.03.2012 #642 dictionnaire pour rendre accessible idAgroEdi en fonction du libelle ou de idelement
    function liBelleToAgroEdi(IdDico:Integer; aLCID, aIdCulture : integer; Const AgroEdi:String; Const AliasDataBaseName:String):String;
    function idToAgroEdi(idDico:Integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string;
     //Fin dictionnaire pour rendre accessible idAgroEdi en fonction du libelle ou de idelement

    procedure Selectionne (IDDico : integer; aLCID, aIdCulture : integer; const Selection : string; onlyLeft : boolean; const AliasDatabaseName : string);
    function Dictionnaire (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TStringList;
    function DictionnaireSubItem (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TStringList;
    function DictionnaireAsRessource (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TRessource;
    function DictionnaireAsXML (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsXML2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsCSV (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsCSV2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsJSON (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsJSON2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function DictionnaireAsJSON3 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : string;
    function Charge (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; Reset : boolean; const AliasDatabaseName : string ) : TStringList;
    procedure DeCharge (IDDico : integer; aLCID, aIdCulture : integer; Force : boolean; const AliasDatabaseName : string);
    procedure DeChargeTout (Force : boolean; const AliasDatabaseName : string);
    procedure ReCharge (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string);
    procedure Prepare (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string; backGround:Boolean=false);
    function FlagModification (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string): TDateTime;

  //Dictionnaire général
    function DictionnaireGeneral (const AliasDatabaseName : string): TStringList;
    function GetLibelleFromID (aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : string;
    function GetIDSousDicFromLibelle (aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDSousDicFromLibelleReduit (aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDSousDicFromID (aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : longint;
    property ReleaseTimeOut : integer read GetReleaseTimeout write SetReleaseTimeOut;
    function GetIDDicFromID (aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : longint;
    function LibelleExiste (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string='') : Boolean;
    function DictioVirtuel (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string='') : Boolean;
    property LCID : integer read getLCID write setLCID;
    property IDCulture : integer read getIdCulture write setIDCulture;
  end;

  TInternalRessource = class (TObjectStringList)
  private
    fReleaseTimeOut : integer;
    FOwnerForm : TComponent;
    FDicoGen : TStringList;
    FUseSoap : boolean;
    FSoapHost : string;
    FDatabaseName : string;
    FDistantDatabaseName : string;
    fLCID : integer;
    fIdCulture : integer;
{$ifdef UseFIBFibPlus}
    FDicTable : TIBCtnDataset;
{$endif}
    procedure CompleteDicoGeneral (ARessource : TRessource; const AliasDatabaseName : string);
    function GetRessource (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; const AliasDatabaseName : String): TRessource;
    function getLCID: integer;
    procedure setLCID(const Value: integer);
  protected
{$ifdef UseFIBFibPlus}
    property DicTable : TIBCtnDataset read FDicTable write FDicTable;
{$endif}
    property UseSoap : boolean read FUseSoap write FUseSoap;
    property SoapHost : string read FSoapHost write FSoapHost;
    function GetDatabasename : string;
    function GetDistantDatabasename : string;
    function GetLocalDatabasename : string;
    procedure AutoRelease;
  public
    DicoVide : TStringList;
    constructor Create (AOwner : TComponent; const DefaultDatabaseName : string; UserRegistry : boolean);
    destructor  Destroy; override;
    function AtRessource (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TRessource;
    function Charge (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; Reset : boolean; const AliasDatabaseName : string; backGround:Boolean=false) : TStringList;
    function ChargeSubItem (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; Reset : boolean; const AliasDatabaseName : string; backGround:Boolean=false) : TStringList;
    procedure ReCharge (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string);
    procedure Prepare (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string; backGround:Boolean=false);
    procedure DeCharge (IDDico : integer; aLCID, aIdCulture : integer; Force : boolean; const AliasDatabaseName : string);
    procedure DeChargeTout (Force : boolean; const AliasDatabaseName : string);
    procedure Libere (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string);
    function Dictionnaire (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TStringList;
    function DictionnaireSubElement (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : TStringList;
    function DictionnaireAsXML (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsXML2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsCSV (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsCSV2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsJSON (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsJSON2 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DictionnaireAsJSON3 (IDDico : integer; aLCID, aIdCulture : integer; Reset : boolean; const AliasDatabaseName : string; EncodeItems : boolean) : String;
    function DicTabbed (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : String;
    function StrSelection (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : String;
    procedure Selectionne (IDDico : integer; aLCID, aIdCulture : integer; const Selection : string; onlyLeft : boolean; const AliasDatabaseName : string);
    function Index (IDDico : integer; aLCID, aIdCulture : integer; const Nom : string; const AliasDatabaseName : string) : word;
    function IndexSz (IDDico : integer; aLCID, aIdCulture : integer; const Nom : String; const AliasDatabaseName : string) : word;
    function IndexToLibelle (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : String;
    function IndexToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : String;
    function IndexToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : longint;

    function LibelleToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function IDToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : longint;
    function LibelleReduitToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function LibelleToUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : string;

    function LibelleReduitToLibelle (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : string;
    function LibelleToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : string;
    function IndexToID (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : string) : longint;
    function LibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint; overload;
    function LibelleToID (aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint; overload;
    function MatchLibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
    function LibelleReduitToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
    function IDToLibelle (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string;
    function IDToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string;
    function IDToIndex (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : integer;
    function LibelleToOrdre (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;


     //Ajt 09.03.2012 #642 dictionnaire pour rendre accessible idAgroEdi en fonction du libelle ou de idelement
    function LiBelleToAgroEdi(IdDico:Integer; aLCID, aIdCulture : integer; Const AgroEdi:String;Const AliasDataBaseName:String):String;
    function idToAgroEdi(idDico:Integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : string;
    //Fin dictionnaire pour rendre accessible idAgroEdi en fonction du libelle ou de idelement


    function IDToIdSousDictio (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : longint;
    function LibelleToIDSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function LibelleReduitToIDSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;

    function IDToIdSociete (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : string) : longint;
    function LibelleToIDSociete (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;
    function LibelleReduitToIDSociete (IDDico : integer; aLCID, aIdCulture : integer; const nom : string; const AliasDatabaseName : string) : longint;

    function NombreElement (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string) : integer;
    function FlagModification (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string = ''): TDateTime;

//Dictionnaire général
    Property DictionnaireGeneral : TStringList read FDicoGen;
    function GetIDDicFromLibelle ( aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDDicFromLibelleReduit ( aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDDicFromID ( aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : longint;
    function GetIDSousDicFromLibelle ( aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDSousDicFromLibelleReduit ( aLCID, aIdCulture : integer; const Libelle : string; const AliasDatabaseName : string) : longint;
    function GetIDSousDicFromID ( aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : longint;
    function GetLibelleFromID ( aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : string) : string;
    function LibelleExiste (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string='') : Boolean;
    function DictioVirtuel(IDDico: integer; aLCID, aIdCulture : integer; const AliasDatabaseName: string): Boolean;
    property LCID : integer read getLCID write setLCID;
  end;

procedure CreateInternalDictionnary (AOwner : TComponent; const DefaultDatabaseName : string; UserRegistry : boolean = true);
procedure DestroyInternalDictionnary;

function CreateNewItemIdElement (IDDic,idRoot : integer) : integer;
function CreateNewItem (IDDic,alcid, aIdCulture,ID : longint;const ALibelle,ALibelleReduit : string;AIdUnite,
                          AIdSousDictionnaire,AIdSociete, AUsage : longint;aVisible : boolean) : longint; overload;
function CreateNewItem (IDDic,alcid, aIdCulture,ID : longint;const ALibelle,ALibelleReduit : string) : longint; overload;
function CreateNewItem (IDDic,alcid, aIdCulture : longint;const ALibelle,ALibelleReduit : string) : longint; overload;
procedure DeleteItem (IDDic,alcid, aIdCulture,ID : longint);


var
  CBSplash : procedure (msg : string);

function Dictionnaires : TListeRessource;

const
  libelleInconnu = 'INCONNU';

(*ype
  TLangRec = record
    lcid: UInt32;
    cultureCode: string;
    cultureName: string;
    langName: string;
    nativeLangName: string;
  end;

function GetLangRec (aLCID : integer) : TLangRec;

const
{$I DKL_LanguageCodes.inc}
*)

procedure Register;

implementation

uses
  Variants,
  system.strutils,
  HeCtnModel,
  dkl_LanguageCodes,
{$ifdef Android}
  fmx.Forms,
  FMX.Controls,
  System.UITypes,
  Android.CtnSysTools,
{$else}
  Forms,Controls,
  CtnDbTools,
  HeCtnModelFibPlus,
  CtnSysTools,
  jclMime,
  htmlTools,
  DictiosClient,
  SqlTxtRtns,
{$ifdef VER185}
  xdomCore,
{$else}
{$ifdef ver185}
  xdom_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
  XMLTools,

{$endif}
  CtnConsts;

var
  InternalDictionnaires : TListeRessource;

const
  cLongueurLibelle=100;

(*
function GetLangRec (aLCID : integer) : TLangRec;
var
  langRec: TLangRec;

begin
  for langRec in LangRecs do
  begin
    if langRec.lcid = alcid then
       begin
         Result := langRec;
         exit;
       end;
  end;
end;
*)

function Dictionnaires : TListeRessource;
begin
  Result := InternalDictionnaires;
end;

function _UpperCase (value : string) : string;
begin
{$ifdef Android}
   Result := UpperCase(value);
{$else}
   Result := UpperCase(ctnsystools.ReplaceAccentStr (value));
{$endif}
end;

{ TMasterCtnHecDic_visible }
constructor TMasterCtnHecDic_visible.Create(AOwner: TComponent);
begin
  inherited Create(aOwner);
  KeyFieldCount := 3;
end;

procedure TMasterCtnHecDic_visible.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDic_visible.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDic_visible.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'IdDictionnaire;lcid;idculture';
       CtnList.CtnDetail.LinkFieldbyName := false; //True;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecDic_visible.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

procedure TMasterCtnHecDic_visible.SetIdDictionnaire(value: Integer);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;


procedure TMasterCtnHecDic_visible.SetLCID(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCID := Value;
end;

{ TCustCtnHecDic_visible }
constructor TCustCtnHecDic_visible.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 4;
end;

function TCtnHecDic_visible.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     begin
       if Assigned (InternalDictionnaires) then
          Result := InternalDictionnaires.Databasename
        else
          Result := stAliasHector_base;
     end;
end;

function TCtnHecDic_visible.GetTableName: string;
begin
  Result := 'HECDIC_VISIBLE';
end;

function TCustCtnHecDic_visible.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecDic_visible;
end;


procedure TCustCtnHecDic_visible.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

procedure TCustCtnHecDic_visible.SetIdDictionnaire(value: Integer);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;

procedure TCustCtnHecDic_visible.setLCID(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

class procedure TCustCtnHecDic_visible.SetupFieldsProperties;
begin
  inherited;

end;

{ TMasterCtnHecDicsyn }
constructor TMasterCtnHecDicsyn.Create(AOwner: TComponent);
begin
  inherited Create(aOwner);
  KeyFieldCount := 4;
end;

procedure TMasterCtnHecDicsyn.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDicsyn.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDicsyn.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'IdDictionnaire:IdDictionnaire;lcid:lcid;idculture:idculture;IdElement:IdElement;';
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecDicsyn.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

procedure TMasterCtnHecDicsyn.SetIdDictionnaire(value: Integer);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;

procedure TMasterCtnHecDicsyn.SetIdElement(value: Integer);
begin
  if FIdElement <> Value then Modified := true;
  FIdElement := value;
end;


procedure TMasterCtnHecDicsyn.setLCID(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

{ TCustCtnHecDicsyn }
constructor TCustCtnHecDicsyn.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
  NameIdrecord := stIdRecord;
  KeyFieldCount := 5;
end;

function TCustCtnHecDicsyn.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     begin
       if Assigned (InternalDictionnaires) then
          Result := InternalDictionnaires.Databasename
        else
          Result := stAliasHector_base;
     end;
end;

function TCustCtnHecDicsyn.GetTableName: string;
begin
  Result := 'HECDICSYN';
end;

procedure TCustCtnHecDicsyn.setIdCulture_f(const Value: longint);
begin
  if FIdCulture_f <> Value then Modified := true;
  FIdCulture_f := Value;
end;

procedure TCustCtnHecDicsyn.setIdCulture_p(const Value: longint);
begin
  if FIdCulture_p <> Value then Modified := true;
  FIdCulture_p := Value;
end;

function TCustCtnHecDicsyn.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecDicsyn;
end;

procedure TCustCtnHecDicsyn.SetIdDictionnaire_p(value: Integer);
begin
  if FIdDictionnaire_p <> Value then Modified := true;
  FIdDictionnaire_p := value;
end;

procedure TCustCtnHecDicsyn.SetIdDictionnaire_f(value: Integer);
begin
  if FIdDictionnaire_f <> Value then Modified := true;
  FIdDictionnaire_f := value;
end;

procedure TCustCtnHecDicsyn.SetIdElement_p(value: Integer);
begin
  if FIdElement_p <> Value then Modified := true;
  FIdElement_p := value;
end;

procedure TCustCtnHecDicsyn.SetLCId_f(value: Integer);
begin
  if FLCId_f <> Value then Modified := true;
  flcid_f := value
end;

procedure TCustCtnHecDicsyn.SetLCId_p(value: Integer);
begin
  if FLCId_p <> Value then Modified := true;
  flcid_p := value
end;

procedure TCustCtnHecDicsyn.SetIdElement_f(value: Integer);
begin
  if FIdElement_f <> Value then Modified := true;
  FIdElement_f := value;
end;

class procedure TCustCtnHecDicsyn.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdDictionnaire_f') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro dictionnaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Idelement_f') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro idelement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDictioCategorieElement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lcid_f') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Langue';
     EditMask := '';
     Visible := false;
     Dictionary := diDicLangue;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

{ TMasterCtnHecDicAgroEdi }
constructor TMasterCtnHecDicagroedi.Create(AOwner: TComponent);
begin
  inherited Create(aOwner);
  KeyFieldCount := 4;
end;

procedure TMasterCtnHecDicagroedi.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDicagroedi.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDicagroedi.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'IdDictionnaire:IdDictionnaire;lcid:lcid;idculture:idculture;IdElement:IdElement;';
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecDicAgroEdi.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

procedure TMasterCtnHecDicagroEdi.SetIdDictionnaire(value: Integer);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;

procedure TMasterCtnHecDicAgroEdi.SetIdElement(value: Integer);
begin
  if FIdElement <> Value then Modified := true;
  FIdElement := value;
end;


procedure TMasterCtnHecDicAgroEdi.setLCID(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

{ TCustCtnHecDicsyn }
constructor TCustCtnHecDicAgroEdi.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
  NameIdrecord := stIdRecord;
  KeyFieldCount := 4;
end;

function TCustCtnHecDicAgroEdi.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     begin
       if Assigned (InternalDictionnaires) then
          Result := InternalDictionnaires.Databasename
        else
          Result := stAliasHector_base;
     end;
end;

function TCustCtnHecDicAgroEdi.GetTableName: string;
begin
  Result := 'HECDICAGROEDI';
end;

function TCustCtnHecDicAgroEdi.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecDicAgroEdi;
end;

procedure TCustCtnHecDicAgroEdi.SetIdDictionnaire(value: Integer);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;

procedure TCustCtnHecDicAgroEdi.SetIdUnite(value: Integer);
begin
  if FIdUnite <> Value then Modified := true;
  FIdUnite := value;
end;

procedure TCustCtnHecDicAgroEdi.setLCID(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

procedure TCustCtnHecDicAgroEdi.SetIdElement(value: Integer);
begin
  if FIdElement <> Value then Modified := true;
  FIdElement := value;
end;

procedure TCustCtnHecDicAgroEdi.SetAgroEdi(value: String);
begin
  if FAgroEdi <> Value then Modified := true;
  FAgroEdi := value;
end;

procedure TCustCtnHecDicAgroEdi.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

class procedure TCustCtnHecDicAgroEdi.SetupFieldsProperties;
begin
   with FieldInfoByName ('agroedi') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code Agro Edi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 20;
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;



constructor TCustCtnHecDic50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  SQLOrderByStatement := 'LIBELLE ASC';
//  SQLNameOrderBy := 'IDORDRE ASC';
  KeyFieldCount := 4;
  self.OnBeforeLoadList := DoBeforeLoadDictio;
end;

procedure TCustCtnHecDic50.DoBeforeLoadDictio (Sender: TObject; List: TCtnObjectList);
var
  s : String;

begin
  //change le sql du detail et recharge si nécessaire
//  self.CtnList.CtnDetail.QueryPrepare (CtnList.CtnDetail.CtnMasterSource);
  if CtnMasterSource is TCustCtnHecDid50 then
     begin
       s := TCustCtnHecDid50 (CtnMasterSource).filtreSQL.AsString;
//       if (s <> '') or (TCustCtnHecDid50 (CtnMasterSource).IdObjSource<>0) then
          QueryUnPrepare;
     end;
end;

class procedure TCustCtnhecdic50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdDictionnaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Numéro dictionnaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Lcid') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Langue';
     EditMask := '';
     Visible := false;
     Dictionary := diDicLangue;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdOrdre) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ordre d''affichage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdElement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant de l''item';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Libelle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Libellé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=cLongueurLibelle;
   end;
   with FieldInfoByName ('LibelleReduit') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Libellé réduit';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=20;
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Visible') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Visible';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('IdSousDictionnaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Lien vers un sous dictionnaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;  //diDicDictionnaireApplication;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdSociete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Société';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Usage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('AGROEDI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 12;
     DisplayLabel := 'Code AEE';
     EditMask := ''; //'LLL000LL0LLL;' 2 caractères
     Visible := true;//Mettre a true lors mise en service
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=20
   end;
end;

procedure TCustCtnHecDic50.SetUsage(const Value: longint);
begin
  if FUsage <> Value then Modified := true;
  FUsage := Value;
end;

procedure TCustCtnHecDic50.SetVisible(const Value: Boolean);
begin
  if FVisible <> Value then Modified := true;
  FVisible := Value;
end;

procedure TCustCtnHecDic50.SetAgroEdi(const Value: String);
begin
  FAgroEdi := Value;
end;

procedure TCustCtnHecDic50.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

procedure TCustCtnHECDIC50.SetIdDictionnaire (value : longint);
begin
  if FIdDictionnaire <> Value then Modified := true;
  FIdDictionnaire := value;
end;

procedure TCustCtnHecDic50.SetIdSociete(const Value: longint);
begin
  if FIdSociete <> Value then Modified := true;
  FIdSociete := Value;
end;

procedure TCustCtnHecDic50.SetIdSousDictionnaire(value: Integer);
begin
  if FIdSousDictionnaire <> Value then Modified := true;
  FIdSousDictionnaire := Value;
end;

procedure TCustCtnHecDic50.SetIdUnite(const Value: longint);
begin
  if FIdUnite <> Value then Modified := true;
  FIdUnite := Value;
end;

procedure TCustCtnHecDic50.setLCId(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

procedure TCustCtnHECDIC50.SetLibelle (value : string);
begin
  if FLibelle <> LeftStr(value,cLongueurLibelle) then Modified := true;
  fLibelle := LeftStr(value,cLongueurLibelle);
end;

procedure TCustCtnHECDIC50.SetLibelleReduit (value : string);
begin
  if FLibelleReduit <> LeftStr(value,20) then Modified := true;
  fLibelleReduit := LeftStr(value,20);
end;

function TCustCtnHecDic50.QueryForLocate : boolean;
begin
  Result := true;
end;

function TCustCtnHecDic50.CreateSQLSelect : string;
var
  s: string;
  v : boolean;

begin
{$ifndef Android}
  Result := 'select distinct '+self.TableName+'.* '+' from '+self.TableName+' ';
  SQLOrderByStatement := 'LIBELLE ASC';
  if CtnMasterSource is TCustCtnHecDid50 then
     begin
       if TCustCtnHecDid50 (CtnMasterSource).IdObjSource=0 then
          begin
            s := TCustCtnHecDid50 (CtnMasterSource).filtreSQL.AsString;
            if s <> '' then
               begin
                 if pos('SUBITEM',s) = 0 then
                    Result := 'select '+FieldsClause(s)+' from '+ mainFrom(s);
               end;

            if not TCustCtnHecDid50 (CtnMasterSource).OrdreAlpha then
               SQLOrderByStatement := 'IDORDRE ASC'
             else
               SQLOrderByStatement := 'LIBELLE ASC';
          end
        else
          begin
            v := TCustCtnHecDid50 (CtnMasterSource).SaufDetail;
            if v then
               s := 'select v.iddictionnaire,v.lcid,v.idculture,v.idordre,v.idelement, dic.libelle,dic.libellereduit, ' +
                 ' dic.idunite,dic.idsousdictionnaire,dic.idsociete,dic.idphoto,dic.visible,dic.usage ' +
                 ' from hecdic_visible v '+
                 ' left join hecdid50 did on ((did.idobj=v.iddictionnaire) and (did.lcid=v.lcid) and (did.idculture=v.idculture)) '+
                 ' left join hecdic50 dic on ((dic.iddictionnaire=did.idobjsource) and (v.idelement<>dic.idelement) and (v.lcid=dic.lcid) and (dic.idculture=v.idculture)) '
               else
            s := 'select v.iddictionnaire,v.lcid,v.idculture,v.idelement, dic.libelle,dic.libellereduit, ' +
                 ' dic.idunite,dic.idsousdictionnaire,dic.idsociete,dic.idphoto,dic.visible,dic.usage,dic.idordre ' +
                 ' from hecdic_visible v '+
                 ' left join hecdid50 did on (did.idobj=v.iddictionnaire) and (did.lcid=v.lcid) and (did.idculture=v.idculture) '+
                 ' left join hecdic50 dic on (dic.iddictionnaire=did.idobjsource) and (v.idelement=dic.idelement) and (v.lcid=dic.lcid) and (dic.idculture=v.idculture) ';
            Result := s;
            if not TCustCtnHecDid50 (CtnMasterSource).OrdreAlpha then
               SQLOrderByStatement := 'dic.IDORDRE asc'
             else
               SQLOrderByStatement := 'dic.LIBELLE ASC';
          end;
     end;
{$else}
  Result := inherited;
{$endif}
end;

function TCustCtnHecDic50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : string;
var
  s : string;

begin
  Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
{$ifndef Android}
  if ACtnMasterSource is TCustCtnHecDid50 then
     begin
       if TCustCtnHecDid50 (CtnMasterSource).IdObjSource=0 then
          begin
            s := TCustCtnHecDid50 (ACtnMasterSource).filtreSQL.AsString;
            if pos('SUBITEM',s) <> 0 then
               begin
                 s := copy (s,pos('-',s)+1,length(s));
                 Result := ' where '+
                 'iddictionnaire in(select d.idsousdictionnaire,d.lcid,d.idculture from hecdic50 d where d.IdDictionnaire='+s+
                 ' and d.visible=''T'' and d.lcid=:lcid and d.idculture=:idculture) '+
                 ' and visible=''T'' ';
               end
             else
            if s <> '' then
               Result := ' where '+MainWhereClause(s);

(* variétés commercialisées
//select distinct hecdic50.* from hecdic50
join hectob50 tob on (tob.idelement=hecdic50.idelement)
join hecven50 ven on (tob.identobj = ven.identobj)
where Iddictionnaire=306 and ven.idlisteitb<>0
*)
          end
        else
          begin
            Result := ' where v.iddictionnaire=:idobj and v.lcid=:lcid and v.idculture=:idculture ';
          end;
     end;
{$endif}
end;

procedure TCustCtnHecDic50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
  if ACtnMasterSource is TCustCtnHecDID50 then
{$ifndef UseSoapOnly}
{$ifdef UseFIBFib}
     begin
       with TCtnFIBDataset(Dataset).Params do
       begin
(*
         AddName('IdentObj',0);
         AddName('IdentObjParc',1);
         AddName('IdentObjEx',2);
*)
       end;
     end
{$endif}
{$endif}
   else
     inherited CreateSQLParams (ACtnMasterSource);
end;


constructor TCtnHecDic50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  KeyFieldCount := 4;
end;

procedure TCtnHecDic50.InternalCreateModel;
begin
  if Model <> nil then exit;
  inherited;
  Model.FreeDataset;
  if Assigned(CtnSession) then
     begin
       if Assigned (InternalDictionnaires) then
          Model.Dataset := InternalDictionnaires.DicTable
        else
          inherited InternalCreateModel;
     end
   else
     begin
       if Assigned (InternalDictionnaires) then
          Model.Dataset := InternalDictionnaires.DicTable
        else
          inherited InternalCreateModel;
     end;
end;

function TCtnHecDic50.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     begin
       if Assigned (InternalDictionnaires) then
          Result := InternalDictionnaires.Databasename
        else
          Result := stAliasHector_base;
     end;
end;

function TCtnHecDic50.GetTableName : string;
begin
  Result := 'HECDIC50';
end;

procedure TCtnHecDic50.FreeDataset;
begin
//  Model.Freedataset := nil;
  CreateDataset := false;
end;

function TCtnhecdic50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecdic50;
end;

constructor TDistantCtnHecDic50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  KeyFieldCount := 4;
end;

procedure TDistantCtnHecDic50.InternalCreateModel;
begin
{$ifndef UseSoapOnly}
  inherited;
{$endif}
end;

function TDistantCtnHecDic50.GetaliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     if InternalDictionnaires <> nil then
        Result := InternalDictionnaires.DistantDatabasename
      else
        Result := stAliasHector_base;
end;

function TDistantCtnHecDic50.GetTableName : string;
begin
  Result := 'HECDIC50';
end;

function TDistantCtnhecdic50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecdic50;
end;

procedure TLocalCtnHecDic50.InternalCreateModel;
begin
{$ifndef UseSoapOnly}
  inherited;
{$endif}
end;

function TLocalCtnHecDic50.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     if InternalDictionnaires <> nil then
        Result := InternalDictionnaires.Databasename
      else
        Result := stAliasHector_Local;
end;

constructor TCustCtnHecDid50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  KeyFieldCount := 3;
  self.OnBeforeLoadList := DoBeforeLoadDictio;
end;

procedure TCustCtnHecDid50.DoBeforeLoadDictio (Sender: TObject; List: TCtnObjectList);
begin
  //change le sql du detail et recharge si nécessaire
//  self.CtnList.CtnDetail.QueryPrepare (CtnList.CtnDetail.CtnMasterSource);
  if CtnList <> nil then
     if CtnList.CtnDetail <> nil then
        self.CtnList.ctndetail.QueryUnPrepare;
end;

class procedure TCustCtnhecdid50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdObj) do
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
   with FieldInfoByName ('lcid') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Langue';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLangue;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idculture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjSource') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant dictionnaire source';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide; //diDicDictionnaireApplication;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('saufdetail') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Exclu (oui) ou inclu (non) les items';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('country') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Adapté à la localisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDID50.SetIdObj (value : longint);
begin
  if FIdObj <> Value then Modified := true;
  FIdobj := value;
end;

procedure TCustCtnHecDid50.SetIdObjSource(value: Integer);
begin
  if FIdObjSource <> Value then Modified := true;
  FIdobjSource := value;
end;

procedure TCustCtnHecDid50.SetLCId(const Value: longint);
begin
  if FLCId <> Value then Modified := true;
  FLCId := Value;
end;

procedure TCustCtnHecDid50.SetSaufDetail(const Value: boolean);
begin
  if FSaufDetail <> Value then Modified := true;
  FSaufDetail := Value;
end;

procedure TCustCtnhecdid50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHecDid50.ControlTransferListe (var Strings : TStringList; var Taille : word);
var
  ST : string;

  procedure AjouteForEach; far;
  var
    i : integer;
  begin
    try
      for i := 0 to CtnList.Count -1 do
      with CtnList.ObjectItems [i] as TCustCtnHecDic50 do
        if FVisible and FSelected then
           begin
             ST := FLibelle;
             inc (Taille,Length (FLibelle)+1);
             with Strings do
              Add (ST);
           end;
    except
    end;
  end;

begin
  Taille := 0;
  if Strings <> nil then
     Strings.Clear
   else
     Strings := TStringList.Create;
  AjouteForEach;
  inc (Taille);
end;

function TCustCtnHecDid50.GetDictio (Index : integer) : TCustCtnHecDic50;
begin
  Result := CtnList.ObjectItems [index-1] as TCustCtnHecDic50;
end;

function TCustCtnHecDid50.LCIDStr: string;
begin
  Result := GetCultureCodeFromLangId (lcid);
end;

procedure TCustCtnHecDid50.Selectionne (const Selection : String; onlyLeft : boolean);

  procedure SelectForEach (AList : TCtnList);
  var
    i : integer;
  begin
    for i := 0 to AList.Count -1 do
    with AList.Objects [i] as TCustCtnHecDic50 do
      if (Selection = '') or
         (onlyLeft and (_Uppercase(Selection) = _Uppercase(LeftStr(FLibelle,Length (Selection))))) or
         ((not onlyLeft) and (Length(Selection)>=3) and (Pos(_UpperCase(Selection),_UpperCase(flibelle))<> 0)) then
         FSelected := true
       else
         FSelected := false;
  end;

begin
  SelectForEach (CtnList.List);
end;

procedure TCustCtnHecDid50.setDateExport(const Value: TDateTime);
begin
  if FDateExport <> Value then Modified := true;
  FDateExport := Value;
end;

procedure TCustCtnHecDid50.setDatemodification(const Value: TDateTime);
begin
  if FDateModification <> Value then Modified := true;
  FDateModification := Value;
end;

procedure TCustCtnHecDid50.setIdCulture(const Value: longint);
begin
  if FIdCulture <> Value then Modified := true;
  FIdCulture := Value;
end;

constructor TCtnHecDid50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
end;

procedure TCtnHecdid50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDic50.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDic50.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'idobj;lcid;idculture;';
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCtnHecDid50.InternalLoadWithSoap (Reset : boolean; const ASoapHost : String; backGround:Boolean=false);
{$ifndef Android}
var
  response : String;
  j : integer;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  XMLListe : TDomNodeList;
  Obj : TCustCtnHecDic50;
  Node : TdomNode;
  saveCursor : TCursor;
{$endif}

begin
{$ifndef Android}
  Response := InternalLoadDictionary (self.IdObj,AliasDatabase,Reset,ASoapHost);
  if Response = '' then exit;

{$ifdef fmx}
  if not backGround then
     begin
       saveCursor := Application.MainForm.Cursor;
       Application.MainForm.Cursor := crHourglass;
{$else}
  if not backGround then
     begin
       saveCursor := Screen.Cursor;
       Screen.Cursor := crHourglass;
     end;
{$endif}


  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(Response,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(Response,'','',nil ) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(Response,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

    XMLliste := GetListeFromTagName(XMLdocument, 'item');
    for J := 0 to XMLListe.length-1 do
    begin
      obj := self.LCreateAndAddCtnObject as TcustCtnHecDic50;
      Node := XMLliste.item(J);
      Obj.IdDictionnaire := Idobj;
      Obj.Libelle := MimeDecodeString(NodeToAttributeValue(Node,'lb'));
      Obj.IdElement := Str2Int(NodeToAttributeValue(Node,'id'));
      Obj.IdSousDictionnaire := Str2Int(NodeToAttributeValue(Node,'ids'));
      Obj.IdUnite := Str2Int(NodeToAttributeValue(Node,'uni'));
      Obj.Visible := strToBoolean(NodeToAttributeValue(Node,'vis'));
      Obj.IdOrdre := Str2Int(NodeToAttributeValue(Node,'ord'));
      Obj.LibelleReduit := NodeToAttributeValue(Node,'lbr');
      Obj.lcid := Str2Int(NodeToAttributeValue(Node,'lcid'));
    end;

  finally
    XMLParser.Free;
    if not backGround then
{$ifdef fmx}
       Application.MainForm.Cursor := saveCursor;
{$else}
       Screen.Cursor := saveCursor;
{$endif}
  end;
{$endif}
end;

procedure TCtnHecDid50.Load;
begin
  inherited Load;
end;

function TCtnHecDid50.GetTableName : string;
begin
  Result := 'HECDID50';
end;

function TCtnHecDid50.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     if InternalDictionnaires <> nil then
        Result := InternalDictionnaires.Databasename
      else
        Result := stAliasHector_Local;
end;

procedure TCtnHecDid50.FreeDataset;
var
  DIC     : TCustomCtnObject;

begin
  Model := nil;
  if CtnList <> nil then
     DIC := CtnList.CtnDetail
   else
     Dic := nil;
  if DIC is TCtnHecDic50 then
     TCtnHecDic50(DIC).FreeDataset;
end;

function TCtnhecdid50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecdid50;
end;

constructor TRessource.Create (AOwner : TComponent; IDDico,LCID, aIdCulture : integer; const AliasDatabaseName,IpSession : string);
begin
  inherited Create;
  FTypeDico := IDDico;
  fLCID := lcid;
  fIdCulture := aIdCulture;
  FCount := 1;
  FListeItem := TStringList.Create;
  FDictionnaire := TCtnHecDid50.Create (AOwner);
  if AOwner is TCtnSession then
     FDictionnaire.CtnSession := AOwner as TCtnSession;
  if FDictionnaire.CtnSession = nil then
     FIpSession := AliasDatabaseName
   else
     FIpSession := IpSession;
  FDictionnaire.AliasDatabase := AliasDatabaseName;
  FDictionnaire.UseSoapAccess := InternalDictionnaires.useSoap;
  FDictionnaire.CreateDataset := true;
  FDictionnaire.CreateCtnLink := true;
  FSelection := '';
  FTaille := 0;
  FDicTabbed := '';
end;

destructor TRessource.Destroy;
begin
  FListeItem.Free;
  FDictionnaire.Free;
  FSelection := '';

  FreeDicTabbed;
  inherited Destroy;
end;

procedure TRessource.FreeDicTabbed;
begin
  FDicTabbed := '';
end;

function TRessource.ChargeDictionnaire (reset : boolean; backGround:Boolean=false) : boolean;
  {-Charge la liste des élément d'un dictionnaire}
var
  S : string;

begin
try
  if FTypeDico <> IDDic [diDicVide] then
     begin
       if Assigned (CBSplash) then
          CBSplash (Format(sChargementDictionnaire,[IntToStr (FTypeDico)]));
       FDictionnaire.IdObj := FTypeDico;
       fDictionnaire.LcId := flcid;
       fDictionnaire.IdCulture := fIdCulture;
       FDictionnaire.CtnList.CtnDetail.Modified := true;
       FDictionnaire.CtnList.CtnDetail.AliasDatabase := FDictionnaire.AliasDatabase;
       FDictionnaire.CtnList.CtnDetail.CreateDataset := true;

       if FDictionnaire.UseSoapAccess then
          begin
            if InternalDictionnaires <> nil then
               S := InternalDictionnaires.SoapHost;
            FDictionnaire.InternalLoadWithSoap (Reset,S,backGround);
          end
        else
            FDictionnaire.Load;

       if not FDictionnaire.LoadResult then
          begin
            Result := false;
            exit;
          end;

       if ClassementOrdreDictio (FTypeDico) then
          FDictionnaire.CtnList.SortBy (stidordre+':asc');

       FDictionnaire.Selectionne ('',true);
       if Assigned (CBSplash) then
          CBSplash (Format (sDictionnaireChargementOk,[IntToStr (FTypeDico)]));
     end;
  FDictionnaire.ControlTransferListe (FListeItem,FTaille);
  FDictionnaire.CtnList.CtnDetail.CreateDataset := false;
  FDictionnaire.FreeDataset;
  fDerniereModification := now;
except
end;
  Result := true;
end;

function TRessource.DicTabbed : String;
var
  i : integer;

begin
  FDicTabbed := '';
  for i := 0 to FListeItem.Count -1 do
    FDicTabbed := FDicTabbed + FListeItem.Strings [i]+#9;

  Result := FDictabbed;
end;

procedure TRessource.DecCompteur;
begin
  if FCount > 0 then
     dec (FCount);
end;

procedure TRessource.IncCompteur;
begin
  if FCount < 255 then
     inc (FCount);
end;

function TRessource.Compteur : integer;
begin
  Result := FCount;
end;

function TRessource.NombreElement : integer;
begin
  if FListeItem <> nil then
     Result := FListeItem.Count
   else
     Result := 0;
end;

function TRessource.GetObjetDictio (index : integer):TCustCtnHecDic50;
var
  i : integer;

begin
  Result := nil;
  if FDictionnaire <> nil then
     Result := FDictionnaire [Index];
(*
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
     begin
       Result := FDictionnaire [I];
       if index = Result.IdDictionnaire then
          begin
             Break;
           end;
     end;
  Result := nil;
*)
end;

function TRessource.GetObjetDictionnaire :TCustCtnHecDid50;
begin
  Result := FDictionnaire;
end;

function TRessource.LibelleToIndexDictio (const nom : string) : integer;
var
  I : integer;

begin
  Result := 0;
  fLibelleExiste := false;
  if FDictionnaire <> nil then  //FDictionnaire : TCtnHecDid50;
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do  //Flibelle=Libelle de DIC
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelle)) then
         begin
           Result := i;
           fLibelleExiste := True;
           Break;
         end;
end;

function TRessource.MatchLibelleToIndexDictio (const nom : string) : integer;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if pos(_Uppercase(Trim (Nom)),_Uppercase(Trim (FLibelle))) <> 0 then
//      if MatchPattern(Uppercase('*'+Trim (FLibelle)+'*'),Uppercase(Trim (Nom))) then
//      if Uppercase(Trim (Nom)) = Uppercase(Trim (FLibelle)) then
         begin
           Result := i;
           Break;
         end;
end;

function TRessource.LibelleReduitToIndexDictio (const nom : String) : integer;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelleReduit)) then
         begin
           Result := i;
           Break;
         end;
end;

function TRessource.IndexElement (const Nom : String) : integer;
var
  ILIG : word;

begin
  Result := 0;
(*
  if Nom [Length (nom)] = #9 then
     Nom := copy (nom,1,Length (Nom)-1);
*)

  for ILIG := 1 to FListeItem.Count do
  begin
    if _Uppercase(Trim (Nom)) = _Uppercase(Trim (IndexToChaine (ILIG))) then
       begin
         Result := ILIG;
         break;
       end;
  end;
end;

function TRessource.LibelleReduit (i : integer) : String;
begin
  Result := '';
  if FDictionnaire <> nil then
     with FDictionnaire do
     begin
       if (I <= 0) or (I > CountElement) then
          Result := ''
        else
          with Dictio [I] do
            Result := FLibelleReduit;
     end;
end;

function TRessource.LibelleEntierDic (i : integer) : String;
begin
  Result := '';
  if FDictionnaire <> nil then
     with FDictionnaire do
     begin
       if (I <= 0) or (I > CountElement) then
          Result := ''
        else
          with Dictio [I] do
            Result := FLibelle;
     end;
end;

function TRessource.IdSousDictionnaire (i : integer) : longint;
begin
  Result := 0;
  if FDictionnaire <> nil then
     with FDictionnaire do
     begin
       if (I <= 0) or (I > CountElement) then
          Result := 0
        else
          with Dictio [I] do
            Result := FIdSousDictionnaire;
     end;
end;


(*
function TRessource.LibelleToIDUnite (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelle) then
         begin
           Result := FIDUnite;
           exit;
         end;
end;

function TRessource.LibelleReduitToIDUnite (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelleReduit) then
         begin
           Result := FIDUnite;
           exit;
         end;
end;
*)

function TRessource.LibelleReduitToLibelle (const nom : String) : String;
var
  I : integer;

begin
  Result := '';

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelleReduit)) then
         begin
           Result := FLibelle;
           exit;
         end;
end;



function TRessource.LibelleToLibelleReduit (const nom : String) : String;
var
  I : integer;

begin
  Result := '';

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelle)) then
         begin
           Result := FLibelleReduit;
           exit;
         end;
end;

function TRessource.IndexToChaine (I : integer) : String;
begin
  Result := '';

  if (I <= 0) or (I > FListeItem.Count) then
     Result := ''
   else
     if FListeItem <> nil then
        Result := Trim ((FListeItem.Strings [I-1]));
end;

function TRessource.ItemAsXML (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;

begin
  Result := '';
{$ifndef Android}
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
               s := MimeEncodeString (T.FLibelle)
             else
               s := T.FLibelle;

            Result := '<item id="'+IntToStr(T.FidElement)+
                 '" lb="'+s+
                 '" ids="'+IntToStr(T.FidSousDictionnaire)+
                 '" lbR="'+T.FLibelleReduit+
                 '" Uni="'+IntToStr(T.FIdUnite)+
                 '" vis="'+strBoolean[T.FVisible]+
                 '" ord="'+IntToStr(T.FIdOrdre)+
                 '" lcid="'+IntToStr(T.LCID)+
                 '" />';
          end;
     end;
{$endif}
end;

function TRessource.ItemAsCSV (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;

begin
  Result := '';
{$ifndef Android}
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
               s := MimeEncodeString (T.FLibelle)
             else
               s := T.FLibelle;

            Result := '"'+s+'","'+IntToStr(T.FidElement)+'"'+#13#10;
          end;
     end;
{$endif}
end;

function TRessource.ItemAsCSV2 (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;

begin
  Result := '';
{$ifndef Android}
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
               s := MimeEncodeString (T.FLibelle)
             else
               s := T.FLibelle;

            Result := IntToStr(FDictionnaire.IdObj)+
                      ';'+IntToStr(FDictionnaire.IdObj*1000+i)+
                      ';'+IntToStr(T.FidElement)+
                      ';'+s+
                      ';'+IntToStr(T.FidSousDictionnaire)+
                      ';'+T.FLibelleReduit+
                      ';'+IntToStr(T.FIdUnite)+
                      ';'+strBoolean[T.FVisible]+
                      ';'+IntTostr(T.FLCID)+
                      #13#10;
          end;
     end;
{$endif}
end;

function TRessource.ItemAsJSON (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;

begin
  Result := '';
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
{$ifndef Android}
               s := MimeEncodeString (T.FLibelle)
{$else}
               s := UTF8Encode(T.FLibelle)
{$endif}
             else
               s := UTF8Encode(T.FLibelle);

	          Result := '{name:"'+s+'",'
                      +' libreduit:"'+ UTF8Encode(T.FLibelleReduit)+'",'
                      +' id:"'+IntToStr(T.FidElement)+'",'
//                      +' idsousdictionnaire:"'+IntToStr(T.FidSousDictionnaire)+'",'
                      +' Unite:"'+ UTF8Encode(IntToStr(T.FIdUnite))+'",'
//                      +' visible:"'+strBoolean[T.FVisible]+'",'
                      +' iddictio:"'+IntToStr(fDictionnaire.idobj)+'",'
                      +' lcid:"'+IntToStr(fDictionnaire.lcid)+'",'
                      +' ordre:"'+IntToStr(T.FIdOrdre)+'"}';

          end;
     end;
end;

function TRessource.ItemAsJSON2 (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;

begin
  Result := '';
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
{$ifndef Android}
               s := MimeEncodeString (T.FLibelle)
{$else}
               s := UTF8Encode(T.FLibelle)
{$endif}
             else
               s := UTF8Encode(T.FLibelle);

	          Result := '{"name":"'+s+'",'
                      +'"libreduit":"'+ UTF8Encode(T.FLibelleReduit)+'",'
                      +'"id":'+IntToStr(T.FidElement)+','
//                      +' idsousdictionnaire:"'+IntToStr(T.FidSousDictionnaire)+'",'
                      +'"idunite":'+ UTF8Encode(IntToStr(T.FIdUnite))+','
//                      +' visible:"'+strBoolean[T.FVisible]+'",'
                      +'"iddictio":'+IntToStr(fDictionnaire.idobj)+','
                      +'"idsousdictio":'+IntToStr(t.FIdSousDictionnaire)+','
                      +'"lcid":'+IntToStr(t.Flcid)+','
                      +'"ordre":'+IntToStr(T.FIdOrdre)+'}';

          end;
     end;
end;

function TRessource.ItemAsJSON3 (I : word) : String;
var
  T : TCustCtnHecDic50;
  s : String;
  s2 : string;
  x : ISuperObject;

begin
  Result := '';
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
            if fEncodeItems then
{$ifndef Android}
               s := MimeEncodeString (T.FLibelle)
{$else}
               s := UTF8Encode(T.FLibelle)
{$endif}
             else
               s := UTF8Encode(T.FLibelle);
            if (t.FIdSousDictionnaire <> 0) and (t.FIdSousDictionnaire <> 302) and (t.FIdSousDictionnaire <> 11055) then
               s2 := Dictionnaires.DictionnaireAsJSON3 (t.FIdSousDictionnaire,t.fLCID,t.fIdCulture,false,'',false)
             else
               s2 := '';

            x := so (['item',so ([
            'lib',s
            ,'libreduit',T.FLibelleReduit
            ,'id',T.FidElement
            ,'idunite', T.FIdUnite
            ,'visible',T.FVisible
            ,'iddictio',fDictionnaire.idobj
            ,'idsousdictio',so(s2)
            ,'ordre',T.FIdOrdre
            ])]);

(*
	          Result := '{"name":"'+s+'",'
                      +'"libreduit":"'+ UTF8Encode(T.FLibelleReduit)+'",'
                      +'"id":'+IntToStr(T.FidElement)+','
//                      +' idsousdictionnaire:"'+IntToStr(T.FidSousDictionnaire)+'",'
                      +'"idunite":'+ UTF8Encode(IntToStr(T.FIdUnite))+','
                      +'"visible":'+strBoolean[T.FVisible]+','
                      +'"iddictio":'+IntToStr(fDictionnaire.idobj)+','
                      +'"idsousdictio":'+s2 +','
//                      +'"idsousdictio":'+IntToStr(t.FIdSousDictionnaire)+','
//                      +'"lcid":'+IntToStr(t.Flcid)+','
                      +'"ordre":'+IntToStr(T.FIdOrdre)+'}';
*)
            result := x.asJson;
          end;
     end;
end;
(*
{identifier:"idelement",
items: [
	{libelle:"Alabama", libellereduit:"Alabama",idelement:"AL"},
	{name:"Alaska", label:"Alaska",abbreviation:"AK"},
  {name:"Wyoming", label:"Wyoming",abbreviation:"WY"}
]}
*)

function TRessource.ItemAsXML2 (I : word) : String;
var
  T : TCustCtnHecDic50;
//  s : AnsiString;

begin
  Result := '';
{$ifndef Android}
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
(*
            if fEncodeItems then
               s := MimeEncodeString (T.FLibelle)
             else
               s := T.FLibelle;
*)

            Result := '<item id="'+IntToStr(T.FidElement)+
//                 '" lb="'+s+
                 '" ids="'+IntToStr(T.FidSousDictionnaire)+
                 '" lbR="'+T.FLibelleReduit+
                 '" Uni="'+IntToStr(T.FIdUnite)+
                 '" vis="'+strBoolean[T.FVisible]+
                 '" ord="'+IntToStr(T.FIdOrdre)+
                 '" lcid="'+IntToStr(T.Flcid)+
                 '" >'+
                 CdataContentStr(T.FLibelle)+
                 EndTag(stitem);
          end;
     end;
{$endif}
end;

//CO: retourne un elment en xml pour la liste des variables Vigicultures
function TRessource.ItemAsXMLForVigicultures (I : word) : String;
var
  T : TCustCtnHecDic50;
  vigi_type_unite : String;
  strSeuil:String;

begin
  Result := '';
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := ''
   else
     begin
       T := FDictionnaire [I];
       if T <> nil then
          begin
          	//on determine le type d'unité
          	if T.IdUnite = 2700015 then
              vigi_type_unite := 'pourcentage'
            else
              vigi_type_unite := 'numerique';

            //TODO: fixer les seuils de maniere + souple
          	case T.IdElement of
            28001129:
            	strSeuil :='" green="0;14" orange="15;29" red="30;100"';  //oidium
            28000002:
            	strSeuil :='" green="0;5" orange="6;20" red="21;100"';  //cercospora
            28004123:
            	strSeuil :='" green="0;5" orange="6;20" red="21;100"';  //rouille
            28001130:
            	strSeuil :='" green="0;5" orange="6;20" red="21;100"';  //ramularia
            4901241:
              strSeuil :='" green="1;200" orange="999" red="999"';  //teigne
            else
            	strSeuil :='" green="0;100" orange="999" red="999"';
            end;


            Result :=
            '<libelle nom="'+T.Libelle +
            '" libelle_court="'+T.FLibelleReduit+
            '" id="'+IntToStr(T.FidElement)+
            '" type_classe="'+vigi_type_unite +
						strSeuil +
            ' tri_classe="'+
            '" />';
             //CdataContentStr(T.FLibelle)+
             //EndTag(stitem);
          end;
     end;
end;

function TRessource.AsXML : String;
var
  ILIG : integer;

begin
  Result := '';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    Result := Result +ItemAsXML (LibelleToIndexDictio(flisteItem[ilig]));
  end;
  Result := TagStr(stitems,Result);
end;

function TRessource.AsCSV : String;
var
  ILIG : integer;

begin
  Result := '';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    Result := Result +ItemAsCSV (LibelleToIndexDictio(flisteItem[ilig]));
  end;
end;

function TRessource.AsCSV2 : String;
var
  ILIG : integer;

begin
  Result := '';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    Result := Result +ItemAsCSV2 (LibelleToIndexDictio(flisteItem[ilig]));
  end;
end;

function TRessource.AsJSON : String;
var
  ILIG : integer;
(*
{identifier:"idelement",
items: [
	{libelle:"Alabama", libellereduit:"Alabama",idelement:"AL"},
	{name:"Alaska", label:"Alaska",abbreviation:"AK"},
  {name:"Wyoming", label:"Wyoming",abbreviation:"WY"}
]}
*)

begin
  Result := '{identifier:"id",items: [';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    if ilig = 0 then
       Result := Result +ItemAsJSON (LibelleToIndexDictio(flisteItem[ilig]))
     else
       Result := Result +','+ #13#10+ItemAsJSON (LibelleToIndexDictio(flisteItem[ilig]))
  end;
  Result := Result + ']}';
end;

function TRessource.AsJSON2 : String;
var
  ILIG : integer;

begin
  Result := '[';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    if ilig = 0 then
       Result := Result +ItemAsJSON2 (LibelleToIndexDictio(flisteItem[ilig]))
     else
       Result := Result +','+ItemAsJSON2 (LibelleToIndexDictio(flisteItem[ilig]))
  end;
  Result := Result +']';
end;

function TRessource.AsJSON3 : String;
var
  ILIG : integer;
  x : ISuperObject;

begin
  Result := '';
  x := so(['dictio',FDictionnaire.IdObj,'idculture',FDictionnaire.IdCulture,'lcid',FDictionnaire.LcId]);
  for ILIG := 0 to FListeItem.Count-1 do
  begin
    x.a['items'].o [ilig] := so(ItemAsJSON3 (LibelleToIndexDictio(flisteItem[ilig])));
(*
   if ilig = 0 then
       Result := Result +ItemAsJSON3 (LibelleToIndexDictio(flisteItem[ilig]))
     else
       Result := Result +','+ItemAsJSON3 (LibelleToIndexDictio(flisteItem[ilig]))
*)
  end;
  Result := x.AsJson;
end;

function TRessource.AsXML2 : String;
var
  ILIG : integer;

begin
  Result := '';

  for ILIG := 0 to FListeItem.Count-1 do
  begin
    Result := Result +ItemAsXML2 (LibelleToIndexDictio(flisteItem[ilig]));
  end;
  Result := TagStr(stitems,Result);
end;

//CO: retourne un elment en xml pour la liste des variables Vigicultures

function TRessource.AsXMLForVigicultures : String;
var
  ILIG : integer;
begin
  Result := '';
  for ILIG := 1 to FListeItem.Count-1 do
  begin
    Result := Result +ItemAsXMLForVigicultures (LibelleToIndexDictio(flisteItem[ilig]));
  end;
end;

function TRessource.IdElementDic (I : integer) : longint;
begin
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := 0
   else
     begin
       Result := FDictionnaire [I].FIdElement;
     end;
end;
function TRessource.OrdreDic (I : integer) : longint;
begin
  if (I <= 0) or (I > FDictionnaire.CountElement) then
     Result := 0
   else
     begin
       Result := FDictionnaire [I].FIdOrdre;
     end;
end;

function TRessource.IdElementListe (I : integer) : longint;
begin
  if (I <= 0) or (I > FListeItem.Count) then
     Result := 0
   else
     Result := IdElementDic (LibelleToIndexDictio (IndexToChaine  (I)));
end;


function TRessource.IdObjSource: integer;
begin
  Result := FDictionnaire.IdObjSource;
end;

function TRessource.IdToLibelle (aIDElement : longint) : String;
var
  ILIG : integer;

begin
  Result := '';
  if (aIDElement < NewID) and (aIDElement <> 0) then
(*
      if not IntegerIsIn(FTypeDico,[idDic[diDicListeAnnee], IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                        idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque,diDicLangue]]) then
*)
      if not IdElementFix (FTypeDico) then
         aIDElement := (FTypeDico*NewID) + aIDElement;


  for ILIG := 1 to FDictionnaire.CountElement do
  begin
    if aIDElement = IdElementDic (ILIG) then
       begin
         Result := LibelleEntierDic (ILIG);
         break;
       end;
  end;
end;

function TRessource.IdToReduit (aIDElement : longint) : String;
var
  ILIG : integer;

begin
  Result := '';
  if (aIDElement < NewID) and (aIDElement <> 0) then
(*
      if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque,diDicLangue]]) then
*)
     if not IdElementFix (FTypeDico) then
        aIDElement := (FTypeDico*NewID) + aIDElement;

  for ILIG := 1 to FDictionnaire.CountElement do
  begin
    if aIDElement = IdElementDic (ILIG) then
       begin
         Result := LibelleReduit (ILIG);
         break;
       end;
  end;
end;


function TRessource.IdToIdSousDictio (aIDElement : longint) : longint;
var
  ILIG : integer;

begin
  Result := 0;
  if (aIDElement < NewID) and (aIDElement <> 0) then
(*
      if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque,didicLangue]]) then
*)
     if not IdElementFix (FTypeDico) then
        aIDElement := (FTypeDico*NewID) + aIDElement;

  if FDictionnaire <> nil then
     for ILIG := 1 to FDictionnaire.CountElement do
     with FDictionnaire [ILIG] do
      if aIDElement = FIdElement then
         begin
           Result := IdSousDictionnaire;
           exit;
         end;
end;

(*
function TRessource.LibelleToIDSousDictio (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelle) then
         begin
           Result := IDSousDictionnaire;
           exit;
         end;
end;

function TRessource.LibelleReduitToIDSousDictio (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelleReduit) then
         begin
           Result := IDSousDictionnaire;
           exit;
         end;
end;
*)

function TRessource.IdToIdSociete (aIDElement : longint) : longint;
var
  ILIG : integer;

begin
  Result := 0;
  if (aIDElement < NewID) and (aIDElement <> 0) then
(*
     if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque]]) then
*)
     if not IdElementFix (FTypeDico) then
        aIDElement := (FTypeDico*NewID) + aIDElement;

  if FDictionnaire <> nil then
     for ILIG := 1 to FDictionnaire.CountElement do
     with FDictionnaire [ILIG] do
      if aIDElement = FIdElement then
         begin
           Result := IdSociete;
           exit;
         end;
end;

//Ajt #642 09.03.2012
function TRessource.IdToAgroEdi(id: Integer): String;
var
  ILIG : integer;

begin
  Result := '';
  if (ID < NewID) and (ID <> 0) then
(*
      if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque]]) then
*)
     if not IdElementFix (FTypeDico) then
        ID := (FTypeDico*NewID) + ID;

  if FDictionnaire <> nil then
     for ILIG := 1 to FDictionnaire.CountElement do
     with FDictionnaire [ILIG] do
      if ID = FIdElement then
         begin
           Result := agroEdi;
           exit;
         end;
end;

function TRessource.libelleToAgroEdi(Nom: String): String;
var
  I : integer;

begin
  Result := '';
  if (FDictionnaire <> nil) then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelle)) then
         begin
           Result := FAgroEdi;
           exit;
         end;
end;

//FIN Ajt #642 09.03.2012


(*
function TRessource.LibelleToIDSociete (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelle) then
         begin
           Result := IDSociete;
           exit;
         end;
end;

function TRessource.LibelleReduitToIDSociete (nom : AnsiString) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if Trim (Nom) = Trim (FLibelleReduit) then
         begin
           Result := IDSociete;
           exit;
         end;
end;
*)

function TRessource.LibelleReduitToIDXXX (AID : TypeID; const nom : String) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase(Trim (Nom)) = _Uppercase(Trim (FLibelleReduit)) then
         begin
           case AID of
             tidUnite : Result := IDUnite;
             tidSousDictio : Result := IDSousDictionnaire;
             tidElement : Result := IDElement;
             tidSociete : Result := IDSociete;
           end;
           exit;
         end;
end;

function TRessource.LibelleToIDXXX (AID : TypeID; const nom : String) : longint;
var
  I : integer;

begin
  Result := 0;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if _Uppercase (Trim (Nom)) = _Uppercase(Trim (FLibelle)) then
         begin
           case AID of
             tidUnite : Result := IDUnite;
             tidSousDictio : Result := IDSousDictionnaire;
             tidElement : Result := IDElement;
             tidSociete : Result := IDSociete;
           end;
           exit;
         end;
end;

function TRessource.IDToIDXXX (AID : TypeID; ID : longint) : longint;
var
  I : integer;

begin
  Result := 0;
  if (ID < NewID) and (ID <> 0) then
(*
      if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque]]) then
*)
     if not IdElementFix (FTypeDico) then
        ID := (FTypeDico*NewID) + ID;

  if FDictionnaire <> nil then
     for I := 1 to FDictionnaire.CountElement do
     with FDictionnaire [I] do
      if ID = FIdElement then
         begin
           case AID of
             tidUnite : Result := IDUnite;
             tidSousDictio : Result := IDSousDictionnaire;
             tidElement : Result := IDElement;
             tidSociete : Result := IDSociete;
           end;
           exit;
         end;
end;


function TRessource.IdToIndex (aIDElement : longint) : integer;
var
  ILIG : integer;

begin
  Result := 0;
  if (aIDElement < NewID) and (aIDElement <> 0) then
(*
      if not IntegerIsIn(FTypeDico, [IdDic[diDicAuteursPhoto],IdDic[diDicListeUtilisateursHector],
                idDic[diDicAuteursPhototheque],idDic[diDicAuteursWebtheque],idDic[diDicModerateursWebtheque]]) then
*)
     if not IdElementFix (FTypeDico) then
        aIDElement := (FTypeDico*NewID) + aIDElement;

  for ILIG := 1 to FListeItem.Count do
  begin
    if aIDElement = IDElementListe (ILIG) then
       begin
         Result := ILIG;
         break;
       end;
  end;
end;

constructor TInternalRessource.Create (AOwner : TComponent; const DefaultDatabaseName : String; UserRegistry : boolean);
var
  IBSession : TCtnSession;
{$ifndef android}
  Key : hkey;
{$endif}

begin
  inherited Create (True,dupAccept);
  FOwnerForm := AOwner;
  FDatabaseName := DefaultDatabaseName;
  DicoVide := TStringList.Create;
  FDicoGen := TStringList.Create;
  if AOwner is TCtnSession then
     IBSession := AOwner as TCtnSession
   else
     IBSession := nil;

{$ifndef android}
  if UserRegistry then
     Key := HKEY_CURRENT_USER
   else
     Key := HKEY_LOCAL_MACHINE;

  FUseSoap := (GetServerTypeFromAlias (GetDatabasename,Key)= stSoap);
  if UseSoap then
    Soaphost := GetServerPathFromAlias (GetDatabasename,Key);
{$endif}

{$ifndef UseSoapOnly}
  if not UseSoap then
     begin
       if IBSession <> nil then
          FDicTable := IBSession.CreateQuery (nil,FDicTable,GetDatabasename)
        else
          FDicTable := CreateQuery (AOwner,FDicTable,GetDatabaseName,IBSession,UserRegistry);
     end;
{$endif}
  fLCID := 1036;
end;

destructor TInternalRessource.Destroy;
begin
  FreeAll;
  DicoVide.Free;
  FDicoGen.Free;
  inherited Destroy;
end;

function TInternalRessource.GetDatabasename : String;
begin
  if FDatabaseName = '' then
     Result := stAliasHector_local
   else
     Result := FDatabasename;
end;

function TInternalRessource.GetLocalDatabasename : String;
begin
  if FDatabaseName = '' then
     Result := stAliasHector_local
   else
     Result := FDatabasename;
end;


function TInternalRessource.GetDistantDatabasename : String;
begin
  if FDistantDatabaseName = '' then
     Result := stAliasHector_base
   else
     Result := FDistantDatabasename;
end;

function TInternalRessource.AtRessource (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : TRessource;
var
  IndexTmp : integer;

begin
  Result := nil;
  //if Charge (IDDico,IndexTmp,false,AliasDatabasename) <> nil then
//  if Charge (IDDico,IndexTmp,false,AliasDatabasename).Text <> '' then
   Charge (IDDico,aLcid, aIdCulture,IndexTmp,false,AliasDatabasename);
     begin
       if count > 0 then
          Result := Objects [IndexTmp] as TRessource;
     end;
end;

function TInternalRessource.Dictionnaire (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : TStringList;
var
  IndexTmp : integer;

begin
  AutoRelease;
  Result := Charge (IDDico,aLcid, aIdCulture,IndexTmp,false,AliasDatabasename);
end;

function TInternalRessource.DictionnaireSubElement(IDDico: integer; aLCID, aIdCulture : integer; const AliasDatabaseName: string): TStringList;
var
  IndexTmp : integer;

begin
  AutoRelease;
  Result := ChargeSubItem (IDDico,aLcid, aIdCulture,IndexTmp,true,AliasDatabasename);
end;


function TInternalRessource.DictioVirtuel(IDDico: integer; aLCID, aIdCulture : integer;  const AliasDatabaseName: string): Boolean;
var
  R : TRessource;

begin
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
    if R <> nil then
       Result := R.IdObjSource<>0;
  except
  end;
end;

function TInternalRessource.DictionnaireAsXML (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
    except
(*
      on E: Exception do
      begin
        WriteToLogFile('- - - 80'+' '+'POST '+'/WebServices/'+
                 'Dictionary.soap '+
                 sErreurException+' '+E.Message+' 1668 DictionnaireAsXml - - ');
        Raise;
      end;
*)
      r := nil;
    end;

    if R <> nil then
       try
         r.fEncodeItems := EncodeItems;
         Result := R.AsXML;
       except
(*
         on E: Exception do
          begin
            WriteToLogFile('- - - 80'+' '+'POST '+'/WebServices/'+
                 'Dictionary.soap '+
                 sErreurException+' '+E.Message+' 1679 DictionnaireAsXml - - ');
            Raise;
          end;
*)
       end;
end;

function TInternalRessource.DictionnaireAsCSV (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
    except
    end;

    if R <> nil then
       try
         r.fEncodeItems := EncodeItems;
         Result := R.AsCSV;
       except
       end;
end;

function TInternalRessource.DictionnaireAsCSV2 (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
    except
      r := nil;
    end;

    if R <> nil then
       try
         r.fEncodeItems := EncodeItems;
         Result := R.AsCSV2;
       except
       end;
end;

function TInternalRessource.DictionnaireAsJSON (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
    except
      r := nil;
    end;

    if R <> nil then
       try
         r.fEncodeItems := EncodeItems;
         Result := R.AsJSON;
       except
       end;
end;

function TInternalRessource.DictionnaireAsJSON2 (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  except
    r := nil;
  end;
  Result := '[]';
  if R <> nil then
     try
       r.fEncodeItems := EncodeItems;
       Result := R.AsJSON2;
     except
     end;
end;

function TInternalRessource.DictionnaireAsJSON3 (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
// test bug catastrophic failure
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  except
    r := nil;
  end;
  Result := '[]';
  if R <> nil then
     try
       r.fEncodeItems := EncodeItems;
       Result := R.AsJSON3;
     except
     end;
end;

function TInternalRessource.DictionnaireAsXML2 (IDDico : integer; aLCID, aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
var
  R : TRessource;

begin
  if Reset then
     Decharge (IdDico,aLcid, aIdCulture,true,AliasDatabaseName);
  try
    R := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  except
    r := nil;
  end;

    if R <> nil then
       try
         r.fEncodeItems := EncodeItems;
         Result := R.AsXML2;
       except
       end;
end;

function TInternalRessource.Dictabbed (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (iDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil  then
     Result := ResTmp.DicTabbed;
end;

procedure TInternalRessource.Selectionne (IDDico : integer; aLCID, aIdCulture : integer; const Selection : String; onlyLeft : boolean; const AliasDatabaseName : String);
begin
  if IDDico <> IDDic [diDicVide] then
     with AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename),FDictionnaire do
     begin
       if FSelection <> Selection then
          begin
            FSelection := Selection;
            Selectionne (Selection,onlyLeft);
            ControlTransferListe (FListeItem,FTaille);
            fDerniereModification := now;
          end;
     end;
end;

procedure TInternalRessource.setLCID(const Value: integer);
begin
  fLCID := value;
end;

function TInternalRessource.StrSelection (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : String;
begin
  Result := '';
  if IDDico <> IDDic [diDicVide] then
     with AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename) do
     begin
       Result := FSelection;
     end;
end;

procedure TInternalRessource.Prepare (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String; backGround:Boolean=false);
var
 i : integer;

begin
  Charge (IDDico,aLcid, aIdCulture,i,false,AliasDatabasename,backGround);
end;

function TInternalRessource.GetRessource (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; const AliasDatabaseName : String): TRessource;
var
  K : integer;
  P : TRessource;

  function Cherche (Item : TRessource) : boolean;
  begin
    with Item do
      if (FTypeDico = IDDico) and
         (fLcid=aLcid) and
         (fIdCulture=aIdCulture) and
         ((AnsiCompareText (FIpSession,AliasDatabasename)=0) or (AliasdatabaseName=''))then
         Result := true
       else
         begin
           Result := false;
           inc (K);
         end;
  end;

  function Cherche2 (Item : TRessource) : boolean;
  begin
    with Item do
      if (FTypeDico = IDDico) and
         (fLcid=aLcid) and
         (fIdCulture=aIdCulture) and
         ((AnsiSameText(FDictionnaire.AliasDatabase,AliasDatabasename) or (AliasdatabaseName='')) or
           (AliasDatabasename = ''))then
         Result := true
       else
         begin
           Result := false;
           inc (K);
         end;
  end;

  function ChercheFirstThat : TRessource;
  var
    i : integer;

  begin
    Result := nil;
    for i := 0 to Count-1 do
      if Cherche (Objects [i] as TRessource) then
         begin
           Result := Objects [i] as TRessource;
           exit;
         end;
  end;

begin
  K := 0;
  result := chercheFirstThat;
  idx := k;
end;


function TInternalRessource.Charge (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; Reset : boolean; const AliasDatabaseName : String; backGround:Boolean=false) : TStringList;
var
  K : integer;
  P : TRessource;

begin
  K := 0;

  P := GetRessource (idDico,aLcid, aIdCulture,k,AliasDatabaseName);

  if P = nil then
     begin
       P := TRessource.Create (FOwnerForm,IDDico,aLCID, aIdCulture,AliasDatabasename,AliasDatabaseName);
       if P.ChargeDictionnaire (Reset,backGround) then
          begin
            AddObject (IntToStr (IDDico),P);
            Result := P.FListeItem;
            K := 0;
            P := GetRessource (idDico,aLcid, aIdCulture,k,AliasDatabaseName);
            CompleteDicoGeneral (P,AliasDatabasename);
          end
        else
          begin
            P.Free;
            Idx := 0; //K;
            Result := DicoVide;
            exit;
          end;
     end
   else
     with P do
     begin
       Result := FListeItem;
       IncCompteur;
     end;
  Idx := K;
  if P <> nil then
     P.FDerniereUtilisation := now;
end;

procedure TInternalRessource.ReCharge (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String);
var
  P : TRessource;
  i : integer;
  k : integer;

(*
  function Cherche (Item : TRessource) : boolean;
  begin
    with Item do
      if (FTypeDico = IDDico) and
         ((AnsiSameText(FDictionnaire.AliasDatabase,AliasDatabasename)) or
           (AliasDatabasename = ''))then
         Result := true
       else
         begin
           Result := false;
         end;
  end;

  function ChercheFirstThat : TRessource;
  var
    i : integer;

  begin
    Result := nil;
    for i := 0 to Count-1 do
      if Cherche (Objects [i] as TRessource) then
         begin
           Result := Objects [i] as TRessource;
           exit;
         end;
  end;
*)

begin
  P := GetRessource (idDico,alcid, aIdCulture,k,AliasDatabaseName);
  if Assigned (P) then
     begin
       P.ChargeDictionnaire (true);
       CompleteDicoGeneral (P,AliasDatabasename);
     end
   else
     Charge (IDDico,aLcid, aIdCulture,i,true,AliasDatabasename);
end;

function TInternalRessource.ChargeSubItem(IDDico: integer; aLCID, aIdCulture : integer; var Idx: integer;  Reset: boolean; const AliasDatabaseName: string;  backGround: Boolean): TStringList;
var
  did : TCtnHecDid50;
  s,s2 : string;

begin
  did := TCtnHecDid50.Create(nil);
  try
(*
  if fOwner is TCtnSession then
     did.CtnSession := AOwner as TCtnSession;
  if did.CtnSession = nil then
     FIpSession := AliasDatabaseName
   else
     FIpSession := IpSession;
*)
    did.AliasDatabase := AliasDatabaseName;
    did.UseSoapAccess := InternalDictionnaires.useSoap;
    did.CreateDataset := true;

    did.IdObj := idDic[diDicSubItems];
    did.LcId := aLcid;
    did.IdCulture := aIdCulture;
    did.Load;
    s := did.FiltreSQL.AsString;
    did.FiltreSQL.AsString := 'SUBITEM-'+IntToStr(IDDico);
    s2 := did.FiltreSQL.AsString;
    did.Modified := true;
    did.Store;
  finally
    did.Free;
  end;

  if s <> s2 then
     ReCharge (idDic[diDicSubItems],aLcid, aIdCulture,aliasdatabaseName);
  Result := Charge (idDic[diDicSubItems],aLcid, aIdCulture,idx,Reset,aliasdatabaseName,backGround);
end;

function TRessource.FlagModification : TDateTime;
begin
  REsult := FDerniereModification;
end;

procedure TInternalRessource.AutoRelease;
var
  i : integer;
  Hours, Minutes, Seconds,MilliSeconds : word;
  p : TRessource;
  ArrayOfRessource : array of TRessource;

begin
  setLength(ArrayOfRessource,Count);
  for i := 0 to Count-1 do
  begin
    P :=  Objects [i] as TRessource;
    TimeDiff(P.FDerniereUtilisation, Now,Hours, Minutes, Seconds,MilliSeconds);
    if  Minutes > fReleaseTimeOut then
        begin
          ArrayOfRessource[i] := p;
        end
      else
        ArrayOfRessource[i] := nil;
  end;

  for i := 0 to high(ArrayOfRessource) do
  begin
    p := ArrayOfRessource[i];
    if p <> nil then
       self.DeCharge (P.FTypeDico,p.fLCID,p.fIdCulture, true,P.FDictionnaire.AliasDatabase);
  end;
end;


function TInternalRessource.GetIDDicFromLibelle ( aLCID, aIdCulture : integer; const Libelle : String; const AliasDatabaseName : String) : longint;
var
  i : integer;

begin
  i := FDicoGen.IndexOf (IntToStr(aLcid)+'-'+IntToStr(aIdCulture)+'-'+Libelle);
  Result := TCustCtnHecDic50 (FDicoGen.Objects [i]).IDDictionnaire;
end;

function TInternalRessource.GetIDDicFromLibelleReduit ( aLCID, aIdCulture : integer;const Libelle : String; const AliasDatabaseName : String) : longint;
var
  i : integer;
  t : TCustCtnHecDic50;

begin
  T := nil;
  Result := 0;
  for i := 0 to FDicoGen.Count -1 do
  begin
    T := TCustCtnHecDic50 (FDicoGen.Objects [i]);
    if (T.LibelleReduit = Libelle) and
       (t.LCId = aLcid) and
       (t.IdCulture = aIdCulture) then
       Break;
  end;
//  i := FDicoGen.IndexOf (Libelle);
  if Assigned (T) then
     Result := T.IDDictionnaire;
end;

function TInternalRessource.GetIDDicFromID ( aLCID, aIdCulture : integer;IDItem : longint; const AliasDatabaseName : String) : longint;
var
  i : integer;
  t : TCustCtnHecDic50;

begin
  Result := 0;
  for i := 0 to FDicoGen.Count -1 do
  begin
    T := TCustCtnHecDic50 (FDicoGen.Objects [i]);
    if (T.IdElement = IDItem) and
       (t.FLCID = aLcid) and
       (t.IdCulture = aIdCulture) then
       begin
         Result := T.IdDictionnaire;
         Break;
       end;
  end;
end;

function TInternalRessource.GetLibelleFromID ( aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : String) : String;
var
  i : integer;
  t : TCustCtnHecDic50;

begin
  Result := libelleInconnu;
  if idItem = 0 then exit;

  for i := 0 to FDicoGen.Count -1 do
  begin
    T := TCustCtnHecDic50 (FDicoGen.Objects [i]);
    if (T.IdElement = IDItem) and
       (t.FLCID=aLcid) and
       (t.IdCulture = aIdCulture) then
       begin
         Result := T.FLibelle;
         Break;
       end;
  end;
end;

function TInternalRessource.GetIDSousDicFromLibelle ( aLCID, aIdCulture : integer; const Libelle : String; const AliasDatabaseName : String) : longint;
var
  dic : longint;

begin
  dic := GetIDDicFromLibelle (aLcid, aIdCulture,Libelle,AliasDatabasename);
  Result := LibelleToIDSousDictio (dic,aLcid, aIdCulture,Libelle,AliasDatabasename);
end;

function TInternalRessource.GetIDSousDicFromLibelleReduit ( aLCID, aIdCulture : integer; const Libelle : String; const AliasDatabaseName : String) : longint;
var
  dic : longint;

begin
  dic := GetIDDicFromLibelleReduit (aLcid, aIdCulture,Libelle,AliasDatabaseName);
  Result := LibelleReduitToIDSousDictio (dic,aLcid, aIdCulture,Libelle,AliasDatabaseName);
end;

function TInternalRessource.getLCID: integer;
begin
  Result := fLCID;
end;

function TInternalRessource.GetIDSousDicFromID ( aLCID, aIdCulture : integer; IDItem : longint; const AliasDatabaseName : String) : longint;
var
  dic : longint;

begin
  dic := GetIDDicFromID (aLcid, aIdCulture,IDItem,AliasDatabaseName);
  Result := IDToIDSousDictio (dic,aLcid, aIdCulture,IDItem,AliasDatabaseName);
end;

procedure TInternalRessource.CompleteDicoGeneral (ARessource : TRessource; const AliasDatabaseName : String);
var
  i : integer;
  D : TCustCtnHecDic50;

begin
  if ARessource = nil then exit;
  try
    with ARessource,FDictionnaire do
    begin
      for i :=0 to CtnList.Count -1 do
      begin
        D := CtnList.ObjectItems [i] as TCustCtnHecDic50;
//        if D.FLibelle <> '' then
           FDicoGen.AddObject (IntToStr(d.Lcid)+'-'+IntToStr(d.idculture)+'-'+D.FLibelle,D);
      end;
    end;
  except
  end;
end;

procedure TInternalRessource.DeCharge (IDDico : integer; aLCID, aIdCulture : integer; Force : boolean; const AliasDatabaseName : String);
var
  i : integer;
  Compt : integer;
  p : TRessource;

  function Cherche (Item : TRessource) : boolean;
  begin
    with Item do
      if (FTypeDico = IDDico) and
         (flcid= aLcid) and
         (fIdCulture= aIdCulture) and
         ((AnsiCompareText (FIpSession,AliasDatabasename)=0) or (AliasdatabaseName=''))then
         Result := true
       else
         begin
           Result := false;
         end;
  end;

begin
  Compt := 0;
  for i := 0 to Count-1 do
  begin
    p := Objects [i] as TRessource;
    if Cherche (p) then
       begin
         p.DecCompteur;
         Compt := p.Compteur;

         if (Compt = 0) or Force then
            FreeAt (i);
         exit;
       end;
  end;


(*
  if Search (IntToStr (IDDico),I) then
     begin
       with Objects [I] as TRessource do
       begin
         DecCompteur;
         Compt := Compteur;
       end;
       if (Compt = 0) or Force then
          FreeAt (I);
     end;
*)
end;

procedure TInternalRessource.DeChargeTout(Force: boolean;  const AliasDatabaseName: string);
var
  idDico : integer;
  i : integer;
  p : TRessource;

begin
  for i := count-1 downto 0 do
  with Objects [I] as TRessource do
  begin
   p := Objects [I] as TRessource;
    Decharge (p.FTypeDico,p.fLcid,p.fIdCulture,true,AliasDatabaseName);
  end;
end;

procedure TInternalRessource.Libere (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String);
begin
  DeCharge (IDDico,aLcid, aIdCulture,false,AliasDatabasename);
end;

function TInternalRessource.Index (IDDico : integer; aLCID, aIdCulture : integer; const Nom : String; const AliasDatabaseName : String) : word;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IndexElement (Nom);
end;

function TInternalRessource.IndexSz (IDDico : integer; aLCID, aIdCulture : integer; const Nom : String; const AliasDatabaseName : String) : word;
var
  St : String;

begin
  St := Nom;
  IndexSz := Index (IDDico,alcid, aIdCulture,St,AliasDatabasename);
end;

function TInternalRessource.IndexToLibelle (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IndexToChaine (I);
end;

function TInternalRessource.IndexToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleReduit (I);
end;

function TInternalRessource.IndexToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleToIDXXX (tidUnite,ResTmp.IndexToChaine (I));
end;

function TInternalRessource.IndexToID (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IdElementListe (I);
end;

function TInternalRessource.LibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;
  S : String;

begin
  Result := 0;
  S := Nom;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IdElementDic (ResTmp.LibelleToIndexDictio (S));
end;

function TInternalRessource.LibelleToOrdre (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;
  S : String;

begin
  Result := 0;
  S := Nom;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.OrdreDic (ResTmp.LibelleToIndexDictio (S));
end;

function TInternalRessource.LibelleToID( aLCID, aIdCulture : integer; const nom: String;  const AliasDatabaseName: string): longint;
var
  idDico : integer;

begin
  Result := 0;
  idDico := GetIDDicFromLibelle (aLcid, aIdCulture,nom,'');
  Result := LibelleToID (idDico,aLcid, aIdCulture, nom,AliasDatabaseName);
end;



function TInternalRessource.MatchLibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;
  S : String;

begin
  Result := 0;
  S := Nom;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IdElementDic (ResTmp.MatchLibelleToIndexDictio (S));
end;


function TInternalRessource.LibelleExiste (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : string='') : Boolean;
var
  ResTmp : TRessource;

begin
  Result := false;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.fLibelleExiste;
end;

function TInternalRessource.LibelleReduitToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;
  S : String;

begin
  Result := 0;
  S := Nom;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IdElementDic (ResTmp.LibelleReduitToIndexDictio (S));
end;

function TInternalRessource.LibelleReduitToLibelle (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleReduitToLibelle (Nom);
end;

function TInternalRessource.LibelleToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleToLibelleReduit (Nom);
end;

function TInternalRessource.LibelleToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleToIDXXX (tidUnite,nom);
end;

function TInternalRessource.IDToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IDToIDXXX (tidUnite,ID);
end;

function TInternalRessource.LibelleReduitToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.LibelleReduitToIDXXX (tidUnite,nom);
end;

function TInternalRessource.LibelleToUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
var
  ID : longint;

begin
  Result := '';
  ID := LibelleToIDUnite (IDDico,aLcid, aIdCulture,nom,AliasDatabasename);
  if ID <> 0 then
     Result := IDToLibelle (IdDic [diDicUniteMesure],aLcid, aIdCulture,ID,AliasDatabasename);
end;

function TInternalRessource.IDToLibelle (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.IdToLibelle (ID);
end;

function TInternalRessource.IDToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : String;
var
  ResTmp : TRessource;

begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.IdToReduit (ID);
end;

function TInternalRessource.IDToIdSousDictio (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.IdToIdSousDictio (ID);
end;

//Ajt 09.03.2012 #642
function TInternalRessource.idToAgroEdi(idDico : integer; aLCID, aIdCulture : integer; ID: Integer; const AliasDatabaseName: string): string;
var
  ResTmp : TRessource;
begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.idToAgroEdi (ID);
end;

function TInternalRessource.liBelleToAgroEdi(IdDico: Integer; aLCID, aIdCulture : integer; const AgroEdi, AliasDataBaseName: String): String;
var
  ResTmp : TRessource;
begin
  Result := '';
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.liBelleToAgroEdi (AgroEdi);
end;
//Fin Ajt 09.03.2012 #642


function TInternalRessource.FlagModification(IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String = '') : TDateTime;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.FlagModification;
end;

function TInternalRessource.LibelleToIDSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.LibelleToIdXXX (tidSousDictio,nom);
end;

function TInternalRessource.LibelleReduitToIDSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.LibelleReduitToIdXXX (tidSousDictio,nom);
end;

function TInternalRessource.IDToIdSociete (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.IdToIdSociete (ID);
end;

function TInternalRessource.LibelleToIDSociete (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,alcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.LibelleToIdXXX (tidSociete,nom);
end;

function TInternalRessource.LibelleReduitToIDSociete (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);

  if ResTmp <> nil then
     Result := ResTmp.LibelleReduitToIdXXX (tidSociete,nom);
end;

function TInternalRessource.IDToIndex (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : integer;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.IdToIndex (ID);
end;

function TInternalRessource.NombreElement (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : integer;
var
  ResTmp : TRessource;

begin
  Result := 0;
  ResTmp := AtRessource (IDDico,aLcid, aIdCulture,AliasDatabasename);
  if ResTmp <> nil then
     Result := ResTmp.NombreElement;
end;

procedure CreateInternalDictionnary (AOwner : TComponent; const DefaultDatabaseName : String; UserRegistry : boolean = true);
begin
  if not Assigned (InternalDictionnaires) then
     InternalDictionnaires := TListeRessource.Create (AOwner,DefaultDatabaseName,UserRegistry);
end;

procedure DestroyInternalDictionnary;
begin
  if Assigned (InternalDictionnaires) then
     InternalDictionnaires.Free;
  InternalDictionnaires := nil;
end;

procedure DeleteItem (IDDic,alcid, aIdCulture,ID : longint);
var
  CtnDistant : TDistantCtnHecDic50;

begin
  CtnDistant := TDistantCtnHECDic50.Create (nil);
  try
    CtnDistant.AliasDatabase := Dictionnaires.Databasename;
    CtnDistant.CreateDataset := true;;
    with CtnDistant do
    begin
      Iddictionnaire := IDDic;
      IdElement := Id;
      lcid := alcId;
      IdCulture := aIdCulture;
    end;
    CtnDistant.Suppress;
    InternalDictionnaires.DeCharge (IDDic,aLcid, aIdCulture,True,CtnDistant.AliasDatabase);
    InternalDictionnaires.ReCharge (IDDic,aLcid, aIdCulture,CtnDistant.AliasDatabase);
  finally
    CtnDistant.Free;
  end;
end;

function CreateNewItemIdElement (IDDic,idRoot : integer) : integer;
begin
  if IDDic > 900000 then
     Result := IDDic +IdRoot
   else
     Result := 100000*IDDic +IdRoot;
end;

function CreateNewItem (IDDic,alcid, aIdCulture,ID : longint; const ALibelle,ALibelleReduit : String) : longint; overload;
begin
  Result := CreateNewItem (IDDic,alcid, aIdCulture,ID,ALibelle,ALibelleReduit,-9999,-9999,-9999,-9999,true);
end;

function CreateNewItem (IDDic,alcid, aIdCulture : longint; const ALibelle,ALibelleReduit : String) : longint; overload;
begin
  Result := CreateNewItem (IDDic,alcid, aIdCulture,-9999,ALibelle,ALibelleReduit,-9999,-9999,-9999,-9999,true);
end;

//Créer un item dans DIC
function CreateNewItem (IDDic,alcid, aIdCulture,ID : longint; const ALibelle,ALibelleReduit : String; AIdUnite,
                          AIdSousDictionnaire,AIdSociete, AUsage : longint; aVisible : boolean) : longint;
var
  CtnLocal : TLocalCtnHecDic50;
  CtnDistant : TDistantCtnHecDic50;
  Identifiant:String;

begin
  result := 0;
  //Pas d'ajout Si dictionnaire virtuel
  if Dictionnaires.DictioVirtuel (IdDic,aLcid, aIdCulture,'') then exit;

  Result := Dictionnaires.LibelleToID(iddic,aLcId,aIdCulture,ALibelle,'');// Libelle envoyé = identifiant de DID

//  if Result <> 0 then exit;    // he : empeche la modification des autres elements du dictionnaire
  CtnDistant := TDistantCtnHECDic50.Create (nil);
  CtnDistant.AliasDatabase := Dictionnaires.Databasename;
  CtnDistant.CreateDataset := true;;
  CtnLocal := TLocalCtnHECDic50.CreateWithDataset (nil);
  if Id <> 0 then
     begin
       if id = -9999 then
          CtnDistant.Locate ('iddictionnaire;lcid;libelle;',VarArrayOf([Iddic,alcid,aLibelle]))
        else
          CtnDistant.Locate ('iddictionnaire;lcid;idelement;',VarArrayOf([iddic,alcid,id]));
     end;

  with CtnDistant do
  begin
    if (CtnDistant.AliasDatabase <> CtnLocal.AliasDatabase) and
       (IdDictionnaire <> IDDic) then
       begin
         CtnLocal.CopyContentFrom (CtnDistant);
         CtnLocal.Suppress;
         InternalDictionnaires.DeCharge (IDDic,aLcid, aIdCulture,True,CtnLocal.AliasDatabase);
         InternalDictionnaires.ReCharge (IDDictionnaire,aLcid, aIdCulture,CtnLocal.AliasDatabase);
       end;

    Iddictionnaire := IDDic;
    IdElement := Id;
    lcid := alcid;
    IdCulture := aIdCulture;
    if IdRecord = 0 then
       begin
         IdRecord := GetNewID; //CreateIdCtnObject(CtnDistant);
         IdOrdre := IdRecord;
       end;

    if (IdElement = 0) or (IdElement = -9999) then
       begin
         idElement := CreateNewItemIdElement (IDDic,idRecord);
       end;

    Libelle := LeftStr(ALibelle,FieldInfoByName ('Libelle').Size);
    LibelleReduit := LeftStr(ALibelleReduit,FieldInfoByName ('Libellereduit').Size);
    if AIdUnite <> -9999 then
       IdUnite := AIdUnite;
    if AIdSousDictionnaire <> -9999 then
       IdSousDictionnaire := AIdSousDictionnaire;
    if AIdSousDictionnaire = -1 then
       IdSousDictionnaire := IdElement;
    if AIdSociete <> -9999 then
       IdSociete := AIdSociete;
    if AUsage <> -9999 then
       Usage := AUsage;
    Visible := aVisible;
    Modified := true;
  end;

  CtnLocal.CopyContentFrom (CtnDistant);
//  CtnDistant.Store;
  CtnLocal.Store;
{$ifndef Android}
  if CtnLocal.UseSoapAccess  and (InternalDictionnaires = nil) then
     LoadDictionary (nil,CtnLocal.IdDictionnaire ,CtnLocal.AliasDatabase,true,'')
   else
     begin
       InternalDictionnaires.DeCharge (IDDic,aLcid, aIdCulture,True,CtnLocal.AliasDatabase);
       InternalDictionnaires.ReCharge (IDDic,aLcid, aIdCulture,CtnLocal.AliasDatabase);
     end;
{$else}
{$endif}
  CtnLocal.Free;
  Result := CtnDistant.IdElement;
  CtnDistant.Free;
end;

constructor TListeRessource.Create (AOwner : TComponent;const DefaultDatabaseName : String; UserRegistry : boolean);
begin
  inherited Create;
{$ifdef HectorLib}
  InitializeCriticalSection(FLock);
{$endif}
  FListeRessource := TInternalRessource.Create(AOwner,DefaultDatabaseName,UserRegistry);
  ReleaseTimeOut := 30;
end;

destructor TListeRessource.Destroy;
begin
  Lock;    // Make sure nobody else is inside the list.
  try
    FListeRessource.Free;
    inherited Destroy;
  finally
    Unlock;
{$ifdef HectorLib}
    DeleteCriticalSection(FLock);
{$endif}
  end;
end;

class function TListeRessource.GetInstance: TListeRessource;
begin
//procedure CreateInternalDictionnary (AOwner : TComponent; const DefaultDatabaseName : AnsiString; UserRegistry : boolean = true);
(*
  if fInstance = nil then
   fInstance := TListeRessource.Create ();
*)
  Result := fInstance;
end;


function TListeRessource.getLCID: integer;
begin
  Result := FlisteRessource.LCID;
end;

function TListeRessource.GetDatabasename : String;
begin
  Result := FlisteRessource.GetDatabasename;
end;

procedure TListeRessource.SetDatabasename (value : String);
begin
  FListeRessource.FDatabasename := value;
end;

function TListeRessource.GetUseSoap : boolean;
begin
  Result := FListeRessource.FUseSoap;
end;

function TListeRessource.getReleaseTimeOut : integer;
begin
  Result := FlisteRessource.fReleaseTimeOut;
end;

procedure TListeRessource.SetReleaseTimeout (value : integer);
begin
  FlisteRessource.fReleaseTimeOut := value;
end;

procedure TListeRessource.SetUseSoap (value : boolean);
begin
  FListeRessource.FUseSoap := value;
end;

function TListeRessource.GetSoapHost : String;
begin
  Result := FListeRessource.FSoapHost;
end;

procedure TListeRessource.SetSoapHost (value : String);
begin
  FListeRessource.FSoapHost := value;
end;

function TListeRessource.GetLocalDatabasename : String;
begin
  Result := FlisteRessource.GetLocalDatabasename;
end;

procedure TListeRessource.SetLocalDatabasename (value : String);
begin
  FListeRessource.FDatabasename := value;
end;

function TListeRessource.GetDistantDatabasename : String;
begin
  Result := FlisteRessource.GetDistantDatabasename;
end;

function TListeRessource.getIdCulture: integer;
begin
  Result := FListeRessource.FIdCulture;
end;

procedure TListeRessource.SetDistantDatabasename (value : String);
begin
  FListeRessource.FDistantDatabasename := value;
end;

procedure TListeRessource.setIDCulture(const Value: integer);
begin
  FListeRessource.FIdCulture := value;
end;

procedure TListeRessource.setLCID(const Value: integer);
begin
  FListeRessource.FLCID := value;
end;

function  TListeRessource.Lock: TInternalRessource;
begin
{$ifdef HectorLib}
  EnterCriticalSection(FLock);
{$endif}
  Result := FListeRessource;
end;

procedure TListeRessource.Unlock;
begin
{$ifdef HectorLib}
  LeaveCriticalSection(FLock);
{$endif}
end;

function TListeRessource.DictionnaireGeneral (const AliasDatabaseName : String): TStringList;
begin
  try
    Result := Lock.DictionnaireGeneral;
  finally
    Unlock;
  end;
end;

function TListeRessource.GetDicTable : TIBCtnDataset;
begin
  try
    Result := Lock.DicTable;
  finally
    Unlock;
  end;
end;

procedure TListeRessource.SetDicTable (value : TIBCtnDataset);
begin
  try
    Lock.DicTable := value;
  finally
    Unlock;
  end;
end;

procedure TListeRessource.DeCharge (IDDico : integer; aLCID, aIdCulture : integer; Force : boolean; const AliasDatabaseName : String);
begin
  try
    Lock.Decharge(IdDico,aLcid, aIdCulture,Force,AliasDatabasename);
  finally
    Unlock;
  end;
end;

procedure TListeRessource.DeChargeTout(Force: boolean; const AliasDatabaseName: string);
begin
  try
    Lock.DechargeTout(Force,AliasDatabasename);
  finally
    Unlock;
  end;
end;

procedure TListeRessource.ReCharge (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String);
begin
  try
    Lock.Recharge(IdDico,aLcid, aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;

procedure TListeRessource.Prepare (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String; backGround:Boolean=false);
begin
  try
    Lock.Prepare(IdDico,aLcid, aIdCulture,AliasDatabasename,backGround);
  finally
    Unlock;
  end;
end;

function TListeRessource.Charge (IDDico : integer; aLCID, aIdCulture : integer; var Idx : integer; Reset : boolean; const AliasDatabaseName : String) : TStringList;
begin
  try
    Result := Lock.charge(IdDico,aLcid, aIdCulture,Idx,Reset,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.LibelleTOID(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToOrdre (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : string) : longint;
begin
  try
    Result := Lock.LibelleTOOrdre(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.MatchLibelleToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.MatchLibelleTOID(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.LibelleTOLibelleReduit(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.LibelleTOIDUnite(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleReduitToIDUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.LibelleReduitTOIDUnite(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleReduitToLibelle (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.LibelleReduitTOLibelle(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

//Ajt 09.03.2012 #614
function TListeRessource.idToAgroEdi(idDico : integer; aLCID, aIdCulture : integer; ID: Integer;const AliasDatabaseName: string): string;
begin
  try
    Result := Lock.idToAgroEdi(IdDico,aLcid, aIdCulture,ID,AliasDatabasename);
  finally
    unLock;
  end;
end;

function TListeRessource.liBelleToAgroEdi(IdDico: Integer; aLCID, aIdCulture : integer; const AgroEdi, AliasDataBaseName: String): String;
begin
   try
     result := Lock.liBelleToAgroEdi(IdDico,aLcid, aIdCulture,AgroEdi,AliasDataBaseName);
   finally
     unLock;
   end;
end;
//Fin Ajt 09.03.2012 #614

function TListeRessource.LibelleExiste (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String=''): Boolean;
begin
  try
    Result := Lock.LibelleExiste (IDDico,aLcid, aIdCulture,AliasDatabaseName);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleReduitToID (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.LibelleReduitTOID(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToUnite (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.LibelleToUnite(IdDico,alcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IdToIDUnite(IDDico : integer; aLCID, aIdCulture : integer; ID: Integer; const AliasDatabaseName: string): longint;
begin
  try
    Result := Lock.IDToIdUnite(IdDico,alcid, aIdCulture,ID,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IDToLibelle (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.IDToLibelle(IdDico,aLcid, aIdCulture,ID,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IDToLibelleReduit (IDDico : integer; aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.IDToLibelleReduit(IdDico,alcid, aIdCulture,ID,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IDToIdSousDictio (IDDico, aLCID, aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.IDToIdSousDictio(IdDico,aLcid, aIdCulture,ID,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToID ( aLCID, aIdCulture : integer; aCtnObject: TCustomCtnObject; const aFieldName, nom, AliasDatabaseName: string): longint;
var
  idDico : integer;
  s : string;
  Attr : TAttribute;

begin
  idDico := aCtnObject.IdDictioFromAttributeName(aFieldName);
  if nom = '-1' then
     begin
       Attr := aCtnObject.AttributeByName(aFieldName);
       if attr <> nil then
          s := attr.AsString;
     end
   else
     s := nom;

  Result := LibelleToID(idDico,aLcid,s,AliasDatabaseName);
end;

function TListeRessource.LibelleToID( aLCID, aIdCulture : integer; const nom,AliasDatabaseName: string): longint;
begin
// Depuis le dictionnaire général
  try
    Result := Lock.LibelleToId(aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.LibelleToIdSousDictio (IDDico : integer; aLCID, aIdCulture : integer; const nom : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.LibelleToIdSousDictio(IdDico,aLcid, aIdCulture,nom,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IDToLibelle( aLCID, aIdCulture : integer; aCtnObject: TCustomCtnObject; const aFieldName: String; ID: Integer;
  const AliasDatabaseName: string): string;
var
  idDico : integer;
  s : integer;
  Attr : TAttribute;

begin
  idDico := aCtnObject.IdDictioFromAttributeName(aFieldName);
  if id = -1 then
     begin
       Attr := aCtnObject.AttributeByName(aFieldName);
       if attr <> nil then
          s := attr.AsInteger
        else
          s := -1;
     end
   else
     s := id;

  Result := IdToLibelle(idDico,aLcid, aIdCulture,s,AliasDatabaseName);
end;


function TListeRessource.IDToLibelleReduit( aLCID, aIdCulture : integer; aCtnObject: TCustomCtnObject;  const aFieldName: String; ID: Integer;
  const AliasDatabaseName: string): string;
var
  idDico : integer;
  s : integer;
  Attr : TAttribute;

begin
  idDico := aCtnObject.IdDictioFromAttributeName(aFieldName);
  if id = -1 then
     begin
       Attr := aCtnObject.AttributeByName(aFieldName);
       if attr <> nil then
          s := attr.AsInteger
        else
          s := -1;
     end
   else
     s := id;

  Result := IdToLibelleReduit(idDico,aLcid, aIdCulture,s,AliasDatabaseName);
end;

function TListeRessource.LibelleToIDUnite( aLCID, aIdCulture : integer; aCtnObject: TCustomCtnObject;  const aFieldName, nom, AliasDatabaseName: string): longint;
var
  idDico : integer;
  s : string;
  Attr : TAttribute;

begin
  idDico := aCtnObject.IdDictioFromAttributeName(aFieldName);
  if nom = '-1' then
     begin
       Attr := aCtnObject.AttributeByName(aFieldName);
       if attr <> nil then
          s := attr.AsString;
     end
   else
     s := nom;

  Result := LibelleToIDUnite(idDico,aLcid, aIdCulture,s,AliasDatabaseName);
end;

function TListeRessource.FlagModification(IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : TDateTime;
begin
  try
    Result := Lock.FlagModification(IdDico,aLcid,aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IndexToID (IDDico : integer; aLCID,aIdCulture : integer; I : word; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.IndexToID(IdDico,aLcid,aIdCulture,I,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IndexToIDUnite (IDDico : integer; aLCID,aIdCulture : integer; I : word; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.IndexToID(IdDico,aLcid,aIdCulture,I,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IndexToLibelleReduit (IDDico : integer; aLCID,aIdCulture : integer; I : word; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.IndexToLibelleReduit(IdDico,aLcid,aIdCulture,I,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IndexToLibelle (IDDico : integer; aLCID, aIdCulture : integer; I : word; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.IndexToLibelle(IdDico,aLcid,aIdCulture,I,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.IDToIndex (IDDico : integer; aLCID,aIdCulture : integer; ID : longint; const AliasDatabaseName : String) : integer;
begin
  try
    Result := Lock.IdToIndex(IdDico,aLcid,aIdCulture,Id,AliasDatabasename);
  finally
    Unlock;
  end;
end;

procedure TListeRessource.Selectionne (IDDico : integer; aLCID,aIdCulture : integer; const Selection : String; onlyLeft : boolean; const AliasDatabaseName : String);
begin
  try
    Lock.Selectionne(IdDico,aLcid,aidCulture,Selection,onlyLeft,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.Dictionnaire (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : TStringList;
begin
  try
    Result := Lock.Dictionnaire(IdDico,aLcid,aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireSubItem(IDDico: integer; aLCID,aIdCulture : integer; const AliasDatabaseName: string): TStringList;
begin
  try
    Result := Lock.DictionnaireSubElement(IdDico,aLcid, aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;


function TListeRessource.DictioVirtuel(IDDico: integer; aLCID,aIdCulture : integer; const AliasDatabaseName: string): Boolean;
begin
  try
    Result := Lock.DictioVirtuel(IdDico,aLcid, aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsXML (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsXML(IdDico,aLcid, aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsCSV (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsCSV(IdDico,aLcid, aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsCSV2 (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsCSV2(IdDico,aLcid,aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsJSON (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsJSON(IdDico,aLcid,aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsJSON2 (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsJSON2(IdDico,aLcid, aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsJSON3 (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsJSON3(IdDico,aLcid, aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsXML2 (IDDico : integer; aLCID,aIdCulture : integer; reset : boolean; const AliasDatabaseName : String; EncodeItems : boolean) : String;
begin
  try
    Result := Lock.DictionnaireAsXML2(IdDico,aLcid,aIdCulture,Reset,AliasDatabasename,EncodeItems);
  finally
    Unlock;
  end;
end;

function TListeRessource.DictionnaireAsRessource (IDDico : integer; aLCID, aIdCulture : integer; const AliasDatabaseName : String) : TRessource;
begin
  try
    Result := Lock.AtRessource(IdDico,aLcid,aIdCulture,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.GetLibelleFromID ( aLCID, aIdCulture : integer;IDItem : longint; const AliasDatabaseName : String) : String;
begin
  try
    Result := Lock.GetLibelleFromID(aLcid, aIdCulture,IdItem,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.GetIDSousDicFromLibelle ( aLCID, aIdCulture : integer;const Libelle : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.GetIDSousDicFromLibelle(aLcid, aIdCulture,Libelle,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.GetIDDicFromID ( aLCID, aIdCulture : integer;IDItem : longint; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.GetIDDicFromID(aLcid, aIdCulture,IDItem,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.GetIDSousDicFromLibelleReduit ( aLCID, aIdCulture : integer;const Libelle : String; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.GetIDSousDicFromLibelleReduit(aLcid, aIdCulture,Libelle,AliasDatabasename);
  finally
    Unlock;
  end;
end;

function TListeRessource.GetIDSousDicFromID ( aLCID, aIdCulture : integer;IDItem : longint; const AliasDatabaseName : String) : longint;
begin
  try
    Result := Lock.GetIDSousDicFromID(aLcid, aIdCulture,IDItem,AliasDatabasename);
  finally
    Unlock;
  end;
end;

{$ifdef AppliHector}
procedure TDBLookupIdObjSource.DropDown;
begin
  Keyfield := 'idobj';
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    Listfield := 'Idobj:8;Famille:20;sousfamille:20';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue; //lkupDataset.fieldbyname(keyfield).AsString;
        self.SelectAll;
*)
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupIdObjsource.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := inherited sqlSearch(ATableName,AliasTable);
 (*
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by adr.nom ';
 *)
(*
  ' select adr.* from TS$Select_OR(''HECADR50'', :cherche, 0) TS '+
  ' left join  hecadr50 adr  on adr.fts_id = ts.obj_id '+
  ' order by adr.nom ';
*)
end;
{$endif}



{ TCustCtnHecdicmemodetail }

constructor TCustCtnHecdicmemodetail.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 4;
end;

procedure TCustCtnHecdicmemodetail.setIdCulture(const Value: longint);
begin
  If Value<>FIdCulture then Modified:=True;
  FIdCulture := Value;
end;

procedure TCustCtnHecdicmemodetail.SetIdDictionnaire(value: Integer);
begin
  If Value<>FIdDictionnaire then Modified:=True;
  FIdDictionnaire:=Value;
end;

procedure TCustCtnHecdicmemodetail.SetIdElement(value: Integer);
begin
  If Value <> FIdElement then Modified:=True;
  FIdElement := Value;
end;

procedure TCustCtnHecdicmemodetail.setLCID(const Value: longint);
begin
  If Value<>FLCId then Modified:=True;
  FLCId := Value;
end;

class procedure TCustCtnHecdicmemodetail.SetupFieldsProperties;
begin
  inherited;

end;

{ TCtnHecdicmemodetail }
function TCtnHecdicmemodetail.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecdicmemodetail.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecdicmemodetail;
end;

function TCtnHecdicmemodetail.GetTableName: String;
begin
  Result := 'Hecdicmemodetail';
end;

class procedure TCtnHecdicmemodetail.SetupFieldsProperties;
begin
  inherited;

end;


{ TObjectCtnHecDic50 }

procedure TObjectCtnHecDic50.setIdCulture(const Value: longint);
begin
  FIdCulture := Value;
end;

{ TCustCtnHecDid_culture }

constructor TCustCtnHecDid_culture.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
  NameIdrecord := stIdRecord;
  KeyFieldCount := 4;
end;

procedure TCustCtnHecDid_culture.setIdCulture(const Value: longint);
begin
  If Value<>FIdCulture then Modified:=True;
  FIdCulture := Value;
end;

procedure TCustCtnHecDid_culture.setIdCulture_eq(const Value: longint);
begin
  If Value<>FIdCulture_eq then Modified:=True;
  FIdCulture_eq := Value;
end;

procedure TCustCtnHecDid_culture.SetIdDictionnaire(value: longint);
begin
  If Value<>FIdDictionnaire then Modified:=True;
  FIdDictionnaire := Value;
end;

procedure TCustCtnHecDid_culture.SetIdObj(value: longint);
begin
  If Value<>FIdObj then Modified:=True;
  FIdObj := Value;
end;

procedure TCustCtnHecDid_culture.SetLCId(const Value: longint);
begin
  If Value<>FLCId then Modified:=True;
  FLCId := Value;
end;

class procedure TCustCtnHecDid_culture.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdCulture_eq') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
  inherited;
end;

{ TCtnHecDid_cultures }

function TCtnHecDid_culture.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecDid_culture.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecDid_culture;
end;

function TCtnHecDid_culture.GetTableName: string;
begin
  Result := 'HECDID_CULTURES';
end;



{ TMasterCtnHecDid_culture }

constructor TMasterCtnHecDid_culture.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 3;
end;

procedure TMasterCtnHecDid_culture.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDid_culture.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDid_culture.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'IdDictionnaire;lcid;idculture';
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecDid_culture.setIdCulture(const Value: longint);
begin
  If Value<>FIdCulture then Modified:=True;
  FIdCulture := Value;
end;

procedure TMasterCtnHecDid_culture.SetIdDictionnaire(value: longint);
begin
  If Value<>FIdDictionnaire then Modified:=True;
  FIdDictionnaire := Value;
end;

procedure TMasterCtnHecDid_culture.SetLCId(const Value: longint);
begin
  If Value<>FLCId then Modified:=True;
  FLCId := Value;
end;

{ TMasterCtnHecDid_langue }

constructor TMasterCtnHecDid_langue.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 3;
end;

procedure TMasterCtnHecDid_langue.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       if UseSoapAccess then
          CtnList.CtnDetail := TCtnHecDid_culture.Create (self)
        else
          CtnList.CtnDetail := TCtnHecDid_langue.CreateWithDataset (self,CtnSession,AliasDatabase);

       CtnList.CtnDetail.CtnMasterFields := 'IdDictionnaire;lcid;idculture';
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecDid_langue.setIdCulture(const Value: longint);
begin
  If Value<>FIdCulture then Modified:=True;
  FIdCulture := Value;
end;

procedure TMasterCtnHecDid_langue.SetIdDictionnaire(value: longint);
begin
  If Value<>FIdDictionnaire then Modified:=True;
  FIdDictionnaire := Value;
end;

procedure TMasterCtnHecDid_langue.SetLCId(const Value: longint);
begin
  If Value<>FLCId then Modified:=True;
  FLCId := Value;
end;


{ TCustCtnHecDid_langue }

constructor TCustCtnHecDid_langue.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
  NameIdrecord := stIdRecord;
  KeyFieldCount := 4;
end;

procedure TCustCtnHecDid_langue.setIdCulture(const Value: longint);
begin
  If Value<>FIdCulture then Modified:=True;
  FIdCulture := Value;
end;

procedure TCustCtnHecDid_langue.SetIdDictionnaire(value: longint);
begin
  If Value<>FIdDictionnaire then Modified:=True;
  FIdDictionnaire := Value;
end;

procedure TCustCtnHecDid_langue.SetIdObj(value: longint);
begin
  If Value<>FIdObj then Modified:=True;
  FIdObj := Value;
end;

procedure TCustCtnHecDid_langue.SetLCId(const Value: longint);
begin
  If Value<>FLcId then Modified:=True;
  FLcId := Value;
end;

procedure TCustCtnHecDid_langue.setlcid_eq(const Value: longint);
begin
  If Value<>FLcId_eq then Modified:=True;
  FLcId_eq := Value;
end;

class procedure TCustCtnHecDid_langue.SetupFieldsProperties;
begin
   with FieldInfoByName ('lcid_eq') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Langue';
     EditMask := '';
     Visible := true;
     Dictionary := diDiclangue;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
  inherited;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHecdicmemodetail,
       TCustCtnHecdid_culture,TCtnHecdid_culture,TMasterCtnHecdid_culture,
       TCustCtnHecdid_langue,TCtnHecdid_langue,TMasterCtnHecdid_langue]);
end;


{ TCtnHecDid_langue }

function TCtnHecDid_langue.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecDid_langue.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHecDid_langue;
end;

function TCtnHecDid_langue.GetTableName: string;
begin
  Result := 'HECDID_LANGUES';
end;

Initialization
  InternalDictionnaires := nil;
  CBSplash := nil;
  try
    RegisterClasses([TCustCtnhecdic50,TCtnhecdic50,TDistantCtnHecDic50,TLocalCtnHecDic50,TCtnhecdic_visible,TCtnhecdicsyn]);
    RegisterClasses([TCustCtnhecdid50,TCtnhecdid50,TCtnhecdic_visible,TCustCtnhecdic_visible,TMasterCtnhecdic_visible,TCustCtnhecdicsyn,TMasterCtnhecdicsyn]);
    RegisterClasses([TCustCtnhecdicAgroEdi,TMasterCtnhecdicAgroedi,TCtnhecdicAgroEdi]);
    RegisterClasses([TCustCtnHecdicmemodetail,TCtnHecdicmemodetail]);
    RegisterClasses([TCustCtnHecdid_culture,TCtnHecdid_culture,TMasterCtnHecDid_culture]);
    RegisterClasses([TCustCtnHecdid_langue,TCtnHecdid_langue,TMasterCtnHecDid_langue]);
  except
  end;
{$ifdef AppliHector}
{$ifndef HectorLib}
    RegisterCtnPropertyEditor('TCtnHECDID501','IdObjsource',TDBLookupIdobjsource);
{$endif}
{$endif}
end.


