{ 14/11/2016 23:29:21 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 20/10/2016 23:52:40 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/09/2016 23:00:36 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/11/2015 20:10:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.58)  }
{ 01/11/2015 21:47:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.14)  }
{ 31/10/2015 23:32:56 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 29/10/2015 23:28:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 22/10/2015 23:26:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.94)  }
{ 20/10/2015 00:29:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.6)  }
{ 14/10/2015 22:43:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 12/10/2015 23:03:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 16/09/2015 22:55:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 21/12/2014 21:05:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 20/12/2014 17:35:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 09/12/2014 19:57:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 29/10/2014 23:32:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.62)  }
{ 17/10/2014 23:38:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.62)  }
{ 08/07/2014 18:04:10 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 16/03/2014 20:02:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2014 23:14:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/12/2013 22:57:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/12/2013 22:58:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/12/2013 17:10:32 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 11/11/2013 22:43:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/11/2013 12:15:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/10/2013 23:25:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/06/2013 15:57:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 10/07/2012 00:05:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/06/2012 22:59:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.192.168.103)  }
{ 17/01/2011 23:07:50 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 23/12/2009 00:10:45 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 22/12/2009 00:27:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/11/2007 17:34:27 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 06/11/2007 19:37:56 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/11/2007 17:58:21 (GMT+1:00) > [escriou] checked in   }
{ 02/11/2007 16:49:30 (GMT+1:00) > [escriou] checked in   }
{ 02/11/2007 16:23:59 (GMT+1:00) > [escriou] checked in   }
{ 02/11/2007 16:05:26 (GMT+1:00) > [escriou] checked in   }
{ 02/11/2007 14:21:36 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/10/2007 16:17:28 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecReg50Lib;

interface
{$define usesamm}
uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,ObjetsEssaiLib,
  CtnMasterHecTyp50Lib,WpToolsInterface,
{$ifndef UseSoapOnly}
{$ifndef HectorLib}
  FIBMadCtnHecSyn50Lib,
{$endif}
{$endif}
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  Collection,
{$ifdef AppliHector}
	ObjetsBlocDefEssai,
{$endif}
  CtnHecIde50Lib;

type
  TRegSynValeur = class;
  TRegSynListeValeur = class;
  TRegSynListeVariable = class;
  TRegSynListeVariete = class;
  TRegSynVariete = class
  private
    fCode : AnsiString;
    fNom : AnsiString;
    fTemoin : boolean;
    fOwner : TRegSynListeVariete;
    fResult : AnsiString;
    fProtocole : AnsiString;
  public
    function GetAsString : AnsiString;
    procedure CopyContentFrom (Source : TRegSynVariete);
  end;

  TRegSynVariable = class
  private
    fCodeReg : AnsiString;
    fCode : longint;
    fCodeRegEqu : AnsiString;
    fCodeEqu : longint;
    fIdtypeDonnee : integer;
    fVisible : boolean;
    fCleFichier : integer;
    fnom : AnsiString;
    fDescription : AnsiString;
    fCommentaire : AnsiString;
    fEssais : AnsiString;
    flibelle1 : AnsiString;
    flibelle2 : AnsiString;
    flibelle3 : AnsiString;
    flibelle4 : AnsiString;
    funite : AnsiString;
  public
    function GetAsString : AnsiString;
    procedure CopyContentFrom (Source : TRegSynVariable);
  end;

  TRegSynValeur = class
  private
    fAffected : boolean;
    fOrigine : AnsiString;
    fVariete : TRegSynVariete;
    fVariable : TRegSynVariable;
    fValeur : double;
    fvaleurTemoin : double;
  protected
    function GetAsString : AnsiString;
    procedure CopyContentFrom (Source : TRegSynValeur);
  end;

  TRegSynListeVariete = class(TObjectList)
  private
    fCodeRegroupement : AnsiString;
    fListeVariable : TRegSynListeVariable;
    fListeValeur : TRegSynListeValeur;
    fFusionneColonne : boolean;
    procedure SetFusionneColonne (value : boolean);
  protected
    function GetAsString : AnsiString;
    function SearchVariable (const IdReg,IdRegEqu : AnsiString;IdTypeDonnee,id : longint) : TRegSynVariable; overload;
    function SearchVariable (Source : TRegSynVariable) : TRegSynVariable; overload;
    function SearchVariete (const id : AnsiString) : TRegSynVariete;
    function SearchValeur (const idVariete : AnsiString; IdVariable : longint;const IdReg,IdRegEqu : AnsiString;IdTypeDonnee : longint) : TRegSynValeur; overload;
    function SearchValeur (source : TRegSynValeur) : TRegSynValeur; overload;
  public
    constructor Create;
    destructor destroy; override;
    property CodeRegroupement : AnsiString read fCodeRegroupement write fCodeRegroupement;
    property FusionneColonne : boolean read fFusionneColonne write SetFusionneColonne;
    procedure SaveAsStringToClipboard;
    procedure ExecuteFusionneColonne (Source : TRegSynListeVariete);
    property AsString : AnsiString read GetAsString;
  end;

  TRegSynListeVariable = class(TObjectList)
  private
    fOwner : TRegSynListeVariete;
    fFusionneColonne : boolean;
  protected
    function GetAsString : AnsiString;
    function SearchVariable (const IdReg,IdRegEqu : AnsiString;IdTypeDonnee,id : longint) : TRegSynVariable;
  public
    constructor Create (AOwner : TRegSynListeVariete);
  end;

  TRegSynListeValeur = class(TObjectList)
  private
    function SearchValeur (ListeVariete : TRegSynListeVariete; idVariete : AnsiString; IdVariable : longint;const IdReg,IdRegEqu : AnsiString;IdTypeDonnee : longint) : TRegSynValeur; overload;
//    function SearchValeur (source : TRegSynValeur) : TRegSynValeur; overload;
  protected
//    function GetAsString : AnsiString;
  end;



type
  taTypeAnalyse = (taSyntheseRelatif,taSyntheseAbsolue,taAnalyse,taGenereDonneeReg,taGenereXML,taGenereInteraction,taExporteR,taExporteJSON);

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECREG50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
//    FIdRecord : longint;
    FCleAnnee : integer;
    FAnnee : AnsiString;
    FTypeRegroup : AnsiString;
    FDateRealisation : TDate;
    FVerifieDonnee : Boolean;
    FVerifieNiveau : Boolean;
    FUtiliseCodeNiveau : Boolean;
//    FIdProtocole : longint;
    FIdentobjtoc : AnsiString;
//    FDescription : AnsiString;
    FGenereDonneeReg : boolean;
    FDonneeReg : TCtnMemoField;
    FIdAuteur : longint;
    FIdentObjEqu : AnsiString;
    FSynthese : boolean;
    fCommentaire : TCtnMemoField;
    fGestionTemoinAuto : boolean;
    fGestionTemoinAjout : boolean;
    FIdTypeAnalyse : longint;
    FIdTypeAcces : longint;
    FIdTypeEdition : longint;
    fForceRecalcul : boolean;
    fAnalyseStatistique : Boolean;
    fPonderation : Boolean;
    fStockage : Boolean;
    procedure SetIdentObj (value : AnsiString);
    procedure SetStockage (value : boolean);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property Annee : AnsiString read FAnnee write FAnnee;
    Property TypeRegroup : AnsiString read FTypeRegroup write FTypeRegroup;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property VerifieDonnee : Boolean read FVerifieDonnee write FVerifieDonnee;
    Property VerifieNiveau : Boolean read FVerifieNiveau write FVerifieNiveau;
    Property UtiliseCodeNiveau : Boolean read FUtiliseCodeNiveau write FUtiliseCodeNiveau;
//    Property IdProtocole : longint read FIdProtocole write FIdProtocole;
    Property Identobjtoc : AnsiString read FIdentobjtoc write FIdentobjtoc;
//    Property Description : AnsiString read FDescription write FDescription;
    Property GenereDonneeReg : boolean read FGenereDonneeReg write FGenereDonneeReg;
    Property DonneeReg : TCtnMemoField read FDonneeReg write FDonneeReg;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdentObjEqu : AnsiString read FIdentObjEqu write fIdentObjEqu;
    Property Synthese : boolean read FSynthese write FSynthese;
    Property Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
    property GestionTemoinAuto : boolean read fGestionTemoinAuto write fGestionTemoinAuto;
    property GestionTemoinAjout : boolean read fGestionTemoinAjout write fGestionTemoinAjout;
    Property IdTypeAnalyse : longint read FIdTypeAnalyse write FIdTypeAnalyse;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property IdTypeEdition : longint read FIdTypeEdition write FIdTypeEdition;
    Property ForceRecalcul : boolean read FforceRecalcul write FforceRecalcul;
    Property AnalyseStatistique : boolean read fAnalyseStatistique write fAnalyseStatistique;
    Property Ponderation : boolean read fPonderation write fPonderation;
    Property Stockage : boolean read fStockage write setStockage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property _03_Annee : AnsiString read FAnnee write FAnnee;
    Property _04_TypeRegroup : AnsiString read FTypeRegroup write FTypeRegroup;
    Property _05_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _06_VerifieDonnee : Boolean read FVerifieDonnee write FVerifieDonnee;
    Property _07_VerifieNiveau : Boolean read FVerifieNiveau write FVerifieNiveau;
    Property _08_UtiliseCodeNiveau : Boolean read FUtiliseCodeNiveau write FUtiliseCodeNiveau;
    Property _09_Identobjtoc : AnsiString read FIdentobjtoc write FIdentobjtoc;
//    Property _09_IdProtocole : longint read FIdProtocole write FIdProtocole;
//    Property _10_Description : AnsiString read FDescription write FDescription;
    Property _11_GenereDonneeReg : boolean read FGenereDonneeReg write FGenereDonneeReg;
    Property _12_DonneeReg : TCtnMemoField read FDonneeReg write FDonneeReg;
    Property _13_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _14_IdentObjEqu : AnsiString read FIdentObjEqu write fIdentObjEqu;
    Property _15_Synthese : boolean read FSynthese write FSynthese;
    Property _16_Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
    property _17_GestionTemoinAuto : boolean read fGestionTemoinAuto write fGestionTemoinAuto;
    property _18_GestionTemoinAjout : boolean read fGestionTemoinAjout write fGestionTemoinAjout;
    Property _20_IdTypeAnalyse : longint read FIdTypeAnalyse write FIdTypeAnalyse;
    Property _22_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _24_IdTypeEdition : longint read FIdTypeEdition write FIdTypeEdition;
    Property _25_ForceRecalcul : boolean read FforceRecalcul write FforceRecalcul;
    Property _30_AnalyseStatistique : boolean read fAnalyseStatistique write fAnalyseStatistique;
    Property _36_Ponderation : boolean read fPonderation write fPonderation;
    Property _38_Stockage : boolean read fStockage write setStockage;
  private
    {Regroupement}
{$ifdef AppliHector}
    _REG : TCtnDefEssai;
{$endif}
    FList : TStringList;

    {Tableau de régression}
    TREGRES : PTabRegression;

    {Plus petit nombre de niveaux}
    MINNiveau : integer; //byte;
    MAXNiveau : integer;//byte;
//    ESSAIREF : integer;//byte;

    MAXDonnees : integer;//byte;
    MINDonnees : integer;//byte;
    TotalPonderation : Double;

    {Stockage des termes généraux ou totaux}
    SOMG        : real;
    MOYG        : real;
    SOMGC       : real;
    TCG         : real;
    DDLTOT      : word;
    DONMQ       : byte;
    SCETOT      : real;

    {Stockage des résiduelles}
    SCERE       : real;
    DDLRE       : word;
    VRE : real;
{$ifndef UseSoapOnly}
{$ifndef HectorLib}
    MadSynEssai : TMADClotureEssai;
{$endif}
{$endif}
    // Stockage du regroupement en xml
    function GetStockageEssai (index : integer) : TCustCtnHecIde50;
    procedure SetStockageEssai (index : integer; Value : TCustCtnHecIde50);
    procedure AfficheRegression (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
      {-Edite les coefficients de régression}
    procedure AfficheSpearman (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
    procedure AfficheDistanceReg (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
      {-Edite les distances euclidiennes}
{$ifdef AppliHector}
    function GetEssai (index : integer) : TCtnDefEssai;
    function AfficheAnalyseReg (E : TCtnDefEssai; NoD : byte; TableAff : TAfficheur;Analyse : taTypeAnalyse; AffGenEnv : boolean) : boolean;
      {-Edite l'analyse de la donnée du regroupement}
{$endif}
    function AnalyseDonneeRegroupement (NoD : integer; NoEssai : integer; ValeurAbs : boolean; Analyse : taTypeAnalyse) : boolean;
      {-Calcule les stat d'une donnée de la synthese}
      {-Et rempli le tableau de moyenne}
    function EditeSyntheseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse) : boolean;
      {-Edite l'analyse du regroupement}
    function EditeAnalyseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse; AffGenEnv : boolean): boolean;
      {-Edite l'analyse du regroupement}
    procedure SauveFichierReg (L : TMasterCtnHEcTyp50; NoD : integer);
    function SaveAsXML (L : TMasterCtnHecTyp50; NoD : integer) : AnsiString;
    function SaveAsDataframe (L : TMasterCtnHecTyp50; NoD : integer) : AnsiString;
    function ListeEssais: AnsiString;
  public
    MAXEssai : integer;
    xml : AnsiString;
    TableauSynthese : TRegSynListeVariete;
    procedure AnalyseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse; AffGenEnv : boolean);
     {-Analyse la table de regroupement}
    property StockageEssai [index : integer] : TCustCtnHecIde50 read GetStockageEssai write SetStockageEssai;
    procedure GetVecteurEssais (vect : TStringList);
    procedure GetVecteurEssais2 (vect : TStringList);
    function GetListeEssaisAsString : AnsiString;
    procedure ResetIdentobj;
    procedure RecalculPonderation (calculRatio : Boolean);
  end;


  (* Classe composant *)
type
  TCtnHECREG50 = class(TCustCtnHECREG50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHECREGSYN = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
//    FIdRecord : longint;
    FCleAnnee : integer;
    FAnnee : AnsiString;
    FDateRealisation : TDate;
    FDescription : AnsiString;
    FDonneeSyn : TCtnMemoField;
    FIdAuteur : longint;
    fCommentaire : TCtnMemoField;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property Annee : AnsiString read FAnnee write FAnnee;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property Description : AnsiString read FDescription write FDescription;
    Property DonneeSyn : TCtnMemoField read FDonneeSyn write FDonneeSyn;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property _03_Annee : AnsiString read FAnnee write FAnnee;
    Property _05_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _10_Description : AnsiString read FDescription write FDescription;
    Property _12_DonneeSyn : TCtnMemoField read FDonneeSyn write FDonneeSyn;
    Property _13_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _16_Commentaire : TCtnMemoField read FCommentaire write FCommentaire;
  private
  end;


  (* Classe composant *)
type
  TCtnHECREGSYN = class(TCustCtnHECREGSYN)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCustCtnHECREGSYNDET = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObj : integer;
//    FIdRecord : longint;
    FIdentObjReg : AnsiString;
    procedure SetIdentObj (value : AnsiString);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObj : longint read FIdObj write FIdObj;
//    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdentObjReg : AnsiString read FIdentObjReg write FIdentObjReg;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObj : longint read FIdObj write FIdObj;
//    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_IdentObjReg : AnsiString read FIdentObjReg write FIdentObjReg;
  private
  end;


  (* Classe composant *)
type
  TCtnHECREGSYNDET = class(TCustCtnHECREGSYNDET)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

procedure Register;

implementation

uses
  CtnConsts,UMessagesDialogs,Constantes,CtnDBTools,CtnSysTools,IDDictios,
  CtnHecVen50Lib,CtnHecTob50Lib,Clipbrd,ControlTools,CtnHecLis50Lib,
  ObjetsStatutLib,
{$ifndef HectorLib}
{$ifdef AppliHector}
  sdl_Matrix,udlgAMMI,
  Sdl_Datatable,CtnDataTable,
{$endif}
{$endif}
  ObjetsStat1Lib,CtnHecNiv50Lib,IniFiles;

constructor TCustCtnHECREG50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

destructor TCustCtnHECREG50.Destroy;
begin
  if Assigned (FList) then
     Flist.Free;
{$ifndef UseSoapOnly}
{$ifndef HectorLib}
  if Assigned (MadSynEssai) then
     MadSynEssai.Free;
{$endif}
{$endif}

  inherited Destroy;
end;

procedure TCustCtnHECREG50.RecalculPonderation (calculRatio : Boolean);
var
  i : Integer;
  o : TCustCtnHECIDE50;
  NbEssai : Integer;
  TotalPonderation : Double;

begin
  NbEssai := 0;
  TotalPonderation := 0;
  for i := 0 to CountElement-1 do
  begin
    o := TCustCtnHECIDE50 (ObjectItems[i]);
    if o.Regroupe then
       begin
         inc (NbEssai);
         if calculRatio then
            TotalPonderation := TotalPonderation+o.Poids
          else
            TotalPonderation := TotalPonderation+o.ratio;
       end;
  end;

  for i := 0 to CountElement-1 do
  begin
    o := TCustCtnHECIDE50 (ObjectItems[i]);
    if o.Regroupe then
       begin
         if calculRatio then
            begin
              if TotalPonderation <> 0 then
                 o.Ratio := o.Poids*(nbEssai/TotalPonderation)
                else
                 o.poids := 1;
            end
          else
            begin
              if TotalPonderation <> 0 then
                 o.Poids := o.Ratio*(nbEssai/TotalPonderation)
                else
                 o.poids := 1;
            end;
       end;
  end;
end;

procedure TCustCtnHECREG50.ResetIdentobj;
begin
  setAllFieldValue('identobj',self.identobj);
//  setAllFieldValue('idrecord',0);
end;

class procedure TCustCtnHECREG50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := FALSE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code regroupement';
     EditMask := '00000LL\@;1; ';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('identobjequ') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Fusionne le regroupement avec';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=80;
   end;
   with FieldInfoByName ('CleAnnee') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('TypeRegroup') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de regroupement';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date réalisation';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('VerifieDonnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Vérifier Choix des données';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('forcerecalcul') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Recalcule toutes les données';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeAcces') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''accès (visible par)';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeEdition') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''édition (modifiable par)';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('VerifieNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Vérifier choix des Niveaux';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('UtiliseCodeNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Regrouper avec les codes objets';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Commentaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('GenereDonneeReg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Génére les données de regroupement';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('synthese') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Utilisable dans une synthèse';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('analyseStatistique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Analyse statistique du regroupement';
     EditMask := '';
     Visible := False;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('idtypeanalyse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de l''analyse statistique';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAnalyseRegroupement;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('DonneeReg') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('Idauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('GestionTemoinAuto') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Gestion automatique de l''export des témoins';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('GestionTemoinAjout') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ajoute les témoins dans l''export des données';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     ChildLinkEnabled := 'GestionTemoinAuto';
     DisplayValues := '';
   end;
   with FieldInfoByName ('ponderation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Calcule le regroupement en pondérant les essais';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     ChildLinkEnabled := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('stockage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Stockage des données calculées du regroupement';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     ChildLinkEnabled := '';
     DisplayValues := '';
   end;
end;

procedure TCustCtnHECREG50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECREG50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECREG50.SetStockage (value : boolean);
begin
  if Value <> fStockage then Modified := true;
  fStockage := value;
end;

{$ifdef AppliHector}
function TCustCtnHECREG50.GetEssai (index : integer) : TCtnDefEssai;
begin
  Result := GetStockageEssai (index).BDEF;
end;
{$endif}

function TCustCtnHECREG50.GetStockageEssai (index : integer) : TCustCtnHecIde50;
begin
  Result := ObjectItems [index-1] as TCustCtnHecIde50;
end;

procedure TCustCtnHECREG50.SetStockageEssai (index : integer; Value : TCustCtnHecIde50);
begin
end;

function TCustCtnHECREG50.ListeEssais: AnsiString;
var
  i : integer;
  o : TCustCtnHecIde50;

begin
  Result := '';
  for i := 0 to self.countElement-1 do
  begin
    o := ObjectItems [i] as TCustCtnHecIde50;
    if not o.Regroupe then continue;
    if Result = '' then
       Result := o.IdObjEssai
     else
       Result := Result+','+o.IdObjEssai;
  end;
end;

function TCtnHECREG50.GetTableName : String;
begin
  Result := 'HECREG50';
end;

function TCtnHECREG50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecREG50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecIde50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECREG50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREG50;
end;

procedure TCustCtnHECREG50.AfficheRegression (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
  {-Edite les coefficients de régression}
var
  ILIG : integer;//byte;
  JCOL : integer;//byte;
  KNIV : integer;//byte;
  LESS : integer;//byte;
  NDON          : word;
  MDON          : word;
  NbRepUtile    : integer; //byte;
  Ligne         : AnsiString;
  St            : AnsiString;
  TRDO          : TListeDonneeCalc;
  REGRE         : TRegression;
  TotBoucle     : word;
  Boucle        : word;

begin
{$ifdef UseWpTools}
  with TableAff, _REG,Description, Statistique do
  begin
    if MAXNiveau <=3 then Exit;
    NbRepUtile := _REG.NombreRepetitionsUtileDon (NoD);
    Boucle := 0;
    TotBoucle := ((NbRepUtile * NbRepUtile) - NbRepUtile) div 2;

    {Alloue le tableau de données pour la régression}
    AlloueTableauDonCalc (TRDO, (MAXNiveau * 2));

    {Edition des régressions}
    with L [NoD] do
    Ligne := 'Tableau de régression : '+
              Entete [1]+' '+Entete [2]+' '+
              Entete [3]+' '+Entete [4]+' ';

    Ecrit (Ligne);
    SautLigne;
//    EcritBordure (LgLigne);

    Ligne := ''+#9;
    for JCOL := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD,JCOL) then
       begin
         Ligne := Ligne+copy (StockageEssai [JCOL].IdObjEssai,3,5)+TAB;
       end;
    Ecrit (Ligne);

//    EcritBordure (LgLigne);
    for ILIG := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD, ILIG) then
       begin
         Ligne :=copy (StockageEssai [ILIG].IdObjEssai,3,5)+TAB;
         for JCOL := 1 to Repetitions do
         if _REG.GetRepetitionUtileDon (NoD, JCOL) then
            begin
              FillChar (REGRE, SizeOf (TRegression), #0);
              if ILIG = JCOL then
                 REGRE.COEF := 1
               else
              if ILIG > JCOL then
                 begin
                   {Chargement du tableau de calcul de régression}
                   TRDO.Vide;
                   for LESS := 1 to 2 do
                    for kniv := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
                    if _REG.NiveauUtileDon (NoD, FactEnCours,kniv) and
                       _REG.NiveauRegroupe (FactEnCours,kniv) then
//                   for KNIV := 1 to MAXNiveau do
                   begin
{Pas de déduction des niveaux inutiles}
                     NDON := (LESS - 1) * MAXNiveau + KNIV;

                     if LESS = 1 then
                        MDON := (JCOL - 1) * MAXNiveau + KNIV
                      else
                        MDON := (ILIG - 1) * MAXNiveau + KNIV;

                     TRDO [NDON].Valeur := _REG.Statistique.TDON [MDON].Valeur;

                     if LESS=1 then
                        REGRE.NBDON := REGRE.NBDON+1;
                   end;

//                   REGRE.NBDON := MAXNiveau;

                   {Affiche l'état des calculs}
                   if Boucle mod 5 = 0 then
                      begin
                        MessageTravPartiel ((Boucle / TotBoucle)*100);
                      end;
                   inc (Boucle);

                   if not CalculRegression (REGRE, TRDO) then
                      REGRE.COEF := 0;
                 end;


              if REGRE.COEF = 0 then
                 St := ''
               else
                 St := ValeurForm (3,REGRE.COEF);

              Ligne := Ligne + St+TAB;
         end;


      TableAff.Ecrit (Ligne);
    end;

//    TableAff.EcritBordure (LgLigne);
    TableAff.SautLigne;
    TableAff.SautLigne;

    {DeAlloue le tableau de données}
    DeAlloueTableauDonCalc (TRDO);

   end; {with}
{$endif}
end; {AfficheRegression}

procedure TCustCtnHECREG50.AfficheSpearman (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
  {-Edite les coefficients de régression}
var
  ILIG : integer;//byte;
  JCOL : integer;//byte;
  KNIV : integer;//byte;
  LESS : integer;//byte;
  NDON          : word;
  MDON          : word;
  NbRepUtile    : integer; //byte;
  Ligne         : AnsiString;
  St            : AnsiString;
  TRDO          : TListeDonneeCalc;
  REGRE         : TRegression;
  TotBoucle     : word;
  Boucle        : word;

begin
{$ifdef UseWpTools}
  with TableAff, _REG,Description, Statistique do
  begin
    if MAXNiveau <=3 then Exit;
    NbRepUtile := _REG.NombreRepetitionsUtileDon (NoD);
    Boucle := 0;
    TotBoucle := ((NbRepUtile * NbRepUtile) - NbRepUtile) div 2;

    {Alloue le tableau de données pour la régression}
    AlloueTableauDonCalc (TRDO, (MAXNiveau * 2));

    {Edition des régressions}
    with L [NoD] do
    Ligne := 'Tableau de test de rang Spearman : '+
              Entete [1]+' '+Entete [2]+' '+
              Entete [3]+' '+Entete [4]+' ';

    Ecrit (Ligne);
    SautLigne;
//    EcritBordure (LgLigne);

    Ligne := ''+#9;
    for JCOL := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD,JCOL) then
       begin
         Ligne := Ligne+copy (StockageEssai [JCOL].IdObjEssai,3,5)+TAB;
       end;
    Ecrit (Ligne);

//    EcritBordure (LgLigne);
    for ILIG := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD, ILIG) then
       begin
         Ligne :=copy (StockageEssai [ILIG].IdObjEssai,3,5)+TAB;
         for JCOL := 1 to Repetitions do
         if _REG.GetRepetitionUtileDon (NoD, JCOL) then
            begin
              FillChar (REGRE, SizeOf (TRegression), #0);
              if ILIG = JCOL then
                 REGRE.COEF := 1
               else
              if ILIG > JCOL then
                 begin
                   {Chargement du tableau de calcul de r‚gression}
                   TRDO.Vide;
                   for LESS := 1 to 2 do
                    for kniv := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
                    if _REG.NiveauUtileDon (NoD, FactEnCours,kniv) and
                       _REG.NiveauRegroupe (FactEnCours,kniv) then
//                   for KNIV := 1 to MAXNiveau do
                   begin
{Pas de déduction des niveaux inutiles}
                     NDON := (LESS - 1) * MAXNiveau + KNIV;

                     if LESS = 1 then
                        MDON := (JCOL - 1) * MAXNiveau + KNIV
                      else
                        MDON := (ILIG - 1) * MAXNiveau + KNIV;

                     TRDO [NDON].Valeur := _REG.Statistique.TDON [MDON].Valeur;

                     if LESS=1 then
                        REGRE.NBDON := REGRE.NBDON+1;
                   end;

//                   REGRE.NBDON := MAXNiveau;

                   {Affiche l'‚tat des calculs}
                   if Boucle mod 5 = 0 then
                      begin
                        MessageTravPartiel ((Boucle / TotBoucle)*100);
                      end;
                   inc (Boucle);

                   REGRE.COEF := CalculSpearmanRankCorr (REGRE.NbDon, TRDO);
                 end;


              if REGRE.COEF = 0 then
                 St := ''
               else
                 St := ValeurForm (3,REGRE.COEF);

              Ligne := Ligne + St+TAB;
         end;


      TableAff.Ecrit (Ligne);
    end;

//    TableAff.EcritBordure (LgLigne);
    TableAff.SautLigne;
    TableAff.SautLigne;

    {DeAlloue le tableau de données}
    DeAlloueTableauDonCalc (TRDO);

   end; {with}
{$endif}
end; {AfficheRegression}

procedure TCustCtnHECREG50.AfficheDistanceReg (L : TMasterCtnHecTyp50; NoD : byte; TableAff : TAfficheur);
  {-Edite les distances euclidiennes}
var
  ILIG          : integer;//byte;
  JCOL          : integer;//byte;
  KNIV          : integer;//byte;
  LESS          : integer;//byte;
  NDON          : word;
  MDON          : word;
  NbRepUtile    : integer;//byte;
  NbNiveauUtile : integer;//byte;
  Ligne         : AnsiString;
  St            : AnsiString;
  TRDO          : TListeDonneeCalc;
  Dist          : real;
  Boucle        : word;
  TotBoucle     : word;

begin
{$ifdef UseWpTools}
  with TableAff,_REG,Description,Statistique do
  begin
    NbRepUtile := _REG.NombreRepetitionsUtileDon (NoD);
    NbNiveauUtile := _REG.NombreNiveauxUtileDon (NoD, FactEnCours);

    {Calcul des distances euclidiennes entre colonnes}
    Boucle := 0;
    TotBoucle := ((NbRepUtile * NbRepUtile) - NbRepUtile) div 2;

    {Alloue le tableau de données pour les distance}
    if not AlloueTableauDonCalc (TRDO, (MAXNiveau * 2)) then exit;

    {Edition des distances euclidiennes}
    with L [NoD] do
      Ligne := 'Tableau de distance entre colonnes : '+
              Entete [1]+' '+Entete [2]+' '+
              Entete [3]+' '+Entete [4]+' ';

    Ecrit (Ligne);
    SautLigne;
//    EcritBordure (LgLigne);

    Ligne := TAB;
    for JCOL := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD,JCOL) then
       begin
         Ligne := Ligne + copy (StockageEssai [JCOL].IdObjEssai,3,5)+TAB;
       end;
    Ecrit (Ligne);

//    EcritBordure (LgLigne);
    for ILIG := 1 to Repetitions do
    if _REG.GetRepetitionUtileDon (NoD, ILIG) then
       begin
         Ligne := copy (StockageEssai [ILIG].IdObjEssai,3,5)+TAB;
         for JCOL := 1 to Repetitions do
         if _REG.GetRepetitionUtileDon (NoD, JCOL) then
            begin
              Dist := 0.0;
              if ILIG = JCOL then
                 Dist := 0.0
               else
              if ILIG > JCOL then
                 begin
                   {Chargement du tableau de calcul de distance}
                   TRDO.Vide;
                   for LESS := 1 to 2 do
                    for kniv := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
                    if _REG.NiveauUtileDon (NoD, FactEnCours,kniv) and
                       _REG.NiveauRegroupe (FactEnCours,kniv) then
//                   for KNIV := 1 to MAXNiveau do
                   begin
{Pas de déduction des niveaux inutiles}

                     NDON := (LESS - 1) * MAXNiveau + KNIV;

                     if LESS = 1 then
//                        MDON := (JCOL - 1) * MAXNiveau + KNIV
                        MDON := JCOL
                      else
//                        MDON := (ILIG - 1) * MAXNiveau + KNIV;
                        MDON := ILIG;

                     TRDO [NDON].Valeur := 100 *
//                           REG.Statistique.TABRES [MDON].Valeur
                           _REG.Statistique.MatRES [mdon,kniv]
                         / _REG.Statistique.MOYG;

                   end;

                   {Affiche l'état des calculs}
                   if Boucle mod 10 = 0 then
                      begin
                        MessageTravPartiel ((Boucle / TotBoucle)*100);
                      end;
                   inc (Boucle);

                   Dist := CalculDistance (_REG.NombreNiveauxFacteur (FactEnCours), TRDO);

                 end;


              if Dist = 0 then
                 St := ''
               else
                 begin
                   if NbNiveauUtile <> 0 then
                      Dist := 100 * Dist / NbNiveauUtile;
                   St := ValeurForm (3,Dist);
                 end;
              Ligne := Ligne + St+TAB;
         end;


      Ecrit (Ligne);
    end;


//    EcritBordure (LgLigne);
    SautLigne;
    SautLigne;

    {DeAlloue le tableau de données}
    DeAlloueTableauDonCalc (TRDO);



    {Calcul des distances euclidiennes entre lignes}
    Boucle := 0;
    TotBoucle := ((NbNiveauUtile * NbNiveauUtile) - NbNiveauUtile) div 2;

    {Alloue le tableau de données pour les distance}
    if not AlloueTableauDonCalc (TRDO, (MAXEssai * 2)) then
       begin
         exit;
       end;

    {Edition des distances euclidiennes}
    with L [NoD] do
      Ligne := 'Tableau de distance entre lignes : '+
              Entete [1]+' '+Entete [2]+' '+
              Entete [3]+' '+ Entete [4]+' ';

    Ecrit (Ligne);

    SautLigne;

//    EcritBordure (LgLigne);


    Ligne := ''+#9;
    for JCOL := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
    if _REG.NiveauUtileDon (NoD, FactEnCours,JCOL) and
       _REG.NiveauRegroupe (FactEnCours,JCOL) then
       begin
         Ligne := Ligne + ValeurForm (0,JCOL)+TAB;
       end;
    Ecrit (Ligne);



//    EcritBordure (LgLigne);
    for ILIG := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
    if _REG.NiveauUtileDon (NoD, FactEnCours, ILIG) and
       _REG.NiveauRegroupe (FactEnCours, ILIG) then
       begin
         Ligne := ValeurForm (0,ILIG)+TAB;
         for JCOL := 1 to _REG.NombreNiveauxFacteur (FactEnCours) do
         if _REG.NiveauUtileDon (NoD, FactEnCours, JCOL) and
            _REG.NiveauRegroupe (FactEnCours, JCOL) then
            begin
              Dist := 0.0;
              if ILIG = JCOL then
                 Dist := 0.0
               else
              if ILIG > JCOL then
                 begin
                   {Chargement du tableau de calcul de distance}
                   TRDO.Vide;
                   for LESS := 1 to 2 do
                   for KNIV := 1 to MAXEssai do
                   begin
                     NDON := (LESS - 1) * MAXEssai + KNIV;

                     if LESS = 1 then
//                        MDON := JCOL + MAXNiveau * (KNIV-1)
                        MDON := JCOL
                      else
//                        MDON := ILIG + MAXNiveau * (KNIV-1);
                        MDON := ILIG;

                     TRDO[NDON].Valeur := 100 *
//                           REG.Statistique.TABRES [MDON].Valeur
                           _REG.Statistique.MatRES [mdon,kniv]
                         / _REG.Statistique.MOYG;

                   end;

                   {Affiche l'état des calculs}
                   if Boucle mod 10 = 0 then
                      begin
                        MessageTravPartiel ((Boucle / TotBoucle)*100);
                      end;
                   inc (Boucle);

                   Dist := CalculDistance (MAXEssai, TRDO);
                 end;


              if Dist = 0 then
                 St := ''
               else
                 begin
                   if NbRepUtile <> 0 then
                      Dist := 100 * Dist / NbRepUtile;

//                   St := Form ('#####.#',Dist);
                     St := ValeurForm (1,Dist)

                 end;

              Ligne := Ligne + St+TAB;
         end;

      Ecrit (Ligne);
    end;

//    EcritBordure (LgLigne);
    SautLigne;
    SautLigne;

    {DeAlloue le tableau de données}
    DeAlloueTableauDonCalc (TRDO);

  end; {with}
{$endif}
end; {AfficheDistanceReg}

function TCustCtnHECREG50.AnalyseDonneeRegroupement (NoD : integer; NoEssai : integer; ValeurAbs : boolean; Analyse : taTypeAnalyse) : boolean;
  {-Calcule les stat d'une donnée de la synthese}
  {-Et remplit le tableau des moyennes}
var
  JLIG : integer;
  ILIG : integer;
  klig : integer;
  HDON : word;
  L : TMasterCtnHecTyp50;
  Ordre : integer;
  S : TCustCtnHecIDE50;
  typTmp : TCustCtnHecTyp50;
  nbdm : integer;
  vr : double;
  valdm : double;

{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef Hectorlib}
{$ifndef AppliItbNet}
function  coefPonderation : double;
begin
  Result := 1;
  if s.Poids <> 0 then
     Result := s.Poids
    else
     result := s.Ratio*(_REG.NombreRepetitionsUtileDon(0)/TotalPonderation);
end;
{$endif}
{$endif}
{$endif}
{$endif}

begin
  Result := false;

{$ifdef AppliHector}
{$ifndef UseSoapOnly}
{$ifndef Hectorlib}
{$ifndef AppliItbNet}
  with StockageEssai [NoEssai].BDEF,Description,Facteurs [FactEnCours] do
  begin
    L := ListeTravail;
    _REG.Description.RepetitionsUtile [NoEssai] := true;
    TypTmp := L [NoD];
    S := StockageEssai [NoEssai];

(*
    MessageTravail (ids_CalcAnova);
    if TypTmp.idtypedonnee = 20 then
       begin
         nbdm := MaxDonneeManquante+1;
         Result := false
       end
     else
*)
    // chargement de la donnée depuis la base de donnée
    if not fForceRecalcul then

    if MadSynEssai.chargeDonnee (S.BDEF.IdentObj,TypTmp.IdRecord,TypTmp.IdTypeDonnee,1) then
       begin
         S.IdObjEssai := S.BDEF.IdentObj;
         try
         with MadSynEssai do
         begin
           S.MOYG := QSYN.fieldByName('moygenerale').AsFloat;
           if Ponderation then
              S.MOYG := s.moyg*coefPonderation;

           S.PRF := QSYN.fieldByName('risque').AsFloat;
           S.VF := sqr (QSYN.fieldByName('ecarttype').AsFloat);
           S.DDLF := NombreNiveau-1;
           S.VRE := sqr (QSYN.fieldByName('ecarttype').AsFloat);
           S.DDLRE := QSYN.fieldByName('ddlre').AsInteger;
           if s.ddlre = 0 then
              S.DDLRE := (description.Repetitions-1)-S.DDLF;
(*
      S.SCETOT := SCETOT;
      S.DDLTOT := DDLTOT;
      S.DDLPOND := 1;
      S.SCERE := SCERE;

      S.SCEF := SCEF;
*)

           {Transfert des moyennes dans le tableau de synthése}
           nbDM := 0;
           ValDM := TypTmp.ValeurDonneeManquante;
           Ordre := L.OrdreEdition [NoD];
           if Ordre > _REG.TableauEssai.NombreElemDonnee then
              _REG.TableauEssai.AjouteElemDonnee (Ordre,valDM);


           for JLIG := 1 to NombreNiveau do
           begin
             ILIG := GetCorresNiveauFacteur (FactEnCours, JLIG);
             if ILIG <> 0 then
                begin
                  try
                    // A vérifier ... Doit rechercher le numero de niveau initial de l'essai
                    // et non le numéro de niveau des niveau communs du regroupement
                    klig := S.BDEF.GetIdObjNiveauFromCodeNiveauFacteur (FactEnCours,_REG.CodeNiveauFacteur (FactEnCours,ilig));
                    if MadSynEssai.QMOY.Locate('idobjniveau',klig,[]) then
                       begin
                         if GetRegroupeNiveauFacteur (FactEnCours,JLIG) then
                            begin
                              if ValeurAbs then
                                 vr := MadSynEssai.qmoy.fieldbyname('valeur').asfloat
                               else
                                 vr := MadSynEssai.qmoy.fieldbyname('valeurtemoin').asfloat;

                              // pondération des valeurs des moyennes de chaque donnée pour chaque essais
                              if  (vr <> valdm) and Ponderation then
                                 vr := vr*coefPonderation;

                              if vr = valdm then
                                 inc(nbdm);

                              if nbdm > NombreMaxDonneeManquante (NoD) then
                                 break;
                              _REG.TableauEssai.AtLC (ILIG,NoEssai).ValDonnees [Ordre] := vr;
                            end;
                       end
                     else
                       begin
                         if s.bdef.NiveauUtileDon (NoD,FactEncours,Ilig) then
                            begin
                               nbdm := NombreMaxDonneeManquante (noD)+1;
                               Break;
                            end;
                       end;
                  except
                  end;
                end
              else
                begin
                  MessageErreur (ids_ErrCorresRegroup+ ' Essai '+StockageEssai [NoEssai].IdentObj);
                  StockageEssai [NoEssai].Regroupe := false;
                  _REG.Description.RepetitionsUtile [NoEssai] := false;
                  Result := false;
                  Break;
                end;
           end;
         end;
         except
           Result := false;
         end;
         if nbdm > NombreMaxDonneeManquante (NoD) then
            Result := false
          else
            Result := true;
       end;

     // pas de donnée stockées : calcul de l'essai
     if not Result then
       with  TStatDispBase (Statistique), ListeFacts [FactEnCours] do
       begin
(*
         L := ListeTravail;
         REG.Description.SetRepetitionsUtile (NoEssai,true);
*)

         {Calcul analyse de variance}
         MessageTravail (ids_CalcAnova);

         {Vérifie le dispositif}
         if not VerifieDispositif (NoD) then
            begin
              StockageEssai [NoEssai].Regroupe := false;
              _REG.Description.RepetitionsUtile [NoEssai] := false;
              Result := true;
              exit;
            end;

         Statistique.SetDonneeEnCours (NoD,L [NoD].CalculeStatistique);
         if not Statistique.CalculeAnalyse then
            begin
              StockageEssai [NoEssai].Regroupe := false;
              _REG.Description.RepetitionsUtile [NoEssai] := false;
              Result := true;
              exit;
            end;

         // Enregistre les données de l'analyse dans la synthèse
         if AlloueTableauSynthese (nod,false) then
            begin
              FactEnCours := 1;
              DetruitAnalyseDonnee(ListeTravail [nod].IdRecord,ListeTravail [nod].IdTypeDonnee,nod,FactEnCours);
              if not EditeDonneeSynthese (nod, 1) then
               ;
              SauveTableauSynthese (ListeTravail [nod].IdRecord,ListeTravail [nod].IdTypeDonnee,nod);

              DeAlloueTableauSynthese;
            end;


         MessageTravail ('Transfert des données à regrouper');

         S.IdObjEssai := S.BDEF.IdentObj;

         S.MOYG := MOYG;
         if Ponderation then
            S.MOYG := s.moyg*coefPonderation;

         S.SCETOT := SCETOT;
         S.DDLTOT := DDLTOT;
         S.DDLPOND := 1;
         S.SCERE := SCERE;
         S.DDLRE := DDLRE;
         S.VRE := VRE;

         S.SCEF := SCEF;
         S.DDLF := DDLF;
         S.VF := VF;
         S.PRF := PRF;

         {Transfert des moyennes dans le tableau de synthése}
         Ordre := L.OrdreEdition [NoD];
         if Ordre > _REG.TableauEssai.NombreElemDonnee then
            _REG.TableauEssai.AjouteElemDonnee (Ordre,l[nod].ValeurDonneeManquante);

         for JLIG := 1 to NombreNiveau do
         begin
           ILIG := GetCorresNiveauFacteur (FactEnCours, JLIG);
           if ILIG <> 0 then
              begin
                try
                  if GetRegroupeNiveauFacteur (FactEnCours,JLIG) then
                     begin
                       if valeurabs then
                          vr := MOYF [JLIG].Valeur
                        else
                          vr := MOYF [JLIG].ValeurTemoin;

                       // pondération des valeurs des moyennes de chaque donnée pour chaque essais
                       if  (vr <> valdm) and Ponderation then
                           vr := vr*coefPonderation;

                       _REG.TableauEssai.AtLC (ILIG,NoEssai).ValDonnees [Ordre] := vr;
                     end;
                except
                end;
              end
            else
              begin
                MessageErreur (ids_ErrCorresRegroup+ ' Essai '+StockageEssai [NoEssai].IdentObj);
                StockageEssai [NoEssai].Regroupe := false;
                _REG.Description.RepetitionsUtile [NoEssai] := false;
                Result := true;
                Break;
              end;
         end;
       end;
  end; {with}
{$endif}
{$endif}
{$endif}
{$endif}
  Result := true;
end; {AnalyseDonneeRegroupement}

{$ifdef AppliHector}
function TCustCtnHECREG50.AfficheAnalyseReg (E : TCtnDefEssai; NoD : byte; TableAff : TAfficheur;Analyse : taTypeAnalyse; AffGenEnv : boolean) : boolean;
  {-Edite l'analyse de la donnée du regroupement}
var
  KFACT : byte;
  NDON : word;
  Ligne : AnsiString;
  NbRepUtile : integer;
  FCalc : real;
  L : TMasterCtnHectyp50;

begin
  Result := false;
{$ifdef UseWpTools}
  with E,Description,
       Statistique do
  begin
    L := ListeTravail;

    E.FactEnCours := 1;
    NbRepUtile := E.NombreRepetitionsUtileDon (NoD);
    if l[NoD] = nil then exit;

    with L [NoD] do
      MessageTravail ('Regroupement '
                          + Entete [1]+' '
                          + Entete [2]+' '
                          + Entete [3]+' '
                          + Entete [4]+' '
                          + UniteCalcul);


    {Affichage du titre du rapport}
    MessageTravail ('Edition du rapport');

    with TableAff do
    begin
      EcritBordure (80);
      Ecrit  ('Institut technique de la betterave ');

//      EcritBordure (80);
      Ecrit (Annee+TAB+Copy (IdentObj,3,5)+TAB+
           'Date édition : '+DateToDateString (FDATE,Today));
      Ecrit (TypeRegroup);

         begin
           SautLigne;
           Ecrit (' Commentaires regroupement ');
//           EcritBordure (65);
(*
           AfficheChampMemo (@Texte);
*)
           Ecrit ('');
         end;

//      EcritBordure (80);
      SautLigne;
    end;

    {Calcul Statistique}
    MessageTravail (ids_CalcAnova);
    Statistique.SetDonneeEnCours (NoD,L [NoD].CalculeStatistique);
    TStatDispRegroupBloc (Statistique).SetRegroupParent (self);
    MessageTravailL (3,'Analyse du regroupement ');

    if Statistique.AfficheAnalyse then     // fait l'analyse statistique et prépare le tableau
       begin
         if Analyse <> taGenereInteraction then
            begin
              if AffGenEnv then
                 begin
//                   TStatDispRegroupBloc (Statistique).AfficheClassification;
//                   TStatDispRegroupBloc (Statistique).AfficheClassificationResidus;
                 end;
//              AfficheRegression (L,NoD, TableAff);
              AfficheSpearman(L,NoD, TableAff);
(*
              if (InformationRapport.EditionResidu and  L [NoD].CalculeStatistique) then
                 begin
                   MessageTravail (' Calcul de la matrice des distances ');
                   AfficheDistanceReg (L,NoD,TableAff);
                 end;
*)
              TStatDispRegroupBloc (Statistique).AfficheAnalyseInteraction;
            end;
        {Saut de page}
        TableAff.SautPage;
      end;
   end; {with}
{$endif}
  Result := true;
end; {AfficheAnalyseReg}
{$endif}

function TCustCtnHECREG50.EditeAnalyseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse; AffGenEnv : boolean): boolean;
  {-Edite l'analyse du regroupement}
var
  KFACT      : word;
  JDON       : word;
  ISEL       : word;
  NUM        : word;
  DCLA       : word;
  ILIG       : word;
  JIND       : word;
  LESS       : word;
  NumDEssai  : word;
  COMPT      : word;
  NbRepUtile : word;
  TableAff   : TAfficheur;
  DonneeEnCours : word;
  ListeControleDonnee : TMasterCtnHecTyp50;
  ListeControleNiveau : TCustCtnHecNIV50;
  EssaiRef : AnsiString;
  s : AnsiString;
{$ifdef AppliHector}
  mat : TMatrix;
  df : TCtnDataTable;
  dfGen : TCtnDataTable;
  dfEnv : TCtnDataTable;
{$endif}
  lig,col : integer;
  NomLignes,NomColonnes : TStringList;
  i : integer;
  ValAbs : boolean;
  fAnnee : AnsiString;
  oldForceRecalcul : boolean;

begin
{$ifdef AppliHector}
  Result := false;
  COMPT := 0;
  xml := '';
  ListecontroleDonnee := nil;
  ListecontroleNiveau := nil;

  {Initialise l'afficheur}
  TableAff := TAfficheur.Create (self);
  TableAff.ChangeMarges(1,1,2.5,2.5);

  if analyse = taExporteR then
     begin
       oldForceRecalcul := fForceRecalcul;
       fForceRecalcul := true;
     end;


  {Initialise la liste des données à regrouper}
  ValAbs := true;
  fannee := '';
  for LESS := 1 to MAXEssai do
  if StockageEssai [LESS].Regroupe then
     with StockageEssai [LESS] do
     begin
       if (fannee = '') then
          fannee := Annee
        else
          begin
            if fannee <> annee then
               valAbs := false;
            break;
          end;
     end;

  for LESS := 1 to MAXEssai do
  if StockageEssai [LESS].Regroupe then
     with StockageEssai [LESS] do
     begin
       MessageTravailL (3,'Vérification liste données essai ' + BDEF.IdentObj);
       BDEF.ChargeFicheImplantation;

       {Controle des liste de données}
       if VerifieDonnee then
          begin
            if ListeControleDonnee = nil then
               begin
                 ListeControleDonnee := BDEF.ListeTravail;
                 EssaiRef := BDEF.IdentObj;
               end;
            if not BDEF.ListeTravail.CompareRef (ListeControleDonnee) then
               begin
//                 MessageErreur (ids_10080+' '+EssaiRef+' ==> '+BDEF.IdentObj);
                 TableAff.Free;
                 LibereMessageTravail;
                 exit;
               end;
          end;

       MessageTravPartiel (100 * LESS / MaxEssai);
     end;

  {Verifie les liste de niveau}
  if VerifieNiveau then
     for LESS := 1 to MAXEssai do
       if StockageEssai [LESS].Regroupe then
          with StockageEssai [LESS] do
          for KFACT := 1 to BDEF.NombreFacteursControles do
          begin
            MessageTravailL (3,'Vérification liste des niveaux ' + BDEF.IdentObj);

            if ListeControleNiveau = nil then
               begin
                 ListeControleNiveau := _REG.Description.Facteurs [KFact].ListeNiveaux;
                 EssaiRef := _REG.IdentObj;
               end;

            if not UtiliseCodeNiveau then
               begin
//                 if not BDEF.Description.Facteurs [KFact].ListeNiveaux.CompareOrdreCodeObjet (ListeControleNiveau) then
                 if not BDEF.Description.Facteurs [KFact].ListeNiveaux.CompareOrdreCorresNiveau (ListeControleNiveau) then
                    begin
                      MessageErreur (ids_10079+' '+EssaiRef+' ==> '+BDEF.IdentObj);
                      TableAff.Free;
                      LibereMessageTravail;
                      exit;
                    end;
               end
             else
               begin
                 if not BDEF.Description.Facteurs [KFact].
                        ListeNiveaux.CompareContenuCodeObjet (ListeControleNiveau) then
                    begin
                      MessageErreur (ids_10081+' ==> '+BDEF.IdentObj);
                      TableAff.Free;
                      LibereMessageTravail;
                      exit;
                    end;
               end;

            MessageTravPartiel (100*LESS/MaxEssai);
          end;

   // Enregistre les données de l'analyse dans la synthèse
  _REG.FactEnCours := 1;
  if _REG.AlloueTableauSynthese (0,true) then;
  try

  for JDON := 1 to MAXDonnees do
  begin
    try
    for LESS := 1 to MAXEssai do
    if StockageEssai [LESS].Regroupe then
       with StockageEssai [LESS] do
       begin
         MessageTravailL (3,'Regroupement de l''essai ' + BDEF.IdentObj);
         NumDEssai := LESS;

         with BDEF.Description do
         begin
           for KFACT := 1 to BDEF.NombreFacteursReels do
           begin
// correction pour alpha plan 13/11/2006
(*
             if IntegerIsIn (BDEF.Description.IdDispositif,[IDDispAlphaPlan, IDDispAlphaPlanLatin]) then
                if kfact >1 then continue;
*)
             if Facteurs [KFACT].FacteurDispositif then Continue;
             _REG.InitTableauSynthese (jdon,true);


             BDEF.FactEnCours := KFACT;
(*
             for ISEL := 1 to BDEF.ListeTravail.CountElement do
              with BDEF.ListeTravail [BDEF.ListeTravail.GetSelIndex (ISEL)] do
                if (BDEF.ListeTravail.OrdreEdition (BDEF.ListeTravail.GetSelIndex (ISEL)) = JDON) then
*)
             isel := BDEF.ListeTravail.GetSelIndexFromOrdreEdition (jdon);
             if isel <> 0 then
//                with BDEF.ListeTravail [isel] do
                begin
//                     ILIG := BDEF.ListeTravail.GetSelIndex (ISEL);
                     ILIG := isel;
                     {Analyse de la donnée}
                     DonneeEnCours := BDEF.ListeTravail.OrdreEdition [ILIG];
                     NoListe := ILIG;

// bug                     BDEF.AlloueStatistique (TableAff,DonneeEnCours);
// Calcul des essais avec spatialisation ou non
{$ifndef UseSamm}
                     BDEF.Description.IdTypeAnalyse := 0;
{$endif}
                     BDEF.AlloueStatistique (TableAff,ilig);
                     {Calcul des statistiques d'une donnee}
                     if not AnalyseDonneeRegroupement (ILIG, LESS,valAbs,Analyse) then
                        begin
                          MessageErreur (ids_ErrCalcVar+ Trim (BDEF.ListeTravail.NomDonnee (ILIG)) +' '+BDEF.IdentObj);
                          BDEF.DeAlloueStatistique;
                          LibereMessageTravail;
                          exit;
                        end;

                     {Affiche le travail déjà réalisé}
                     MessageTravTotal ((100 * JDON * KFACT * LESS / (MAXDonnees * MAXEssai * 2)));

    if analyse = taExporteR then
       begin
         MessageTravail ('Exporte regroupement pour analyse multi-série');
         xml := xml+ Bdef.SaveMoyenneAsDataFrame (ilig);
       end;

                     BDEF.DeAlloueStatistique;
                end
              else
                begin
                  // Donnée non présente
                  MessageErreur ('Impossible de charger la donnée '+intTostr(jdon)+' de l''essai '+ BDEF.IdentObj);
                  _REG.Description.RepetitionsUtile [ilig] := false;
                  StockageEssai [LESS].Regroupe := false;
                end;

           end;
         end;

       end;
    except
      // Intercepte les erreur sur le regroupement d'une variable
    end;

  (*** AFFICHE LES RESULTATS ***)

    {Vérifie le dispositif}
    if not _REG.VerifieDispositif (JDON) then
       begin
         MessageErreur (SDispPasCorrect);
         TableAff.Free;
         LibereMessageTravail;
         exit;
       end;

    {Initialise la structure de données statistiques}
    if not _REG.AlloueStatistique (TableAff,ILIG) then
       begin
         MessageErreur ('Erreur de préparation du traitement statistique');
         TableAff.Free;
         LibereMessageTravail;
         exit;
       end;

    {Affiche le tableau de données}
    if Analyse in [taAnalyse] then
       AfficheAnalyseReg (_REG, JDON, TableAff,Analyse, AffGenEnv);

    with _reg do  // stockage des moyennes
    begin
//      if AlloueTableauSynthese (JDON,false) then
      if fStockage then
         begin
           FactEnCours := 1;
           DetruitAnalyseDonnee(ListeTravail [jDon].IdRecord,ListeTravail [jDon].IdTypeDonnee,jDon,factEnCours);
           if not EditeDonneeSynthese (jDon, jDon) then
               ;
           SauveTableauSynthese (ListeTravail [jDon].IdRecord,ListeTravail [jDon].IdTypeDonnee,jDon);
         end;
    end;

    {Réalise une sauvegarde des données du regroupement}
    {vers HECTOR 3}
    if (Analyse <> taGenereInteraction) and
       GenereDonneeReg then
       begin
         MessageTravail ('Sauve regroupement pour analyse multi-série');
         SauveFichierReg (_REG.ListeTravail, JDON);
       end;

    {Réalise une sauvegarde des données du regroupement}
    {vers HECTOR 3}
    if analyse = taGenereXML then
       begin
         MessageTravail ('Sauve regroupement pour analyse multi-série');
         s := SaveAsXML (_REG.ListeTravail, JDON);
         TableAff.Ecrit(s);
         xml := xml+ S;
       end;


(*
    if analyse = taExporteR then
       begin
         MessageTravail ('Exporte regroupement pour analyse multi-série');
         s := SaveAsDataFrame2 (REG.ListeTravail, JDON);
         xml := xml+ S+crlf;
       end;
*)

    if Analyse = taGenereInteraction then
       begin
{$ifdef AppliHector}
         df := TCtnDataTable.Create(nil);
         dfGen := TCtnDataTable.Create(nil);
         dfEnv := TCtnDataTable.Create(nil);
         try
           (_REG.Statistique as TStatDispRegroupBloc).CalculeAnalyseInteractionAMMI(df,dfGen,dfEnv);
           if ShowAMMI ('',df,dfgen,dfEnv) then
              break;


         finally
           dfEnv.Clear;
           dfGen.Clear;
           df.free;
         end;
{$endif}
       end;

    _REG.DeAlloueStatistique;
  end;
  finally
    _Reg.DeAlloueTableauSynthese;
  end;
   // Enregistre les données de l'analyse dans la synthèse


  if Analyse=taExporteR  then
     begin
        Clipboard.AsText := xml;
       ShowMessage ('Données dans le presse-papier');
     end;

  if Analyse in [taAnalyse] then
     TableAff.Visualise(Editeur);

  TableAff.Free;

  {Affiche les données}
  LibereMessageTravail;
{$endif}
  fForceRecalcul := oldForceRecalcul;
  Result := true;
end; {EditeAnalyseRegroupement}

function TCustCtnHECREG50.EditeSyntheseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse) : boolean;
 {-Edite l'analyse du regroupement}
var
  KFACT      : word;
  JDON       : word;
  ISEL       : word;
  NUM        : word;
  DCLA       : word;
  ILIG       : word;
  JIND       : word;
  LESS       : word;
  NumDEssai  : word;
  COMPT      : word;
  NbRepUtile : word;
  TableAff   : TAfficheur;
  DonneeEnCours : word;
  ListeControleDonnee : TMasterCtnHecTyp50;
  ListeControleNiveau : TCustCtnHecNiv50;
  EssaiRef : AnsiString;
  ValAbs : boolean;
  fAnnee : AnsiString;
  s : AnsiString;
  
begin
{$ifdef AppliHector}
  Result := false;
  COMPT := 0;
  xml := '';
  ListeControleDonnee := nil;
  ListeControleNiveau := nil;
  NumDEssai := 0;

  TableAff := TAfficheur.Create (Editeur);
  TableAff.ChangeMarges(1,1,2.5,2.5);
  if TableAff = nil then exit;

  {Initialise la liste des données à regrouper}
  ValAbs := true;
  fannee := '';
  for LESS := 1 to MAXEssai do
  if StockageEssai [LESS].Regroupe then
     with StockageEssai [LESS] do
     begin
       if (fannee = '') then
          fannee := Annee
        else
          begin
            if fannee <> annee then
               valAbs := false;
            break;
          end;
     end;

  if Analyse = taSyntheseAbsolue then
     ValAbs := True;

  for LESS := 1 to MAXEssai do
  if StockageEssai [LESS].Regroupe then
     with StockageEssai [LESS] do
     begin
       MessageTravailL (3,'Vérification liste données essai ' + BDEF.IdentObj);
       BDEF.ListeTravail.CreeDonneeCalculee (BDEF.Donnees,false);

       BDEF.ListeTravail.InitSelOrdre (StockageEssai [LESS].SelectionDonnees);

       {Controle des liste de données}
       if VerifieDonnee then
          begin
            {Utilise le premier essai comme référence}
            if ListeControleDonnee = nil then
               begin
                 ListeControleDonnee := BDEF.ListeTravail;
                 EssaiRef := BDEF.IdentObj;
               end;

            if not BDEF.ListeTravail.CompareRef (ListeControleDonnee) then
               begin
                 MessageErreur (ids_10080+' '+EssaiRef+' ==> '+BDEF.IdentObj);
                 TableAff.Free;
                 LibereMessageTravail;
                 exit;
               end;
          end;

       MessageTravPartiel (100*LESS/MaxEssai);
     end;

  {Verifie les listes de niveau}
  if VerifieNiveau then
     for LESS := 1 to MAXEssai do
       if StockageEssai [LESS].Regroupe then
          with StockageEssai [LESS] do
          for KFACT := 1 to BDEF.NombreFacteursControles do
          begin
            MessageTravailL (3,'Vérification liste des niveaux ' + BDEF.IdentObj);

            if ListeControleNiveau = nil then
               begin
                 ListeControleNiveau := _REG.Description.Facteurs [KFact].ListeNiveaux;
//                 EssaiRef := BDEF.IdentObj;
                 EssaiRef := _REG.IdentObj;
               end;

            if not UtiliseCodeNiveau then
               begin
//                 if not BDEF.Description.Facteurs [KFact].ListeNiveaux.CompareOrdreCodeObjet (ListeControleNiveau) then
                 if not BDEF.Description.Facteurs [KFact].ListeNiveaux.CompareOrdreCorresNiveau (ListeControleNiveau) then
                    begin
                      MessageErreur (ids_10079+' '+EssaiRef+' ==> '+BDEF.IdentObj);
                      TableAff.Free;
                      LibereMessageTravail;
                      exit;
                    end;
               end
             else
               begin
                 if not BDEF.Description.Facteurs [KFact].ListeNiveaux.CompareContenuCodeObjet (ListeControleNiveau) then
                    begin
                      MessageErreur (ids_10081+' ==> '+BDEF.IdentObj);
                      TableAff.Free;
                      LibereMessageTravail;
                      exit;
                    end;
               end;

            MessageTravPartiel (100*LESS/MaxEssai);
          end;

  for JDON := 1 to MAXDonnees do
  begin
    for LESS := 1 to MAXEssai do

    if StockageEssai [LESS].Regroupe then
       with StockageEssai [LESS] do
       begin
         MessageTravailL (3,'Regroupement de l''essai ' + BDEF.IdentObj);
         NumDEssai := LESS;

         with BDEF.Description do
         begin
           for KFACT := 1 to BDEF.NombreFacteursReels do
           begin
// correction pour alpha plan 13/11/2006
(*
             if IntegerIsIn (BDEF.Description.IdDispositif,[IDDispAlphaPlan, IDDispAlphaPlanLatin]) then
                if kfact >1 then continue;
*)
             if Facteurs [KFACT].FacteurDispositif then Continue;

             BDEF.FactEnCours := KFACT;
(*
             for ISEL := 1 to BDEF.ListeTravail.CountElement do
              with BDEF.ListeTravail [BDEF.ListeTravail.GetSelIndex (ISEL)] do
                if (BDEF.ListeTravail.OrdreEdition (BDEF.ListeTravail.GetSelIndex (ISEL)) = JDON) then
*)

             isel := BDEF.ListeTravail.GetSelIndexFromOrdreEdition (jdon);
             if isel <> 0 then
                with BDEF.ListeTravail [isel] do
                begin
//                     ILIG := BDEF.ListeTravail.GetSelIndex (ISEL);
                     ILIG := isel;
                     {Analyse de la donnée}
                     DonneeEnCours := BDEF.ListeTravail.OrdreEdition [ILIG];
                     NoListe := ILIG;

                     BDEF.AlloueStatistique (TableAff,ILIG);

                     {Calcul des statistiques d'une donnee}
                     if not AnalyseDonneeRegroupement (ILIG, LESS,valabs,analyse) then
                        begin
                          MessageErreur (ids_ErrCalcVar+ Trim (BDEF.ListeTravail.NomDonnee (ILIG)));
                          BDEF.DeAlloueStatistique;
                          LibereMessagetravail;
                          exit;
                        end;


                     {Affiche le travail déjà réalisé}
                     MessageTravTotal ((100 * JDON * KFACT * LESS / (MAXDonnees * MAXEssai * 2)));

                     BDEF.DeAlloueStatistique;
                end
              else
                begin
                  // Donnée non préseente
                  MessageErreur ('Impossible de charger la donnée '+intTostr(jdon)+' de l''essai '+ BDEF.IdentObj);
                  _REG.Description.RepetitionsUtile [ilig] := false;
                  StockageEssai [LESS].Regroupe := false;
                end;
           end;
         end;

       end;

  (*** AFFICHE LES RESULTATS ***)

    {Vérifie le dispositif}
    if not _REG.VerifieDispositif (MAXDonnees) then
       begin
         MessageErreur (SDispPasCorrect);
         TableAff.Free;
         LibereMessageTravail;
         exit;
       end;

(*
    if NumDEssai <> 0 then
       with REG.ListeTravail do
       begin
         LCreateAndAddCtnObject;
         with Items [CountElement] do
         begin
           CopyContentFrom (GetEssai (NumDEssai).ListeTravail [ILIG]);
           InternalCleDon := GetEssai (NumDEssai).ListeTravail [ILIG].OrdreEdition;
           RepUtile := -1; //INT64INIT; //LONGINIT;
           RepUtile2 := -1; //INT64INIT; //LONGINIT;
           CalculeDonnee := false;
         end;
         CreeDonneeBaseCalcul (Items [CountElement]);
         Items [CountElement].CalculDonnee.Insert (Items[CountElement]);
       end;
*)

  end;

  _REG.ListeTravail.SelectAll;
  if Analyse = taSyntheseAbsolue then
     _REG.InformationRapport.IndiceTableau :=False
   else
     _REG.InformationRapport.IndiceTableau :=true;

  MessageTravailL (2,'');
  MessageTravailL (3,'');

  if Analyse in [taSyntheseRelatif,taSyntheseAbsolue] then
     begin
       TableAff.Ecrit(GetListeEssaisAsString);

       _REG.EditeTableauSynthese (TYTexte, TableAff);
     end;

  {Affiche les données}
  LibereMessageTravail;

  if Analyse in [taSyntheseRelatif,taSyntheseAbsolue] then
     TableAff.Visualise (Editeur);

  TableAff.Free;
{$endif}
  Result := true;
end;

procedure TCustCtnHECREG50.GetVecteurEssais (vect : TStringList);
var
  i,less : integer;

begin
  Vect.Clear;
{$ifdef AppliHector}
  i := 0;
  for LESS := 1 to MAXEssai do
    if StockageEssai [LESS].Regroupe then
       with StockageEssai [LESS] do
       begin
         inc (i);
         Vect.Add (BDEF.Identobj);
       end;
{$endif}
end;

procedure TCustCtnHECREG50.GetVecteurEssais2 (vect : TStringList);
var
  i,less : integer;
  s : string;

begin
  Vect.Clear;
{$ifdef AppliHector}
  i := 0;
  for LESS := 1 to MAXEssai do
    if StockageEssai [LESS].Regroupe then
       with StockageEssai [LESS] do
       begin
         inc (i);
         s := copy(BDEF.FicheImplantation.LieuEssai,1,10);
         if s = '' then
            s := BDEF.Identobj;
         s := ReplaceStrStr(s,'''',' ');
         Vect.Add (LeftStr(BDEF.Identobj,2)+'-'+copy (BDEF.Identobj,6,2)+'.'+s);
       end;
{$endif}
end;

procedure TCustCtnHECREG50.SauveFichierReg (L : TMasterCtnHecTyp50; NoD : integer);
  {-Sauvegarde des données du regroupement}
  {-vers HECTOR 3}

var
  List : TStringList;
  FicRegroup : AnsiString;
  ILIG       : word;
  JCOL       : word;
  TypeDon    : longint;
  NbTem      : word;
  Titre      : AnsiString;
  NbEssai    : word;
  NbNiv      : word;
  PCOL       : word;
  NDON       : word;
  MoyTem     : double;
  CoefTem    : double;
  NBDEC      : word;
  Ligne      : AnsiString;
  CodeSerie  : AnsiString;
  ElimTem    : boolean;
  FIniSettings:TInifile;


begin
  Titre := '';
  Ligne := '';
{$ifdef AppliHector}
  NbEssai := _REG.NombreRepetitions;
  NbNiv :=   _REG.NombreNiveauxFacteur (_REG.FactEnCours);
  CodeSerie := copy (_REG.IdentObj,1,5);
  NbTem := _REG.NombreTemoin (_REG.FactEnCours, NoD);

  Case TypeDonnee (L [NoD].IdtypeDonnee) of
(*
        DonLeveeAspect,
        DonObsAspect,
        DonObsParas,
        DonObsSelect,
        DonObsEffi,
        DonObsInt,
        DonObsFreq,
        DonRecoltePopulation,
        DonRecolteObsAsp,
        DonObsPoidsPlantule,
        DonObsMonteeAGraine,
        DonRecolteAnaMat,
        DonRecolteAnaElem,

        DonRecolteFeuille,
        DonRecolteB2,
        DonRecolteN2,
        DonRecolteObsFourchage,
        DonRecolteObsSain,
        DonRecolteCatCalibre,
        DonRecolteCatSousDecollete,
        DonRecolteCatSurDecollete,
        DonRecolteCatCasse,
        DonRecolteTailleEchantillon,
        DonRecoltePhysio,
        DonRecolteObsMalade :
        DonLeveePopulation,
        DonLeveePrintempsPC,
        DonLeveePrintempsPLHA : {Levée printemps}
           TypeDon := L [NoD].IdtypeDonnee;
        DonLeveePopulation,
        DonLeveePrintempsPC,
        DonLeveePrintempsPLHA : {Levée printemps}
           TypeDon := 5;
        DonRecolteObsIndiceRhizomanie : {Indice Maladie}
           TypeDon := 12;
        DonRecolteRacineTerre   : {Tare racine + terre}
           TypeDon := L [NoD].IdtypeDonnee;
        DonRecolteRacine,
        DonRecolteRacineDecolletee : {Rendement racine}
           TypeDon := 1;
*)
        DonRecolteRacine,
        DonRecolteRacineDecolletee : {Rendement racine}
           TypeDon := ord (DonRecolteRacine);
        DonRecolteRichesse,
        DonRecolteTechnRichesse :
           TypeDon := ord (DonRecolteRichesse);
(*
        DonRecolteRichesse,
        DonRecolteTechnRichesse :
           TypeDon := 2;
        DonRecolteRendSucre : {Rendement sucre}
           TypeDon := 3;
        DonRecolteRendFin : {Rendement financier}
           TypeDon := 4;
        DonRecolteTareTerrePC,
        DonRecolteTareTerreAttenantePC : {Tare terre % rendement}
           TypeDon := 23;
        DonRecolteTareTerrePC,
        DonRecolteTareTerreAttenantePC : {Tare terre % rendement}
           TypeDon := ord (DonRecolteTareTerrePC);
(*
        DonRecolteTareTerreTHA : {Tare terre t/ha}
           TypeDon := L [NoD].IdtypeDonnee;
        DonRecolteCollet : {Tare collet}
           TypeDon := L [NoD].IdTypeDonnee;
        DonRecolteTechnSodium :
           TypeDon := 17;
        DonRecolteTechnPotassium :
           TypeDon := 18;
        DonRecolteTechnAzote :
           TypeDon := 19;
        DonRecolteTechnGlucose :
           TypeDon := L [NoD].IdtypeDonnee;
        DonRecolteExtract : {Sucre extractible}
           TypeDon := 21;
        DonRecolteSmPol : {Sucre mélasse/pol}
           TypeDon := 20;
        DonRecolteBlanc : {Sucre blanc}
           TypeDon := 22;

        DonObsCumulMonteeAGrainePM : {Cumul montée à graine}
           TypeDon := 23;  {L^.AtN (NoD)^.RefDonnee;}

        DonRecolteCumulCasse1,
        DonRecolteCumulCasse2 : {Cumul perte par casse}
           TypeDon := L [NoD].IdTypeDonnee;
        DonRecolteCumulSurDecollete1,
        DonRecolteCumulSurDecollete2 : {Cumul perte par sur décolletage}
           TypeDon := L [NoD].IdtypeDonnee;
        DonRecolteCumulSousDecollete1,
        DonRecolteCumulSousDecollete2 : {Cumul perte par sous décolletage}
           TypeDon := L [NoD].IdTypeDonnee;
*)
       else
          TypeDon := L [NoD].IdTypeDonnee;
      end; {Case}


 List := TStringList.Create;
 try

 with L [NoD] do
   Titre := Entete [1] + ' '+ Entete [2] + ' '+
          Entete [3] + ' '+ Entete [4] + ' ';

{Modification annuelle !!!}
(*
  if ((CodeSerie = '88712') or
      (CodeSerie = '88713') or
      (CodeSerie = '88714') or
      (CodeSerie = '89712') or
      (CodeSerie = '89713') or
      (CodeSerie = '89714') or

      (CodeSerie = '91712') or
      (CodeSerie = '91713') or
      (CodeSerie = '92712') or
      (CodeSerie = '92713') or
      (CodeSerie = '93712') or
      (CodeSerie = '93713') or
      (CodeSerie = '94712') or
      (CodeSerie = '94713') or
      (CodeSerie = '95712') or
      (CodeSerie = '95713') or
      (CodeSerie = '96712') or
      (CodeSerie = '96713') or
      (CodeSerie = '97712') or
      (CodeSerie = '97713') or

      ) then
*)

    if copy (CodeSerie,3,1) = '7' then
      begin
        if copy (CodeSerie,3,3) <> '711' then
          ElimTem := true
        else
          ElimTem := false;
      end
    else
      ElimTem := false;


  if ElimTem then
     NbNiv :=  _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours)
             - NbTem
   else
     NbNiv := _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours);

  List.Add (IntToStr(_REG.NombreRepetitionsUtileDon (NoD))+';'+
         IntToStr(_REG.NombreNiveauxFacteur (_REG.FactEnCours))+';'+
         IntToStr(NbNiv)+';'+IntToStr(NbTem)+';'+IntToStr(TypeDon)+';'+'"'+Titre+'"');

 for ILIG := 1 to NbEssai do
 begin
   if _REG.GetRepetitionUtileDon (NoD,ILIG) then
      begin
        List.Add ('"'+copy (GetEssai (ILIG).IdentObj,3,6)+'";'+
               IntToStr(GetEssai (ILIG).NombreRepetitionsUtileDon (GetStockageEssai (ILIG).NoListe))+';'+
               ValeurForm (5,GetStockageEssai (ILIG).SCERE)+';'+
               IntToStr(GetStockageEssai (ILIG).DDLRE)+';'+IntToStr(TypeDon));
      end;
 end;

 with _REG,Description,
       Facteurs [FactEnCours], TStatDispBase (Statistique),
       ListeFacts [FactEnCours] do
 begin
    NBDEC := L [NoD].Decimale;

   {Calcul le coefficient de correction témoin}
   CoefTem := _REG.CalculCoefTemoin (NoD, MOYF, MoyTem);

   PCOL := 0;
   for JCOL := 1 to NombreNiveauxFacteur [FactEnCours] do
    begin
      with MOYF [JCOL] do
        NDON := NiveauFacteur [FactEnCours,Ligne,Colonne];

      if NiveauUtileDon (NoD, FactEnCours, NDON) and
         NiveauRegroupe (FactEnCours, NDON) then
       if ElimTem and
          NiveauTemoin (FactEnCours,NDON) then
         begin
         end
       else
         begin
           inc (PCOL);
           Ligne := (ValeurForm (0,NDON)+';'+
                        '"'+
                        Pad (_REG.NomNiveauFacteur (FactEnCours, NDON),30)+
                        '"');

           Ligne := Ligne + ';'+ ValeurForm (5,MOYF [JCOL].Valeur);
           Ligne := Ligne + ';'+ ValeurForm (5,MOYF [JCOL].Valeur*CoefTem);

           List.Add (Ligne);
         end;
    end;
 end;


 for ILIG := 1 to NbTem do
 begin
   List.Add (ValeurForm(0,ILIG));
 end;


 for ILIG := 1 to NbEssai do
  if _REG.GetRepetitionUtileDon (NoD,ILIG) then
     begin
       List.Add(IntToStr(1)+';'+IntToStr(2)+';'+IntToStr(3)+';'+IntToStr(4)+';'+IntToStr(5)+';'+IntToStr(6));
     end;


 for ILIG := 1 to NbEssai do
  if _REG.GetRepetitionUtileDon (NoD,ILIG) then
     with GetStockageEssai (ILIG) do
     begin
       Ligne := ValeurForm (5,SCETOT)+
                ';'+ ValeurForm (5,SCEF)+
                ';'+ ValeurForm (5,SCEF)+
                ';'+ValeurForm (5,SCERE)+
                ';'+ValeurForm (0,DDLRE);

       List.Add(Ligne);
     end;

   Ligne := ValeurForm (5,SCETOT)+
          ';'+ValeurForm (5,SCETOT)+
          ';'+ValeurForm (5,SCETOT)+
          ';'+ValeurForm (5,SCETOT)+
          ';'+ValeurForm (5,SCERE)+
          ';'+ValeurForm (0,DDLRE);

   List.Add(Ligne);
   FIniSettings := TIniFile.Create(IniFileName);
   with FIniSettings do
   begin
     FicRegroup := ReadString ('REGROUP','PATH','C:\HECTOR\REGROUP\');
   end;
   FIniSettings.Free;
   FicRegroup := FicRegroup
               + copy (_REG.IdentObj,1,5)
               + ValeurForm (0,Typedon)
               + '@.REG';
   try
     List.SaveToFile (FicRegroup);
     if FList = nil then
        FList := TStringList.Create;
     FList.Add ('[DONNEE]');
     FList.AddStrings (List);
   except
   end;
 finally
   List.Free;
 end;
{$endif}
end; {SauveFichierReg}

function TCustCtnHECREG50.SaveAsXML (L : TMasterCtnHecTyp50; NoD : integer) : AnsiString;
  {-Sauvegarde des données du regroupement}
var
  FicRegroup : AnsiString;
  ILIG       : word;
  JCOL       : word;
  NbTem      : word;
  Titre      : AnsiString;
  NbEssai    : word;
  NbNiv      : word;
  PCOL       : word;
  NDON       : word;
  MoyTem     : double;
  CoefTem    : double;
  NBDEC      : word;
  Ligne      : AnsiString;
  CodeSerie  : AnsiString;
  ElimTem    : boolean;
  s : AnsiString;
  RsValeur : TRegSynValeur;
  RsVariete : TRegSynVariete;
  rsVariable : TRegSynVariable;

begin
 s := '';
 Titre := '';
 Ligne := '';
{$ifdef AppliHector}
 NbEssai := _REG.NombreRepetitions;
 NbNiv :=   _REG.NombreNiveauxFacteur (_REG.FactEnCours);
 CodeSerie := copy (_REG.IdentObj,1,5);
 NbTem := _REG.NombreTemoin (_REG.FactEnCours, NoD);



 with L [NoD] do
   Titre := Entete [1] + ' '+ Entete [2] + ' '+
          Entete [3] + ' '+ Entete [4] + ' ';

    if copy (CodeSerie,3,1) = '7' then
      begin
        if copy (CodeSerie,3,3) <> '711' then
          ElimTem := true
        else
          ElimTem := false;
      end
    else
      ElimTem := false;


  if ElimTem then
     NbNiv :=  _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours)
             - NbTem
   else
     NbNiv := _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours);

  s := s+BeginTagCode('variable',IntToStr(L [NoD].IdtypeDonnee))+crlf;
  s := s+TagStr('nom',l[nod].LibelleDonnee)+crlf;
  s := s+TagStr('libelle1',l[nod].Entete1)+crlf;
  s := s+TagStr('libelle2',l[nod].Entete2)+crlf;
  s := s+TagStr('libelle3',l[nod].Entete3)+crlf;
  s := s+TagStr('libelle4',l[nod].Entete4)+crlf;

  RsVariable := TableauSynthese.SearchVariable (Identobj,IdentObjEqu,L [NoD].IdtypeDonnee,l[nod].IdRecord);
  with rsVariable do
  begin
(*
   fCodeReg := Reg.IdentObj;
   fCodeRegEq := self.IdentObjEqu;
   fidtypedonnee := L [NoD].IdtypeDonnee;
*)
   fEssais := self.ListeEssais;
   fnom := l[nod].LibelleDonnee;
   fLibelle1 := l[nod].Entete1;
   fLibelle2 := l[nod].Entete2;
   fLibelle3 := l[nod].Entete3;
   fLibelle4 := l[nod].Entete4;
   funite := l[nod].UniteCalcul;
   fdescription := self.TypeRegroup;
   fCommentaire := self.Commentaire.AsString;
   fVisible := true;
  end;
  
 with _REG,Description,
       Facteurs [FactEnCours], TStatDispBase (Statistique),
       ListeFacts [FactEnCours] do
 begin
    NBDEC := L [NoD].Decimale;

   {Calcul le coefficient de correction témoin}
   CoefTem := _REG.CalculCoefTemoin (NoD, MOYF, MoyTem);
   s := s+beginTag('varietes');
   PCOL := 0;
   for JCOL := 1 to NombreNiveauxFacteur [FactEnCours] do
    begin
      with MOYF [JCOL] do
        NDON := NiveauFacteur [FactEnCours,Ligne,Colonne];

      if NiveauUtileDon (NoD, FactEnCours, NDON) and
         NiveauRegroupe (FactEnCours, NDON) then
       if ElimTem and
          NiveauTemoin (FactEnCours,NDON) then
         begin
         end
       else
         begin
           inc (PCOL);
           Ligne := (ValeurForm (0,NDON)+';'+
                        '"'+
                        Pad (_REG.NomNiveauFacteur (FactEnCours, NDON),30)+
                        '"');
           rsVariete := TableauSynthese.SearchVariete (_REG.CodeNiveauFacteur (FactEnCours, NDON));
           with rsVariete do
           begin
             fnom := _REG.NomNiveauFacteur (FactEnCours, NDON);
             fTemoin := _REG.NiveauTemoin(FactEnCours, NDON);
             fProtocole  := IncStr (fProtocole,copy (_reg.identobj,3,3));
           end;
           rsValeur := TableauSynthese.SearchValeur (rsVariete.Fcode,rsVariable.fcode,rsVariable.fcodeReg,rsvariable.fCodeRegEqu,rsVariable.fIdTypeDonnee);
           with rsvaleur do
           begin
             if not fAffected then
                begin
                  fAffected := true;
                  fvaleur := MOYF [JCOL].Valeur;
                  fvaleurTemoin := MOYF [JCOL].Valeur*Coeftem;
                end;
           end;

           s := s +BegintagCode('variete',_REG.CodeNiveauFacteur (FactEnCours, NDON))+crlf;
           s := s+tagStr('nom',_REG.NomNiveauFacteur (FactEnCours, NDON))+crlf;
           s := s+tagStr('valeur',ValeurForm (5,MOYF [JCOL].Valeur))+crlf;
           s := s+tagStr('valeurTemoin',ValeurForm (5,MOYF [JCOL].Valeur*CoefTem))+crlf;
           s := s+EndTag('variete')+crlf;
         end;
    end;
   s := s+endTag('varietes')+crlf;
 end;

 s := s+endTag('variable')+crlf;
 Result := s;
{$endif}
end; {SaveAsXml}

function TCustCtnHECREG50.SaveAsDataframe (L : TMasterCtnHecTyp50; NoD : integer) : AnsiString;
  {-Sauvegarde des données du regroupement}
var
  FicRegroup : AnsiString;
  ILIG       : word;
  JCOL       : word;
  NbTem      : word;
  Titre      : AnsiString;
  NbEssai    : word;
  NbNiv      : word;
  PCOL       : word;
  NDON       : word;
  MoyTem     : double;
  CoefTem    : double;
  NBDEC      : word;
  Ligne      : AnsiString;
  CodeSerie  : AnsiString;
  ElimTem    : boolean;
  s : AnsiString;
  RsValeur : TRegSynValeur;
  RsVariete : TRegSynVariete;
  rsVariable : TRegSynVariable;

begin
 s := '';
 Titre := '';
 Ligne := '';
{$ifdef AppliHector}
 NbEssai := _REG.NombreRepetitions;
 NbNiv := _REG.NombreNiveauxFacteur (_REG.FactEnCours);
 CodeSerie := copy (_REG.IdentObj,1,5);
 NbTem := _REG.NombreTemoin (_REG.FactEnCours, NoD);

 with L [NoD] do
   Titre := Entete [1] + ' '+ Entete [2] + ' '+
          Entete [3] + ' '+ Entete [4] + ' ';

    if copy (CodeSerie,3,1) = '7' then
      begin
        if copy (CodeSerie,3,3) <> '711' then
          ElimTem := true
        else
          ElimTem := false;
      end
    else
      ElimTem := false;


  if ElimTem then
     NbNiv :=  _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours)
             - NbTem
   else
     NbNiv := _REG.NombreNiveauxUtileDon (NoD, _REG.FactEnCours);

  s :=l[noD].identobj;
  s := s+tab+IntToStr(L [NoD].IdtypeDonnee);
  s := s+tab+IntToStr(L [NoD].IdRecord);
  s := s+tab+l[nod].LibelleDonnee;

 with _REG,Description,
       Facteurs [FactEnCours], TStatDispBase (Statistique),
       ListeFacts [FactEnCours] do
 begin
    NBDEC := L [NoD].Decimale;

   {Calcul le coefficient de correction témoin}
   CoefTem := _REG.CalculCoefTemoin (NoD, MOYF, MoyTem);
//   s := s+beginTag('varietes');

   PCOL := 0;
   for JCOL := 1 to NombreNiveauxFacteur [FactEnCours] do
    begin
      with MOYF [JCOL] do
        NDON := NiveauFacteur [FactEnCours,Ligne,Colonne];

      if NiveauUtileDon (NoD, FactEnCours, NDON) and
         NiveauRegroupe (FactEnCours, NDON) then
       if ElimTem and
          NiveauTemoin (FactEnCours,NDON) then
         begin
         end
       else
         begin
           inc (PCOL);
           Ligne := (ValeurForm (0,NDON)+';'+
                        '"'+
                        Pad (_REG.NomNiveauFacteur (FactEnCours, NDON),30)+
                        '"');


           s := s +tab+_REG.CodeNiveauFacteur (FactEnCours, NDON);
           s := s+tab+_REG.NomNiveauFacteur (FactEnCours, NDON);
           s := s+tab+ValeurForm (5,MOYF [JCOL].Valeur);
           s := s+tab+ValeurForm (5,MOYF [JCOL].Valeur*CoefTem);
         end;
    end;
 end;

 Result := s;
{$endif}
end; {SaveAsDataframe}



function TCustCtnHECREG50.GetListeEssaisAsString : AnsiString;
var
  j : integer;
  s : AnsiString;
  less : integer;
  l : TStringList;

begin
// Liste des essais regroupés
    Result := '';
{$ifdef AppliHector}
    l := TStringList.Create;
    j := 1;
    for LESS := 1 to MAXEssai do
    if StockageEssai [LESS].Regroupe then
       with StockageEssai [LESS] do
       begin
         if j >4 then
            begin
              l.add(s);
              s := '';
              j := 0;
            end;
         s := s+copy (BDEF.IdentObj,1,7)+' : '+ BDEF.FicheImplantation.LieuEssai+Tab;
         inc(j);
       end;
    l.add(s);
    Result := l.Text;
    l.free;
{$endif}
end;

procedure TCustCtnHECREG50.AnalyseRegroupement (Editeur : TComponent; Analyse : taTypeAnalyse; AffGenEnv : boolean);
  {-Analyse la table de regroupement}
var
  ILIG      : word;
  JCOL      : word;
  HDON      : word;
  ISEL      : Integer;
  NBESS     : word;
  KFACT     : word;
  LNIV      : word;
  LNIVUTIL  : word;
  TROUVE    : boolean;
  NbNivRef  : word;
  fRepUtile1 : int64;
  fRepUtile2 : int64;
  ESSAIREF : integer;//byte;

begin
  KFACT := 1;
  InitMessageTravail;

  if IdentObj = '' then exit;

{$ifdef AppliHector}

  CreateEssai (self,_REG);

  _REG.Identifie (IdentObj,nil);

  MAXEssai := CountElement;

  {Chargement des entete de tableau}
  NBESS := 0;
  MINNiveau := MAXObjets;
  MAXNiveau := 0;
  MAXDonnees := 0;
  MINDonnees := MAXDonneesCalculee;
  EssaiRef := 0;
  TotalPonderation := 0;
  _REG.Description.resetRepetitionUtile;
{$ifndef UseSoapOnly}
{$ifndef HectorLib}
  if not Assigned (MadSynEssai) then
     MadSynEssai := TMADClotureEssai.create (self);
{$endif}
{$endif}

  {Chargement des paramétres des essais}
  for ILIG := 1 to CountElement do
  with StockageEssai [ILIG] do
    if not Regroupe then
       _REG.Description.RepetitionsUtile [ilig] := false
     else
       begin
         _REG.Description.RepetitionsUtile [ilig] := true;
//         if NombreDonneesRegroup <> 0 then
            begin
              inc (NBESS);
              // Cumul de la valeur des pondérations
              TotalPonderation := TotalPonderation+Ratio;

              if BDEF = nil then
                 begin
                   CreateEssai (StockageEssai [ILIG],BDEF);
                   GetEssai (ILIG).Identifie (IdObjEssai,nil);
(**)
                   MessageTravail ('Chargement description essai '+ IdObjEssai);
                   MessageChargement;

                   with GetEssai (ILIG) do
                   begin
                     LoadAll;
                     Description.Facteurs[FactEnCours].InitSelOrdre (SelectionNiveaux);
                   end;
                 end;

              MessageFin;
              LNIV := GetEssai (ILIG).NombreNiveauxFacteur (KFACT);
              LNIVUTIL := GetEssai (ILIG).NombreNiveauxUtileRegroup (KFACT);

              if LNIV > MAXNiveau then
                 begin
                   MAXNiveau := LNIV;
                   if ESSAIREF = 0 then
                      ESSAIREF := ILIG;
                 end;

              if LNIV < MINNiveau then MINNiveau := LNIV;
              if NombreDonneesRegroup > MAXDonnees then
                 MAXDonnees := NombreDonneesRegroup;
              if NombreDonneesRegroup < MINDonnees then
                 MINDonnees := NombreDonneesRegroup;

              {Chargements des données}
              if Regroupe then
                 begin
                   BDEF.Donnees.Load;
                   BDEF.ListeTravail.CreeDonneeCalculee (BDEF.Donnees,false);
                   BDEF.ListeTravail.InitSelOrdre (SelectionDonnees);
                   if not BDEF.ChargeTableauValeurDonnee then
                      begin
                        MessageErreur ('Impossible de charger les données de l''essai '+ BDEF.IdentObj);
                        _REG.Description.RepetitionsUtile [ilig] := false;
                        Regroupe := false;
                      end;
                 end;
            end;

         if NombreDonneesRegroup = 0 then
            begin
              Regroupe := false;
              _REG.Description.RepetitionsUtile [ilig] := false;
            end;

         MessageTravail ('Essai '+  BDEF.IdentObj+' chargé.');
         IF self.CountElement <> 0 Then
            MessageTravTotal (100*ILIG/self.CountElement);
       end;


  MessageTravail ('Préparation du regroupement');

  {Allocation et initialisation du bloc de regroupement}
  with _REG.Description do
  begin
    fRepUtile1 := RepUtile;
    fRepUtile2 := RepUtile2;
    _REG.Load;
    if not _REG.LoadResult then
       _REG.Description.ClearContent
     else
       _REG.Description.Modified := true;

    IdentObj := self.IdentObj;

    {Chargement du regroupement si non modifié}
    if (Lignes = MAXNiveau) and
       (Colonnes = MAXEssai) and
       (Repetitions = MAXEssai) then
       begin
         if not _REG.LoadAll then
            _REG.Description.ClearContent
          else
            _REG.Description.Modified := true;
       end
     else
       begin
         _REG.Description.ClearContent;
       end;

//     if (REG.NombreNiveauxUtileDon (0,1) <> 0) and
//        (LNIVUTIL <> REG.NombreNiveauxUtileDon (0,1)) then
     if (_REG.NombreNiveauxFacteur (1) <> 0) and
        (LNIV <> _REG.NombreNiveauxFacteur (1)) then
        begin
          _Reg.SilentSuppress;
          _Reg.IdentObj := self.IdentObj;
        end;

    {Force l'initialisation du regroupement}
    _REG.Description.ClearContent;
    _REG.Description.RepUtile := fRepUtile1;
    _REG.Description.RepUtile2 := fRepUtile2;
    _REG.Description.NbDonneeManquante := 200;
    _REG.Description.MinRepetition := 1;

    MessageTravail ('Initialisation du regroupement');

    {Initialisation d'un nouveau regroupement}
    if (not _REG.Description.Modified) then
       begin
         IdDispositif := IDDispRegroupBloc;
//         IdDispositif := IDDispRegroupMixedModel;
         Lignes := MAXNiveau;
         Colonnes := MAXEssai;
         Repetitions := MAXEssai;
         NbDonneeManquante := 200;
         MinRepetition := 1;

         FacteursControles :=1;
         FacteursReels :=1;
         InitListeFacteur;

         with _REG.InformationRapport do
         begin
           IdDonneeClasser := 0;
           IdDonneeIndicer := 0;
         end;

         with Facteurs [1] do
         begin
           IdObj := 1;
           TypeFacteur [1] := 0;

           Nom := 'FACTEUR 1';
           NombreNiveau :=  MAXNiveau;
           NombreTemoin := 0;
         end;

         if not _REG.Allocated then
            begin
              if not _REG.Alloue then
                 begin
                   MessageErreur ('Erreur allocation mémoire regroupement');
                   {Déchargement de la structure de regrouepement}
                   LibereMessageTravail;
                   exit;
                 end;
            end;

         with Facteurs [1] do
         begin
           IdObj := 1;
           TypeFacteur [1] := 0;

           Nom :=  'FACTEUR 1';
           NombreNiveau := MAXNiveau;
           NombreTemoin := 0;
         end;

         {Chargement de l'essai de référence}
         if GetEssai (EssaiRef) = nil then
            begin
             //Recherche d'un autre essai de référence
             for ILIG := 1 to CountElement do
             with StockageEssai [ILIG] do
              if  Regroupe then
                  begin
                    EssaiRef := ilig;
                    Break;
                  end;
            end;

         with GetEssai (ESSAIREF) do
         begin
           NbNivRef := GetEssai (ESSAIREF).NombreNiveauxFacteur (1);
           if (StockageEssai [ESSAIREF].Regroupe) and
              (NbNivRef <= MAXNiveau) then
              begin
                for JCOL := 1 to MAXNiveau do
                begin
                  with Facteurs [1].Niveaux [JCOL] do
                  begin
                    if JCOL > MAXNiveau then
//                    if JCOL > MINNiveau then
                       begin
                         Utile := false;
                         Regroupe := false;
                       end
                     else
                       Utile := true;

                    UtileDon1 := LONGINIT;
                    UtileDon2 := LONGINIT;
                    UtileDon3 := INT64INIT;
                    UtileDon4 := INT64INIT;
                    if JCOL <= NbNivRef then
                       begin
                         CodeObjet := GetEssai (ESSAIREF).CodeNiveauFacteur (1,JCOL);
                         Nom := GetEssai (ESSAIREF).NomNiveauFacteur (1,JCOL);
                         Temoin := GetEssai (ESSAIREF).NiveauTemoin (1,JCOL);
                         Regroupe := GetEssai (ESSAIREF).NiveauRegroupe (1,JCOL);
                         CorresNiveau := GetEssai (ESSAIREF).GetCorresNiveauFacteur (1,JCOL);
                         InternalRegroupe := true;
                       end
                     else
                       begin
                         Regroupe := false;
                       end;

                    if not Regroupe then
                       Utile := false;
                  end;
                end;
              end;
           Facteurs [1].Nom := GetEssai (ESSAIREF).Description.Facteurs[1].Nom;
           Facteurs [1].FormuleTemoin.AsString := GetEssai (ESSAIREF).Description.Facteurs[1].FormuleTemoin.AsString;
           Facteurs [1].UtiliseFormuleTemoin := GetEssai (ESSAIREF).Description.Facteurs[1].UtiliseFormuleTemoin;
         end;


    // ajoute la donnée en cours d'analyse dans la liste des données du regroupement
         for HDON := 1 to MAXDonnees do
         begin
           isel := GetEssai (EssaiRef).ListeTravail.GetSelIndexFromOrdreEdition (hdon);
           if isel <> 0 then
              begin
                ILIG := isel;
                {Analyse de la donnée}
                with _REG.ListeTravail do
                begin
                  LCreateAndAddCtnObject;
                  with Items [CountElement] do
                  begin
                    CopyContentFrom (GetEssai (EssaiRef).ListeTravail [ILIG]);
                    InternalCleDon := GetEssai (EssaiRef).ListeTravail [ILIG].OrdreEdition;
                    RepUtile := -1;//INT64INIT; //LONGINIT;
                    RepUtile2 := -1;//INT64INIT; //LONGINIT;
                    CalculeDonnee := false;
                    IdentObj := Self.IdentObj;
                    IdOrdre := hdon*100;
                    Validation := True;
                    VerifieDonnee := True;
                  end;
                  CreeDonneeBaseCalcul (Items [CountElement]);
//                  Items [CountElement].CalculDonnee.Insert (Items[CountElement]);
                end;
              end;
         end;
         _REG.ListeTravail.SelectAll;

         {Préparation du dispositif du regroupement}
         for ILIG := 1 to MAXNiveau do
          for JCOL := 1 to MAXEssai do
          begin
            with _REG.TableauEssai.AtLC (ILIG,JCOL) do
            begin
              ValNiveaux [0] := JCOL;
              ValNiveaux [1]:= ILIG;
              Utile := true;
            end;
          end;

         _REG.Description.Modified := true;

         if not _REG.Alloue then
            begin
              MessageErreur ('Erreur allocation mémoire regroupement');
              {Déchargement de la structure de regroupement}
              LibereMessageTravail;
              exit;
            end;

       end;
  end;

  MessageTravail ('Sauvegarde du regroupement');
  _REG.StoreAll (false,false);

  if _REG.NombreRepetitionsUtileDon (0) = 0 then
     begin
       MessageErreur ('Pas de données selectionnées.');
       LibereMessageTravail;
       exit;
     end;

  MessageTravail ('Calcul du regroupement');


(*****************************************************************)

  MessageTravail ('');

  {Edition du tableau de données}
  try
    try
      _Reg.TypeEssai := tyRegroupement;

      case Analyse of
        taAnalyse,taGenereDonneeReg,taGenereXML,taGenereInteraction :
         EditeAnalyseRegroupement (Editeur,Analyse,AffGenEnv);
        taSyntheseRelatif,taSyntheseAbsolue :
         EditeSyntheseRegroupement (Editeur,Analyse);
        taExporteR :
         EditeAnalyseRegroupement (Editeur,Analyse,false);
//         EditeSyntheseRegroupement (Editeur,Analyse);
(*
        taGenereDonneeReg,taGenereXML :
         EditeAnalyseRegroupement (Editeur,Analyse);
*)
      end;
    except
      MessageErreur ('Exception EditAnalyseRegroupement');
      Raise;
    end;

    if GenereDonneeReg then
       begin
         DonneeReg.Clear;
         DonneeReg.Assign(FList);

         self.Modified := true;
         self.StoreCurrent;
       end;
  finally
    LibereMessageTravail
  end;
{$endif}
end; {AnalyseRegroupement}


constructor TCustCtnHECREGSYN.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 1;
end;

destructor TCustCtnHECREGSYN.Destroy;
begin
  inherited Destroy;
end;

class procedure TCustCtnHECREGSYN.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date réalisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Titre';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('commentaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECREGSYN.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECREGSYN.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;


function TCtnHECREGSYN.GetTableName : String;
begin
  Result := 'HECREGSYN';
end;

function TCtnHECREGSYN.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecREGSYN.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecRegSynDet.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECREGSyn.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREGSyn;
end;

constructor TCustCtnHECREGSYNDet.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdObject := stIdobj;
  KeyFieldCount := 2;
end;

destructor TCustCtnHECREGSYNDet.Destroy;
begin
  inherited Destroy;
end;

class procedure TCustCtnHECREGSYNDet.SetupFieldsProperties;
begin
   with FieldInfoByName ('identobjreg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Regroupement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
end;

procedure TCustCtnHECREGSYNdet.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECREGSYNDet.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;


function TCtnHECREGSYNdet.GetTableName : String;
begin
  Result := 'HECREGSYNDET';
end;

function TCtnHECREGSYNdet.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECREGSyndet.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREGSyndet;
end;


function TRegSynVariable.GetAsString : AnsiString;
begin
end;

procedure TRegSynVariable.CopyContentFrom (Source : TRegSynVariable);
begin

//  fCodeReg := source.fCodeReg;
//  fCode := Source.fCode;
  fCodeRegEqu := source.fCodeRegEqu;
  fCodeEqu := source.fCodeEqu;
  fIdtypeDonnee := source.fIdtypeDonnee;
  fCleFichier := source.fCleFichier;

  fnom := source.fnom;
  fDescription := source.fDescription;
  fCommentaire := source.fCommentaire;
  fEssais := Source.fEssais;
  flibelle1 := Source.flibelle1;
  flibelle2 := Source.flibelle2;
  flibelle3 := Source.flibelle3;
  flibelle4 := Source.flibelle4;
  funite := source.funite;
end;

constructor TRegSynListeVariable.Create (AOwner : TRegSynListeVariete);
begin
  inherited create;
  fowner := AOwner;
end;

function TRegSynListeVariable.GetAsString : AnsiString;
var
  i : integer;
  o : TRegSynVariable;
  stab2,stab1,stab,s1,s2,s3,s4,s5,s6,s7 ,s8: AnsiString;

begin
  stab := tab+tab+tab+tab+tab+tab+tab+tab+tab;
  stab1 := tab+'témoin'+tab+'Distributeur'+tab+'Ctps'+tab+'Liste ITB'+tab+'Campagne'+tab+'Ventes'+tab+'1ère Expérimentation ITB'+tab+'Protocoles'+tab;
  stab2 := tab+tab;
  if fowner.FusionneColonne then
     stab2 := stab2+tab;
  for i := 0 to Count-1 do
  begin
    o := tobject(Items [i]) as TRegSynVariable;
    if not o.fvisible then continue;
    if i = 0 then
       begin
         s1 := stab+o.fCodeReg+' '+o.fCodeRegEqu;
         s2 := stab+IntToStr(o.fIdtypeDonnee)+'-'+IntToStr(o.fCode);
         s3 := stab+o.fnom;
         s4 := stab+o.fDescription;
         s8 := stab+ ReplaceStrStr (o.fCommentaire,crlf, ' ');
         if fowner.FusionneColonne then
            S5 := ''
          else
            s5 := stab+o.fEssais;
         s6 := stab+'valeur'+tab+'% témoins';
         if fowner.fusionneColonne then
            s6 := s6+tab+'Origine';
         s7 := stab1+o.funite;
       end
     else
       begin
         s1 := s1+stab2+o.fCodeReg+' '+o.fCodeRegEqu;
         s2 := S2+stab2+IntToStr(o.fIdtypeDonnee)+'-'+IntToStr(o.fCode);
         s3 := s3+stab2+o.fnom;
         s4 := s4+stab2+o.fdescription;
         s8 := s8+stab2+ReplaceStrStr (o.fCommentaire,crlf, ' ');
         if fowner.FusionneColonne then
            S5 := ''
          else
            s5 := s5+stab2+o.fessais;
         s6 := s6+tab+'valeur'+tab+'% témoins';
         if fowner.fusionneColonne then
            s6 := s6+tab+'Origine';
         s7 := s7+stab2+o.funite;
       end;
  end;
  Result := S1+crlf+s2+crlf+s3+crlf+s4+crlf+s8+crlf+s5+crlf+s6+crlf+s7+crlf;
end;

procedure TRegSynVariete.CopyContentFrom (Source : TRegSynVariete);
begin
  fNom := Source.fNom;
  fResult := Source.fresult;
end;

function TRegSynVariete.GetAsString : AnsiString;
var
  i,j : integer;
  ovar : TRegSynVariable;
  oval : TRegSynValeur;
  objTob : TCustCtnHecTob50;
  objVen : TCustCtnHecVen50;

begin
  if fResult = '' then
     begin
       objTob := TCtnHecTob50.CreateWithDataset(nil);
       try
         ObjTob.CreateCtnLink := true;
         Result := self.fNom+tab+StrOuiNon[self.Ftemoin];
         objTob.IdentObj := self.fCode;
         objTob.Load;
         objVen := ObjTob.GetDerniereVente;
         Result := Result+tab+ObjTob.AttributeByName('IDDISTRIBUTEUR').AsDictioItem;
         Result := Result+tab+ObjTob.AttributeByName('IDSPECIFICATION').AsDictioItem;
         if objVen <> nil then
            begin
              Result := Result+tab+ObjVen.AttributeByName('IDLISTEITB').AsDictioItem;
              Result := Result+tab+ObjVen.AttributeByName('IDcampagne').AsDictioItem;
              Result := Result+tab+ObjVen.AttributeByName('ventes').AsString;
            end
          else
            Result := Result +tab+tab+tab;
         Result := Result+tab+LitAnneePremiereExperimentation (self.fcode)+tab+fProtocole;
       finally
         objTob.Free;
       end;
       fResult := Result;
     end;

  Result := '';
  for i := 0 to fOwner.fListeVariable.count-1 do
  begin
    ovar := TObject(fOwner.fListeVariable.Items[i]) as TRegSynVariable;
    if not ovar.fVisible then continue;
    oval := fOwner.SearchValeur(self.fCode,ovar.fcode,ovar.fCodeReg,ovar.fCodeRegEqu,ovar.fIdtypeDonnee);
    Result := Result +tab+oval.GetAsString;
  end;
  Result := fResult+Result;
end;

function TRegSynListeVariable.SearchVariable (const IdReg,IdRegEqu : AnsiString; IdTypeDonnee,id : longint) : TRegSynVariable;
var
  i : integer;
  o : TRegSynVariable;

begin
  Result := nil;
  if ffusionneColonne then
     for i := 0 to count-1 do
     begin
       o := tobject(Items [i]) as TRegSynVariable;
       if ((o.fIdtypeDonnee = idTypeDonnee) and (o.fCodeReg=IdRegEqu)) then
          begin
            result := o;
            exit;
          end;
     end;

  for i := 0 to count-1 do
  begin
    o := tobject(Items [i]) as TRegSynVariable;

    if (o.fcode = id) and (o.fIdtypeDonnee = idTypeDonnee) then
       begin
         result := o;
         exit;
       end;
  end;
  if result = nil then
     begin
       Result := TRegSynVariable.Create;
       Result.fCodeReg := IdReg;
       Result.fCodeRegEqu := IdRegEqu;
       if idRegEqu = '' then
          Result.fCodeRegEqu := IdReg;
       Result.fIdtypeDonnee := IdTypeDonnee;
       Result.fCode := id;
       self.Add(result);
     end;
end;

function TRegSynListeValeur.SearchValeur (ListeVariete : TRegSynListeVariete; idVariete : AnsiString; IdVariable : longint;const IdReg,IdRegEqu : AnsiString;IdTypeDonnee : longint) : TRegSynValeur;
var
  i : integer;
  o : TRegSynValeur;

begin
  Result := nil;
  for i := 0 to count-1 do
  begin
    o := tobject(Items [i]) as TRegSynValeur;
    if ListeVariete.fFusionneColonne then
       begin
         if (o.fVariete.fCode = idvariete) and
//            (o.fvariable.fcode = idVariable) and
            (o.fVariable.fidtypedonnee = idtypedonnee) and
            ((o.fvariable.fCodeReg=IdRegEqu){or (o.fvariable.fCodeRegEqu='')}) then
             begin
               result := o;
               exit;
             end;
       end
     else
       begin
         if (o.fVariete.fCode = idvariete) and
            (o.fvariable.fcode = idVariable) and
            (o.fVariable.fidtypedonnee = idtypedonnee) then
            begin
              result := o;
              exit;
            end;
       end;

  end;
  if result = nil then
     begin
       result := TRegSynValeur.Create;
       Result.fVariete := ListeVariete.SearchVariete(idVariete);
       Result.fVariable := ListeVariete.SearchVariable(idreg,idregequ,idtypedonnee,idVariable);
       Add(result);
     end;
end;

function TRegSynValeur.GetAsString : AnsiString;
begin
  Result := ValeurForm(5,self.fValeur)+tab+valeurform(5,self.fvaleurTemoin);
  if self.fVariete.fOwner.fFusionneColonne then
     Result := Result+tab+forigine;
end;

procedure TRegSynValeur.CopyContentFrom (Source : TRegSynValeur);
begin
//  faffected := Source.faffected;
  if source.fvaleur = 0 then exit;
  if (fvaleur <> 0)  and
     (fvariable.fCodeReg<>source.fvariable.fCodeReg) then exit;
  fvaleur := Source.fvaleur;
  fvaleurTemoin := Source.fvaleurTemoin;
  fOrigine := source.fvariable.fCodeReg;
end;

constructor TRegSynListeVariete.Create;
begin
  inherited create;
  flisteVariable := nil;
  flisteValeur := nil;
end;

destructor TRegSynListeVariete.destroy;
begin
  if flisteVariable <> nil then
     FreeAndNil(flisteVariable);
  if flisteValeur <> nil then
     FreeAndNil(flisteValeur);
  inherited destroy;
end;

function TRegSynListeVariete.GetAsString : AnsiString;
var
  i : integer;
  o : TRegSynVariete;
  ovar : TRegSynVariable;
  oval : TRegSynValeur;

begin
  Result := self.fCodeRegroupement+tab+ DateTimeToStr(Now)+crlf;

  Result := fListeVariable.GetAsString;

  for i := 0 to count-1 do
  begin
    o := tobject(Items [i]) as TRegSynVariete;
    Result := Result+o.GetAsString+crlf;
  end;
end;

procedure TRegSynListeVariete.SetFusionneColonne (value : boolean);
begin
  fFusionneColonne := value;
  if fListevAriable <> nil then
     fListeVariable.fFusionneColonne := value;
end;

procedure TRegSynListeVariete.SaveAsStringToClipboard;
begin
  ClipBoard.AsText := GetAsString;
end;

function TRegSynListeVariete.SearchVariete (const id : AnsiString) : TRegSynVariete;
var
  i : integer;
  obj : TRegSynVariete;

begin
  Result := nil;
  for i := 0 to count-1 do
  begin
    obj := tobject(items[i]) as TregSynVariete;
    if obj.fCode = id then
       begin
         result := obj;
         exit;
       end;
  end;
  if result = nil then
     begin
       Result := TRegSynVariete.Create;
       Result.fOwner := self;
       Result.fCode := id;
       self.Add(result);
     end;
end;

function TRegSynListeVariete.SearchVariable (const IdReg,IdRegEqu : AnsiString;IdTypeDonnee,id : longint) : TRegSynVariable;
var
  CodeEqu : AnsiString;

begin
(*
  if fFusionneColonne  then
     CodeEqu := IdRegEqu
   else
     CodeEqu := '';
*)
  CodeEqu := IdRegEqu;

  if flisteVariable <> nil then
     result := fListeVariable.SearchVariable(idReg,CodeEqu,IdTypeDonnee,id)
   else
     begin
       fListeVariable := TRegSynListeVariable.Create(self);
       fListeVariable.fFusionneColonne := fFusionneColonne;
       result := fListeVariable.SearchVariable(idReg,CodeEqu,IdTypeDonnee,id)
     end;
end;

function TRegSynListeVariete.SearchVariable (Source : TRegSynVariable) : TRegSynVariable;
begin
  Result := searchVariable (source.fCodeReg,source.fCodeRegEqu,source.fIdtypeDonnee,source.fCode);
end;


function TRegSynListeVariete.SearchValeur (const idVariete : AnsiString; IdVariable : longint;const IdReg,IdRegEqu : AnsiString;IdTypeDonnee : longint) : TRegSynValeur;
begin
  if flisteValeur <> nil then
     result := fListeValeur.SearchValeur(self,idVariete,idVariable,IdReg,IdRegEqu,IdTypeDonnee)
   else
     begin
       fListeValeur := TRegSynListeValeur.Create;
       result := fListeValeur.SearchValeur(self,idVariete,idVariable,idreg,idregequ,idtypedonnee);
     end;
end;

function TRegSynListeVariete.SearchValeur (source : TRegSynValeur) : TRegSynValeur;
begin
  Result := SearchValeur (source.fVariete.fcode,source.fVariable.fcode,source.fVariable.fCodeReg,source.fVariable.fCodeRegEqu,source.fVariable.fIdtypeDonnee);
end;

procedure TRegSynListeVariete.ExecuteFusionneColonne (Source : TRegSynListeVariete);
var
  i,j : integer;
  oVarieteSource,oVarieteDest : TRegSynVariete;
  oVariableSource,oVariableDest : TRegSynVariable;
  oValeurSource,oValeurDest : TRegSynValeur;

begin
  for i := 0 to source.flisteVariable.Count-1 do
  begin
    oVariableSource := tobject(Source.flistevariable.items[i]) as TregSynVariable;
    oVariableDest := searchVariable (oVariableSource);
    oVariableDest.CopyContentFrom (oVariableSource);
    oVariableDest.fVisible := false;
  end;

  FusionneColonne := true;
  for i := 0 to Source.count-1 do
  begin
    oVarieteSource := tobject(Source.items[i]) as TregSynVariete;
    oVarieteDest := searchVariete (oVarietesource.fCode);
    oVarieteDest.CopyContentFrom (oVarieteSource);
    for j := 0 to source.flisteVariable.Count-1 do
    begin
      oVariableSource := tobject(Source.flistevariable.items[j]) as TregSynVariable;
      oVariableDest := searchVariable (oVariableSource);
      oVariableDest.CopyContentFrom (oVariableSource);
      if (oVariableDest.fCodeRegEqu = '') or (oVariableDest.fCodeReg = oVariableDest.fCodeRegEqu) then
         oVariableDest.fVisible := true;
//      oValeurSource := Source.SearchValeur (oVarieteDest.fCode,oVariableDest.fCode,oVariableDest.fCodeReg,oVariableDest.fCodeRegEqu,oVariableDest.fIdtypeDonnee);
      oValeurSource := Source.SearchValeur (oVarieteSource.fCode,oVariableSource.fCode,oVariableSource.fCodeReg,oVariableSource.fCodeRegEqu,oVariableSource.fIdtypeDonnee);
      oValeurDest := SearchValeur (oVarieteSource.fCode,oVariableSource.fCode,oVariableSource.fCodeRegEqu,oVariableSource.fCodeRegEqu,oVariableSource.fIdtypeDonnee);
//      oValeurDest := searchValeur (oValeurSource);
      oValeurDest.CopyContentFrom(oValeurSource);
    end;
  end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECREG50,TCtnHECREGSyn,TCtnHECREGSynDet]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECREG50,TCtnHECREG50,TCustCtnHECREGSyn,TCtnHECREGSyn,TCustCtnHECREGSynDet,TCtnHECREGSynDet]);
  except
  end;
end.
