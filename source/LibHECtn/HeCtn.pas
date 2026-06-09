{ 03/05/2018 18:01:19 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:08:51 (GMT+2:00) > [sysdba] checked in   }
{.$include directives.pas}
{.$define useSoapOnly}
{.$define useFIB}
{.$define InternalCreateQuery} // si non activé plus rapide au démarrage
{$ifdef debugcodesite}
{$IFNDEF VER310}
  {$define debugcodesite}
{$endif}
{$endif}

{$define UseFIBPlus}
{$ifdef UseFIB}
  {$define useFIBIBO}
  {$define useFIBFIBPlus}
{$endif}
{$ifdef UseFIBPlus}
  {$define useFIBFIBPlus}
{$endif}
{$ifdef android}
error
{$endif}
{@abstract(Projet : Objets Containers)
@author(Copyright 85,2018 Hervé Escriou,  Ver 7.0)
@created(1995)
@lastmod(
20/08/2010
- Ajout d'une fonction de création et d'insertion de node à partir des noms de classe
procedure TCustomCtnObject.CreateNodes(ANodesClassName: String);
06/03/2009
- Ajout d'une fonction de creation et d'insertion d'un node à partir d'un nom de classe
function TCustomCtnObject.AddNode (ANodeClassName : String) : TCustomCtnObject;
- Ajout d'une fonction de synchronisation des sous dictionnaire et modification de la
propiété asdictioitem pour réaliser la synchronisation des sous dictionnaires
  TAttribute.SyncChildDictionary
16/02/2003
- modification de TCustomCtnObject.QueryUnPrepare
  ajout de la reinitialisation des instruction slq ,update,insert,delete
03/12/2002
- modification de TCustomCtnObject.SetDatasetActive
  ajout de Attributes.DestroyDbFields;
30/07/2002
- modification de TAttributesList.TransferToTable;
- modification de TAttributesList.TransferToDataset (ADataset : TDataset);
  ecriture dans la base uniquement des attributs FieFieldInfo.DBFieldinfo
28/07/2002
- modification de TCustomCtnObject.LoadWithSoap;
- modification de TCustomCtnObject.StoreWithSoap;
22/05/2002
- modification de TCustomCtnDataset.SetCtnObject (value : TCustomCtnObject);
15/02/2002
-correction bug TCustomCtnObject.FillCtnMasterFields(ACtnMasterSource,ACtnDetail : TCustomCtnObject);
; Affectation de FKeyFieldCount
08/02/2002
-Correction d'un bug dans procedure TCtnObjectList.Store; Affectation de FKeyFieldCount
25/01/2002
-modification de TCustomCtnObject.SetDataset(value: TIBCtnDataset);
16/01/2002
-modification de TCustomCtnObject.GetNewId : longint;
08/01/2002
-Ajout de TCustomCtnObject.AsString
14/12/2001
- Modification de la fonction TCustomCtnObject.SetCreateModel
11/12/2001
- Modification de la fonction TCustomCtnObject.SetKeyFieldCount
05/12/2001
- Ajout de la fonction TAttributesList.DestroyDbFields
04/12/2001
- Ajout de la function TCustomCtnObject.Store(const KeyFields: String; const KeyValues: Variant): Boolean;
- Ajout de la methode TCustomCtnObject.CreateSQLSelect; virtual;
- Ajout de la methode TCustomCtnObject.CreateLocateSQLSelect; virtual;
- Ajout de la methode TCustomCtnObject.CreateSQLUpdate; virtual;
- Ajout de la methode TCustomCtnObject.CreateSQLDelete; virtual;
- Ajout de la methode TCustomCtnObject.CreateSQLInsert; virtual;
- Ajout de la property FDBFieldInfo : TDbFieldInfoType; permettant de préciser
  le type de fonctionnement des champs des objets
  remplace DBStore dans TFieldInfo
10/10/2001
- Ajout de la methode TCustomCtnObject.callMethode(const MethodName : String); virtual;
30/08/2001
- modification de procedure TCustomCtnObject.GetTransaction;
29/08/2001
- modification de procedure TCustomCtnObject.SetPrepareDictionary (value : boolean);
23/08/2001
-Gestion de tous les types d attribut dans TAttribute.AsString
22/08/2001
-Ajout de TCustomCtnObject.XMLSchema
-Ajout de TCustomCtnObject.LoadWithSoap
-Ajout de TCustomCtnObject.StoreWithSoap
-Ajout de TCustomCtnObject.LocateWithSoap
-Ajout de TCustomCtnObject.SuppressWithSoap
21/08/2001
-Ajout de TCustomCtnObject.AsXML
12/03/2009
-Ajout de TCustomCtnObject.AsEdiXML
27/07/2001
-QueryunPrepare Private --> Public
13/06/2001
-Ajout de DBStore dans TFieldInfo
permet de créer des champs non stockés dans la base de donnée mais
visible via l'interface
-Changement de la propriété visible par défaut de TFieldInfo = false
-Changement de la propriété FTextValues par défaut de TFieldInfo = ''
-Ajout d'une méthode setfldRealType qui affecte FTextValues pour le type fldRboolean
-Ajout d'une méthode isEqual (value :variant)
11/06/2001
-Ajout de la procedure Post (ctnobject)
01/06/2001
-InternalLocate (ctnobject)
  restauration de la propriété CtnMasterfields
30/05/2001
- CloneCtnObjectFrom
  ajout de Objdet.FillCtnMasterFields (self,nil);
- CloneCtnListCtnObject
  ajout de Objdet.FillCtnMasterFields (cible,nil);
08/04/2001
- InsertNode
  si le node est déjà lié enlève le lien (removenode)
20/03/2001
- Ajout de ResetTransaction
  change le Owner de la transaction de l'objet
15/08/2000
- Modification de TransfertToDataset
  Les blobs modifient dataset.state
01/08/2000
- Utilisation d'une seule transaction pour toute la descendance d'un objet
  La propriété CtnMastersource est affectée pour tous les objets
  elle permet de retrouver le premier ancetre qui posséde la transaction
31/07/2000
- Modification de l'appel de StartTransactionObject dans
  TCustomCtnObject.Store
  L'appel s'effectue quel que soit l'état de l'objet
- Modification de GetTransaction
??/07/2000
- Gestion du scroll des ctndatasets enfants
05/07/2000
- Nouvelle propriété LinkFieldByName
  réalise un lien par le nom des champs (défaut) ou sur l'ordre des champs
28/06/2000
- Modification de ClearAllcontent de TCustomCtnObject : vide également le
  detail de la liste si elle existe
16/06/2000
- Utilisation d'un TBitList (Word)  à la place des booleans dans TCustomCtnObject
- Utilisation des TTables supprimée
- Journaling supprimé
- Liste des FieldInfo ThreadSafe : utilisation de TThreadList
- Suppression du champ PropInfo : PPropInfo dans TFieldInfo
15/06/2000
- Ajout de la propriété DatabaseName
- procedure InternalCreateModel modifiée
  crée une query automatiquement
- Ajout d'une propriété à TAttribute
  AsDictioItem => renvoi automatiquement le libelé d'un champ associé à un dictionaire
  gére également les sous-dictionaires
24/05/2000
- Notification de TAttributesList;
17/05/2000
- Bug non trouvé dans procedure TCustomCtnObject.DisableControls;
05/05/2000
- Modification de la méthode d'accès aux property CtnPropTools.pas
18/04/2000
- Modification de la méthode load de la liste
  quand l'objet maitre n'existe pas initialise l'objet détail
04/04/2000
- Ajout d'un champ Order dans FieldInfo
  permettant de reclasser les attribut après un locate qui change l'ordre des attributs
- Modification du suppress du TCtnObject
  if QueryForLocate then
     QueryUnPrepare
)}
unit HeCtn;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  SysUtils,
  Variants,
{$ifndef Android}
  Windows,
  Messages,
{$endif}
{$ifdef android}
  fmx.Dialogs,
  FMX.grid,
  fmx.Controls,
  FMX.ExtCtrls,
  FMX.Forms,
  FMX.colors,
  System.UITypes,
  FMX.types,
  fmx.graphics,
{$else}
  Vcl.Dialogs,
  Vcl.grids,
  vcl.Controls,
  vcl.ExtCtrls,
  vcl.Forms,
  vcl.Graphics,
  StdVcl,
{$endif}
  Classes,
  data.DB,
  HeCtnModel,
{$ifndef Android}
   HeCtnSession,
   CtnSysTools,
   QuickRTTI,
{$else}
   Android.CtnSysTools,
   system.StrUtils,
{$endif}
   Collection,
   TypInfo,
   IDDictios;

const
 {Valeur d'incrémentation du champ idobj pour les objets détails}
  IncrementIdObj = 100;

{$ifdef Android}
type
  TIBCtnDataset = TDataset;
  TIBCtnDatasource = TDatasource;
  TIBCtnField = TField;
{$endif}


type
{Définition des type d'attribut en correspondance entre les champs de la base de donnée et les champs des objets métiers}
  DbiBPFieldType =
    (fldRString,fldRBoolean,fldRWord,fldRInteger,
     fldRSmallInt,fldRLongint,
     fldRDate,fldRTime,fldRMemo,fldRBinary,
     fldRAutoInc,fldRPxAutoInc,fldRDouble,fldRExtended,
     fldRBitMap,fldRDateTime,
     fldRJPEG,fldRSound,fldRStringList,
     fldRArrayOfReal48,fldRArrayOfSmallInt,fldRArrayOfDouble,
     fldRArrayOfByte,fldRColor,fldRFont,
     fldRXML,fldRHTML,fldRFileName,fldRImage,fldRMultiDictio,
     fldrLargeInt,fldRRTF,fldRUnknown);

const
{Table de correspondance entre les champs de la base de donnée et les champs des objets métiers}
  DbiBPFieldTypeMap :
    array [DbiBPFieldType] of TFieldType = (
    ftString,ftBoolean,ftWord,ftInteger,
    ftSmallInt, ftInteger,
    ftDate,ftTime,ftMemo,ftBlob,
    ftInteger,ftInteger,ftFloat,ftFloat,
    ftGraphic,ftDateTime,
    ftBlob,ftBlob,ftBlob,
    ftBlob,ftBlob,ftBlob,ftBlob,ftInteger,ftString,
    ftmemo,ftmemo,ftstring,ftBlob,ftString,
    ftLargeint,ftmemo,ftUnknown);

const
{Table de correspondance entre les champs de la base de donnée et les champs des objets métiers}
  DbiFieldTypeMap :
    array [TFieldType] of DbiBPFieldType = (
    fldRUnknown, fldRString, fldRSmallint, fldRInteger, fldRWord,
    fldRBoolean, fldRDouble, fldRDouble, fldRdouble, fldRDate, fldRTime, fldRDateTime,
    fldRunknown, fldRunknown, fldRPXAutoInc, fldRBinary, fldRMemo, fldRBitmap, fldRMemo,
    fldRunknown, fldRunknown, fldRunknown, fldRunknown, fldRunknown, fldRString,
    fldRLargeint, fldRunknown, fldRunknown, fldRunknown, fldRunknown, fldRBinary, fldRunknown,
    fldRString, fldRunknown, fldRunknown, fldRunknown, fldRDateTime, fldRunknown
{$ifdef VER185}
,fldRString, fldRString, fldRunknown, fldRunknown);
//ftWideChar, ftWideMemo, ftOraTimeStamp, ftOraInterval); // 38..41
{$else}
,fldRString, fldRString, fldRunknown, fldRunknown
//    ftFixedWideChar, ftWideMemo, ftOraTimeStamp, ftOraInterval, // 38..41
,fldRLongint, fldRSmallint, fldRSmallInt, fldRDouble,fldRunknown, fldRunknown, fldRunknown
//    ftLongWord, ftShortint, ftByte, ftExtended, ftConnection, ftParams, ftStream, //42..48
, fldRDouble,fldRunknown, fldRunknown
//    ftTimeStampOffset, ftObject, ftSingle); //49..51

    );
{$endif}

const
{}
  InitRepeatPause = 1000;  { pause before repeat timer (ms) }

type
{@exclude}
  TSetdbiBPFieldType = set of DbiBPFieldType;

type
{@exclude}
  AutoInc = longint;
  TAutoInc = longint;
{ Exception classes }
  ECtnDatasetInsertAppendError = class(Exception);

{CtnProperties 0 à 15 possibilités : stockage dans l'objet métiers de champs boolean
Usage interne}
const
  FCreateModel = 0;
  FChild =1;
  FMergetoMaster = 2;
  FActive = 3;
  FLoadResult = 4;
  FReadWrite = 5;
  FReadWriteChild = 6;
  FPrepareDictionary = 7;
  FCreateCtnLink = 8;
  FModified = 9;
  FCtnDatasetModel = 10;
  FLinkFieldByName = 11;
  FUseSoapAccess = 12;
  FObjectPooled = 13;
  FReadOnly = 14;
  FReadOnlyChild = 15;

type
  TAttribute = class;
  TAttributesList = class;
  TCtnFieldDesc = class;
  TCustomCtnObject = class;
  TCtnObjectList = class;
  TCustomCtnDataSet = class;
  TCtnDataSet = class;
  TCtnClass = class of TCustomCtnObject;
  TScrollingLoadTimer = class;
  TCtnList = class;

  TCtnObjectEnumerator = class
  private
    FIndex: Integer;
    FList: TCtnObjectList;
  public
    constructor Create(AList: TCtnObjectList);
    function GetCurrent: Pointer; inline;
    function MoveNext: Boolean;
    property Current: Pointer read GetCurrent;
  end;

  TCtnListEnumerator = class
  private
    FIndex: Integer;
    FList: TCtnList;
  public
    constructor Create(AList: TCtnList);
    function GetCurrent: Pointer; inline;
    function MoveNext: Boolean;
    property Current: Pointer read GetCurrent;
  end;


  {Classe de gestion de liste d'objets}
  TCtnList = class (TObjectStringList)
  private
    procedure InsertTo(value: TCustomCtnObject; var Cible: TCtnList);
  protected
    procedure InternalFreeObject(Item: tObject); override;
    procedure MoveTo (value : TCustomCtnObject; var Cible : TCtnList);
//    procedure InsertTo (value : TCustomCtnObject; var Cible : TCtnList);
    procedure MoveAllTo (var Cible : TCtnList; NewOwner : TComponent);
  public
    function GetEnumerator: TCtnListEnumerator;
  end;

  TCtnBlobFieldClass = class of TCtnBlobField;

  {Classe ancêtre de gestion des champ blob}
  TCtnBlobField = class (TPersistent)
  private
    FModified : boolean;
    FMemory : TMemoryStream;
    function GetPosition : longint;
    procedure SetPosition (value : longint);
    function GetSize : longint;
    procedure SetSize (value : longint);
    function GetAsString : string;
    procedure SetAsString (value : string);
  protected
    procedure Assign (Source: TPersistent); virtual;
  public
    constructor Create; virtual;
    destructor Destroy; override;
    procedure Clear;
    property Position : longint read GetPosition write SetPosition;
    function Seek(Offset: Longint; Origin: Word): Longint;
    property Size : longint read GetSize write SetSize;
    property Memory : TMemoryStream read FMemory write FMemory;
    procedure LoadFromFile (const AFileName : string);
    procedure SaveToFile (const AFileName : string);
    property AsString : string read GetAsString write SetAsString;
  end;

  {Classe de gestion des images Jpeg
<br>  @link(TCtnBlobField)}
  TCtnJPEGField = class (TCtnBlobField)
  end;

  {Classe de gestion des images
<br>  @link(TCtnBlobField)}
  TCtnImageField = class (TCtnBlobField)
  end;

  {Classe de gestion des annotations d'image
<br>  @link(TCtnBlobField)}
  TCtnIEVField = class (TCtnBlobField)
  end;

  {Classe de gestion des tableaux de réels (real48)
<br>  @link(TCtnBlobField)}
  TCtnArrayOfReal48Field = class (TCtnBlobField)
  private
    FSize : byte;
    FRowCount : integer;
    FColCount : integer;
    function GetCells(ACol, ARow: Integer): real;
    procedure SetCells(ACol, ARow: Integer; const Value: real);
  protected
    function GetOffSet (ACol, ARow: Integer) : longint;
    function GetAbsoluteOffSet (ACol: Integer) : longint;
    function GetAbsoluteCells(ACol: Integer): real;
    procedure SetAbsoluteCells(ACol: Integer; const Value: real);
  public
    constructor Create; override;
    property Cells[ACol, ARow: Integer]: real read GetCells write SetCells;
    property ColCount : integer read FColCount write FColCount;
    property RowCount : integer read FRowCount write FRowCount;
    property AbsoluteCells[ACol :Integer]: real read GetAbsoluteCells write SetAbsoluteCells; Default;
  end;

  {Classe de gestion des tableaux de double)
<br>  @link(TCtnBlobField)}
  TCtnArrayOfDoubleField = class (TCtnArrayOfReal48Field)
  private
    function GetCells(ACol, ARow: Integer): double;
    procedure SetCells(ACol, ARow: Integer; const Value: double);
    function GetAbsoluteCells(ACol: Integer): double;
    procedure SetAbsoluteCells(ACol: Integer; const Value: double);
  protected
  public
    constructor Create; override;
    property Cells[ACol, ARow: Integer]: double read GetCells write SetCells;
    property AbsoluteCells[ACol :Integer]: double read GetAbsoluteCells write SetAbsoluteCells; Default;
  end;

  {Classe de gestion des tableaux de byte)
<br>  @link(TCtnBlobField)}
  TCtnArrayOfByteField = class (TCtnArrayOfReal48Field)
  private
    function GetCells(ACol, ARow: Integer): byte;
    procedure SetCells(ACol, ARow: Integer; const Value: byte);
    function GetAbsoluteCells(ACol: Integer): byte;
    procedure SetAbsoluteCells(ACol: Integer; const Value: byte);
  protected
  public
    constructor Create; override;
    property Cells[ACol, ARow: Integer]: byte read GetCells write SetCells;
    property AbsoluteCells[ACol :Integer]: byte read GetAbsoluteCells write SetAbsoluteCells; Default;
  end;

  {Classe de gestion des tableaux de smallint)
<br>  @link(TCtnBlobField)}
  TCtnArrayOfSmallIntField = class (TCtnArrayOfReal48Field)
  private
    function GetCells(ACol, ARow: Integer): SmallInt;
    procedure SetCells(ACol, ARow: Integer; const Value: SmallInt);
  protected
  public
    constructor Create; override;
    property Cells[ACol, ARow: Integer]: SmallInt read GetCells write SetCells;
  end;

  {Classe de gestion des champs mémo)
<br>  @link(TCtnBlobField)}
  TCtnMemoField = class (TCtnBlobField)
  private
    FList   : TStringList;
    function GetLines : TStringList;
    procedure SetLines (value: TStringList);
    function GetAsString : String;
    procedure SetAsString (value: String);
  protected
  public
    constructor Create; override;
    destructor Destroy; override;
    property Lines : TStringList read GetLines write SetLines;
    procedure Assign (Source: TPersistent); override;
    property AsString : string read GetAsString write SetAsString;
  end;

  {Classe de gestion des champs mémo formaté)
<br>  @link(TCtnBlobField)}
  TCtnFmtMemoField = class (TCtnMemoField)
  end;

  {Classe de gestion des champs mémo XML)
<br>  @link(TCtnBlobField)}
  TCtnXMLMemoField = class (TCtnMemoField)
  end;

  {Classe de gestion des champs mémo RTF)
<br>  @link(TCtnBlobField)}
  TCtnRTFMemoField = class (TCtnMemoField)
  end;

  {Classe de gestion des champs mémo HTML)
<br>  @link(TCtnBlobField)}
  TCtnHTMLMemoField = class (TCtnMemoField)
  end;

  {Classe de gestion des flux blob}
  TCtnBlobStream = class (TStream)
  Private
    FField    : TBlobField;
    FDataset  : TCtnDataset;
    FModified : boolean;
    FMode     : TBlobStreamMode;
    FSource   : TCtnBlobField;
  public
    constructor Create (Field: TBlobField; Source : TCtnBlobField; Mode : TBlobStreamMode);
    destructor Destroy; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
    procedure Truncate;
  end;

  {Classe de gestion des flux blob compressé}
(*
  TCtnZLIBBlobStream = class (TCustomZlibStream)
  Private
    FField    : TBlobField;
    FDataset  : TCtnDataset;
    FModified : boolean;
    FMode     : TBlobStreamMode;
    FSource   : TCtnBlobField;
  public
    constructor Create (Field: TBlobField; Source : TCtnBlobField; Mode : TBlobStreamMode);
    destructor Destroy; override;
    function Write(const Buffer; Count: Longint): Longint; override;
    function Read(var Buffer; Count: Longint): Longint; override;
    function Seek(Offset: Longint; Origin: Word): Longint; override;
    procedure Truncate;
  end;
*)


{$ifndef Android}
  TStringDictio = type Ansistring;
{$else}
  TStringDictio = type string;
{$endif}

{Type d'entrée sortie des attributs des objets}
  TDbFieldInfoType = (dbftInputOutput, dbftInput, dbftOutput,dbftnone);

{Classe de gestion des descripteurs d'un attribut d'un objet.
<br>Ces descripteurs sont globaux à l'application
<br> Ils sont accessible en utilisant la function FieldInfoByName de l'objet propriétaire
<br>@link(FieldInfoByName)
}
  TFieldInfo = class (TObject)
  private
    FReadOnly: boolean;
    FVisible: boolean;
    FRequired: boolean;
    FDatabaseAccess : boolean;
    FPropertyName : string;
    FFieldName: string;
    FDisplayOrder : byte;
    FPosition : byte;
    FAlignment: TAlignment;
    FDisplayWidth: integer;
    FDisplayRows: integer;
    FDisplayLabel: string;
    FEditMask: string;
    FDefaultExpression: string;
    FValidChars: TFieldChars;
    FDisplayFormat: string;
    FEditFormat: string;
    FPrecision: Integer;
    FDisplayValues: string;
    FTextValues: array[Boolean] of string;
    FfldRealType : DbiBPFieldType;
    FfldSize : integer;
    FIdDictionnaire : longint;
    FChildLinkDico : string;
    FChildLinkUnit : string;
    FChildLinkEnabled : string;
    FMaxValue : integer;
    FMinValue : integer;
    fAutoInc : boolean;
    procedure LoadTextValues;
    procedure SetDisplayValues(const Value: string);
    procedure SetDisplayOrder(Value: byte);
    procedure SetPosition(Value: byte);
    function GetRealFieldType (AComponent : TComponent) : DbiBPFieldType;
    procedure SetfldRealType (value : DbiBPFieldType);
    procedure SetDictionary (value : dicIdType);
    function GetDictionary : dicIdType;
    procedure SetIDDictionary (value : longint);
    function GetIDDictionary : longint;
    procedure SetAutoInc (value : boolean);
    function GetAutoInc : boolean;
  protected
    constructor Create;
  public
    destructor Destroy; override;
    property ChildLinkEnabled : string read FChildLinkEnabled write FChildLinkEnabled;
{Défini le nom du champ dont le dictionnaire sera affecté par le choix réalisé pour ce champ
@code(
<br><hr>
<br>    Dictionary := diDicTypeEnnemi;
<br>     ChildLinkDictionary := 'IdEnnemi';)
}
    property ChildLinkDictionary : string read FChildLinkDico write FChildLinkDico;
{Défini le nom du champ qui reçoit l'unité affectée par le choix réalisé pour ce champ
@code(
<br><hr>
}
    property ChildLinkUnit : string read FChildLinkUnit write FChildLinkUnit;
    property Dictionary : dicIdType read GetDictionary write SetDictionary;
    property IDDictionary : longint read GetIDDictionary write SetIDDictionary;
    property RealType : DbiBPFieldType read FfldRealType write SetfldRealType;
    property Size : integer read FfldSize write FfldSize;
    property PropertyName : string read FPropertyName write FPropertyName;
    property FieldName: string read FFieldName write FFieldName;
    property Alignment: TAlignment read FAlignment write FAlignment;
    property ReadOnly: Boolean read FReadOnly write FReadOnly;
    property Required: Boolean read FRequired write FRequired;
    property DatabaseAccess: Boolean read FDatabaseAccess write FDatabaseAccess;
    property Visible: Boolean read FVisible write FVisible;
    property DisplayWidth: Integer read FDisplayWidth write FDisplayWidth;
{Pour un champ de typemémo, défini le nombre de ligne à afficher}
    property DisplayRows: Integer read FDisplayRows write FDisplayRows;
    property DisplayLabel: string read FDisplayLabel write FDisplayLabel;
    property DefaultExpression: string read FDefaultExpression write FDefaultExpression;
    property EditFormat: string read FEditFormat write FEditFormat;
    property DisplayFormat: string read FDisplayFormat write FDisplayFormat;
    property EditMask : string read FEditMask write FEditMask;
{Liste d'éléments proposés dans une liste déroulante}
    property DisplayValues: string read FDisplayValues write SetDisplayValues;
    property Precision: Integer read FPrecision write FPrecision;
    property ValidChars: TFieldChars read FValidChars write FValidChars;
    property MaxValue: Integer read FMaxValue write FMaxValue;
    property MinValue: Integer read FMinValue write FMinValue;
{Change l'ordre d'affichage du champ
<br>Par défaut l'ordre d'affichage des champs d'un objets est défini par le numéro des propriétés
<br>@code(
<br>property _01_Identobj
)
}
    property DisplayOrder : byte read FDisplayOrder write SetDisplayOrder;
    property Position : byte read FPosition write SetPosition;
    property AutoInc : boolean read GetAutoInc write setAutoInc;
  end;

{Classe de gestion de liste des description des attributs d'objets}
  TFieldInfoList = class (TObjectStringList)
  private
    FCtnObjectClassName : string;
    FDictionaryPrepared : boolean;
    FNameIdRecord : string;
    FNameIdObject : string;
    FNameIdOrdre : string;
    FSQLOrderByStatement : string;
  public
    property DictionaryPrepared : boolean read FDictionaryPrepared write FDictionaryPrepared;
    function ObjectOfName (const AName : string) : TFieldInfo;
    property SQLOrderbyStatement : string read FSQLOrderByStatement write FSQLOrderbyStatement;
    property NameIDRecord : string read FNameIDRecord write FNameIDRecord;
    property NameIdObject : string read FNameIDObject write FNameIDObject;
    property NameIdOrdre : string read FNameIDOrdre write FNameIDOrdre;
  end;

{Classe attribut d'un objet}
  TAttribute = class (TObject)
  private
    FOwner : TCustomCtnObject;
{$ifndef Android}
    _FdbField : TIBCtnField;
{$else}
    _FdbField : TField;
{$endif}
    FfieldInfo : TFieldInfo;
    FDBFieldInfo : TDbFieldInfoType;
    constructor Create (AOwner : TCustomCtnObject);
    function GetModified : boolean;
    procedure SetModified (value : boolean);
    function GetAsVarRec : TVarRec;
    function GetAsVariant : variant; virtual;
    procedure SetAsVariant (value : variant); virtual;
    function GetAsString : string; virtual;
    procedure SetAsString (value: string); virtual;
    function GetAsInteger : integer; virtual;
    procedure SetAsInteger (value: integer); virtual;
    function GetAsBoolean : boolean; virtual;
    procedure SetAsBoolean (value: boolean); virtual;
    function GetAsFloat : double; virtual;
    procedure SetAsFloat (value: double); virtual;
    function GetAsDate : TDate; virtual;
    procedure SetAsDate (value: TDate); virtual;
    function GetAsTime : TTime; virtual;
    procedure SetAsTime (value: TTime); virtual;
    function GetAsTimeStamp : integer; virtual;
    procedure SetAsTimeStamp (value: integer); virtual;
    function GetAsDateTime : TDateTime; virtual;
    procedure SetAsDateTime (value: TDateTime); virtual;
    function GetAsWord : Word; virtual;
    procedure SetAsWord (value: Word); virtual;
    function GetAsLongint : longint; virtual;
    procedure SetAsLongint (value: longint); virtual;
    function GetAsLargeint : int64; virtual;
    procedure SetAsLargeint (value: int64); virtual;

    function GetAsBlob : TCtnBlobField;
    procedure SetAsBlob (value: TCtnBlobField);
    procedure SetAsStream (value: TStream);
    function GetAsMemo : TStringList;
    procedure SetAsMemo (value: TStringList);
    function GetAsDictioItem : string; virtual;
    procedure SetAsDictioItem (value: string); virtual;
    function GetAsDictioItemReduit : string; virtual;
    procedure SetAsDictioItemReduit (value: string); virtual;
    function GetDictionary : integer;
    function GetMasterLinkDictionary : TAttribute;
    function GetMasterLinkEnabled : TAttribute;
    procedure ClearContent;
    procedure ClearBlob;
    function GetfldRealType : DbiBPFieldType;
    function GetName : string;
    procedure SetName (const value : string);
    procedure WriteToStream (stream : TStream);
    function IsNull : boolean;
    function IsValid : boolean;
    procedure SetBlob (value : TCtnBlobField);
    function GetBlob : TCtnBlobField;
    property Blob : TCtnBlobField read GetBlob write SetBlob;
    procedure SetFont (value : TFont);
    function GetFont : TFont;
    property Font : TFont read GetFont;
    procedure CreateCtnFieldDef(ADataSet : TDataset; AFldno : word);
    procedure CopyContentfrom (Source : TAttribute);
    function CompareTo (Source : TAttribute) : integer;
{$ifndef Android}
    procedure GetValueFromField (ParentList : TAttributesList; AField : TIBCtnField);
{$else}
    procedure GetValueFromField (ParentList : TAttributesList; AField : TField);
{$endif}
    procedure PutValueToField (ParentList : TAttributesList;AField : TField);
    procedure CreateAutoincValue (ParentList : TAttributesList;AField : TField);
    function GetAsJSON : string;
    procedure SetAsJSON (value : string);

    property AsStream : TStream write SetAsStream;
    procedure DoPrepareDictionary;
    function GetAsEdiXML : string;
    function GetAsEdiXML2 : string;
  protected
  public
    destructor Destroy; override;
    property Name : string read GetName write SetName;
    property Owner : TCustomCtnObject read FOwner;
    property Modified : boolean read getModified write SetModified;
    property FieldInfo : TFieldInfo read FFieldInfo write FFieldInfo;
    property AsDictioItem : string read GetAsDictioItem write SetAsDictioItem;
    property AsDictioItemReduit : string read GetAsDictioItemReduit write SetAsDictioItemReduit;
    property AsIdDictio : integer read GetAsInteger write SetAsInteger;
    property AsLongint : longint read GetAsLongint write SetAsLongint;
    property AsLargeint : largeint read GetAsLargeint write SetAsLargeint;
    property AsInteger : integer read GetAsInteger write SetAsInteger;
    property AsVariant : Variant read GetAsVariant write SetAsVariant;
    property AsVarRec : TVarRec read GetAsVarRec;
    property AsBoolean : boolean read GetAsBoolean write SetAsBoolean;
    property AsString : string read GetAsString write SetAsString;
    property AsTime : TTime read GetAsTime write SetAsTime;
    property AsTimeStamp : integer read GetAsTimeStamp write SetAsTimeStamp;
    property AsDate : TDate read GetAsDate write SetAsDate;
    property AsDateTime : TDateTime read GetAsDateTime write SetAsDateTime;
    property AsFloat : double read GetAsFloat write SetAsFloat;
    property AsWord : word read GetAsWord write SetAsWord;
    property AsBlob : TCtnBlobField read GetAsBlob write SetAsBlob;
    property AsMemo : TStringList read GetAsMemo write SetAsMemo;
    function HaveDictio : boolean;
    function isEqual (value : variant) : boolean;
    function IsBlob : boolean;
    property DBFieldinfo: TDbFieldInfoType read FDBFieldInfo write FDBFieldInfo;
    function DBDataType : TFieldType;
	  procedure syncChildDictionary;
	  procedure syncChildUnit;
    function AsTag (const ATagName : string='') : string;
    function AsTagDate (const ATagName : string='') : string;
    property AsEdiXml : string read GetAsEdiXml;
    property AsEdiXml2 : string read GetAsEdiXml2;
    property AsJSon : string read GetAsJSon;
    procedure CopyContentToObject (Target : TObject);
    procedure CopyContentfromObject (Source : TObject);
    procedure GetValueFromParam (ParentList : TAttributesList;AParam : TObject);
    procedure PutValueToParam (ParentList : TAttributesList;AParam : TObject); overload;
    procedure PutValueToParam (ParentList : TAttributesList; AParamIndex : integer); overload;
    property RealType : DbiBPFieldType read GetfldRealType;
  end;

{Classe attribut supplèmentaire d'un objet}
  TAttributeEx = class (TAttribute)
  private
    FfieldIdObj : integer;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); virtual; abstract;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); virtual; abstract;
    function GetAsVariant : variant; override;
    procedure SetAsVariant (value : variant); override;
  public
    destructor Destroy; override;
  end;

{Classe attribut supplèmentaire de type chaine de caractères d'un objet}
  TStringAttribute = class (TAttributeEx)
  private
    fValue : string;
    constructor Create (AOwner : TCustomCtnObject);
    function GetAsString : string; override;
    procedure SetAsString (value: string); override;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); override;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); override;
  public
  end;

{Classe attribut supplèmentaire de type nom de fichier d'un objet}
  TFileNameAttribute = class (TStringAttribute)
  private
  end;

{Classe attribut supplèmentaire de type texte multi dictio d'un objet}
  TMultiDictioAttribute = class (TStringAttribute)
  private
  end;

{Classe attribut supplèmentaire de type mémo d'un objet}
  TMemoAttribute = class (TStringAttribute)
  private
  end;

{Classe attribut supplèmentaire de type integer d'un objet}
  TIntegerAttribute = class (TAttributeEx)
  private
    fValue : int64;
    function GetAsString : string; override;
    procedure SetAsString (value: string); override;
    function GetAsDictioItem : string; override;
    procedure SetAsDictioItem (value: string); override;
    function GetAsInteger : integer; override;
    procedure SetAsInteger (value: integer); override;
    function GetAsWord : Word; override;
    procedure SetAsWord (value: Word); override;
    function GetAsLongint : longint; override;
    procedure SetAsLongint (value: longint); override;
    function GetAsLargeInt : int64; override;
    procedure SetAsLargeint (value: int64); override;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); override;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); override;
  end;

  {Classe attribut supplèmentaire de type integer d'un objet}
  TInt64Attribute = class (TIntegerAttribute)
  private
  end;

{Classe attribut supplèmentaire de type boolean d'un objet}
  TBooleanAttribute = class (TAttributeEx)
  private
    fValue : boolean;
    function GetAsString : string; override;
    procedure SetAsString (value: string); override;
    function GetAsBoolean : boolean; override;
    procedure SetAsBoolean (value: boolean); override;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); override;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); override;
  end;

{Classe attribut supplèmentaire de type date d'un objet}
  TDateTimeAttribute = class (TAttributeEx)
  private
    fValue : TDateTime;
    function GetAsInteger : integer; override;
    procedure SetAsInteger (value: integer); override;
    function GetAsString : string; override;
    procedure SetAsString (value: string); override;
    function GetAsDate : TDate; override;
    procedure SetAsDate (value: TDate); override;
    function GetAsTime : TTime; override;
    procedure SetAsTime (value: TTime); override;
    function GetAsTimeStamp : integer; override;
    procedure SetAsTimeStamp (value: integer); override;
    function GetAsDateTime : TDateTime; override;
    procedure SetAsDateTime (value: TDateTime); override;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); override;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); override;
  end;

{Classe attribut supplèmentaire de type double d'un objet}
  TDoubleAttribute = class (TAttributeEx)
  private
    fValue : double;
    procedure CopyValueTo (ValueObject : TCustomCtnObject); override;
    procedure CopyValueFrom (ValueObject : TCustomCtnObject); override;
    function GetAsString : string; override;
    procedure SetAsString (value: string); override;
    function GetAsFloat : double; override;
    procedure SetAsFloat (value: double); override;
  end;

{Classe de gestion des listes d'attributs des objets}
  TAttributesList = class (TCtnList)
  private
    FOwner : TCustomCtnObject;
    FIdRecordAttr : TAttribute;
    FIdObjectAttr : TAttribute;
    FIdOrdreAttr : TAttribute;
    FSetupDbFields : boolean;
    procedure SetSQLOrderbyStatement (const value : string);
    function GetSQLOrderByStatement : string;
    procedure SetNameIDRecord (const value : string);
    function GetNameIDRecord : string;
    procedure SetNameIdObject (const value : string);
    function GetNameIdObject : string;
    procedure SetNameIdOrdre (const value : string);
    function GetNameIdOrdre : string;
    function GetIDRecordValue : longint;
    procedure SetIDRecordValue  (value : longint);
    function GetIdObjectValue : longint;
    procedure SetIdObjectValue (value : longint);
    function GetIdOrdreValue : longint;
    procedure SetIdOrdreValue (value : longint);
    function GetFields (index : integer):TAttribute;
    procedure ClearContent;
    procedure ClearBlobs;
    function GetTextStrFromStream(const Value: string) : TStringList;
    procedure ReadFromStream (stream : TStream);
    procedure WriteToStream (stream : TStream);
    function GetAsString : string;
    function GetAsString2 : string;
    function GetAttributesAsString : string;
    function GetAttributesAsString2 : string;
    procedure OrderPositionList;
    procedure OrderDisplayOrderList;
    function GetAsEdiXML : string;
    procedure SetAsEdiXML (value : string);
    //fonctions temporaires pendant la mise au point des exports
    function GetAsEdiXML2 : string;
    procedure SetAsEdiXML2 (value : string);
    function GetAsCSV : string;
    procedure SetAsCSV (value : string);
    function GetAsCSV2 : string;
  protected
    procedure GetFieldNames (List: TStrings);
    constructor Create (AOwner : TCustomCtnObject);
    function GetKeyNameIdRecord : string;
    function IsValid : boolean;
    procedure CopyContentfrom (Source : TAttributesList;CopyKeyField : boolean = true); overload;
    procedure CopyContentfrom (Source : TAttributesList; FieldNames,WithoutFieldNames : array of string); overload;
    procedure CreateDbFields (Aowner : TComponent; ADataSet : TIBCtnDataset);
    procedure DestroyDbFields;
    procedure CreateCtnFieldsDef(ADataSet : TDataset);
    procedure TransferFromTable;
    procedure TransferToTable;
    procedure TransferToDataset (ADataset : TDataset);
    procedure TransferFromDataset (ADataset : TDataset);
    procedure TransferToKey;
    procedure CreateAutoincValue;
{Met à jour les paramètres SQL d'un dataset à partir des données de l'objet}
    procedure TransferToParams(ADataset : TDataset);
    procedure TransferFromParams;
    procedure TransferMasterToParams(CtnMasterSource : TCustomCtnObject);
    procedure DoPrepareDictionary;
    property IdRecordValue: longint read GetIdRecordValue write SetIDRecordValue;
    property NameIdRecord: string read GetNameIdRecord write SetNameIdRecord;
    property IdObjectValue: longint read GetIdObjectValue write SetIdObjectValue;
    property IdOrdreValue: longint read GetIdOrdreValue write SetIdOrdreValue;
    property NameIdObject: string read GetNameIdObject write SetNameIdObject;
    property NameIdOrdre: string read GetNameIdOrdre write SetNameIdOrdre;
    property SQLOrderByStatement: string read GetSQLOrderByStatement write SetSQLOrderByStatement;
    procedure CreateFieldFromProperty (const APropName : string; Prop : PPropInfo);
    function CreateDbField(AOwner : TComponent; ADataSet : TIBCtnDataset; const FieldName : string ) : TIBCtnField;
    function CreateAttribute (AFieldType : DbiBPFieldType) : TAttribute;
{Crée les champs calculés pour le CtnDataset associé à l'objet
<br>@link(TCustomCtnDataset)}
    function CreateDbCalcField(AOwner : TComponent; ADataSet : TDataset; const FieldName : string;
                                               FieldClass : TFieldClass; Size : Word ) : TField;
    property Fields [index : integer] : TAttribute read GetFields; default;
    procedure Notification( AComponent : TComponent; Operation : TOperation ); virtual;
    procedure SetDBFieldInfo (attributs : array of string; Value : TDBFieldInfoType);
    procedure ResetDBFieldInfo (Value : TDBFieldInfoType);
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format xml}
    property AsEdiXML : string read GetAsEdiXMl write SetAsEdiXml;
		property AsEdiXML2 : string read GetAsEdiXMl2 write SetAsEdiXml2;
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format csv}
    property AsCSV : string read GetAsCSV write SetAsCSV;
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format csv
    ne renvoi pas le contenu des clé et de idrecord}
    property AsCSV2 : string read GetAsCSV2 write SetAsCSV;
  public
    destructor Destroy; override;
    function SelectColumns (AddTableName : Boolean = false): string;
    function ItemByName (const AName : string) : TAttribute;
  end;

{Classe de gestion d'une liste d'attributs de 1 ou plusieurs objets associé dans une liaison 1-1 pour le ctndataset associé
<br>@link(TCustomCtnDataset)}
  TCtnDatasetAttributesList = class (TCtnList)
  private
    FMasterOwner : TCustomCtnObject;
    procedure SetModified (value : boolean);
    function GetFields (index : integer):TAttribute;
    function GetAttrFromField (value : TField) : TAttribute;
  protected
    procedure CreateCtnFieldsDef(ADataSet : TDataset);
    property Modified : boolean write SetModified;
    procedure OrderDisplayOrderList;
  public
    reseted : boolean;
    function ItemByName (const AName : string) : TAttribute;
    Property Fields [index : integer] : TAttribute read GetFields;
  end;


{Type d'événement utilisé dans les objets métiers
<br>@link(TCustomCtnObjetc)}
  TDBListEvent = procedure (Sender: TObject; List: TCtnObjectList) of object;
{Type d'événement utilisé dans les objets métiers
<br>@link(TCustomCtnObjetc)}
  TCtnModifyEvent = procedure (Sender: TObject; Status: byte) of object;
{Type d'événement utilisé dans les objets métiers
<br>@link(TCustomCtnObjetc)}
  TCtnIPSessionEvent = procedure (Sender: TObject; var IP: string) of object;
{Type d'événement utilisé dans les objets métiers
<br>@link(TCustomCtnObjetc)}
  TCtnSQLWhereEvent = procedure (Sender: TObject; var WhereClause: string) of object;

(*
  TAttributeValidation = class helper for TCustomCtnObject
{$IFDEF DEBUG}
  private
    procedure IntValidateAttributes(FReturnAddress: UIntPtr);
{$ENDIF}
  protected
    procedure ValidateAttributes;
  end;
*)

  Table = class(TCustomAttribute)
  private
    FTableName: string;
  public
    constructor Create(const aTableName : string);
    property TableName : string read FTableName write FTableName;
  end;

  PrimaryKeyFieldCount = class(TCustomAttribute)
  private
    FKeyFieldCount: integer;
  public
    constructor Create(const aKeyFieldCount : integer);
    property KeyFieldCount : integer read FKeyFieldCount write FKeyFieldCount;
  end;

{Classe ancêtre des objets métiers}
  TCustomCtnObject = class (TComponent)
  private
    FCtnProperties : TBitList;
    FCtnDataSet : TCustomCtnDataSet;
    FCtnMaster : TCustomCtnObject;
    FCtnMasterSource : TCustomCtnObject;
    FCtnMasterFields : string;
    FCtnParentList: TCtnObjectList;
    FObjectNodes : TCtnObjectList;
    FObjectList : TCtnObjectList;
    FKeyFieldCount : integer;
    FModel : TCtnModel;
    FAttributes : TAttributesList;
    FCtnDatasetAttributes : TCtnDatasetAttributesList;
    FScrollingTimer : TScrollingLoadTimer;
    FOnCtnLinkChange : TNotifyEvent;
    FOnBeforeLoadList : TDBListEvent;
    FOnAfterLoadList : TDBListEvent;
    FOnBeforeStoreList : TDBListEvent;
    FOnAfterStoreList : TDBListEvent;
    FOnAfterLoad : TNotifyEvent;
    FOnAfterStore : TNotifyEvent;
    FOnGetIPSession : TCtnIPSessionEvent;
    FOnModify : TCtnModifyEvent;
    FOnDatasetError : TDataSetErrorEvent;
    FCtnSession : TCtnSession;
    FAliasDatabase : string;
    FOnAfterCreateObject : TNotifyEvent;
    FOnSQLSelectWhere : TCtnSQLWhereEvent;
{$ifndef Android}
    function GetAsXML : string;
    procedure SetAsXML (value : string);
    function GetAsEdiXML : string;
    procedure SetAsEdiXML (value : string);
    function GetAsCSV : string;
    function GetAsCSV2 :string;
    procedure SetAsCSV (value : string);
    function GetModifiedAsXML : string;
{$else}
{$endif}
    function GetAsJSON : string;
    procedure SetAsJSON (value : string);
    function GetAsString : string;
    function GetAsString2 : string;
    function GetChild : boolean;
    procedure SetChild (value: boolean);
    procedure SetLoadResult (value : boolean);
    function GetLoadResult : boolean;
    function GetCreateCtnLink : boolean;
    function GetReadWrite : boolean;
    procedure SetReadWrite (value: boolean);
    function GetReadWriteChild : boolean;
    procedure SetReadWriteChild (value: boolean);
    function GetReadOnlyChild : boolean;
    procedure SetReadOnlyChild (value: boolean);
    function GetReadOnly : boolean;
    procedure SetReadOnly (value: boolean);
    function GetLinkFieldByName : boolean;
    procedure SetLinkFieldByName (value: boolean);
    function GetUseSoapAccess : boolean;
    procedure SetUseSoapAccess (value: boolean);
    function GetObjectpooled : boolean;
    procedure SetObjectPooled (value: boolean);

{$ifndef Android}
    function GetSuppressedItemsAsXML : string;
    procedure SetSuppressedItemsAsXML (value : string);
    function GetSuppressedNodesAsXML : string;
    procedure SetSuppressedNodesAsXML (value : string);
{$else}
{$endif}
    function GetOneModified : boolean;
    function GetSuppressedItemsCount : integer;
    function GetSuppressedNodesCount : integer;
    function GetKeyFieldCount2 : integer;
    function GetKeyFieldCount : integer;
    procedure SetKeyFieldCount (value: integer);
    function GetKeyFieldDef : string;
    function GetValueKeyFieldDefFromDataset (Source : TIBCtnDataset): variant;
    procedure SetValueKeyFieldDef (Source : TIBCtnDataset);
    function GetValueKeyFieldDef : variant;
    function GetModifiedStatus : byte;
    procedure SetCtnMaster (value : TCustomCtnObject);
    procedure SetCtnParentList (value : TCtnObjectList);
    procedure SetObjectList (value : TCtnObjectList);
    function GetObjectListCount: Integer;
    function GetParentListCount: Integer;
    function GetCtnDetailParentList : TCustomCtnObject;
    procedure SetModel(Value: TCtnModel);
    function GetModel: TCtnModel;
    function GetMasterFields: string;
    procedure SetMasterFields(const Value: string);
{$ifndef Android}
    procedure SetMasterSource(Value: TIBCtnDataSource);
    function GetMasterSource: TIBCtnDataSource;
{$else}
    procedure SetMasterSource(Value: TDataSource);
    function GetMasterSource: TDataSource;
{$endif}
    function GetCtnDataSet: TCustomCtnDataSet;
    procedure SetCtnDataSet(value: TCustomCtnDataSet);
    function GetCtnDataSetModel: TCustomCtnDataSet;
    procedure SetCtnDataSetModel(value: TCustomCtnDataSet);
    procedure ActiveCtnDatasetModel;
    procedure DeActiveCtnDatasetModel;
    procedure SetModelActive (value : boolean);
    function GetModelActive : boolean;
    procedure SetActive (value : boolean);
    function GetActive : boolean;
    procedure SetupFields;
    procedure SetNameIDRecord (const value : string);
    function GetNameIDRecord : string;
    procedure SetNameIDObject (const value : string);
    function GetNameIDObject : string;
    procedure SetNameIDOrdre (const value : string);
    function GetNameIDOrdre : string;
    procedure SetSQLOrderByStatement (const value : string);
    function GetSQLOrderByStatement : string;
    function GetIdObjectValue : longint;
    procedure SetIdObjectValue (value : longint);
    function GetIdOrdreValue : longint;
    procedure SetIdOrdreValue (value : longint);
    procedure CtnLinkChange;
    procedure SetPrepareDictionary (value : boolean);
    function GetPrepareDictionary : boolean;
    procedure DoBeforeLoadList;
    procedure DoBeforeStoreList;
    procedure DoAfterLoadList;
    procedure DoAfterStoreList;
    procedure DoAfterLoad;
    procedure DoAfterStore;
    procedure DoOnModify;
    function GetObjectItems (index : integer) : TCustomCtnObject;
    function GetObjectDetails (index : integer) : TCustomCtnObject;
    function GetCreateModel : boolean;
    procedure SetCreateModel (value : boolean);
    procedure SetMergetoMaster (value : boolean);
    function GetMergetoMaster : boolean;
    function GetCtnDatasetAttributes : TCtnDatasetAttributesList;
    procedure SelectRecords (var OldActive : boolean);
    procedure DoDatasetError (DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
    function GetCountModified : integer;
    procedure CloneCtnObjectFrom (Source : TCustomCtnObject);
    procedure CloneCtnListCtnObject (Cible : TCustomCtnObject);
    procedure CloneCtnNodesCtnObject (Cible : TCustomCtnObject);
    function CloneAndInsertNode (SourceNode : TCustomCtnObject) : TCustomCtnObject;
    procedure ClearBlobs;
    procedure SetCtnDetail (value : TCustomCtnObject);
    function GetCtnDetail : TCustomCtnObject;
    function GetIdentificationRecord : longint;
    procedure SetIdentificationRecord  (value : longint);
    procedure CloneModel (Source : TCustomCtnObject);
    function GetCtnMasterSource: TCustomCtnObject;
    procedure SetCtnMasterSource(Value: TCustomCtnObject);
{$ifndef Android}
    function GetDataSource: TIBCtnDataSource;
{$else}
    function GetDataSource: TDataSource;
{$endif}
    function QueryLocate : boolean;
    function CreateSQLOrderBy : string;
    function InternalCreateSQLSelectWhere (callEvent : boolean= true) : String;
    function GetAttributesAsString: string;
    function GetAttributesAsString2: string;
    property Child : boolean read GetChild write setChild;
    property ModelActive: boolean read GetModelActive write SetModelActive;
    function GetAttributesCount : integer;
    procedure CreateFieldsFromProperty;
    procedure FillCtnMasterFieldsToChild (SourceCtnDetail : TCustomCtnObject);
    function ValueCtnMasterFieldsNull : boolean;
    function GetKeyFieldCountFromCtnMasterFields : integer;
    procedure TransferToParams;
    procedure TransferMasterToParams(ACtnMasterSource,ACtnDetail : TCustomCtnObject);
    procedure TransferFromTable;
    procedure TransferToTable;
{$ifndef UseSoapOnly}
//public    function GetTransaction : TCtnCustomFIBTransaction;
//public    function InternalGetTransaction : TCtnCustomFIBTransaction;
{$ifdef UseFIBFibPlus}
    function GetDatasetTransaction : TComponent;
//public    function GetDatasetDatabase : TCtnFIBDatabase;
{$endif}
{$endif}
    property CtnDataSetModel: TCustomCtnDataSet read GetCtnDataSetModel write SetCtnDataSetModel;
    procedure ScrollCtnDataset;
    procedure InternalSuppress;
    procedure LoadExtendedAttributesValue;
    procedure StoreExtendedAttributesValue;
    procedure SuppressExtendedAttributesValue;
    procedure DoAfterCreateObject;
  protected
{$ifndef Android}
    {@exclude}
    function GetInternalAsEdiXML : string; virtual;
    {@exclude}
    function GetInternalAsEdiXML2 : string; virtual;
    //Genere une description exhaustive de l'objet et de sees enfants au format XML (fonctions temporaire pr mise au point)
    {@exclude}
    function GetAsEdiXML2 : string; virtual;
    {@exclude}
    procedure SetAsEdiXML2 (value : string); virtual;
    {@exclude}
    function GetInternalAsCSV : string; virtual;
    {@exclude}
    function GetInternalAsCSV2 : string; virtual;
{$else}
{$endif}
    {Fonction à surcharger pour fournir le nom de la table associée
    <br>
    function TNomdeClasse.getTableName: String;
    begin
      result:='nom de la table';
    end;
    }
    function GetTableName : string; virtual;
    function GetTablePrefix : string; virtual;
    {@exclude}
    function GetTableName2 : string;
    function InternalGetAliasDatabase : string;
    {Fonction à surcharger pour fournir le nom de l'alias de base de données associée
    <br>
    function TNomdeClasse.getAliasDatabase: String;
    begin
      result:='hector_base';
    end;
    }
    function GetAliasDatabase : string; virtual;
    {@exclude}
    procedure SetAliasDatabase (value: string); virtual;
    {@exclude}
    procedure SetModified (Value : boolean); virtual;
    {@exclude}
    procedure SetAllModified (Value : boolean); virtual;
    {@exclude}
    function GetModified : boolean; virtual;
    {
    procedure surchargeable pour définir des liaison maitres détails
@code(
<br><hr>    Exemple :
<br>procedure TMasterCtnHECDIs_detail.SetCreateCtnLink(value: boolean);
<br>var
<br>  CtnList : TCtnObjectList;
<br>begin
<br>  if Value = CreateCtnLink then exit;
<br>  if Value then
<br>     begin
<br>       CtnList := TCtnObjectlist.Create (Self);
<br>       CtnList.CtnMaster := self;
<br>       CtnList.CtnDetail := TCtnHecDis_detail.CreateWithDataset (Self);
<br>//       CtnList.CtnDetail.LinkFieldbyName := false;
<br>     end;
<br>  inherited SetCreateCtnLink (value);
<br>end;
)
<br>
@link(LinkFieldbyName)
    }
    procedure SetCreateCtnLink (value : boolean); virtual;
    {procedure surchargeable pour définir des liaisons 1:1
    @code(
<br><hr>    Exemple :
<br>procedure TMasterCtnHecDon50.SetCreateCtnNodes (value : boolean);
<br>begin
<br>  if Value then
<br>     begin
<br>  Result := GetNodeByClassName (TMasterCtnHecMon50.ClassName) as TMasterCtnHecMon50;
<br>       InsertNode (TMasterCtnHecMon50.CreateWithDataset (self)).CreateCtnLink := true;
<br>     end;
<br>end;)

<br>  @link(GetNodeByClassName)

    }
    procedure SetCreateCtnNodes (value : boolean); virtual;
    {@exclude}
    procedure InternalCreateModel; virtual;
    {funtion surchargeable permettant de définir la classe ancêtre à instancier pour
    les objets détails d'une liaison maitre détail}
    function GetChildCtnClass : TCtnClass; virtual;
    {@exclude}
    procedure QueryPrepare(ACtnMasterSource: TCustomCtnObject);
    {funtion surchargeable permettant de définir le code sql à affecter dans la claus where
<br>@code(
<br>    Exemple :
    )
    }
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; virtual;
    function CreateSQLSelect : string; virtual;
    function CreateLocateSQLSelect : string; virtual;
    function CreateSQLUpdate : string; virtual;
    function CreateSQLDelete : string; virtual;
    function CreateSQLInsert : string; virtual;
    function CreateSQLUpdateOrInsert : string; virtual;
    {@exclude}
    procedure CreateSQLDefaultParams;
    {@exclude}
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); virtual;
    {@exclude}
    procedure AddSQLParam (AParamName : String; aParamIndex : integer=-1);
    {@exclude}
    function CreateCalcField(ADataset : TDataset; const FieldName : string; FieldClass : TFieldClass; Size : Word ) : TField;
    {@exclude}
    function QueryForLocate : boolean; virtual;
    {
    Est appelée après le create et après le load quand l'objet n'est pas trouvé dans la base de donnée
    Permet de mettre des valeurs par defaut pour un objet vide
    }
    procedure InitDefaultValues; virtual;
    {@exclude}
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;
{$ifndef Android}
    property MasterSource: TIBCtnDataSource read GetMasterSource write SetMasterSource;
    property DataSource: TIBCtnDataSource read GetDataSource;
{$else}
    property MasterSource: TDataSource read GetMasterSource write SetMasterSource;
    property DataSource: TDataSource read GetDataSource;
{$endif}
    property OnAfterLoadList: TDBListEvent read FOnAfterLoadList write FOnAfterLoadList;
    property OnAfterStoreList: TDBListEvent read FOnAfterStoreList write FOnAfterStoreList;
    property OnBeforeLoadList: TDBListEvent read FOnBeforeLoadList write FOnBeforeLoadList;
    property OnBeforeStoreList: TDBListEvent read FOnBeforeStoreList write FOnBeforeStoreList;
    property OnAfterLoad: TNotifyEvent read FOnAfterLoad write FOnAfterLoad;
    property OnAfterStore: TNotifyEvent read FOnAfterStore write FOnAfterStore;
    property OnAfterCreateObject: TNotifyEvent read FOnAfterCreateObject write FOnAfterCreateObject;
    procedure RemoveNode (node : TCustomCtnObject);
    {Cherche dans la liste gérant les objets noeuds (liaison 1:1) s'il existe un objet
    de la classe AClassName
    }
    function GetNodeByClassName (const AClassName : string) : TCustomctnObject;
    {@exclude}
    procedure DoPrepareDictionary;
    {@exclude}
    procedure GotoCurrent (ADataset : TIBCtnDataset; const UseDataset : boolean = true);
    {@exclude}
    procedure GotoCurrentCtnMasterSource (ASource : TCustomctnObject);
    {@exclude}
    function StartTransactionObject : boolean;
    {@exclude}
    function CommitObject : boolean;
    {@exclude}
    function ApplyUpdatesObject : boolean;
    {@exclude}
    function RollBackObject: boolean;
    {@exclude}
    function InternalLocateUpdate(const KeyFields: string; const KeyValues: Variant; DoStore : boolean): Boolean;
    {@exclude}
    procedure InternalLoad;
    {@exclude}
    procedure InternalStore;
    {@exclude}
    function InternalDatasetLocate(const KeyFields: string; const KeyValues: Variant; Options: TLocateOptions): Boolean;
    {@exclude}
    function GetObjectName : string; virtual;
  public
  {Constructeur de la classe. Doit être surchargé pour les instances de classe héritées
@code(
<br><hr> Exemple :
<br>constructor TCustCtnHECENN50.Create (AOwner : TComponent);
<br>begin
<br>  inherited Create (AOwner);
<br>  NameIdRecord := stIdRecord;
<br>  NameIdObject := stIdobj;
<br>  NameIdOrdre := stIdOrdre;
<br>  SQLOrderByStatement := 'IDORDRE ASC';
<br>  KeyFieldCount:=4;
<br>end;
<br>

)
<br>@link(nameidrecord)
<br>@link(nameidobject)
<br>@link(nameidordre)
<br>@link(SQLOrderByStatement)
<br>@link(KeyFieldCount)
  }
    constructor Create (AOwner : TComponent); override;
    {Crée un objet et crée le composant Tdataset associé}
    constructor CreateWithDataset (AOwner : TComponent); overload;
    {Crée un objet et crée le composant Tdataset associé}
    constructor CreateWithDataset (ACtnSession : TCtnSession); overload;
    {Crée un objet et crée le composant Tdataset associé}
    constructor CreateWithDataset (AOwner : TComponent; ACtnSession : TCtnSession); overload;
    {Crée un objet et crée le composant Tdataset associé}
    constructor CreateWithDataset (AOwner : TComponent; ACtnSession : TCtnSession; const AAliasDatabase : string); overload;
    {Crée une classe du type classname}
    class function CreateClasse (aOwner : TComponent; aClassname : string; aCreateDataset : boolean) : TCustomCtnObject; overload;
    class function CreateClasse (aOwner : TComponent; aClassname : string; aCreateDataset : boolean;ACtnSession : TCtnSession) : TCustomCtnObject; overload;
    destructor Destroy; override;
    {Retourne la structure de description d'un attribut méthode de classe. Ne nécessite pas un objet instancié}
    class function FieldInfoByName (const AName: string) : TFieldInfo;
    {Retourne un objet de type TCtnFieldDesc de description de l'attribut de nom AName}
    function FieldDescByName (const AName: String) : TCtnFieldDesc;
    {Ajoute un champ supplèmentaire à l'objet}
    function AddExtendedAttribute (const AFieldName,ADisplayLabel : String;AFieldSize : integer;AFieldType : dBiBPFieldType;
                                   AFieldReadOnly,AFieldVisible,AFieldRequired : boolean;AFieldDictionary : dicIDType) : TAttribute; overload;
    {Ajoute un champ supplèmentaire à l'objet}
    function AddExtendedAttribute (NewAttribute : TCtnFieldDesc) : TAttribute; overload;
    {Supprime le champ supplèmentaire de nom AFieldName}
    procedure DeleteExtendedAttribute(const AFieldName : string);
    {Charge depuis la base de donnée les champs supplèmentaires}
    procedure LoadExtendedAttributes;
    {Enregistre dans la base de donnée les champs supplèmentaires}
    procedure StoreExtendedAttribute (AName : string);
    {Enregistre dans la base de donnée les champs de l'objet}
    procedure StoreObjDesc;
    {Supprime dans la base de donnée les champs supplèmentaires}
    procedure SuppressExtendedAttribute (AName : string);
    {Vide les objets en attente de suppression}
    procedure ClearSuppressedItems;
    {Procedure virtuelle appelée lors de la création d'un objet détail.
    Dans la méthode surchargée on peut instancier certaine propriétés de l'objet détail}
    procedure SetupChildCtnObject (Owner : TCtnObjectList); virtual;
    {Méthode de classe à surcharger pour décrire les attributs d'un objet
@code(
<br><hr> Exemple :
<br>class procedure TCustCtnHECENN50.SetupFieldsProperties;
<br>begin
<br>   with FieldInfoByName ('DateRealisation') do
<br>   begin
<br>     Alignment := taCenter;
<br>     ReadOnly := false;
<br>     Required := false;
<br>     DisplayWidth := 0;
<br>     DisplayLabel := 'Date Réalisation ';
<br>     EditMask := '';
<br>     Visible := true;
<br>     Dictionary := diDicVide;
<br>     ChildLinkDictionary := '';
<br>     DisplayFormat := 'dd/mm/yyyy';
<br>   end;
<br>   with FieldInfoByName ('IdTypeEnnemi') do
<br>   begin
<br>     Alignment := taRightJustify;
<br>     ReadOnly := false;
<br>     Required := false;
<br>     DisplayWidth := 30;
<br>     DisplayLabel := 'Type Ennemi';
<br>     EditMask := '';
<br>     Visible := true;
<br>     Dictionary := diDicTypeEnnemi;
<br>     ChildLinkDictionary := 'IdEnnemi';
<br>     DisplayFormat := '';
<br>     EditFormat := '';
<br>   end;
<br>   with FieldInfoByName ('IdEnnemi') do
<br>   begin
<br>     Alignment := taLeftJustify;
<br>     ReadOnly := false;
<br>     Required := false;
<br>     DisplayWidth := 30;
<br>     DisplayLabel := 'Nom Ennemi';
<br>     EditMask := '';
<br>     Visible := true;
<br>     Dictionary := diDicAdventices;
<br>     ChildLinkDictionary := 'IdStade';
<br>     DisplayFormat := '';
<br>     EditFormat := '';
<br>   end;
<br>   with FieldInfoByName ('Infestation') do
<br>   begin
<br>     Alignment := taLeftJustify;
<br>     ReadOnly := false;
<br>     Required := false;
<br>     DisplayWidth := 10;
<br>     DisplayLabel := 'Infestation';
<br>     EditMask := '';
<br>     Visible := true;
<br>     Dictionary := diDicVide;
<br>     ChildLinkDictionary := '';
<br>     Precision := 6;
<br>     DisplayFormat := '';
<br>     EditFormat := '';
<br>   end;
<br>end;

)
<br>@link(FieldInfoByName)
<br>@link(TFieldInfo)
}
    class procedure SetupFieldsProperties; virtual;
{Reordonne les attributs pour tenir compte de l'ordre des keyfields}
    procedure ResetKeyFields (KeyFields : String='');
    {Génére la liste des noms des attributs des clés}
    function CreateCtnMasterFields: string;
    {@exclude}
    procedure SetupCalcFields (ADataset : TDataset) ; virtual;
    {Renvoi la liste des noms des attributs des clés}
    procedure getKeyFieldList (aList : TStringList);
    {@exclude}
    function GetMasterObject : TCustomCtnObject;
    {Retourne la liste des attributs (field) utilisables pour un dataset associé à l'objet}
    property CtnDatasetAttributes : TCtnDatasetAttributesList read GetCtnDatasetAttributes;
    {@exclude}
    procedure RefreshCtnDatasetAttributes (force : boolean=false);
    {Change la propriété visible de l'attribut Fieldname}
    procedure SetFieldVisible (const AFieldName : string; value : boolean);
    {Change la propriété position de l'attribut Fieldname}
    procedure SetFieldPosition (const AFieldName : string; value : byte);
    {Change la propriété DisplayOrder de l'attribut Fieldname}
    procedure SetFieldDisplayOrder (const AFieldName : string; value : byte);
    {Change la propriété read only de l'attribut Fieldname}
    procedure SetFieldReadOnly (const AFieldName : string; value : boolean);
    {affecte value au champ de l'objet AFieldName}
    procedure SetFieldValue (const AFieldName : string; value : variant);
    {Affecte value au champ de l'objet AFieldName de tous les objets liés (enfants et noeuds)
    dont l'objet self est le parent}
    procedure SetAllFieldValue (const AFieldName : string; value : variant);
    {@exclude}
    procedure ReadFromStream(Stream : TStream);
    {@exclude}
    procedure WriteToStream(Stream : TStream);
    {Crée les valeurs des champs autoinc}
    procedure CreateAutoincValue;
    {Crée les valeurs des champs idordre s'il existe}
    procedure CreateIdordreValue;
    {Efface le contenu des attributs de l'objet}
    procedure ClearContent; virtual;
    {Vérifie que les champs Required sont valides}
    function IsValid : boolean;
    {Insere un objet enfant dans la liste gérée par l'objet}
    function LCreateAndInsertCtnObject(Index : integer): TCustomCtnObject;
    {Ajoute un objet enfant dans la liste gérée par l'objet}
    function LCreateAndAddCtnObject: TCustomCtnObject;
    {Insere un objet enfant dans la liste gérée par l'objet parent : insere un frére}
    function LCreateAndInsertCtnDetail(Index : integer): TCustomCtnObject;
    {Insere un objet enfant dans la liste gérée par l'objet parent : ajoute un frére}
    function LCreateAndAddCtnDetail: TCustomCtnObject;
    {Ajoue un noeud Node à l'objet self et renvoi l'objet inséré}
    function InsertNode (node : TCustomCtnObject) : TCustomCtnObject;
    {Renvoi le ctndataset attaché à l'objet ctndetail}
    function GetActiveCtnDataSet : TCustomCtnDataset;
    {@exclude}
    procedure PublicSetCreateCtnlink (value : boolean);
    {@exclude}
    function DatabaseConnected : boolean;
    {Vide le contenu de tous les champs de l'objet et des objets liés}
    procedure ClearAllContent;
    {Met à 0 le champ défini comme étant idrecord}
    procedure ClearIdRecordValue; virtual;
    {@exclude}
    procedure FillCtnMasterFieldsValueToAll;
    {@exclude}
    procedure CreateUpdateSQL (mode : TUpdateStatusSet; force : Boolean=false);
{$ifndef UseSoapOnly}
    {@exclude}
    function GetTransaction : TComponent;
    {@exclude}
    function InternalGetTransaction : TComponent;
{$ifdef UseFIBFibPlus}
    function GetDatasetDatabase : TComponent;
{$endif}
{$endif}
    {@exclude}
    procedure QueryUnPrepare;
    {Charge un objet en utilisant les champs keyFields comme clé
    la valeur des clés est un variant ou un tableau de variant VarArrayOf([])}
    function Locate(const KeyFields: string; const KeyValues: Variant): Boolean; overload;
    {Charge un objet en utilisant les champs keyFields comme clé
    la valeur des clés sont les valeurs des attributs de l'objet
    }
    function Locate(const KeyFields: string): Boolean; overload;
    {Construit un objet (cible) identique à self. Construit les liens enfants et noeuds}
    procedure CloneCtnObject (Cible : TCustomCtnObject);
    {Copie le contenu de l'objet source dans self, copie le contenu des objets enfants et noeuds
    }
    procedure CopyAllContentFrom (Source : TCustomCtnObject); overload;
    {Copie le contenu de l'objet source dans self
    copie les champs clés définis par keyfieldcount si copykeyfield est true
<br>    @link(keyFieldCount)
    }
    procedure CopyContentFrom (Source : TCustomCtnObject;CopyKeyField : boolean = true); overload;
    {Copie le contenu de l'objet source dans self
    Exclu les champs définis par withoutfieldnames ['field1','field2','field3']
<br>    @link(keyFieldCount)
    }
    procedure CopyContentFrom (Source : TCustomCtnObject; FieldNames,WithoutFieldNames : array of string); overload;
    {Copie le contenu de l'objet source dans self
    utilise RTTI pour copier depuis l'objet source
<br>  )
    }
    procedure RTTICopyContentFrom (Source : TObject);
    {Copie le contenu de l'objet self dans target
    utilise RTTI pour copier dans l'objet traget
<br>  )
    }
    procedure RTTICopyContentto (target : TObject);
    {@exclude}
    procedure _CopyContentFrom (Source : TCustomCtnObject; CopyKeyField : boolean);
    {@exclude}
    procedure FillCtnMasterFields (ACtnMasterSource,ACtnDetail : TCustomCtnObject);
    {Copie les attributs de l'objet dans un dataset}
    procedure TransferToDataset (ADataset : TDataset);
    {Copie les champs d'un dataset dans les attributs de l'objet}
    procedure TransferFromDataset (ADataset : TDataset);
    {Met à jour les paramètres SQL d'un dataset à partir des données de l'objet}
    procedure TransferToDatasetParams (ADataset : TDataset);
    {@exclude}
    procedure GetFieldNames (List: TStrings);
    {Transfere les données du CtnDataset relié dans l'objet self
<br>    @link(TCtnDataset)
    }
    procedure Post;
    {Sauve l'objet et les objets liés depuis un fichier flux binaire}
    function SaveToFile(const AFilename : string) : string;
    {Charge l'objet et les objets liés depuis un fichier flux binaire}
    procedure LoadFromFile(const AFileName : string);
    {Charge l'objet et les objets liés depuis une base de donnée}
    procedure Load; virtual;
{$ifndef Android}
    {@exclude}
    procedure LoadWithSoap;
    {@exclude}
    procedure SuppressWithSoap;
    {@exclude}
    procedure StoreWithSoap;
    {@exclude}
    function LocateWithSoap(const KeyFields: string; const KeyValues: Variant): Boolean;
{$else}
{$endif}
    {Enregistre le contenu de l'objet et des objets liés dans une base de donnée}
    procedure Store; overload; virtual;
    {Enregistre le contenu des attributs de l'objet et des objets liés dans une base de donnée}
    procedure Store (attributs : array of string); overload; virtual;
    {Sauvegarde un objet en utilisant les champs keyFields comme clé
    <br>
    LocateAndStore déprécié
    <br>
    function LocateAndStore(const KeyFields: string; const KeyValues: Variant): Boolean; overload;
    function LocateAndStore(const KeyFields: string): Boolean; overload;
    }
    function Store(const KeyFields: string; const KeyValues: Variant): Boolean; overload;
    function Store(const KeyFields: string): Boolean; overload;
    {Charge le contenu du dataset associé}
    procedure LoadCurrent;
    {Charge l'objet self sans tenir compte du lien avec l'objet parent
    N'utilise pas le contenu des champs clés de l'objet parent}
    procedure LoadWithoutMasterSource;
    {sauve l'objet self sans tenir compte du lien avec l'objet parent
    N'utilise pas le contenu des champs clés de l'objet parent}
    procedure StoreWithoutMasterSource;
    {}
    procedure StoreCurrent;
    {Utilisé dans le cadre de la synchronisation d'un objet avec un Dataset et une grille
    Permet de charger l'objet après une navigation dans une grille}
    procedure ScrollingLoad (ADataset : TIBCtnDataset; const UseDataset : boolean);
    {Utilisé dans le cadre de la synchronisation d'un objet avec un Dataset et une grille
    Permet de charger l'objet après une navigation dans une grille

    Permet de temporiser le chargement de l'objet et ne pas charger l'objet à chaque déplacement dans la grille}
    procedure ActiveScrollingLoad (ADataset : TIBCtnDataset; const UseDataset : boolean = true); overload;
    {Utilisé dans le cadre de la synchronisation d'un objet avec un Dataset et une grille
    Permet de charger l'objet après une navigation dans une grille

    Permet de temporiser le chargement de l'objet et ne pas charger l'objet à chaque déplacement dans la grille}
    procedure ActiveScrollingLoad (ADataset : TIBCtnDataset; Interval : integer; const UseDataset : boolean = true); overload;
    {Met la propriété enabled à false des controls associé à l'objet self, lesenfants et les noeuds
    La liaison est réalisée par l'intermédiaire d'un objet CtnDataset du type TCtnDataset
<br>    @link(TctnDataset)
    }
    procedure DisableControls;
    {Met la propriété enabled à true des controls associé à l'objet self, lesenfants et les noeuds
    La liaison est réalisée par l'intermédiaire d'un objet CtnDataset du type TCtnDataset
<br>    @link(TctnDataset)
    }
    procedure EnableControls;
    {@exclude}
    procedure Refresh;
    {@exclude}
    procedure Close;
    {Cherche si l'objet existe dans la base de donnée
    Renvoi la valeur de LoadResult
<br>    @link(load)
<br>    @link(loadresult)
    }
    function Exist : boolean;
    {réalise une suppression de l'objet : suppression de la base de donnée}
    procedure Suppress; overload; dynamic;
    {réalise une suppression de l'objet value : suppression de la liste des objets enfants
    L'objet sera supprimé de la base de donnée lors du store de l'objet parent}
    procedure Suppress (value : TCustomCtnObject); overload;
    {réalise une suppression de l'objet self : suppression de la liste des objets enfants
    L'objet sera supprimé de la base de donnée lors du store de l'objet parent}
    procedure LSuppress; overload;
    {procedure surchargeable générant le contenu du rapport du contenu de l'objet
@code(
<br><hr>
<br>    Exemple :
<br>procedure TCustCtnHECDNA50.DoReport (Report:TComponent);
<br>begin
<br>  with Report AS TAfficheur,Dictionnaires do
<br>  begin
<br>    Ecrit (IDToLibelle (IDDic[DiDicTypeAnalyseSol],IDTypeAnalyse,Self.AliasDatabase)+#9+ ValeurForm (2,Valeur)+
<br>           #9+ IdToLibelle (IDDic[DiDicUniteMesure],IdUnite,Self.AliasDatabase));
<br>  end;
<br>end;
<br><hr>
<br>procedure TCustCtnHECDTA50.DoReport (Report:TComponent);
<br>begin
<br>  with Report as TAfficheur,Dictionnaires do
<br>  begin
<br>    Ecrit (ValeurForm (0,Effectif)+Tab+ IdToLibelle (iddic[FieldInfoByName ('IdStade').Dictionary],IdStade,Self.AliasDatabase));
<br>  end;
<br>end;
<br><hr>
<br>procedure TCustCtnHECENN50.DoReport(report:TComponent);
<br>begin
<br>  with (Report as TAfficheur),Dictionnaires do
<br>  begin
<br>    Ecrit(
<br>    AttributeByName('dateRealisation').AsString+tab+
<br>    AttributeByName('idtypeennemi').asdictioitem+tab+
<br>          AttributeByName('idennemi').asdictioitem+tab+
<br>          AttributeByName('idstade').asdictioitem+tab+
<br>          ValeurForm (2,Infestation)+TAB+
<br>          AttributeByName('idunite').asdictioitem
<br>    );
<br>  end;
<br>end;
)
<br>@link(AttributeByName)
<br>@link(FieldInfoByName)
<br>@link(IDToLibelle)
<br>@link(TAttributes)
<br>@link(TAttribute)
    }
    procedure DoReport (Report : Tcomponent); virtual;
    {@exclude}
    property Active: boolean read GetActive write SetActive;
    {Renvoie le nombre d'attibuts (champs) de l'objet self
<br>    @link(attributes)
<br>    @link(TAttribute)
    }
    property AttributesCount : integer read GetAttributesCount;
    {Renvoie la liste des attributs (champs) de l'objet self
<br>    @link(TAttribute)}
    property Attributes : TAttributesList read FAttributes write FAttributes;
{$ifndef Android}
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format xml}
    property AsXML : string read GetAsXMl write SetAsXml;
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format xml}
    property AsEdiXML : string read GetAsEdiXMl write SetAsEdiXml;
    property AsEdiXML2 : string read GetAsEdiXMl2;
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format csv}
    property AsCSV : string read GetAsCSV write SetAsCSV;
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format csv
    ne renvoi pas le contenu des clés ni de idrecord}
    property AsCSV2 : string read GetAsCSV2 write SetAsCSV;
    {@exclude}
    property ModifiedAsXML : string read GetModifiedAsXMl;
{$else}
{$endif}
    {Permet d'affecter ou de lire le contenu d'un objet et de ses liens sous forme d'une chaine au format json}
    property AsJSON : string read GetAsJSON write SetAsJSON;
    {}
    property AsString : string read GetAsString;
    property AsString2 : string read GetAsString2;
    property AttributesAsString : string read GetAttributesAsString;
    property AttributesAsString2 : string read GetAttributesAsString2;
    {Objet TCtnDataset associé à l'objet self
<br>    Permet de relié un Datasource et des composants de saisie
<br>    @link(TCtnDataset)
<br>    @link(TDatasource)
    }
    property CtnDataSet: TCustomCtnDataSet read GetCtnDataSet write SetCtnDataSet;
    {Objet TCustomObject maitre de l'objet self}
    property CtnMasterSource: TCustomCtnObject read GetCtnMasterSource write SetCtnMasterSource;
    {Noms des champs mettant en relation l'objet maitre et l'objet detail.
    Propriété à affecter dans l'objet détail ou noeud}
    property CtnMasterFields: string read GetMasterFields write SetMasterFields;
    {Objet dataset associé à l'objet self. Est utilisé comme source de donnée de l'objet}
    property Model: TCtnModel read GetModel write SetModel;
    {Objet maitre d'un noeud (node)}
    property CtnMaster: TCustomCtnObject read FCtnMaster write SetCtnMaster;
    {Objet liste associé à l'objet maitre permettant de gérer les objets enfants (détails)}
    property CtnList: TCtnObjectList read FObjectList write SetObjectList;
    {Objet détail associé à l'objet maitre par l'intermédiaire d'un objet ctnlist.
<br>    L'objet ctnDetail est le pattern des objets détails.Est utilisé pour l'accès à la base de donnée.
<br>    Permet de définir la classe des objets détails
<br>    @link(TCtnObjectList)
    }
    property CtnDetail: TCustomCtnObject read GetCtnDetail write SetCtnDetail;
    {Objet liste associé à l'objet détail gérant les objets détails
<br>    @link(TCtnObjectList)
    }
    property CtnParentList: TCtnObjectList read FCtnParentList write SetCtnParentList;
    {}
    property CtnDetailParentList: TCustomCtnObject read GetCtnDetailParentList;
    {Renvoie la liste des objets noeuds (nodes)
<br>    @link(TCtnObjectList)
    }
    property CtnObjectNodes : TCtnObjectList read FObjectNodes;
    {Renvoie le nombre d'objets modifiés en prenant en compte les détails et les noeuds}
    property CountModified: integer read GetCountModified;
    {Renvoie true si  un objet est modifié en prenant en compte les détails et les noeuds}
    property OneModified: boolean read GetOneModified;
    {Affecte à la propriété modified la valeur true ou false en prenant en compte les détails et les noeuds}
    property AllModified: boolean write SetAllModified;
    {@exclude}
    property SuppressedItemsCount  : integer read GetSuppressedItemsCount;
    {@exclude}
    property SuppressedNodesCount  : integer read GetSuppressedNodesCount;
//    property SuppressedItemsAsXML : String read GetSuppressedItemsAsXML write SetSuppressedItemsAsXML;
//    property SuppressedNodesAsXML : String read GetSuppressedNodesAsXML write SetSuppressedNodesAsXML;
    {@exclude}
    property ModifiedStatus: byte read GetModifiedStatus;
    {Résultat d'une opération de chargement Load ou locate
<br>     @link(load)
     @link(Locate)}
    property LoadResult : boolean read GetLoadResult write setLoadResult;
    {Propriété affectant le chargement de dictionnaires utilisé par l'objet
<br>    Si cette propriété est true les listes des dictionnaires sont chargées lors de l'instanciation de l'objet
<br>    Sinon elles sont chargées à la demande
<br>    Affecte le temps de création de l'objet}
    property PrepareDictionary : boolean read GetPrepareDictionary write SetPrepareDictionary;
    {Crée les objets détails en appelant la méthode virtuelle SetCreateCtnlink
<br>    @link(SetCreateCtnlink)
    }
    property CreateCtnLink : boolean read GetCreateCtnLink write SetCreateCtnlink;
    {Crée les objets noeuds en appelant la méthode virtuelle SetCreateCtnNodes

<br>    @link(SetCreateCtnNodes)
    }
    property CreateCtnNodes : boolean write SetCreateCtnNodes;
    {Défini le nombre de champs clé de l'objet. Défini les champs dans l'ordre défini dans le nom des propriétés champ de l'objet
     Est utilsé pour générer les scripts sql (clause where) et les liens entre objets

@code(
<br><hr>
<br>    Exemple :
<br>    Property _00_IdentObj : String read FIdentObj write setIdentObj;
<br>    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
<br>    Property _02_IdObj : word read FIdObj write FIdObj;
<br>    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
)
    }
    property KeyFieldCount : integer read GetKeyFieldCount write SetKeyFieldCount;
    {@exclude}
    property ReadWrite: boolean read GetReadWrite write SetReadWrite;
    {@exclude}
    property ReadOnly: boolean read GetReadOnly write SetReadOnly;
    {@exclude}
    property ReadWriteChild: boolean read GetReadWriteChild write SetReadWriteChild;
    {@exclude}
    property ReadOnlyChild: boolean read GetReadOnlyChild write SetReadOnlyChild;

    function GetEnumerator: TCtnObjectEnumerator;
    {Renvoie le nombre d'objets détails :
    CtnList.Count

    }
    property CountElement : integer read GetObjectListCount;
    {Renvoie le nombre d'objets détails associé à l'objet détail pattern :
    CtnParentList.Count
    }
    property CountDetail:integer read GetParentListCount;
    {Nom du champ identifiant de manière unique un objet dans une table}
    property NameIdrecord: string read GetNameIdRecord write SetNameIdRecord;
    {Nom du champ identifiant de manière unique un objet dans une liste d'objets détails}
    property NameIdObject: string read GetNameIdObject write SetNameIdObject;
    {Nom du champ stockant l'ordre d'affichage des objets d'une liste d'objets détails}
    property NameIdOrdre: string read GetNameIdOrdre write SetNameIdOrdre;
    {Instruction sql définissant la partie order by du dataset source de donnée
    @code(
<br><hr>
<br>Exemple :
<br> SQLOrderByStatement := 'IDORDRE ASC';
     )}
    property SQLOrderByStatement: string read GetSQLOrderByStatement write SetSQLOrderByStatement;
    {Identifiant unique de classe : utilisation de la méthode de classe
    @code(
<br><hr>
<br>Exemple :
<br>var
<br>  c : String;
<br>  Reference : TCtnClass;
<br>
<br>begin
<br>  c := setDQuestor.FieldByName('ctnobjectClassName').AsString;
<br>  Reference := TCtnClass(GetClass (c));
<br>
<br>  if Assigned (Reference) then
<br>     MFieldDesc.ClassID := Reference.GetCtnClassID;
<br>  MFieldDesc.ActiveScrollingLoad(dataset);
<br>
    )}
    class function GetCtnClassID : string; virtual;
    {Identifiant unique de classe }
    property CtnClassID : string read GetCtnClassID;
    {Accès en lecture et écriture de la propriété idObj dont le nom est défini par la propriété
    Nameidobject
<br>    @link(nameidObject)
    }
    property IdObjectValue: longint read GetIdObjectValue write SetIdObjectValue;
    {Accès en lecture et écriture de la propriété idordre dont le nom est défini par la propriété
    Nameidordre
<br>    @link(NameidOrdre)
    }
    property IdOrdreValue: longint read GetIdOrdreValue write SetIdOrdreValue;
    {Accès en lecture écriture au champ identifiant unique de table
<br>    @link(NameidRecord)
    }
    property IdRecordValue : longint read GetIdentificationRecord write SetIdentificationRecord;
    {Cherche dans les objets liés s'il existe un objet detail ou un node de nom aname}
    function CtnObjectByName (const AName : string) : TCustomCtnObject;
    {Cherche dans les objets liés s'il existe un objet detail ou un node du type de aClassname}
    function CtnObjectByClassName (const AClassName : string) : TCustomCtnObject;
    {@exclude}
    property OnCtnLinkChange: TNotifyEvent read FOnCtnLinkChange write FOnCtnLinkChange;
    {Renvoie l'objet enfant (détail) pris dans la liste ctnlist de l'objet self à l'index index}
    property ObjectItems [index : integer] : TCustomCtnObject read GetObjectItems;
    {Renvoie le premier objet enfant (détail) pris dans la liste ctnlist de l'objet self}
    function FirstObjectItems : TCustomCtnObject;
    {Renvoie l'objet enfant en cours (détail) pris dans la liste ctnlist de l'objet self}
    function CurrentObjectItems : TCustomCtnObject;
    {Renvoie l'objet enfant en cours (détail) pris dans la liste ctnlist de l'objet self}
    function CurrentObjectDetail : TCustomCtnObject;
    {Renvoie le dernier objet enfant (détail) pris dans la liste ctnlist de l'objet self}
    function LastObjectItems : TCustomCtnObject;
    {Renvoie l'objet enfant (détail) pris dans la liste ctnParentlist de l'objet self à l'index index}
    property ObjectDetails [index : integer] : TCustomCtnObject read GetObjectDetails;
    {@exclude}
    function GetCtnDatasetAttributesField (value : TField): TAttribute;
    {Accès en lecture à la table associée}
    property TableName : string read GetTableName;
    {Prefix de la table associée}
    property TablePrefix : string read GetTablePrefix;
    {Alias de base de donnée associé à l'objet}
    property AliasDatabase : string read InternalGetAliasDatabase write SetAliasDatabase;
    {Renvoi un numéro unique permettant d'identifier l'objet dans la base de donnée
<br>    Appelle la function CtnDbTools.CreateIdCtnObject
<br>    @link(CreateIdCtnObject) }
    function GetNewId : longint; virtual;
    {Renvoi un accès à un attribut de l'objet par son nom (sans _xx_)
<br>    @link(TAttribute)
    }
    function AttributeByName (const AName : string) : TAttribute;
    {Renvoi un accès à un attribut de l'objet par son index
<br>    @link(TAttribute)
    }
    function AttributeByIndex (index : integer) : TAttribute;
    {Permet d'affecter des attributs de lecture, ecriture aux champs de l'objet défini dans la tableau

<br>    @link(TDbFieldInfoType)
<br>    @link(SetupFieldsProperties)
    }
    procedure SetDBFieldInfo (Attributs : array of string; Value : TDBFieldInfoType);
    {Renvoi l'identifiant du dictionnaire correspondant à un attribut
    Fonction de class : fonctionne même si l'objet n'est pas instancié
    }
    class function IdDictioFromAttributeName (const AName : string) : integer; //dicIdType
    {Remet dans l'état initial comme défini dans la classe de l'objet les attributs de lecture et écriture

<br>    @link(TDbFieldInfoType)
<br>    @link(SetupFieldsProperties)
    }
    procedure ResetDBFieldInfo (Value : TDBFieldInfoType);
    {Renvoi l'objet correspondant à l'idrecord depuis objectItems sel= objet maitre}
    function GetObjectItemFromIdRecord (value : longint) : TCustomCtnObject;
    {Renvoi l'objet correspondant à l'idrecord depuis objectDetails sel= objet detail}
    function GetObjectDetailFromIdRecord (value : longint) : TCustomCtnObject;
    {Renvoi l'index de l'objet correspondant à l'idrecord depuis objectItems sel= objet maitre}
    function GetIndexObjectItemFromIdRecord (value : longint) : integer;
    {Renvoi l'objet correspondant à l'idrecord depuis objectDetails sel= objet detail}
    function GetIndexObjectDetailFromIdRecord (value : longint) : integer;
    {Renvoie la seesion de gestion des accès à la base de donnée associé à l'objet
<br>    @link(TCtnSession)
    }
    property CtnSession : TCtnSession read FCtnSession write FCtnSession;
    {@exclude}
    procedure ResetTransaction;
    {@exclude}
    class procedure GetQuickRTTIProperty (Sender: TObject; const PropertyName : string; var GetProp: boolean);
    {@exclude}
{$ifndef Android}
    function XMLSchema : string;
{$endif}
    {@exclude}
    procedure CallMethode(const MethodName : string); virtual;
    {@exclude}
    property OnGetIPSession: TCtnIPSessionEvent read FOnGetIPSession write FOnGetIPSession;
    {@exclude}
    property OnSQLSelectWhere: TCtnSQLWhereEvent read FOnSQLSelectWhere write FOnSQLSelectWhere;
    {@exclude}
    function IPSession: string;
    {@exclude}
    property ObjectPooled: boolean read GetObjectPooled write SetObjectPooled;
    {Renvoi un libelle pour l'objet}
    property ObjectName : string read GetObjectName;
    {Cree et ajoue un node depuis le nom de la classe}
    function AddNode (ANodeClassName : string; Withdataset : boolean = false) : TCustomCtnObject;
    {cree et ajoute les nodes depuis les noms de classe separe par :}
    procedure CreateNodes(ANodesClassName: string; Withdataset : boolean = false);
    {Trie les objets détails géré par CtnList en ulisant les champs définis par orderby : champ1:asc;champ2:desc;champ3}
    procedure SortDetailBy (orderBy : String);
  published
    {Propriété en lecture écriture. Crée l'objet Dataset associé à l'objet. Cet objet Dataset permet l'accès à la base de donnée définie par l'objet à l'aide des propriétes
    TableName et AliasDatabase
<br>    @link(TableName)
<br>    @link(AliasDatabase)
    }
    property CreateDataset : boolean read GetCreateModel write SetCreateModel;
   {Propriété en lecture et écriture permmettant de fussionner les attributs d'objets lié par une liaison 1-1
   Les objets sont liés par la propriété CtnMastersource @link(CtnMasterSource)
   Les attributs sont fusionnés et peuvent être affichés dans une même grille}
    property MergeToMaster : boolean read GetMergeToMaster write SetMergetoMaster;
    {Propriété en lecture et écriture. Renvoi l'état de modification d'un objet et des objets liés.
    Quand un objet CtnDataset est attaché, la propriété renvoi l'état de modification du CtnDataset
    Cette propriété est sensible aux contôles de saisie associés}
    property Modified: boolean read GetModified write SetModified;
    {Défini le mode de liaison entre les objets.
    Utilise KeyFieldCount et choisi les champs clés par leur ordre ou utilise le contenu de
    la propriété CtnMasterFields pour définir les champs clés

<br>    @link(KeyFieldCount)
<br>    @link(CtnMasterFields}
    property LinkFieldbyName: boolean read GetLinkFieldByName write SetLinkFieldByName;
    {@exclude}
    property UseSoapAccess: boolean read GetUseSoapAccess write SetUseSoapAccess;
    {@exclude}
    property OnModify: TCtnModifyEvent read FOnModify write FOnModify;
    {@exclude}
    property OnDatasetError: TDataSetErrorEvent read FOnDatasetError write FOnDatasetError;
    {@exclude}
    procedure PublishedMethod;
  end;


{Classe de gestion d'une liste d'objets métiers. Gestion des objets détails dans une liaison 1-n}
  TCtnObjectList = class (TComponent)
  private
    FMaster : TCustomCtnObject;
    FDetail : TCustomCtnObject;
    FListe : TCtnList;
    FSuppressList : TCtnList;
    FAddList : TCtnList;
    FSorted : boolean;
    FReadWrite : boolean;
    FReadOnly : boolean;
    FEnabledAddInsert : boolean;
    FStoreSetOfRecord : boolean;
    FIdCtnChild : integer;
    FRenumIdObject : boolean;
    FRenumIncIdObject : integer;
    FOnCreateObject : TNotifyEvent;
    function GetSuppressedAsXML : string;
    procedure SetSuppressedAsXML (value : string);
    procedure SetSorted (value : boolean);
    procedure SetModified (value : boolean);
    procedure SetAllModified (value : boolean);
    function GetOneModified : boolean;
    procedure SetCtnMaster (value : TCustomCtnObject);
    procedure SetCtnDetail (value : TCustomCtnObject);
    function GetObjectItems (index : integer) : TCustomCtnObject;
    function GetSuppressedItems (index : integer) : TCustomCtnObject;
    function GetSuppressedItemsCount : integer;
    function GetAddItems (index : integer) : TCustomCtnObject;
    function GetIdCtnChild : integer;
    property IdCtnChild : integer read GetIdCtnChild;
    procedure SelectRecords (var OldActive : boolean);
    function GetCountModified : integer;
    procedure ExecuteRenumIdOrdreObject;
    procedure SetRenumIdObject (value : boolean);
    function InternalLocate(const KeyFields: string; const KeyValues: Variant): TCustomCtnObject;
  protected
    {@exclude}
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;
    {@exclude}
    function GetCount : integer;
    {@exclude}
    procedure FreeItem (item : TCustomCtnObject);
    {@exclude}
    procedure FreeItemIndex (Index : Integer);
    {@exclude}
    procedure RemoveItem (item : TCustomCtnObject);
    {@exclude}
    procedure CtnLinkChange;
    {@exclude}
    procedure InternalSuppressAll;
    {@exclude}
    procedure InternalSuppressNodes;
    {@exclude}
    property SuppressedAsXML : string read GetSuppressedAsXML write SetSuppressedAsXML;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    {@exclude}
    procedure FreeAll;
    procedure Clear;
    procedure ClearIdRecordValue;
    {@exclude}
    procedure FillCtnMasterFieldsValueToAll;
    {@exclude}
    procedure FreeAt (index : integer);
    procedure ClearContent;
    procedure Add (Item : pointer);
    procedure Insert(Index: Integer; Item: TObject);
    procedure MoveTo (Depart,Arrivee : integer);
    procedure CopyContentFrom (Source : TCtnObjectList);
    procedure CopyObjectsFrom (Source : TCtnObjectList);
    function CreateCtnObject (aObject : TCustomCtnObject=nil): TCustomCtnObject;
    function CreateAndInsertCtnObject(Index : integer; aObject : TCustomCtnObject=nil): TCustomCtnObject;
    function CreateAndAddCtnObject(aObject : TCustomCtnObject=nil): TCustomCtnObject;
    function GetEnumerator: TCtnObjectEnumerator;
    procedure Post;
    procedure Load;
    procedure Store;
    procedure LoadNodes;
    procedure StoreNodes;
    {réalise une suppression de l'objet value : suppression de la liste des objets enfants
<br>    L'objet sera supprimé de la base de donnée lors du store de l'objet parent}
    procedure Suppress (value : TCustomCtnObject);
    procedure SuppressAll;
    {Recherche dans la liste un objet correspondant aux critères : variant ou tableau de variant
<br>    la valeur des clés est un variant ou un tableau de variant VarArrayOf([])}
    function Locate(const KeyFields: string; const KeyValues: Variant): TCustomCtnObject;
    function CreateNewIdObject (AObject : TCustomCtnObject) : longint;
    function CreateNewIndexIdObject (NewIndex : integer): longint;
    function CreateNewIndexIdOrdre (NewIndex : integer): longint;
    property Count : integer read GetCount;
    property ObjectItems [index : integer] : TCustomCtnObject read GetObjectItems; default;
    function FirstObjectItems : TCustomCtnObject;
    {Renvoie l'objet enfant en cours (détail) pris dans la liste ctnlist de l'objet self}
    function CurrentObjectItems : TCustomCtnObject;
    function LastObjectItems : TCustomCtnObject;
    function IndexOfObject (AObject : TObject): integer;
    property SuppressedItems [index : integer] : TCustomCtnObject read GetSuppressedItems;
    property SuppressedItemsCount  : integer read GetSuppressedItemsCount;
    property AddItems [index : integer] : TCustomCtnObject read GetAddItems;
    property List : TCtnList read FListe;
    procedure DoReport (Report : TComponent); virtual;
    property Modified : boolean write SetModified;
    function LastObject : TCustomCtnObject;
    function FirstObject : TCustomCtnObject;
    {Trie les objets détails géré par CtnList en ulisant les champs définis par orderby : champ1:asc;champ2:desc;champ3}
    procedure SortBy (orderBy : String);
//    procedure SortBy (const OrderByName : string; Descendant : boolean);
    property AllModified : boolean write setAllModified;
  published
    property CtnMaster: TCustomCtnObject read FMaster write SetCtnMaster;
    property CtnDetail: TCustomCtnObject read FDetail write SetCtnDetail;
    property ReadWrite: boolean read FReadWrite write FReadWrite;
    property ReadOnly: boolean read FReadOnly write FReadOnly;
    property EnabledAddInsert: boolean read FEnabledAddInsert write FEnabledAddInsert;
    property Sorted : boolean read FSorted write SetSorted;
    property RenumIdObject : boolean read FRenumIdObject write SetRenumIdObject;
    property RenumIncIdObject : integer read FRenumIncIdObject write FRenumIncIdObject;
    property OnCreateObject: TNotifyEvent read FOnCreateObject write FOnCreateObject;
  end;

{@exclude}
  TDBCtnFieldDesc = class (TCustomCtnObject)
  private
    fClassId : string;
    fApplicationId : string;
    fIdObj : integer;
    fIdRecord : integer;
    ffieldName : string;
    ffieldType : integer;
    ffieldOrder : integer;
    ffieldvisible : boolean;
    ffielddisplayLabel : string;
    ffielddisplayWidth : integer;
    ffielddisplayRows : integer;
    ffieldsize : integer;
    ffieldReadOnly : boolean;
    ffieldRequired : boolean;
    ffieldDictionary : integer;
    ffieldChildLinkDictionary : string;
    ffieldChildLinkEnabled : string;
    ffieldEditMask : string;
    ffieldAlignment : integer;
    ffieldIndexed : boolean;
    ffieldChildLinkUnit : string;
    ffieldDisplayOrder : integer;
    procedure SetClassId (value : string);
    procedure SetApplicationId (value : string);
  protected
    function GetTableName : string; override;
    function GetAliasDatabase : String; override;
  public
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    property ClassId : string read fClassId write SetClassId;
    property ApplicationId : string read fApplicationId write SetApplicationId;
    property IdObj : integer read FIdObj write fIdObj;
    property IdRecord : integer read FIdRecord write fIdRecord;
    property FieldName : string read FFieldName write fFieldName;
    property FieldType : integer read FFieldType write fFieldType;
    property FieldOrder : integer read FFieldOrder write fFieldOrder;
    property FieldVisible : boolean read ffieldvisible write ffieldvisible;
    property FieldDisplayLabel : string read ffielddisplayLabel write ffielddisplayLabel;
    property FieldDisplayWidth : integer read ffielddisplayWidth write ffieldDisplayWidth;
    property FieldDisplayRows : integer read ffielddisplayRows write ffieldDisplayRows;
    property FieldSize : integer read ffieldsize write fFieldSize;
    property FieldreadOnly : boolean read ffieldReadOnly write fFieldReadOnly;
    property FieldRequired : boolean read ffieldRequired write fFieldRequired;
    property FieldDictionary : integer read ffieldDictionary write fFieldDictionary;
    property FieldChildLinkDictionary : string read ffieldChildLinkDictionary write fFieldChildLinkDictionary;
    property FieldChildLinkEnabled : string read ffieldChildLinkEnabled write fFieldChildLinkEnabled;
    property FieldEditMask : string read ffieldEditMask write fFieldEditMask;
    property FieldAlignment : integer read ffieldAlignment write fFieldAlignment;
    property FieldIndexed : boolean read ffieldIndexed write fFieldIndexed;
    property FieldChildLinkUnit : string read ffieldChildLinkUnit write fFieldChildLinkUnit;
    property FieldDisplayOrder : integer read ffieldDisplayOrder write fFieldDisplayOrder;
  published
    property _01_ClassId : string read fClassId write SetClassId;
    property _10_ApplicationId : string read fApplicationId write SetApplicationId;
    property _12_IdObj : integer read FIdObj write fIdObj;
    property _13_IdRecord : integer read FIdRecord write fIdRecord;
    property _14_FieldName : string read FFieldName write fFieldName;
    property _15_FieldType : integer read FFieldType write fFieldType;
    property _16_FieldOrder : integer read FFieldOrder write fFieldOrder;
    property _17_FieldVisible : boolean read ffieldvisible write ffieldvisible;
    property _18_FieldDisplayLabel : string read ffielddisplayLabel write ffielddisplayLabel;
    property _19_FieldDisplayWidth : integer read ffielddisplayWidth write ffieldDisplayWidth;
    property _20_FieldSize : integer read ffieldsize write fFieldSize;
    property _21_FieldreadOnly : boolean read ffieldReadOnly write fFieldReadOnly;
    property _22_FieldRequired : boolean read ffieldRequired write fFieldRequired;
    property _23_FieldDictionary : integer read ffieldDictionary write fFieldDictionary;
    property _24_FieldChildLinkDictionary : string read ffieldChildLinkDictionary write fFieldChildLinkDictionary;
    property _25_FieldEditMask : string read ffieldEditMask write fFieldEditMask;
    property _26_FieldAlignment : integer read ffieldAlignment write fFieldAlignment;
    property _27_FieldIndexed : boolean read ffieldIndexed write fFieldIndexed;
//    property _18_FieldChildLinkEnabled : String read ffieldChildLinkEnabled write fFieldChildLinkEnabled;
//    property _19_FieldDisplayRows : integer read ffielddisplayRows write ffieldDisplayRows;
    property _30_FieldDisplayOrder : integer read ffieldDisplayOrder write fFieldDisplayOrder;
    property _32_FieldChildLinkUnit : string read ffieldChildLinkUnit write fFieldChildLinkUnit;
  end;


  TDBCtnFieldDescBase = class (TDBCtnFieldDesc)
  private
  protected
    function GetTableName : string; override;
    function GetAliasDatabase : String; override;
  public
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
  end;

{@exclude}
  TCtnFieldDesc = class (TObject)
  private
    fidObj : longint;
    fidRecord : longint;
    ffieldName : string;
    ffieldType : DbiBPFieldType;
    ffieldOrder : integer;
    ffieldVisible : boolean;
    fFieldDisplayLabel : string;
    fFieldDisplayWidth : integer;
    fFieldDisplayRows : integer;
    fFieldSize : integer;
    fFieldreadOnly : boolean;
    fFieldRequired : boolean;
    fFieldIndexed : boolean;
    fFieldDictionary : dicIDType;
    fFieldIdDictionary : longint;
    fFieldChildLinkDictionary : string;
    fFieldChildLinkEnabled : string;
    fFieldEditMask : string;
    fFieldAlignment : TAlignment;
    fFieldChildLinkUnit : string;
    fFieldDisplayOrder : integer;
  protected
    procedure Store (AOwner : TCustomCtnObject);
    procedure Suppress (AOwner : TCustomCtnObject);
  public
    procedure copyContentTo (Destination : TDBCtnFieldDesc); overload;
    procedure copyContentTo (Attr : TAttribute); overload;
    procedure copyContentFrom (Source : TDBCtnFieldDesc); overload;
    procedure copyContentFrom (source : TAttribute); overload;
    property FieldName : string read ffieldname write ffieldname;
    property FieldDisplayLabel : string read ffieldDisplaylabel write ffieldDisplayLabel;
    property FieldSize : integer read ffieldSize write ffieldSize;
    property FieldType : dBiBPFieldType read ffieldType write ffieldType;
    property FieldRequired : boolean read ffieldRequired write ffieldRequired;
    property FieldDictionary : dicIDType read ffieldDictionary write ffieldDictionary;
    property FieldIdDictionary : longint read ffieldIdDictionary write ffieldIdDictionary;
    property FieldReadonly : boolean read ffieldReadOnly write ffieldReadOnly;
    property FieldVisible : boolean read ffieldVisible write ffieldVisible;
    property FieldIndexed : boolean read ffieldIndexed write ffieldIndexed;
    property FieldDisplayOrder : integer read ffieldDisplayOrder write ffieldDisplayOrder;
  end;

{@exclude}
  TMasterDBCtnFieldDesc = class(TCustomCtnObject)
  private
    fClassId : string;
    fApplicationId : String;
    procedure SetClassId (value : string);
    procedure SetApplicationId (value : string);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    constructor Create (AOwner : TComponent); override;
    property ClassId : string read fClassId write SetClassId;
    property ApplicationId : string read fApplicationId write SetApplicationId;
  published
    property _01_ClassId : string read fClassId write SetClassId;
    property _10_ApplicationId : string read fApplicationId write SetApplicationId;
  public
    procedure loadDefault;
  end;


{Type enregistrement utilisé dans l'objet TCustomCtnDataset
<br>@link(TCustomCtnDataset)}
  PRecInfo = ^TRecInfo;
  TRecInfo = packed record
    BookmarkFlag: TBookmarkFlag;
    RecordNumber : integer;
  end;


{Buffer d'enregistrement utilisé dans l'objet TCustomCtnDataset
<br>@link(TCustomCtnDataset)}
  PDatasetBuffer = ^TDatasetBuffer;
  TDatasetBuffer = packed record
     Buffer   : TCtnDatasetAttributesList;
     BookMark : TRecInfo;
  end;

{Enumerator du TCtnDataset for in }
  TDataSetEnumerator = class
  private
   FDataSet: TCustomCtnDataSet;
   FDoFirst: boolean;
  public
    constructor Create( ADataSet: TCustomCtnDataSet);
    function GetCurrent: TCustomCtnDataSet;
    function MoveNext: boolean;
    property Current: TCustomCtnDataSet read GetCurrent;
  end;

{Classe permetant l'accès aux objets métiers via les composants d'accès aux données}
  TCustomCtnDataSet = class(TDataSet)
  private
    FOpen : boolean;
    FCurRec : Integer; // Current record
    FRecordSize : Word;
    FRecBufSize : word;
    FRecInfoOfs : Word;
    FCtnObject : TCustomCtnObject;
    FSaveChanges : Boolean;
    FSelectedObjectList : TCtnObjectList;
    procedure SetCtnObject (value : TCustomCtnObject);
    function GetCtnObjectList : TCtnObjectList;
    function GetInternalCtnObjectList : TCtnObjectList;
    procedure SetupFields;
    procedure InitBufferPointers;
    function InternalLocate(const KeyFields: string; const KeyValues: Variant;Options: TLocateOptions): Boolean;
{@exclude}
  protected
    { IProviderSupport }
{@exclude}
    procedure PSExecute; override;
{@exclude}
    procedure PSSetCommandText(const CommandText: String); override;
{@exclude}
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;

{$ifdef ver185}
    function AllocRecordBuffer: pchar; override;
    procedure FreeRecBuf(var Buffer: PChar); override;
    procedure GetBookmarkData(Buffer: PChar; Data: Pointer);overload; override;
//    function GetBookmarkStr: TBookmarkStr; override;
    function GetBookmarkFlag(Buffer: PChar): TBookmarkFlag; overload; override;
    function GetRecord(Buffer: PChar; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
    {Renvoi la taille d'un enregistrement  Voir inherited @inherited}
    procedure InitRecord(Buffer: PChar); override;
    procedure InternalInitRecord(Buffer: PChar); override;
    procedure InternalSetToRecord(Buffer: PChar); override;
    procedure SetBookmarkFlag(Buffer: PChar; Value: TBookmarkFlag); override;
    procedure SetBookmarkData(Buffer: PChar; Data: Pointer); override;
    procedure ClearCalcFields(Buffer: PChar); override;
{$else}
(*
{$if compilerversion > 30}
{$ifdef nextgen}
    function AllocRecBuf: TRecBuf; override;
    procedure FreeRecBuf(var Buffer: TRecBuf); override;
{$endif}
    procedure GetBookmarkData(Buffer: TRecBuf; Data: TBookMark); override;
    function GetBookmarkFlag(Buffer: TRecBuf): TBookmarkFlag; override;
    function GetRecord(Buffer: TRecBuf; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
    {Renvoi la taille d'un enregistrement  Voir inherited @inherited}
    procedure InitRecord(Buffer: TRecBuf); override;
    procedure InternalInitRecord(Buffer: TRecBuf); override;
    procedure InternalSetToRecord(Buffer: TRecBuf); override;
    procedure SetBookmarkFlag(Buffer: TRecBuf; Value: TBookmarkFlag); override;
    procedure SetBookmarkData(Buffer: TRecBuf; Data: TBookMark); override;
    procedure ClearCalcFields(Buffer: TRecBuf); override;
    procedure SetFieldData(Field: TField; Buffer: TValueBuffer); overload; override;
    procedure InternalAddRecord(Buffer: TRecBuf; Append: Boolean); overload; override;
    procedure InternalGotoBookmark(Bookmark: TBookMark); override;
{$else}
*)

{$ifdef nextgen}
    function AllocRecBuf: TRecBuf; override;
    procedure FreeRecBuf(var Buffer: TRecBuf); override;
    procedure GetBookmarkData(Buffer: TRecBuf; Data: TBookmark); overload; override;
{$else}
    function AllocRecordBuffer: TRecordBuffer; override;
    procedure FreeRecordBuffer(var Buffer: TRecordBuffer); override;
    procedure GetBookmarkData(Buffer: TRecordBuffer; Data: TBookmark); overload; override;
{$endif}
    function GetBookmarkFlag(Buffer: TRecordBuffer): TBookmarkFlag; overload; override;
    function GetRecord(Buffer: TRecordBuffer; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
    {Renvoi la taille d'un enregistrement  Voir inherited @inherited}
    procedure InitRecord(Buffer: TRecordBuffer); override;
    procedure InternalInitRecord(Buffer: TRecordBuffer); overload; override;
    procedure InternalSetToRecord(Buffer: TRecordBuffer); override;
    procedure SetBookmarkFlag(Buffer: TRecordBuffer; Value: TBookmarkFlag); overload; override;
    procedure SetBookmarkData(Buffer: TRecordBuffer; Data: Pointer);overload; override;
    procedure ClearCalcFields(Buffer: TRecordBuffer); override;
//    procedure SetFieldData(Field: TField; Buffer: Pointer); overload; override;
    procedure SetFieldData(Field: TField; Buffer: TValueBuffer); overload; override;
    procedure InternalAddRecord(Buffer: Pointer; Append: Boolean);overload; override;
    procedure InternalGotoBookmark(Bookmark: Pointer); overload; override;


{$endif}
    function GetRecordSize: Word; override;
    procedure InternalInsert; override;
    procedure InternalClose; override;
    procedure InternalDelete; override;
    procedure InternalFirst; override;
    procedure InternalHandleException; override;
    procedure InternalInitFieldDefs; override;
    procedure DoBeforeInsert; override;
    procedure DoAfterInsert; override;
    procedure DoAfterScroll; override;
    procedure DoBeforeScroll; override;
    procedure InternalRefresh; override;
    procedure InternalLast; override;
    procedure InternalOpen; override;
    procedure DoAfterOpen; override;
    procedure InternalPost; override;
    procedure InternalCancel; override;
    procedure ClearBuffers; override;
    function IsCursorOpen: Boolean; override;
    { Additional overrides (optional) }
    function GetRecordCount: Integer; override;
    function GetRecNo: Integer; override;
    procedure SetRecNo(Value: Integer); override;
    procedure SetFiltered(Value: Boolean); override;
    procedure DoFilter;
  public
//    function GetEnumerator: TDataSetEnumerator;
    procedure TransferToDataset (ADataset : TDataset);
    function InsertedObject : TCustomCtnObject;
    procedure EmptyList;
    function Locate(const KeyFields: String; const KeyValues: Variant; Options: TLocateOptions): Boolean; override;
    function CompareBookmarks(Bookmark1, Bookmark2: TBookmark): Integer; override;
    function BookmarkValid(Bookmark: TBookmark): Boolean; override;
    function CreateBlobStream(Field: TField; Mode: TBlobStreamMode): TStream; override;

    function GetFieldData(Field: TField; var Buffer: TValueBuffer): Boolean; overload; override;
(*
{$if compilerversion > 30}
    function GetFieldData(Field: TField; var Buffer: TValueBuffer): Boolean; overload; override;
{$else}
    function GetFieldData(Field: TField; Buffer: Pointer): Boolean; overload; override;
{$ifend}
*)
    function DictioField (AField: TAttribute) : dicIDType;
    function IDDictioField (AField: TAttribute) : longint;
    function SubDictioFieldName (AField: TAttribute) : String;
    property CtnObjectList: TCtnObjectList read GetCtnObjectList;
    property CtnObject: TCustomCtnObject read FCtnObject write SetCtnObject;
    property Active;
  end;

{Composant CtnDataset d'accès aux données des objets métiers}
  TCtnDataSet = class(TCustomCtnDataSet)
  published
    property AutoCalcFields;
    property CtnObject;
    property Active;
    property BeforeOpen;
    property AfterOpen;
    property BeforeClose;
    property AfterClose;
    property BeforeInsert;
    property AfterInsert;
    property BeforeEdit;
    property AfterEdit;
    property BeforePost;
    property AfterPost;
    property BeforeCancel;
    property AfterCancel;
    property BeforeDelete;
    property AfterDelete;
    property BeforeScroll;
    property AfterScroll;
    property OnCalcFields;
    property OnDeleteError;
    property OnEditError;
    property OnNewRecord;
    property OnPostError;
    property  Filtered;
    property  OnFilterRecord;
  end;

{Timer pour la synchronisation du chargement d'objets
<br>@link(TCustomCtnObject)}
  TScrollingLoadTimer = class(TComponent)
  private
    FCtnObject : TCustomCtnObject;
    FDataset : TIBCtnDataset;
    FUseDataset : boolean;
    FLoadTimer: TTimer;
    procedure TimerExpired(Sender: TObject);
    procedure Enabled;
    procedure Disabled;
    procedure SetInterval (value : integer);
    function GetInterval : integer;
  protected
  public
    destructor Destroy; override;
    property Dataset : TIBCtnDataset read FDataset write FDataset;
    property CtnObject : TCustomCtnObject read FCtnObject write FCtnObject;
    property Interval : integer read GetInterval write SetInterval;
    property UseDataset : boolean read FUseDataset write FUseDataset;
  end;

type
{Classe ancêtre de tous les objets métiers
<br>@link(TCustomCtnObject)}
  TCtnObject = class (TCustomCtnObject)
  published
    property Active;
    property CtnMaster;
    property CtnDataSet;
    property CtnParentList;
    property Model;
    property CtnList;
    property LoadResult;
    property ReadWrite;
    property ReadOnly;
  end;

{$ifdef fmx}
{$else}
type
  TCustomDesignctnObject = class(TStringGrid)
  protected
  public
    constructor Create (aOwner : Tcomponent); override;
  end;
type
  TDesignCtnObject = class (TCustomDesignCtnObject)
  private
    fCtnObject : TCustomCtnObject;
    function getCtnList: TCtnObjectList;
    function getCtnMasterSource: TCustomCtnObject;
    function getCtnParentList: TCtnObjectList;
    procedure setCtnList(const Value: TCtnObjectList);
    procedure setCtnMasterSource(const Value: TCustomCtnObject);
    procedure setCtnParentList(const Value: TCtnObjectList);
    procedure RefreshGrid;
    function getMergeToMaster: boolean;
    procedure setMergeToMaster(const Value: boolean);
  protected
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;
  public
    constructor Create (aOwner : Tcomponent); override;
    constructor CreateWithCtnObject (aOwner : Tcomponent; aCtnObject : TCustomCtnObject);
    destructor Destroy; override;
  published
    property CtnParentList : TCtnObjectList read getCtnParentList write setCtnParentList;
    property CtnList : TCtnObjectList read getCtnList write setCtnList;
    property CtnMasterSource : TCustomCtnObject read getCtnMasterSource write setCtnMasterSource;
    property MergetoMaster : boolean read getMergeToMaster write setMergeToMaster;
  end;

  TDesignCtnObjectList = class (TCustomDesignCtnObject)
  private
    fCtnObjectList : TCTnObjectList;
    function getCtnDetail: TCustomCtnObject;
    function getCtnMaster: TCustomCtnObject;
    procedure setCtnDetail(const Value: TCustomCtnObject);
    procedure setCtnMaster(const Value: TCustomCtnObject);
    procedure RefreshGrid;
  protected
    procedure Notification( AComponent : TComponent; Operation : TOperation ); override;
  public
    constructor Create (aOwner : Tcomponent); override;
    constructor CreateWithCtnObjectList (aOwner : Tcomponent; aCtnObject : TCtnObjectList);
    destructor Destroy; override;
  published
    property CtnMaster : TCustomCtnObject read getCtnMaster write setCtnMaster;
    property CtnDetail : TCustomCtnObject read getCtnDetail write setCtnDetail;
  end;
{$endif}


{Enregistre un editeur particulier pour un attribut d'une classe d'objet métier
<br>@link(TCustomCtnObject)}
{$ifdef fmx}
procedure RegisterCtnPropertyEditor(const ComponentName: string; const PropertyName: string; EditorClass: iControl); overload;
{$else}
procedure RegisterCtnPropertyEditor(const ComponentName: string; const PropertyName: string; EditorClass: TControlClass); overload;
{$endif}
procedure RegisterCtnPropertyEditor(const ComponentName: string; const PropertyName: string; EditorClassName: string); overload;
{@exclude}
{$ifdef fmx}
function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): iControl;
{$else}
function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): TControlClass;
{$endif}

{}
procedure RegisterCtnPropertyLookupDataset(const ComponentName: string;ADataset: TDataset);
{}
procedure UnRegisterCtnPropertyLookupDataset(const ComponentName: string;ADataset: TDataset);
{}
function GetCtnPropertyLookupDataset (const AComponentName : string): TDataset;


{Renvoi true si le composant Dataset associé à ADatasource est un TCustomDataset
<br>@link(TCustomCtnDataset)}
function IsDatasetCtnDataset (ADatasource : TDatasource) : boolean;
{@exclude}
function GetCtnObjectFromDatasource (ADatasource : TDatasource) : TCustomCtnObject;
{@exclude}
function GetCtnObjectFromComponent (AComponent : TComponent) : TCustomCtnObject;

{Renvoi une instance d'une classe d'objet. Crée l'objet s'il n'existe pas dans le pool d'objets}
function GetInstanceCtnObject (AOwner : TComponent; classType : TCtnClass; Withdataset : boolean = false; aCtnSession : TCtnSession = nil) : TCustomCtnObject;
{Detruit un objet ou le rend disponible pour d'autre usage si l'objet est géré par le pool d'objet}
function DestroyCtnObject (ACtnObject : TCustomCtnObject) : TCustomCtnObject;

{Renvoie le nom du champ de base de donnée associé à l'attribut (nom du champ de l'objet)}
function PropertyFieldName (const S : string): string;


implementation

uses
   Rtti,
   Data.DBXJSON,
{$if compilerversion > 30}
  json ,
{$ifend}
   DBConsts,
   CtnPropTools,
   Dictios,
   CtnConsts,
{$ifndef Android}
   Registry,
{$ifndef UseSoapOnly}
  {$ifdef UseFIBPlus}
   HeCtnModelFibPlus,
  {$endif}
{$endif}
{$ifdef debugCodeSite}
  CodeSiteLogging,
{$endif}
   LibTools,
   CtnDBTools,
//   MemoryDataset,
   MiddleXRTTI,
   SoapClient,
   XMLDatasetUtils,
   JclMime,
   JclStrings,
   DebugTools,
   CtnBinToHexTools,
   XMLTools,
   HeCtnXML,
{$else}
   system.generics.collections,
{$endif}
   Constantes,
   Controltools,
   HeCtnJSON;

type
{@exclude}
  TCtnPoolList = class (TComponent)
  private
{$ifndef Android}
    FLock: TRTLCriticalSection;
{$endif}
    fActivateList : TCtnList;
    fDesActivateList : TCtnList;
    function GetInstanceObject (AOwner : TComponent; classType : TCtnClass; Withdataset : boolean; aCtnSession : TCtnSession = nil) : TCustomCtnObject;
    procedure DesactivateAll;
    procedure Activate (ACtnObject : TCustomCtnObject);
    procedure Desactivate (ACtnObject : TCustomCtnObject);
    procedure  Lock;
    procedure Unlock;
  public
    constructor Create;
    destructor Destroy; override;
  end;

type
{@exclude}
  TMasterDBCtnFieldValues = class(TCustomCtnObject)
  private
    fClassId : string;
    fCtnObjectId : integer;
    procedure SetCtnObjectId (value : integer);
    procedure CreateFieldValue (Attribute : TAttributeEx);
    procedure TransferFieldValue (Attribute : TAttributeEx);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    constructor Create (AOwner : TComponent); override;
    property ClassId : string read fClassId write fClassId;
    property CtnObjectID : integer read fCtnObjectID write SetCtnObjectID;
  published
    property _01_ClassId : string read fClassId write fClassId;
    property _02_CtnObjectID : integer read fCtnObjectID write SetCtnObjectID;
  end;

{@exclude}
  TDBCtnFieldValues = class (TCustomCtnObject)
  private
    fClassId : string;
    fCtnObjectId : integer;
    ffieldIdObj : longint;
    fIdRecord : integer;
    fFieldIndexed : boolean;
    fintegervalue : integer;
    fstringvalue : string;
    fdoublevalue : double;
    fdatetimevalue : Tdatetime;
    fbooleanvalue : boolean;
    fMemovalue : TCtnMemoField;
    procedure SetCtnObjectId (value : integer);
    procedure SetClassId (value : string);
  protected
    function GetTableName : string; override;
  public
    constructor Create (AOwner : TComponent); override;
    property ClassId : string read fClassId write SetClassId;
    property CtnObjectID : integer read fCtnObjectID write SetCtnObjectID;
    property FieldIdobj : longint read ffieldIdobj write ffieldIdObj;
    property IdRecord : integer read FIdRecord write fIdRecord;
    property FieldIndexed : boolean read ffieldIndexed write fFieldIndexed;
    property IntegerValue : integer read fIntegerValue write fIntegerValue;
    property StringValue : string read fStringValue write fstringValue;
    property DoubleValue : double read fDoubleValue write fDoubleValue;
    property DateTimeValue : TDateTime read fDateTimeValue write fDateTimeValue;
    property BooleanValue : boolean read fbooleanValue write fbooleanValue;
    property MemoValue : TCtnMemoField read fMemoValue write fMemoValue;
  published
    property _01_ClassId : string read fClassId write SetClassId;
    property _02_CtnObjectID : integer read fCtnObjectID write SetCtnObjectID;
    property _03_FieldIdobj : longint read ffieldIdobj write ffieldIdObj;
    property _04_IdRecord : integer read FIdRecord write fIdRecord;
    property _05_FieldIndexed : boolean read ffieldIndexed write fFieldIndexed;
    property _06_IntegerValue : integer read fIntegerValue write fIntegerValue;
    property _07_StringValue : string read fStringValue write fstringValue;
    property _08_DoubleValue : double read fDoubleValue write fDoubleValue;
    property _09_DateTimeValue : TDateTime read fDateTimeValue write fDateTimeValue;
    property _10_BooleanValue : boolean read fbooleanValue write fbooleanValue;
    property _11_MemoValue : TCtnMemoField read fMemoValue write fMemoValue;
  end;


type
{@exclude}
  TDBCtnObjDesc = class (TCustomCtnObject)
  private
    fClassId : string;
    fCtnObjectClassName : string;
    fClassTableName : String;
    procedure SetClassId (value : string);
    procedure SetCtnObjectClassName (value : string);
    procedure SetClassTableName (value : string);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : string; override;
  public
    constructor Create (AOwner : TComponent); override;
    property ClassId : string read fClassId write SetClassId;
    property CtnObjectClassName : string read fCtnObjectClassName write SetCtnObjectClassName;
    property ClassTableName : string read fClassTableName write setClassTableName;
    class procedure SetupFieldsProperties; override;
  published
    property _10_ClassId : string read fClassId write SetClassId;
    property _20_Name : string read fCtnObjectClassName write setCtnObjectClassName;
    property _30_ClassTableName : string read fClassTableName write setClassTableName;
  end;

type
{@exclude}
  TCtnFieldDescList = class (TObjectStringList)
  private
    fclassid : string;
    function Newidobj : longint;
  public
    function ObjectOfName (const AName : string) : TCtnFieldDesc;
    function Load (AOwner : TCustomCtnObject) : boolean;
    function Store (AOwner : TCustomCtnObject) : boolean;
  end;

{@exclude}
  TCtnClassFieldDescList = class (TObjectThreadList)
  private
    function GetClassFieldDescList (AOwner : TCustomCtnObject): TCtnFieldDescList;
  protected
    procedure LoadAttributes (AOwner : TCustomCtnObject);
    procedure StoreAttributes (AOwner : TCustomCtnObject);
    procedure StoreAttribute (AOwner : TCustomCtnObject;const AName : string);
    procedure SuppressAttribute (AOwner : TCustomCtnObject;const AName : string);
  end;

type
{@exclude}
  TCtnClassInfoList = class (TObjectThreadList)
  private
    function GetClassFieldInfoList (const AName : string): TFieldInfoList;
  protected
    function GetDictionaryPrepared (const AName : string): boolean;
    procedure SetDictionaryPrepared (const AName : string;Value : boolean);
    property ClassFieldInfoList [const Value : string] : TFieldInfoList read GetClassFieldInfoList;
  end;

{@exclude}
  TCtnPropertyEditorClassList = class (TObjectStringList)
  protected
{$ifdef fmx}
     function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): iControl;
{$else}
     function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): TControlClass;
{$endif}
  end;

{@exclude}
  TCtnPropertyLookupDatasetList = class (TObjectStringList)
  protected
     function GetCtnPropertyLookupDataset (const AComponentName : string): TDataset;
  end;

var
  CtnClassInfoList : TCtnClassInfoList = nil;
  CtnClassFieldDescList : TCtnClassFieldDescList = nil;
  CtnPoolList : TCtnPoolList = nil;
  CtnPropertyEditorClassList : TCtnPropertyEditorClassList = nil;
  CtnPropertyLookupDatasetList : TCtnPropertyLookupDatasetList = nil;


function PropertyFieldName (const S : string): string;
var
  i : integer;

begin
  Result := '';
  if LeftStr(S,1) = PropIdent then
     begin
       i := pos (PropIdent,copy (S,2,Length (S)));
       if i = 0 then
         Result := copy (S,2,length (S)-1)
       else
         begin
           Result := copy (S,i+2,length (S)-i-1);
          end;
     end;
end;

function PropertyFieldNo (const S : string): SmallInt;
var
  i : integer;
  st : string;

begin
  Result := 0;
  if LeftStr(S,1) = PropIdent then
     begin
       St := copy (S,2,length(s)-1);
       i := pos (PropIdent,St);
       if i <> 0 then
          try
            if copy (St,i,1) = PropIdent then
               Result := StrToInt (LeftStr(St,i-1) );
          except
          end;
     end;
end;

function isEqualMasterField (S1,S2 : string) : boolean;
var
  St1,St2 : string;

begin
  if copy (S1,Length (S1),1) = ';' then
     St1 := LeftStr(S1,Length (S1)-1)
   else
    St1 := S1;
  if copy (S2,Length (S2),1) = ';' then
     St2 := LeftStr(S2,Length (S2)-1)
   else
    St2 := S2;
  Result := (AnsiSameText (St1,St2));
end;

constructor TCtnBlobStream.Create (Field: TBlobField; Source : TCtnBlobField; Mode : TBlobStreamMode);
begin
  inherited Create;
  FField := Field;
  FDataSet := FField.DataSet as TCtnDataSet;
  FMode := Mode;
  FSource := Source;
  FSource.Position := 0;
  FSource.Seek(0, soFromBeginning);
//  if Mode = bmWrite then Truncate
end;

destructor TCtnBlobStream.Destroy;
begin
  if FModified then
     begin
       FField.Modified := True;
       try
         FDataSet.DataEvent(deFieldChange, Longint(FField));
       except
         Application.HandleException(Self);
       end;
     end;

  inherited Destroy;
end;

function TCtnBlobStream.Write(const Buffer; Count: Longint): Longint;
begin
  Result := 0;
  if Assigned (FSource) then
     begin
       with FSource do
       begin
//  HE 22/05/2003
//         if Count <= self.Size then
         if self.Position = 0 then
            FSource.Clear;
         Result := FMemory.Write (Buffer,Count);
       end;
       FModified := True;
     end;
end;

function TCtnBlobStream.Read(var Buffer; Count: Longint): Longint;
begin
  Result := 0;
  if Assigned (FSource) then
     with FSource do
     begin
       Result := FMemory.Read (Buffer,Count);
     end;
end;

function TCtnBlobStream.Seek(Offset: Longint; Origin: Word): Longint;
begin
  Result := 0;
  if Assigned (FSource) then
     with FSource do
     begin
       Result := FMemory.Seek (Offset,Origin);
     end;
end;

procedure TCtnBlobStream.Truncate;
begin
  if Assigned (FSource) then
     FSource.Clear;
end;

{TCtnBlobField}
constructor TCtnBlobField.Create;
begin
  inherited Create;
  FModified := true;
  FMemory := TMemoryStream.Create;
end;

destructor TCtnBlobField.Destroy;
begin
  FMemory.Free;
  inherited Destroy;
end;

procedure TCtnBlobField.Assign (Source: TPersistent);
begin
  if Source is TCtnBlobField then
     begin
       FMemory.Clear;
       TCtnBlobField(Source).Position := 0;
       FMemory.LoadFromStream (TCtnBlobField(Source).FMemory);
     end;
end;

function TCtnBlobField.GetAsString : string;
begin
  Result := '';
  setLength (result,Size);
  Position := 0;
//  FMemory.Read(pchar(Result)^,Size);
{$ifndef android}
  FMemory.Read(pAnsichar(Result)^,Size);
{$else}
  FMemory.Read(pchar(Result)^,Size);
{$endif}
  Position := 0;
end;

procedure TCtnBlobField.SetAsString (value: string);
begin
  Size := 0;
  FMemory.write(pchar(Value)^,Length(value));
//  FMemory.write(pAnsichar(Value)^,Length(value));
  Position := 0;
end;

function TCtnBlobField.GetSize : longint;
begin
  Result := FMemory.Size;
end;

procedure TCtnBlobField.SetSize (value : longint);
begin
  FMemory.Size := value;
end;

procedure TCtnBlobField.LoadFromFile (const AFileName : string);
begin
  fMemory.Position := 0;
  FMemory.LoadFromFile (AFileName);
  fMemory.Position := 0;
end;

procedure TCtnBlobField.SaveToFile (const AFileName : string);
begin
  fMemory.Position := 0;
  FMemory.SaveToFile (AFileName);
  fMemory.Position := 0;
end;

function TCtnBlobField.GetPosition : longint;
begin
  Result := FMemory.Position;
end;

procedure TCtnBlobField.SetPosition (value : longint);
begin
  FMemory.Position := value;
end;

procedure TCtnBlobField.Clear;
begin
  FMemory.Clear;
end;

function TCtnBlobField.Seek(Offset: Longint; Origin: Word): Longint;
begin
  result := FMemory.seek (Offset,Origin);
end;

{TCtnImageField}

(*
procedure TCtnImageField.Assign (Source: TPersistent);
begin
  if Source is TBlobField then
     begin
       try
         Clear;
//         Assign (Source);
         TBlobField(Source).SaveToStream(self);
       except
         Clear;
       end;
     end;
end;
*)

{TCtnArrayOfRealField}
constructor TCtnArrayOfReal48Field.Create;
begin
  inherited Create;
  FSize := SizeOf(Real48);
end;

function TCtnArrayOfReal48Field.GetOffSet (ACol, ARow: Integer) : longint;
begin
  Result := 0;
  if FRowCount * FColCount = 0 then exit;
  Result := (FColCount * (ARow-1) + ACol-1)*FSize;
  if Result > FMemory.Size then
     Result := FMemory.Size-1;
//     Result := FMEmory.Size-fSize;
end;

function TCtnArrayOfReal48Field.GetAbsoluteOffSet (ACol: Integer) : longint;
begin
  Result := (ACol-1)*FSize;
  if Result > FMemory.Size then
     Result := FMEmory.Size-1;
//     Result := FMEmory.Size-fSize;
end;

function TCtnArrayOfReal48Field.GetCells(ACol, ARow: Integer): real;
var
  R : Real48;
  i : integer;

begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    i := GetOffset (ACol,ARow);
    if i+fsize> Memory.Size  then  exit;
    FMemory.Seek (i,soFromBeginning);
    FMemory.ReadBuffer (R,FSize);
    Result := R;
  except
  end;
end;

procedure TCtnArrayOfReal48Field.SetCells(ACol, ARow: Integer; const Value: real);
var
  R : Real48;
  i : integer;

begin
  try
    i := GetOffset (ACol,ARow);
//    if i+fsize> Memory.Size  then  exit;

    FMemory.Seek (i,soFromBeginning);
    R := Value;
    FMemory.WriteBuffer (R,FSize);
  except
  end;
end;

function TCtnArrayOfReal48Field.GetAbsoluteCells(ACol: Integer): Real;
var
  R : Real48;
  i : integer;

begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    i := GetAbsoluteOffset (ACol);
    if i+fsize > fMemory.Size then exit;
    FMemory.Seek (i,soFromBeginning);
    FMemory.ReadBuffer (R,FSize);
    Result := R;
  except
  end;
end;

procedure TCtnArrayOfReal48Field.SetAbsoluteCells(ACol: Integer; const Value: real);
var
  R : Real48;
  i : integer;

begin
  try
    i := GetAbsoluteOffset (ACol);
//    if fsize > fMemory.Size then exit;
    FMemory.Seek (i,soFromBeginning);
    R := Value;
    FMemory.WriteBuffer (R,FSize);
  except
  end;
end;

{TCtnArrayOfDoubleField}
constructor TCtnArrayOfDoubleField.Create;
begin
  inherited Create;
  FSize := SizeOf(Double);
end;

function TCtnArrayOfDoubleField.GetCells(ACol, ARow: Integer): double;
begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.ReadBuffer (Result,FSize);
  except
  end;
end;

procedure TCtnArrayOfDoubleField.SetCells(ACol, ARow: Integer; const Value: double);
begin
  try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.WriteBuffer (Value,FSize);
  except
  end;
end;

function TCtnArrayOfDoubleField.GetAbsoluteCells(ACol: Integer): double;
begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    FMemory.Seek (GetAbsoluteOffset (ACol),soFromBeginning);
    FMemory.ReadBuffer (Result,FSize);
  except
  end;
end;

procedure TCtnArrayOfDoubleField.SetAbsoluteCells(ACol: Integer; const Value: double);
begin
  try
    FMemory.Seek (GetAbsoluteOffset (ACol),soFromBeginning);
    FMemory.WriteBuffer (Value,FSize);
  except
  end;
end;

{TCtnArrayOfSmallIntField}
constructor TCtnArrayOfSmallIntField.Create;
begin
  inherited Create;
  FSize := SizeOf(SmallInt);
end;

function TCtnArrayOfSmallIntField.GetCells(ACol, ARow: Integer): SmallInt;
begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.ReadBuffer (Result,FSize);
  except
  end;
end;

procedure TCtnArrayOfSmallIntField.SetCells(ACol, ARow: Integer; const Value: SmallInt);
begin
  try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.WriteBuffer (Value,FSize);
  except
  end;
end;

{TCtnArrayOfByteField}
constructor TCtnArrayOfByteField.Create;
begin
  inherited Create;
  FSize := SizeOf(Byte);
end;

function TCtnArrayOfByteField.GetCells(ACol, ARow: Integer): Byte;
begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.ReadBuffer (Result,FSize);
  except
  end;
end;

procedure TCtnArrayOfByteField.SetCells(ACol, ARow: Integer; const Value: Byte);
begin
  Try
    FMemory.Seek (GetOffset (ACol,ARow),soFromBeginning);
    FMemory.WriteBuffer (Value,FSize);
  except
  end;
end;

function TCtnArrayOfByteField.GetAbsoluteCells(ACol: Integer): byte;
begin
  Result := 0;
  if FMemory.Size = 0 then exit;
  try
    FMemory.Seek (GetAbsoluteOffset (ACol),soFromBeginning);
    FMemory.ReadBuffer (Result,FSize);
  except
  end;
end;

procedure TCtnArrayOfByteField.SetAbsoluteCells(ACol: Integer; const Value: byte);
begin
  try
    Fmemory.Seek (GetAbsoluteOffset (ACol),soFromBeginning);
    Fmemory.WriteBuffer (Value,FSize);
  except
  end;
end;

{TCtnBlobMemo}
constructor TCtnMemoField.Create;
begin
  inherited Create;
  FList := TStringList.Create;
end;

destructor TCtnMemoField.Destroy;
begin
  FList.Free;
  inherited Destroy;
end;

procedure TCtnMemoField.Assign (Source: TPersistent);
begin
  if Source is TStrings then
     begin
//       FList.Assign (Source);
       FMemory.Clear;
       FList.Assign (Source);   //!!
       FList.SaveToStream (Fmemory);
     end
    else
  if Source is TBlobField then
     begin
       try
         FMemory.Clear;
         FList.Assign (Source);   //!!
         FList.SaveToStream (FMemory);
       except
         FMemory.Clear;
       end;
     end;
end;

function TCtnMemoField.GetAsString : String;
begin
  Fmemory.Position := 0;
  FList.Clear;
  FList.LoadFromStream (Fmemory);
  Result := FList.Text;
  FList.Clear;
end;

procedure TCtnMemoField.SetAsString (value: String);
begin
  FMemory.Clear;
  FList.Clear;
  FList.Text := value;
  FList.SaveToStream (Fmemory);
  flist.Clear;
end;

function TCtnMemoField.GetLines : TStringList;
begin
  FMemory.Position := 0;
  FList.Clear;
  FList.LoadFromStream (FMemory);
  Result := FList;
end;

procedure TCtnMemoField.SetLines (value: TStringList);
begin
  FMemory.Clear;
  FList.Clear;
  FList.AddStrings (value);
  FList.SaveToStream (FMemory);
end;

{TCtnList}
procedure TCtnList.MoveTo (value : TCustomCtnObject; var Cible : TCtnList);
begin
  if not Assigned (Cible) then
     Cible := TCtnList.Create (false,dupAccept);

  Cible.AddObject ('',value);
  DeleteObject (value);
end;

function TCtnList.GetEnumerator: TCtnListEnumerator;
begin
  Result := TCtnListEnumerator.Create(self);
end;

procedure TCtnList.InsertTo (value : TCustomCtnObject; var Cible : TCtnList);
var
  i : integer;
  l : integer;
  s : string;

begin
  if not Assigned (Cible) then
     Cible := TCtnList.Create (false,dupAccept);
  i := IndexOfObject (value);
  if i < 0 then exit;
  S := Strings [i];
  l := -1;
  if S <> '' then
     try
       l := StrToInt (Strings[i])-1;
     except
       l := -1;
     end;
  if (l = -1) or (l > Cible.Count) then
     Cible.AddObject ('',value)
   else
     Cible.InsertObject (l,'',value);
  DeleteObject (value);
end;

procedure TCtnList.MoveAllTo (var Cible : TCtnList; NewOwner : TComponent);
var
  i : integer;
  Obj : TComponent;

begin
  if not Assigned (Cible) then
     Cible := TCtnList.create (false,dupAccept);

  for i := 0 to Count-1 do
  begin
    Obj := Objects[i] as TComponent;
    if NewOwner <> nil then
       ChangeOwner (Obj,NewOwner);

    Cible.AddObject ('',Obj);
  end;
  Clear;
end;

procedure TCtnList.InternalFreeObject(Item: tObject);
begin
  if Item is TCustomCtnObject then
     begin
       DestroyCtnObject(TCustomCtnObject(item))
     end
    else
      inherited InternalFreeObject(item);
end;

{*********************************************************************}
{*                          TCtnObjectList                              }
{*********************************************************************}
constructor TCtnObjectList.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FListe := TCtnList.Create (false,dupAccept);
  FAddList := TCtnList.Create (false,dupIgnore);
  FReadWrite := true;
  FReadOnly := false;
  FRenumIncIdObject := 100;
end;

destructor TCtnObjectList.Destroy;
begin
  if FDetail <> nil then
     FDetail.CtnParentList := nil;
  if CtnMaster <> nil then
     CtnMaster.FObjectList := nil;
  FMaster := nil;

  FDetail := nil;
  {Les objets sont propriété des composants donc détruit par eux !}
  FListe.DestroyObjects := false;
  FListe.Free;
  if Assigned (FSuppressList) then
     FSuppressList.DestroyObjects := false;
  FSuppressList.Free;
  FAddList.DestroyObjects := false;
  FAddList.Free;
  inherited Destroy;
end;

procedure TCtnObjectList.Notification( AComponent : TComponent; Operation : TOperation );
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove ) and ( AComponent = FMaster ) then
     begin
       FMaster := nil;
     end
   else
  if (Operation = opRemove ) and ( AComponent = FDetail ) then
     begin
       FDetail := nil;
     end;
end;

function TCtnObjectList.FirstObjectItems : TCustomCtnObject;
begin
  Result := GetObjectItems (0);
end;

{Renvoie l'objet enfant en cours (détail) pris dans la liste ctnlist de l'objet self}
function TCtnObjectList.CurrentObjectItems : TCustomCtnObject;
begin
  Result := nil;
  if FDetail <> nil then
     if FDetail.CtnDataSet <> nil then
        begin
          Result := GetObjectItems(FDetail.CtnDataSet.RecNo-1);
        end;
end;

function TCtnObjectList.LastObjectItems : TCustomCtnObject;
begin
  Result := GetObjectItems (FListe.Count-1);
end;

function TCtnObjectList.GetObjectItems (index : integer) : TCustomCtnObject;
begin
  Result := nil;
  if (Index >= FListe.Count) or (Index < 0) then exit;
  try
    Result := TCustomCtnObject (FListe.Objects [index]);
  except
    Result := nil;
  end;
end;

procedure TCtnObjectList.SetSuppressedAsXML  (value : string);
begin
end;

function TCtnObjectList.GetSuppressedAsXML : string;
{$ifndef Android}
var
  fquick : TCtnQuickRTTI;
{$endif}
begin
  result := '';
{$ifndef Android}
  if not Assigned (FSuppressList) then exit;
  Result := xmlVersion;
  Result := '';
  fquick := TCtnQuickRTTI.Create;
  try
    fQuick.RTTIObject := self.FSuppressList;
    Result := fQuick.XML;
  finally
    fQuick.Free;
  end;
{$endif}
end;

function TCtnObjectList.GetSuppressedItems (index : integer) : TCustomCtnObject;
begin
  try
    if not Assigned (FSuppressList) then
       FSuppressList := TCtnList.Create (false,dupIgnore);
    Result := TCustomCtnObject (FSuppressList.Objects [index]);
  except
    Result := nil;
  end;
end;


function TCtnObjectList.GetSuppressedItemsCount : integer;
begin
  try
    if not Assigned (FSuppressList) then
       Result := 0
     else
       Result := FSuppressList.Count;
  except
    Result := 0;
  end;
end;

function TCtnObjectList.GetAddItems (index : integer) : TCustomCtnObject;
begin
  try
    if not Assigned (FAddList) then
       FAddList := TCtnList.Create (false,dupIgnore);
    Result := TCustomCtnObject (FAddList.Objects [index]);
  except
    Result := nil;
  end;
end;

procedure TCtnObjectList.SetCtnMaster (value : TCustomCtnObject);
begin
  if FMaster <> Value then
     begin
       FreeAll;
       if Assigned (FMaster) then
          begin
            FMaster.FObjectList := nil;
            if Assigned (FDetail) then
               begin
                 FDetail.CtnMaster := nil;
                 FDetail.CtnMasterSource := nil;
                 FDetail.CtnMasterFields := '';
               end;
          end;
       FMaster := Value;
       if Assigned (FMaster) then
          begin
            if Assigned (FDetail) then
               begin
                 FDetail.CtnMaster := nil;
                 FDetail.CtnMasterSource := FMaster;
               end;
          end;
       if Assigned (Value) then
          begin
            Value.FObjectList := self;
            Value.FreeNotification(Self);
          end;
     end;
end;

procedure TCtnObjectList.SetCtnDetail (value : TCustomCtnObject);
begin
  if value <> FDetail then
     begin
       FreeAll;
       if Assigned (FDetail) then
          FDetail.FCtnParentList := nil;
       FDetail := value;
       if Assigned (FDetail) then
          begin
            FDetail.FCtnParentList := self;
            FDetail.CtnMaster := nil;
            FDetail.CtnMasterSource := FMaster;
          end;
       if Assigned (Value) then Value.FreeNotification(Self);
     end;
end;

function TCtnObjectList.GetCount : integer;
begin
  if Assigned (FListe) then
     Result := FListe.Count
   else
     Result := 0;
end;

procedure TCtnObjectList.FreeAll;
begin

(*
  if Assigned (FDetail) then
     if Assigned (FDetail.CtnDataset) then
//     if Self.Count = 0 then
        with FDetail.CtnDataset do
        begin
          Active := false;
        end;
*)

  if Assigned (FDetail) then
     if Assigned (FDetail.CtnDataset) then
        with FDetail.CtnDataset do
        begin
          ClearBuffers;
        end;

  FListe.FreeAll;
  if Assigned (FSuppressList) then
     FSuppressList.FreeAll;



(*
  if Assigned (FDetail) then
     if Assigned (FDetail.CtnDataset) then
//     if Self.Count = 0 then
        with FDetail.CtnDataset do
        begin
          Active := true;
        end;
*)
end;

procedure TCtnObjectList.Clear;
begin
  FListe.Clear;
end;

procedure TCtnObjectList.FillCtnMasterFieldsValueToAll;
var
  i : integer;
  ObjSource : TCustomctnObject;

begin
  for i := 0 to Count-1 do
  begin
    ObjSource := ObjectItems [i];
    if ObjSource.FCtnMasterSource<> nil then
       ObjSource.FillCtnMasterFieldsToChild (ObjSource.FCtnMasterSource)
      else
       ObjSource.FillCtnMasterFieldsToChild (FDetail);
    ObjSource.FillCtnMasterFieldsValueToAll;
  end;
end;

function TCtnObjectList.FirstObject: TCustomCtnObject;
begin
  Result := ObjectItems[0];
end;

function TCtnObjectList.LastObject: TCustomCtnObject;
begin
  Result := ObjectItems[fListe.Count-1];
end;

procedure TCtnObjectList.ClearIdRecordValue;
var
  i : integer;
  ObjSource : TCustomctnObject;

begin
  for i := 0 to Count-1 do
  begin
    ObjSource := ObjectItems [i];
    ObjSource.IdRecordvalue := 0;
    ObjSource.ClearIdRecordvalue;
  end;
end;

procedure TCtnObjectList.FreeAt (index : integer);
begin
  FListe.FreeAt (index);
end;

procedure TCtnObjectList.FreeItemIndex (index : integer);
begin
  FListe.FreeAt (index);
end;

procedure TCtnObjectList.RemoveItem (item : TCustomCtnObject);
var
  i : integer;

begin
  if item = nil then exit;
  i := IndexOfObject (item);
  if I >= 0 then
     FListe.Delete(I);
end;

procedure TCtnObjectList.FreeItem (item : TCustomCtnObject);
begin
  FListe.FreeObject (item);
end;

function TCtnObjectList.IndexOfObject (AObject : TObject): integer;
begin
  Result := FListe.IndexOfObject (AObject);
end;

procedure TCtnObjectList.Insert(Index: Integer; Item: TObject);
begin
  FListe.InsertObject (Index,'',Item);
end;

procedure TCtnObjectList.Add (Item : pointer);
begin
  if not FSorted then
     FListe.InsertObject (FListe.Count,'', Item)
   else
     FListe.AddObject ('',Item);
end;

function TCtnObjectList.GetIdCtnChild : integer;
begin
  inc (FIdCtnChild);
  Result := FIdCtnChild;
end;

(*
procedure TCtnObjectList.CopyContentFrom (Source : TCtnObjectList);
var
  i : integer;
  ObjSource : TCustomctnObject;

begin
  for i := 0 to Count-1 do
  begin
    ObjSource := Source.ObjectItems [i];
    ObjectItems[i].CopyContentFrom (ObjSource);
  end;
 SetModified (true);
end;
*)

procedure TCtnObjectList.CopyContentFrom (Source : TCtnObjectList);
var
  i : integer;
  ObjSource : TCustomctnObject;
  ObjCible : TCustomCtnObject;

begin
  for i := 0 to source.Count-1 do
  begin
    ObjSource := Source.ObjectItems [i];
    ObjCible := ObjectItems[i];
    if ObjCible = nil then
       ObjCible := CreateAndAddCtnObject;
    ObjCible.CopyAllContentFrom (ObjSource);
  end;
 SetModified (true);
end;

procedure TCtnObjectList.CopyObjectsFrom (Source : TCtnObjectList);
var
  i : integer;
  ObjSource : TCustomctnObject;
  ObjTmp : TCustomCtnObject;

begin
  FreeAll;
  for i := 0 to Source.Count-1 do
  begin
    ObjSource := Source.ObjectItems [i];
    ObjTmp := CreateAndAddCtnObject;
    ObjTmp.CopyContentFrom (ObjSource,false);
    ObjTmp.IdRecordValue := 0;
  end;
 SetModified (true);
end;

function TCtnObjectList.CreateCtnObject (aObject : TCustomCtnObject=nil) : TCustomCtnObject;
var
  Reference : TCtnClass;

begin
  Result := nil;
  if aObject = nil then
     begin
       if not Assigned (CtnDetail) then exit;
       Reference := CtnDetail.GetChildCtnClass;

       Result := GetInstanceCtnObject(CtnDetail.Owner,Reference);
       if Result = nil then exit;
     end
   else
     Result := aObject;

  Result.FCtnParentList := self;

  Result.FCtnMasterSource := CtnDetail.CtnMasterSource;
  Result.CtnSession := CtnDetail.CtnSession;
  Result.UseSoapAccess := CtnDetail.UseSoapAccess;

// Propriété Name utile pour le debogage !!
{$ifdef debug}
  try
    if CtnDetail.Name <> '' then
       Result.Name := CtnDetail.Name+'_'+IntToStr (IdCtnChild);
  except
  end;
{$endif}

  if Assigned (CtnDetail.Model) then
     begin
       Result.FillCtnMasterFieldsToChild (CtnDetail);
       Result.IdObjectValue := 0;
     end;

  Result.SetupChildCtnObject (self);

  if Assigned (FOnCreateObject) then
     FOnCreateObject(result);
end;

function TCtnObjectList.CreateAndAddCtnObject (aObject : TCustomCtnObject=nil): TCustomCtnObject;
begin
  Result := CreateCtnObject (aObject);
  if Assigned (Result) then
     begin
       Add (Result);
       Result.Child := true;
       Result.Modified := true;
       CreateNewIdObject(result);
       CreateNewIndexIdOrdre (Count-1);
       if Assigned (CtnDetail) then
          CtnDetail.Refresh;
     end;
end;

function TCtnObjectList.CreateAndInsertCtnObject (Index : integer; aObject : TCustomCtnObject=nil) : TCustomCtnObject;
begin
  Result := CreateCtnObject(aObject);
  if Assigned (Result) then
     begin
       Result.Child := true;
       Insert (Index,Result);
       Result.Modified := true;
       CreateNewIdObject(result);
       CreateNewIndexIdOrdre (index);
       if Assigned (CtnDetail) then
          CtnDetail.Refresh;
     end;
end;

function TCtnObjectList.CreateNewIdObject (AObject : TCustomCtnObject) : longint;
var
  i : integer;
  ObjTmp : TCustomCtnObject;
  L : longint;

begin
  Result := 0;
  L := 0;
  if not Assigned (CtnDetail) then exit;
  if CtnDetail.NameIdObject <> '' then
     for i := 0 to Count -1 do
     begin
       ObjTmp := ObjectItems [I];
       if ObjTmp.IdObjectValue >= L then
          L := ObjTmp.IdObjectValue;
     end;
  Result := L+FRenumIncIdObject;
  if AObject <> nil then
     if AObject.IdObjectValue = 0 then
        AObject.IdObjectValue := Result;
end;

function TCtnObjectList.CreateNewIndexIdObject (NewIndex : integer): longint;
var
  ObjTmp : TCustomCtnObject;
  L1,L2,L3 : longint;

begin
  L1 := 0;
  L2 := 0;
  ObjTmp := nil;
  if NewIndex-1 >= 0 then
     ObjTmp := ObjectItems [NewIndex-1];
  if Assigned (ObjTmp) then
     L1 := ObjTmp.IdObjectValue;
  ObjTmp := nil;
  if NewIndex+1 < Count then
     ObjTmp := ObjectItems [NewIndex+1];
  if Assigned (ObjTmp) then
     L2 := ObjTmp.IdObjectValue;
  ObjTmp := ObjectItems [NewIndex];
  L3 := (L2+L1) div 2;
  L3 := abs(l1-l2) div 2;
  if l1 > l2 then
     l3 := l2+l3
   else
     l3 := l1+l3;
  if L3 = L1 then
     L3 := L2;
  if L2 <> 0 then
     ObjTmp.IdObjectValue := L3;
  ObjTmp.Modified := true;
  Result := ObjTmp.IdObjectValue;
end;

function TCtnObjectList.CreateNewIndexIdOrdre (NewIndex : integer): longint;
var
  ObjTmp : TCustomCtnObject;
  L1,L2,L3 : longint;

begin
  L1 := 0;
  L2 := 0;
  ObjTmp := nil;
  if NewIndex-1 >= 0 then
     ObjTmp := ObjectItems [NewIndex-1];
  if Assigned (ObjTmp) then
     L1 := ObjTmp.IdOrdreValue;
  ObjTmp := nil;
  if NewIndex+1 < Count then
     ObjTmp := ObjectItems [NewIndex+1];
  if Assigned (ObjTmp) then
     L2 := ObjTmp.IdOrdreValue;
  ObjTmp := ObjectItems [NewIndex];
//  L3 := (L2+L1) div 2;
  L3 := abs(l1-l2) div 2;
  if l1 > l2 then
     l3 := l2+l3
   else
     l3 := l1+l3;

  if L3 = L1 then
     L3 := L2;
  if L2 <> 0 then
     ObjTmp.IdOrdreValue := L3
   else
     ObjTmp.IdOrdreValue := L1+FRenumIncIdObject;
  ObjTmp.Modified := true;
  Result := ObjTmp.IdOrdreValue;
end;

procedure TCtnObjectList.ExecuteRenumIdOrdreObject;
var
  i : integer;
  L : longint;
  ObjTmp : TCustomCtnObject;

begin
  if not FRenumIdObject then exit;
  for i := 1 to Count - 1 do
  begin
    L := 0;
    ObjTmp := ObjectItems [I];
    if i+1 < Count then
       L := ObjectItems [I+1].IdOrdreValue;
    if L <> 0 then
       if ObjTmp.IdOrdreValue >= L then
         CreateNewIndexIdOrdre (i);
  end;
end;

procedure TCtnObjectList.SetRenumIdObject (value : boolean);
begin
  if FRenumIdobject <> value then
     ExecuteRenumIdOrdreObject;
  FRenumIdobject := value;
end;

procedure TCtnObjectList.SetSorted (value : boolean);
begin
  FSorted := value;
end;

// Méthode de tri des listes
var
//  OrderByNameTmp : String;
//  orderDirection : integer;
  SortByNameList : TStringList;

(*
function CompareCtnObject (Item1, Item2: Pointer): Integer;
var
  Attr1,Attr2 : TAttribute;
  s : string;

begin
  Result := 0;
  Attr1 := TCustomctnObject (Item1).Attributes.ItemByName (OrderByNameTmp);
  Attr2 := TCustomctnObject (Item2).Attributes.ItemByName (OrderByNameTmp);
  if Assigned (Attr1) and Assigned (Attr2) then
     Result := orderDirection*Attr1.CompareTo (Attr2);
end;
*)

function Compare2CtnObject (Item1, Item2: Pointer): Integer;
var
  Attr1,Attr2 : TAttribute;
  s,s1 : string;
  i : integer;
  OrderByNameTmp : String;
  orderDirection : integer;

begin
  Result := 0;
  if sortByNameList = nil then exit;
  
  for i := 0 to  SortByNameList.Count - 1 do
  begin
    s := SortByNameList[i];
    OrderDirection := 0;
    s1 := RightPart(s);
    if AnsiSameText(s1,'desc') then
       orderDirection := -1
     else
       orderDirection := 1;
    OrderByNameTmp := leftPart(s);
    Attr1 := TCustomctnObject (Item1).Attributes.ItemByName (OrderByNameTmp);
    Attr2 := TCustomctnObject (Item2).Attributes.ItemByName (OrderByNameTmp);
    if Assigned (Attr1) and Assigned (Attr2) then
       Result := orderDirection*Attr1.CompareTo (Attr2);
    if Result <> 0 then exit;
  end;
end;

procedure TCtnObjectList.SortBy (orderBy: String);
//procedure TCtnObjectList.SortBy (const OrderByName : string; Descendant : boolean);
var
  ListTmp : TList;
  i : integer;

begin
  ListTmp := TList.Create;
  SortByNameList := TStringList.Create;
  try
    GetDelimitedText(SortByNameList,orderby);

    for i := 0 to FListe.Count -1 do
      ListTmp.Add (ObjectItems [i]);

//    if descendant then orderDirection := 1 else orderDirection := -1;
//    OrderByNameTmp := OrderbyName;
//    ListTmp.Sort (CompareCtnObject);
    ListTmp.Sort (Compare2CtnObject);
    FListe.Clear;
    for i := 0 to ListTmp.Count -1 do
      FListe.AddObject ('',ListTmp.Items [i]);
  finally
    ListTmp.Free;
    SortByNameList.Free;
  end;
end;

procedure TCtnObjectList.SetModified (value : boolean);
begin
  if Assigned (CtnDetail) then
     CtnDetail.Modified := value;
end;

procedure TCtnObjectList.SetAllModified (value : boolean);
var
  i : integer;
  o : TCustomCtnObject;

begin
  for i := 0 to self.Count - 1 do
  begin
    o := ObjectItems[i];
//    o.Modified := value;
    o.SetAllModified (value);
  end;
end;

function TCtnObjectList.GetOneModified : boolean;
var
  i : integer;

begin
  Result := false;
  if Assigned (FSuppressList) then
     Result := (FSuppresslist.Count > 0);
  if not Result then
     for i := 0 to Count-1 do
        if ObjectItems [i].OneModified then
         begin
           Result := true;
           Break;
         end;
end;

function TCtnObjectList.GetCountModified : integer;
var
  i : integer;

begin
  Result := 0;
  for i := 0 to Count-1 do
    if ObjectItems [i].Modified then
       begin
         Result := Result +1;
       end;
end;

function TCtnObjectList.GetEnumerator: TCtnObjectEnumerator;
begin
  Result := TCtnObjectEnumerator.Create(self);
end;

procedure TCtnObjectList.DoReport (Report : TComponent);
var
  i : integer;

begin
  for i := 0 to Count -1 do
    ObjectItems [i].DoReport (Report);  
end;

procedure TCtnObjectList.CtnLinkChange;
var
  i : integer;

begin
  for I := 0 to Count-1 do
    ObjectItems [I].CtnLinkChange;
end;

procedure TCtnObjectList.SelectRecords (var OldActive : boolean);
begin
{$ifndef UseSoapOnly}
  OldActive := FDetail.Active;
{$ifdef UseFIBFibPlus}
  if (FDetail.Model <> nil) then
{$endif}
     begin
       FDetail.DoBeforeLoadList;
       if (not Assigned (FDetail.CtnMasterSource)) or
          (not Assigned (FMaster.Model)) or
          (not Assigned (FMaster.Datasource)) or
          (not FMaster.Model.Active) then
          begin
            FDetail.Active := false;
// Inutile apres modif de TFIBDataset.internalopen
{$ifdef UseFIBFibPlus}
            FDetail.Model.MasterSource := nil; // fibplus
{$endif}
            FDetail.TransferMastertoParams (FMaster,FDetail);
            FDetail.model.Setparams('bufferchunks='+intToStr(Count+2)+';unidirectional=false;cachedupdates=true;cachemodelkind=cmkstandard');
            FDetail.Active := true;
            FDetail.LoadResult := false;
         end
       else
         begin
{$ifdef UseFIBFibPlus}
            FDetail.Active := false;  // modif HE 6/01/2009
            FDetail.Model.MasterSource := nil; // fibplus
{$endif}
           FDetail.TransferMastertoParams (FMaster,FDetail);  //Normalement inutile Datasource
           FDetail.Active := true;
           FDetail.LoadResult := false;
         end;
    end;
{$endif}
end;

procedure TCtnObjectList.Load;
var
  ObjTmp  : TCustomCtnObject;
  OldActive : boolean;
  oldFiltered : Boolean;

begin
  if Assigned (FDetail) then
     begin
       FDetail.FillCtnMasterFields (FMaster,FDetail);

      if FDetail.FCtnDataSet<> nil then
         begin
           oldFiltered := fDetail.fCtnDataset.Filtered;
           fDetail.fCtnDataset.Filtered := false;
         end;
     end;

  FreeAll;

  if Assigned (FDetail) and ReadWrite then
     begin
{$ifndef UseBDE}
       FDetail.StartTransactionObject;
{$endif}
       SelectRecords (OldActive);

       if Assigned (FDetail.Model) then
          begin
            with FDetail.Model do
             if RecordCount <> 0 then
                begin
                  First;
                  while not EOF do
                  begin
                    FDetail.LoadResult := true;
                    FDetail.TransferFromTable;
                    ObjTmp := Self.CreateAndAddCtnObject;
                    ObjTmp.CloneCtnObjectFrom (FDetail);
                    ObjTmp._CopyContentFrom (FDetail,true);
                    ObjTmp.Modified := false;
                    // Crée une CtnListe pour chaque détail
                    if Assigned (FDetail.CtnList) then
                       begin // ajout du bloc modif he 23/03/2009
                       if Assigned (FDetail.CtnDetail) and
                          Assigned (FDetail.CtnList.CtnMaster) then
                          begin
//                            FDetail.CloneCtnListCtnObject (ObjTmp);
                            FDetail.ReadWrite := false;
                            FDetail.CtnDetail.Active := false;
                            FDetail.CtnDetail.Modified := true;
                            FDetail.Load;
                            if ObjTmp.CtnList <> nil then
                               FDetail.CtnList.FListe.MoveAllTo (ObjTmp.CtnList.FListe,ObjTmp);
                            FDetail.ReadWrite := true;
                          end;
                       end
                        else
                          ObjTmp.Load;

                    if Assigned (FDetail.CtnObjectNodes) then
                       if FDetail.CtnObjectNodes.Count <> 0 then
                          begin
//                            FDetail.CloneCtnNodesCtnObject (ObjTmp);
                            ObjTmp.ReadWrite := false;
                            ObjTmp.Load;
                            ObjTmp.ReadWrite := true;
                          end;
                    Next;
                  end;
                end;
          end;

       if GetCount <> 0 then
          begin
            if Assigned (FDetail.CtnDataset) then
               begin
                 FDetail.CtnDataset.DoAfterOpen;
//Inutile car doafteropen surchargée
//                 FDetail.CtnDataset.DoAfterScroll;
               end
             else
               FDetail.CopyContentFrom (ObjectItems [0]);
          end
        else
          if Assigned (FDetail.CtnDataset) then
             begin
// Modif 05/08/2005
               FDetail.CtnDataset.ClearBuffers;
               if FDetail.CtnDataset.Active then
                  begin
                    FDetail.CtnDataset.DataEvent(deDataSetChange,	0);
//                    FDetail.CtnDataset.DataEvent(deLayoutChange	,	0);

                  end;
// fin modif
             end;


       FDetail.DoAfterLoadList;

       FDetail.LoadResult := false;

       FDetail.CommitObject;
       FDetail.Active := OldActive;

       if FDetail.FCtnDataSet<> nil then
          FDetail.fCtnDataset.Filtered := oldFiltered;

     end;
end;

procedure TCtnObjectList.LoadNodes;
var
  ObjTmp  : TCustomCtnObject;
  ILIG    : integer;
  OldActive : boolean;

begin
  try
    if ReadWrite then
       begin
         for ILIG := 0 to Count -1 do
         begin
           ObjTmp := ObjectItems [ILIG];
           ObjTmp.LoadResult := false;

{$ifndef UseBDE}
           ObjTmp.StartTransactionObject;
{$endif}
           ObjTmp.SelectRecords (OldActive);

           if ObjTmp.LoadResult then
              begin
                ObjTmp.TransferFromTable;
              end
           else
              ObjTmp.ClearBlobs;

           if Assigned (ObjTmp.Model) then
              ObjTmp.Modified := false
            else
              ObjTmp.FillCtnMasterFields (ObjTmp.CtnMasterSource,ObjTmp);

           if Assigned (ObjTmp.FObjectList) then
              begin
                if ObjTmp.LoadResult then
                   ObjTmp.FObjectList.Load
                 else
                   begin
                     ObjTmp.FObjectList.FreeAll;
                     if not Assigned (ObjTmp.Model) then
                        begin
                          with ObjTmp.FObjectList do
                             if Assigned (FDetail) then
                                FDetail.FillCtnMasterFields (FMaster,FDetail);

                          ObjTmp.FObjectList.Load;
                        end;
                   end;
              end;

           if Assigned (ObjTmp.FObjectNodes) then
              if ObjTmp.LoadResult then
                 ObjTmp.FObjectNodes.LoadNodes
               else
                 begin
                   if not Assigned (ObjTmp.Model) then
                      begin
                        with ObjTmp.FObjectNodes do
                             if Assigned (FDetail) then
                                FDetail.FillCtnMasterFields (FMaster,FDetail);

                        ObjTmp.FObjectNodes.LoadNodes;
                      end;
                 end;

           ObjTmp.Refresh;

           ObjTmp.CommitObject;
           ObjTmp.Active := OldActive;
         end;
       end;
  except
  end;
end;

procedure TCtnObjectList.Post;
var
  i : integer;
  ObjTmp : TCustomCtnObject;

begin
  if FDetail <> nil then
     if FDetail.CtnDataSet <> nil then
        begin
          with FDetail.CtnDataset do
            if State in [dsEdit, dsInsert] then
               Post;
        end;
     
  for I := 0 to self.Count -1 do
  begin
    ObjTmp := ObjectItems [I];
    ObjTmp.Post;
  end;
end;

procedure TCtnObjectList.Store;
var
  ILIG : integer;
  ObjTmp : TCustomCtnObject;
  OldActive : boolean;
  oldFiltered : Boolean;
  fCacheSize : integer;

begin
{$ifndef UseSoapOnly}
  if not Assigned (FDetail) then exit;
  OldActive := FDetail.Active;
  if Assigned (FDetail.CtnDataset) then
     with FDetail.CtnDataset do
     begin
       if State in [dsEdit, dsInsert] then
          Post;
       oldFiltered := filtered;
       Filtered := False;
     end;
  try
    if ReadWrite and (not ReadOnly) then
       begin

// Suppression des OBJETS supprimés
         if Assigned (FSuppressList) then
            begin
              for ILIG := 0 to FSuppressList.Count-1 do
              begin
                ObjTmp := SuppressedItems [ILIG];
                try
                  FDetail.CopyContentFrom (ObjTmp);
                  FDetail.ReadWriteChild := false;
                  FDetail.ReadOnlyChild := true;
                  FDetail.KeyFieldCount := ObjTmp.KeyFieldCount;
                  ObjTmp.ReadWrite := false;
                  ObjTmp.ReadOnly := True;
                  ObjTmp.Suppress;
                  ObjTmp.ReadWrite := true;
                  ObjTmp.ReadOnly := false;
                  FDetail.Suppress;
                  FDetail.ReadWriteChild := true;
                  FDetail.ReadOnlyChild := false;
                finally
                end;
              end;
              FSuppressList.FreeAll;
            end;

         ExecuteRenumIdOrdreObject;

{$ifdef UseFIBFibPlus}
         if  (FDetail.Model<>nil) and  (FDetail.Model.isDatasetQuery) then
{$endif}
            begin
              FDetail.DisableControls;
              FStoreSetOfRecord := false;
              if Count > 1 then
                 if (FDetail.CountModified) > (Count div 2) then
                    FStoreSetOfRecord := true;
{$ifndef UseBDE}
              if FStoreSetOfRecord then
                 FDetail.StartTransactionObject;
{$endif}
{$ifdef UseFIBFibPlus}
(*
              with FDetail.Model.Dataset as TCtnFIBDataset do
              if not Active then
                 begin
                   BufferChunks := Count+2;
                   Unidirectional := false;
                   CachedUpdates := true;
                 end;
*)
              if not FDetail.model.Active then
                 begin
                   fCacheSize := Count+2;
//                   FDetail.model.Setparams('bufferchunks='+intToStr(count+2)+';unidirectional=false;cachedupdates=false;cachemodelkind=cmkLimitedBufferSize');
                   FDetail.model.Setparams('bufferchunks='+intToStr(fCacheSize)+';unidirectional=false;cachedupdates=true;cachemodelkind=cmkstandard');
                 end;
{$endif}

              FDetail.CreateUpdateSQL ([usInserted,usModified]);
              if FDetail.ValueCtnMasterFieldsNull then
                 FDetail.FillCtnMasterFields (FMaster,nil);

              if FStoreSetOfRecord then
                 begin
                   FDetail.KeyFieldCount := ObjectItems [0].KeyFieldCount;
                   FDetail.FKeyFieldCount := ObjectItems [0].KeyFieldCount-1;
                   SelectRecords (OldActive);

                   // ne doit pas appeler setKeyFieldCount qui fait un QueryUnPrepare
                   FDetail.fKeyFieldCount := ObjectItems [0].KeyFieldCount;
                   FDetail.CreateUpdateSQL ([usInserted,usModified],true);
                 end
               else
                 begin
                   if FDetail.QueryForLocate then
                      FDetail.QueryUnPrepare;
                 end;

              for ILIG := 0 to self.Count -1 do
              begin
                ObjTmp := ObjectItems [ILIG];
                try
                  if Objtmp.Modified then
                     begin
//Verifie que les champs clé sont remplis
                       if ObjTmp.ValueCtnMasterFieldsNull then
                          ObjTmp.FillCtnMasterFields (FMaster,ObjTmp);

                      if not FStoreSetOfRecord then
                         begin
                          {Store de l'objet seul}
                          FDetail.CopyContentFrom (ObjTmp);
                          FDetail.ReadWriteChild := false;
                          FDetail.ReadOnlyChild := true;
                          FDetail.Modified := Objtmp.Modified;
                          FDetail.KeyFieldCount := ObjTmp.KeyFieldCount;
                          FDetail.Store;
                          ObjTmp.IdRecordValue := FDetail.IdRecordValue;
                          FDetail.ReadWriteChild := true;
                          FDetail.ReadOnlyChild := false;
                         end
                       else
                         begin
                           FDetail.CopyContentFrom (ObjTmp);
// ne doit pas appeler setKeyFieldCount qui fait un QueryUnPrepare
                           FDetail.FKeyFieldCount := ObjTmp.KeyFieldCount;

                           if FDetail.InternalDatasetLocate (FDetail.GetKeyFieldDef, FDetail.GetValueKeyFieldDef,[loCaseInsensitive]) then
                              FDetail.Model.Edit
                            else
                              FDetail.Model.Append;
                           FDetail.TransfertoTable;
//                           FDetail.Model.Post;
                         end;
                     end;

                  {Store des enfants}
                  ObjTmp.ReadWrite := false;
                  ObjTmp.ReadOnly := true;
                  ObjTmp.Store;
                  ObjTmp.ReadWrite := true;
                  ObjTmp.ReadOnly := false;
                  ClearBit (ObjTmp.FCtnProperties,FModified);
//                  ObjTmp.FModified := false;
                finally
                end;
              end;
              if FStoreSetOfRecord then
                 FDetail.ApplyUpdatesObject
               else
                 begin
                   if FDetail.QueryForLocate then
                      FDetail.QueryUnPrepare;
                 end;
            end;
       end;

    FDetail.Refresh;

    FDetail.EnableControls;
  Except
  end;
{$ifdef UseFIBFibPlus}
  if FDetail.CommitObject then
{$endif}
     FDetail.Active := OldActive;
  FStoreSetOfRecord := false;
  if Assigned (FDetail.CtnDataset) then
     with FDetail.CtnDataset do
      Filtered := oldFiltered;
{$endif}
end;

procedure TCtnObjectList.ClearContent;
var
  I    : integer;

begin
  for I := 0 to Count -1 do
   ObjectItems [I].ClearAllContent;
end;

function TCtnObjectList.InternalLocate(const KeyFields: string;const KeyValues: Variant): TCustomCtnObject;
var
  fl: TStringList;
  val,fld: Variant;
  i, fld_cnt: Integer;
  Attr : TAttribute;
  l : integer;
  Found : boolean;

begin
  Result := nil;
  fl := TStringList.Create;
  try
    GetDelimitedText (fl, KeyFields);
    fld_cnt := fl.Count;
    if fl.count = 0 then exit;

    for l := 0 to Count-1 do
    begin
      i := 0;
      Found := True;
      while (Found and (i < fld_cnt)) do
      begin
        if fld_cnt > 1 then
           val := KeyValues[i]
         else
           begin
             if VarIsArray(KeyValues) then
                Val := KeyValues[0]
              else
                Val := KeyValues;
           end;
        Found := not (VarIsNull(val));
        if Found then
           begin
             Attr := ObjectItems [l].Attributes.ItemByName (fl[i]);
             if Attr <> nil then
                begin
                  fld := Attr.Asvariant;
                  Found := Found and (val = fld);

(*
                   if Found then
                      begin
                        Result := ObjectItems[l];
                        exit;
                      end;
*)
                end;
           end;
        inc (i);
      end;

      if Found then
         begin
           Result := ObjectItems[l];
           exit;
         end;

    end;
  finally
    fl.Free;
  end;
end;
{Locate('Company;Contact;Phone', VarArrayOf(['Sight Diver','P']}
function TCtnObjectList.Locate(const KeyFields: string; const KeyValues: Variant): TCustomCtnObject;
begin
  try
    result := InternalLocate(KeyFields, KeyValues);
  finally
  end;
end;

procedure TCtnObjectList.MoveTo(Depart, Arrivee: integer);
var
  oldRecno : integer;

begin
  if (Arrivee <= 0) or (Arrivee>=Count) then exit;

  fListe.Exchange(Depart-1,Arrivee-1);
  CreateNewIndexIdOrdre (Arrivee);

  if Assigned (FDetail.CtnDataset) then
     begin
       if not FDetail.CtnDataset.Active then exit;

       oldRecno := FDetail.CtnDataset.recno;
       FDetail.CtnDataset.Close;
       FDetail.CtnDataset.Open;
       if (Arrivee > 0) and (Arrivee <=FDetail.CtnDataset.RecordCount) then
          FDetail.CtnDataset.Recno := Arrivee;
     end;
end;

procedure TCtnObjectList.StoreNodes;
var
  ILIG : integer;
  ObjTmp : TCustomCtnObject;

begin
  try
    if ReadWrite and (not ReadOnly) then
       begin
// Suppression des OBJETS supprimés
         if Assigned (FSuppressList) then
            begin
              for ILIG := 0 to FSuppressList.Count-1 do
              begin
                ObjTmp := SuppressedItems [ILIG];
                ObjTmp.Suppress;
              end;
              FSuppressList.FreeAll;
            end;

         for ILIG := 0 to Count -1 do
         begin
           ObjTmp := ObjectItems [ILIG];
           if ObjTmp.ValueCtnMasterFieldsNull then
              ObjTmp.FillCtnMasterFields (CtnMaster,ObjTmp);
           ObjTmp.Store;
         end;

       end;
  except
  end;
end;

procedure TCtnObjectList.InternalSuppressNodes;
var
  ILIG : integer;
  ObjTmp : TCustomCtnObject;

begin
  try
    if ReadWrite and (not ReadOnly) then
       begin
         for ILIG := 0 to Count -1 do
         begin
           ObjTmp := ObjectItems [ILIG];
           ObjTmp.Suppress;
         end;
       end;
  except
  end;
end;

procedure TCtnObjectList.InternalSuppressAll;
var
  ILIG    : integer;
  oldActive : boolean;

begin
  if not Assigned (FDetail) then exit;
  if FDetail.ReadOnly then Exit;
  
  for ILIG := 0 to Count-1 do
  begin
    with ObjectItems [ILIG] do
    begin
      if Assigned (FObjectList) then
         FObjectList.InternalSuppressAll;

      if Assigned (FObjectNodes) then
         FObjectNodes.InternalSuppressNodes;
    end;
  end;
  FListe.MoveAllTo (FSuppressList,nil);

  try
    FDetail.Refresh;
  except
  end;
{$ifndef UseSoapOnly}
{$ifndef UseBDE}
    FDetail.StartTransactionObject;
{$endif}
{$ifdef UseFIBFibPlus}
(*
    with FDetail.Model.Dataset as TCtnFIBDataset do
    if not Active then
       begin
         Unidirectional := false;
         CachedUpdates := true;
       end;
*)
    if not FDetail.Model.active then
       FDetail.Model.setParams('unidirectional=false;cachedupdates=true');
{$endif}

  FDetail.CreateUpdateSQL ([usDeleted]);
  FDetail.FillCtnMasterFields (FMaster,FDetail);
  SelectRecords (OldActive);

  with FDetail do
  begin
    with Model do
    begin
     if RecordCount <> 0 then
        begin
          while not EOF do
           Delete;
        end;
     ApplyUpdatesObject;
    end;
    FDetail.Active := OldActive;
  end;

  FSuppressList.FreeAll;
{$ifdef UseFIBFibPlus}
  FDetail.CommitObject;
{$endif}
{$endif}
end;

procedure TCtnObjectList.Suppress (value : TCustomCtnObject) ;
begin
  if Value = nil then exit;
  if value.ReadOnly then Exit;
  FListe.MoveTo (value,FSuppressList);
  if Assigned (CtnMaster) then
     CtnMaster.CtnLinkChange;
  try
    FDetail.Refresh;
  except
  end;
end;

procedure TCtnObjectList.SuppressAll;
var
  ILIG    : integer;

begin
  for ILIG := 0 to Count-1 do
  begin
    with ObjectItems [ILIG] do
    begin
      if Assigned (FObjectList) then
         with FObjectList do
           SuppressAll;

      if Assigned (FObjectNodes) then
         with FObjectNodes do
           SuppressAll;
    end;
  end;
  FListe.MoveAllTo (FSuppressList,nil);

  try
    FDetail.Refresh;
  except
  end;
end;

{****************************************************
            TCustomCtnObject methods
****************************************************}

constructor TCustomCtnObject.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FKeyFieldCount := 0;;
  FAttributes := TAttributesList.Create (self);
  FCtnMaster := nil;
  FObjectNodes := nil;
  FObjectList := nil;
  SetBit (FCtnProperties,FReadWrite);
  SetBit (FCtnProperties,FReadWriteChild);
//  SetBit (FCtnProperties,FReadOnly);
//  SetBit (FCtnProperties,FReadOnlyChild);
  SetBit (FCtnProperties,FLoadResult);
  ClearBit (FCtnProperties,FActive);
  ClearBit (FCtnProperties,FModified);
  ClearBit (FCtnProperties,FObjectPooled);
//  SetBit (FCtnProperties,FLinkFieldByName);

  {Personalisation des TFields}
  SetupFieldsProperties;
  CreateFieldsFromProperty;

// Chargement des attributs sup
//  LoadExtendedAttributes;

  if csDesigning in ComponentState then
     PrepareDictionary := true;
  OnDatasetError := DoDatasetError;
  InitDefaultValues;
end;

procedure TCustomCtnObject.CreateAutoincValue;
begin
  if ModelActive then
     Attributes.CreateAutoincValue;
end;

procedure TCustomCtnObject.CreateIdordreValue;
begin
  if ModelActive then
     if CtnParentList <> nil then
        CtnParentList.CreateNewIdObject(Self);
end;

destructor TCustomCtnObject.Destroy;
begin
  FObjectNodes.Free;
  FObjectNodes := nil;
  FObjectList := nil;
  FCtnParentList := nil;

  FAttributes.Free;
  FAttributes := nil;
  if Assigned (FCtnDatasetAttributes) then
     FCtnDatasetAttributes.Free;
  FCtnDatasetAttributes := nil;
  inherited Destroy;
end;

function TCustomCtnObject.AddExtendedAttribute (const AFieldName,ADisplayLabel : string; AFieldSize : integer;AFieldType : dBiBPFieldType;
                                   AFieldReadOnly,AFieldVisible,AFieldRequired : boolean; AFieldDictionary : dicIDType) : TAttribute;
var
  f : TCtnFieldDesc;

begin
  f := TCtnFieldDesc.Create;
//  f.FieldName := '_'+AFieldName;
  f.FieldName := AFieldName;
  f.FieldSize := AFieldSize;
  f.FieldDisplayLabel := ADisplayLabel;
  f.FieldType := AFieldtype;
  f.FieldRequired := AFieldRequired;
  f.fieldDictionary := AFieldDictionary;
  f.fieldReadOnly := AFieldReadOnly;
  f.FieldVisible := AFieldVisible;
  Result := AddExtendedAttribute(f);
end;

function TCustomCtnObject.AddExtendedAttribute (NewAttribute : TCtnFieldDesc) : TAttribute;
var
  Attr : TAttribute;

begin
  Result := nil;
  if NewAttribute = nil then exit;
//  if copy (newAttribute.FieldName,1,1) <> '_' then
//     newAttribute.FieldName := '_'+NewAttribute.Fieldname;
  Attr := Attributes.ItemByName (NewAttribute.ffieldName);
    if Attr = nil then
       begin
         Attr := Attributes.CreateAttribute (NewAttribute.fFieldType);
         if not (Attr is TAttributeEx) then exit;
         with (Attr as TAttributeEx) do
         begin
           fFieldIdObj := NewAttribute.fidObj;
         end;
         Attributes.AddObject (NewAttribute.fFieldName,Attr);
       end;
  NewAttribute.CopyContentTo (Attr);
  Result := Attr;
  RefreshCtnDatasetAttributes;
end;

procedure TCustomCtnObject.DeleteExtendedAttribute(const AFieldName : string);
var
  Attr: TAttribute;

begin
  Attr := self.AttributeByName(AFieldName);
  if Attr <> nil then
     Attributes.DeleteObject(Attr);
end;

procedure TCustomCtnObject.LoadExtendedAttributes;
begin
  CtnClassFieldDescList.LoadAttributes (self);
end;

procedure TCustomCtnObject.StoreExtendedAttribute (AName : string);
begin
  CtnClassFieldDescList.StoreAttribute (self,AName);
end;

procedure TCustomCtnObject.StoreObjDesc;
begin
  CtnClassFieldDescList.StoreAttributes (self);
end;

procedure TCustomCtnObject.SuppressExtendedAttribute (AName : string);
begin
  CtnClassFieldDescList.SuppressAttribute (self,AName);
end;

procedure TCustomCtnObject.LoadExtendedAttributesValue;
var
  M : TMasterDBCtnFieldValues;
  i : integer;
  Attr : TAttribute;

begin
  if CtnClassId = '' then exit;
  if useSoapAccess then exit;
  m := TMasterDBCtnFieldValues.Create (self);
  try
    m.AliasDatabase := self.AliasDatabase;
    m.CtnSession := self.CtnSession;
    m.CreateDataset := true;
    m.CreateCtnLink := true;
    m.ClassId := ctnClassId;
    m.CtnObjectId := self.IdRecordValue;
    m.Load;
    for i := 0 to self.AttributesCount -1 do
    begin
      Attr := self.Attributes[i];
      if Attr is TAttributeEx then
         m.TransferFieldValue (Attr as TAttributeEx);
    end;
  finally
    m.Free;
  end;
end;

procedure TCustomCtnObject.StoreExtendedAttributesValue;
var
  M : TMasterDBCtnFieldValues;
  i : integer;
  Attr : TAttribute;

begin
  if CtnClassId = '' then exit;
  if useSoapAccess then exit;
  m := TMasterDBCtnFieldValues.Create (self);
  try
    m.AliasDatabase := self.AliasDatabase;
    m.CtnSession := self.CtnSession;
    m.CreateDataset := true;
    m.CreateCtnLink := true;
    m.ClassId := ctnClassId;
    m.CtnObjectId := self.IdRecordValue;
    for i := 0 to self.AttributesCount -1 do
    begin
      Attr := self.Attributes[i];
      if Attr is TAttributeEx then
         m.CreateFieldValue (Attr as TAttributeEx);
    end;
    m.Store;
  finally
    m.Free;
  end;
end;

procedure TCustomCtnObject.SuppressExtendedAttributesValue;
begin
  if CtnClassId = '' then exit;
  if useSoapAccess then exit;
end;

procedure TCustomCtnObject.DoDatasetError (DataSet: TDataSet; E: EDatabaseError; var Action: TDataAction);
begin
  Action := daAbort;
end;

constructor TCustomCtnObject.CreateWithDataset (AOwner : TComponent; ACtnSession : TCtnSession; const AAliasDatabase : string);
begin
  if aOwner = nil then
     Create (aCtnSession)
   else
     Create (AOwner);

  CtnSession := ACtnSession;
  AliasDatabase := AAliasDatabase;
  SetCreateModel (true);
end;

constructor TCustomCtnObject.CreateWithDataset (AOwner : TComponent; ACtnSession : TCtnSession);
begin
  if aOwner = nil then
     Create (aCtnSession)
   else
     Create (AOwner);

  CtnSession := ACtnSession;
  SetCreateModel (true);
end;

constructor TCustomCtnObject.CreateWithDataset(ACtnSession: TCtnSession);
begin
  CreateWithDataset (aCtnSession,ACtnSession);
end;


constructor TCustomCtnObject.CreateWithDataset (AOwner : TComponent);
begin
  Create (AOwner);
  if AOwner is TCustomCtnObject then
     CtnSession := TCustomCtnObject(AOwner).CtnSession;
  SetCreateModel (true);
end;

function TCustomCtnObject.GetChildCtnClass : TCtnClass;
begin
  Result := TCtnClass (GetClass (ClassName));
end;

function TCustomCtnObject.CreateCalcField(ADataset : TDataset; const FieldName : string; FieldClass : TFieldClass; Size : Word ) : TField;
begin
  result := nil;
  if Model <> nil then
     Result := model.CreateCalcField (aDataset,fieldName,fieldClass,size);
(*
  Result := nil;
  if Adataset = nil then exit;
  Result := ADataset.FindField (FieldName);
  if Result = nil then
  begin
    if FieldClass = nil then
       exit;
    { Create Desired Field Object using a Class Reference Variable }
    Result := FieldClass.Create (ADataset);
    try
      Result.FieldName := FieldName;

      { Size is only necessary if new field is one of the following types }
      if ( Result is TStringField ) or
         ( Result is TBCDField ) or
         ( Result is TBlobField ) or
         ( Result is TBytesField ) or
         ( Result is TVarBytesField ) then
      begin
        Result.Size := Size;
      end;
      Result.Calculated := True;
      Result.Dataset := ADataset;
      Result.Name := ADataset.Name + FieldName;
    except
      Result.Free;                { If error occurs, be sure to release memory }
      raise;
    end;
  end;
*)
end;

procedure TCustomCtnObject.CreateFieldsFromProperty;
var
  PropList : TStringList;
  Info :PPropInfo;
  i : integer;

begin
  PropList := nil;
  try
    CtnEnumProperties(self, PropList);
  except
  end;
  if not Assigned (PropList) then exit;
  try
    for i := 0 to PropList.Count -1 do
    begin
      Info := PPropInfo(PropList.Objects [i]);
      if Assigned (Info) then
         begin
           FAttributes.CreateFieldFromProperty (PropList [i],Info)
         end;
    end;
    fAttributes.OrderPositionList;
  finally
    PropList.Free;
  end;
end;

procedure TCustomCtnObject.SetupFields;
var
  ActiveState : Boolean;

begin
  if Model = nil then Exit;
  if not Model.DatabaseConnected then exit;

  { No need to setup if Dataset is nil }
  if FAttributes.FSetupDbFields then exit;

  ActiveState := Model.Active; { Save current state }
  if ActiveState then
    Model.Active := False;

  Model.Dataset.FieldDefs.Update;
  FAttributes.CreateDbFields (Owner,Model.Dataset);

  { If the developer has not yet invoked the Field Editor, then the Dataset    }
  { Designer does not exist. If the designer doesn't exist, it is not          }
  { necessary to call DataEvent.  Besides if you do, it will cause a GPF       }

  if Model.Dataset.Designer <> nil then
    Model.Dataset.Designer.DataEvent( deFieldListChange, 0 );

  Model.Active := ActiveState;
end;

function TCustomCtnObject.FieldDescByName (const AName: string) : TCtnFieldDesc;
var
  l : TCtnFieldDescList;

begin
  Result := nil;
  if Assigned (CtnClassFieldDescList) then
     try
       l := CtnClassFieldDesclist.GetClassFieldDescList (self);
       if l <> nil then
          Result := l.ObjectOfName (Aname);
     except
     end;
end;

class function TCustomCtnObject.FieldInfoByName (const AName: string) : TFieldInfo;
begin
  Result := nil;
  if Assigned (CtnClassInfoList) then
     try
       with CtnClassInfoList do
        Result := ClassFieldInfoList [self.ClassName].ObjectOfName (Aname);
     except
     end;
end;

{Change la propriété position de l'attribut Fieldname}
procedure TCustomCtnObject.SetFieldPosition (const AFieldName : string; value : byte);
var
  f : TFieldInfo;

begin
  f := FieldInfoByName (AFieldName);
  if f<>nil then
     begin
       if f.Position <> value then
          begin
            f.Position := value;
            self.Attributes.OrderPositionList;
          end;
     end;
  if Assigned (CtnDataset) then
     try
       Refresh;
     except
     end;
end;

procedure TCustomCtnObject.SetFieldDisplayOrder (const AFieldName : string; value : byte);
var
  f : TFieldInfo;

begin
  f := FieldInfoByName (AFieldName);
  if f<>nil then
     begin
       if f.DisplayOrder <> value then
          begin
            f.DisplayOrder := value;
//            self.Attributes.OrderPositionList;
          end;
     end;
  if Assigned (CtnDataset) then
     try
       Refresh;
     except
     end;
end;

procedure TCustomCtnObject.SetFieldVisible (const AFieldName : string; value : boolean);
begin
  if Assigned (CtnDataset) then
     try
       CtnDataset.FieldByName (AFieldName).Visible := value;
       Refresh;
     except
     end;
end;

procedure TCustomCtnObject.SetFieldReadOnly (const AFieldName : string; value : boolean);
begin
  if Assigned (CtnDataset) then
     try
       CtnDataset.FieldByName (AFieldName).ReadOnly := value;
       Refresh;
     except
     end;
end;

procedure TCustomCtnObject.CreateNodes(ANodesClassName: string; Withdataset : boolean = false);
var
  i : integer;
  l : TStringList;
  s : string;
  obj : TCustomCtnObject;

begin
  if aNodesClassname = '' then exit;

  l := TStringList.Create;
  try
    GetDelimitedText(L,ANodesClassName);
    for i := 0 to l.count-1 do
    begin
      s := l[i];
      if self.GetNodeByClassName(s) = nil then
         obj :=AddNode(s,withDataset);
    end;
    RefreshCtnDatasetAttributes (true);
  finally
    l.free;
  end;
end;

class function TCustomCtnObject.CreateClasse (aOwner : TComponent; aClassname : string; aCreateDataset : boolean; ACtnSession : TCtnSession) : TCustomCtnObject;
var
  Reference : TPersistentClass;

begin
  Result := nil;
  Reference := GetClass (AClassname);

  if Assigned (Reference) then
     Result := GetInstanceCtnObject (aOwner,TCtnClass(Reference),aCreateDataset,aCtnSession);
end;

class function TCustomCtnObject.CreateClasse (aOwner : TComponent; aClassname : string; aCreateDataset : boolean) : TCustomCtnObject;
begin
  Result := TCustomCtnObject.CreateClasse (aOwner,aClassname, aCreateDataset);
end;

function TCustomCtnObject.AddNode (ANodeClassName : string; Withdataset : boolean = false) : TCustomCtnObject;
var
  Reference : TPersistentClass;

begin
  Result := nil;
  Reference := GetClass (ANodeClassname);

  if Assigned (Reference) then
//     Result := TCtnClass(Reference).Create (Owner);
     Result := GetInstanceCtnObject (Owner,TCtnClass(Reference),withDataset,self.CtnSession);
  if Result = nil then exit;

  InsertNode (Result);
end;

function TCustomCtnObject.CloneAndInsertNode (SourceNode : TCustomCtnObject) : TCustomCtnObject;
var
  Reference : TPersistentClass;

begin
  Result := nil;
  if not Assigned (SourceNode) then exit;
  Reference := GetClass (SourceNode.Classname);

  if Assigned (Reference) then
     Result := GetInstanceCtnObject (Owner,TCtnClass(Reference));
  if Result = nil then exit;
  Result.MergeToMaster := sourceNode.MergeToMaster;
  Result.CtnMasterFields := SourceNode.CtnMasterFields;
  Result.LinkFieldbyName := SourceNode.LinkFieldbyName;

  InsertNode (Result);
end;

class function TCustomCtnObject.IdDictioFromAttributeName(const AName: string): integer;
var
  f : TFieldInfo;

begin
  Result := 0;
  SetupFieldsProperties;
  f := FieldInfoByName (AName);
  if f <> nil then
     Result := f.IDDictionary;
end;

procedure TCustomCtnObject.InitDefaultValues;
begin

end;

function TCustomCtnObject.InsertNode (node : TCustomCtnObject) : TCustomCtnObject;
begin
  Result := node;
  try
    if not Assigned (FObjectNodes) then
       begin
         FObjectNodes := TCtnObjectList.Create (self);
         FObjectNodes.ReadWrite := true;
         FObjectNodes.ReadOnly := false;
       end;
    if FObjectNodes.IndexOfObject (node) = -1 then
       begin
//         if node.CtnMasterSource <> nil then
//            Node.CtnMasterSource.RemoveNode (node);

         FObjectNodes.Add (node);
         Node.CtnMasterSource := self;
       end;
   except
   end;
end;

procedure TCustomCtnObject.RemoveNode (node : TCustomCtnObject);
begin
  try
    if FObjectNodes <> nil then
       FObjectNodes.RemoveItem (node);
  except
  end;
end;

function TCustomCtnObject.GetNodeByClassName (const AClassName : string) : TCustomctnObject;
var
  i : integer;

begin
  Result := nil;
  if Assigned (FObjectNodes) then
     with FObjectNodes do
     for i := 0 to FObjectNodes.Count-1 do
     begin
       Result := FObjectNodes.ObjectItems [i];
       if AnsiSameText (Result.ClassName,AClassName) then
          Break
        else
          Result := nil;
     end;
end;
{Renvoie l'objet enfant en cours (détail) pris dans la liste ctnlist de l'objet self}
function TCustomCtnObject.CurrentObjectItems : TCustomCtnObject;
begin
  Result := nil;
  if ctnDetail <> nil then
  if ctnDetail.CtnDataSet <> nil then
     begin
       Result := GetObjectItems(ctnDetail.CtnDataSet.RecNo-1);
     end;
end;

function TCustomCtnObject.CurrentObjectDetail : TCustomCtnObject;
begin
  Result := nil;
  if CtnDataSet <> nil then
     begin
       Result := GetObjectDetails(CtnDataSet.RecNo-1);
     end;
end;

function TCustomCtnObject.FirstObjectItems : TCustomCtnObject;
begin
  Result := GetObjectItems (0);
end;

function TCustomCtnObject.LastObjectItems : TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnList) then
     Result := GetObjectItems (CtnList.Count-1);
end;

function TCustomCtnObject.GetObjectItems (index : integer) : TCustomCtnObject;
begin
  Result := nil;
  try
    if Assigned (CtnList) then
       Result := TCustomCtnObject (CtnList.ObjectItems [index]);
  except
    Result := nil;
  end;
end;

function TCustomCtnObject.GetObjectDetails (index : integer) : TCustomCtnObject;
begin
  Result := nil;
  try
    if Assigned (CtnParentList) then
       Result := TCustomCtnObject (CtnParentList.ObjectItems [index]);
  except
    Result := nil;
  end;
end;

procedure TCustomCtnObject.SetCtnDetail (value : TCustomCtnObject);
begin
  if Assigned (CtnList) then
     CtnList.CtnDetail := Value;
end;

function TCustomCtnObject.GetCtnDetail : TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnList) then
     Result := CtnList.CtnDetail;
end;

function TCustomCtnObject.GetSuppressedItemsCount : integer;
begin
  Result := 0;
  if Assigned (CtnList) then
     Result := CtnList.SuppressedItemsCount;
end;

procedure TCustomCtnObject.ClearSuppressedItems;
begin
  if not Assigned (CtnList) then exit;
  try
    if Assigned (CtnList.FSuppressList) then
       CtnList.FSuppressList.Clear;
  except
  end;
end;

function TCustomCtnObject.GetSuppressedNodesCount : integer;
begin
  Result := 0;
  if Assigned (CtnObjectNodes) then
     Result := CtnObjectNodes.SuppressedItemsCount;
end;

procedure TCustomCtnObject.SetCtnMaster (value : TCustomCtnObject);
var
  OldMaster : TCustomCtnObject;

begin
  if Value = self then exit;
  if value <> FCtnMaster then
     begin
       OldMaster := FCtnMaster;
       if Assigned (FCtnMaster) then
          FCtnMaster.RemoveNode (self);
       if Assigned (value) then
          Value.InsertNode (self);
       FCtnMaster := Value;
       if Assigned (OldMaster) then
          OldMaster.CtnLinkChange;
       if Assigned (FCtnMaster) then
          FCtnMaster.CtnLinkChange;
     end;
end;

function TCustomCtnObject.GetCreateModel : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FCreateModel);
end;

function TCustomCtnObject.DatabaseConnected : boolean;
begin
  Result := true;
{$ifndef UseSoapOnly}
     Result := Model.DatabaseConnected;
{$endif}
end;

procedure TCustomCtnObject.InternalCreateModel;
begin
{$ifndef UseSoapOnly}
  if (TableName <> '') and (AliasDatabase <> '') then
     begin
       if Model = nil then
          Model := TCTnModelFibPlus.Create(Self);
       Model.CreateDataset(AliasDatabase,CtnSession);
     end;
{$endif}
end;

procedure TCustomCtnObject.SetCreateModel (value : boolean);
begin
  if not (csDesigning in ComponentState) then
     begin
       if not Value then
          begin
            if Model = nil then exit;
            if Model.Owner = self then
               begin
                 FModel.Free;
                 FModel := nil;
               end;
            SetBitValue (FCtnProperties,FCreateModel,Value);
            exit;
          end;

       // Chargement des attributs sup
       //  LoadExtendedAttributes;

       if not UseSoapAccess then
          begin
            if not Assigned (FModel) then
               begin
                 InternalCreateModel;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
                 if Assigned (FModel) then
                    if Model.isStoredProc then
                       CreateSQLDefaultParams;
{$endif}
{$endif}
               end;
          end;
     end;
  SetBitValue (FCtnProperties,FCreateModel,Value);
end;

function TCustomCtnObject.GetChild : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FChild);
end;

procedure TCustomCtnObject.SetChild (value: boolean);
begin
  SetBitValue (FCtnProperties,FChild,value)
end;
procedure TCustomCtnObject.SetLoadResult (value : boolean);
begin
  SetBitValue (FCtnProperties,FLoadResult,value)
end;

function TCustomCtnObject.GetLoadResult : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FLoadResult);
end;

function TCustomCtnObject.GetReadWrite : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FReadWrite);
end;

procedure TCustomCtnObject.SetReadWrite (value: boolean);
begin
  SetBitValue (FCtnProperties,FReadWrite,Value);
end;

function TCustomCtnObject.GetReadOnly : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FReadOnly);
end;

procedure TCustomCtnObject.SetReadOnly (value: boolean);
begin
  SetBitValue (FCtnProperties,FReadOnly,Value);
end;

function TCustomCtnObject.GetReadWriteChild : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FReadWriteChild);
end;

procedure TCustomCtnObject.SetReadWriteChild (value: boolean);
begin
  SetBitValue (FCtnProperties,FReadWriteChild,Value);
end;

function TCustomCtnObject.GetReadOnlyChild : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FReadOnlyChild);
end;

procedure TCustomCtnObject.SetReadOnlyChild (value: boolean);
begin
  SetBitValue (FCtnProperties,FReadOnlyChild,Value);
end;

function TCustomCtnObject.GetLinkFieldByName : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FLinkFieldbyName);
end;

procedure TCustomCtnObject.SetLinkFieldByName (value: boolean);
begin
  SetBitValue (FCtnProperties,FLinkFieldByName,Value);
end;

function TCustomCtnObject.GetUseSoapAccess : boolean;
begin
  if csDesigning in ComponentState then
     Result := wBitIsSet (FCtnProperties,FUseSoapAccess)
   else
     begin
{$ifndef Android}
        if CtnSession = nil then
           begin
             if self.AliasDatabase <> '' then
                SetBitValue (FCtnProperties,FUseSoapAccess,{$ifdef Android}android.{$endif}CtnSysTools.GetServerTypeFromAlias (AliasDatabase,RegistryKey,'') = stSoap);
           end
         else
           begin
             if self.AliasDatabase <> '' then
                SetBitValue (FCtnProperties,FUseSoapAccess,{$ifdef Android}android.{$endif}Ctnsystools.GetServerTypeFromAlias (aliasDatabase,CtnSession.Key,'') = stSoap);
           end;
{$endif}
        Result := wBitIsSet (FCtnProperties,FUseSoapAccess);
     end;
end;

procedure TCustomCtnObject.SetUseSoapAccess (value: boolean);
var
  OldCreateDataset : boolean;

begin
  OldCreateDataset := CreateDataset;
  if Value <> wBitIsSet (FCtnProperties,FUseSoapAccess) then
     begin
       if OldCreateDataset then
          CreateDataset := false;
     end;
  SetBitValue (FCtnProperties,FUseSoapAccess,Value);
  CreateDataset := OldCreateDataset;
end;

function TCustomCtnObject.GetObjectName : String;
begin
  Result := name;
end;

function TCustomCtnObject.GetObjectpooled : boolean;
begin
  Result := wBitIsSet (FCtnProperties,FObjectPooled);
end;

procedure TCustomCtnObject.SetObjectPooled (value: boolean);
begin
  SetBitValue (FCtnProperties,FObjectPooled,Value);
end;

function TCustomCtnObject.GetMergetoMaster : boolean;
begin
  Result := wBitIsSet (FCtnProperties,FMergeToMaster);
end;

procedure TCustomCtnObject.SetMergetoMaster (value : boolean);
begin
  if wBitIsSet (FCtnProperties,FMergeToMaster) = value then exit;
  SetBitValue (FCtnProperties,FMergeToMaster,value);
  if (Assigned (FCtnMasterSource)) and not GetChild then
      FCtnMasterSource.RefreshCtnDatasetAttributes (true);
end;

procedure TCustomCtnObject.CtnLinkChange;
begin
  if Assigned (FOnCtnLinkChange) then
     FOnCtnLinkChange (self);
end;

function TCustomCtnObject.GetKeyFieldCount2 : integer;
var
  c : TRttiContext;
  t : TRttiType;
  a : TCustomAttribute;

begin
  Result := -1;
  c := TRttiContext.Create;
  try
    t := c.GetType(Self.ClassType);
    for a in  t.GetAttributes do
    begin
      if a is PrimaryKeyfieldcount then
         Result := ((a as PrimaryKeyfieldcount).KeyFieldcount);
    end;
  finally
    c.Free
  end;
  if Result = -1 then
     Result := FKeyFieldCount;
end;

function TCustomCtnObject.GetKeyFieldCount : integer;
begin
  Result := FKeyFieldCount;
end;

procedure TCustomCtnObject.SetKeyFieldCount (value: integer);
var
  i : integer;
  o : TCustomCtnObject;

begin
  if Value = FKeyFieldCount then exit;
  FKeyFieldcount := value;
  QueryunPrepare;

//propage le changement aux enfants
//  if not self.LinkFieldbyName then
//     CtnMasterFields := self.CreateCtnMasterFields;

  if self.CtnList <> nil then
     if self.CtnList.CtnDetail <> nil then
        begin
          self.CtnList.CtnDetail.QueryUnprepare;
          if not self.CtnList.CtnDetail.LinkFieldbyName then
             self.CtnList.CtnDetail.CtnMasterFields := self.CreateCtnMasterFields;
        end;

  if self.CtnObjectNodes <> nil then
     begin
       for i := 0 to CtnObjectNodes.Count - 1 do
       begin
         o := CtnObjectNodes[i];
         o.QueryUnPrepare;
         if not o.LinkFieldbyName then
            o.CtnMasterFields := self.CreateCtnMasterFields;
       end;
     end;

end;

function TCustomCtnObject.GetValueKeyFieldDefFromDataset (Source : TIBCtnDataset): variant;
var
 i : integer;

begin
  Result := '';
  try
    if FKeyFieldCount > 0 then
       begin
         if FKeyFieldCount <> 1 then
            Result := VarArrayCreate([0,FKeyFieldCount-1], varVariant);
         for i := 0 to FKeyFieldCount-1 do
         if FKeyFieldCount <> 1 then
            Result [i]:= Source.FieldByName (Attributes.Fields[i].Name).AsVariant
          else
           Result := Source.FieldByName (Attributes.Fields[i].Name).AsVariant;
       end;
  except
    Result := '';
  end;
end;

function TCustomCtnObject.GetValueKeyFieldDef : variant;
var
 i : integer;
 j :integer;
 attr : TAttribute;

begin
  Result := '';
  try
    if FKeyFieldCount > 0 then
       begin
         if FKeyFieldCount <> 1 then
            Result := VarArrayCreate([0,FKeyFieldCount-1], varVariant);
         j := 0;
         for i := 0 to FKeyFieldCount-1 do
         begin
           attr := Attributes[i];
           if attr = nil then exit;
           if attr.FieldInfo.DatabaseAccess then
              begin
                 if FKeyFieldCount <> 1 then
                    Result [j]:= Attributes.Fields[i].AsVariant
                  else
                   Result := Attributes.Fields[i].AsVariant;
                inc (j);
              end;
         end;
       end;
  except
    Result := '';
  end;
end;

function TCustomCtnObject.GetKeyFieldDef : String;
var
 i : integer;
 j :integer;
 attr : TAttribute;

begin
  Result := '';
  if FKeyFieldCount > 0 then
     for i := 0 to FKeyFieldCount-1 do
     begin
       attr := Attributes[i];
       if attr = nil then exit;

       if attr.FieldInfo.DatabaseAccess then
          Result := Result + Attributes.Fields[i].Name+';';
     end;
end;

procedure TCustomCtnObject.SetValueKeyFieldDef (Source : TIBCtnDataset);
var
 i,fld_cnt : integer;
 Attr : TAttribute;
 fl : TStringList;

begin
  try
    if not Source.Active then exit;
    if Source.recordCount = 0 then
       begin
         ClearAllContent;
         Modified := true;
         exit;
       end;

    if LinkFieldbyName and (CtnMasterFields <> '') then
       begin
         fl := TStringList.Create;
         try
           GetDelimitedText (fl, CtnMasterFields);
           fld_cnt := fl.Count;
           if fl.count = 0 then exit;

           // met les attributs dans l'ordre des clés
           i := 0;
           while (i < fld_cnt) do
           begin
             Attr := Attributes.ItemByName (fl[i]);
             if Attr <> nil then
                begin
                  Attr.GetValueFromField (Attributes,Source.FieldByName (Attr.Name));
                end;
             inc (i);
           end;
         finally
           fl.Free;
         end;
       end
     else
       if FKeyFieldCount > 0 then
          for i := 0 to FKeyFieldCount-1 do
          begin
            Attr := Attributes [i];
            if attr = nil then exit;
            Attr.GetValueFromField (Attributes,Source.FieldByName (Attr.Name));
          end;

  except
  end;
end;

procedure TCustomCtnObject.getKeyFieldList (aList : TStringList);
var
 i,fld_cnt : integer;
 Attr : TAttribute;

begin
  try
    if LinkFieldbyName and (CtnMasterFields <> '') then
       begin
         GetDelimitedText (aList, CtnMasterFields);
       end
     else
       if FKeyFieldCount > 0 then
          for i := 0 to FKeyFieldCount-1 do
          begin
            Attr := Attributes [i];
            if attr <> nil then
               aList.Add(attr.name);
          end;
  except
  end;
end;

procedure TCustomCtnObject.SortDetailBy (orderBy: String);
begin
  if Assigned (CtnList) then
    CtnList.SortBy(orderBy);
end;

procedure TCustomCtnObject.DoPrepareDictionary;
begin
  if Assigned (CtnClassInfoList) then
     try
       with  CtnClassInfoList do
        if not GetDictionaryPrepared (self.ClassName) then
           begin
             Attributes.DoPrepareDictionary;
             SetDictionaryPrepared (self.ClassName,true);
           end;
     except
     end;
end;


function TCustomCtnObject.GetCtnDetailParentList : TCustomCtnObject;
begin
  Result := nil;
  if Assigned (FCtnParentList) then
     Result := FCtnParentList.CtnDetail;
end;

procedure TCustomCtnObject.SetCtnParentList (value : TCtnObjectList);
begin
  if FCtnParentList = Value then exit;
  FCtnParentList := value;
  if Assigned (value) then
     Value.CtnDetail := self;
end;

procedure TCustomCtnObject.SetObjectList (value : TCtnObjectList);
begin
  if FObjectList <> value then
     begin
       if Assigned (FObjectList) then
          FObjectList.CtnMaster := nil;
       if Assigned (value) then
          begin
            FObjectList := value;
            if Assigned (FObjectList) then
               FObjectList.CtnMaster := self;
          end;
     end;
end;

function TCustomCtnObject.GetObjectListCount : integer;
begin
  if Assigned (FObjectList) then
     Result := FObjectList.FListe.Count
   else
     Result := 0;
end;

function TCustomCtnObject.GetParentListCount : integer;
begin
  if Assigned (CtnParentList) then
     Result := CtnParentList.Count
   else
     Result := 0;
end;

procedure TCustomCtnObject.SetModified (Value : boolean);
begin
  if wBitIsSet (FCtnProperties, FModified) = Value then exit;
  SetBitValue (FCtnProperties, FModified,value);

(* Modifié le 19/12/2003 !!!
  if Value then
     Refresh;
*)
  DoOnModify;
end;

procedure TCustomCtnObject.SetAllModified (Value : boolean);
begin
  self.SetModified (value);
  if self.CtnList <> nil then
     self.CtnList.SetAllModified (value);
  if self.CtnObjectNodes <> nil then
     self.CtnObjectNodes.SetAllModified (value);
end;

function TCustomCtnObject.GetModified : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties, FModified);
  if Assigned (FCtnDataSet) then
     Result := Result or FCtnDataset.Modified;

  if wBitIsSet (FCtnProperties, FMergeToMaster) then
     begin
       if Assigned (FCtnMasterSource) then
          Result := Result or FCtnMasterSource.Modified;
     end;
end;

function TCustomCtnObject.GetOneModified : boolean;
begin
  Result := ModifiedStatus <> 0;
end;

function TCustomCtnObject.GetModifiedStatus : byte;
var
  M : boolean;

begin
  Result := 0;
  M := GetModified;
  if M then Result := 1;
  if Result > 0 then exit;
  if Assigned (CtnList) then
     M := CtnList.GetOneModified;
  if M then Result := 2;
  if Result > 0 then exit;
  if Assigned (CtnObjectNodes) then
     M := CtnObjectNodes.GetOneModified;
  if M then Result := 3;
end;

function TCustomCtnObject.GetCountModified : integer;
begin
     Result := 0;
  if Modified then
     Result := 1;
  if Assigned (CtnParentList) then
     Result := CtnParentList.GetCountModified;
end;

procedure TCustomCtnObject.SetNameIDRecord (const value : string);
begin
  Attributes.NameIdrecord := value;
end;

function TCustomCtnObject.GetNameIDRecord : string;
begin
  try
    Result := Attributes.NameIdRecord;
  except
    Result := '';
  end;
end;

function TCustomCtnObject.GetIndexObjectItemFromIdRecord (value : longint) : integer;
var
  i : integer;
  s : string;

begin
  Result := -1;
  if ctnDetail = nil then exit;

  S := ctndetail.NameidRecord;
  if S = '' then exit;

  for i := 0 to CountElement-1 do
  begin
	  if ObjectItems[i].Attributes.IdRecordValue = value then
       begin
         Result := i;
         Break;
       end;
  end;
end;

function TCustomCtnObject.GetIndexObjectDetailFromIdRecord (value : longint) : integer;
var
  i : integer;
  s : string;

begin
  Result := -1;
  S := NameidRecord;
  if S = '' then exit;

  for i := 0 to self.CountDetail-1 do
  begin
    if ObjectDetails [i].Attributes.IdRecordValue = value then
       begin
         Result := i;
         Break;
       end;
  end;
end;

function TCustomCtnObject.GetObjectDetailFromIdRecord (value : longint) : TCustomCtnObject;
begin
  Result := ObjectDetails[GetIndexObjectItemFromIdRecord (value)];
end;

function TCustomCtnObject.GetObjectItemFromIdRecord (value : longint) : TCustomCtnObject;
begin
  Result := ObjectItems[GetIndexObjectItemFromIdRecord (value)];
end;

procedure TCustomCtnObject.SetSQLOrderByStatement (const value : string);
begin
  Attributes.SQLOrderByStatement := value;
end;

function TCustomCtnObject.GetSQLOrderByStatement : string;
begin
  try
    Result := Attributes.SQLOrderByStatement;
  except
    Result := '';
  end;
end;

procedure TCustomCtnObject.SetNameIdObject (const value : string);
begin
  Attributes.NameIdObject := value;
end;

function TCustomCtnObject.GetNameIDObject : string;
begin
  try
    Result := Attributes.NameIdObject;
  except
    Result := '';
  end;
end;

procedure TCustomCtnObject.SetNameIdOrdre (const value : string);
begin
  Attributes.NameIdOrdre := value;
end;

function TCustomCtnObject.GetNameIDOrdre : string;
begin
  try
    Result := Attributes.NameIdOrdre;
  except
    Result := '';
  end;
end;

function TCustomCtnObject.GetAttributesCount : integer;
begin
  Result := Attributes.Count;
end;

function TCustomCtnObject.GetPrepareDictionary : boolean;
begin
  Result :=  wBitIsSet (FCtnProperties,FPrepareDictionary);
end;

procedure TCustomCtnObject.SetPrepareDictionary (value : boolean);
begin
  if Value <> wBitIsSet (FCtnProperties,FPrepareDictionary) then
     begin
       if not (csDesigning in ComponentState) then
          if value then
             DoPrepareDictionary;
       SetBitValue (FCtnProperties, FPrepareDictionary,value);
     end;
end;

procedure TCustomCtnObject.SetCreateCtnNodes (value : boolean);
var
  i : integer;
  obj : TCustomCtnObject;

begin
(*
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TCtnObject.CreateWithDataset (self)).CreateCtnLink := true;
     end;
*)
  if not value then
     begin
       if self.CtnObjectNodes <> nil then
          begin
            for i := 0 to self.CtnObjectNodes.Count-1 do
            begin
              obj := self.CtnObjectNodes[i];
              obj.CreateCtnLink := value;
            end;
            self.CtnObjectNodes.FreeAll;
          end;
     end;
end;

function TCustomCtnObject.GetCreateCtnLink : boolean;
begin
  Result := wBitIsSet (FCtnProperties, FCreateCtnLink);
end;

procedure TCustomCtnObject.PublicSetCreateCtnlink (value : boolean);
begin
  if not Value then
     begin
       if CtnDetail <> nil then
            CtnDetail.CreateCtnLink := value;
       if CtnList <> nil then
          begin
            CtnList.Free;
            CtnList := nil;
          end;
     end;
  SetCreateCtnNodes (value);
  SetBitValue (FCtnProperties, FCreateCtnLink,value);
end;

procedure TCustomCtnObject.SetCreateCtnlink (value : boolean);
begin
  PublicSetCreateCtnlink (value);
end;


procedure TCustomCtnObject.CloneCtnObject (Cible : TCustomCtnObject);
begin
  CloneCtnListCtnObject (Cible);
  CloneCtnNodesCtnObject (Cible);
end;

procedure TCustomCtnObject.ScrollCtnDataset;
var
  CtnTmp : TCustomCtnObject;
  i : integer;

begin
  if Assigned (CtnDetail) then
     begin
       CtnDetail.ActiveCtnDatasetModel;
// Appel récursif
      CtnDetail.ScrollCtnDataset;
     end;

  if Assigned (CtnObjectNodes) then
     for i := 0 to CtnObjectNodes.Count-1 do
     begin
       CtnTmp := CtnObjectNodes.ObjectItems[i];
       CtnTmp.ActiveCtnDatasetModel;
// Appel récursif
       CtnTmp.ScrollCtnDataset;
     end;
end;

procedure TCustomCtnObject.CloneCtnObjectFrom (Source : TCustomCtnObject);
var
  ObjDet : TCustomCtnObject;
  i : integer;
  ObjNode : TCustomCtnObject;
  ObjSource : TCustomCtnObject;

begin
  if not Assigned (Source) then exit;
  if Source.CreateCtnLink then
     begin
       CreateCtnLink := true;
/// Clone Dataset !!!
       exit;
     end;

  if Assigned (Source.CtnList) then
     begin
       if Assigned (Source.CtnDetail) and
          Assigned (Source.CtnList.CtnMaster) then
          begin
            CloneModel (Source);
            FObjectList := TCtnObjectlist.Create (self);
            FObjectList.EnabledAddInsert := Source.CtnList.EnabledAddInsert;
            CtnList.CtnMaster := self;
            FCtnMasterFields := Source.FCtnMasterFields;
            LinkFieldByName := Source.LinkFieldbyName;
            MergeToMaster := Source.MergeToMaster;

            ObjDet := Source.CtnList.CreateCtnObject;
            ChangeOwner (ObjDet,self);
            ObjDet.CloneModel (Source.CtnDetail);
            CtnDetail := ObjDet;
// modif 30/05/2001
            Objdet.FillCtnMasterFields (self,nil);

//            CtnDetail.FCtnMasterSource := Source.CtnDetail.FCtnMasterSource;
            CtnDetail.FCtnMasterFields := Source.CtnDetail.FCtnMasterFields;

            if Assigned (Source.CtnDetail.CtnDatasetModel) then
               CtnDetail.CtnDataSetModel := Source.CtnDetail.CtnDatasetModel;

//Appel Recursif
            ObjDet.CloneCtnObjectFrom (Source.CtnDetail);
          end;
     end;

  if Assigned (Source.CtnObjectNodes) then
     begin
       if not Assigned (CtnObjectNodes) then
          for i := 0 to Source.CtnObjectNodes.Count -1 do
          begin
            ObjNode := Source.CtnObjectNodes[i];
            CloneAndInsertNode (ObjNode);
          end;

       if Assigned (CtnObjectNodes) then
          for i := 0 to CtnObjectNodes.Count -1 do
          begin
            ObjNode := CtnObjectNodes.Objectitems [i];
            if Assigned (ObjNode) then
               begin
                 ObjSource := Source.CtnObjectByClassName(ObjNode.Classname);
                 if Assigned (ObjSource) then
                    begin
                      ObjNode.FCtnMasterFields := ObjSource.FCtnMasterFields;
                      ObjNode.LinkFieldbyName := ObjSource.LinkFieldbyName;
                      ObjNode.MergeToMaster := ObjSource.MergeToMaster;

//                      ObjNode.FillCtnMasterFields(Self,nil);
                      ObjNode.FillCtnMasterFields(nil,nil);
                      ObjNode.CloneModel (ObjSource);

                      if Assigned (ObjSource.CtnDatasetModel) then
                         ObjNode.CtnDatasetModel := ObjSource.CtnDatasetModel;

//Appel Recursif
                      ObjNode.CloneCtnObjectFrom(ObjSource);
                    end;
               end;
          end;
     end;

end;

procedure TCustomCtnObject.CloneCtnListCtnObject (Cible : TCustomCtnObject);
var
  ObjDet : TCustomCtnObject;

begin
  if Assigned (CtnList) then
     begin
       if Assigned (CtnDetail) and
          Assigned (CtnList.CtnMaster) then
          begin
            Cible.CloneModel (self);
            Cible.FObjectList := TCtnObjectlist.Create (Cible);
            Cible.CtnList.CtnMaster := Cible;

            ObjDet := CtnList.CreateCtnObject;
            ChangeOwner (ObjDet,Cible);
            ObjDet.CloneModel (CtnList.CtnDetail);
            Cible.CtnList.CtnDetail := ObjDet;
// modif 30/05/2001
            Objdet.FillCtnMasterFields (cible,nil);
          end;
     end;
(*
exit;
  if Assigned (CtnList) then
     begin
       if Assigned (CtnDetail) and
          Assigned (CtnMaster) then
          begin
            Cible.CloneDataset (self);
            Cible.FObjectList := TCtnObjectlist.Create (Cible);
            Cible.CtnMaster := Cible;
// en suspend
//            Cible.FCtnMasterFields := self.FCtnMasterFields;

            ObjDet := CtnList.CreateCtnObject;
            ChangeOwner (ObjDet,Cible);
            ObjDet.CloneDataset (CtnDetail);
            Cible.CtnDetail := ObjDet;

// en suspend
//            if Assigned (CtnDetail.CtnDatasetModel) then
//               Cible.CtnDetail.CtnDataSetModel := CtnDetail.CtnDatasetModel;
          end;
     end;
*)
end;

procedure TCustomCtnObject.CloneCtnNodesCtnObject (Cible : TCustomCtnObject);
var
  i : integer;
  ObjNode : TCustomCtnObject;
  ObjSource : TCustomCtnObject;

begin
  if Assigned (CtnObjectNodes) then
     begin
       if Assigned (Cible.CtnObjectNodes) then
          Cible.CtnObjectNodes.FreeAll;

       Cible.CreateCtnNodes := true;

       if Assigned (Cible.CtnObjectNodes) then
          for i := 0 to Cible.CtnObjectNodes.Count -1 do
          begin
            ObjNode := Cible.CtnObjectNodes.Objectitems [i];
            if Assigned (ObjNode) then
               begin
                 ObjSource := self.CtnObjectByClassName(ObjNode.Classname);
                 ObjNode.CtnMasterSource := Cible;
                 if Assigned (ObjSource) then
                    begin
                      objNode.MergeToMaster := objSource.MergeToMaster;
                      ObjNode.FCtnMasterFields := ObjSource.FCtnMasterFields;
                      ObjNode.LinkFieldbyName := ObjSource.LinkFieldbyName;

                      ObjNode.FillCtnMasterFields(Cible,nil);
                      ObjNode.CloneModel (ObjSource);

// en suspend
//                      if Assigned (ObjSource.CtnDatasetModel) then
//                         ObjNode.CtnDatasetModel := ObjSource.CtnDatasetModel;

//                      if Assigned (ObjSource.CtnDetail) then
//                         if Assigned (ObjSource.CtnDetail.CtnDatasetModel) then
//                            ObjNode.CtnDetail.CtnDataSetModel := ObjSource.CtnDetail.CtnDatasetModel;

//                      ObjSource.CloneCtnNodesCtnObject(ObjNode);
                    end;
               end;
          end;
     end;
end;

procedure TCustomCtnObject.CloneModel (Source : TCustomctnObject);
begin
  if not Assigned (Source) then exit;
  FCtnMasterFields := Source.FCtnMasterfields;
  if Assigned (FModel) then exit;
  if not Assigned (Source.FModel) then exit;
  FModel := Source.FModel;
//  FDatasource := Source.FDatasource;
end;

function TCustomCtnObject.GetNewId : longint;
begin
{$ifndef android}
  Result := CreateIdCtnObject (self,not isComDll);
{$else}
  Result := 0;
{$endif}
end;

function TCustomCtnObject.CtnObjectByName (const AName : string) : TCustomCtnObject;
var
  i : integer;

begin
  Result := nil;
  if AnsiSameText (Name,AName) then
     Result := self
   else
     begin
       if Assigned (CtnList) then
          if Assigned (CtnList.CtnDetail) then
             Result := CtnList.CtnDetail.CtnObjectByName (AName);
     end;

  if Assigned (Result) then exit;

  if Assigned (FObjectNodes) then
     for i := 0 to FObjectNodes.Count-1 do
     begin
       if AnsiSameText (AName,FObjectNodes.ObjectItems [i].Name) then
          begin
            Result := FObjectNodes.ObjectItems [i];
            exit;
          end;
       Result := FObjectNodes.ObjectItems [i].CtnObjectByName (AName);
       if Assigned (Result) then exit;
     end;

  // Recherche de l'objet dans la fiche Parent de l'objet
  for i := 0 to Owner.ComponentCount-1 do
    if Owner.Components [i] is TCustomCtnObject then
      if AnsiSameText (AName,Owner.Components [i].Name) then
         begin
           Result := Owner.Components [i] as TCustomCtnObject;
           exit;
         end;
end;

function TCustomCtnObject.CtnObjectByClassName (const AClassName : string) : TCustomCtnObject;
var
  i : integer;

begin
  Result := nil;
  if AnsiSameText (ClassName,AClassName) then
     Result := self
   else
     begin
       if Assigned (CtnList) then
          if Assigned (CtnList.CtnDetail) then
             Result := CtnList.CtnDetail.CtnObjectByClassName (AClassName);
     end;

  if Assigned (Result) then exit;

  if Assigned (FObjectNodes) then
     for i := 0 to FObjectNodes.Count-1 do
     begin
       if AnsiSameText (AClassName,FObjectNodes.ObjectItems [i].ClassName) then
          begin
            Result := FObjectNodes.ObjectItems [i];
            Break;
          end;
       Result := FObjectNodes.ObjectItems [i].CtnObjectByClassName (AClassName);
       if Assigned (Result) then Break;
     end;
end;

procedure TCustomCtnObject.SetIdObjectValue (value : longint);
begin
  Attributes.IdObjectValue := value;
end;

function TCustomCtnObject.GetIDObjectValue : longint;
begin
  try
    Result := Attributes.IdObjectValue;
  except
    Result := 0;
  end;
end;

procedure TCustomCtnObject.SetIdOrdreValue (value : longint);
begin
  Attributes.IdOrdreValue := value;
end;

function TCustomCtnObject.GetIDOrdreValue : longint;
begin
  try
    Result := Attributes.IdOrdreValue;
  except
    Result := 0;
  end;
end;

procedure TCustomCtnObject.SetFieldValue (const AFieldName : string; value : variant);
var
  attr : TAttribute;

begin
  Attr := self.AttributeByName(AFieldName);
  if attr <> nil then
     Attr.AsVariant := value;
end;

procedure TCustomCtnObject.SetAllFieldValue (const AFieldName : string; value : variant);
var
  i : integer;
  o : TCustomCtnObject;

begin
  self.SetFieldValue(AFieldName,value);
  for i := 0 to CountElement-1 do
  begin
    o := ObjectItems[i];
    o.SetAllFieldValue(AFieldName,value);
  end;
  if self.FObjectNodes <> nil then
     for i := 0 to self.FObjectNodes.count -1 do
     begin
       o := self.FObjectNodes.ObjectItems[i];
       o.SetAllFieldValue(afieldname,value);
     end;
end;

class function TCustomCtnObject.GetCtnClassID : string;
begin
  Result := '';
end;

procedure TCustomCtnObject.TransferToTable;
begin
  if ModelActive then
     Attributes.TransferToTable;
end;

procedure TCustomCtnObject.TransferToDataset (ADataset : TDataset);
begin
  try
    Attributes.TransferToDataset (ADataset);
  except
  end;
end;

procedure TCustomCtnObject.TransferFromDataset (ADataset : TDataset);
begin
  Attributes.TransferFromDataset (ADataset);
  SetBitValue (FctnProperties,FModified ,false);
end;

procedure TCustomCtnObject.TransferToParams;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Model.SelectSQL.Count = 0 then
     QueryPrepare (CtnMasterSource);
{$endif}
{$endif}
  Attributes.TransferToParams (Model.Dataset);
end;

procedure TCustomCtnObject.TransferToDatasetParams (ADataset : TDataset);
begin
  Attributes.TransferToParams (ADataset);
end;

procedure TCustomCtnObject.TransferMasterToParams(ACtnMasterSource,ACtnDetail : TCustomCtnObject);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Model.isDatasetQuery then
     begin
       if Assigned (FOnSQLSelectWhere) then
          Model.SelectSQL.CLear;

       if (Model.SelectSQL.Count = 0) then
           begin
             QueryPrepare (CtnMasterSource);
           end;
       if CtnSession <> nil then
          CtnSession.ConnectQuery(Model.Dataset,self.AliasDatabase,true);
     end;
{$endif}
{$endif}

  if Assigned (ACtnMasterSource) then
     begin
       if Assigned (ACtnDetail) then
          ACtnDetail.Attributes.TransferMasterToParams (ACtnMasterSource)
        else
          Attributes.TransferMasterToParams (ACtnMasterSource);
     end
   else
     Attributes.TransferToParams(Model.Dataset);
end;

procedure TCustomCtnObject.TransferFromTable;
begin
  if ModelActive then
     Attributes.TransferFromTable;
end;

procedure TCustomCtnObject.ReadFromStream(Stream : TStream);
begin
  try
    Attributes.ReadFromStream (Stream);
  except
  end;
end;

procedure TCustomCtnObject.WriteToStream(Stream : TStream);
begin
  try
    Attributes.WriteToStream (Stream);
  except
  end;
end;

procedure TCustomCtnObject.ClearContent;
begin
  try
    Attributes.ClearContent;
    Modified := false;
    DoOnModify;
    Refresh;
  except
  end;
end;

procedure TCustomCtnObject.ClearBlobs;
begin
    try
      Attributes.ClearBlobs;
    except
    end;
end;

function TCustomCtnObject.LCreateAndInsertCtnObject(Index : integer): TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnList) then
     Result := CtnList.CreateAndInsertCtnObject (index);
end;

function TCustomCtnObject.LCreateAndAddCtnObject: TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnList) then
     Result := CtnList.CreateAndAddCtnObject;
end;

function TCustomCtnObject.LCreateAndInsertCtnDetail(Index : integer): TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnParentList) then
     Result := CtnParentList.CreateAndInsertCtnObject (index);
end;

function TCustomCtnObject.LCreateAndAddCtnDetail: TCustomCtnObject;
begin
  Result := nil;
  if Assigned (CtnParentList) then
     Result := CtnParentList.CreateAndAddCtnObject;
end;

procedure TCustomCtnObject.ClearIdRecordValue;
begin
  IdRecordvalue := 0;
  if Assigned (FObjectNodes) then
     FObjectNodes.ClearIdRecordValue;
  if Assigned (FObjectList) then
     begin
       if Assigned (FObjectList.FDetail) then
          FObjectList.FDetail.ClearIdRecordvalue;
       FObjectList.ClearidRecordvalue;
     end;
end;

procedure TCustomCtnObject.CopyAllContentFrom (Source : TCustomCtnObject);
begin
  ClearAllContent;
  CopyContentFrom (Source);
  if Assigned (FObjectNodes) then
     FObjectNodes.CopyContentFrom (Source.CtnObjectNodes);
  if Assigned (FObjectList) then
     begin
       if Assigned (FObjectList.FDetail) then
          FObjectList.FDetail.ClearContent;
       FObjectList.CopyContentFrom (Source.CtnList);
     end;

  Modified := true;
  DoOnModify;
end;

procedure TCustomCtnObject.ClearAllContent;
begin
  Attributes.ClearContent;
  Modified := false;

  if Assigned (FObjectNodes) then
     FObjectNodes.ClearContent;

  if Assigned (FObjectList) then
     begin
       if Assigned (FObjectList.FDetail) then
          FObjectList.FDetail.ClearAllContent;

       FObjectList.ClearContent;  // Ajouté le 3 avril 2013 HE
       FObjectList.FreeAll;
     end;

  DoOnModify;
  Refresh;
end;

procedure TCustomCtnObject._CopyContentFrom (Source : TCustomCtnObject; CopyKeyField : boolean);
begin
  if not Assigned (Source) then exit;
  Attributes.CopyContentFrom (Source.FAttributes,CopyKeyField);
end;

function TCustomCtnObject.IsValid : boolean;
begin
  Result := Attributes.isValid;
end;

procedure TCustomCtnObject.CopyContentFrom (Source : TCustomCtnObject; CopyKeyField : boolean = true);
begin
  _CopyContentFrom (Source,CopyKeyField);
  Modified := true;
  DoOnModify;
end;


procedure TCustomCtnObject.CopyContentFrom (Source : TCustomCtnObject; FieldNames,WithoutFieldNames : array of string);
begin
  if not Assigned (Source) then exit;
  Attributes.CopyContentFrom (Source.FAttributes,FieldNames,WithOutFieldNames);
  Modified := true;
  DoOnModify;
end;

procedure TCustomCtnObject.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  InitDefaultValues;

end;

procedure TCustomCtnObject.SetupCalcFields (ADataset : TDataset);
begin
end;

class procedure TCustomCtnObject.SetupFieldsProperties;
begin
end;

function TCustomCtnObject.Exist : boolean;
begin
  Result := wBitIsSet (FCtnProperties,FLoadResult);
end;

procedure TCustomCtnObject.Close;
begin

end;

function TCustomCtnObject.GetIdentificationRecord : longint;
begin
  with Attributes do
    Result := IdRecordValue;
end;

procedure TCustomCtnObject.SetIdentificationRecord  (value: longint);
begin
  with Attributes do
    IdRecordValue := value;
end;

procedure TCustomCtnObject.DoReport (Report : TComponent);
var
  i : integer;

begin
  if Assigned (CtnList) then
     CtnList.DoReport (Report);
  if Assigned (FObjectNodes) then
     with FObjectNodes do
       for i := 1 to Count-1 do
         ObjectItems [i].DoReport (Report);
end;

function TCustomCtnObject.GetMasterObject : TCustomCtnObject;
begin
  if CtnMasterSource <> nil then
     Result := CtnMasterSource.GetMasterObject
   else
     Result := self;
end;

procedure TCustomCtnObject.ResetTransaction;
begin
{$ifndef UseSoapOnly}
  Model.ResetTransaction;
{$endif}
end;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
function TCustomCtnObject.GetDatasetDatabase : TComponent;
begin
  if Assigned (Model) then
     begin
       if Model.isdataset then
          begin
            Result := Model.Database;
            if Result = nil then
               begin
//                 CtnSession.ConnectQuery(Dataset,self.aliasDatabase,false);
//                 Result := TFIBCustomDataset (Dataset).Database;
               end;
          end
        else
          Result := nil;
     end
   else
     Result := nil;
end;

function TCustomCtnObject.GetDatasetTransaction : TComponent;
begin
  if Assigned (Model) then
     begin
       if Model.isDataset then
          begin
            Result := Model.Transaction;
// modif 12/05/2004
            if Result = nil then
              if (Model.haveDatabase) then
                  begin
                    Result :=  Model.DefaultTransaction;
                    Model.Transaction := Result;
                   end
                 else
                   begin
                     if CtnSession <> nil then
                        CtnSession.ConnectQuery(Model.Dataset,AliasDatabase,true);
                     Result := Model.Transaction;
                   end;

            if CtnSession = nil then
               if Result = nil then
                  begin
                    Result := Model.CreateNewTransaction;
               end;
          end
        else
          Result := nil;
     end
   else
     Result := nil;
end;

function TCustomCtnObject.InternalGetTransaction : TComponent;
var
  i : integer;
  Obj : TCustomCtnObject;

begin
  Result := GetDatasetTransaction;

  if Result = nil then
     begin
       if Assigned (CtnDetail) then
          Result := CtnDetail.InternalGetTransaction;

       if Result = nil then
          if Assigned (FObjectNodes) then
             begin
               for i := 0 to FObjectNodes.Count -1 do
               begin
                 Obj := FObjectNodes[i];
                 Result := Obj.InternalGetTransaction;
                 if Result <> nil then
                    Break;
               end;
             end;
     end;
end;


function TCustomCtnObject.GetTransaction : TComponent;
begin
  Result := Model.GetCurrentTransaction;
end;
{$endif}
{$endif}

function TCustomCtnObject.StartTransactionObject : boolean;
begin
  Result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Assigned (Model) then
     Result := Model.StartTransactionObject;
{$endif}
{$endif}
end;

function TCustomCtnObject.ApplyUpdatesObject : boolean;
begin
  Result := true;
  StartTransactionObject;
  try
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Assigned (Model) then
    Model.ApplyUpdates;
{$endif}
{$endif}
  except
    on E: Exception do
    begin
{$ifdef debugcodesite}
      CodeSite.SendException(E);
{$endif}
      RollBackObject;
      Result := false;
    end;
  end;
  if CtnSession = nil then
    CommitObject;
end;

function TCustomCtnObject.CommitObject : boolean;
begin
  Result := false;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if model <> nil then
     Result := model.CommitObject;
{$endif}
{$endif}
end;

function TCustomCtnObject.RollBackObject : boolean;
begin
  Result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if model <>nil then
     Result := Model.RollBackObject;
{$endif}
{$endif}
end;

procedure TCustomCtnObject.RTTICopyContentFrom(Source: TObject);
var
  attr : TAttribute;
  c : TRttiContext;
  t : TRttiType;
  a : TRttiField;

begin
  if Source = nil then exit;
  c := TRttiContext.Create;
  try
    t := c.GetType(Self.ClassType);
    for a in  t.GetFields do
    begin
      Attr := AttributeByName (a.Name);
      if Attr <> nil then
         attr.CopyContentFromObject (source);
    end;
  finally
    c.Free
  end;

end;

procedure TCustomCtnObject.RTTICopyContentto(target: TObject);
var
  attr : TAttribute;
  c : TRttiContext;
  t : TRttiType;
  a : TRttiField;

begin
  if target = nil then exit;
  c := TRttiContext.Create;
  try
    t := c.GetType(Self.ClassType);
    for a in  t.GetFields do
    begin
      Attr := AttributeByName (a.Name);
      if Attr <> nil then
         attr.CopyContentToObject (target);
    end;
  finally
    c.Free
  end;
end;

procedure TCustomCtnObject.SelectRecords (var OldActive : boolean);
var
  UseDatasource : boolean;

begin
  OldActive := Active;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if model = nil then Exit;
     if Model.isDatasetQuery then
        begin
          UseDatasource := false;
          LoadResult := false;
          if UseDatasource then
             begin
               Active := true;
             end
           else
             begin
               Active := false;
// Inutile apres modif de TFIBDataset.internalopen
{.$ifdef Hectorlib}
{$ifdef UseFIBFibPlus}
               Model.MasterSource := nil;  //FibPlus à tester ...
{$endif}
{.$endif}
               FillCtnMasterFields (FCtnMaster,self);
               TransferMasterToParams (FCtnMaster,Self);
               Active := true;
             end;

          with Model do
            if RecordCount <> 0 then
               begin
                 LoadResult := true;
               end;
        end
      else
     if Model.isStoredProc then
        begin
          FillCtnMasterFields (FCtnMaster,self);
          TransferMasterToParams (FCtnMaster,Self);
          try
            Model.ExecProc;
          except
          end;
          CommitObject;
        end
{$endif}
      else
        FillCtnMasterFields (FCtnMaster,self);
{$endif}
end;

procedure TCustomCtnObject.InternalLoad;
var
  OldActive : boolean;
  DoAfterLoadOk : boolean;

begin
  OldActive := Active;
  DoAfterLoadOk := false;
  if ReadWrite then
   if Modified then
     begin
{$ifndef UseBDE}
       StartTransactionObject;
{$endif}
       SelectRecords (OldActive);

       if LoadResult then
          begin
            TransferFromTable;
            LoadExtendedAttributesValue;
            Refresh;
            DoAfterLoadOk := true;
          end
        else
          begin
            ClearBlobs;
            Refresh;
            DoAfterLoadOk := true;
          end;
     end
   else
     LoadResult := true;  // ne vide pas les objets si déjà chargé

  if ReadWriteChild then
     begin
       if Assigned (FObjectList) then
          begin
            if LoadResult then
               FObjectList.Load
             else
               begin
                 FObjectList.FreeAll;
                 with FObjectList do
                   if Assigned (FDetail) then
                      FDetail.FillCtnMasterFields (FMaster,FDetail);

//                 if not Assigned (Dataset) then   // 06/03/08 charge les détails même si le maitre n'existe pas
                    begin
                      FObjectList.Load;
                    end;
               end;
          end;

       if Assigned (FObjectNodes) then
          if LoadResult then
             FObjectNodes.LoadNodes
           else
             begin
//               if not Assigned (Dataset) then   // 06/03/08 charge les détails même si le maitre n'existe pas
                  FObjectNodes.LoadNodes;
             end;

// vide les objets si le chargement a échoué
       if not LoadResult then
          begin
            ClearContent;
            InitDefaultValues;
          end;

     end;

  Modified := false;
  if DoAfterLoadOk then
     DoAfterLoad;

  CtnLinkChange;
{$ifndef UseBDE}
  CommitObject;
{$endif}
  Active := OldActive;
end;

class procedure TCustomCtnObject.GetQuickRTTIProperty(Sender: TObject; const PropertyName : string; var GetProp: boolean);
begin
  Getprop := IsPropertyField (propertyName);
(*
  if AnsiSameText (PropertyName,'modified') then
     GetProp := true
   else
*)
(*
  if AnsiSameText (PropertyName,'databasename') then
     GetProp := true
   else
*)
  if AnsiSameText (PropertyName,stName) then
     GetProp := true
end;

procedure TCustomCtnObject.CallMethode(const MethodName : string);
begin
// Appel des methodes Published

end;

procedure TCustomCtnObject.PublishedMethod;
begin
end;

{$ifndef android}
function TCustomCtnObject.XMLSchema : string;
var
  ObjSchema : TXMLCtnObject;
  fquick : TMiddlexQuickRTTI;

begin
  Result := XMLVersion;
  Result := '';
  ObjSchema := TXMLCtnObject.Create(nil);
  fquick := TMiddleXQuickRTTI.Create;
  try
    ObjSchema.CtnObject := self;
    fQuick.RTTIObject := ObjSchema;
    Result := fQuick.XML;
  finally
    ObjSchema.Free;
    fQuick.Free;
  end;
end;
{$endif}

function TCustomCtnObject.GetAsString : string;
begin
  Post;
  Result := self.Attributes.GetAsString;
end;

function TCustomCtnObject.GetAsString2 : string;
begin
  Post;
  Result := self.Attributes.GetAsString2;
end;

function TCustomCtnObject.GetAttributesAsString: string;
begin
  Result := self.Attributes.GetAttributesAsString;
end;

function TCustomCtnObject.GetAttributesAsString2: string;
begin
  Result := self.Attributes.GetAttributesAsString2;
end;


function TCustomCtnObject.SaveToFile(const AFilename : string) : string;
var
  AStream : TMemoryStream;

begin
  Result := AFilename;
  if result = '' then
     Result := CreateTempFile;
  AStream := TMemoryStream.Create;
  try
    self.WriteToStream(AStream);
    AStream.position := 0;
    AStream.saveToFile (result);
  finally
    AStream.Free;
  end;
end;

procedure TCustomCtnObject.LoadFromFile(const AFilename : string);
var
  AStream : TMemoryStream;

begin
  AStream := TMemoryStream.Create;
  try
    AStream.LoadFromFile (AFileName);
    AStream.position := 0;
    self.ReadFromStream(AStream);
  finally
    AStream.Free;
  end;
end;

{$ifndef android}
function TCustomCtnObject.GetSuppressedItemsAsXML : string;
begin
  Result := '';
  if Assigned(CtnList) then
     Result := CtnList.SuppressedAsXML;
end;

procedure TCustomCtnObject.SetSuppressedItemsAsXML (value : string);
begin
  if Assigned(CtnList) then
     CtnList.SuppressedAsXML := value;
end;

function TCustomCtnObject.GetSuppressedNodesAsXML : string;
begin
  Result := '';
  if Assigned(CtnObjectNodes) then
     Result := CtnObjectNodes.SuppressedAsXML;
end;

procedure TCustomCtnObject.SetSuppressedNodesAsXML (value : string);
begin
  if Assigned(CtnObjectNodes) then
     CtnObjectNodes.SuppressedAsXML := value;
end;
function TCustomCtnObject.GetAsXML : string;
var
  fquick : TCtnQuickRTTI;

begin
  Post;
  Result := xmlVersion;
  Result := '';
  self.FillCtnMasterFieldsValueToAll;
  fquick := TCtnQuickRTTI.Create;
  try
    fQuick.RTTIObject := self;
    Result := fQuick.XML;
  finally
    fQuick.Free;
  end;
end;

function TCustomCtnObject.GetInternalAsEdiXML : string;
begin
  Result := Attributes.asEdiXml;
end;

function TCustomCtnObject.GetInternalAsEdiXML2 : string;
var
	fquick: TCtnQuickRTTI2;

begin
  Post;
  Result := xmlVersion;
  Result := '';
  fquick := TCtnQuickRTTI2.Create;
  try
    fQuick.RTTIObject := self;
    Result := fQuick.XML;
  finally
    fQuick.Free;
  end;
end;

function TCustomCtnObject.GetAsEdiXML : string;
var
  i : integer;

begin
  Result := self.GetInternalAsEdiXML;

  if self.FObjectList<> nil then
     begin
       for I := 0 to self.FObjectlist.Count - 1 do
         Result := result +self.ObjectItems[i].AsEdiXML;
     end;

  if self.FObjectNodes<> nil then
     begin
       for I := 0 to self.FObjectNodes.Count - 1 do
         Result := result +self.CtnObjectNodes[i].AsEdiXML;
     end;
end;

procedure TCustomCtnObject.SetAsEdiXML (value : string);
begin

end;

function TCustomCtnObject.GetAsEDIXML2 : string;
var
  i : integer;
  strMaster : string;
  strDetails: string;
  strNodes: string;
begin
  strMaster := '';
  strDetails := '';
  strNodes := '';

  //strMaster := tagStr('master', self.GetInternalAsEdiXML2);
  result := self.GetInternalAsEdiXML2;
  (*
  if self.FObjectList<> nil then
     begin
       for I := 0 to self.FObjectlist.Count - 1 do
         strDetails := strDetails +self.ObjectItems[i].AsEdiXML2;
       if strDetails <> '' then
         strDetails := tagStr('details', strDetails);
     end;

  if self.FObjectNodes<> nil then
     begin
       for I := 0 to self.FObjectNodes.Count - 1 do
         strNodes := strNodes +self.CtnObjectNodes[i].AsEdiXML2;
       if strNodes <> '' then
         strNodes := tagStr('nodes', strNodes);
     end;
  result := tagStr('ctnobject', strMaster+strDetails+strNodes);
  *)
  //result := strMaster;
end;

procedure TCustomCtnObject.SetAsEdiXML2 (value : string);
begin

end;
{$endif}

function TCustomCtnObject.GetAsJSON: string;
begin
  Result := ConvertToJSON(self);
end;


procedure TCustomCtnObject.SetAsJSON(value: string);
begin
  ClearAllContent;
  ConvertFromJSON (Owner,self,CtnSession,value);
end;

{$ifndef android}
function TCustomCtnObject.GetInternalAsCSV : string;
begin
  Result := Attributes.asCSV;
end;

function TCustomCtnObject.GetInternalAsCSV2 : string;
begin
  Result := Attributes.asCSV2;
end;

function TCustomCtnObject.GetAsCSV : string;
var
  i : integer;

begin
  Result := self.GetInternalAsCSV;

  if self.FObjectList<> nil then
     begin
       for I := 0 to self.FObjectlist.Count - 1 do
         Result := result +self.ObjectItems[i].AsCSV;
     end;

  if self.FObjectNodes<> nil then
     begin
       for I := 0 to self.FObjectNodes.Count - 1 do
         Result := result +self.CtnObjectNodes[i].AsCSV;
     end;
end;

function TCustomCtnObject.GetAsCSV2 : string;
var
  i : integer;

begin
  Result := self.GetInternalAsCSV2;

  if self.FObjectList<> nil then
     begin
       for I := 0 to self.FObjectlist.Count - 1 do
         Result := result +self.ObjectItems[i].AsCSV2;
     end;

  if self.FObjectNodes<> nil then
     begin
       for I := 0 to self.FObjectNodes.Count - 1 do
         Result := result +self.CtnObjectNodes[i].AsCSV2;
     end;
end;

procedure TCustomCtnObject.SetAsCSV (value : string);
begin
  Attributes.AsCSV := value;
end;
function TCustomCtnObject.GetModifiedAsXML : string;
var
  fquick : TCtnQuickRTTI;

begin
  Post;
  Result := xmlVersion;
  Result := '';
  fquick := TCtnQuickRTTI.Create;
  try
    fquick.OutputOnlyModified := true;
    fQuick.RTTIObject := self;
    Result := fQuick.XML;
  finally
    fQuick.Free;
  end;
end;

procedure TCustomCtnObject.SetAsXML (value : string);
var
  fquick : TCtnQuickRTTI;

begin
  ClearAllContent;
  if value = '' then exit;
  fquick := TCtnQuickRTTI.Create;
  try
    fquick.OnGetProperty := GetQuickRTTIProperty;
    fQuick.RTTIObject := self;
    fQuick.XML := value;
  finally
    fQuick.Free;
  end;
end;

function TCustomCtnObject.LocateWithSoap(const KeyFields: string; const KeyValues: Variant): Boolean;
var
  i : integer;
  Attr : TAttribute;
  s : string;
  compression : boolean;
  mimeEncode : boolean;
  Soap : TSoapClientRequest;
  fl: TStringList;
  val: Variant;
  fld_cnt: Integer;
  fldValid : boolean;
  Encrypt : boolean;

begin
  Result := false;
  Compression := true;
  mimeEncode := true;
  Encrypt := true;
//  Soap := TSoapClientRequest.Create (self);
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabase);
  try
    Soap.RequestName := stLocatectnobject;
    Soap.ClearRequest;
    Soap.EncryptPhrase := KeyConst;
    Soap.EncryptKey := stctnEncryptKey;
    Soap.Compress := compression;
    Soap.MimeEncode := mimeEncode;
    Soap.Encrypt := Encrypt;
    Soap.AddAndCompress(stSchema,XMLSchema);

    S := BeginTag(stkeyFields);
    fl := TStringList.Create;
    try
      GetDelimitedText (fl, KeyFields);
      fld_cnt := fl.Count;
      if fl.count = 0 then exit;

      i := 0;
      fldValid := true;
      while (fldValid and (i < fld_cnt)) do
      begin
        case vartype(KeyValues) of
         varSmallint,
         varInteger,
         varSingle,
         varDouble,
         varCurrency,
         varDate,
         varBoolean,
         varByte,
         varString :
           val := KeyValues;
         varEmpty,varNull :
           val := variants.null
         else
           val := KeyValues[i];
        end;
        fldValid := not (VarIsNull(val));
        if fldValid then
           begin
             Attr := Attributes.ItemByName (fl[i]);
             if Attr <> nil then
                begin
                  Attr.AsVariant := Val;
                  S := S+BeginTag(attr.name)+Attr.AsString +EndTag(attr.name);
                end;
           end;
        inc (i);
      end;
    finally
      fl.Free;
    end;
    S := S + endTag(stkeyFields);
    Soap.AddAndCompress(stkeylink,S);
    Soap.AddAndMimeEncode(stAliasdatabase,aliasDatabase);

    Soap.Execute;

    if SOAP.Success then
       begin
         if Soap.Values [stLocateResult] = StrBoolean[true] then
            begin
              LoadResult := true;
              AsXML := DecompressString (Compression,MimeEncode,Soap.Values [stResult],Encrypt);
            end
          else
            LoadResult := false;
       end
     else
    if SOAP.ConnectionFailed then
       LoadResult := true;
    Result := loadResult;
  finally
    Soap.Free;
  end;
end;

procedure TCustomCtnObject.LoadWithSoap;
var
  i : integer;
  Attr : TAttribute;
  s : string;
  compression : boolean;
  mimeEncode : boolean;
  Encrypt : boolean;
  Soap : TSoapClientRequest;
  DoAfterLoadOk : boolean;

begin
  if not Modified then exit;
  Compression := true;
  mimeEncode := true;
  Encrypt := true;
  DoAfterLoadOk := false;
//  Soap := TSoapClientRequest.Create (self);
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabase);
  try
    Soap.RequestName := stloadctnobject;
    Soap.ClearRequest;
    Soap.EncryptPhrase := KeyConst;
    Soap.EncryptKey := stCtnEncryptKey;
    Soap.Compress := compression;
    Soap.MimeEncode := mimeEncode;
    Soap.Encrypt := Encrypt;
    Soap.AddAndCompress(stSchema,XMLSchema);
    S := BeginTag(stKeyFields);
    for i := 0 to KeyFieldCount -1 do
    begin
      Attr := Attributes [I];
      S := S+tagStr(attr.name,Attr.AsString);
    end;
    S := S + EndTag(stkeyFields);
    Soap.AddAndCompress(stkeylink,S);
    Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabase);

    Soap.Execute;

    if SOAP.Success then
       begin
         if Soap.ValueAsBoolean (stloadResult) then
            begin
              LoadResult := true;
              Soap.Compress := Soap.ValueAsBoolean(stCompressed);
              Soap.mimeencode := Soap.ValueAsBoolean(stMimeEncode) ;
              AsXML := DecompressString (Soap.Compress,Soap.MimeEncode,Soap.Values [stResult],Encrypt);
              self.SetAllModified (false);
              Refresh;
              DoAfterLoadOk := true;
            end;
       end
     else
    if SOAP.ConnectionFailed then
       LoadResult := true;
  finally
    Soap.Free;
  end;
  Modified := false;
  if DoAfterLoadOk then
     DoAfterLoad;

  CtnLinkChange;
end;

procedure TCustomCtnObject.SuppressWithSoap;
var
  i : integer;
  Attr : TAttribute;
  s : string;
  compression : boolean;
  mimeEncode : boolean;
  Soap : TSoapClientRequest;
  Encrypt : boolean;

begin
  if not self.OneModified then exit;
  if ReadOnly then Exit;

  Compression := true;
  mimeEncode := true;
  Encrypt := true;
//  Soap := TSoapClientRequest.Create (self);
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabase);
  try
    Soap.RequestName := stSuppressctnobject;
    Soap.ClearRequest;
    Soap.EncryptPhrase := KeyConst;
    Soap.EncryptKey := stctnEncryptKey;
    Soap.Compress := compression;
    Soap.MimeEncode := mimeEncode;
    Soap.Encrypt := Encrypt;
    Soap.AddAndCompress(stSchema,XMLSchema);

    S := BeginTag(stkeyFields);
    for i := 0 to KeyFieldCount -1 do
    begin
      Attr := Attributes [I];
      S := S+BeginTag(attr.name)+Attr.AsString +Endtag(attr.name);
    end;
    S := S + endtag(stkeyFields);
    Soap.AddAndCompress(stkeylink,S);
    Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabase);

(*
    if self.SuppressedItemsCount > 0 then
       begin
         S := '<suppresslist>'+cdata_begin;
         S := S + self.SuppressedItemsAsXML;
         Soap.Add(CompressString (Compression,MimeEncode,S));
         Soap.Add(cdata_end+'</supresslist>');
       end;
    if self.SuppressedNodesCount > 0 then
       begin
         S := '<suppressnodeslist>'+cdata_begin;
         S := S + self.SuppressedNodesAsXML;
         Soap.Add(CompressString (Compression,MimeEncode,S));
         Soap.Add(cdata_end+'</supressnodeslist>');
       end;
*)
    Soap.AddAndCompress(stData,self.GetModifiedAsXML);

    Soap.Execute;

    if SOAP.Success then
       begin
         if Soap.Values [stSuppressResult] = strBoolean[true] then
            begin
              self.ClearAllContent;
            end;
       end
     else
    if SOAP.ConnectionFailed then
       LoadResult := true;
  finally
    Soap.Free;
  end;
end;

procedure TCustomCtnObject.StoreWithSoap;
var
  i : integer;
  Attr : TAttribute;
  s : string;
  compression : boolean;
  mimeEncode : boolean;
  Soap : TSoapClientRequest;
  Encrypt : boolean;

begin
  if not self.OneModified then exit;
  Compression := true;
  mimeEncode := true;
  Encrypt := true;
//  Soap := TSoapClientRequest.Create (self);
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabase);
  try
    Soap.RequestName := stStorectnobject;
    Soap.ClearRequest;
    Soap.EncryptPhrase := KeyConst;
    Soap.EncryptKey := stctnEncryptKey;
    Soap.Compress := compression;
    Soap.MimeEncode := mimeEncode;
    Soap.Encrypt := Encrypt;
    Soap.AddAndCompress(stSchema,XMLSchema);

    S := BeginTag(stkeyFields);
    for i := 0 to KeyFieldCount -1 do
    begin
      Attr := Attributes [I];
      S := S+TagStr(attr.name,Attr.AsString);
    end;
    S := S + Endtag(stkeyFields);
    Soap.AddAndCompress(stkeylink,S);
    Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabase);

(*
    if self.SuppressedItemsCount > 0 then
       begin
         S := '<suppresslist>'+cdata_begin;
         S := S + self.SuppressedItemsAsXML;
         Soap.Add(CompressString (Compression,MimeEncode,S));
         Soap.Add(cdata_end+'</supresslist>');
       end;
    if self.SuppressedNodesCount > 0 then
       begin
         S := '<suppressnodeslist>'+cdata_begin;
         S := S + self.SuppressedNodesAsXML;
         Soap.Add(CompressString (Compression,MimeEncode,S));
         Soap.Add(cdata_end+'</supressnodeslist>');
       end;
*)
    Soap.AddAndCompress(stData,self.GetModifiedAsXML);

    Soap.Execute;

    if SOAP.Success then
       begin
         if Soap.Values [stStoreResult] = StrBoolean[true] then
            begin
              self.SetAllModified (false);
            end;
       end
     else
    if SOAP.ConnectionFailed then
       LoadResult := true;
  finally
    Soap.Free;
  end;
end;
{$endif}

procedure TCustomCtnObject.Load;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  if Application.MainForm <> nil then
     SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
// Chargement des attributs sup
  LoadExtendedAttributes;
  if not Assigned (CtnMasterSource) then
     begin
       DisableControls;
       if UseSoapAccess then
{$ifdef fmx}
           if Application.MainForm <> nil then
              Application.MainForm.Cursor := crCursorSoap
{$else}
           Screen.Cursor := crCursorSoap
{$endif}
         else
{$ifdef fmx}
           if Application.MainForm <> nil then
              Application.MainForm.Cursor := crSQLWait
{$else}
           Screen.Cursor := crSQLWait
{$endif}
     end;

  try
{$ifndef Android}
    if UseSoapAccess then
       LoadWithSoap
     else
{$else}
{$endif}
       InternalLoad;
  finally
    if not Assigned (CtnMasterSource) then
       begin
         try
           EnableControls;
{$ifndef android}
           MessageFin;
{$endif}
         finally
{$ifdef fmx}
           if Application.MainForm <> nil then
              Application.MainForm.Cursor := SaveCursor;
{$else}
           Screen.Cursor := SaveCursor;
{$endif}
         end;
       end;
  end;
end;

procedure TCustomCtnObject.LoadCurrent;
var
  OldActive : boolean;

begin
  OldActive := Active;
  if ReadWrite then
     begin
{$ifndef UseBDE}
       StartTransactionObject;
{$endif}
       Active := true;
        with Model do
          if RecordCount <> 0 then
             begin
               LoadResult := true;
             end;

       if LoadResult then
          begin
            TransferFromTable;
            Refresh;
          end;
     end;

  if ReadWriteChild then
     begin
       if Assigned (FObjectList) then
          begin
            if LoadResult then
               FObjectList.Load
             else
               begin
                 FObjectList.FreeAll;
                 if not Assigned (Model) then
                    begin
                      with FObjectList do
                      if Assigned (FDetail) then
                         FDetail.FillCtnMasterFields (FMaster,FDetail);

                      FObjectList.Load;
                    end;
               end;
          end;

       if Assigned (FObjectNodes) then
          if LoadResult then
             FObjectNodes.LoadNodes
           else
             begin
               if not Assigned (Model) then
                  FObjectNodes.LoadNodes;
             end;
     end;

  Modified := false;
  DoAfterload;
  CtnLinkChange;
{$ifndef UseBDE}
  CommitObject;
{$endif}
  Active := OldActive;
end;

procedure TCustomCtnObject.LoadWithoutMasterSource;
var
  DS : TIBCtnDatasource;

begin
  DS := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Model <> nil then
     begin
       DS :=Model.MasterSource;
       Model.MasterSource := nil;
     end;
{$endif}
  QueryUnPrepare;
  Load;
  QueryUnPrepare;

{$ifdef UseFIBFibPlus}
  if Model <> nil then
     Model.MasterSource := DS;
{$endif}
{$endif}
end;

procedure TCustomCtnObject.StoreWithoutMasterSource;
var
  o : TCustomCtnObject;
  s : string;

begin
  o := CtnMasterSource;
  s := CtnMasterFields;
  try
    CtnMasterSource := nil;
    CtnMasterFields := '';
    ResetTransaction;
    Store;
  finally
    CtnMasterSource := o;
    CtnMasterFields := s;
  end;
end;

procedure TCustomCtnObject.Refresh;
begin
  try
    if Assigned (CtnDataset) then
       if CtnDataset.Active then
          if CtnDataset.State in [dsBrowse,dsEdit] then
             CtnDataset.Refresh;
  except
  end;
end;

procedure TCustomCtnObject.DisableControls;
var
  i : integer;

begin
  if Assigned (Model) then
     Model.DisableControls;

  if Assigned (CtnDataset) then
     begin
       CtnDataset.DisableControls;
       if CtnDataset.State in [dsInsert,dsEdit] then
          CtnDataset.Cancel;
     end;
  if Assigned (CtnDetail) then
     CtnDetail.DisableControls;

// Genere des erreurs !
  if Assigned (FObjectNodes) then
     for i := 0 to FObjectNodes.Count -1 do
       FObjectNodes.ObjectItems[i].DisableControls;

end;

procedure TCustomCtnObject.EnableControls;
var
  i : integer;

begin
  if Assigned (Model) then
     Model.EnableControls;

  if Assigned (CtnDataset) then
     begin
       try
         while CtnDataset.ControlsDisabled do
           CtnDataset.EnableControls;
         if CtnDataset.State in [dsInsert,dsEdit] then
            CtnDataset.Cancel;
       except
       end;
     end;

  try
    if Assigned (CtnDetail) then
       CtnDetail.EnableControls;
  except
  end;

  if Assigned (FObjectNodes) then
     for i := 0 to FObjectNodes.Count -1 do
       FObjectNodes.ObjectItems[i].EnableControls;

end;

procedure TCustomCtnObject.ActiveScrollingLoad(ADataset : TIBCtnDataset; const UseDataset : boolean = true);
begin
  ActiveScrollingLoad (ADataset,InitRepeatPause,UseDataset);
end;

procedure TCustomCtnObject.ActiveScrollingLoad (ADataset : TIBCtnDataset; Interval : integer; const UseDataset : boolean = true);
begin
{$ifndef UseIBO}
  if UseDataset and ADataset.ControlsDisabled then exit;
{$else}
  if ADataset.ControlsDisabledLevel= 0 then exit;
{$endif}
  if not Assigned (FScrollingTimer) then
     begin
       FScrollingTimer := TScrollingLoadTimer.Create (self);
       FScrollingTimer.FCtnObject := self;
       FScrollingTimer.Dataset := ADataset;
       FScrollingTimer.UseDataset := UseDataset;
       FScrollingTimer.Interval := Interval;
     end;
     with FScrollingTimer do
      Enabled;
end;

procedure TCustomCtnObject.ScrollingLoad(ADataset : TIBCtnDataset; const UseDataset : boolean);
begin
  if UseDataset then
     ClearAllContent;
  GotoCurrent (ADataset,UseDataset);
end;

procedure TCustomCtnObject.GotoCurrentCtnMasterSource (ASource : TCustomctnObject);
begin
  FillCtnMasterFields (ASource,nil);
  Load;
end;

procedure TCustomCtnObject.GotoCurrent (ADataset : TIBCtnDataset; const UseDataset : boolean = true);
begin
  try
    if UseDataset then
       SetValueKeyFieldDef (ADataset);
    Load;
(*
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
    if (ADataset is TDataset) then
       begin
         if UseDataset then
            SetValueKeyFieldDef (ADataset);
         Load;
       end
     else
    if (ADataset is TpFIBDataset) then
       begin
         if UseDataset then
            SetValueKeyFieldDef (ADataset);
         Load;
       end
     else
    if (ADataset is TCtnFIBDataset) then
       begin
         if UseDataset then
            SetValueKeyFieldDef (ADataset);
         Load;
       end
     else
    if (ADataset is TMemoryDataset) then
       begin
         if UseDataset then
            SetValueKeyFieldDef (ADataset);
         Load;
       end
{$endif}
{$else}
    if (ADataset is TMemoryDataset) then
       begin
         if UseDataset then
            SetValueKeyFieldDef (ADataset);
         Load;
       end
{$endif}
*)
  except
  end;
end;

procedure TCustomCtnObject.Post;
begin
  if Assigned (CtnDataset) then
     if CtnDataset.State in [dsEdit,dsInsert] then
        CtnDataset.Post;
  if Assigned (FObjectList) then
          FObjectList.Post;

  if Assigned (FObjectNodes) then
     FObjectNodes.Post;

end;

procedure TCustomCtnObject.InternalStore;
var
  Etat   : integer;
  OldActive : boolean;
  OldModified : boolean;
  QLocate : boolean;
  Noerror : boolean;
  Tentative : byte;
  SQLEvent : TCtnSQLWhereEvent;

begin
{$ifndef UseSoapOnly}
  OldActive := Active;
  OldModified := false;

  if Assigned (CtnDataset) then
     if CtnDataset.State in [dsEdit,dsInsert] then
        CtnDataset.Post;
  StartTransactionObject;

  if ReadWrite and (not ReadOnly) then
     begin
       if self.Modified then
          begin
{$ifdef UseFIBFibPlus}
               if Assigned(Model) and (Model.isDatasetQuery) then
{$endif}
//                  with Model do
                  begin
                    self.Active := false;
// est-ce encore utile
                    if ValueCtnMasterFieldsNull then
                       FillCtnMasterFields (FCtnMaster,self);
{$ifndef UseBDE}
{$endif}
{$ifdef UseFIBFibPlus}
                    if not Model.active then
                       Model.setParams('bufferchunks=2;unidirectional=false;cachedupdates=true');
{.$ifdef Hectorlib}
{$ifdef UseFIBFibPlus}
                    Model.masterSource := nil; //FibPlus à tester dans d'autre circonstances
{$endif}
{.$endif}
{$endif}
//                  if isEqualMasterField(CreateCtnMasterFields,fCtnMasterfields) (*or (fCtnMasterfields = '')*) then          // Modified by ESCRIOU 21/02/2013 10:14:04 : ajout de cette condition
                    QLocate := self.QueryLocate;

                    NoError := true;
                    Tentative := 2;
                    repeat
                      try
                        sqlEvent := FOnSQLSelectWhere;
                        try
                          FOnSQLSelectWhere := nil;
                          TransferMasterToParams (FCtnMaster,Self);
                        finally
                          FOnSQLSelectWhere := sqlEvent;
                        end;
                        CreateUpdateSQL ([usInserted,usModified]);
                        self.Active := true;
                      except
{$ifdef UseFIBFibPlus}
                        on E : ECtnDatabaseReinitialized do
                          NoError := false
{$endif}
                      end;

                      dec (Tentative);
                    until noError or (Tentative = 0);
                    if model.RecordCount <> 0 then
                       begin
                         model.First;
                         model.Edit;
                       end
                     else
                       begin
                         model.Append;
                       end;
                    TransferToTable;
                    Post;
                    StoreExtendedAttributesValue;

                    if ApplyUpdatesObject then
                       OldModified := false
                     else
                       OldModified := true;

//                    StoreExtendedAttributesValue;

                    if QLocate then
                       begin
                         self.QueryUnPrepare;
                         self.QueryPrepare (CtnMasterSource);
                       end;
                  end;
          end;
     end;

  if ReadWriteChild then
     begin
       if Assigned (FObjectList) then
          FObjectList.Store;

       if Assigned (FObjectNodes) then
          FObjectNodes.StoreNodes;
     end;
{$ifdef UseFIBFibPlus}
  CommitObject;
{$endif}
  self.Modified := OldModified;
  Active := OldActive;
{$endif}
end;

procedure TCustomCtnObject.Store (attributs : array of string);
begin
  ResetDBFieldInfo(dbftInput);
  SetDBFieldInfo (attributs,dbftInputOutput);
  Store;
  SetDBFieldInfo (attributs,dbftInput);
  ResetDBFieldInfo(dbftInputOutput);
end;

procedure TCustomCtnObject.Store;
var
  SaveCursor: TCursor;
  ChangeCursor : boolean;

const
  WaitCursor: TCursor = crSQLWait;

begin
  ChangeCursor := false;

{$ifdef fmx}
       if Application.MainForm <> nil then
          SaveCursor := Application.MainForm.Cursor;
{$else}
       SaveCursor := Screen.Cursor;
{$endif}

  if GetMasterObject = self then
     begin
       if UseSoapAccess then
{$ifdef fmx}
          if Application.MainForm <> nil then
             Application.MainForm.Cursor := crCursorSoap
{$else}
           Screen.Cursor := crCursorSoap
{$endif}
         else
{$ifdef fmx}
           if Application.MainForm <> nil then
              Application.MainForm.Cursor := WaitCursor;
{$else}
           Screen.Cursor := WaitCursor;
{$endif}
       ChangeCursor := true;
     end;
  try
{$ifndef Android}
     if UseSoapAccess then
        StoreWithSoap
     else
{$else}
{$endif}
       InternalStore;

       doAfterStore;


  finally
    if ChangeCursor then
{$ifdef fmx}
       if Application.MainForm <> nil then
          Application.MainForm.Cursor := SaveCursor;
{$else}
       Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

procedure TCustomCtnObject.StoreCurrent;
var
  OldValue : boolean;
begin
  OldValue := ReadWriteChild;
  ReadWriteChild := false;
  Store;
  ReadWriteChild := OldValue;
end;

procedure TCustomCtnObject.Suppress (value : TCustomCtnObject);
begin
  if Assigned (CtnList) then
     CtnList.Suppress (Value);
end;

procedure TCustomCtnObject.LSuppress;
begin
  if Assigned (CtnList) then
     CtnList.Suppress (self);
end;

procedure TCustomCtnObject.InternalSuppress;
var
  OldActive : boolean;
  QLocate : boolean;

begin
{$ifndef UseSoapOnly}
  OldActive := Active;
  try
  if ReadWriteChild and (not ReadOnlyChild) then
     begin
       if Assigned (FObjectList) then
          with FObjectList do
            InternalSuppressAll;

       if Assigned (FObjectNodes) then
          with FObjectNodes do
            InternalSuppressNodes;
     end;
  except
  end;

  if ReadWrite and not (ReadOnly) then
     begin
{$ifdef UseFIBFibPlus}
       if Model<> nil then
       if Model.isDatasetQuery then
{$endif}
          begin
            StartTransactionObject;
            Active := false;
            if QueryForLocate then
               QueryUnPrepare;

//            if isEqualMasterField(CreateCtnMasterFields,fCtnMasterfields) or (fCtnMasterfields = '') then          // Modified by ESCRIOU 21/02/2013 10:14:04 : ajout de cette condition
              QLocate := QueryLocate;

            CreateUpdateSQL ([usDeleted]);

//HE            TransferToParams;
            TransferMasterToParams (FCtnMaster,Self);

            with Model do
            begin
{$ifdef UseFIBFibPlus}
              Model.MasterSource := nil;  // FibPlus

{$endif}
              self.Active := true;
              if RecordCount = 1 then
                 begin
                   Model.Delete;
                   ClearContent;
                   ApplyUpdatesObject;
                 end;
              if CtnSession = nil then
                 self.Active := OldActive
               else
                self.Model.CommitRetainingObject;

            end;
            if QLocate then
               self.QueryUnPrepare;
          end
         else
       if Model = nil then
          begin
            if Assigned (CtnParentList) then
               if Assigned (CtnParentList.CtnDetail) then
                  CtnParentList.ctnDetail.Suppress;
          end;
     end;
{$ifdef UseFIBFibPlus}
  CommitObject;
{$endif}
  try
    Refresh;
  except
  end;
{$endif}
end;

procedure TCustomCtnObject.Suppress;
begin
{$ifndef Android}
  if UseSoapAccess then
     begin
       Modified := True;
       SuppressWithSoap;
     end
   else
{$else}
{$endif}
     InternalSuppress;
end;

function TCustomCtnObject.AttributeByName (const AName : string) : TAttribute;
begin
  Result := Attributes.ItemByName (AName);
end;

procedure TCustomCtnObject.SetDBFieldInfo (Attributs : array of string; Value : TDBFieldInfoType);
begin
  Attributes.SetDBFieldInfo (Attributs, Value);
  QueryUnPrepare;
end;

procedure TCustomCtnObject.ResetDBFieldInfo (Value : TDBFieldInfoType);
begin
  Attributes.ResetDBFieldInfo (Value);
  QueryUnPrepare;
end;

function TCustomCtnObject.AttributeByIndex (Index : integer) : TAttribute;
begin
  Result := Attributes[index];
end;

procedure TCustomCtnObject.RefreshCtnDatasetAttributes (force : boolean=false);
var
  OldActive : boolean;

begin
  if FCtnDatasetAttributes = nil then exit;

  if Assigned (CtnDataset) then
     begin
       OldActive := CtnDataset.Active;
       CtnDataset.Active := false;
       FCtnDatasetAttributes.Clear;
       FCtnDatasetAttributes.Reseted := true;
       CtnDataset.Active := OldActive;
     end
   else
// if force then
    begin
      FCtnDatasetAttributes.Clear;
      FCtnDatasetAttributes.Reseted := true;
    end;
end;

function TCustomCtnObject.GetCtnDatasetAttributesField (Value : TField) : TAttribute;
begin
  Result := nil;
  if not Assigned (FCtnDatasetAttributes) then exit;
  Result := FCtnDatasetAttributes.GetAttrFromField (value);
end;

function TCustomCtnObject.GetCtnDatasetAttributes : TCtnDatasetAttributesList;
var
  i : integer;
  ObjTmp : TCustomCtnObject;

begin
  try
    if (Assigned (FCtnDatasetAttributes)) then
       if (not FCtnDatasetAttributes.reseted) then
           begin
             Result := FCtnDatasetAttributes;
             exit;
           end;
  except
    FCtnDatasetAttributes := nil;
  end;

  if FCtnDatasetAttributes= nil then
     begin
       FCtnDatasetAttributes := TCtnDatasetAttributesList.Create (false,dupIgnore);
       FCtnDatasetAttributes.DestroyObjects := false;
     end;

  FCtnDatasetAttributes.FMasterOwner := self;
  Attributes.CopyTo (FCtnDatasetAttributes);
  if Assigned (FObjectNodes) then
     with FObjectNodes do
     for i := 0 to Count -1 do
     begin
       ObjTmp := ObjectItems [i];
       if ObjTmp.MergeToMaster then
          ObjTmp.Attributes.CopyTo (FCtnDatasetAttributes);
     end;
  Result := FCtnDatasetAttributes;
  Result.OrderDisplayOrderList;
  Result.Reseted := false;
end;

procedure TCustomCtnObject.Notification( AComponent : TComponent; Operation : TOperation );
begin
  inherited Notification( AComponent, Operation );
  if ( Operation = opRemove ) and ( AComponent = FModel ) then
      Model := nil
  else
  if (Operation = opRemove) and (AComponent = FCtnMaster) then
    FCtnMaster := nil
  else
  if (Operation = opRemove) and (AComponent = FCtnDataset) then
     begin
       SetBitValue (FctnProperties,FModified ,TCtnDataset (AComponent).Modified);
       SetBitValue (FctnProperties,FCtnDatasetModel ,false);
       FCtnDataset := nil;
     end
  else
  if (Operation = opRemove) and (AComponent = FCtnMasterSource) then
     CtnMasterSource := nil
  else
  if (Operation = opRemove) and (AComponent is TCustomCtnObject) and
     (TCustomCtnObject(AComponent).CtnMasterSource = self) then
     RemoveNode (TCustomCtnObject(AComponent));

  if ( Operation = opRemove ) then
     if Assigned (Attributes) then
        Attributes.Notification (AComponent,Operation);
end;

function TCustomCtnObject.GetCtnDataSet: TCustomCtnDataSet;
begin
  if not wBitIsSet (FCtnProperties,FCtnDatasetModel) then
     Result := FCtnDataset
   else
     Result := nil;
end;

procedure TCustomCtnObject.SetCtnDataSet (value: TCustomCtnDataSet);
var
  LastOpen : boolean;

begin
  LastOpen := false;
  if(FCtnDataSet <> value) then
     begin
       if Assigned (FCtnDataset) then
          begin
            LastOpen := FCtnDataset.Active;
            if FCtnDataset.Active then
               FCtnDataset.Active := false;
            FCtnDataset.FCtnObject := nil;
          end;

       FCtnDataSet := Value;
       SetBitValue (FctnProperties,FCtnDatasetModel ,false);
       if Assigned (FCtnDataset) then
          begin
            FCtnDataset.FCtnObject := self;
            FCtnDataset.Active := LastOpen;
          end;

       if Value <> nil then Value.FreeNotification (Self);
     end;
end;

function TCustomCtnObject.GetCtnDataSetModel: TCustomCtnDataSet;
begin
  Result := FCtnDataset
end;

procedure TCustomCtnObject.SetCtnDataSetModel(value: TCustomCtnDataSet);
begin
  if wBitIsSet (FCtnProperties,FCtnDatasetModel) then exit;
  FCtnDataset := value;
  if Assigned (FCtnDataset) then
     begin
       FCtnDataset.FCtnObject := nil;
       SetBitValue (FctnProperties,FCtnDatasetModel ,true);
     end;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TCustomCtnObject.GetActiveCtnDataSet : TCustomCtnDataset;
var
  i,j : Integer;
  o,o2 : TCustomCtnObject;

begin
  Result := nil ;//CtnDetail.CtnDataSet;
  if (Result = nil) and (CtnParentList <> nil) then
     for i := 0 to CtnParentList.Count-1 do
     begin
        if CtnParentList.CtnMaster <> nil then
           begin
             o := CtnParentList.CtnMaster.ObjectItems[i];
             Result := o.CtnDataSet;
           end;
       if Result <> nil then Exit;
     end
   else
  if (Result = nil) and (CtnMastersource <> nil) then
     if CtnMasterSource.CtnParentList <> nil then
         for i := 0 to CtnMasterSource.CtnParentList.Count-1 do
         begin
            if CtnMasterSource.CtnParentList.CtnMaster <> nil then
               begin
                 o := CtnMasterSource.CtnParentList.CtnMaster.ObjectItems[i];
                 o := o.CtnObjectByClassName (classname);
                 if o <> nil then
                    begin
                      Result := o.CtnDataSet;
                      if Result <> nil then Exit;
                       for j := 0 to o.CtnList.Count-1 do
                       begin
                         o2 := o.ObjectItems[j];
                         Result := o2.CtnDataSet;
                         if Result <> nil then Exit;
                       end;
                     end;
               end;
           if Result <> nil then Exit;
         end;
end;

procedure TCustomCtnObject.ActiveCtnDatasetModel;
var
  LastOpen : boolean;

begin
  if not wBitIsSet (FCtnProperties,FCtnDatasetModel) then exit;
  if not Assigned (FCtnDataset) then exit;
  LastOpen := false;
  if (FCtnDataSet.FCtnObject <> self) then
     begin
       LastOpen := FCtnDataset.Active;
       if FCtnDataset.State in [dsInsert,dsEdit] then
          FCtnDataset.Post;

       FCtnDataset.Active := false;
       if Assigned (FCtnDataset.FCtnObject) then
          FCtnDataset.FCtnObject.SetCtnDataSetModel (FCtnDataset);
       FCtnDataset.FCtnObject := self;
     end;

   SetBitValue (FctnProperties,FCtnDatasetModel ,false);
   FCtnDataset.Active := LastOpen;
end;

procedure TCustomCtnObject.DeActiveCtnDatasetModel;
begin
  SetCtnDataSetModel(FCtnDataset);
end;

function TCustomCtnObject.GetMasterSource: TIBCtnDataSource;
begin
  Result := nil;
{$ifndef UseSoapOnly}
  if Assigned (FModel) then
{$ifdef UseFIBFibPlus}
     Result := FModel.MasterSource;
{$endif}
{$endif}
end;

procedure TCustomCtnObject.SetMasterSource(Value: TIBCtnDataSource);
begin
{$ifndef UseSoapOnly}
  if Assigned (FModel) then
{$ifdef UseFIBFibPlus}
     fModel.MasterSource := value;
{$endif}
{$endif}
end;

function TCustomCtnObject.GetCtnMasterSource: TCustomCtnObject;
begin
  Result := FCtnMasterSource;
end;

function TCustomCtnObject.GetTableName2: string;
var
  c : TRttiContext;
  t : TRttiType;
  a : TCustomAttribute;

begin
  c := TRttiContext.Create;
  try
    t := c.GetType(Self.ClassType);
    for a in  t.GetAttributes do
    begin
      if a is Table then
         Result := ((a as Table).TableName);
    end;
  finally
    c.Free
  end;
  Result := '';
end;

function TCustomCtnObject.GetTableName: string;
begin
  Result := '';
end;

function TCustomCtnObject.GetTablePrefix: string;
begin
  Result := '';
end;

function TCustomCtnObject.GetAliasDatabase: string;
begin
  Result := FAliasDatabase;
end;

procedure TCustomCtnObject.SetAliasDatabase (value: string);
begin
  FAliasDatabase := value;
end;

function TCustomCtnObject.InternalGetAliasDatabase: string;
begin
  Result := GetAliasDatabase+IpSession;
end;

function TCustomCtnObject.IPSession: string;
var
  S : string;

begin
  S := '';
  if Assigned (FOnGetIPSession) then
     FOnGetIPSession (self,s);
  if S <> '' then
     S := '/'+S;
  Result := S;
end;

function TCustomCtnObject.CreateSQLUpdate : string;
var
  i : integer;
  S : string;
  AttrName : string;
  Attr : TAttribute;

begin
  Result := 'update '+TableName+' set ';
  S := '';
  for i := 0 to Attributes.Count-1 do
  begin
    Attr := Attributes [i];
    if Attr.Modified and
       (Attr.DBFieldinfo in [dbftOutput,dbftInputOutput]) and
       (Attr.FieldInfo.DatabaseAccess)  then
       begin
         AttrName := Attr.Name;
         if S <> '' then
            S := S+','+AttrName+'=:new_'+AttrName
          else
            S := AttrName+'=:new_'+AttrName;
       end;
  end;
  Result := Result+s+' where ';
  for i := 0 to KeyFieldCount-1 do
  begin
    Attr := Attributes [i];
    AttrName := Attr.Name;
    if (Attr.FieldInfo.DatabaseAccess)  then
       begin
          if i = KeyFieldCount-1 then
             Result := Result+AttrName+'=:OLD_'+AttrName
           else
             Result := Result+AttrName+'=:OLD_'+AttrName+' and ';
       end;
  end;
end;

function TCustomCtnObject.CreateSQLDelete : string;
var
  i : integer;
  AttrName : string;
  Attr : TAttribute;

begin
  Result :='delete from '+TableName+' where ';
  for i := 0 to KeyFieldCount-1 do
  begin
    Attr := Attributes [i];
    AttrName := Attr.Name;
    if (Attr.FieldInfo.DatabaseAccess)  then
       begin
          if i = KeyFieldCount-1 then
             Result := Result+AttrName+'=:OLD_'+AttrName
           else
             Result := Result+AttrName+'=:OLD_'+AttrName+' and ';
       end;
    end;
end;

function TCustomCtnObject.CreateSQLInsert : string;
var
  S : string;
  i : integer;
  Attr : TAttribute;

begin
  Result := 'Insert into '+TableName;
  S := '';
  for i := 0 to Attributes.Count-1 do
  begin
    Attr := Attributes[i];
    if Attr.Modified and
       (Attr.DBFieldinfo in [dbftOutput,dbftInputOutput])
       and (Attr.FieldInfo.DatabaseAccess)  then
       begin
         if S = '' then
            S := ' ('+Attr.Name
          else
            S := S+','+Attr.Name;
       end;
  end;
  Result := Result+S+') values ';
  S := '';
  for i := 0 to Attributes.Count-1 do
  begin
    Attr := Attributes[i];
    if Attr.Modified and
       (Attr.DBFieldinfo in [dbftOutput,dbftInputOutput])
       and (Attr.FieldInfo.DatabaseAccess)  then
       begin
         if S = '' then
            S := '('+':new_'+Attr.Name
          else
            S := S+','+':new_'+Attr.Name;
       end;
  end;
  Result := Result+S+')';
end;

function TCustomCtnObject.CreateSQLUpdateOrInsert : string;
var
  S : string;
  i : integer;
  Attr : TAttribute;
  AttrName : string;

begin
  Result := 'update or Insert into '+TableName;
  S := '';
  for i := 0 to Attributes.Count-1 do
  begin
    Attr := Attributes[i];
    if Attr.Modified and
       (Attr.DBFieldinfo in [dbftOutput,dbftInputOutput])
       and (Attr.FieldInfo.DatabaseAccess)  then
       begin
         if S = '' then
            S := ' ('+Attr.Name
          else
            S := S+','+Attr.Name;
       end;
  end;
  Result := Result+S+') values ';
  S := '';
  for i := 0 to Attributes.Count-1 do
  begin
    Attr := Attributes[i];
    if Attr.Modified and
       (Attr.DBFieldinfo in [dbftOutput,dbftInputOutput])
       and (Attr.FieldInfo.DatabaseAccess)  then
       begin
         if S = '' then
            S := '('+':new_'+Attr.Name
          else
            S := S+','+':new_'+Attr.Name;
       end;
  end;
  Result := Result+S+')';

  Result := Result+' matching ( ';
  for i := 0 to KeyFieldCount-1 do
  begin
    Attr := Attributes [i];
    AttrName := Attr.Name;
    if (Attr.FieldInfo.DatabaseAccess)  then
       begin
          if i = KeyFieldCount-1 then
             Result := Result+Attr.Name
           else
             Result := Result+Attr.Name+' , ';
       end;
  end;
  Result := Result+')';
end;

procedure TCustomCtnObject.CreateUpdateSQL (mode : TUpdateStatusSet; force : Boolean=false);
//  TUpdateStatus = (usUnmodified, usModified, usInserted, usDeleted);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not (Model.isDatasetQuery) then exit;
{$endif}

  if usInserted in Mode then
{$ifdef UseFIBFibPlus}
     if (Model.InsertSQL.Count = 0) or force then
{$endif}
     begin
{$ifdef UseFIBFibPlus}
       Model.InsertSQL.Text  := CreateSQLInsert;
{$endif}
     end;

  if usDeleted in Mode then
{$ifdef UseFIBFibPlus}
     if (Model.DeleteSQL.Count = 0) or force then
{$endif}
     begin
{$ifdef UseFIBFibPlus}
       Model.DeleteSQL.Text := CreateSQLDelete;
{$endif}
     end;

  if usModified in Mode then
{$ifdef UseFIBFibPlus}
     if (Model.UpdateSQL.Count = 0) or force then
{$endif}
     begin
{$ifdef UseFIBFibPlus}
       Model.UpdateSQL.Text := CreateSQLUpdate;
{$endif}
     end;
{$endif}
end;

procedure TCustomCtnObject.QueryUnPrepare;
begin
  if Model <> nil then
     Model.QueryUnPrepare;
end;

procedure TCustomCtnObject.CreateSQLDefaultParams;
begin
  if model <> nil then
     model.CreateSQLDefaultParams;
end;

function TCustomCtnObject.InternalDatasetLocate(const KeyFields: string; const KeyValues: Variant; Options: TLocateOptions): Boolean;
begin
  result := false;
  try
    if not Model.active then
       Model.Open;//13.08.2012
    Result := Model.Locate (KeyFields,KeyValues,Options);
  except
  end;
end;

function TCustomCtnObject.InternalLocateUpdate(const KeyFields: string; const KeyValues: Variant; doStore : boolean): Boolean;
var
  fl: TStringList;
  val: Variant;
  i, fld_cnt: Integer;
  Attr : TAttribute;
  OldMasterFields : string;
  oldModified : boolean;
  oldLinkFieldByName : Boolean;
  oldKeyFieldCount : integer;

begin
  result := False;
  fl := TStringList.Create;
  OldMasterFields := FCtnMasterfields;
  oldLinkFieldByName := LinkFieldbyName;
  oldKeyFieldCount := KeyFieldCount;
  try
    GetDelimitedText (fl, KeyFields);
    fld_cnt := fl.Count;
    if fl.count = 0 then exit;
    KeyFieldCount := fld_Cnt;

		CtnMasterFields := KeyFields;
  	LinkFieldByName := true;

    // affecte les valeurs du tableau aux attributs de l'objets
    i := 0;
    result := True;
    while (result and (i < fld_cnt)) do
    begin
      case vartype(KeyValues) of
       varSmallint,
       varInteger,
       varSingle,
       varDouble,
       varCurrency,
       varDate,
       varBoolean,
       varByte,
       varString :
         val := KeyValues;
       varEmpty,varNull :
         val := variants.null
       else
         val := KeyValues[i];
      end;

      result := not (VarIsNull(val));

      if result then
         begin
           Attr := Attributes.ItemByName (fl[i]);
           if Attr <> nil then
              Attr.AsVariant := Val;
         end;
      inc (i);
    end;

    // met les attributs dans l'ordre des clés
    i := 0;
    while (i < fld_cnt) do
    begin
      Attr := Attributes.ItemByName (fl[i]);
      if Attr <> nil then
         begin
           Attributes.Move (Attributes.IndexOfObject (Attr),i);
         end;
      inc (i);
    end;

    Modified := true;

    QueryUnPrepare;
    if DoStore then
       begin
         oldModified := Modified;
         if Modified then
            Attributes.DestroyDbFields;
         InternalStore;
         if oldModified then
            Attributes.DestroyDbFields;
       end
     else
       begin
         Load;
         Result := LoadResult;
       end;
  finally
    QueryUnPrepare;
    // restaurer la propriété CtnMasterfields
    FCtnMasterfields := OldMasterFields;
  	LinkFieldByName := oldLinkFieldByName;
    KeyFieldCount := oldKeyFieldCount;
    // restaurer l'ordre des attributs
    Attributes.OrderPositionList;
    fl.Free;
  end;
end;

procedure TCustomCtnObject.ResetKeyFields (Keyfields : String = '');
var
  fl: TStringList;
  i, fld_cnt: Integer;
  Attr : TAttribute;
  s : string;

begin
  if keyfields = '' then
     s := ctnMasterfields
   else
     s := keyfields;

  fl := TStringList.Create;
  try
    GetDelimitedText (fl, s);
    fld_cnt := fl.Count;
    if fl.count = 0 then exit;

    CtnMasterFields := s;
    KeyFieldCount := fl.count;
    i := 0;
    while ((i < fld_cnt)) do
    begin
      Attr := Attributes.ItemByName (fl[i]);
      if Attr <> nil then
         begin
           SetFieldPosition (fl[i],i);
           Attributes.Move (Attributes.IndexOfObject (Attr),i);
         end;
      inc (i);
    end;

    QueryUnPrepare;
    Attributes.DestroyDbFields;

  finally
    fl.Free;
  end;
end;

function TCustomCtnObject.Locate(const KeyFields: string; const KeyValues: Variant): Boolean;
begin
  DisableControls;
  try
{$ifndef Android}
    if UseSoapAccess then
       result := LocateWithSoap(KeyFields,KeyValues)
     else
{$else}
{$endif}
       result := InternalLocateUpdate(KeyFields, KeyValues,false);
  finally
    EnableControls;
  end;
end;

function TCustomCtnObject.Locate(const KeyFields: string): Boolean;
begin
  result := locate (KeyFields,variants.null);
end;

function TCustomCtnObject.Store(const KeyFields: string; const KeyValues: Variant): Boolean;
begin
  DisableControls;
  try
    result := InternalLocateUpdate(KeyFields, KeyValues,true);
  finally
    EnableControls;
  end;
end;

function TCustomCtnObject.Store(const KeyFields: string): Boolean;
begin
  DisableControls;
  try
    result := InternalLocateUpdate(KeyFields, variants.null,true);
  finally
    EnableControls;
  end;
end;

function TCustomCtnObject.InternalCreateSQLSelectWhere  (callEvent : boolean= true) : String;
var
  i : integer;
  Attr : TAttribute;

begin
(*
  try
    Result := ' where (';
    for i := 0 to KeyFieldCount-1 do
    begin
      Attr := Attributes [i];
      if (Attr.FieldInfo.DatabaseAccess)  then
         if i = KeyFieldCount-1 then
            Result := Result +' '+Attr.Name+'=:'+Attr.Name
          else
            Result := Result + ' '+Attr.Name+'=:'+Attr.Name+' and';
    end;
    Result := Result+')';

    if CallEvent and Assigned (FOnSQLSelectWhere) then
       begin
         FOnSQLSelectWhere (self,Result);
       end;
  finally
  end;
*)
end;

function TCustomCtnObject.CreateLocateSQLSelect : string;
begin
  if model <> nil then
     Result := Model.CreateLocateSQLSelect;
//  Result := CreateSQLSelect+InternalCreateSQLSelectWhere(false);
end;

function TCustomCtnObject.QueryLocate : boolean;
var
  OldTrans : boolean;

begin
  Result := false;
  if self.TableName = '' then exit;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Model.isDatasetQuery then
     with Model do
     begin
//       if (SelectSQL.Count > 0) and (Params.Count = KeyFieldCount) then exit;
       if not ((CtnParentList <> nil) or (ParamsCount = KeyFieldCount))then
          if (SelectSQL.Count > 0) and (ParamsCount = GetKeyFieldCountFromCtnMasterFields) then exit;

       self.QueryUnPrepare;
       OldTrans := Model.TransactionActive;
       Model.TransactionActive := True;
       SelectSQL.Text := self.CreateLocateSQLSelect;
       if not Oldtrans then
          Model.TransactionCommit;
     end;
{$endif}
{$endif}
  Result := true
end;

function TCustomCtnObject.QueryForLocate : boolean;
begin
  Result := false;
end;

function TCustomCtnObject.CreateSQLOrderBy : string;
begin
  if model <> nil then
     Result := model.CreateSQLOrderBy;

(*
  if SQLOrderByStatement <> '' then
     Result := ' order by '+SQLOrderByStatement
   else
     Result := '';
*)
end;

function TCustomCtnObject.CreateSQLSelect : string;
begin
  if model <> nil then
     Result := model.CreateSQLSelect;
(*
  Result := 'select distinct '+Attributes.SelectColumns (GetTablePrefix<>'')+
            ' from '+self.TableName+' '+copy (TablePrefix,1,length(TablePrefix)-1)+' ';
*)
end;

function TCustomCtnObject.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
var
  i : integer;
  L : TStringList;
  FMasterFields : string;
  Attr : TAttribute;
  SParam : string;
  UseDatasource : boolean;
  s1,S2 : string;
  fPrefix : String;

begin
  Result := '';
  if model <> nil then
     Result := model.CreateSQLSelectWhere (aCtnMasterSource);

(*
  FMasterFields := CtnMasterFields;
  if ((not Assigned (ACtnMasterSource)) and (FMasterFields = '')) then
     FMasterFields := CreateCtnMasterFields;
  L := nil;
  UseDatasource := true;
  // Restaure les laisons existantes
  if FMasterFields <> '' then
     try
       fPrefix := GetTablePrefix;

       L := TStringList.Create;
       GetDelimitedText (L,FMasterFields);
       if (L.Count > 0) then
          begin
            Result :=' where (';
{$ifdef UseFIBFibPlus}
            for i := 0 to L.Count-1 do
            begin
// Modif 05/08/2005
              s1 := leftPart(l[i]);
              s2 := rightPart(l[i]);
              if s2 = '' then
                 s2 := s1;
              if LinkFieldByName then
                 Attr := Attributes.ItemByName (s2)
               else
                Attr := Attributes [i];

              if attr = nil then
                Attr := Attributes [i];
// fin modif
             if (Attr.FieldInfo.DatabaseAccess)  then
                begin
                  if UseDatasource then
                     SParam := s1
                   else
                     begin
                       if LinkFieldByName then
                          sParam := s1
                        else
                          SParam := Attr.Name;
                     end;

                  if i = L.Count-1 then
                     Result := Result+fPrefix+Attr.Name+'=:'+SParam
                   else
                     Result := Result+fPrefix+Attr.Name+'=:'+SParam+' and ';
                end;
            end;
          end;
    Result := Result+')';

    if Assigned (FOnSQLSelectWhere) then
       begin
         FOnSQLSelectWhere (self,Result);
       end;

{$endif}
     finally
       L.free;
     end;
*)
end;

procedure TCustomCtnObject.AddSQLParam (AParamName : String; aParamIndex : integer=-1);
var
  idx : Integer;

begin
  if Model <> nil then
     model.AddSQLParam (aParamName,aParamIndex);

(*
  if Model = nil then Exit;
{$ifdef UseFIBFibPlus}
{$ifdef UseFIB}
  if aParamIndex >-1 then
     idx := aParamIndex
   else
     idx :=Model.ParamsCount+1;

  Model.AddParam(AParamName,idx);

{$endif}
{$endif}
*)
end;

procedure TCustomCtnObject.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
var
  i : integer;
  L : TStringList;
  FMasterFields : string;
  s1,s2 : string;

begin
{$ifndef UseSoapOnly}
  FMasterFields := CtnMasterFields;
  if (not Assigned (ACtnMasterSource)) and (FMasterFields = '') then
     FMasterFields := CreateCtnMasterFields;
  L := nil;

  // Restaure les laisons existantes
  if FMasterFields <> '' then
     try
       L := TStringList.Create;
       GetDelimitedText (L,FMasterFields);
       if (L.Count > 0) then
          begin
{$ifdef UseFIBFibPlus}
            {Préparation des paramètres}
            Model.ParamsCount := L.Count;

            for i := 0 to L.Count-1 do
            begin
              s1 := leftPart(l[i]);
              s2 := rightPart(l[i]);
              if s2 = '' then
                 s2 := s1;
{$ifdef UseFIB}
               Model.AddParam(s2,i);
{$endif}
            end;
          end;
{$endif}
     finally
       L.free;
     end;
{$endif}
end;

procedure TCustomCtnObject.QueryPrepare(ACtnMasterSource: TCustomCtnObject);
var
  oldTrans : boolean;

begin
  if self.TableName = '' then exit;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Model.isDatasetQuery then
//     with Model do
     begin
(*
       if Assigned (FOnSQLSelectWhere) then
          SelectSQL.Clear;
*)
       if model.SelectSQL.Count > 0 then exit;

       if getTransaction = nil then exit;

       oldTrans := Model.TransactionActive;
       Model.TransactionActive := true;
       Close;

       model.SelectSQl.Text := self.CreateSQLSelect + self.CreateSQLSelectWhere (ACtnMasterSource) + self.CreateSQLOrderBy;
       try
{$ifdef InternalCreateQuery}
          InternalPrepare;
{$endif}
       except
         model.SelectSQL.Clear;
       end;
       if not Oldtrans then
          Model.TransactionCommit;
     end;
{$endif}
{$endif}
end;

procedure TCustomCtnObject.SetCtnMasterSource(Value: TCustomCtnObject);
var
  DS : TIBCtnDatasource;
  S : string;
  OldCtnMS : TCustomCtnObject;

begin
  if Value = self then exit;
  if Value <> FCtnMasterSource then
     begin
       DS := nil;
       S := '';
       if Assigned (Value) then
          begin
            if Assigned (Value.fModel) then
               DS := Value.Datasource;
            S := Value.CreateCtnMasterFields;
          end;

       if not Assigned (CtnParentList) then
          CtnMaster := Value
        else
          CtnMaster := nil;

       OldCtnMS := FCtnMasterSource;
       FCtnMasterSource := Value;

       if not Assigned (Value) then
          CtnMasterFields := '';

{$ifndef UseSoapOnly}
       if Assigned (FModel) then
          begin
{$ifdef UseFIBFibPlus}
            Model.MasterSource := DS;
            if CtnMasterFields = '' then
               CtnMasterFields := S;
{$endif}
          end
        else
{$endif}
          begin
            if CtnMasterFields = '' then
               CtnMasterFields := S;
          end;

       if Assigned (Value) then Value.FreeNotification (self);
       CtnLinkChange;

       if GetMergeToMaster then
          begin
            if Assigned (OldCtnMS) then
               OldCtnMS.RefreshCtnDatasetAttributes;
            if Assigned (FCtnMasterSource) then
               FCtnMasterSource.RefreshCtnDatasetAttributes;
          end;
     end;
end;

function TCustomCtnObject.GetDataSource: TIBCtnDataSource;
begin
  Result := nil;
  if not Assigned (FModel) then exit;
  Result := Model.MasterSource;
end;

function TCustomCtnObject.GetEnumerator: TCtnObjectEnumerator;
begin
  Result := TCtnObjectEnumerator.Create(self.fObjectList);
end;

function TCustomCtnObject.CreateCtnMasterFields: string;
begin
  Result := '';
  if KeyFieldCount <> 0 then
     Result := GetKeyFieldDef;
end;

procedure TCustomCtnObject.FillCtnMasterFields(ACtnMasterSource,ACtnDetail : TCustomCtnObject);
var
  i : integer;
  L : TStringList;
  Attr : TAttribute;
  S : TcustomCtnObject;
  C : TCustomCtnObject;
  OldKeyFieldCount : integer;
  OldModified : boolean;
  s1,s2 : string;

begin
  L := nil;

  if ACtnMasterSource = nil then
     S := CtnMasterSource
   else
     S := ACtnMasterSource;

  if S = nil then exit;

  if ACtnDetail = nil then
     C := self
   else
     C := ACtnDetail;

  if S.ValueCtnMasterFieldsNull then
     S.FillCtnMasterFields(S.CtnMasterSource,S);

  OldKeyFieldCount := C.KeyFieldCount;
  OldModified := self.modified;
  try
  if (C.CtnMasterFields <> '') then
     begin
       if (S <> nil) then
          try
            L := TStringList.Create;
            GetDelimitedText (L,C.CtnMasterFields);
            if L.Count > 0 then
               begin
                 for i := 0 to L.Count-1 do
                 begin
// Modification du 05/08/2005
//                   Attr := C.Attributes.Fields[i];
                   s1 := LeftPart(l[i]);
                   s2 := RightPart(l[i]);
                   if s2 = '' then
                      s2 := s1;
                   if c.LinkFieldbyName then
                      Attr := c.Attributes.ItemByName (s2)
                    else
                      Attr := C.Attributes.Fields[i];

                   if not Assigned (Attr) then
                      Attr := C.Attributes.Fields[i];
                   if Assigned (Attr) then
                      begin
                        Attr.CopyContentFrom (S.Attributes.ItemByName (s1))
                     end;
// fin modification
                 end;
//              if ChangeKeyFieldCount then
                   C.FKeyFieldCount := L.Count;
               end;
          finally
            L.Free;
            C.FKeyFieldCount := OldKeyFieldCount
          end;
     end
   else
     if (S <> nil) then
        begin
          for i := 0 to S.KeyFieldCount-1 do
          begin
            Attr := C.Attributes.Fields[i];
            if Assigned (Attr) then
               begin
                 if C.LinkFieldByName then
                    Attr.CopyContentFrom (S.Attributes.ItemByName (Attr.Name))
                  else
                    Attr.CopyContentFrom (S.Attributes.Fields[i]);
               end;
          end;
        end;
   finally
     self.Modified := Oldmodified;
   end;
end;

function TCustomCtnObject.ValueCtnMasterFieldsNull : boolean;
var
  i : integer;
  L : TStringList;
  Attr : TAttribute;

begin
  Result := false;
  L := nil;
  if (CtnMasterFields <> '')  then
     begin
       try
         L := TStringList.create;
         GetDelimitedText (L,CtnMasterFields);
         if L.Count > 0 then
            begin
              for i := 0 to L.Count-1 do
              begin
                Attr := Attributes.Fields[i];
                if Assigned (Attr) then
                   if Attr.isNull then
                      begin
                        Result := true;
                        Break;
                      end;
              end;
            end;
       finally
         L.Free;
       end;
     end
   else
     begin
       for i := 0 to KeyFieldCount-1 do
       begin
         Attr := Attributes[i];
         if Assigned (Attr) then
            if Attr.isNull then
               begin
                 Result := true;
                 Break;
               end;
       end;
     end;
end;

function TCustomCtnObject.GetKeyFieldCountFromCtnMasterFields : integer;
var
  L : TStringList;

begin
  Result := fKeyFieldCount;

  if not LinkFieldbyName then Exit;

  if (CtnMasterFields <> '')  then
     begin
       L := TStringList.create;
       try
         GetDelimitedText (L,CtnMasterFields);
         Result := L.Count;
       finally
         L.Free;
       end;
     end
end;


procedure TCustomCtnObject.FillCtnMasterFieldsValueToAll;
begin
  if Assigned (FObjectNodes) then
     FObjectNodes.FillCtnMasterFieldsValueToAll;
  if Assigned (FObjectList) then
     begin
       if Assigned (FObjectList.FDetail) then
          FObjectList.FDetail.FillCtnMasterFieldsToChild (self);
       FObjectList.FillCtnMasterFieldsValueToAll;
     end;
end;

procedure TCustomCtnObject.FillCtnMasterFieldsToChild(SourceCtnDetail : TCustomCtnObject);
var
  i : integer;
  Attr : TAttribute;
  S : TCustomCtnObject;
  C : TCustomCtnObject;

begin
  if SourceCtnDetail = nil then exit;
  S := SourceCtnDetail;
  C := self;

  if S.ValueCtnMasterFieldsNull then
     S.FillCtnMasterFields(S.CtnMasterSource,S);

  FillCtnMasterFields(s,self);

(*
)  for i := 0 to S.KeyFieldCount-1 do
  begin
    Attr := C.Attributes[i];
    if Assigned (Attr) then
       begin
         if C.LinkFieldByName then
            Attr.CopyContentFrom (S.Attributes.ItemByName (Attr.Name))
          else
            Attr.CopyContentFrom (S.Attributes.Fields[i]);
       end;
  end;
*)
end;

procedure TCustomCtnObject.GetFieldNames (List: TStrings);
begin
  Attributes.GetFieldNames (List);
end;

function TCustomCtnObject.GetMasterFields: string;
begin
  Result := FCtnMasterfields;
end;


procedure TCustomCtnObject.SetMasterFields(const Value: string);
begin
  if Value = GetMasterFields then exit;
  if Assigned (FModel) then
     begin
{$ifndef UseSoapOnly}
       if not isEqualMasterField (FCtnMasterfields,Value) and
         (Value <> '') then
         QueryUnPrepare;
       FCtnMasterfields := Value;
       QueryPrepare (CtnMasterSource);
{$endif}
     end
   else
    FCtnMasterfields := Value;
end;

procedure TCustomCtnObject.SetModel(value: TCtnModel);
begin
  if FModel <> Value then
     begin
       FModel := value;
       if Value <> nil then Value.FreeNotification(Self);
     end;
end;

function TCustomCtnObject.GetModel: TCtnModel;
begin
  Result := FModel;
end;

procedure TCustomCtnObject.SetModelActive (value : boolean);
begin
  if Assigned (FModel) then
     begin
       if CtnSession = nil then
          if not FModel.DatabaseConnected then Exit;
       if value then
          begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
            if CtnSession <> nil then
               CtnSession.ConnectQuery(Model.Dataset,self.AliasDatabase,true);
             Model.TransactionActive := true;
{$endif}
{$endif}
            FModel.Active := value;
          end
        else
          begin
            FModel.Active := value;
            Attributes.DestroyDbFields;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
            if CtnSession <> nil then
               CtnSession.DisconnectQuery (Model.Dataset,true);
{$endif}
{$endif}
          end;
     end;
end;

function TCustomCtnObject.GetModelActive : boolean;
begin
  if Assigned (FModel) then
     begin
       Result := FModel.Active;
     end
   else
     Result := true;
end;

function TCustomCtnObject.GetActive : boolean;
begin
  Result := wBitIsSet (FCtnProperties,FActive);
end;

procedure TCustomCtnObject.SetActive (value : boolean);
var
  oldActive : boolean;

begin
  oldActive := wBitIsSet (FCtnProperties,FActive);
  if (wBitIsSet (FCtnProperties,FActive) = value) and (ModelActive = Value) then exit;
  SetBitValue (FCtnProperties,FActive,value);

  if Value then
     begin
       try
         if Assigned (Model) then
            begin
              QueryPrepare (CtnMasterSource);
              SetupFields;
              ModelActive := Value;
            end;
       except
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
         on E : ECtnDatabaseReInitialized do
          raise
        else
{$endif}
{$endif}
         ClearBit (FCtnProperties,FActive);
       end;
     end
   else
     begin
       if Assigned (Model) then
          begin
            if Assigned (CtnParentList) then
               begin
               if (oldActive = value) and (not value) and (CtnParentList.FStoreSetOfRecord) then
// Laisse le dataset ouvert !
                 else

// !!                 if not CtnParentList.FStoreSetOfRecord then
                    ModelActive := Value;
               end
             else
               ModelActive := Value;
          end;
     end;
end;

procedure TCustomCtnObject.DoBeforeLoadList;
begin
  if Assigned (FOnBeforeLoadList) then
     FOnBeforeLoadList (self,CtnParentList);
end;

procedure TCustomCtnObject.DoBeforeStoreList;
begin
  if Assigned (FOnBeforeStoreList) then
     FOnBeforeStoreList (self,CtnParentList);
end;

procedure TCustomCtnObject.DoAfterLoadList;
begin
  if Assigned (FOnAfterLoadList) then
     FOnAfterLoadList (self,CtnParentList);
end;

procedure TCustomCtnObject.DoAfterCreateObject;
begin
  if Assigned (FOnAfterCreateObject) then
     FOnAfterCreateobject (self);
end;

procedure TCustomCtnObject.DoOnModify;
var
  Status : byte;

begin
  if Assigned (FOnModify) then
     begin
       Status := 0;
       if Modified then
          Status := 1;
       FOnModify (self,Status);
     end;
end;

procedure TCustomCtnObject.DoAfterStoreList;
begin
  if Assigned (FOnAfterStoreList) then
     FOnAfterStoreList (self,CtnParentList);
end;

procedure TCustomCtnObject.DoAfterLoad;
begin
  if Assigned (FOnAfterLoad) then
     FOnAfterLoad (self);
end;

procedure TCustomCtnObject.DoAfterStore;
begin
  if Assigned (FOnAfterStore) then
     FOnAfterStore (self);
end;

{*************************************************************************
                          TAttribute methods
**************************************************************************}

constructor TAttribute.Create(AOwner : TCustomCtnObject);
begin
  inherited Create;
  FOwner := AOwner;
  FDBFieldInfo := dbftInputOutput;
end;

destructor TAttribute.Destroy;
begin
  case RealType of
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRMemo,
    fldRXML,fldRHTML,fldRRTF,
    fldRJPEG,
    fldRImage,
    fldRBinary :
       begin
         Blob.Clear;
         Blob.Free;
       end;
    fldrFont:
       begin
//         Font.Free;
       end;
  end;
  inherited Destroy;
end;

procedure TAttribute.SetModified (value : boolean);
begin
  if IsBlob then
     Blob.FModified := Value;
end;

function TAttribute.GetModified : boolean;
begin
  if IsBlob then
     Result := Blob.FModified
   else
     Result := true;
end;

function TAttribute.GetfldRealType : DbiBPFieldType;
begin
  Result := FFieldInfo.RealType;
end;

function TAttribute.DBDataType : TFieldType;
begin
  Result := DbiBPFieldTypeMap[ffieldInfo.RealType];
end;

function TAttribute.GetName : string;
begin
  Result := FFieldInfo.FieldName;
end;

procedure TAttribute.SetName (const value : string);
begin
  FFieldInfo.FieldName := value;
end;

procedure TAttribute.GetValueFromField (ParentList : TAttributesList; AField : TIBCtnField);
begin
  if not Assigned (AField) then exit;
  try
   case RealType of
    fldRFont :
         AsString := AField.AsString;

    fldRString,fldRFileName,fldRMultiDictio :
(*
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
      if AField.Dataset is TCtnFIBDataset then
         AsString := TrimRight ((AField.AsString))
       else
{$endif}
{$endif}
      AsString := AField.AsString;
*)
      AsString := TrimRight ((AField.AsString));
    fldRBoolean :
      AsBoolean := AField.AsBoolean;
    fldRWord :
      AsWord := AField.AsInteger;
    fldRInteger:
      AsInteger := AField.AsInteger;
    fldRAutoInc,
    fldRPxAutoInc,
    fldRColor,
    fldRLongint :
      AsLongint := AField.AsInteger;
    fldRLargeint :
      begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
        if AField is TLargeintField then
           AsLargeint := TLargeintField(AField).AslargeInt
         else
        if AField is TBcdField then
           AsLargeint := TBcdField(AField).AslargeInt
         else
{$endif}
{$endif}
           AsLargeint := AField.AsInteger;
      end;
    fldRDouble :
      AsFloat := AField.AsFloat;
    fldRDate :
      begin
        if Frac (AField.AsFloat) <> 0 then
           AsString := DateToStr (Trunc (AField.AsFloat))
         else
           AsString := AField.AsString;
      end;
    fldRDateTime :
      AsString := AField.AsString;
    fldRTime :
      AsTime := AField.AsDateTime;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
         Blob.Clear;
         Blob.Assign (AField);
{$ifdef UseFIBFibPlus}
      if AField.Dataset is TIBCtnDataset then
         if (Blob is TCtnMemoField) or (Blob is TCtnXMLMemoField) then
            TCtnMemoField(Blob).Lines.Text := TCtnMemoField(Blob).Lines.Text;
{$endif}
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary :
      begin
        Blob.Clear;
        TBlobField (AField).SaveToStream (Blob.FMemory);
      end;
   end;
   except
     on EDataBaseError do;
   end;
end;
procedure TAttribute.PutValueToParam(ParentList: TAttributesList;  AParamIndex: integer);
var
  o : TCustomCtnObject;

begin
  if AParamindex <0 then exit;
  o :=  TCustomCtnObject(ParentList.fowner);
  if o.Model <> nil then
     o.Model.PutValueToParam (self,AParamIndex);
end;


procedure TAttribute.PutValueToParam (ParentList : TAttributesList; AParam : TObject);
var
  o : TCustomCtnObject;

begin
  if not Assigned (AParam) then exit;
  o :=  TCustomCtnObject(ParentList.fowner);
  if o.Model <> nil then
     o.Model.PutValueToParam (self,AParam);

(*
  if AParam is TParam then
  try
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      TParam (AParam).AsString := AsString;
    fldRBoolean :
      TParam (AParam).AsBoolean := AsBoolean;
    fldRWord :
      TParam (AParam).AsInteger := AsWord;
    fldRInteger:
      TParam (AParam).AsInteger := AsInteger;
    fldRColor,
    fldRLongint :
      TParam (AParam).AsInteger := AsLongint;
    fldRLargeint :
      TParam (AParam).value := AsLargeint;
    fldRAutoInc :
      begin
        TParam (AParam).AsInteger := AsLongint;
      end;
    fldRDouble :
      TParam (AParam).AsFloat := AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      TParam (AParam).AsString := AsString;
  end;
  except
  end
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  else
  if AParam is TCtnFIBXSQLVAR then
  try
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      TCtnFIBXSQLVAR(AParam).AsString := AsString;
    fldRBoolean :
      TCtnFIBXSQLVAR(AParam).AsShort := AsInteger;
    fldRWord :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsWord;
    fldRInteger :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsInteger;
    fldRColor,
    fldRLongint :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsLongint;
    fldRLargeint :
      TCtnFIBXSQLVAR(AParam).AsInt64 := AsLargeint;
    fldRAutoInc :
      begin
        TCtnFIBXSQLVAR(AParam).AsInteger := AsLongint;
      end;
    fldRDouble :
      TCtnFIBXSQLVAR(AParam).AsFloat := AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      TCtnFIBXSQLVAR(AParam).AsString := AsString;
  end;
  except
  end;
{$else}
{$ifndef UseIBO}
;
{$endif}
{$endif}
{$ifndef UseFIBFibPlus}
;
{$endif}
{$endif}
*)
end;

procedure TAttribute.GetValueFromParam (ParentList : TAttributesList;AParam : TObject);
var
  o : TCustomCtnObject;

begin
  if not Assigned (AParam) then exit;
  o :=  TCustomCtnObject(ParentList.fowner);
  if o.Model <> nil then
     o.Model.GetValueFromParam (self,AParam);

(*
  try
   if AParam is TParam then
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      AsString := TParam (AParam).AsString;
    fldRBoolean :
      AsBoolean := TParam (AParam).AsBoolean;
    fldRWord :
      AsInteger := TParam (AParam).AsWord;
    fldRInteger:
      AsInteger := TParam (AParam).AsInteger;
    fldRColor,
    fldRAutoInc,
    fldRLongint :
      AsLongint := TParam (AParam).AsInteger;
    fldRLargeint :
      AsLargeint := TParam (AParam).value;
    fldRDouble :
      AsFloat := TParam (AParam).AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      AsString := TParam (AParam).AsString;
  end;
  except
  end;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  try
   if AParam is TCtnFIBXSQLVAR then
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      AsString := TCtnFIBXSQLVAR (AParam).AsString;
    fldRBoolean :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRWord :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRInteger :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRColor,
    fldRLongint,
    fldRAutoInc :
      AsLongint := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRLargeInt :
      AsLargeint := TCtnFIBXSQLVAR (AParam).AsInt64;
    fldRDouble :
      AsFloat := TCtnFIBXSQLVAR (AParam).AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      AsString := TCtnFIBXSQLVAR (AParam).AsString;
  end;
  except
  end;
{$endif}
{$endif}
*)
end;

procedure TAttribute.CreateAutoincValue (ParentList : TAttributesList;AField : TField);
begin
  if not Assigned (AField) then exit;
  try
   // Gestion des champs autoincrémentés
   case RealType of
    fldRWord,
    fldRInteger,
    fldRLongint,
    fldRLargeint,
    fldRAutoInc :
       begin
        if FieldInfo.Autoinc and (AsLongint = 0) then
           AsLongint := ParentList.FOwner.GetNewId;

        AField.AsInteger := AsLongint;
       end;
   end;
   except
   end;
end;

procedure TAttribute.PutValueToField (ParentList : TAttributesList;AField : TField);
begin
  if not Assigned (AField) then exit;
  try
   // Gestion des champs autoincrémentés
   case RealType of
    fldRWord,
    fldRInteger,
    fldRLongint,
    fldRLargeint,
    fldRAutoInc :
       begin
        if FieldInfo.Autoinc and (AsLongint = 0) then
           AsLongint := ParentList.FOwner.GetNewId;

        AField.AsInteger := AsLongint;
       end;
   end;


   case RealType of
    fldRFont :
      AField.AsString := AsString;
    fldRString,fldRFileName,fldRMultiDictio :
      AField.AsString := AsString;
    fldRBoolean :
      AField.AsBoolean := AsBoolean;
    fldRWord :
      AField.AsInteger := AsWord;
    fldRInteger :
      AField.AsInteger := AsInteger;
    fldRColor,
    fldRLongint:
      AField.AsInteger := AsLongint;
    fldRLargeint:
      begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
        if AField is TLargeintField then
           TLargeIntField(AField).AsLargeInt := AsLargeint
         else
        if AField is TBcdField then
           TBcdField(AField).AsLargeInt := AsLargeint
//           TBcdField(AField).AsBcd := AsLargeint
         else
{$endif}
{$endif}
           AField.AsInteger := AsLargeint;
      end;
    fldRAutoInc :
      begin
        if AsLongint = 0 then
           AsLongint := ParentList.FOwner.GetNewId;

        AField.AsInteger := AsLongint;
      end;
    fldRDouble :
      AField.AsFloat := AsFloat;
    fldRDate,
    fldRDateTime :
//      AField.AsString := AsString;
      AField.AsDateTime := AsDateTime;
    fldRTime :
      AField.AsDatetime := AsTime;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
         AField.Clear;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
//         if AField.isDataset is TCtnFIBDataset then
         if Parentlist.fOwner.model.isDataset then
            if (Blob is TCtnMemoField) or (Blob is TCtnXMLMemoField) then
               TCtnMemoField(Blob).Lines.Text := TCtnMemoField(Blob).Lines.Text;
{$endif}
{$endif}
         AField.Assign (AsMemo);
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary :
       with AField as TBlobField do
       begin
         Clear;
         Blob.Position := 0;
         LoadFromStream (Blob.FMemory);
       end;
  end;
   except
     on EDataBaseError do;
   end;
end;

function TAttribute.GetAsVarRec : TVarRec;
begin
  try
   fillChar (Result,SizeOf(tvarRec),#0);
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      begin
{$ifndef android}
        result.vtype := vtString;
        New(Result.VString);
        Result.VString^ := AsString;
{$else}
        result.vtype := vtUnicodeString;
        New(Result.VUnicodeString);
        Result.VUnicodeString := pointer (AsString);
{$endif}
      end;
    fldRBoolean :
      begin
        result.vtype := vtBoolean;
        Result.VBoolean := AsBoolean;
      end;
    fldRWord,
    fldRInteger,
    fldRColor,
    fldRLongint,
    fldRAutoInc :
      begin
        result.vtype := vtinteger;
        Result.VInteger := AsInteger;
      end;
    fldRLargeInt :
      begin
        result.vtype := vtint64;
        New(Result.VInt64);
        Result.VInt64^ := AsLargeInt;
      end;
    fldRDate,
    fldRTime,
    fldRDateTime,
    fldRDouble :
      begin
        Result.VType := vtExtended;
        New(Result.VExtended);
        Result.VExtended^ := AsFloat;
      end;
    else
      begin
{$ifndef android}
        result.vtype := vtString;
        New(Result.VString);
        Result.VString^ := AsString;
{$else}
        result.vtype := vtUnicodeString;
        New(Result.VUnicodeString);
        Result.VUnicodeString := pointer (AsString);
{$endif}
      end;
  end;
   except
   end;
end;

function TAttribute.GetAsVariant : Variant;
begin
  try
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      Result := AsString;
    fldRBoolean :
      Result := AsBoolean;
    fldRWord :
      Result := AsWord;
    fldRInteger :
      Result := AsInteger;
    fldRColor,
    fldRLongint,
    fldRAutoInc :
      Result := AsLongint;
    fldRLargeInt :
      Result := AsLargeint;
    fldRDouble :
      Result := AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      Result := AsDateTime;
    else
      Result := AsString;
  end;
   except
     on EDataBaseError do;
   end;
end;

procedure TAttribute.SetAsVariant (value : Variant);
begin
  if VarIsNull(value) then exit;
  try
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      AsString := Value;
    fldRBoolean :
      AsBoolean := Value;
    fldRWord :
      AsWord := Value;
    fldRInteger :
      AsInteger := Value;
    fldRColor,
    fldRLongint,
    fldRAutoInc :
      AsLongint := Value;
    fldRLargeInt :
      AsLargeint := Value;
    fldRDouble :
      AsFloat := Value;
    fldRDate,
    fldRTime,
    fldRDateTime :
      AsDateTime := Value;
  end;
   except
     on EDataBaseError do;
   end;
end;

function TAttribute.CompareTo (Source : TAttribute) : integer;
begin
  Result := 0;
  if (Source = nil) then exit;
  case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
       Result := AnsiCompareText (AsString,Source.AsString);
    fldRBoolean :
         Result := integer(not (AsBoolean = Source.AsBoolean));
    fldRWord :
       begin
         if AsWord > Source.AsWord then
            Result := 1
          else
         if AsWord < Source.AsWord then
            Result := -1;
       end;
    fldRSmallInt,
    fldRInteger :
       begin
         if AsInteger > Source.AsInteger then
            Result := 1
          else
         if AsInteger < Source.AsInteger then
            Result := -1;
       end;
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint :
       begin
         if AsLongint > Source.AsLongint then
            Result := 1
          else
         if AsLongint < Source.AsLongint then
            Result := -1;
       end;
    fldRLargeint :
       begin
         if AsLargeint > Source.AsLargeint then
            Result := 1
          else
         if AsLargeint < Source.AsLargeint then
            Result := -1;
       end;
    fldRDouble,
    fldRExtended :
       begin
         if AsFloat > Source.AsFloat then
            Result := 1
          else
         if AsFloat < Source.AsFloat then
            Result := -1;
       end;
    fldRDate,
    fldRTime,
    fldRDateTime :
       begin
         if AsDateTime > Source.AsDateTime then
            Result := 1
          else
         if AsDateTime < Source.AsDateTime then
            Result := -1;
       end;
  end;
end;

procedure TAttribute.WriteToStream (stream : TStream);
var
  S : string;

begin
  if not Assigned (stream) then exit;
  case RealType of
    fldRString,fldRFileName,fldRMultiDictio,
    fldRBoolean,
    fldRWord,
    fldRSmallInt,
    fldRInteger,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint,
    fldRColor,
    fldRDouble,
    fldRExtended,
    fldRDate,
    fldRTime,
    fldRLargeInt,
    fldRDateTime :
       begin
         S := AsString+#13;
         Stream.WriteBuffer (pointer (S)^,Length(s));
       end;
    fldrFont :
       begin
         S := AsString+#13;
         S := '[OBJECT]'+IntToStr(length(s))+#13;
         Stream.WriteBuffer (Pointer(S)^,Length(s));
         S := AsString+#13;
         Stream.WriteBuffer (pointer (S)^,Length(s));
        S := #13+'[END]'+#13;
        Stream.WriteBuffer (pointer(S)^,Length(s));
      end;
    fldRXML,fldRHTML,fldRRTF,fldRMemo,
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary :
      begin
        S := '[STREAM]'+IntToStr(Blob.Size)+#13;
        Stream.WriteBuffer (Pointer(S)^,Length(s));
        Stream.CopyFrom (Blob.FMemory,0);
        S := #13+'[END]'+#13;
        Stream.WriteBuffer (pointer(S)^,Length(s));
      end;
  end;
end;

procedure TAttribute.CopyContentfrom (Source : TAttribute);
begin
  if (Source = nil) then exit;
//  if (RealType <> Source.RealType) then exit;

  case RealType of
    fldRFont,
    fldRString,fldRFileName,fldRMultiDictio :
         AsString := Source.AsString;
    fldRBoolean :
         AsBoolean := Source.AsBoolean;
    fldRWord :
         AsWord := Source.AsWord;
    fldRSmallInt :
         AsInteger := Source.AsInteger;
    fldRInteger :
         AsInteger := Source.AsInteger;
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint :
         AsLongint := Source.AsLongint;
    fldRLargeint :
         AsLargeint := Source.AsLargeint;
    fldRDouble :
         AsFloat := Source.AsFloat;
    fldRExtended :
         AsFloat := Source.AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
         AsDateTime := Source.AsDateTime;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
      begin
        TCtnMemoField(AsBlob).Lines := Source.AsMemo;
      end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary :
      begin
        Blob.Clear;
        Blob.FMemory.CopyFrom (Source.Blob.FMemory,0);
      end;
    fldRBitMap :
    ;
  end;
end;

procedure TAttribute.ClearContent;
begin
  case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
         AsString := '';
    fldRBoolean :
         Asboolean := false;
    fldRWord :
         AsWord := 0;
    fldRInteger :
         Asinteger := 0;
    fldRAutoInc :
         Aslongint := 0;
    fldRPxAutoInc :;
    fldRColor,
    fldRLongint :
         Aslongint := 0;
    fldRLargeint :
         Aslargeint := 0;
    fldRDouble :
         AsFloat := 0;
    fldRExtended :
         AsFloat := 0;
    fldRDate,
    fldRTime,
    fldRDateTime :
         AsDateTime := 0;
  else
    ClearBlob;
  end;
end;

procedure TAttribute.ClearBlob;
begin
  case RealType of
    fldRXML,fldRHTML,fldRRTF,fldRMemo,
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRBinary,
    fldRJPEG,
    fldRImage,
    fldRBitMap :
       begin
         Blob.Clear;
       end;
  end;
end;

function TAttribute.IsValid : boolean;
begin
  Result := true;
  if not self.FfieldInfo.Required then exit;
  Result := not self.isNull;
end;

function TAttribute.IsNull : boolean;
begin
  case RealType of
    fldRFont,
    fldRString,fldRFileName,fldRMultiDictio :
         Result  := (AsString = '');
    fldRBoolean :
         Result  := (Asboolean = false);
    fldRWord :
         Result  := (AsWord = 0);
    fldRInteger :
         Result  := (Asinteger = 0);
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint :
         Result  := (Aslongint = 0);
    fldRLargeint :
         Result  := (Aslargeint = 0);
    fldRDouble,
    fldRExtended :
         Result  := (AsFloat = 0);
    fldRDate,
    fldRTime,
    fldRDateTime :
         Result  := (AsDateTime = 0);
    fldRXML,fldRHTML,fldRRTF,fldRMemo,
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary :
      Result := (Blob.Size = 0);
    fldRBitMap : Result := true;
    else
    Result := true;
  end;
end;

procedure TAttribute.SetBlob (value : TCtnBlobField);
begin
  CtnSetLongProp(FOwner ,FieldInfo.FPropertyName,longint(Value));
end;

function TAttribute.GetBlob : TCtnBlobField;
var
  l : longint;

begin
  if CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,l) then
     Result := TCtnBlobField (l)
   else
     Result := nil;
end;

procedure TAttribute.SetFont (value : TFont);
begin
  CtnSetClassProp(FOwner,FieldInfo.FPropertyName,TObject(Value));
end;

function TAttribute.GetFont : TFont;
var
  f : TObject;

begin
  if CtnGetClassProp(FOwner,FieldInfo.FPropertyName,F) then
     Result := F as TFont
   else
     Result := nil;
end;

function TAttribute.IsBlob : boolean;
begin
  Result := DbiBPFieldTypeMap[RealType] in [ftBlob,ftMemo,ftGraphic];
end;

procedure TAttribute.CopyContentfromObject(Source: TObject);
var
  w : double;
  i : integer;
  i64 : int64;
  l : longint;
  b : boolean;
  f : TObject;
  CtnFontTmp : TCtnFont;
  StrStream: TStringStream;
  s : string;

begin
  try
    case RealType of
      fldRFont :
        begin
          AsString := '';
          if CtnGetClassProp(Source,FieldInfo.FPropertyName,F) then
             begin
               CtnFontTmp := TCtnFont.create(nil);
               try
                 if F is TFont then
                    begin
                      CtnFontTmp.Font := F as TFont;
                      AsString := ComponentToString(CtnFontTmp);
                    end;
               finally
                 CtnFontTmp.Free;
               end;
             end;
        end;
      fldRString,fldRFileName,fldRMultiDictio :
       begin
         if not CtnGetStrProp(source ,FieldInfo.FPropertyName,s) then
            AsString := ''
          else
            asString := s;
       end;
      fldRDate :
       begin
          if HaveDictio then
             AsString := self.GetAsDictioItem
            else
              begin
                 if not CtnGetRealProp(source ,FieldInfo.FPropertyName,w) then
                    AsString := ''
                  else
                    try
                      AsString := DateToStr(w);
                    except
                      AsString := DateToStr(Date);
                    end;
              end;
       end;
      fldRTime :
       begin
         if not CtnGetRealProp(source ,FieldInfo.FPropertyName,w) then
            AsString := ''
          else
            try
              AsString := TimeToStr(w);
            except
              AsString := TimeToStr(sysutils.Time);
            end;
       end;
      fldRDateTime :
       begin
          if HaveDictio then
             AsString := self.GetAsDictioItem
            else
              begin
                 if not CtnGetRealProp(source ,FieldInfo.FPropertyName,w) then
                    AsString := ''
                  else
                    try
                      AsString := DateTimeToStr(w);
                    except
                      AsString := DateTimeToStr (now);
                    end;
              end;
       end;
    fldRBoolean :
       begin
         if not CtnGetBoolProp(source ,FieldInfo.FPropertyName,b) then
            Asstring := 'F'
          else
            if b then
               asString := 'T'
             else
               asString := 'F';
       end;

    fldRWord,
    fldRSmallInt,
    fldRInteger :
       begin
          if HaveDictio then
             asString := self.GetAsDictioItem
            else
              begin
                if not CtnGetIntProp(source ,FieldInfo.FPropertyName,i) then
                   asString := ''
                 else
                   asString := IntToStr (i);
              end;
       end;
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint:
       begin
          if HaveDictio then
             asString := self.GetAsDictioItem
            else
              begin
                if not CtnGetLongProp(source ,FieldInfo.FPropertyName,l) then
                   asString := ''
                 else
                   asString := IntToStr (l);
              end;
       end;
    fldRLargeint:
       begin
          if HaveDictio then
             asString := self.GetAsDictioItem
            else
              begin
                if not CtnGetInt64Prop(source ,FieldInfo.FPropertyName,i64) then
                   asString := ''
                 else
                   asString := IntToStr (int64(i64));
              end;
       end;

    fldRDouble,
    fldRExtended :
       begin
         if not CtnGetRealProp(source ,FieldInfo.FPropertyName,w) then
            asstring := ''
          else
            asString := FloatToStr(w);
       end;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
       if (Blob is TCtnMemoField)  or (Blob is TCtnXMLMemoField) then
          asString := TCtnMemoField (Blob).Lines.Text;
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte :
       begin
{$ifndef android}
         Blob.FMemory.Seek(0, soFromBeginning);
         if Blob.Size <> 0 then
            asstring := CtnBinToHEx (Blob.FMemory)
          else
            asString := '';
{$else}
{$endif}
(*
         StrStream := TStringStream.Create(s);
         try
           if Blob.Size <> 0 then
              begin
                Blob.FMemory.Seek(0, soFromBeginning);
                ObjectBinaryToText(Blob.FMemory, StrStream);
              end;
           StrStream.Seek(0, soFromBeginning);
           Result:= StrStream.DataString;
         finally
           strStream.Free;
         end;
*)
       end;

    fldRJPEG,
    fldRImage,
    fldRBinary,
    fldRBitMap :
       begin
         StrStream := TStringStream.Create(s);
         try
           if Blob.Size <> 0 then
              begin
                Blob.FMemory.Seek(0, soFromBeginning);
                ObjectBinaryToText(Blob.FMemory, StrStream);
              end;
           StrStream.Seek(0, soFromBeginning);
           asString:= StrStream.DataString;
         finally
           strStream.Free;
         end;
       end;
     else
       asString := '';
    end;
  except
    asString := '';
  end;
end;

procedure TAttribute.CopyContentToObject(Target: TObject);
var
  w : double;
  b : boolean;
  F : TObject;
  CtnFontTmp : TCtnFont;
  l : longint;
  i64 : int64;
  StrStream : TStringStream;
  fs : TFormatSettings;

begin
  try
    case RealType of
      fldRFont :
        begin
          if CtnGetClassProp(target,FieldInfo.FPropertyName,F) then
             begin
             end;
        end;
     fldRString,fldRFileName,fldRMultiDictio :
       begin
(*
          if HaveDictio then
             self.SetAsDictioItem (value)
           else
*)
             CtnSetStrProp(target ,FieldInfo.FPropertyName,asString);
       end;
      fldRDate :
       begin
          if HaveDictio then
             self.SetAsDictioItem (asString)
           else
             begin
               try
                 if (asString = '01/01/1600') or (asString = '')
                    or (asString = '00/00/0000')
                    or (asString = '01/01/3000') then
                    asString := '01/01/1901';
                 W := StrTodate (asString);
               except
                 try
                   fs.DateSeparator := '-';
                   fs.ShortDateFormat := 'yyyy-mm-dd';
                   w := StrToDate(asString,fs);
                 except
                   W := Date;
                 end;
               end;
//               w := StrToDate2 (value);
               CtnSetRealProp(target ,FieldInfo.FPropertyName,w);
             end;
       end;
      fldRTime :
       begin
         try
           W := StrToDateTime (asString);
         Except
           W := Now;
         end;
         CtnSetRealProp(target ,FieldInfo.FPropertyName,w);
       end;
      fldRDateTime :
       begin
          if HaveDictio then
             self.SetAsDictioItem (asString)
           else
             begin
               try
                 W := StrToDateTime (asString);
               except
                 W := Now;
               end;
               CtnSetRealProp(target ,FieldInfo.FPropertyName,w);
             end;
       end;
    fldRBoolean :
       begin
         b := StrToBoolean (asString);
         CtnSetBoolProp(target ,FieldInfo.FPropertyName,b);
       end;

    fldRWord,
    fldRSmallInt,
    fldRInteger,
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint:
       begin
         try
           l := StrToInt(asString);
         except
           l := 0;
         end;
         CtnSetIntProp(target ,FieldInfo.FPropertyName,l)
       end;
    fldRLargeint:
       begin
         try
           i64 := int64(StrToInt(asString));
         except
           i64 := 0;
         end;
         CtnSetInt64Prop(target ,FieldInfo.FPropertyName,i64)
       end;

    fldRDouble,
    fldRExtended :
       begin
         try
           w := StrToFloat(asString);
         except
           w := 0;
         end;
         CtnSetRealProp(target ,FieldInfo.FPropertyName,w);
       end;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
       if (Blob is TCtnMemoField) or (Blob is TCtnXMLMemoField) then
          TCtnMemoField (Blob).Lines.Text := asString;
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary,
    fldRBitMap :
       begin
{$ifndef android}
         Blob.Clear;
         if asString = '' then exit;
         CtnHexToBin (asString, Blob.FMemory);
{$else}
{$endif}
(*
         StrStream := TStringStream.Create(Value);
         try
           StrStream.Seek(0, soFromBeginning);
           ObjectTextToBinary(StrStream, Blob.FMemory);
         finally
           StrStream.Free;
         end;
*)
       end;
    end;
  except
  end;
end;


function TAttribute.GetAsString : string;
var
  w : double;
  i : integer;
  i64 : int64;
  l : longint;
  b : boolean;
  f : TObject;
  CtnFontTmp : TCtnFont;
  StrStream: TStringStream;
  s : string;

begin
  try
    case RealType of
      fldRFont :
        begin
          Result := '';
          if CtnGetClassProp(FOwner,FieldInfo.FPropertyName,F) then
             begin
               CtnFontTmp := TCtnFont.create(nil);
               try
                 if F is TFont then
                    begin
                      CtnFontTmp.Font := F as TFont;
                      Result := ComponentToString(CtnFontTmp);
                    end;
               finally
                 CtnFontTmp.Free;
               end;
             end;
        end;
      fldRString,fldRFileName,fldRMultiDictio :
       begin
         if not CtnGetStrProp(FOwner ,FieldInfo.FPropertyName,Result) then
            Result := '';
       end;
      fldRDate :
       begin
          if HaveDictio then
             Result := self.GetAsDictioItem
            else
              begin
                 if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,w) then
                    Result := ''
                  else
                    try
                      Result := DateToStr(w);
                    except
                      Result := DateToStr(Date);
                    end;
              end;
       end;
      fldRTime :
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,w) then
            Result := ''
          else
            try
              Result := TimeToStr(w);
            except
              Result := TimeToStr(sysutils.Time);
            end;
       end;
      fldRDateTime :
       begin
          if HaveDictio then
             Result := self.GetAsDictioItem
            else
              begin
                 if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,w) then
                    Result := ''
                  else
                    try
                      Result := DateTimeToStr(w);
                    except
                      Result := DateTimeToStr (now);
                    end;
              end;
       end;
    fldRBoolean :
       begin
         if not CtnGetBoolProp(FOwner ,FieldInfo.FPropertyName,b) then
            Result := 'F'
          else
            if b then
               Result := 'T'
             else
               Result := 'F';
       end;

    fldRWord,
    fldRSmallInt,
    fldRInteger :
       begin
          if HaveDictio then
             Result := self.GetAsDictioItem
            else
              begin
                if not CtnGetIntProp(FOwner ,FieldInfo.FPropertyName,i) then
                   Result := ''
                 else
                   Result := IntToStr (i);
              end;
       end;
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint:
       begin
          if HaveDictio then
             Result := self.GetAsDictioItem
            else
              begin
                if not CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,l) then
                   Result := ''
                 else
                   Result := IntToStr (l);
              end;
       end;
    fldRLargeint:
       begin
          if HaveDictio then
             Result := self.GetAsDictioItem
            else
              begin
                if not CtnGetInt64Prop(FOwner ,FieldInfo.FPropertyName,i64) then
                   Result := ''
                 else
                   Result := IntToStr (int64(i64));
              end;
       end;

    fldRDouble,
    fldRExtended :
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,w) then
            Result := ''
          else
            Result := FloatToStr(w);
       end;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
       if (Blob is TCtnMemoField)  or (Blob is TCtnXMLMemoField) then
          Result := TCtnMemoField (Blob).Lines.Text;
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte :
       begin
{$ifndef android}
         Blob.FMemory.Seek(0, soFromBeginning);
         if Blob.Size <> 0 then
            Result := CtnBinToHEx (Blob.FMemory)
          else
            Result := '';
{$else}
{$endif}

(*
         StrStream := TStringStream.Create(s);
         try
           if Blob.Size <> 0 then
              begin
                Blob.FMemory.Seek(0, soFromBeginning);
                ObjectBinaryToText(Blob.FMemory, StrStream);
              end;
           StrStream.Seek(0, soFromBeginning);
           Result:= StrStream.DataString;
         finally
           strStream.Free;
         end;
*)
       end;

    fldRJPEG,
    fldRImage,
    fldRBinary,
    fldRBitMap :
       begin
         StrStream := TStringStream.Create(s);
         try
           if Blob.Size <> 0 then
              begin
                Blob.FMemory.Seek(0, soFromBeginning);
                ObjectBinaryToText(Blob.FMemory, StrStream);
              end;
           StrStream.Seek(0, soFromBeginning);
           Result:= StrStream.DataString;
         finally
           strStream.Free;
         end;
       end;
     else
       Result := '';
    end;
  except
    Result := '';
  end;
end;

procedure TAttribute.SetAsString (value: string);
var
  w : double;
  b : boolean;
  F : TObject;
  CtnFontTmp : TCtnFont;
  l : longint;
  i64 : int64;
  StrStream : TStringStream;
  fs : TFormatSettings;

begin
  try
    case RealType of
      fldRFont :
        begin
          if CtnGetClassProp(FOwner,FieldInfo.FPropertyName,F) then
             begin
               CtnFontTmp := StringToComponent(Value) as TCtnFont;
               if CtnFontTmp <> nil then
                  try
                    (F as TFont).Assign(CtnFontTmp.Font);
                  finally
                    CtnFontTmp.Free;
                  end;
             end;
        end;
     fldRString,fldRFileName,fldRMultiDictio :
       begin
(*
          if HaveDictio then
             self.SetAsDictioItem (value)
           else
*)
             CtnSetStrProp(FOwner ,FieldInfo.FPropertyName,value);
       end;
      fldRDate :
       begin
          if HaveDictio then
             self.SetAsDictioItem (value)
           else
             begin
               try
                 if (Value = '01/01/1600') or (Value = '')
                    or (Value = '00/00/0000')
                    or (Value = '01/01/3000') then
                    Value := '01/01/1901';
                 W := StrTodate (Value);
               except
                 try
                   fs.DateSeparator := '-';
                   fs.ShortDateFormat := 'yyyy-mm-dd';
                   w := StrToDate(value,fs);
                 except
                   W := Date;
                 end;
               end;
//               w := StrToDate2 (value);
               CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,w);
             end;
       end;
      fldRTime :
       begin
         try
           W := StrToDateTime (Value);
         Except
           W := Now;
         end;
         CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,w);
       end;
      fldRDateTime :
       begin
          if HaveDictio then
             self.SetAsDictioItem (value)
           else
             begin
               try
                 W := StrToDateTime (Value);
               except
                 W := Now;
               end;
               CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,w);
             end;
       end;
    fldRBoolean :
       begin
         b := StrToBoolean (value);
         CtnSetBoolProp(FOwner ,FieldInfo.FPropertyName,b);
       end;

    fldRWord,
    fldRSmallInt,
    fldRInteger,
    fldRColor,
    fldRAutoInc,
    fldRPxAutoInc,
    fldRLongint:
       begin
         try
           l := StrToInt(value);
         except
           l := 0;
         end;
         CtnSetIntProp(FOwner ,FieldInfo.FPropertyName,l)
       end;
    fldRLargeint:
       begin
         try
           i64 := int64(StrToInt(value));
         except
           i64 := 0;
         end;
         CtnSetInt64Prop(FOwner ,FieldInfo.FPropertyName,i64)
       end;

    fldRDouble,
    fldRExtended :
       begin
         try
           w := StrToFloat(value);
         except
           w := 0;
         end;
         CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,w);
       end;
    fldRXML,fldRHTML,fldRRTF,fldRMemo :
       begin
       if (Blob is TCtnMemoField) or (Blob is TCtnXMLMemoField) then
          TCtnMemoField (Blob).Lines.Text := value;
       end;
    fldRArrayOfReal48,
    fldRArrayOfSmallInt,
    fldRArrayOfDouble,
    fldRArrayOfByte,
    fldRJPEG,
    fldRImage,
    fldRBinary,
    fldRBitMap :
       begin
{$ifndef android}
         Blob.Clear;
         if Value = '' then exit;
         CtnHexToBin (value, Blob.FMemory);
{$else}
{$endif}
(*
         StrStream := TStringStream.Create(Value);
         try
           StrStream.Seek(0, soFromBeginning);
           ObjectTextToBinary(StrStream, Blob.FMemory);
         finally
           StrStream.Free;
         end;
*)
       end;
    end;
  except
  end;
end;

function TAttribute.AsTag (const ATagName : string='') : string;
begin
  if AtagName ='' then
 	   Result := TagStr (FieldInfo.FieldName, AsString)
   else
 	   Result := TagStr (aTagName, AsString);
end;

function TAttribute.AsTagDate (const ATagName : string='') : string;
begin
  case realType of
  fldRDate,fldrDateTime :
    begin
      if AtagName ='' then
 	       Result := TagDateStr (AsDate,FieldInfo.FieldName, AsString)
       else
 	       Result := TagDateStr (AsDate,aTagName, AsString);
    end;
  else
    Result := AsTag(aTagName);
  end;
end;

function TAttribute.GetDictionary : integer;
var
  Attr : TAttribute;
  MasterAttr : TAttribute;
  dic : TListeRessource;

begin
  Result := 0;
  if FieldInfo.Dictionary = diDicVide then exit;
  MasterAttr := GetMasterLinkDictionary;
//  if Fieldinfo.ChildLinkDictionary = '' then
  if MasterAttr = nil then
     begin
{$ifndef android}
       if FOwner.CtnSession <> nil then
          Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
        else
{$endif}
          Dic := Dictionnaires;
       if Dic <> nil then
          with Dic do
          begin
            Result := IDToIdSousDictio (cLangage,0,IDDic[FieldInfo.Dictionary],AsLongint,'');
          end;
     end
   else
     begin
//       Attr := FOwner.AttributByName (Fieldinfo.ChildLinkDictionary);
       Result := MasterAttr.GetDictionary;
     end;
end;

procedure TAttribute.syncChildDictionary;
var
  Attr : TAttribute;
  dic : TListeRessource;
  i : integer;

begin
  if FieldInfo.ChildLinkDictionary <>'' then
     begin
       Attr := FOwner.AttributeByName(FieldInfo.ChildLinkDictionary);
       if attr <> nil then
          begin
{$ifndef android}
       	    if FOwner.CtnSession <> nil then
          	   Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
             else
{$endif}
               Dic := Dictionnaires;

            if Dic <> nil then
               begin
                 i := dic.IDToIdSousDictio (IDDic[FieldInfo.Dictionary],cLangage,0,AsLongint,'');
                 if i = 0 then
                    attr.fieldInfo.IDDictionary := IDDic[didicFin]
                  else
                    attr.fieldInfo.IDDictionary := i;
               end;
          end;
     end;
end;

procedure TAttribute.syncChildUnit;
var
  Attr : TAttribute;
  dic : TListeRessource;
  i : integer;

begin
  if FieldInfo.ChildLinkDictionary <>'' then
     begin
       Attr := FOwner.AttributeByName(FieldInfo.ChildLinkDictionary);
       if attr <> nil then
          begin
{$ifndef android}
       	    if FOwner.CtnSession <> nil then
          	   Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
             else
{$endif}
               Dic := Dictionnaires;

            if Dic <> nil then
               begin
                 i := dic.IDToIdSousDictio (IDDic[FieldInfo.Dictionary],cLangage,0,AsLongint,'');
                 if i = 0 then
                    attr.fieldInfo.IDDictionary := IDDic[didicFin]
                  else
                    attr.fieldInfo.IDDictionary := i;
               end;
          end;
     end;
end;

function TAttribute.GetMasterLinkDictionary : TAttribute;
var
  i : integer;
  Attr : TAttribute;

begin
  Result := nil;
  for i := 0 to FOwner.Attributes.Count -1 do
  begin
    Attr := FOwner.Attributes [i];
    if AnsiSameText (Attr.FieldInfo.ChildLinkDictionary ,Name) then
       begin
         Result := Attr;
         Break;
       end;
  end;

// Gestion automatique des unités
(*
  if Result <> nil then
     begin
       if ((CompareText(Result.FieldInfo.ChildLinkDictionary,'idunite') = 0) and (FieldInfo.IDDictionary =27)) then
          Result := nil;
     end;
*)
end;

function TAttribute.GetMasterLinkEnabled : TAttribute;
var
  i : integer;
  Attr : TAttribute;

begin
  Result := nil;
  for i := 0 to FOwner.Attributes.Count -1 do
  begin
    Attr := FOwner.Attributes [i];
    if AnsiSameText (Attr.FieldInfo.ChildLinkEnabled ,Name) then
       begin
         Result := Attr;
         Break;
       end;
  end;
end;

function TAttribute.isEqual (value : variant) : boolean;
begin
  Result := false;
end;

function TAttribute.HaveDictio : boolean;
begin
  Result := FieldInfo.Dictionary <> diDicVide;
end;

function TAttribute.GetAsDictioItem : String;
var
  MasterAttr : TAttribute;
  dic : TListeRessource;

begin
  Result := '';
  MasterAttr := GetMasterLinkDictionary;
  if MasterAttr <> nil then
  	 MasterAttr.syncChildDictionary;

  if (not HaveDictio) or (RealType = fldRString) then
     begin
       Result := AsString;
       exit;
     end;

{$ifndef android}
  if FOwner.CtnSession <> nil then
     Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
   else
{$endif}
     Dic := Dictionnaires;

  if Dic = nil then
     begin
       Result := IntToStr(AsLongint);
       exit;
     end;

  with Dic do
    if RealType in [fldRDate,fldRDateTime] then
        Result := YearToString(AsDateTime)
      else
        Result := IDToLibelle(iddic[FieldInfo.Dictionary],cLangage,0,AsLongint,Self.fowner.AliasDatabase);
end;

procedure TAttribute.SetAsDictioItem (value: String);
var
  MasterAttr : TAttribute;
  dic : TListeRessource;

begin
  MasterAttr := GetMasterLinkDictionary;
  if MasterAttr <> nil then
  	 MasterAttr.syncChildDictionary;

  if (not HaveDictio) or (RealType = fldRString) then
     begin
       AsString := value;
       exit;
     end;

{$ifndef android}
  if FOwner.CtnSession <> nil then
     Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
   else
{$endif}
     Dic := Dictionnaires;

  if Dic = nil then
     begin
       if StrIsDigit(value) then
          AsInteger := StrToInt(value);
       exit;
     end;

  with Dic do
  begin
    if RealType in [fldRDate,fldRDateTime] then
        AsDateTime := YearToDate(Value)
      else
        AsLongint := LibelleToID(iddic[FieldInfo.Dictionary],cLangage,0,Value,Self.fowner.AliasDatabase);
  end;
  syncChildDictionary;
end;

function TAttribute.GetAsDictioItemReduit : String;
var
  MasterAttr : TAttribute;
  dic : TListeRessource;

begin
  Result := '';
  MasterAttr := GetMasterLinkDictionary;
  if MasterAttr <> nil then
  	 MasterAttr.syncChildDictionary;

  if not HaveDictio then
     begin
       Result := AsString;
       exit;
     end;

{$ifndef android}
  if FOwner.CtnSession <> nil then
     Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
   else
{$endif}
     Dic := Dictionnaires;

  if Dic = nil then exit;
  with Dic do
    if RealType in [fldRDate,fldRDateTime] then
        Result := YearToString(AsDateTime)
      else
        Result := IDToLibelleReduit(iddic[FieldInfo.Dictionary],cLangage,0,AsLongint,Self.fowner.AliasDatabase);
end;

function TAttribute.GetAsEdiXML: String;
begin
  Result := TagStr (FfieldInfo.FFieldName, AsString);
end;

function TAttribute.GetAsEdiXML2: String;
begin
  Result := TagStr (FfieldInfo.FFieldName, AsString);
end;

procedure TAttribute.SetAsJSON(value: string);
begin

end;

function TAttribute.GetAsJSON: string;
var
  j2,j3,j4 : TJsonObject;
begin
  j2 := TJSonObject.Create;
  try
    J3 := TJSonObject.Create;
    J3.AddPair (TJsonPair.Create ('fieldname',FfieldInfo.FFieldName));
    if FfieldInfo.IDDictionary <> 0 then
       J3.AddPair (TJsonPair.Create ('iddictio',IntToStr(FfieldInfo.IDDictionary)));
    J3.AddPair (TJsonPair.Create ('size',intToStr(FfieldInfo.Size)));
    J3.AddPair (TJsonPair.Create ('value',AsString));
    J2.AddPair('attribute',j3);
    Result := j2.ToString;
  finally
    j2.Free;
  end;
end;

procedure TAttribute.SetAsDictioItemReduit (value: String);
begin
end;

function TAttribute.GetAsInteger : integer;
var
  w : double;
  b : boolean;

begin
  Result := 0;
//  if self is TAttributeEx then exit;
  try
    case RealType of
      fldRWord,
      fldRInteger:
        begin
          if not CtnGetIntProp(FOwner ,FieldInfo.FPropertyName,Result) then
            Result := 0;
        end;
      fldRColor,
      fldRLongint:
          if not CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,Result) then
             Result := 0;
      fldRLargeint:
          if not CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,Result) then
             Result := 0;
      fldRDate:
        begin
          if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,W) then
            Result := 0
          else
            Result := trunc (w);
        end;
      fldRTime:
        begin
          if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,W) then
            Result := 0
          else
            Result := trunc (w);
        end;
     fldRBoolean:
       begin
         if not CtnGetBoolProp(FOwner ,FieldInfo.FPropertyName,b) then
            b := false;
         Result := integer(b);
       end;
      else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsInteger (value: integer);
var
  w : double;

begin
  if self is TAttributeEx then exit;
  try
    case RealType of
      fldRDate:
        begin
          W := Value;
          CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,W);
        end;
      fldRTime:
        begin
          W := Value;
          CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,W);
        end;

      fldRWord,
      fldRInteger :
        CtnSetIntProp(FOwner ,FieldInfo.FPropertyName,value);
      fldRColor,
      fldRLongint :
        CtnSetLongProp(FOwner ,FieldInfo.FPropertyName,value);
      fldRLargeint :
        CtnSetint64Prop(FOwner ,FieldInfo.FPropertyName,value);
      fldRBoolean :
        CtnSetBoolProp(FOwner ,FieldInfo.FPropertyName,boolean(value));
    end;
  except
  end;
end;

function TAttribute.GetAsLongint : longint;
var
  b : boolean;

begin
  try
    case RealType of
      fldRColor,
      fldRDate,
      fldRTime,
      fldRLongint,
      fldRWord,
      fldRAutoInc,
      fldRPxAutoInc:
        begin
          if not CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,Result) then
             Result := 0;
        end;
      fldRLargeInt:
        begin
          if not CtnGetLongProp(FOwner ,FieldInfo.FPropertyName,Result) then
             Result := 0;
        end;
     fldRBoolean:
       begin
         if not CtnGetBoolProp(FOwner ,FieldInfo.FPropertyName,b) then
            b := false;
         Result := longint (b);
       end;
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsLongint (value: longint);
begin
  try
    case RealType of
      fldRColor,
      fldRDate,
      fldRTime,
      fldRLongint,
      fldRWord,
      fldRPxAutoInc,
      fldRAutoInc :
        CtnSetLongProp(FOwner ,FieldInfo.FPropertyName,value);
      fldRLargeInt :
        CtnSetInt64Prop(FOwner ,FieldInfo.FPropertyName,value);
     end;
  except
  end;
end;

function TAttribute.GetAsLargeint : largeint;
var
  b : boolean;

begin
  try
    case RealType of
      fldRLargeint,
      fldRLongint,
      fldRWord,
      fldRAutoInc,
      fldRPxAutoInc:
        begin
          if not CtnGetInt64Prop(FOwner ,FieldInfo.FPropertyName,Result) then
             Result := 0;
        end;
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsLargeint (value: largeint);
begin
  try
    case RealType of
      fldRLargeint,
      fldRLongint,
      fldRWord,
      fldRPxAutoInc,
      fldRAutoInc :
        CtnSetInt64Prop(FOwner ,FieldInfo.FPropertyName,value);
     end;
  except
  end;
end;

procedure TAttribute.SetAsBlob (value: TCtnBlobField);
begin
  SetAsStream (value.FMemory);
end;

procedure TAttribute.SetAsStream (value: TStream);
var
  T : TCtnBlobField;
  s : String;

begin
  T := nil;
  case RealType of
   fldRFont :
     begin
       SetString(S, nil, value.size);
       value.Position := 0;
       value.Read(Pointer(S)^,value.size);
       setAsString(s);
     end;
   fldRArrayOfReal48,
   fldRArrayOfSmallInt,
   fldRArrayOfDouble,
   fldRArrayOfByte,
   fldRXML,fldRHTML,fldRRTF,fldRMemo,
   fldRJPEG,
    fldRImage,
   fldRBinary :
//      if not E_GetLongProp(FOwner ,FieldInfo.PropertyName,R) then
//         R := 0;
      T := Blob;
  end;
//  T := TCtnBlobField (R);
  if T is TCtnBlobField then
     begin
       T.Clear;
       T.FMemory.CopyFrom (value,0);
     end;
end;

function TAttribute.GetAsBlob : TCtnBlobField;
begin
  case RealType of
   fldRArrayOfReal48,
   fldRArrayOfSmallInt,
   fldRArrayOfDouble,
   fldRArrayOfByte,
   fldRXML,fldRHTML,fldRRTF,fldRMemo,
   fldRJPEG,
    fldRImage,
   fldRBinary:
     Result := Blob
   else
     Result := nil;
  end;
end;

procedure TAttribute.SetAsMemo (value: TStringList);
begin
  case RealType of
   fldRXML,fldRHTML,fldRRTF,fldRMemo :
     Blob.Assign (value);
  end;
end;

function TAttribute.GetAsMemo : TStringList;
begin
  Result := nil;
  case RealType of
   fldRXML,fldRHTML,fldRRTF,fldRMemo:
     begin
       if (Blob is TCtnMemoField) or (Blob is TCtnXMLMemoField) then
          Result := TCtnMemoField (Blob).Lines
     end;
  end;
end;

function TAttribute.GetAsWord : word;
var
  w : integer;
  b : boolean;

begin
  try
    case RealType of
     fldRWord:
       begin
         if not CtnGetIntProp(FOwner ,FieldInfo.FPropertyName,w) then
            Result := 0
          else
            Result := w;
       end;
     fldRBoolean:
       begin
         if not CtnGetBoolProp(FOwner ,FieldInfo.FPropertyName,b) then
            b := false;
         Result := word (b);
       end;
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsWord (value: word);
begin
  try
    case RealType of
      fldRWord :
        CtnSetIntProp(FOwner ,FieldInfo.FPropertyName,value);
    end;
  except
  end;
end;

function TAttribute.GetAsBoolean : boolean;
begin
  try
    case RealType of
     fldRBoolean:
       begin
         if not CtnGetBoolProp(FOwner ,FieldInfo.FPropertyName,Result) then
            Result := false;
       end
     else
       Result := false;
    end;
  except
    Result := false;
  end;
end;

procedure TAttribute.SetAsBoolean (value: boolean);
begin
  try
    case RealType of
      fldRBoolean :
        CtnSetBoolProp(FOwner ,FieldInfo.FPropertyName,value);
    end;
  except
  end;
end;


function TAttribute.GetAsFloat : double;
begin
  try
    case RealType of
     fldRDouble:
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,Result) then
            Result := 0;
       end
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsFloat (value: double);
begin
  try
    case RealType of
      fldRDouble :
        CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,value);
    end;
  except
  end;
end;

function TAttribute.GetAsTime : TTime;
begin
  try
    case RealType of
     fldRTime:
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,Double (Result)) then
            Result := 0;
       end
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsTimeStamp(Value: integer);
var
  TimeStamp: TTimeStamp;
  Data : TDateTime;

begin
  TimeStamp.Time := Value;
  TimeStamp.Date := DateDelta;
  Data := TimeStampToDateTime(TimeStamp);
  SetAsTime (Data);
end;

function TAttribute.GetAsTimeStamp : integer;
var
  TimeStamp: TTimeStamp;
begin
  TimeStamp := DateTimeToTimeStamp(GetAsTime);
  Result := TimeStamp.Time;
end;

procedure TAttribute.SetAsTime (value: TTime);
var
 D : TDateTime;

begin
  D := Value;
  Value := Value - (trunc(D));
  try
    case RealType of
      fldRTime :
        begin
          CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,value);
        end;
    end;
  except
  end;
end;

function TAttribute.GetAsDate : TDate;
begin
  try
    case RealType of
     fldRDate:
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,Double (Result)) then
            Result := 0;
       end
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsDate (value: TDate);
begin
  try
    case RealType of
      fldRDate :
        CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,Value);
    end;
  except
  end;
end;

function TAttribute.GetAsDateTime : TDateTime;
begin
  try
    case RealType of
     fldRDateTime,
     fldRDate,
     fldRTime:
       begin
         if not CtnGetRealProp(FOwner ,FieldInfo.FPropertyName,Double (Result)) then
            Result := 0;
       end
     else
       Result := 0;
    end;
  except
    Result := 0;
  end;
end;

procedure TAttribute.SetAsDateTime (value: TDateTime);
begin
  try
    case RealType of
      fldRDateTime,
      fldRDate,
      fldRTime :
        CtnSetRealProp(FOwner ,FieldInfo.FPropertyName,value);
    end;
  except
  end;
end;

procedure TAttribute.CreateCtnFieldDef (ADataSet : TDataset; AfldNo : word);
var
  iSize     : word;

begin
  iSize := 0;
  case RealType of
    fldRFont:
			//iSize := FieldInfo.Size+1;
			iSize :=  FieldInfo.Size;
    fldRString,fldRFileName,fldRMultiDictio :
      begin
			 // iSize := FieldInfo.Size+1;
			 iSize :=  FieldInfo.Size;
        if iSize = 1 then
           iSize := 31;
      end;
  end;

  with ADataset.FieldDefs.AddFieldDef do
  begin
    FieldNo := AFldNo;
    Name := Fieldinfo.FieldName;
    DataType := DbiBPFieldTypeMap[RealType];
    Size := iSize;
  end;
end;

procedure TAttribute.DoPrepareDictionary;
var
 i : integer;
  dic : TListeRessource;

begin
  if FFieldInfo.Dictionary = diDicvide then exit;
{$ifndef android}
  if FOwner.CtnSession <> nil then
     Dic := FOwner.CtnSession.Dictionnaires as TListeRessource
    else
{$endif}
     Dic := Dictionnaires;
  if Assigned (Dic) then
     Dic.Charge (FFieldInfo.IdDictionary,cLangage,0,i,False,fOwner.AliasDatabase);
end;

destructor TAttributeEX.Destroy;
begin
  inherited Destroy;
end;

function TAttributeEx.GetAsVariant : variant;
begin
  Result := GetAsString;
end;

procedure TAttributeEx.SetAsVariant (value : variant);
begin
  if VarIsNull(value) then
     SetAsString('')
   else  
     SetAsString(value);
end;

constructor TStringAttribute.Create (AOwner : TCustomCtnObject);
begin
  inherited Create (AOwner);
end;
  
procedure TStringAttribute.CopyValueTo (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then exit;
  TDBCtnFieldValues(ValueObject).fstringvalue := LeftStr(FValue,250);
end;

procedure TStringAttribute.CopyValueFrom (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then
     FValue := ''
   else
     FValue := TDBCtnFieldValues(ValueObject).fstringvalue;
end;

procedure TStringAttribute.SetAsString(value : string);
begin
  FValue := value;
end;

function TStringAttribute.GetAsString : string;
begin
  Result := FValue;
end;

procedure TIntegerAttribute.CopyValueTo (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then exit;
  TDBCtnFieldValues(ValueObject).fintegervalue := FValue;
end;

procedure TIntegerAttribute.CopyValueFrom (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then
     FValue := 0
   else
     FValue := TDBCtnFieldValues(ValueObject).fintegerValue;
end;

function TIntegerAttribute.GetAsString : string;
begin
  Result := IntToStr(fvalue);
end;

procedure TIntegerAttribute.SetAsString (value: string);
begin
  try
    FValue := StrToInt (value);
  except
  end;
end;

function TIntegerAttribute.GetAsDictioItem : string;
begin
  Result := inherited GetAsDictioItem;
end;

procedure TIntegerAttribute.SetAsDictioItem (value: string);
begin
  inherited SetAsDictioItem (value);
end;

function TIntegerAttribute.GetAsInteger : integer;
begin
  Result := FValue;
end;

procedure TIntegerAttribute.SetAsInteger (value: integer);
begin
  FValue := value;
end;

function TIntegerAttribute.GetAsLargeInt : int64;
begin
  Result := fvalue;
end;

procedure TIntegerAttribute.SetAsLargeint (value: int64);
begin
  FValue := value;
end;

function TIntegerAttribute.GetAsWord : Word;
begin
  Result := fvalue;
end;

procedure TIntegerAttribute.SetAsWord (value: Word);
begin
  FValue := value;
end;

function TIntegerAttribute.GetAsLongint : longint;
begin
  Result := fvalue;
end;

procedure TIntegerAttribute.SetAsLongint (value: longint);
begin
  FValue := value;
end;

procedure TBooleanAttribute.CopyValueTo (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then exit;
  TDBCtnFieldValues(ValueObject).fbooleanvalue := FValue;
end;

procedure TBooleanAttribute.CopyValueFrom (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then
     FValue := false
   else
     FValue := TDBCtnFieldValues(ValueObject).fBooleanValue;
end;

function TBooleanAttribute.GetAsString : String;
begin
  Result := strBoolean [fvalue];
end;

procedure TBooleanAttribute.SetAsString (value: string);
begin
  FValue := StrToBoolean (value);
end;

function TBooleanAttribute.GetAsBoolean : boolean;
begin
  Result := Fvalue;
end;

procedure TBooleanAttribute.SetAsBoolean (value: boolean);
begin
  FValue := value;
end;

procedure TDoubleAttribute.CopyValueTo (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then exit;
  TDBCtnFieldValues(ValueObject).fdoublevalue := FValue;
end;

procedure TDoubleAttribute.CopyValueFrom (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then
     FValue := 0
   else
     FValue := TDBCtnFieldValues(ValueObject).fDoubleValue;
end;

function TDoubleAttribute.GetAsString : string;
begin
  Result := FloatToStr (fvalue);
end;

procedure TDoubleAttribute.SetAsString (value: string);
begin
  if value = '' then
     fvalue := 0
   else
     FValue := StrToFloat (value);
end;

function TDoubleAttribute.GetAsFloat : double;
begin
  Result := fvalue;
end;

procedure TDoubleAttribute.SetAsFloat (value: double);
begin
  FValue := value;
end;

procedure TDateTimeAttribute.CopyValueTo (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then exit;
  TDBCtnFieldValues(ValueObject).fdatetimevalue := FValue;
end;

procedure TDateTimeAttribute.CopyValueFrom (ValueObject : TCustomCtnObject);
begin
  if not (ValueObject is TDBCtnFieldValues) then
     FValue := 0
   else
     FValue := TDBCtnFieldValues(ValueObject).fDateTimeValue;
end;

function TDateTimeAttribute.GetAsString : string;
begin
  Result := DateTimeToStr (FValue);
end;

procedure TDateTimeAttribute.SetAsString (value: string);
begin
  fValue := StrToDateTime (value);
end;

function TDateTimeAttribute.GetAsDate : TDate;
begin
  Result := trunc(fvalue);
end;

procedure TDateTimeAttribute.SetAsDate (value: TDate);
begin
  fValue := value;
end;

function TDateTimeAttribute.GetAsTime : TTime;
begin
  Result := fvalue;
end;

procedure TDateTimeAttribute.SetAsTime (value: TTime);
begin
  fValue := value;
end;

function TDateTimeAttribute.GetAsTimeStamp : integer;
begin
end;

procedure TDateTimeAttribute.SetAsTimeStamp (value: integer);
begin
end;

function TDateTimeAttribute.GetAsDateTime : TDateTime;
begin
  Result := FValue;
end;

procedure TDateTimeAttribute.SetAsDateTime (value: TDateTime);
begin
  FValue := value;
end;

function TDateTimeAttribute.GetAsInteger : integer;
begin
  Result := trunc(fvalue);
end;

procedure TDateTimeAttribute.SetAsInteger (value: integer);
begin
  FValue := value;
end;

{*************************************************************************
                          TAttributesList methods
**************************************************************************}

constructor TAttributesList.Create (AOwner : TCustomCtnObject);
begin
  inherited Create (false,dupIgnore);
  DestroyObjects := true;
  FOwner := AOwner;
  FIdRecordAttr := nil;
end;

destructor TAttributesList.Destroy;
begin
  FIdRecordAttr := nil;
  inherited Destroy;
end;

function TAttributesList.CreateAttribute (AFieldType : DbiBPFieldType): TAttribute;
begin
  case AFieldType of
    fldRString : Result := TStringAttribute.Create (FOwner);
    fldRFileName : Result := TFileNameAttribute.Create (FOwner);
    fldRMultiDictio : Result := TMultiDictioAttribute.Create (FOwner);
    fldRBoolean : Result := TBooleanAttribute.Create (FOwner);
    fldRWord,
    fldRInteger,
    fldRSmallInt,
    fldRAutoInc,fldRPxAutoInc,
    fldRLongint : Result := TIntegerAttribute.Create (FOwner);
    fldRLargeInt : Result := TInt64Attribute.Create (FOwner);
    fldRColor : Result := TIntegerAttribute.Create (FOwner);
    fldRDate,fldRTime, fldRDateTime : Result := TDateTimeAttribute.Create (FOwner);
    fldRDouble,fldRExtended : Result := TDoubleAttribute.Create (FOwner);
    fldRXML,fldRHTML,fldRRTF,fldRMemo : Result := TMemoAttribute.Create (FOwner);
    fldRBinary,
    fldRBitMap,
    fldRJPEG,fldRImage,fldRSound,fldRStringList,
    fldRArrayOfReal48,fldRArrayOfSmallInt,fldRArrayOfDouble,
    fldRArrayOfByte,fldRFont,
    fldRUnknown : Result := TAttribute.Create (FOwner);
    else
    Result := TAttribute.Create (FOwner);
  end;
end;

function AttributesListPositionSort(List: TStringList; Index1, Index2: Integer): Integer;
var
  Attr1,Attr2 : TAttribute;

begin
  Attr1 := List.Objects[Index1] as TAttribute;
  Attr2 := List.Objects[Index2] as TAttribute;
  if Attr1.FfieldInfo.FPosition = Attr2.FfieldInfo.FPosition then
     Result := 0
   else
  if Attr1.FfieldInfo.FPosition > Attr2.FfieldInfo.FPosition then
     Result := 1
   else
     Result := -1;
end;

function AttributesListDisplayOrderSort(List: TStringList; Index1, Index2: Integer): Integer;
var
  Attr1,Attr2 : TAttribute;

begin
  Attr1 := List.Objects[Index1] as TAttribute;
  Attr2 := List.Objects[Index2] as TAttribute;
  if Attr1.FfieldInfo.FDisplayOrder = Attr2.FfieldInfo.FDisplayOrder then
     Result := 0
   else
  if Attr1.FfieldInfo.FDisplayOrder > Attr2.FfieldInfo.FDisplayOrder then
     Result := 1
   else
     Result := -1;
end;

procedure TAttributesList.OrderPositionList;
begin
  CustomSort(AttributesListPositionSort);
end;

procedure TAttributesList.OrderDisplayOrderList;
begin
  CustomSort(AttributesListDisplayOrderSort);
end;

procedure TAttributesList.CreateFieldFromProperty (const APropName : string; Prop : PPropInfo);
var
  Attr : TAttribute;
  PropNo : smallInt;
  PropName : String;
  Reference : TCtnBlobFieldClass;


begin
  PropName := PropertyFieldName (APropName);
  PropNo := PropertyFieldNo (APropName);

  Attr := ItemByName (PropName);
  if Attr <> nil then
     begin
       if Attr.IsBlob then
          begin
            if Attr.Blob = nil then
               begin
               end;
          end;

       if Attr.FieldInfo = nil then
          begin
            Attr.FieldInfo := FOwner.FieldInfoByName (PropName);
            with Attr.FieldInfo do
            begin
              FPropertyName := APropName;

             if fPosition = 0 then
                begin
                  if PropNo <> 0 then
                     FPosition := PropNo
                   else
                     FPosition := Count;
                end;
              if fDisplayOrder =0 then
                 fDisplayOrder := fPosition;

              FieldName := PropName;
              Visible := true;
              RealType := GetRealFieldType(FOwner);
            end;
          end;
       exit;
     end;

  Attr := CreateAttribute (fldRUnknown);
  with Attr do
  begin
    FieldInfo := FOwner.FieldInfoByName (PropName);
    with FieldInfo do
    begin
      FPropertyName := APropName;
      if fPosition = 0 then
         begin
           if PropNo <> 0 then
              FPosition := PropNo
            else
              FPosition := Count;
         end;

      if fDisplayOrder = 0 then
         fDisplayOrder := fPosition;

      FieldName := PropName;
      RealType := GetRealFieldType (FOwner);
    end;

    if IsBlob then
       begin
         if FieldInfo.RealType = fldrFont then
            begin
//              SetFont (TFont.Create);
            end
          else
         if Blob = nil then
            begin
              Reference := TCtnBlobFieldClass(GetTypeData(Prop^.PropType^).ClassType);

              if Assigned (Reference) then
                 Blob := TCtnBlobField(Reference.Create);
            end;
       end;

  end;

  if (PropNo > 0) and (PropNo < Count)  then
     InsertObject (PropNo-1,PropName,Attr)
   else
     AddObject (PropName,Attr);
end;

function TAttributesList.CreateDbCalcField( AOwner : TComponent; ADataSet : TDataset; const FieldName : string;
                                            FieldClass : TFieldClass; Size : Word ) : TField;
begin
  Result := ADataset.FindField (FieldName);
  if Result = nil then
  begin
    if FieldClass = nil then
      DataBaseErrorFmt (SUnknownFieldType, [FieldName]);

    Result := FieldClass.Create( AOwner );
    try
      Result.FieldName := FieldName;
      if ( Result is TStringField ) or
         ( Result is TBCDField ) or
         ( Result is TBlobField ) or
         ( Result is TBytesField ) or
         ( Result is TVarBytesField ) then
      begin
        Result.Size := Size;
      end;
      Result.Calculated := True;
      Result.Dataset := ADataset;
      Result.Name := ADataset.Name + '.'+FieldName;
    except
      Result.Free;
      raise;
    end;
  end;
end;

procedure TAttributesList.Notification( AComponent : TComponent; Operation : TOperation );
var
  i : integer;
  Att : TAttribute;

begin
  if Operation <> opRemove then exit;
//  if AComponent is TIBCtnField then
  if AComponent is TField then
     begin
       for i := 0 to Count-1 do
       begin
         Att := Fields [i];
         if Att._FDbField = AComponent then
            begin
              Att._FDbField := nil;
              FSetupDBFields := false;
              Break;
            end;
       end;
     end;
end;

function TAttributesList.CreateDbField(AOwner : TComponent; ADataSet : TIBCtnDataset; const FieldName : string ) : TIBCtnField;
var
  fDef : TFieldDef;

  function FindFields (name : String) : TFieldDef;
  var
    i : integer;

  begin
    Result := nil;
    for i := 0 to ADataset.FieldDefs.Count -1 do
    begin
      if AnsiSameText(ADataset.FieldDefs.Items [i].Name,Name) then
         begin
           Result := ADataset.FieldDefs.Items [i];
           Break;
         end;
    end;
  end;

begin
  Result := ADataset.FindField (FieldName);

  if Result = nil then
     begin
      try
        fDef := FindFields (Fieldname);
        if fdef <> nil then
           begin
             Result := fdef.CreateField (AOwner);
//        Result := ADataset.FieldDefs.Find (FieldName).CreateField (AOwner);
             if ADataset.Name <> '' then
                Result.Name := ADataset.Name + FieldName;
           end;
      except
        Result := nil;
      end;
    end;
end;

procedure TAttributesList.CreateDbFields (AOwner : TComponent; ADataSet : TIBCtnDataset);
var
  JLIG : integer;
  Att : TAttribute;
  T : boolean;

begin
  T := false;
  if not Assigned (ADataset) then exit;
  for JLIG := 0 to Count-1 do
  begin
    Att := Fields [JLIG];
    with Att,FieldInfo do
    begin
      if ((DBFieldinfo in [dbftOutput,dbftInputOutput])
         or (JLIG <= FOwner.KeyFieldCount))
         and not (DBFieldinfo in [dbftNone]) then
         begin
           _FDbField := CreateDBField (AOwner, ADataset,FieldName);
           if Assigned (_FDbField) then
              T := true;
         end;
    end;
  end;
  FSetupDBFields := T;
end;

procedure TAttributesList.DestroyDbFields;
var
  JLIG : integer;
  Att : TAttribute;

begin
  for JLIG := 0 to Count-1 do
  begin
    Att := Fields [JLIG];
    with Att do
    begin
      if Assigned (_FDbField) then
         begin
           if _fdbField.owner <> nil then   // bug hectorlib 29/08/07 HE
              _FDbField.Free;
           _FDbField := nil;
         end;
    end;
  end;
  FSetupDBFields := false;
end;

procedure TAttributesList.CreateCtnFieldsDef (ADataSet : TDataset);
var
  i : integer;
  Att : TAttribute;

begin
  for i := 0 to Count-1 do
  begin
    Att := Fields [i];
    Att.CreateCtnFieldDef (ADataset,i+1);
  end;
end;

procedure TAttributesList.DoPrepareDictionary;
var
  i : integer;

begin
  for i := 0 to Count-1 do
    Fields [i].DoPrepareDictionary;
end;

function TAttributesList.ItemByName (const AName : string) : TAttribute;
var
  ILIG : integer;

begin
  Result := nil;
  for ILIG := 0 to Count-1 do
  begin
    Result := Fields [ILIG];
    if AnsiSameText (Result.Name,AName) then
       break
     else
       Result := nil;
  end;
end;

procedure TAttributesList.GetFieldNames (List: TStrings);
var
  i : integer;

begin
  if not Assigned (List) then exit;
  List.Clear;
  for i := 0 to Count-1 do
    List.Add (Fields[i].Name);
end;

function TAttributesList.GetKeyNameIdRecord : string;
begin
  Result := FOwner.TableName;
end;

procedure TAttributesList.SetNameIDRecord (const value : string);
var
  A : TAttribute;

begin
  if (NameIdRecord = value) and (FIdRecordAttr <> nil) then exit;
  CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDRecord := value;
  A := ItemByName (value);
  FIdRecordAttr := A;
  if Assigned (A) then
     if Assigned (A.FFieldInfo) then
        FIdRecordAttr.FFieldInfo.RealType := fldRAutoInc;
end;

function TAttributesList.GetNameIDRecord : string;
begin
  Result := CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDRecord;
end;

procedure TAttributesList.SetSQLOrderByStatement (const value : string);
begin
  CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].SQLOrderByStatement := value;
end;

function TAttributesList.GetSQLOrderByStatement : string;
begin
  Result := CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].SQLOrderByStatement;
end;

procedure TAttributesList.SetNameIDObject (const value : string);
begin
  if (NameIdObject = value) and (FIdObjectAttr <> nil) then exit;
  CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDObject := value;
  FIDObjectAttr := ItemByName (value);
end;

function TAttributesList.GetNameIDObject : string;
begin
  Result := CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDObject;
end;

procedure TAttributesList.SetNameIDOrdre (const value : string);
begin
  if (NameIdOrdre = value) and (FIdOrdreAttr <> nil) then exit;
  CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDOrdre := value;
  FIDOrdreAttr := ItemByName (value);
end;

function TAttributesList.GetNameIDOrdre : string;
begin
  Result := CtnClassInfoList.ClassFieldInfoList[FOwner.ClassName].NameIDOrdre;
end;

function TAttributesList.GetFields (index : integer):TAttribute;
begin
  Result := nil;
  if index >= count then
     exit;
  Result := Objects [index] as TAttribute;
end;


function TAttributesList.GetIDRecordValue : longint;
begin
  Result := 0;
  if FIdRecordAttr <> nil then
     Result := FIdRecordAttr.AsLongint;
end;

procedure TAttributesList.SetIDRecordValue  (value: longint);
begin
  if FIdRecordAttr <> nil then
     FIdRecordAttr.AsLongint := value;
end;

function TAttributesList.GetIDObjectValue : longint;
begin
  Result := 0;
  if FIDObjectAttr <> nil then
     Result := FIDObjectAttr.AsLongint;
end;

procedure TAttributesList.SetIDObjectValue (value : longint);
begin
  if FIDObjectAttr <> nil then
     FIDObjectAttr.AsLongint := value;
end;

function TAttributesList.GetIDOrdreValue : longint;
begin
  Result := 0;
  if FIDOrdreAttr <> nil then
     Result := FIDOrdreAttr.AsLongint;
end;

procedure TAttributesList.SetIDOrdreValue (value : longint);
begin
  if FIDOrdreAttr <> nil then
     FIDOrdreAttr.AsLongint := value;
end;

procedure TAttributesList.CopyContentfrom (Source : TAttributesList; FieldNames,WithoutFieldNames : array of string);
var
  I  : Integer;
  CountTmp : Integer;
  AttrSource,AttrDest : TAttribute;
  SameClass : boolean;


begin
  SameClass := false;
  if (Length(FieldNames) = 0) {or (Length(WithoutFieldNames) = 0)} then exit;
   if FieldNames[0] <> '*' then
      begin
        try
          for I := low(FieldNames) to High(FieldNames) do
          begin
            AttrSource := Source.ItemByName (FieldNames[i]);
            AttrDest := ItemByName (AttrSource.Name);
            if not StrInArray (AttrDest.Name,WithOutFieldNames) then
               AttrDest.CopyContentFrom (AttrSource);
          end;
        except
        end;
      end
    else
      begin
        if SameClass then
           begin
             if Count > Source.Count then
                CountTmp := Source.Count
              else
                CountTmp := Count;
           end
         else
           CountTmp := Count;

        try
          for I := 0 to CountTmp-1 do
          begin
            if SameClass then
               Fields [I].CopyContentFrom (Source.Fields [I])
             else
               begin
                 AttrDest := Fields [I];
                 AttrSource := Source.ItemByName (AttrDest.Name);
                 if not StrInArray (AttrDest.Name,WithOutFieldNames) then
                    AttrDest.CopyContentFrom (AttrSource);
               end;
          end;
        except
        end;
      end;
end;

procedure TAttributesList.CopyContentfrom (Source : TAttributesList; CopyKeyField : boolean);
var
  I  : Integer;
  CountTmp : Integer;
  AttrSource,AttrDest : TAttribute;
  SameClass : boolean;
  KeyFieldCount : integer;
  CtnMasterFields : String;
  j : integer;
  s : array of String;


begin
(*
  if Source.FOwner is FOwner.ClassType then
     SameClass := true
   else
     SameClass := false;
*)
// Gestion des listes d'attributs dont l'ordre a changé (locate)
  SameClass := false;
  KeyFieldCount := 0;
  CtnMasterFields := '';
  if not CopyKeyField then
     begin
       if FOWner.FCtnMaster <> nil then
          begin
            KeyFieldCount := FOwner.FCtnMaster.KeyFieldCount;
            CtnMasterFields := FOwner.FCtnMaster.CtnMasterFields;
          end
        else
       if FOWner.FCtnMasterSource <> nil then
          begin
            KeyFieldCount := FOwner.FCtnMasterSource.KeyFieldCount;
            CtnMasterFields := FOwner.FCtnMasterSource.CtnMasterFields;
          end
        else
          begin
            KeyFieldCount := FOwner.KeyFieldCount;
            CtnMasterFields := CtnMasterFields;
          end;
     end;
  setLength(s,KeyFieldCount);
  GetDelimitedText (s,CtnMasterFields);
  try
    if SameClass then
       begin
         if Count > Source.Count then
            CountTmp := Source.Count
          else
            CountTmp := Count;
       end
     else
       CountTmp := Count;
   except
   end;

   try
     for I := 0 to CountTmp-1 do
     begin
       if SameClass then
          begin
            if i > KeyFieldCount then
               Fields [I].CopyContentFrom (Source.Fields [I]);
          end
        else
          begin
            AttrDest := Fields [I];
            if not StrInArray (AttrDest.Name,s) then
               begin
                 AttrSource := Source.ItemByName (AttrDest.Name);
                 AttrDest.CopyContentFrom (AttrSource);
               end;
          end;
     end;
   except
   end;
end;

procedure TAttributesList.ClearContent;
var
  i  : Integer;

begin
  for I := 0 to Count-1 do
    Fields [I].ClearContent;
end;

function TAttributesList.IsValid : boolean;
var
  i  : Integer;

begin
  result := false;
  for i := 0 to Count-1 do
  begin
    Result := Fields [i].isValid;
    if not Result then exit;
  end;
end;

procedure TAttributesList.ClearBlobs;
var
  I  : Integer;

begin
  for I := 0 to Count-1 do
    Fields [I].ClearBlob;
end;

procedure TAttributesList.WriteToStream (stream : TStream);
var
  I  : Integer;

begin
  for I := 0 to Count-1 do
    Fields [I].WriteToStream (stream);
end;

function TAttributesList.GetAsEdiXML: string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields[i].AsEdiXml;
//    TagStr (Fields[i].FfieldInfo.FFieldName, Fields [I].AsString);
end;

function TAttributesList.GetAsEdiXML2: string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields[i].AsEdiXml;
end;

function TAttributesList.GetAsCSV: string;
var
  I  : Integer;
begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields[i].FfieldInfo.FFieldName+':' + Fields [I].AsString+';';
end;

function TAttributesList.GetAsCSV2: string;
var
  I  : Integer;
begin
  Result := '';
  for I := fOwner.KeyFieldCount to Count-1 do
  begin
    if not AnsiSameText (fowner.NameIdrecord,Fields[i].FfieldInfo.FFieldName) then
      Result := Result + Fields[i].FfieldInfo.FFieldName+':' + Fields [I].AsString+';';
  end;
end;

function TAttributesList.GetAsString : string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields [I].AsString+',';
end;

function TAttributesList.GetAsString2 : string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields [I].AsString+#9;
end;

function TAttributesList.GetAttributesAsString : string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields [I].FieldInfo.DisplayLabel+',';
end;

function TAttributesList.GetAttributesAsString2 : string;
var
  I  : Integer;

begin
  Result := '';
  for I := 0 to Count-1 do
    Result := Result + Fields [I].FieldInfo.DisplayLabel+#9;
end;

procedure TAttributesList.ReadFromStream (stream : TStream);
var
  i : integer;
  Size: Integer;
  S: string;
  L : TStringList;
  O : TObject;

begin
  if not Assigned (stream) then exit;
  L := nil;
  try
    Size := Stream.Size - Stream.Position;
    SetString(S, nil, Size);
    Stream.Read(Pointer(S)^, Size);
    L := GetTextStrFromStream(S);
    for i := 0 to L.Count -1 do
    begin
      O := L.Objects[i];
      if Assigned (O) then
         begin
           Fields[i].AsStream := O as TStream;
           O.Free;
         end
       else
         Fields[i].AsString := L[i];
    end;
  finally
    L.Free;
  end;
end;

function TAttributesList.SelectColumns (AddTableName : Boolean = false) : string;
var
  i : integer;
  S : string;
  Attr : TAttribute;
  fPrefix : String;

begin
  S := '';
  fPrefix := self.FOwner.TablePrefix;

  for i := 0 to Count-1 do
  begin
    Attr := Fields [i];
    if ((Attr.DBFieldinfo in [dbftInput,dbftOutput,dbftInputOutput]) or
       (i<=FOwner.KeyFieldCount))
       and not (Attr.DBFieldinfo in [dbftNone])
       and (Attr.FieldInfo.DatabaseAccess)  then
       if s <> '' then
          S := S+','+fPrefix+Attr.Name
        else
          S := S+fprefix+Attr.Name;
  end;
  Result := S;
end;

function TAttributesList.GetTextStrFromStream(const Value: string) : TStringList;
var
{$ifndef android}
  P, Start: PAnsiChar;
{$else}
  P, Start: PChar;
{$endif}
  S: string;
  M : TMemoryStream;
  Size : integer;

begin
  Result := TStringList.Create;
  try
    P := Pointer(Value);
    if P <> nil then
      while P^ <> #0 do
      begin
        Start := P;
        while not (P^ in [#0, #10, #13]) do Inc(P);
         SetString(S, Start, P - Start);
        if LeftStr(S,8) = '[STREAM]' then
           begin
             Size := StrToInt (copy (S,9,Length (S)-8));
             M := TMemoryStream.Create;
             M.Write (P^,Size);
             inc (P,Size+1);
             Result.AddObject(S,M);
           end
         else
        if LeftStr(S,8) = '[OBJECT]' then
           begin
             Size := StrToInt (copy (S,9,Length (S)-8));
             M := TMemoryStream.Create;
             M.Write (P^,Size);
             inc (P,Size+1);
             Result.AddObject(S,M);
           end
         else
        if LeftStr(S,5) <> '[END]' then
           Result.Add(S);
        if P^ = #13 then Inc(P);
        if P^ = #10 then Inc(P);
      end;
  finally
  end;
end;

procedure TAttributesList.SetAsEdiXML(value: string);
begin

end;

procedure TAttributesList.SetAsEdiXML2(value: string);
begin

end;

procedure TAttributesList.SetAsCSV(value: string);
var
  l : TStringList;
  i : integer;
  s : String;
  Attr : TAttribute;

begin
  l := TStringList.Create;
  try
    l.NameValueSeparator := ':';
    l.delimiter := ';';
    l.DelimitedText := value;
    for I := 0 to l.count-1 do
    begin
      Attr := self.ItemByName(l.Names[i]);
      if Attr <> nil then
         Attr.AsString := l.ValueFromIndex[i]
    end;
  finally
    l.free;
  end;
end;

procedure TAttributesList.SetDBFieldInfo (Attributs : array of string; Value : TDBFieldInfoType);
var
  i : integer;
  Attr : TAttribute;

begin
  for i := 0 to High(Attributs) do
  begin
    Attr := self.ItemByName(Attributs[i]);
    if Attr <> nil then
       Attr.DBFieldInfo := value;
  end;
end;

procedure TAttributesList.ResetDBFieldInfo (Value : TDBFieldInfoType);
var
  i : integer;
  Attr : TAttribute;

begin
  for i := 0 to Count-1 do
  begin
    Attr := self.Fields[i];
    if Attr <> nil then
       Attr.DBFieldInfo := value;
  end;
end;

procedure TAttributesList.TransferFromTable;
var
  I : integer;
  Att : TAttribute;

begin
  if Assigned (FOwner.Model) then
     begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
       if FOWner.Model.isStoredProc then
          with FOWner.Model.Dataset as TIBCtnStoredProc do
          begin
//  Résultat unique
            I := FOwner.KeyFieldcount;
            Att := self.Fields [I];
            Att.GetValueFromParam (self,QSelect.Fields[0]);
          end
        else
{$endif}
{$endif}
          begin
            CreateDbFields (FOwner,FOwner.Model.Dataset);
            if FOwner.Model.Dataset <> nil then
               for I := 0 to Count-1 do
               begin
                 Att := Fields [I];
                 with Att do
                 begin
                   try
                     GetValueFromField (self,_FDBField);
                   except
                   end;
                 end;
               end;
          end;
     end;
end;

procedure TAttributesList.TransferToTable;
var
  I : integer;
  Att : TAttribute;

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not Assigned (FOwner.Model) then Exit;
  if FOwner.Model.isStoredProc then
     begin
     end
   else
{$endif}
     begin
       CreateDbFields (FOwner,FOwner.Model.Dataset);
       if FOwner.Model <> nil then
          for I := 0 to Count-1 do
          begin
            Att := Fields [I];
            if ((Att.DBFieldinfo in  [dbftInputOutput,dbftOutput]) or
               (i<=FOwner.KeyFieldCount))
               and not (Att.DBFieldinfo in [dbftNone])
               and (Att.FieldInfo.DatabaseAccess)  then
               with Att do
               begin
                 try
                   PutValueToField (self,_fDbField);
                 except
                 end;
               end;
          end;
     end;
{$endif}
end;

procedure TAttributesList.CreateAutoincValue;
var
  I : integer;
  Att : TAttribute;

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not Assigned (FOwner.Model) then Exit;
  if FOwner.Model.isStoredProc then
     begin
     end
   else
{$endif}
     begin
       CreateDbFields (FOwner,FOwner.Model.Dataset);
       if FOwner.Model <> nil then
          for I := 0 to Count-1 do
          begin
            Att := Fields [I];
            if att.FieldInfo.AutoInc then
               begin
                 if ((Att.DBFieldinfo in  [dbftInputOutput,dbftOutput]) or
                    (i<=FOwner.KeyFieldCount))
                    and not (Att.DBFieldinfo in [dbftNone])
                    and (Att.FieldInfo.DatabaseAccess)  then
                    with Att do
                    begin
                      try
                        CreateAutoIncValue (self,_fDbField);
                      except
                      end;
                    end;
               end;
          end;
     end;
{$endif}
end;

procedure TAttributesList.TransferToDataset (ADataset : TDataset);
var
  I : integer;
  Att : TAttribute;
  f : TField;

begin
  if ADataset <> nil then
    begin
      if not ADataset.Active then Exit;

      ADataset.Edit;
      for I := 0 to Count-1 do
      begin
        Att := Fields [I];
        if ((Att.DBFieldinfo in [dbftOutput,dbftInputOutput]) or
           (i<=FOwner.KeyFieldCount))
            and not (Att.DBFieldinfo in [dbftNone]) then
//            and (Att.FieldInfo.DatabaseAccess)  then
           begin
             if not (ADataset.State in [dsEdit,dsInsert]) then
                ADataset.Edit;
             with Att do
             begin
               try
                 f := ADataset.FindField (Att.Name);
                 if f <> nil then
                    PutValueToField (self,f);
               except
               end;
             end;
           end;
      end;
      if ADataset.State in [dsEdit,dsInsert] then
         ADataset.post;
    end;
end;

procedure TAttributesList.TransferFromDataset (ADataset : TDataset);
var
  I : integer;
  Att : TAttribute;
  f : TField;

begin
  if ADataset <> nil then
    begin
      if not ADataset.Active then Exit;
      for I := 0 to Count-1 do
      begin
        Att := Fields [I];
        with Att do
        begin
          try
            f := ADataset.FindField (Att.Name);
            if f <> nil then
               GetValueFromField (self,f);
          except
          end;
        end;
      end;
    end;
end;

procedure TAttributesList.TransferToKey;
var
  I : integer;
  Att : TAttribute;

begin
  if Count < FOwner.KeyFieldCount then
     FOwner.FKeyFieldCount := Count;
  if FOwner.Model <> nil then
    for I := 0 to FOwner.KeyFieldCount-1 do
    begin
      Att := Fields [I];
      with Att do
      begin
         try
           PutValueToField (self,_FDbField);
         except
         end;
      end;
    end;
end;

procedure TAttributesList.TransferToParams(ADataset : TDataset);
var
  I : integer;
  Att : TAttribute;

begin
  if fOwner.Model <> nil then
     fOwner.Model.TransfertToParams (aDataset,fOwner);
end;

procedure TAttributesList.TransferFromParams;
var
  I : integer;
  Att : TAttribute;

begin
  if FOwner.Model <> nil then
     fOwner.Model.TransfertFromParams;
end;

procedure TAttributesList.TransferMasterToParams (CtnMasterSource : TCustomCtnObject);
var
  I : integer;
  Att : TAttribute;
  l : TStringList;
  s1,s2 : string;
  j : integer;

begin
  l := nil;
  if FOwner.Model = nil then exit;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if FOwner.Model.isDataset then
     with FOwner.Model.Dataset (* as TCtnFIBDataset*) do
     try
       if FOwner.LinkFieldByName then
          begin
            l := TStringList.Create;
            GetDelimitedText(l, FOwner.CtnMasterFields);
          end;

       att := nil;
       for I := 0 to FOwner.Model.ParamsCount-1 do
       begin
         if FOwner.LinkFieldByName then
            begin
                for j := 0 to L.Count-1 do
                begin
                  s1 := leftPart(l[j]);
                  s2 := rightPart(l[j]);
                  if s2 = '' then s2:=s1;

                  if AnsiSameText(s2,FOwner.Model.ParamsName[i]) then
                     begin
                       Att := CtnMasterSource.Attributes.ItemByName (s1);
                       Break;
                     end
                   else
                  if AnsiSameText(s1,FOwner.Model.ParamsName[i]) then
                     begin
                       Att := CtnMasterSource.Attributes.ItemByName (s1);
                       Break;
                     end;

                end;
            end
          else
            Att := CtnMasterSource.Attributes.ItemByName (FOwner.Model.ParamsName[i]);

         if Assigned (Att) then
            with Att do
             try
               PutValueToParam (self,i);
             except
             end
           else
             begin
               Att := fOwner.Attributes.ItemByName (s1);
               if Att <> nil then
                  try
                    Att.PutValueToParam (self,i);
                  except
                  end

             end;
        end;
     finally
       if l <> nil then
          l.Free;
     end
   else
//    if FOwner.Model.Dataset is TCtnFIBStoredProc then
    if FOwner.Model.IsStoredProc then
       with FOwner.Model.Dataset do
       for I := 0 to FOwner.Model.ParamsCount-1 do
       begin
         Att := CtnMasterSource.Attributes.ItemByName (FOwner.Model.ParamsName[i]);
         if Assigned (Att) then
            with Att do
             try
               PutValueToParam (self,i);
             except
             end;
       end;
{$endif}
{$endif}
end;


{**********************************************}
{TCtnDatasetAttributesList}
{**********************************************}

procedure TCtnDatasetAttributesList.SetModified (value : boolean);
var
  i : integer;
  ObjTmp : TCustomCtnObject;

begin
  if FMasterOwner.Modified = value then exit;
  FMasterOwner.Modified := value;
  if Assigned (FMasterOwner.FObjectNodes) then
     begin
       for i := 0 to FMasterOwner.FObjectNodes.Count -1 do
         begin
           ObjTmp := FMasterOwner.FObjectNodes.ObjectItems [i];
           if ObjTmp.MergeToMaster then
              ObjTmp.Modified := Value;
         end;
     end;
end;

function TCtnDatasetAttributesList.GetFields (index : integer):TAttribute;
begin
  try
    if index >= Count then
       Result := nil
     else
       Result := Objects [index] as TAttribute;
  except
    Result := nil;
  end;
end;

procedure TCtnDatasetAttributesList.CreateCtnFieldsDef (ADataSet : TDataset);
var
  i : integer;
  Attr : TAttribute;

begin
  for i := 0 to Count-1 do
  begin
    Attr := Fields [i];
    Attr.CreateCtnFieldDef (ADataset,i+1);
  end;
end;

function TCtnDatasetAttributesList.GetAttrFromField (value : TField) : TAttribute;
var
  i : integer;
  Attr : TAttribute;

begin
  Result := nil;
  if Value = nil then exit;
  for i := 0 to Count-1 do
  begin
    Attr := Fields [i];
    if AnsiSameText (Attr.FieldInfo.FieldName, Value.FieldName) then
       begin
         Result := Attr;
         Break;
       end;
  end;
end;

function TCtnDatasetAttributesList.ItemByName (const AName : String) : TAttribute;
var
  ILIG : integer;

begin
  Result := nil;
  for ILIG := 0 to Count-1 do
  begin
    Result := Fields [ILIG];
    if CompareText (Result.Name,AName) = 0 then
       break
     else
       Result := nil;
  end;
end;

procedure TCtnDatasetAttributesList.OrderDisplayOrderList;
begin
  CustomSort(AttributesListDisplayOrderSort);
end;

{ TDataSetEnumerator }
constructor TDataSetEnumerator.Create(ADataSet: TCustomCtnDataset);
begin
  FDoFirst := True;
  FDataSet := ADataSet;
  FDataSet.Open;
end;

function TDataSetEnumerator.GetCurrent: TCustomCtnDataset;
begin
  Result := FDataSet;
end;

function TDataSetEnumerator.MoveNext: boolean;
begin
  if FDoFirst then
     begin
       FDoFirst := False;
       FDataSet.First;
     end
   else
     FDataSet.Next;
  Result := not FDataSet.EOF;
end;

{ TCustomCtnDataset }
(*
{Implémentation de l'enumérator}
function TCustomCtnDataset.GetEnumerator: TDataSetEnumerator;
begin
  Result := TDataSetEnumerator.Create( Self);
end;
*)
{ Affectation du CtnObject}
procedure TCustomCtnDataset.SetCtnObject (value : TCustomCtnObject);
var
  LastOpen : boolean;

begin
  LastOpen := Active;
  if FCtnObject <> Value then
     begin
       Active := false;
       if Assigned (FCtnObject) then
          FCtnObject.FCtnDataset := nil;

       FCtnObject := Value;
     end;

  if Assigned (FCtnObject) then
     begin
       FCtnObject.FCtnDataset := self;
       Active := LastOpen;
     end
   else
     Active := false;

  if Value <> nil then Value.FreeNotification(Self);
end;

function TCustomCtnDataset.GetCtnObjectList : TCtnObjectList;
begin
  Result := nil;
  if Assigned (FCtnObject) then
     if (not FCtnObject.Child) then
        begin
          if Filtered then
              Result := FSelectedObjectList
            else
              Result := FCtnObject.CtnParentList;
        end;
end;

function TCustomCtnDataset.GetInternalCtnObjectList : TCtnObjectList;
begin
  Result := nil;
  if Assigned (FCtnObject) then
     if (not FCtnObject.Child) then
        begin
          Result := FCtnObject.CtnParentList;
        end;
end;

procedure TCustomCtnDataset.Notification( AComponent : TComponent; Operation : TOperation );
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove ) and ( AComponent = FCtnObject ) then
     begin
       ClearBuffers;
       FCtnObject := nil;
     end;
end;

procedure TCustomCtnDataSet.SetFiltered(Value: Boolean);
var
  ObjectList : TCtnObjectList;

begin
  if Value = Filtered then exit;
  ObjectList := GetInternalCtnObjectList;
  if ObjectList = nil then Exit;
  if Value then
     begin
       if FSelectedObjectList = nil then
          FSelectedObjectList := TCtnObjectList.Create (self);
       DoFilter;
       FSelectedObjectList.fDetail := ObjectList.fDetail;
       FSelectedObjectList.fMaster := ObjectList.fMaster;
       ObjectList.fDetail := nil;
       ObjectList.fMaster := nil;
     end
   else
     begin
       FSelectedObjectList.Clear;
       ObjectList.fDetail := FSelectedObjectList.fDetail;
       ObjectList.fMaster := FSelectedObjectList.fMaster;
       FSelectedObjectList.fDetail := nil;
       FSelectedObjectList.fMaster := nil;
(*
       FSelectedObjectList.Free;
       FSelectedObjectList := nil;
*)
     end;
  inherited SetFiltered (value);
  First;
  Refresh;
end;

procedure TCustomCtnDataset.DoFilter;
var
  i : integer;
  ObjectList : TCtnObjectList;
  ObjTmp : TCustomCtnObject;
  isSelected : boolean;

begin
  if csDestroying in ComponentState then
     exit;

  if Active then
     begin
       CheckBrowseMode;
        ObjectList := GetInternalCtnObjectList;
        Self.First;
        for i := 0 to ObjectList.Count -1 do
        begin
          ObjTmp := ObjectList.ObjectItems [i];
          CtnObject.CopyContentFrom (ObjTmp);
          isSelected := True;
          
          if Assigned(OnFilterRecord) then
             OnFilterRecord(Self,isSelected);
          if isSelected then
             FSelectedObjectList.Add (ObjTmp);
          if not Self.Eof then Self.Next;
        end;
     end;
end;

{ - méthode surchargée du TDataset}
{$ifdef ver185}
function TCustomCtnDataSet.GetRecord(Buffer: PChar; GetMode: TGetMode; DoCheck: Boolean): TGetResult;
{$else}
{$ifndef android}
function TCustomCtnDataSet.GetRecord(Buffer: TRecordBuffer; GetMode: TGetMode; DoCheck: Boolean): TGetResult;
{$else}
function TCustomCtnDataSet.GetRecord(Buffer: TRecBuf; GetMode: TGetMode; DoCheck: Boolean): TGetResult;
{$endif}
{$endif}
var
  ObjectList : TCtnObjectList;
  ObjTmp : TCustomCtnObject;
  Rec : longint;

begin
  Result := grError;
  if not Assigned (FCtnObject) then
     begin
       PDatasetBuffer (Buffer)^.Buffer := nil;
       exit;
     end;
  ObjectList := CtnObjectList;
  Result := grOK;
  Rec := RecordCount;
  case GetMode of
    gmNext:
      begin
        if FCurRec >= Rec - 1 then
           begin
             Result := grEOF;
             FCurRec := Rec;
           end
        else
           begin
             Inc(FCurRec);
           end;
      end;
    gmPrior:
      begin
        if FCurRec <= 0 then
           begin
             Result := grBOF;
             FCurRec := -1;
           end
         else
           begin
             Dec(FCurRec);
           end;
      end;
    gmCurrent:
      begin
        if (not Assigned (ObjectList)) and (FCurRec = -1) then
           begin
             FCurRec := 0;
           end;
        if (FCurRec < 0) or (FCurRec >= Rec) then
           Result := grError;
      end;
  end;

  if Result = grOK then
     begin
       if Assigned (ObjectList) then
          begin
            ObjTmp := ObjectList.ObjectItems [FCurRec];

            if Assigned (ObjTmp) then
               PDatasetBuffer (Buffer)^.Buffer := ObjTmp.CtnDatasetAttributes
             else
               PDatasetBuffer (Buffer)^.Buffer := nil;
          end
        else
          PDatasetBuffer (Buffer)^.Buffer := FCtnObject.CtnDatasetAttributes;

       GetCalcFields(Buffer);

       with PDatasetBuffer(Buffer)^.Bookmark do
       begin
         BookmarkFlag := bfCurrent;
         RecordNumber := FCurRec;
       end;
     end;
end;

{ - méthode surchargée du TDataset}
{$ifdef ver185}
procedure TCustomCtnDataset.InitRecord(Buffer: PChar);
{$else}
{$ifndef android}
procedure TCustomCtnDataset.InitRecord(Buffer: TrecordBuffer);
{$else}
procedure TCustomCtnDataset.InitRecord(Buffer: TRecBuf);
{$endif}
{$endif}
begin
  inherited InitRecord(Buffer);
  with PDatasetBuffer(Buffer)^.Bookmark do
  begin
    BookMarkFlag := bfInserted;
    RecordNumber := -1;
  end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.DoAfterScroll;
var
  ObjectList : TCtnObjectList;
  Ctn : TCustomCtnObject;

begin
  if Assigned (FCtnObject) then
     if FCurRec+1 > 0 then
        begin
          ObjectList := CtnObjectList;
          if Assigned (ObjectList) then
             if (FCurRec+1 > 0) and (FCurRec+1 <= ObjectList.Count) then
                begin
                  Ctn := ObjectList.ObjectItems [FCurRec];
                  if Assigned (Ctn) then
                     begin
                       ObjectList.CtnDetail._CopyContentfrom (Ctn,true);
                       ObjectList.CtnDetail.Modified := Ctn.Modified;
                       Ctn.ScrollCtnDataset;
                     end;
                end;

//          inherited DoAfterScroll;
        end
      else
        begin
          ObjectList := CtnObjectList;
          if Assigned (ObjectList) then
             if (ObjectList.Count<>0) then
                begin
                  Ctn := ObjectList.ObjectItems [0];
                  if Assigned (Ctn) then
                     begin
                       ObjectList.CtnDetail._CopyContentfrom (Ctn,true);
                       ObjectList.CtnDetail.Modified := Ctn.Modified;
                       Ctn.ScrollCtnDataset;
                     end;
                end;

        end;

  if not ControlsDisabled then
     inherited DoAfterScroll;
end;

procedure TCustomCtnDataset.DoBeforeScroll;
begin
  if not ControlsDisabled then
     inherited DoBeforeScroll;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.DoAfterOpen;
begin
  inherited DoAfterOpen;
//  DoAfterScroll;
end;

procedure TCustomCtnDataSet.InternalRefresh;
begin
//  ClearBuffers;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.ClearBuffers;
begin
  inherited ClearBuffers;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalOpen;
begin
  if not Assigned (FCtnObject) then exit;
  FOpen := false;
  FCurRec := -1;             // Initially positioned on the BOF crack
  // Tell TDataSet how big our Bookmarks are (REQUIRED) }
  BookMarkSize := SizeOf (TRecInfo);
  FRecordSize := SizeOf (TDatasetBuffer);

  InternalInitFieldDefs;
  if DefaultFields then
     CreateFields;

  BindFields(True);
  SetupFields;

  InitBufferPointers;

  if Designer <> nil then
     Designer.DataEvent( deFieldListChange, 0 );
  FOpen := true;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalClose;
begin
  FCurRec := -1;
  BindFields(False);
  if DefaultFields then
     DestroyFields;
  FOpen := false;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.InitBufferPointers;
begin
  FRecBufSize := FRecordSize+CalcFieldsSize;
end;

procedure TCustomCtnDataset.SetupFields;
var
  JLIG : integer;
  Att : TAttribute;
  AField : TField;

begin
  if not Assigned (FCtnObject.CtnDatasetAttributes) then exit;
  with FCtnObject.CtnDatasetAttributes do
  for JLIG := 0 to Count-1 do
  begin
    Att := Fields [JLIG];
    with Att,FieldInfo do
    begin
      AField := FindField (FieldName);

      if AField <> nil then
         with AField do
         begin
           AField.Alignment := FieldInfo.Alignment;
           AField.Visible := FieldInfo.Visible;
           AField.ReadOnly := FieldInfo.ReadOnly;
           AField.Required := FieldInfo.Required;
           AField.DefaultExpression := FieldInfo.DefaultExpression;
//           AField.ValidChars := FieldInfo.ValidChars;
           if FieldInfo.DisplayLabel <> '' then
              AField.DisplayLabel := FieldInfo.DisplayLabel;
           if FieldInfo.DisplayWidth <> -1 then
              AField.DisplayWidth := FIeldInfo.DisplayWidth;
(*
           if FieldInfo.DisplayRows <> -1 then
              AField.DisplayRows := FIeldInfo.DisplayRows;
*)
           if FieldInfo.EditMask <> '' then
              AField.EditMask := FIeldInfo.EditMask;

           if FieldInfo.Precision <> 0 then
              if AField is TFloatField then
                 TFloatField (AField).Precision := FIeldInfo.Precision;
           if FieldInfo.DisplayFormat <> '' then
              begin
                if AField is TDateTimeField then
                   TDateTimeField (AField).DisplayFormat := FIeldInfo.DisplayFormat;
                if AField is TNumericField then
                   TNumericField (AField).DisplayFormat := FIeldInfo.DisplayFormat;
              end;
           if FieldInfo.EditFormat <> '' then
              if AField is TNumericField then
                 TNumericField (AField).EditFormat := FIeldInfo.EditFormat;
           if FieldInfo.DisplayValues <> '' then
              if AField is TBooleanField then
                 TBooleanField (AField).DisplayValues := FIeldInfo.DisplayValues;
         end;
    end;
  end;
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataSet.IsCursorOpen: Boolean;
begin
  Result := FOpen;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalFirst;
begin
  FCurRec := -1;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalLast;
begin
  FCurRec := GetRecordCount;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.InternalCancel;
begin
  case State of
   dsInsert :
     begin
     end;
  end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalPost;
var
  ObjTmp : TCustomCtnObject;

begin
  FSaveChanges := True;
  { For inserts, update the data in the String list }
  case State of
   dsEdit :
     if Assigned (CtnObjectList) then
        begin
          if GetRecordCount = 0 then exit;
          ObjTmp := PDatasetBuffer(ActiveBuffer)^.Buffer.FMasterOwner;

          if Assigned(objtmp) then
             begin
               if Modified  then
                  ObjTmp.Modified := Modified;
               with CtnObjectList do
               begin
                 CtnDetail._CopyContentfrom (ObjTmp,true);
                 CtnDetail.Modified := ObjTmp.Modified;
               end;
             end;
        end
      else
        begin
          PDatasetBuffer(ActiveBuffer)^.Buffer.Modified := true;
          if Assigned (FCtnObject) then
             if Modified then
                FCtnObject.Modified := Modified;
        end;
   dsInsert :
     if Assigned (CtnObjectList) then
        begin
          ObjTmp := PDatasetBuffer(ActiveBuffer)^.Buffer.FMasterOwner;
          if Assigned(objtmp) then
             begin
               if Modified then
                  ObjTmp.Modified := Modified;
               with CtnObjectList do
               begin
                 FAddList.InsertTo (ObjTmp,FListe);
                 CreateNewIdObject(ObjTmp);
                 CreateNewIndexIdOrdre (IndexOfObject (ObjTmp));
                 CtnDetail._CopyContentfrom (ObjTmp,true);
                 CtnDetail.Modified := ObjTmp.Modified;
               end;
          end;
        end;
  end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalInsert;
begin
  inherited InternalInsert;
end;

{ - méthode surchargée du TDataset}
{$if compilerversion > 30}
{.$ifdef nextgen}
{$ifndef android}
//procedure TCustomCtnDataSet.InternalAddRecord(Buffer: TRecordBuffer; Append: Boolean);
procedure TCustomCtnDataSet.InternalAddRecord(Buffer: Pointer; Append: Boolean);
{$else}
procedure TCustomCtnDataSet.InternalAddRecord(Buffer: TRecBuf; Append: Boolean);
{$endif}
{$else}
procedure TCustomCtnDataSet.InternalAddRecord(Buffer: Pointer; Append: Boolean);
{.$endif}
{$ifend}
var
  ObjTmp  : TCustomCtnObject;
  oldFiltered : Boolean;

begin
  oldFiltered := filtered;
  try
    Filtered := False;
    if Assigned (CtnObjectList) then
       begin
         try
           ObjTmp := PDatasetBuffer(Buffer)^.Buffer.FMasterOwner;
           CtnObjectList.FAddList.InsertTo (ObjTmp,CtnObjectList.FListe);
           CtnObjectList.CreateNewIdObject (ObjTmp);
           CtnObjectList.CreateNewIndexIdOrdre (CtnObjectlist.IndexOfObject (ObjTmp));
           ObjTmp.Modified := true;
         except
         end;
       end;
  finally
    Filtered := oldFiltered;
  end;
end;

procedure TCustomCtnDataset.EmptyList;
var
  oldFiltered : Boolean;

begin
  oldFiltered := filtered;
  try
    Filtered := False;
    if Assigned (CtnObjectList) then
       begin
         CtnObjectList.SuppressAll;
       end
     else
       begin
       end;
  finally
    Filtered := oldFiltered;
  end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalDelete;
var
  ObjTmp  : TCustomCtnObject;
  oldFiltered : Boolean;

begin
  FSaveChanges := True;
  ObjTmp := PDatasetBuffer(ActiveBuffer)^.Buffer.FMasterOwner;
  oldFiltered := filtered;
  try
    Filtered := False;
    if Assigned (CtnObjectList) then
       begin
         CtnObjectList.Suppress (ObjTmp);
       end
     else
       ObjTmp.Suppress;
   finally
     Filtered := oldFiltered;
   end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.InternalInitFieldDefs;
begin
  FieldDefs.Clear;
  if FCtnObject <> nil then
     begin
       if Assigned (FCtnObject.CtnDatasetAttributes) then
          FCtnObject.CtnDatasetAttributes.CreateCtnFieldsDef (self);
     end;
end;

procedure TCustomCtnDataSet.InternalHandleException;
begin
  Application.HandleException(Self);
end;

{ - méthode surchargée du TDataset}
{$ifndef android}
procedure TCustomCtnDataSet.InternalGotoBookmark(Bookmark: Pointer);
{$else}
procedure TCustomCtnDataSet.InternalGotoBookmark(Bookmark: TBookMark);
{$endif}
begin
  FCurRec := PRecInfo(BookMark)^.RecordNumber;
end;

{$ifdef ver185}
procedure TCustomCtnDataSet.InternalSetToRecord(Buffer: PChar);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.InternalSetToRecord(Buffer: TRecordBuffer);
{$else}
procedure TCustomCtnDataSet.InternalSetToRecord(Buffer: TRecBuf);
{$endif}
{$endif}
begin
  InternalGotoBookmark(@PDatasetBuffer(Buffer)^.BookMark);
end;

{$ifdef ver185}
function TCustomCtnDataSet.GetBookmarkFlag(Buffer: PChar): TBookmarkFlag;
{$else}
{$ifndef android}
function TCustomCtnDataSet.GetBookmarkFlag(Buffer: TRecordBuffer): TBookmarkFlag;
{$else}
function TCustomCtnDataSet.GetBookmarkFlag(Buffer: TRecBuf): TBookmarkFlag;
{$endif}
{$endif}
begin
  Result := PDatasetBuffer(Buffer)^.BookMark.BookMarkFlag;
end;

{$ifdef ver185}
procedure TCustomCtnDataSet.SetBookmarkFlag(Buffer: PChar; Value: TBookmarkFlag);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.SetBookmarkFlag(Buffer: TRecordBuffer; Value: TBookmarkFlag);
{$else}
procedure TCustomCtnDataSet.SetBookmarkFlag(Buffer: TRecBuf; Value: TBookmarkFlag);
{$endif}
{$endif}
begin
  PDatasetBuffer(Buffer)^.BookMark.BookMarkFlag := Value;
end;

{$ifdef ver185}
procedure TCustomCtnDataSet.GetBookmarkData(Buffer: PChar; Data: Pointer);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.GetBookmarkData(Buffer: TRecordBuffer; Data: TBookmark);
{$else}
procedure TCustomCtnDataSet.GetBookmarkData(Buffer: TRecBuf; Data: TBookMark);
{$endif}
{$endif}
var
  P : PRecInfo;

begin
  P := @PDatasetBuffer(Buffer)^.BookMark;
{$ifndef android}
  Move (P^,Data[0],BookMarkSize);
{$else}
{$endif}
end;

(*
function TCustomCtnDataset.GetBookmarkStr: TBookmarkStr;
var
  P : PRecInfo;
begin
  if BookmarkAvailable then
  begin
    SetLength(Result, BookmarkSize);
    P := @PDatasetBuffer(ActiveBuffer)^.BookMark;
    Result := IntToStr (P.Bookmark);
  end
  else
    Result := '';
end;
*)

{$ifdef ver185}
procedure TCustomCtnDataSet.SetBookmarkData(Buffer: PChar; Data: Pointer);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.SetBookmarkData(Buffer: Trecordbuffer; Data: Pointer);
{$else}
procedure TCustomCtnDataSet.SetBookmarkData(Buffer: TRecBuf; Data: TBookMark);
{$endif}
{$endif}
begin
  PDatasetBuffer(Buffer)^.BookMark := PRecInfo (Data)^;
end;

function TCustomCtnDataset.BookmarkValid(Bookmark: TBookmark): Boolean;
var
  R : integer;
  ObjectList : TCtnObjectList;

begin
  Result := false;
  if BookMark <> nil then
  begin
    R := PRecInfo(BookMark)^.RecordNumber;
    ObjectList := CtnObjectList;
    if Assigned (ObjectList) then
       Result := (R > 0) and (R <= ObjectList.GetCount);
  end;
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataSet.CompareBookmarks(Bookmark1, Bookmark2: TBookmark): Integer;
var
 R1,R2 : integer;

begin
  Result := 0;
  R1 := PRecInfo(BookMark1)^.RecordNumber;
  if BookMark2 <> nil then
     R2 := PRecInfo(BookMark2)^.RecordNumber
   else
     begin
       Result := -1;
       exit;
     end;

  if R1 = R2 then
     Result := 0
   else
     if R1 > R2 then
        Result := 1
      else
      if R1 < R2 then
         Result := -1;
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataSet.GetRecordSize: Word;
begin
  Result := FRecordSize;
end;

{ - méthode surchargée du TDataset}
{$ifdef ver185}
function TCustomCtnDataSet.AllocRecordBuffer: PChar;
{$else}
{$ifndef android}
function TCustomCtnDataSet.AllocRecordBuffer: TRecordBuffer;
{$else}
function TCustomCtnDataSet.AllocRecBuf: TRecBuf;
{$endif}
{$endif}
begin
{$ifndef android}
  Result := AllocMem(FRecBufSize);
{$else}
  Result := integer(AllocMem(FRecBufSize));
{$endif}
end;

{ - méthode surchargée du TDataset}
{$ifdef ver185}
procedure TCustomCtnDataSet.FreeRecordBuffer(var Buffer: PChar);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.FreeRecordBuffer(var Buffer: TRecordbuffer);
{$else}
procedure TCustomCtnDataSet.FreeRecBuf(var Buffer: TRecBuf);
{$endif}
{$endif}
begin
{$ifndef android}
  FreeMem(Buffer);
  Buffer := nil;
{$else}
  FreeMem(pointer(Buffer));
  Buffer := 0;
{$endif}
end;

{$ifdef ver185}
procedure TCustomCtnDataSet.ClearCalcFields(Buffer: PChar);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.ClearCalcFields(Buffer: TRecordBuffer);
{$else}
procedure TCustomCtnDataSet.ClearCalcFields(Buffer: TRecBuf);
{$endif}
{$endif}
begin
{$ifndef android}
  FillChar(Buffer[RecordSize], CalcFieldsSize, 0);
{$else}
//  FillChar(pointer(Buffer[RecordSize]), CalcFieldsSize, 0);
{$endif}
end;


function TCustomCtnDataSet.InsertedObject : TCustomCtnObject;
var
  oldFiltered : Boolean;

begin
  Result := nil;
  oldFiltered := Filtered;
  try
    Filtered := False;
    if Assigned (CtnObjectList) then
       if Assigned (CtnObjectList.FAddList) then
          if CtnObjectList.FAddList.Count > 0 then
             Result := CtnObjectList.FAddList.Objects[0] as TCustomCtnObject;
  finally
    Filtered := oldFiltered;
  end;
end;


{ - méthode surchargée du TDataset}
{$ifdef ver185}
procedure TCustomCtnDataSet.InternalInitRecord(Buffer: PChar);
{$else}
{$ifndef android}
procedure TCustomCtnDataSet.InternalInitRecord(Buffer: TRecordbuffer);
{$else}
procedure TCustomCtnDataSet.InternalInitRecord(Buffer: TRecbuf);
{$endif}
{$endif}
var
  FNewCtnObject : TCustomCtnObject;
  oldFiltered : Boolean;

begin
  PDatasetBuffer(Buffer)^.Buffer := nil;
  oldFiltered := Filtered;
  try
    Filtered := False;

    if Assigned (CtnObjectList) then
       begin
         FNewCtnObject := CtnObjectList.CreateCtnObject;
         FNewCtnObject.CloneCtnObjectFrom (CtnObjectList.CtnDetail);

          if not Eof then
             CtnObjectList.FAddList.AddObject (IntToStr (RecNo),FNewCtnObject)
           else
             CtnObjectList.FAddList.AddObject ('0',FNewCtnObject);

          FNewCtnObject.Modified := true;
          PDatasetBuffer(Buffer)^.Buffer := FNewCtnObject.CtnDatasetAttributes;
        end
      else
        raise EAbort.Create ('');
  finally
    Filtered := oldFiltered;
  end;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.DoBeforeInsert;
begin
  if Assigned (CtnObjectList) then
     if CtnObjectList.EnabledAddInsert then
        begin
          inherited DoBeforeInsert;
          exit;
        end;
  raise EAbort.Create ('');
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataset.DoAfterInsert;
begin
  Post;
  inherited DoAfterInsert;
end;

{Création d'un flux d'accès aux champs de type blob - méthode surchargée du TDataset}
function TCustomCtnDataset.CreateBlobStream(Field: TField; Mode: TBlobStreamMode): TStream;
var
  AttrList : TCtnDatasetAttributesList;
  FieldAttr : TAttribute;

begin
  try
    if RecordCount= 0 then
       exit (TMemoryStream.Create);
    AttrList := PDatasetBuffer (ActiveBuffer)^.Buffer;
    if Assigned (AttrList) then
       FieldAttr := AttrList.Fields [Field.FieldNo-1]
     else
       FieldAttr := nil;

    if Assigned (FieldAttr) then
       Result := TCtnBlobStream.Create (Field as TBlobField ,FieldAttr.Blob,Mode)
     else
       Result := TMemoryStream.Create;
  except
    Result := TMemoryStream.Create;
  end;
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataset.GetFieldData(Field: TField; var Buffer: TValueBuffer): Boolean;
(*
{$if compilerversion > 30}
function TCustomCtnDataset.GetFieldData(Field: TField; var Buffer: TValueBuffer): Boolean;
{$else}
function TCustomCtnDataset.GetFieldData(Field: TField; Buffer: Pointer): Boolean;
{$ifend}
*)
var
  AttrList : TCtnDatasetAttributesList;
  FieldAttr : TAttribute;
  d : double;
  dt : TDateTimeRec;
  l : longint;
  i : int64;
  w : word;
  s : smallint;
  wb : wordBool;
  st : Ansistring;
  stb : pchar; //string;

{$ifdef ver185}
  RecBuf: PChar;
{$else}
{$ifdef ver230}
  RecBuf: PByte;
{$else}
{$ifndef android}
  RecBuf: TRecordBuffer;
{$else}
  RecBuf: TRecBuf;
{$endif}
{$endif}
{$endif}

{$ifndef android}
function StrPCopy(Dest: PAnsiChar; const Source: AnsiString): PAnsiChar;
begin
  Result := Dest;
  Move(PAnsiChar(Source)^, Pointer(Dest)^, Length(Source)+1);
end;
{$endif}

begin
  Result := False;
  case Field.FieldKind of
    fkCalculated :
      begin
{$ifndef android}
        RecBuf := TRecordBuffer(CalcBuffer);
{$else}
        RecBuf := TRecBuf(CalcBuffer);
{$endif}
{$ifndef android}
        if RecBuf = nil then exit;
        Inc(RecBuf, FRecordSize + Field.Offset);
        Result := Boolean(RecBuf[0]);
        if Result and (Buffer <> nil) then
           Move(RecBuf[1], Buffer[0], Field.DataSize);
(*
{$if compilerversion >30}
           Move(RecBuf[1], Buffer[0], Field.DataSize);
{$else}
           Move(RecBuf[1], Buffer^, Field.DataSize);
{$ifend}
*)
{$else}
        if RecBuf = 0 then exit;

{$endif}
        Result := true;
    end;
  end;

  if IsEmpty or (Field.FieldNo < 1) then exit;
  if Buffer = nil then
     begin
       {Reponse propriété TField.IsNull}
       Result := true;
       Exit;
     end;
  try
    AttrList := PDatasetBuffer (ActiveBuffer)^.Buffer;
    if AttrList.reseted then
       AttrList.FMasterOwner.GetCtnDatasetAttributes;
    FieldAttr := AttrList.Fields [Field.FieldNo-1];
    if FieldAttr = nil then
       begin
         InternalInitFieldDefs;
         AttrList := PDatasetBuffer (ActiveBuffer)^.Buffer;
         if AttrList.reseted then
            AttrList.FMasterOwner.GetCtnDatasetAttributes;
         FieldAttr := AttrList.Fields [Field.FieldNo-1];
       end;

    if FieldAttr = nil then exit;
    // Extract the textual field value from the buffer.
//{$if compilerversion >30}
  case Field.FieldKind of
    fkCalculated :
      case Field.DataType of
        ftFloat : begin d := field.AsFloat; move (d, Buffer[0], sizeof(d)); end;
      end;
    fkData :
    case Field.DataType of
{$ifndef android}
      ftString :
        begin
          st := LeftStr(FieldAttr.AsString,Field.Datasize-1);
          Move (pAnsiChar(st)^,Buffer[0],Field.Datasize-1);
//          stb := pchar (LeftStr(FieldAttr.AsString,Field.Datasize-1));
//          Move (stb,Buffer[0],sizeOf (pchar));
        end;
{$else}
      ftString :
        StrPCopy (pChar(Buffer[0]),LeftStr(FieldAttr.AsString,Field.Datasize-1));
{$endif}
      ftFloat :
        begin
          d := fieldAttr.AsFloat;
          move (d, Buffer[0], sizeof(d));
        end;
      ftInteger :
        begin
          l := FieldAttr.AsLongint;
          move (l,Buffer[0],sizeof(l));
        end;
      ftLargeInt :
        begin
          i := FieldAttr.AsLargeInt;
          move(i,Buffer[0],sizeof(i));
        end;
      ftWord :
        begin
          w := FieldAttr.AsWord;
          move (w,Buffer[0],sizeof(w));
        end;
      ftSmallInt :
        begin
          s := FieldAttr.AsInteger;
          move(s,Buffer[0],sizeof(s));
        end;
      ftBoolean :
        begin
          wb := FieldAttr.AsBoolean; move (wb,Buffer[0],sizeof(wb));
        end;
      ftDate :
        begin
          l := FieldAttr.AsInteger+DateDelta;
          move(l,Buffer[0],sizeof(l));
        end;
      ftTime :
        begin
          l := FieldAttr.AsTimeStamp;
          move(l,Buffer[0],sizeof(l));
        end;
      ftDateTime :
        begin
          dt.datetime := FieldAttr.AsDateTime+DateDelta;
          move (dt,Buffer[0],sizeof(dt));
        end;
    end;
  end;
(*
{$else}
case Field.FieldKind of
    fkCalculated :
      case Field.DataType of
        ftFloat : Double (Buffer^) := Field.AsFloat;
      end;
    fkData :
    case Field.DataType of
      ftString :StrPCopy (Buffer,LeftStr(FieldAttr.AsString,Field.Datasize-1));
      ftFloat :Double (Buffer^) := FieldAttr.AsFloat;
      ftInteger :longint (Buffer^) := FieldAttr.AsLongint;
      ftLargeInt :int64 (Buffer^) := FieldAttr.AsLargeInt;
      ftWord :word (Buffer^) := FieldAttr.AsWord;
      ftSmallInt :smallint (Buffer^) := FieldAttr.AsInteger;
      ftBoolean :wordbool (Buffer^) := FieldAttr.AsBoolean;

  TDateTimeRec = record
    case TFieldType of
      ftDate: (Date: Longint);
      ftTime: (Time: Longint);
      ftDateTime: (DateTime: TDateTimeAlias);
  end;
      ftDate : integer (Buffer^) := FieldAttr.AsInteger+DateDelta;
      ftTime :integer (Buffer^) := FieldAttr.AsTimeStamp;
      ftDateTime :TDateTimeRec (Buffer^).DateTime := FieldAttr.AsDateTime+DateDelta;
    end;

    end;
{$ifend}
*)
  except
  end;
  Result := true;
end;

procedure TCustomCtnDataSet.SetFieldData(Field: TField; Buffer: TValueBuffer);
(*
{$if compilerversion > 30}
{.$ifdef nextgen}
procedure TCustomCtnDataSet.SetFieldData(Field: TField; Buffer: TValueBuffer);
{$else}
procedure TCustomCtnDataSet.SetFieldData(Field: TField; Buffer: Pointer);
{.$endif}
{$ifend}
*)
var
  AttrList : TCtnDatasetAttributesList;
  FieldAttr : TAttribute;
  d : double;
  dt : TDateTimeRec;
  st : AnsiString;
  stb : String;
  int : integer;
  long : longint;
  larInt : largeInt;
{$ifdef ver185}
  RecBuf: PChar;
{$else}
  RecBuf: PByte;
{$endif}

begin
  if Buffer = nil then exit;
  if not (State in [dsInsert]) then
     if GetRecordCount = 0 then exit;
  if Field.FieldNo < 0 then
     begin
{$ifndef android}
        RecBuf := TRecordBuffer(CalcBuffer);
        Inc(RecBuf, FRecordSize + Field.Offset);
        Boolean(RecBuf[0]) := LongBool(Buffer);
        if Boolean(RecBuf[0]) then
           Move(Buffer[0], RecBuf[1], Field.DataSize);
(*
{$if compilerversion > 30}
{.$ifdef nextgen}
           Move(Buffer[0], RecBuf[1], Field.DataSize);
{$else}
           Move(Buffer^, RecBuf[1], Field.DataSize);
{.$endif}
{$ifend}
*)
{$else}


{$endif}
        exit;
      end;
  case Field.FieldKind of
    fkCalculated : exit;
  end;

  try
    AttrList := PDatasetBuffer (ActiveBuffer)^.Buffer;
    if AttrList.reseted then
       AttrList.FMasterOwner.GetCtnDatasetAttributes;
    FieldAttr := AttrList.Fields [Field.FieldNo-1];
    if FieldAttr = nil then
       begin
         CtnObject.RefreshCtnDatasetAttributes (true);
         InternalInitFieldDefs;
         AttrList := PDatasetBuffer (ActiveBuffer)^.Buffer;
         if AttrList.reseted then
            AttrList.FMasterOwner.GetCtnDatasetAttributes;
         FieldAttr := AttrList.Fields [Field.FieldNo-1];
       end;
    if FieldAttr = nil then exit;

    // Extract the textual field value from the buffer.
    with FieldAttr do
      case Field.DataType of
        ftString :
          begin
            setLength (st,Field.Datasize-1);
            Move (buffer[0],pAnsiChar(st)^,Field.Datasize-1);
            st := pAnsiChar (buffer);
            AsString := St;
(*
            Move (buffer[0],pChar(st),sizeOf(pchar));
            stb := pChar (buffer);
            AsString := Stb;
*)
          end;
        ftFloat :
          begin
            move (buffer[0],d, sizeof(Double));
            AsFloat := d;
          end;
        ftInteger :
          begin
            move (buffer[0],long,sizeof(long));
            AsLongint := long;
          end;
        ftWord :
          AsWord := word (Buffer);
        ftSmallInt :AsInteger := smallint (Buffer);
        ftBoolean :
          begin
            AsBoolean := wordbool (Buffer[0]);
          end;
        ftDate :
          begin
            move (buffer[0],int,sizeof(int));
            AsInteger := int-DateDelta;
          end;
        ftTime :
          begin
            move (buffer[0],int,sizeof(int));
            AsTimeStamp := int;
          end;
        ftDateTime :
          begin
            move (buffer[0],dt,sizeof(dt));
            AsDateTime := dt.DateTime-DateDelta;
          end;// AsDateTime := dt; TDateTimeRec (Buffer[0]).DateTime-DateDelta;
        ftLargeInt :
          begin
            move (buffer[0],larInt,sizeof(larInt));
            AsLargeInt := larInt;
          end; //AsLargeInt := int64 (Buffer[0]);
(*
{$if compilerversion > 30}
{.$ifdef nextgen}
{$ifndef android}
        ftString :AsString := StrPas (PAnsiChar(Buffer[0]));
{$else}
        ftString :AsString := StrPas (PChar(Buffer[0]));
{$endif}
        ftFloat : begin move (buffer[0],d, sizeof(Double)); AsFloat := d;end;
        ftInteger : AsLongint := longint (Buffer[0]);
        ftWord :AsWord := word (Buffer);
        ftSmallInt :AsInteger := smallint (Buffer[0]);
        ftBoolean :AsBoolean := wordbool (Buffer[0]);
        ftDate :AsInteger := integer (Buffer[0])-DateDelta;
        ftTime :AsTimeStamp := integer(Buffer[0]);
        ftDateTime : begin move (buffer[0],dt,sizeof(dt)); end;// AsDateTime := dt; TDateTimeRec (Buffer[0]).DateTime-DateDelta;
        ftLargeInt : AsLargeInt := int64 (Buffer[0]);
{.$else}
{$ifdef ver185}
        ftString :AsString := StrPas (Buffer);
{$else}
        ftString :AsString := StrPas (PAnsiChar(Buffer));
{$endif}
        ftFloat : AsFloat := Double (Buffer^);
        ftInteger : AsLongint := longint (Buffer^);
        ftWord :AsWord := word (Buffer^);
        ftSmallInt :AsInteger := smallint (Buffer^);
        ftBoolean :AsBoolean := wordbool (Buffer^);
        ftDate :AsInteger := integer (Buffer^)-DateDelta;
        ftTime :AsTimeStamp := integer(Buffer^);
        ftDateTime :AsDateTime := TDateTimeRec (Buffer^).DateTime-DateDelta;
        ftLargeInt : AsLargeInt := int64 (Buffer^);
{.$endif}
{$ifend}
*)
      end;
  except
  end;
  DataEvent(deFieldChange, Longint(Field));
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataSet.GetRecordCount: Longint;
begin
  Result := 0;
  if Assigned (CtnObjectList) then
     Result := CtnObjectList.Count
   else
  if Assigned (CtnObject) then
     Result := 1;
end;

{ - méthode surchargée du TDataset}
function TCustomCtnDataSet.GetRecNo: Longint;
begin
  UpdateCursorPos;
  Result := FCurRec+1;
end;

{ - méthode surchargée du TDataset}
procedure TCustomCtnDataSet.SetRecNo(Value: Integer);
var
  ObjectList : TCtnObjectList;
  Ctn : TCustomCtnObject;

begin
  if (Value <> FCurRec+1) and (value > 0) then
     begin
       DoBeforeScroll;
       if Assigned (FCtnObject) then
          if FCurRec+1 > 0 then
             begin
               ObjectList := CtnObjectList;
               if Assigned (ObjectList) then
                  if (FCurRec+1 > 0) and (FCurRec+1 <= ObjectList.GetCount) then
                     begin
                       Ctn := ObjectList.ObjectItems [FCurRec];
                       if Assigned (Ctn) then
                          if Modified then
                             Ctn.Modified := Modified;
                     end
                   else
                     begin
                       if Modified then
                          FCtnObject.Modified := Modified;
                     end;
             end;
       CheckBrowseMode;
       FCurRec := Value-1;
       Resync([rmCenter]);
       DoAfterScroll;
     end;
//  CheckBrowseMode;
end;

{ IProviderSupport }
procedure TCustomCtnDataset.PSExecute;
begin
end;

procedure TCustomCtnDataset.PSSetCommandText(const CommandText: string);
begin
  if Assigned (CtnObject) then
     if UpperCase(CommandText) = 'LOAD' then
        CtnObject.Load
      else
     if UpperCase(CommandText) = 'STORE' then
        CtnObject.Store;
end;

function TCustomCtnDataset.InternalLocate(const KeyFields: string; const KeyValues: Variant; Options: TLocateOptions): Boolean;
var
{$ifndef android}
  fl: TList;
{$else}
  fl: TList<TField>;
  s1,s2 : string;
{$endif}
{$ifdef ver185}
  CurBookmark: AnsiString;
{$else}
  CurBookmark: TBytes;
{$endif}
  fld, val: Variant;
  i, fld_cnt: Integer;

begin
{$ifndef android}
  fl := TList.Create;
{$else}
  fl := TList<TField>.Create;
{$endif}
  try
    GetFieldList(fl, KeyFields);
    fld_cnt := fl.Count;
    CurBookmark := Bookmark;
    result := False;
    First;
    while ((not result) and (not EOF)) do
    begin
      i := 0;
      result := True;
      while (result and (i < fld_cnt)) do
      begin
        if fld_cnt > 1 then
          val := KeyValues[i]
        else
          val := KeyValues;
{$ifndef android}
        fld := TField(fl[i]).Value;
{$else}
        fld := fl[i].Value;
{$endif}
        result := not (VarIsNull(val) or VarIsNull(fld));
        if result then
          try
            fld := VarAsType(fld, VarType(val));
          except
            on E: EVariantError do result := False;
          end;

        if result then
           begin
{$ifndef android}
             if TField(fl[i]).DataType = ftString then
{$else}
             if fl[i].DataType = ftString then
{$endif}
                begin
{$ifndef android}
                  if (loCaseInsensitive in Options) then
                     begin
                       fld := AnsiUpperCase(fld);
                       val := AnsiUpperCase(val);
                     end;
                  fld := TrimRight(fld);
                  val := TrimRight(val);
                  if (loPartialKey in Options) then
                     result := result and (Pos(val, fld) = 1)
                   else
                     result := result and (val = fld);
{$else}
                  s1 := fld;
                  s2 := val;
                  if (loCaseInsensitive in Options) then
                     begin
                       s1 := AnsiUpperCase(s1);
                       s2 := AnsiUpperCase(s2);
                     end;
                  s1 := TrimRight(s1);
                  s2 := TrimRight(s2);
                  if (loPartialKey in Options) then
                     result := result and (Pos(s2, s1) = 1)
                   else
                     result := result and (s2 = s1);
{$endif}
                end
              else
                result := result and (val = fld);
           end;
        Inc(i);
      end;
      if not result then
        Next;
    end;
    if not result then
      Bookmark := CurBookmark
    else
      CursorPosChanged;
  finally
    fl.Free;
  end;
end;

function TCustomCtnDataset.Locate(const KeyFields: string; const KeyValues: Variant;Options: TLocateOptions): Boolean;
begin
  DisableControls;
  try
    result := InternalLocate(KeyFields, KeyValues,Options);
  finally
    EnableControls;
  end;
end;

procedure TCustomCtnDataset.TransferToDataset (ADataset : TDataset);
var
  i : integer;
  F : TField;

begin
  ADataset.Edit;
  for i := 0 to FieldCount-1 do
  begin
    F := Fields[i];
    try
      ADataset.FieldByName (F.FieldName).Value := F.Value;
    except
    end;
  end;
  ADataset.Post;
end;

function TCustomCtnDataset.DictioField (AField: TAttribute) : dicIDType;
begin
  Result := diDicVide;
  if not Assigned (AField) then exit;
  if AField.Owner = nil then exit;
  with AField.Owner.FieldInfoByName (AField.FieldInfo.FieldName) do
  begin
    Result := Dictionary;
  end;
end;

function TCustomCtnDataset.IDDictioField (AField: TAttribute) : longint;
begin
  Result := 0;
  if not Assigned (AField) then exit;
  if AField.Owner = nil then exit;
  with AField.Owner.FieldInfoByName (AField.FieldInfo.FieldName) do
  begin
    Result := IdDictionary;
  end;
end;

function TCustomCtnDataset.SubDictioFieldName (AField: TAttribute) : string;
begin
  Result := '';
  if not Assigned (AField) then exit;
  if AField.Owner = nil then exit;
  with AField.Owner.FieldInfoByName (AField.FieldInfo.FieldName) do
  begin
    Result := ChildLinkDictionary;
  end;
end;

procedure CreateAttribute(List: TList; const AName: string; const AValue: Variant; InDelta: Boolean);
var
{$ifndef android}
  Attr: PPacketAttribute;
{$else}
//  PPacketAttribute = ^TPacketAttribute;
  Attr: ^TPacketAttribute;
{$endif}
begin
{$ifndef android}
  New(Attr);
  List.Add(Attr);
  with Attr^ do
  begin
    Name := AName;
    Value := AValue;
    IncludeInDelta := InDelta;
  end;
{$else}
  New(Attr);
  List.Add(Attr);
  with Attr^ do
  begin
    Name := AName;
    Value := AValue;
    IncludeInDelta := InDelta;
  end;
{$endif}
end;


{  TFieldInfo}
constructor TFieldInfo.Create;
begin
  inherited Create;
//  FVisible := true;
  FRequired := false;
  FDatabaseAccess := true;
//  FDisplayValues := 'Oui;Non';
end;

procedure TFieldInfo.SetfldRealType (value : DbiBPFieldType);
begin
  FfldRealType := value;
  if FfldRealType = fldRBoolean then
     FDisplayValues := 'Oui;Non'
   else
     FDisplayValues := '';
end;

destructor TFieldInfo.Destroy;
begin
  inherited Destroy;
end;

function TFieldInfo.GetDictionary : dicIdType;
begin
  result := GetDicIDType (fidDictionnaire);
end;

procedure TFieldInfo.SetDictionary (value : dicIdType);
begin
  try
    if FidDictionnaire = iddic[value] then exit;
    FidDictionnaire := idDic[value];
  except
    fIdDictionnaire := 0;
  end;
//  if FDictionnaire = value then exit;
//  FDictionnaire := value;
end;

procedure TFieldInfo.SetIDDictionary (value : longint);
begin
  if fIdDictionnaire = value then exit;
  fIdDictionnaire := value;
//  if FDictionnaire = GetDicIDType (value) then exit;
//  SetDictionary (GetdicIDType (value));
end;

procedure TFieldInfo.SetPosition(Value: byte);
begin
  fPosition := value;
end;

function TFieldInfo.GetIDDictionary : longint;
begin
//  Result := idDic [FDictionnaire];
  Result := FidDictionnaire;
end;

procedure TFieldInfo.LoadTextValues;
begin
  FTextValues[False] := STextFalse;
  FTextValues[True] := STextTrue;
end;

procedure TFieldInfo.SetDisplayOrder(Value: byte);
begin
  fDisplayOrder := value;
end;

procedure TFieldInfo.SetAutoInc (value : boolean);
begin
  fAutoInc := value;
  if value then
     RealType := fldRAutoInc
   else
     RealType := fldRLongint;
end;

function TFieldInfo.GetAutoInc : boolean;
begin
  Result := fAutoInc or (RealType = fldRAutoInc);
end;

procedure TFieldInfo.SetDisplayValues(const Value: string);
var
  P: Integer;

begin
  if Value = '' then exit;
  if FDisplayValues <> Value then
  begin
    FDisplayValues := Value;
    if Value = '' then
       LoadTextValues
     else
    begin
      P := Pos(';', Value);
      if P = 0 then
         P := 256;
      FTextValues[False] := Copy(Value, P + 1, 255);
      FTextValues[True] := LeftStr(Value, P - 1);
    end;
  end;
end;

function TFieldInfo.GetRealFieldType (AComponent : TComponent) : DbiBPFieldType;
var
  S : String;
  Prop : PPropInfo;

begin
  Result := fldRUnknown;
  S := '';
  if not CtnGetPropInfo(AComponent,FPropertyName, Prop) then exit;
  try
{$ifndef android}
    S := Prop^.PropType^.Name;
{$else}
    S := Prop^.PropType^.NameFld.ToString;
{$endif}
  except
  end;
  if AnsiSameText (S,'String') then
     Result := fldRString
   else
  if AnsiSameText (S,'AnsiString') then
     Result := fldRString
   else
  if AnsiSameText (S,'TFileName') then
     Result := fldRFileName
   else
  if AnsiSameText (S,'TStringDictio') then
     Result := fldRMultiDictio
   else
  if AnsiSameText (S,'TAutoInc') then
     Result := fldRAutoinc
   else
  if AnsiSameText (S,'AutoInc') then
     Result := fldRAutoinc
   else
  if AnsiSameText (S,'Integer') then      // !!!!
     Result := fldRLongint
   else
  if AnsiSameText (S,'Int64') then
     Result := fldRLargeint
   else
  if AnsiSameText (S,'LargeInt') then
     Result := fldRLargeint
   else
  if AnsisameText (S,'Boolean') then
     Result := fldRBoolean
   else
  if AnsiSameText (S,'SmallInt') then
     Result := fldRSmallInt
   else
  if AnsiSameText (S,'Word') then
     Result := fldRWord
   else
  if AnsiSameText (S,'Longint') then
     Result := fldRLongint
   else
  if AnsiSameText (S,'TDate') then
     Result := fldRDate
   else
  if AnsiSameText (S,'TTime') then
     Result := fldRTime
   else
  if AnsiSameText (S,'TDateTime') then
     Result := fldRDateTime
   else
  if AnsiSameText (S,'Double') then
     Result := fldRDouble
   else
  if AnsiSameText (S,'TCtnArrayOfReal48Field') then
     Result := fldRArrayOfReal48
   else
  if AnsisameText (S,'TCtnArrayOfSmallIntField') then
     Result := fldRArrayOfSmallInt
   else
  if AnsiSameText (S,'TCtnArrayOfByteField') then
     Result := fldRArrayOfByte
   else
  if AnsiSameText (S,'TCtnArrayOfDoubleField') then
     Result := fldRArrayOfDouble
   else
  if AnsiSameText (S,'TCtnMemoField') then
     Result := fldRMemo
   else
  if AnsiSameText (S,'TCtnXMLMemoField') then
     Result := fldRMemo
//     Result := fldRXML
   else
  if AnsiSameText (S,'TCtnHTMLMemoField') then
     Result := fldRHTML
   else
  if AnsiSameText (S,'TCtnRTFMemoField') then
     Result := fldRRTF
   else
  if AnsiSameText (S,'TCtnJPEGField') then
     Result := fldRJPEG
   else
  if AnsiSameText (S,'TCtnImageField') then
     Result := fldRImage
   else
  if AnsiSameText (S,'TCtnBlobField') then
     Result := fldRBinary
   else
  if AnsiSameText (S,'TFont') then
     Result := fldRFont
   else
  if AnsiSameText (S,'TColor') then
     Result := fldRColor;
end;

function TFieldInfoList.ObjectOfName (const AName : string) : TFieldInfo;
var
  index : integer;

begin
  index := IndexOf (Aname);
  if index <> -1 then
     Result := Objects [index] as TFieldInfo
   else
     begin
       Result := TFieldInfo.Create;
       Result.FieldName := AName;
       AddObject (AName,Result);
     end;
end;

function TCtnClassInfoList.GetClassFieldInfoList (const AName : string): TFieldInfoList;
var
  index : integer;
  Reference : TCtnClass;
  i : integer;

begin
  Result := nil;
  with LockList do
  try
    Index := -1;
    for i := 0 to Count -1 do
    begin
      Result := Items[i];
      if  AnsiSameText (Result.FCtnObjectClassName,AName) then
         begin
           Index := i;
           Break;
         end;
    end;
    if Index = -1 then
       begin
         Reference := TCtnClass (GetClass (AName));
         if Assigned (Reference) then
            begin
              Result := TFieldInfoList.Create(false,dupIgnore);
              Result.DestroyObjects := true;
              Result.FCtnObjectClassName := AName;
              Add (Result);
            end
          else
            ShowMessage ('RegisterClass non réalisé pour la classe '+AName);
       end;
  finally
    UnlockList;
  end;
end;

function TCtnClassInfoList.GetDictionaryPrepared (const AName : string): boolean;
begin
  Result := ClassFieldInfoList [AName].DictionaryPrepared;;
end;

procedure TCtnClassInfoList.SetDictionaryPrepared (const AName : string;Value : boolean);
begin
  ClassFieldInfoList [AName].DictionaryPrepared := Value;
end;

procedure TCtnFieldDesc.Store (AOwner : TCustomCtnObject);
var
  d : TDBCtnFieldDesc;

begin
  d := TDBCtnFieldDesc.Create (nil);
  try
    d.AliasDatabase := AOwner.AliasDatabase;
    d.CreateDataset := true;
    CopyContentTo (d);
    d.ClassID := AOwner.CtnClassID;
    if d.ffielddisplayLabel = '' then
       d.FieldDisplayLabel := d.FieldName;
    d.Store;
  finally
    d.Free;
  end;
end;

procedure TCtnFieldDesc.Suppress (AOwner : TCustomCtnObject);
var
  d : TDBCtnFieldDesc;

begin
  d := TDBCtnFieldDesc.Create (nil);
  try
    d.AliasDatabase := AOwner.AliasDatabase;
    d.CreateDataset := true;
    CopyContentTo (d);
    d.ClassID := AOwner.CtnClassID;
    d.Suppress;
  finally
    d.Free;
  end;
end;

procedure TCtnFieldDesc.CopyContentTo (Destination : TDBCtnFieldDesc);
begin
  Destination.IdObj := fIdObj;
  Destination.IdRecord := fIdRecord;
  Destination.fieldName := ffieldName;
  case ffieldType of
     fldRstring : Destination.fieldType := idChampString;
     fldRFileName : Destination.fieldType := idChampFileName;
     fldRMultiDictio : Destination.fieldType := idChampMultiDictio;
     fldRDate,fldRDatetime,fldRTime : Destination.fieldType := idChampDate;
     fldRBoolean : Destination.fieldType := idChampBoolean;
     fldRWord,fldRInteger, fldRSmallInt,fldRLongint,fldRLargeInt :
       begin
//         if fFieldDictionary = diDicVide then
         if fFieldIdDictionary = 0 then
            Destination.fieldType := idChampEntier
          else
            Destination.fieldType := idChampDictionnaire;
       end;
     fldRMemo : Destination.fieldType := idChampTexte;
     fldRXML : Destination.fieldType := idChampTexteXML;
     fldRHTML : Destination.fieldType := idChampTexteHTML;
     fldRRTF : Destination.fieldType := idChampTexteRTF;
  end;
  Destination.ffieldOrder := fFieldOrder;
  Destination.fieldVisible := fFieldVisible;
  Destination.fieldDisplayLabel := fFieldDisplayLabel;
  Destination.fieldDisplayWidth := fFieldDisplayWidth;
  Destination.fieldDisplayRows := fFieldDisplayRows;
  Destination.fieldEditMask := fFieldEditMask;
  Destination.fieldReadOnly := fFieldReadOnly;
  Destination.fieldRequired := fFieldRequired;
  Destination.fieldIndexed := fFieldIndexed;
  Destination.fieldDictionary := ord(fFieldDictionary);
  Destination.fieldDictionary := fFieldIdDictionary;
  Destination.fieldChildLinkDictionary := fFieldChildLinkDictionary;
  Destination.fieldChildLinkEnabled := fFieldChildLinkEnabled;
  Destination.fieldSize := fFieldSize;
  Destination.fieldAlignment := ord(fFieldAlignment);
  Destination.fieldDisplayOrder := fFieldDisplayOrder;
  Destination.FieldChildLinkUnit := fFieldChildLinkUnit;
end;

procedure TCtnFieldDesc.copyContentTo (Attr : TAttribute);
begin
  if Attr = nil then exit;
  with Attr do
  begin
    FieldInfo := FOwner.FieldInfoByName (self.ffieldName);
    with FieldInfo do
    begin
      FDBFieldInfo := dbftnone;
      FPropertyName := '_'+self.ffieldName;
      FPosition := FOwner.Attributes.Count+self.fFieldOrder;
      FDisplayOrder := FOwner.Attributes.Count+self.fFieldOrder;
      FieldName := self.ffieldName;
      RealType := self.fFieldType;
      Visible := self.fFieldVisible;
      DisplayLabel := self.fFieldDisplayLabel;
      DisplayWidth := self.fFieldDisplayWidth;
      DisplayRows := self.fFieldDisplayRows;
      EditMask := self.fFieldEditMask;
      ReadOnly := self.fFieldReadOnly;
      Required := self.fFieldRequired;
      Dictionary := self.fFieldDictionary;
      IdDictionary := self.fFieldIdDictionary;
      ChildLinkDictionary := self.fFieldChildLinkDictionary;
      ChildLinkEnabled := self.fFieldChildLinkEnabled;
      Size := self.fFieldSize;
      Alignment := self.fFieldAlignment;
      ffieldDisplayOrder := self.fFieldDisplayOrder;
      fFieldChildLinkUnit := self.fFieldChildLinkUnit;
    end;
  end;
end;

procedure TCtnFieldDesc.copyContentFrom (Source : TDBCtnFieldDesc);
begin
  fIdobj := Source.IdObj;
  fIdRecord := Source.IdRecord;
  ffieldname := Source.Fieldname;
//  ffieldType := DbiBPFieldType (Source.fieldType);
  if source.fieldType < 92000000 then
     source.fieldType :=  92000000 +source.FieldType;

  case source.fieldType of
    idChampString : ffieldType := fldRString;
    idChampFileName : ffieldType := fldRFileName;
    idChampMultiDictio : ffieldType := fldRMultiDictio;
    idChampDate : ffieldType := fldRDate;
    idChampBoolean : ffieldType := fldRBoolean;
    idChampEntier : ffieldType := fldRInteger;
    idChampDictionnaire : ffieldType := fldRInteger;
    idChampTexte :  ffieldtype := fldRMemo;
    idChampTexteXML : ffieldtype := fldRXML;
    idChampTexteHTML : ffieldtype := fldRHTML;
    idChampTexteRTF : ffieldtype := fldRRTF;
  end;
  ffieldOrder := Source.FieldOrder;
  ffieldVisible := Source.FieldVisible;
  ffieldDisplayLabel := Source.FieldDisplayLabel;
  ffieldDisplayWidth := Source.FieldDisplayWidth;
  ffieldDisplayRows := Source.FieldDisplayRows;
  ffieldEditMask := Source.FieldEditMask;
  ffieldReadOnly := Source.FieldReadOnly;
  ffieldRequired := Source.FieldRequired;
  ffieldIndexed := Source.FieldIndexed;
  ffieldDictionary := GetdicIDType(Source.FieldDictionary);
  ffieldIdDictionary := Source.FieldDictionary;
  ffieldChildLinkDictionary := Source.FieldChildLinkDictionary;
  ffieldChildLinkEnabled := Source.FieldChildLinkEnabled;
  ffieldSize := Source.FieldSize;
  ffieldAlignment := TAlignment(Source.FieldAlignment);
  ffieldDisplayOrder := source.FieldDisplayOrder;
  fFieldChildLinkUnit := source.FieldChildLinkUnit;
end;

procedure TCtnFieldDesc.copyContentFrom (Source : TAttribute);
begin
//  fIdobj := Source.FieldInfo. IdObj;
//  fIdRecord := Source.IdRecord;
  ffieldname := Source.FieldInfo.FieldName;
//  ffieldType := DbiBPFieldType (Source.fieldType);
//  if source.FieldInfo.FfldRealType  < 92000000 then
//     source.FieldInfo.FfldRealType :=  92000000 +source.FieldInfo.FfldRealType;

(*
  case source.FieldInfo.fType of
    idChampString : ffieldType := fldRString;
    idChampFileName : ffieldType := fldRFileName;
    idChampMultiDictio : ffieldType := fldRMultiDictio;
    idChampDate : ffieldType := fldRDate;
    idChampBoolean : ffieldType := fldRBoolean;
    idChampEntier : ffieldType := fldRInteger;
    idChampDictionnaire : ffieldType := fldRInteger;
    idChampTexte :  ffieldtype := fldRMemo;
    idChampTexteXML : ffieldtype := fldRXML;
    idChampTexteHTML : ffieldtype := fldRHTML;
    idChampTexteRTF : ffieldtype := fldRRTF;
  end;
*)
  ffieldtype :=source.fieldinfo.FfldRealType;
  ffieldOrder := Source.fieldInfo.fPosition;;
  ffieldDisplayOrder := Source.fieldInfo.displayOrder;;
  ffieldVisible := Source.FieldInfo.Visible;
  ffieldDisplayLabel := Source.FieldInfo.DisplayLabel;
  ffieldDisplayWidth := Source.Fieldinfo.DisplayWidth;
  ffieldDisplayRows := Source.Fieldinfo.DisplayRows;
  ffieldEditMask := Source.Fieldinfo.EditMask;
  ffieldReadOnly := Source.Fieldinfo.ReadOnly;
  ffieldRequired := Source.Fieldinfo.Required;
//  ffieldIndexed := Source.Fieldinfo.fIndexed;
  ffieldDictionary := Source.Fieldinfo.Dictionary;
  ffieldIdDictionary := Source.Fieldinfo.idDictionary;
  ffieldChildLinkDictionary := Source.Fieldinfo.ChildLinkDictionary;
  ffieldChildLinkEnabled := Source.Fieldinfo.ChildLinkEnabled;
  ffieldSize := Source.FieldInfo.Size;
  ffieldAlignment := TAlignment(Source.Fieldinfo.Alignment);
  fFieldChildLinkUnit := source.FieldInfo.ChildLinkUnit;
end;

function TCtnFieldDescList.NewIdObj : longint;
var
  i : integer;
  o : TCtnFieldDesc;

begin
  Result := 0;
  for i := 0 to count-1 do
  begin
    o := Objects[i] as TCtnFieldDesc;
    if o.fidObj > Result then
       Result := o.fidobj;
  end;
  Result := Result + IncrementIdObj;
end;

function TCtnFieldDescList.ObjectOfName (const AName : string) : TCtnFieldDesc;
var
  index : integer;

begin
  index := IndexOf (Aname);
  if index <> -1 then
     Result := Objects [index] as TCtnFieldDesc
   else
     begin
       Result := TCtnFieldDesc.Create;
       Result.fidobj := Newidobj;
       if AName = '' then
          Result.fFieldName := 'field'+IntToStr(NewIdobj)
        else
          Result.fFieldName := AName;

       if AName = '' then
          AddObject (Result.ffieldName,Result)
        else
          AddObject (AName,Result);
     end;
end;

function TCtnFieldDescList.Load (AOwner : TCustomCtnObject) : boolean;
var
  m : TMasterDBCtnFieldDesc;
  d : TDBCtnFieldDesc;
  i : integer;
  fd : TCtnFieldDesc;

begin
  try
    m := TMasterDBCtnFieldDesc.Create (AOwner);
    try
      m.AliasDatabase := AOwner.AliasDatabase;
      m.CtnSession := AOwner.CtnSession;
      m.UseSoapAccess := AOwner.UseSoapAccess;
      m.CreateDataset := true;
      m.CreateCtnLink := true;
      m.ClassId := AOwner.CtnClassID;
      m.Load;
      for i := 0 to m.CountElement -1 do
      begin
        d := m.ObjectItems[i] as TDBCtnFieldDesc;
        fd := ObjectOfName (d.fieldName);
        fd.copyContentFrom (d);
      end;
    finally
      m.Free;
    end;
    Result := true;
  except
    Result := false;
  end;
end;

function TCtnFieldDescList.Store (AOwner : TCustomCtnObject) : boolean;
var
  m : TDBCtnObjDesc;
  d : TDBCtnFieldDescBase;
  i : integer;
  fd : TCtnFieldDesc;
  Attr : TAttribute;

begin
  try
    m := TDBCtnObjDesc.Create (AOwner);
    fd := TCtnFieldDesc.create;
    try
      m.AliasDatabase := AOwner.AliasDatabase;
      m.CtnSession := AOwner.CtnSession;
      m.UseSoapAccess := AOwner.UseSoapAccess;
      m.CreateDataset := true;
      m.CreateCtnLink := true;
      m.CtnObjectClassName := UpperCase(AOwner.ClassName);
      m.load;
      m.CtnObjectClassName := UpperCase(AOwner.ClassName);
      m.ClassTableName := UpperCase(AOwner.TableName);
      m.ClassId := AOwner.CtnClassID;
      if m.countElement <> 0 then
         m.ctnlist.SuppressAll;

      for i := 0 to aOwner.AttributesCount -1 do
      begin
        d := m.CtnList.CreateAndAddCtnObject as TDBCtnFieldDescBase;
        attr := aOwner.Attributes[i];
        fd.copyContentfrom (attr);
        fd.fidObj := i+1;
        fd.copyContentTo (d);

      end;

      m.Store;
    finally
      m.Free;
      fd.free;
    end;
    Result := true;
  except
    Result := false;
  end;
end;

procedure TCtnClassFieldDescList.LoadAttributes (AOwner : TCustomCtnObject);
var
  l : TCtnFieldDescList;
  f : TCtnFieldDesc;
  i : integer;
  Attr : TAttribute;

begin
  if AOwner.CtnClassId = '' then exit;
  l := GetClassFieldDescList (AOwner);
  if l = nil then exit;
  for i := 0 to l.Count -1 do
  begin
    f := l.objects[i] as TCtnFieldDesc;
    Attr := AOwner.Attributes.ItemByName (f.ffieldName);
    if Attr = nil then
       begin
         Attr := AOwner.Attributes.CreateAttribute (f.fFieldType);
         with (Attr as TAttributeEx) do
          FfieldIdObj := f.fidObj;

         AOwner.Attributes.AddObject (f.fFieldName,Attr);
         f.CopyContentTo (Attr);
(*
         with Attr do
         begin
           FieldInfo := FOwner.FieldInfoByName (f.ffieldName);
           with FieldInfo do
           begin
             FDBFieldInfo := dbftnone;
             FPropertyName := '_'+f.ffieldName;
             FOrder := AOwner.Attributes.Count+f.fFieldOrder;
             FieldName := f.ffieldName;
             RealType := f.fFieldType;
             Visible := f.fFieldVisible;
             DisplayLabel := f.fFieldDisplayLabel;
             DisplayWidth := f.fFieldDisplayWidth;
             EditMask := f.fFieldEditMask;
             ReadOnly := f.fFieldReadOnly;
             Required := f.fFieldRequired;
             Dictionary := f.fFieldDictionary;
             ChildLinkDictionary := f.fFieldChildLinkDictionary;
             Size := f.fFieldSize;
             Alignment := f.fFieldAlignment;
           end;
       end;
*)
    end;
  end;
end;

procedure TCtnClassFieldDescList.StoreAttributes (AOwner : TCustomCtnObject);
var
  l : TCtnFieldDescList;

begin
  if AOwner.CtnClassId = '' then exit;
  l := GetClassFieldDescList (AOwner);
  if l = nil then exit;
  l.Store(aOwner);
end;

procedure TCtnClassFieldDescList.StoreAttribute (AOwner : TCustomCtnObject;const AName : string);
var
  l : TCtnFieldDescList;
  fd : TCtnFieldDesc;
  Attr : TAttribute;

begin
  if AOwner.CtnClassId = '' then exit;
  l := GetClassFieldDescList (AOwner);
  if l = nil then exit;
  fd := l.ObjectOfName (AName);
  Attr := AOwner.Attributes.ItemByName (AName);
  fd.CopyContentTo (Attr);

  if fd <> nil then
     begin
       Attr := AOwner.Attributes.ItemByName (AName);
       fd.CopyContentTo (Attr);
       fd.Store (Aowner);
     end;
end;

procedure TCtnClassFieldDescList.SuppressAttribute (AOwner : TCustomCtnObject;const AName : string);
var
  l : TCtnFieldDescList;
  fd : TCtnFieldDesc;

begin
  if AOwner.CtnClassId = '' then exit;
  l := GetClassFieldDescList (AOwner);
  if l = nil then exit;
  fd := l.ObjectOfName (AName);
  if fd <> nil then
     begin
       fd.Suppress (Aowner);
       l.DeleteObject (fd);
       fd.Free;
     end;
end;

function TCtnClassFieldDescList.GetClassFieldDescList (AOwner : TCustomCtnObject): TCtnFieldDescList;
var
  index : integer;
  i : integer;
  ClassId : string;

begin
  Result := nil;
  with LockList do
  try
    Index := -1;
    ClassId := AOwner.CtnClassId+AOwner.AliasDatabase;
    for i := 0 to Count -1 do
    begin
      Result := Items[i];
      if  AnsiSameText (Result.FClassId,ClassId) then
         begin
           Index := i;
           Break;
         end;
    end;
    if Index = -1 then
       begin
         Result := TCtnFieldDescList.Create(false,dupIgnore);
         Result.DestroyObjects := true;
         Result.FClassId := ClassId;
         if Result.Load (AOwner) then
            Add (Result)
          else
            begin
              Result.Free;
              Result := nil;
            end;
       end;
  finally
    UnlockList;
  end;
end;

{TScrollingLoadTimer}
destructor TScrollingLoadTimer.Destroy;
begin
  if FLoadTimer <> nil then
    FLoadTimer.Free;
  FDataset := nil;
  inherited Destroy;
end;

procedure TScrollingLoadTimer.SetInterval (value : integer);
begin
  if FLoadTimer <> nil then
     FLoadTimer.Interval := value;
end;

function TScrollingLoadTimer.GetInterval : integer;
begin
  Result:=0;
  if FLoadTimer <> nil then
     Result := FLoadTimer.Interval;
end;

procedure TScrollingLoadTimer.Enabled;
begin
  if FLoadTimer = nil then
    FLoadTimer := TTimer.Create(Self);

  FLoadTimer.OnTimer := TimerExpired;
  FLoadTimer.Interval := InitRepeatPause;
  FLoadTimer.Enabled  := True;
end;

procedure TScrollingLoadTimer.Disabled;
begin
  if FLoadTimer <> nil then
    FLoadTimer.Enabled  := False;
end;

procedure TScrollingLoadTimer.TimerExpired(Sender: TObject);
begin
  try
    if Assigned (FCtnObject) then
       FCtnObject.ScrollingLoad (FDataset,FUseDataset);
    FLoadTimer.Enabled := False;
  except
    FLoadTimer.Enabled := False;
    raise;
  end;
end;

function TCtnPropertyLookupDatasetList.GetCtnPropertyLookupDataset (const AComponentName : string): TDataset;
var
  i : integer;

begin
  Result := nil;
  i := Indexof (AnsiUpperCase (AComponentName));
  if i >= 0 then
     Result := TDataset (Objects [i]);
end;

procedure RegisterCtnPropertyLookupDataset(const ComponentName: string; ADataset: TDataset);
begin
  if CtnPropertyLookupDatasetList = nil then
     begin
       CtnPropertyLookupDatasetList := TCtnPropertyLookupDatasetList.Create (false,dupIgnore);
       CtnPropertyLookupDatasetList.DestroyObjects := false;
     end;

  if Assigned (ADataset) then
     CtnPropertyLookupDatasetList.AddObject(AnsiUpperCase(ComponentName),ADataset);
end;

procedure UnRegisterCtnPropertyLookupDataset(const ComponentName: string; ADataset: TDataset);
var
  i : integer;

begin
  if CtnPropertyLookupDatasetList <> nil then
     with CtnPropertyLookupDatasetList do
     for i := 0 to Count -1 do
     begin
        if Objects [i] = ADataset then
          Objects [i] := nil;
     end;
end;

function GetCtnPropertyLookupDataset (const AComponentName : string): TDataset;
begin
  Result := nil;
  if Assigned (CtnPropertyLookupDatasetList) then
     Result := CtnPropertyLookupDatasetList.GetCtnPropertyLookupDataset (AComponentName);
end;

{$ifdef fmx}

function TCtnPropertyEditorClassList.GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): iControl;
var
  i : integer;

begin
  Result := nil;
(*
  i := Indexof (AnsiUpperCase (AComponentName+';'+APropertyName));
  if i >= 0 then
     Result := TControlClass (Objects [i]);
*)
end;

function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): iControl;
begin
  Result := nil;
  if Assigned (CtnPropertyEditorClassList) then
     Result := CtnPropertyEditorClassList.GetCtnPropertyEditorclass (AComponentName,APropertyName);
end;
procedure RegisterCtnPropertyEditor(const ComponentName: String; const PropertyName: string; EditorClassName: String);
var
  aClass : iControl;

begin
(*
  aClass := TControlClass(GetClass(EditorClassName));
*)
  RegisterCtnPropertyEditor(ComponentName,PropertyName,aClass);
end;

procedure RegisterCtnPropertyEditor(const ComponentName: String; const PropertyName: string; EditorClass: iControl);
begin
  if CtnPropertyEditorClassList = nil then
     begin
       CtnPropertyEditorClassList := TCtnPropertyEditorClassList.Create (false,dupIgnore);
       CtnPropertyEditorClassList.DestroyObjects := false;
     end;

  if Assigned (EditorClass) then
     CtnPropertyEditorClassList.AddObject(AnsiUpperCase(ComponentName+';'+PropertyName),TObject (EditorClass))
end;
{$else}
function TCtnPropertyEditorClassList.GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): TControlClass;
var
  i : integer;

begin
  Result := nil;
  i := Indexof (AnsiUpperCase (AComponentName+';'+APropertyName));
  if i >= 0 then
     Result := TControlClass (Objects [i]);
end;

function GetCtnPropertyEditorClass (const AComponentName,APropertyName : string): TControlClass;
begin
  Result := nil;
  if Assigned (CtnPropertyEditorClassList) then
     Result := CtnPropertyEditorClassList.GetCtnPropertyEditorclass (AComponentName,APropertyName);
end;

procedure RegisterCtnPropertyEditor(const ComponentName: String; const PropertyName: string; EditorClassName: String);
var
  aClass : TControlClass;

begin
  aClass := TControlClass(GetClass(EditorClassName));
  RegisterCtnPropertyEditor(ComponentName,PropertyName,aClass);
end;

procedure RegisterCtnPropertyEditor(const ComponentName: String; const PropertyName: string; EditorClass: TControlClass);
begin
  if CtnPropertyEditorClassList = nil then
     begin
       CtnPropertyEditorClassList := TCtnPropertyEditorClassList.Create (false,dupIgnore);
       CtnPropertyEditorClassList.DestroyObjects := false;
     end;

  if Assigned (EditorClass) then
     CtnPropertyEditorClassList.AddObject(AnsiUpperCase(ComponentName+';'+PropertyName),TObject (EditorClass))
end;


{$endif}




function IsDatasetCtnDataset (ADatasource : TDatasource) : boolean;
begin
  Result := false;
  if Assigned (ADatasource) then
     if Assigned (ADatasource.Dataset) then
        Result := (ADatasource.Dataset is TCustomCtnDataset);
end;

function GetCtnObjectFromDatasource (ADatasource : TDatasource) : TCustomCtnObject;
begin
  Result := nil;
  if isDatasetCtnDataset (ADatasource) then
     Result := TCustomCtnDataset (ADatasource.Dataset).CtnObject;
end;

function GetCtnObjectFromComponent (AComponent : TComponent) : TCustomCtnObject;
var
  DT : TDatasource;

begin
  Result := nil;
  DT := GetDataSourceProperty(AComponent);
  if Assigned (DT) then
     Result := GetCtnObjectFromDatasource (DT);
end;


constructor TMasterDBCtnFieldValues.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterDBCtnFieldValues.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TDBCtnFieldValues.Create (self);
       CtnDetail.AliasDatabase := self.AliasDatabase;
       CtnDetail.CtnSession := self.CtnSession;
       CtnDetail.UseSoapAccess := self.UseSoapAccess;
       CtnDetail.CreateDataset := true;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterDBCtnFieldValues.SetCtnObjectId (value : integer);
begin
  if FCtnObjectID <> value then
     Modified := true;
  FCtnObjectID := value;
end;

procedure TMasterDBCtnFieldValues.CreateFieldValue (Attribute : TAttributeEx);
var
  obj : TDBCtnFieldValues;

begin
  Obj := LCreateAndAddCtnObject as TDBCtnFieldValues;
  Obj.fieldIdObj := Attribute.FfieldIdObj;
  Attribute.CopyValueTo (Obj);
end;

procedure TMasterDBCtnFieldValues.TransferFieldValue (Attribute : TAttributeEx);
var
  obj : TCustomCtnObject;

begin
  Obj := self.CtnList.InternalLocate('fieldidobj',VarArrayOf([Attribute.FfieldIdObj]));
  Attribute.CopyValueFrom (Obj);
end;

constructor TDBCtnFieldValues.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;

procedure TDBCtnFieldValues.SetClassId (value : string);
begin
  if FClassID <> value then
     Modified := true;
  FClassID := value;
end;

procedure TDBCtnFieldValues.SetCtnObjectId (value : integer);
begin
  if FCtnObjectID <> value then
     Modified := true;
  FCtnObjectID := value;
end;

function TDBCtnFieldValues.GetTableName : string;
begin
  Result := 'CTNFIELDVALUES';
end;

constructor TDBCtnObjDesc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 1;
end;

procedure TDBCtnObjDesc.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TDBCtnFieldDescBase.CreateWithDataset (self);
       CtnDetail.AliasDatabase := self.AliasDatabase;
       CtnDetail.CtnSession := self.CtnSession;
       CtnDetail.UseSoapAccess := self.UseSoapAccess;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TDBCtnObjDesc.SetClassId (value : string);
begin
  if FClassID <> value then
     Modified := true;
  FClassID := value;
end;

procedure TDBCtnObjDesc.SetClassTableName(value: string);
begin
  if FClassTableName <> value then
     Modified := true;
  FClassTableName := value;
end;

procedure TDBCtnObjDesc.SetCtnObjectClassName (value : string);
begin
  if FCtnObjectClassName <> value then
     Modified := true;
  FCtnObjectClassName := value;
end;

function TDBCtnObjDesc.GetTableName : string;
begin
  Result := 'CTN$OBJDDESC';
end;

class procedure TDBCtnObjDesc.SetupFieldsProperties;
begin
  inherited;
  with FieldInfoByName ('applicationid') do
  begin
    databaseAccess := false;
  end;
end;


constructor TMasterDBCtnFieldDesc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterDBCtnFieldDesc.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TDBCtnFieldDesc.CreateWithDataset (self);
       CtnDetail.AliasDatabase := self.AliasDatabase;
       CtnDetail.CtnSession := self.CtnSession;
       CtnDetail.UseSoapAccess := self.UseSoapAccess;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterDBCtnFieldDesc.loadDefault;
var
  m : TDBCtnObjDesc;
  o,o1 : TDBCtnFieldDesc;
  i :integer;

begin
  load;
// Chargement des valeurs par défaut pour les attributs non personnalisés
{$ifndef registerLoc_class}
  m := TDBCtnObjDesc.CreatewithDataset(self);
  m.CreateCtnLink := true;
  m.ClassId := classId;
  m.load;
  for I := 0 to m.CountElement-1 do
  begin
    o := m.ObjectItems[i] as TDBCtnFieldDesc;
    o1 := self.CtnList.locate ('fieldname',o.FieldName) as TDBCtnFieldDesc;
    if o1 = nil then
       begin
         o1 := self.ctnlist.CreateAndAddCtnObject as TDBCtnFieldDesc;
         o1.CopyContentFrom(o);
         o1.modified := false;
       end;
  end;
{$endif}
end;

procedure TMasterDBCtnFieldDesc.SetApplicationId(value: string);
begin
  if FApplicationID <> value then
     Modified := true;
  FApplicationID := value;
end;

procedure TMasterDBCtnFieldDesc.SetClassId (value : string);
begin
  if FClassID <> value then
     Modified := true;
  FClassID := value;
end;

constructor TDBCtnFieldDesc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount := 3;
end;

class procedure TDBCtnFieldDesc.SetupFieldsProperties;
begin
   with FieldInfoByName ('fieldname') do
   begin
     Visible := true;
     ReadOnly := true;
     DisplayWidth := 30;
     DisplayLabel := sNomChamp;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('fieldDisplayLabel') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sLibelleChamp;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('fieldType') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sTypeChamp;
     EditMask := '';
     Visible := true;
     Dictionary := diDicFieldType;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldsize') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sTailleChamp;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldrequired') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sChampObligatoire;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldvisible') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sChampVisible;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldDictionary') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sDictionnaire;
     EditMask := '';
     Visible := true;
     Dictionary := diDicDictionnaireApplication;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldIndexed') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sChampIndexed;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fieldReadOnly') do
   begin
     Visible := true;
     ReadOnly := false;
     DisplayWidth := 30;
     DisplayLabel := sChampReadOnly;
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TDBCtnFieldDesc.SetApplicationId(value: string);
begin
  if FApplicationID <> value then
     Modified := true;
  FApplicationID := value;
end;

procedure TDBCtnFieldDesc.SetClassId (value : string);
begin
  if FClassID <> value then
     Modified := true;
  FClassID := value;
end;

function TDBCtnFieldDesc.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TDBCtnFieldDesc.GetTableName : string;
begin
  Result := 'CTNFIELDDESC';
end;

constructor TDBCtnFieldDescBase.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 3;
end;

function TDBCtnFieldDescBase.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TDBCtnFieldDescBase.GetTableName : string;
begin
  Result := 'CTN$FIELDDESC';
end;

class procedure TDBCtnFieldDescBase.SetupFieldsProperties;
begin
  inherited;
  with FieldInfoByName ('applicationid') do
  begin
    databaseAccess := false;
  end;
end;

// TCtnPoolList  //
constructor TCtnPoolList.Create;
begin
  inherited Create(nil);
{$ifndef Android}
  InitializeCriticalSection(FLock);
{$else}
{$endif}
  fActivateList := TCtnList.Create (false,dupAccept);
  fActivateList.DestroyObjects := true;
  fDesActivateList := TCtnList.Create (false,dupAccept);
  fDesActivateList.DestroyObjects := true;
end;

destructor TCtnPoolList.Destroy;
begin
  DesactivateAll;
  Lock;
  try
    fActivateList.Free;
    fDesActivateList.Free;
    inherited Destroy;
  finally
    Unlock;
{$ifndef Android}
    DeleteCriticalSection(FLock);
{$else}
{$endif}
  end;
end;

procedure TCtnPoolList.Lock;
begin
{$ifndef Android}
  EnterCriticalSection(FLock);
{$else}
{$endif}
end;

procedure TCtnPoolList.Unlock;
begin
{$ifndef Android}
  LeaveCriticalSection(FLock);
{$else}
{$endif}
end;

procedure TCtnPoolList.DesactivateAll;
begin
  Lock;
  try
    fActivateList.MoveAllTo (fActivateList,self);
  finally
    Unlock;
  end;
end;

procedure TCtnPoolList.Activate (ACtnObject : TCustomCtnObject);
begin
  Lock;
  try
    fDesactivateList.MoveTo(ACtnObject,fActivateList);
  finally
    Unlock;
  end;
end;

procedure TCtnPoolList.Desactivate (ACtnObject : TCustomCtnObject);
begin
  Lock;
  try
    fActivateList.MoveTo(ACtnObject,fDesActivateList);
  finally
    Unlock;
  end;
end;

function TCtnPoolList.GetInstanceObject (AOwner : TComponent; classType : TCtnClass; Withdataset : boolean; aCtnSession : TCtnSession = nil) : TCustomCtnObject;
var
  i : integer;

begin
  Lock;
  try
    Result := nil;
  finally
    Unlock;
  end;
end;

(*
function TCtnPoolList.GetObject (AOwner : TComponent; const AClassName : AnsiString;) : TCustomCtnObject
var
  Reference : TCtnClass;

begin
  Reference := TCtnClass(GetClass(FCtnObjectClassName));
  if Assigned(Reference) then
     Result := Reference.Create (AOwner)
   else
     Result := nil;
end;
*)

procedure CreateCtnPoolList;
begin
// nom implemente  CtnPoolList := TCtnPoolList.Create;
end;

function DestroyCtnObject (ACtnObject : TCustomCtnObject) : TCustomCtnObject;
begin
  if ACtnObject.ObjectPooled then
     begin
       Result := nil;
       with ACtnObject do
       begin
         
       end;
     end
   else
     begin
       ACtnObject.Free;
       Result := nil;
     end;
end;

function GetInstanceCtnObject (AOwner : TComponent; classType : TCtnClass; Withdataset : boolean = false; aCtnSession : TCtnSession = nil) : TCustomCtnObject;
begin
  Result := nil;
  if CtnPoolList <> nil then
     Result := CtnPoolList.GetInstanceObject (AOwner,ClassType,WithDataset,aCtnSession)
   else
     begin
       try
         if Withdataset then
            Result := ClassType.CreateWithDataset (AOwner,aCtnSession)
          else
            Result := ClassType.Create (AOwner);
       except
       end;
     end;
  if Result <> nil then
     Result.DoAfterCreateobject;
end;

{ tDesignCtnObject }

{$ifdef fmx}
{$else}
constructor TDesignCtnObject.Create(aOwner: Tcomponent);
begin
  inherited Create (aOwner);
  if aOwner is TCustomctnObject then
     fCtnObject := aOwner as TCustomCtnObject;
  RefreshGrid;
end;

constructor TDesignCtnObject.CreateWithCtnObject(aOwner: Tcomponent;  aCtnObject: TCustomCtnObject);
begin
  inherited Create (aOwner);
  fCtnObject := aCtnObject;
  if fCtnObject <> nil then
     name := 'design_'+fCtnObject.Name;
{$ifdef vcl}
  if aOwner is TWinControl then
     Parent :=aOwner as TWinControl;
{$else}
{$endif}
  RefreshGrid;
end;

destructor TDesignCtnObject.Destroy;
begin

  inherited;
end;

function TDesignCtnObject.getCtnList: TCtnObjectList;
begin
  Result := nil;
  if fCtnObject <> nil then
     Result := fCtnObject.CtnList;
end;

function TDesignCtnObject.getCtnMasterSource: TCustomCtnObject;
begin
  Result := nil;
  if fCtnObject <> nil then
     Result := fCtnObject.CtnMasterSource;
end;

function TDesignCtnObject.getCtnParentList: TCtnObjectList;
begin
  Result := nil;
  if fCtnObject <> nil then
     Result := FCtnObject.CtnParentList;
end;

function TDesignCtnObject.getMergeToMaster: boolean;
begin
  Result := false;
  if fCtnObject <> nil then
     Result := FCtnObject.MergeToMaster;
end;

procedure TDesignCtnObject.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove ) and ( AComponent = FCtnObject ) then
     begin
       FCtnObject := nil;
//       RefreshGrid;
     end;
end;

procedure TDesignCtnObject.RefreshGrid;
begin
  RowCount := 1;
  Cells [0,0] := '';
  if fCtnObject <> nil then
     begin
       Cells[0,0] := FCtnObject.Name;
       if FCtnObject.CtnMasterSource <> nil then
          begin
            RowCount :=RowCount+2;
            Cells[0,RowCount-2] := 'CtnMasterSource';
            if FCtnObject.CtnMasterSource.Name='' then
               begin
                 Cells[0,RowCount-1] := FCtnObject.CtnMasterSource.ClassName;
               end
             else
            Cells[0,RowCount-1] := FCtnObject.CtnMasterSource.Name;
          end;

       if FCtnObject.CtnParentlist <> nil then
          begin
            RowCount :=RowCount+2;
            Cells[0,RowCount-1] := FCtnObject.CtnParentList.Name;
            Cells[0,RowCount-2] := 'CtnParentList';
          end;

       if FCtnObject.Ctnlist <> nil then
          begin
            RowCount :=RowCount+2;
            if FCtnObject.CtnList.Name='' then
               begin
                 fCtnObject.CtnList.Name := 'ctnlist_'+fCtnObject.Name;
               end;
            Cells[0,RowCount-1] := FCtnObject.CtnList.Name;
            Cells[0,RowCount-2] := 'CtnList';
          end;
     end;
end;

procedure TDesignCtnObject.setCtnList(const Value: TCtnObjectList);
begin
  if fCtnObject <> nil then
     fCtnObject.CtnList := value;
  RefreshGrid;
end;

procedure TDesignCtnObject.setCtnMasterSource(const Value: TCustomCtnObject);
begin
  if fCtnObject <> nil then
     fCtnObject.CtnMasterSource := value;
  RefreshGrid;
end;

procedure TDesignCtnObject.setCtnParentList(const Value: TCtnObjectList);
begin
  if fCtnObject <> nil then
     fCtnObject.CtnParentList := value;
  RefreshGrid;
end;

procedure TDesignCtnObject.setMergeToMaster(const Value: boolean);
begin
  if fCtnObject <> nil then
     fCtnObject.MergeToMaster := value;
  RefreshGrid;
end;

{ TDesignCtnObjectList }

constructor TDesignCtnObjectList.Create(aOwner: Tcomponent);
begin
  inherited create (aOwner);
  if aOwner is TctnObjectList then
     fCtnObjectList := aOwner as TCtnObjectList;
  RefreshGrid;
end;

constructor TDesignCtnObjectList.CreateWithCtnObjectList(aOwner: Tcomponent; aCtnObject: TCtnObjectList);
begin
  inherited Create (aOwner);
  fCtnObjectList := aCtnObject;
  if fCtnObjectList <> nil then
     begin
       if fCtnObjectList.Name <> '' then
          name := 'design_'+fCtnObjectList.Name
        else
          begin
            name := 'design_ctnlist_'+fCtnObjectList.CtnMaster.Name;
            fCtnObjectList.Name := 'ctnlist_'+fCtnObjectList.CtnMaster.Name;
          end;
     end;
  if aOwner is TWinControl then
     Parent :=aOwner as TWinControl;
  RefreshGrid;
end;

destructor TDesignCtnObjectList.Destroy;
begin

  inherited;
end;

function TDesignCtnObjectList.getCtnDetail: TCustomCtnObject;
begin
  Result := nil;
  if fCtnObjectList <> nil then
     Result := fCtnObjectList.CtnDetail;
end;

function TDesignCtnObjectList.getCtnMaster: TCustomCtnObject;
begin
  Result := nil;
  if fCtnObjectList <> nil then
     Result := fCtnObjectList.CtnMaster;
end;

procedure TDesignCtnObjectList.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification (AComponent,Operation);
  if (Operation = opRemove ) and ( AComponent = FCtnObjectList ) then
     begin
       FCtnObjectlist := nil;
//       RefreshGrid;
     end;
end;

procedure TDesignCtnObjectList.RefreshGrid;
begin
  RowCount := 1;
  Cells [0,0] := '';
  if fCtnObjectList <> nil then
     begin
       Cells[0,0] := FCtnObjectList.Name;
       if FCtnObjectList.CtnMaster <> nil then
          begin
            RowCount :=RowCount+2;
            Cells[0,RowCount-2] := 'CtnMaster';
            Cells[0,RowCount-1] := FCtnObjectList.CtnMaster.Name;
          end;
       if FCtnObjectList.CtnDetail <> nil then
          begin
            RowCount :=RowCount+2;
            Cells[0,RowCount-2] := 'CtnDetail';
            Cells[0,RowCount-1] := FCtnObjectList.CtnDetail.Name;
          end;
     end;
end;

procedure TDesignCtnObjectList.setCtnDetail(const Value: TCustomCtnObject);
begin
  if fCtnObjectList <> nil then
     fCtnObjectList.CtnDetail := value;
  RefreshGrid;
end;

procedure TDesignCtnObjectList.setCtnMaster(const Value: TCustomCtnObject);
begin
  if fCtnObjectList <> nil then
     fCtnObjectList.CtnMaster := value;
  RefreshGrid;
end;

{ TCustomDesignctnObject }

constructor TCustomDesignctnObject.Create(aOwner: Tcomponent);
begin
  inherited;
  FixedCols := 0;
  RowCount :=2;
  ColCount := 1;
  Width := 180;
  Height := 120;
  DefaultColWidth := width-4;
  DefaultRowHeight := 18;
  Font.Size := 8;
end;
{$endif}


{ CtnObjectTable }

constructor Table.Create(const aTableName : string);
begin
  inherited Create;
  FTableName := aTableName;
end;

{ Keyfieldcount }

constructor PrimaryKeyfieldcount.Create(const aKeyFieldCount: integer);
begin
  inherited Create;
  FKeyFieldCount := aKeyFieldCount;
end;

{ TAttributeValidation }
{
 Function:    TAttributeValidation.ValidateAttributes

 Description: Save the return address to an accessible variable
              on the stack.  We could do this with pure Delphi and
              some pointer jiggery-pokery, but this is cleaner.
}
(*
{$IFNDEF DEBUG}
procedure TAttributeValidation.ValidateAttributes;
begin
end;
{$ELSE}
{$IFDEF CPUX64}
procedure TAttributeValidation.ValidateAttributes;
asm
  push rbp
  sub  rsp, $20
  mov  rbp, rsp
                          // rcx = param 1; will already be pointing to Self.
  mov  rdx, [rbp+$28]     // rdx = param 2; rbp+$28 is return address on stack
  call TAttributeValidation.IntValidateAttributes;

  lea  rsp, [rbp+$20]
  pop  rbp
end;
{$ELSE}
procedure TAttributeValidation.ValidateAttributes;
asm
                            // eax = Self
  mov edx, dword ptr [esp]  // edx = parameter 1
  call TAttributeValidation.IntValidateAttributes
end;
{$ENDIF}

{
 Function:    TAttributeValidation.IntValidateAttributes

 Description: Find the closest function to the return address,
              and test the attributes in that function.  Assumes
              that the closest function is the correct one, so
              if RTTI is missing then you'll be in a spot of
              bother.
}
procedure TAttributeValidation.IntValidateAttributes(FReturnAddress: UIntPtr);
var
  FRttiType: TRttiType;
  FClosestRttiMethod, FRttiMethod: TRTTIMethod;
  FAttribute: TCustomAttribute;
begin
  with TRttiContext.Create do
  try
    FRttiType := GetType(ClassType);
    if not Assigned(FRttiType) then Exit;

    FClosestRttiMethod := nil;

    // Find nearest function for the return address
    for FRttiMethod in FRttiType.GetMethods do
    begin
      if (UIntPtr(FRttiMethod.CodeAddress) <= FReturnAddress) then
      begin
        if not Assigned(FClosestRttiMethod) or
            (UIntPtr(FRttiMethod.CodeAddress) > UIntPtr(FClosestRttiMethod.CodeAddress)) then
          FClosestRttiMethod := FRttiMethod;
      end;
    end;

    // Check attributes for the function
    if Assigned(FClosestRttiMethod) then
    begin
      for FAttribute in FClosestRttiMethod.GetAttributes do
      begin
/*
        if FAttribute is ValidationAttribute then
        begin
          if not (FAttribute as ValidationAttribute).Execute(FClosestRttiMethod) then
          begin
            Assert(False, 'Attribute '+FAttribute.ClassName+' did not validate on '+FClosestRttiMethod.Name);
          end;
        end;
*/
      end;
    end;
  finally
    Free;
  end;
end;
{$ENDIF}
*)


{ TCtnObjectEnumerator }

constructor TCtnObjectEnumerator.Create(AList: TCtnObjectList);
begin
  inherited Create;
  FIndex := -1;
  FList := AList;
end;

function TCtnObjectEnumerator.GetCurrent: Pointer;
begin
  Result := FList[FIndex];
end;

function TCtnObjectEnumerator.MoveNext: Boolean;
begin
  Result := FIndex < FList.Count - 1;
  if Result then
    Inc(FIndex);
end;

{ TCtnListEnumerator }

constructor TCtnListEnumerator.Create(AList: TCtnList);
begin
  inherited Create;
  FIndex := -1;
  FList := AList;
end;

function TCtnListEnumerator.GetCurrent: Pointer;
begin
  Result := FList[FIndex];
end;

function TCtnListEnumerator.MoveNext: Boolean;
begin
  Result := FIndex < FList.Count - 1;
  if Result then
    Inc(FIndex);
end;

Initialization
{$IFDEF NAG}
  if Pos( 'DELPHI32.EXE', UpperCase( Application.EXEName )) > 0 then
  else if FindWindow( 'TAppBuilder', nil ) > 0 then
  else begin
    ShowMessage( 'Thanks for evaluating Business Object Buider.'#10#13#10#13 +
                   'Please go to http://www.w-theque.com and register today.');
  end;
{$ENDIF}
  CtnClassInfoList := TCtnClassInfoList.Create;
  CtnClassInfoList.DestroyObjects := true;
  CtnClassFieldDescList := TCtnClassFieldDescList.Create;
  CtnClassFieldDescList.DestroyObjects := true;
  try
    RegisterClasses ([TCtnFmtMemoField,TCtnMemoField,TCtnHTMLMemoField,TCtnRTFMemoField,TCtnXMLMemoField,TCtnArrayOfSmallIntField,
                      TCtnArrayOfByteField,TCtnArrayOfDoubleField,TCtnArrayOfReal48Field,
                      TCtnImageField,TCtnJPEGField,TCtnBlobField,
                      TMasterDBCtnFieldDesc,TDBCtnFieldDesc,TMasterDBCtnFieldValues,
                      TDBCtnFieldValues,TDBCtnObjDesc,TDBCtnFieldDescBase]);
  except
  end;

{$ifdef UseGnuGetText}
  TP_GlobalIgnoreClassProperty (TCustomCtnObject,'name');
{$endif}

finalization
  CtnClassFieldDescList.Free;
  CtnClassFieldDescList := nil;
  CtnClassInfoList.Free;
  CtnClassInfoList := nil;
  if CtnPoolList <> nil then
     CtnPoolList.Free;
  CtnPropertyEditorClassList.Free;
  CtnPropertyEditorClassList := nil;
  CtnPropertyLookupDatasetList.Free;
  CtnPropertyLookupDatasetList := nil;
end.

// Doc-O-Matic
//  <remarks>
//      Use the find function to locate a AnsiString S in the AnsiString list.
//      Only use this function if the AnsiString list is sorted, to locate
//      a AnsiString in a non-sorted AnsiString list use IndexOf.
//  </remarks>
//  <seealso cref="IndexOf"/><seealso cref="Sort"/>
//  <seealso cref="Sorted"/>
//  <param name="S">The AnsiString to be located.</param>
//  <param name="Index">The index of S is returned through this
//              parameter if it
//              was found. It is not guaranteed that Index is not
//              modified, even if the AnsiString isn't found.</param>
//  <retval name="TRUE">if the AnsiString could be found in the
//             AnsiString list.</retval>
//  <retval name="FALSE">otherwise.</retval>
//  <summary>Locates a AnsiString in the AnsiString list.</summary>



type 
  TForm1 = class(TForm) 
    Button1: TButton;
    procedure Button1Click(Sender: TObject); 
    // Your routines (that you'll run by name) must be here 
    procedure Hello_World(Sender: TObject); 
  private 
    procedure ExecuteRoutine(Instance: TObject; Name: AnsiString);
  end; 

var 
  Form1: TForm1; 

type 
  TExecute = procedure of object; 

procedure TForm1.ExecuteRoutine(Instance: TObject; Name: AnsiString);
var 
  Routine: TMethod;
  Execute: TExecute; 
begin 
  Routine.Data := Pointer(Instance); 
  // Returns the address of a published method. 
  Routine.Code := Instance.MethodAddress(Name); 
  if Routine.Code = nil then Exit;
  Execute := TExecute(Routine); 
  Execute; 
end;

{ 
  If you develop a database related software, then a very popular task is to
  save some files (documents/images/reports/etc) in some BLOB field of table 
  and use these saved data later. 
  In this tip I want to show how this task could be solved. 
} 

// To save a file to BLOB: 
procedure TForm1.Button1Click(Sender: TObject); 
var 
  blob: TBlobStream; 
begin 
  blob := yourDataset.CreateBlobStream(yourDataset.FieldByName('YOUR_BLOB'), bmWrite);
  try 
    blob.Seek(0, soFromBeginning); 
    fs := TFileStream.Create('c:\your_name.doc', fmOpenRead or 
      fmShareDenyWrite); 
    try 
      blob.CopyFrom(fs, fs.Size) 
    finally 
      fs.Free
    end; 
  finally 
    blob.Free
  end; 
end; 
  // To load from BLOB:

procedure TForm1.Button1Click(Sender: TObject); 
var
  blob: TBlobStream; 
begin 
  blob := yourDataset.CreateBlobStream(yourDataset.FieldByName('YOUR_BLOB'), bmRead); 
  try 
    blob.Seek(0, soFromBeginning); 

    with TFileStream.Create('c:\your_name.doc', fmCreate) do 
      try 
        CopyFrom(blob, blob.Size)
      finally 
        Free 
      end; 
  finally 
    blob.Free 
  end; 
end; 

{ 
  Using this code you can work with any database engine (BDE/ADO/DAO/ODBC/etc) 
  and any file format (document of MS Word, spreadsheet of MS Excel, bitmap or 
  jpeg pictures, wav-files etc) 
} 






