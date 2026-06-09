{ 27/01/2017 22:22:50 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/01/2017 22:30:32 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.109)  }
{ 30/03/2016 23:23:04 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/11/2015 10:04:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 27/10/2015 22:11:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 20/08/2015 18:37:18 (GMT+2:00) > [escriou2] checked in   }
{ 19/08/2015 11:38:32 (GMT+2:00) > [escriou2] checked in   }
{ 15/08/2015 16:04:52 (GMT+2:00) > [escriou2] checked in   }
{ 14/08/2015 21:52:07 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 192.168.1.35)  }
{ 28/06/2015 21:12:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 17/09/2012 22:45:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2011 23:18:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/09/2004 18:49:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/03/2004 15:12:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/03/2004 15:11:22 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 16:54:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/12/2003 09:49:16 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecPho50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes,
{$ifdef fmx}
  fmx.Controls,fmx.forms,
{$else}
  Graphics, Controls,forms,
  wpToolsInterface,
{$endif}
  DB,
{$ifndef HectorLib}
{$ifdef fmx}
{$else}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
{$endif}
  HeCtn,
  ImageEn,ImageEnIO,IEVect,ImageEnProc,hyiedefs,dbimageen;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECPHO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
  published
    { Déclarations publiées }
    property OnAfterLoad;
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
  public
    procedure DoReport (Report:TComponent); override;
 end;

// [Table('HECPHO_METADATA')]
// [PrimaryKeyFieldCount (3)]
// [NameIdObject ('IdObj')]
// [SQLOrderbyStatement ('')]
// [NameIdRecord ('IdRecord')]
// [NameIdOrdre ('Idordre')]
 TCustCtnHECPHO_metadata = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FDATECREATION : TDate;
    FDESCRIPTION : AnsiString;
    FAUTEUR : AnsiString;
    FCOMMENTAIRE : TCtnXMLMemoField;
    FHAUTEUR : longint;
    FLARGEUR : longint;
    FDpi : longint;
    FScale : longint;
    FPublication : boolean;
    FIDAUTEUR : longint;
    FTAILLEIMAGE : longint;
    FFORMAT : AnsiString;
    FAutorisation : boolean;
    FFont : TFont;
    FPosX : integer;
    FPosY : integer;
    FEchellePixels : word;
    FEchellemm : word;
    FSignature : AnsiString;
    FClePhoto : AnsiString;
    FClePhotoEx : AnsiString;
    fIndexerTagPublic : boolean;
    fIndexerTagKeyWords : boolean;
    fIndexerTitle : boolean;
    fIndexerAuteur : boolean;
    fCotation : AnsiString;
    fResampling : integer;
    fFondVignette : TColor;
    fIndexerDossier : boolean;
    fsrcFilename : AnsiString;
    FDateModification : TDate;
    FIDOrdre : longint;
    fMeta : Boolean;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetClephotoEx (Value : AnsiString);
    procedure SetIDOBJLOC (Value : longint);
    procedure SetIDOBJ (Value : longint);
    procedure SetIDRecord (Value : longint);
    procedure SetScale (Value : longint);
    procedure SetFont(Value: TFont);
    function GetSignature : AnsiString;
    procedure SetHauteur (value : longint);
    procedure SetLargeur (value : longint);
    procedure SetDpi (value : longint);
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    class function GetCtnClassID : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write SetIDOBJLOC;
    Property IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property IDRECORD : longint read FIDRECORD write SetIDRECORD;
    Property DATECREATION : TDate read FDATECREATION write FDATECREATION;
    property DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    property AUTEUR : AnsiString read FAUTEUR write FAUTEUR;
    property COMMENTAIRE : TCtnXMLMemoField read FCOMMENTAIRE write FCOMMENTAIRE;
    property HAUTEUR : longint read FHAUTEUR write SetHAUTEUR;
    property LARGEUR : longint read FLARGEUR write SetLARGEUR;
    property DPI : longint read FDPI write SetDPI;
    property Scale : longint read FScale write SetScale;
    property Publication : boolean read FPublication write FPublication;
    property IdAuteur : longint read FIdAuteur write FIdAuteur;
    property TailleImage : longint read FTailleImage write FTailleImage;
    Property Format : AnsiString read FFormat write FFormat;
    property Autorisation : boolean read FAutorisation write FAutorisation;
    property Font : TFont read FFont write SetFont;
    property PosX : Integer read FPosX write FPosX;
    property PosY : Integer read FPosY write FPosY;
    property EchellePixels : word read FEchellePixels write FEchellePixels;
    property Echellemm : word read FEchellemm write FEchellemm;
    Property Signature : AnsiString read GetSignature write FSignature;
    Property _ClePhoto : AnsiString read FClePhoto write FClePhoto;
    Property ClePhotoEx : AnsiString read FClePhotoEx write SetClePhotoEx;
    property IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property Cotation : AnsiString read FCotation write FCotation;
    property Resampling : integer read FResampling write fResampling;
    property FondVignette : TColor read ffondVignette write ffondVignette;
    property IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property SrcFileName : AnsiString read fsrcFilename write fSrcFileName;
    property DateModification : TDate read FDateModification write fDateModification;
    function IOFileType : TIOFileType;
    property IdOrdre : longint read FIdOrdre write FIdOrdre;
//    property Meta : boolean read fMeta write FMeta;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write SetIDOBJLOC;
    Property _02_IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property _03_IDRECORD : longint read FIDRECORD write SetIDRECORD;
    Property _04_DATECREATION : TDate read FDATECREATION write FDATECREATION;
    property _05_DateModification : TDate read FDateModification write fDateModification;
    property _06_DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    property _07_HAUTEUR : longint read FHAUTEUR write SetHAUTEUR;
    property _08_LARGEUR : longint read FLARGEUR write SetLARGEUR;
    property _10_Scale : longint read FScale write SetScale;
    property _11_AUTEUR : AnsiString read FAUTEUR write FAUTEUR;
    property _12_COMMENTAIRE : TCtnXMLMemoField read FCOMMENTAIRE write FCOMMENTAIRE;
    property _13_Publication : boolean read FPublication write FPublication;
    property _14_IdAuteur : longint read FIdAuteur write FIdAuteur;
    property _15_TailleImage : longint read FTailleImage write FTailleImage;
    Property _16_Format : AnsiString read FFormat write FFormat;
    property _17_Autorisation : boolean read FAutorisation write FAutorisation;
    property _18_Font : TFont read FFont write SetFont;
    property _19_PosX : Integer read FPosX write FPosX;
    property _20_PosY : Integer read FPosY write FPosY;
    property _21_EchellePixels : word read FEchellePixels write FEchellePixels;
    property _22_Echellemm : word read FEchellemm write FEchellemm;
    Property _23_Signature : AnsiString read GetSignature write FSignature;
    Property _24_ClePhoto : AnsiString read FClePhoto write FClePhoto;
    Property _25_ClePhotoEx : AnsiString read FClePhotoEx write SetClePhotoEx;
    property _26_IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property _27_IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property _28_IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property _29_IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property _30_IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property _32_Cotation : AnsiString read FCotation write FCotation;
    property _33_SrcFileName : AnsiString read fsrcFilename write fSrcFileName;
    property _35_Resampling : integer read FResampling write fResampling;
    property _36_FondVignette : TColor read ffondVignette write ffondVignette;
    property _38_IdOrdre : longint read FIdOrdre write FIdOrdre;
    property _39_DPI : longint read FDPI write SetDPI;
//    property _50_Meta : boolean read fMeta write FMeta;
  public
    procedure DoReport (Report:TComponent); override;
    function CreateNewClePhotoEx : AnsiString;
    procedure Store; override;
    procedure Load; override;
(*
    procedure LoadInfoFromG2 (const url, username,password : AnsiString);
    procedure StoreInfoToG2 (const url, username,password : AnsiString);
*)
    procedure InjectIPTC (ImageIO : TImageEnIO);
    function GetFileName : String;
  end;

  TCustCtnHECPHO_metadataLocal = class(TCustCtnHECPHO_metadata)
  protected
    function GetAliasDatabase : String; override;
  end;

  TCtnHECPHO_metadataLocal = class(TCustCtnHECPHO_metadata)
  end;

// [Table('HECPHO50')]
  TCustCtnParamHECPHO50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : longint;
    FIDrecord : longint;
    FClePhotoEx : AnsiString;
    FIMAGE : TCtnImageField;
    FVIGNETTE : TCtnJPEGField;
    FVector : TCtnIEVField;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetIDOBJLOC (Value : longint);
    procedure SetIDOBJ (Value : longint);
    procedure SetIDRecord (Value : longint);
    procedure ExifInfo (ImageEn : TImageEnIO; listeInfo : TStringList);
    procedure SetClephotoEx (Value : AnsiString);
//    function LoadedFieldImageFormat: TDataFieldImageFormat;
  protected
    procedure SetCreateCtnNodes (value : boolean); override;
    procedure SetModified (value : boolean); override;
    class function GetCtnClassID : String; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write SetIDOBJLOC;
    Property IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property IDRecord : longint read FIdRecord write SetIDRecord;
    Property ClePhotoEx : AnsiString read FClePhotoEx write SetClePhotoEx;
    property IMAGE : TCtnImageField read FIMAGE write FIMAGE;
    property VIGNETTE : TCtnJPEGField read FVignette write FVignette;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write SetIDOBJLOC;
    Property _02_IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property _06_IDRecord : longint read FIdRecord write SetIDRecord;
    Property _25_ClePhotoEx : AnsiString read FClePhotoEx write SetClePhotoEx;
    property _08_IMAGE : TCtnImageField read FIMAGE write FIMAGE;
    property _09_VIGNETTE : TCtnJPEGField read FVignette write FVignette;
  public
    function GetPhoto : TCustCtnHecPho_metadata;
    function LoadFromFile  (Metadata : TCustCtnHECPHO_metadata;const AFileName : TFileName; QualityJPEG : integer; AFilter : hyiedefs.TResampleFilter; nativeFormat : array of String; const TailleVignette:integer; QualityJPEGVignette : integer; FillColor: TColor; Rognage : integer; LargeurMaxi : integer; HauteurMaxi : integer) : boolean; overload;
    function LoadFromFile  (const AFileName : TFileName) : boolean; overload;
    function SaveToFile  (Metadata : TCustCtnHECPHO_metadata; ALargeur,AHauteur,Quality:integer; const AFileName : AnsiString) : boolean; overload;
    function SaveToFile  (const AFileName : TFileName) : boolean; overload;
    function SaveToFile  (const AFileName : TFileName; AColorSpace : TIOJPEGColorspace) : boolean; overload;
    function SaveToTempFile (aFormat : string) : AnsiString;
//    procedure LoadImageFromG2 (const url, username,password : AnsiString);
//    procedure StoreImageToG2 (const url, username,password : AnsiString);
    procedure RotateImage (Metadata : TCustCtnHECPHO_metadata; Angle : double; AFilter : hyiedefs.TResampleFilter; const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor);
    procedure FlipImage (Metadata : TCustCtnHECPHO_metadata; dir : TFlipDir; AFilter : hyiedefs.TResampleFilter; const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor);
    procedure CreateThumbnail(Metadata : TCustCtnHECPHO_metadata; Width, Height: Integer; FillColor: TColor; CompressionQuality : byte; AFilter : hyiedefs.TResampleFilter);
    procedure InfosImage (InfoIPTC,infoEXIF : TStringList);
    procedure LoadPictureEx(ImageEnVect: TImageEnVect);
    procedure UpdateData(ImageEnVect: TImageEnVect);
    function Orientator (Metadata : TCustCtnHECPHO_metadata; Angle : double; AFilter : hyiedefs.TResampleFilter; const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor) : double;
  public
    function GetTempFile (aFormat : string): String;
  end;


  (* Classe composant *)
type
  TCtnParamHECPHO50 = class(TCustCtnParamHECPHO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  TCtnParamHECPHO50Local = class(TCtnParamHECPHO50)
  protected
    function GetAliasDatabase : String; override;
  end;

type
// [Table('HECPHOALBUM')]
 TCustCtnHECPHOALBUM = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCLEPHOTO : longint;
    FIdRecord : longint;
    fClePhotoExpho : AnsiString;
    FCOMMENTAIRE : TCtnXMLMemoField;
    FHAUTEUR : longint;
    FLARGEUR : longint;
    FJPGQUALITY : longint;
    FIDOrdre : longint;
    FIDAlignement : longint;
    FCleDossierDetail : AnsiString;
    FCRLEFT : longint;
    FCRTOP : longint;
    FCRRIGHT  : longint;
    FCRBOTTOM  :longint;
    FHAUTEURZoom : longint;
    FLARGEURZoom : longint;
    FZoom : boolean;
    FJPGQUALITYZOOM : longint;
    FNomParam : AnsiString;
    FParam : AnsiString;
    FTelecharge : boolean;
    FCommande : boolean;
    FHAUTEURExporte : longint;
    FLARGEURExporte : longint;
    FJPGQUALITYExporte : longint;
    FSignatureExporte : boolean;
    fIndexerTagPublic : boolean;
    fIndexerTagPrivate : boolean;
    fIndexerTagKeyWords : boolean;
    fIndexerTitle : boolean;
    fIndexerAuteur : boolean;
    fIndexerDossier : boolean;
    fVecteurs : TCtnImageField;
    procedure SetCLEPHOTO (value : longint);
    procedure SetIdRecord (value : longint);
    procedure SetCrLeft (value : longint);
    procedure SetCrRight (value : longint);
    procedure SetCrTop (value : longint);
    procedure SetCrBottom (value : longint);
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDRECORD : longint read FIDRECORD write SetIDRECORD;
    Property CLEPHOTO : longint read FCLEPHOTO write SetCLEPHOTO;
    Property CLEPHOTOExpho : AnsiString read FCLEPHOTOExpho Write FCLEPHOTOExPho;
    property COMMENTAIRE : TCtnXMLMemoField read FCOMMENTAIRE write FCOMMENTAIRE;
    property HAUTEUR : longint read FHAUTEUR write FHAUTEUR;
    property LARGEUR : longint read FLARGEUR write FLARGEUR;
    property JpgQuality : longint read FJpgQuality write FJpgQuality;
    property IdOrdre : longint read FIdOrdre write FIdOrdre;
    property IdAlignement : longint read FIdAlignement write FIdAlignement;
    Property CLEDossierDetail : AnsiString read FCLEDossierDetail write FCleDossierDetail;
    property CrLeft : longint read FCRLEFT write SetCrLeft;
    property CrRight : longint read FCRRight write SetCrRight;
    property CrBottom : longint read FCRBottom write SetCrBottom;
    property CrTop : longint read FCRTop write SetCrTop;
    property HAUTEURZoom : longint read FHAUTEURZoom write FHAUTEURZoom;
    property LARGEURZoom : longint read FLARGEURZoom write FLARGEURZoom;
    property Zoom : boolean read FZoom write FZoom;
    property JpgQualityZoom : longint read FJpgQualityZoom write FJpgQualityZoom;
    property NomParam : AnsiString read FNomParam write FNomParam;
    property Param : AnsiString read FParam write FParam;
    property Telecharge : boolean read FTelecharge write FTelecharge;
    property HAUTEURExporte : longint read FHAUTEURExporte write FHAUTEURExporte;
    property LARGEURExporte : longint read FLARGEURExporte write FLARGEURExporte;
    property JpgQualityExporte : longint read FJpgQualityExporte write FJpgQualityExporte;
    property SignatureExporte : boolean read FSignatureExporte write FSignatureExporte;
    property Commande : boolean read FCommande write FCommande;
    property IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property Vecteurs : TCtnImageField read FVecteurs write FVecteurs;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDRECORD : longint read FIDRECORD write SetIDRECORD;
    Property _01_CLEPHOTO : longint read FCLEPHOTO write SetCLEPHOTO;
    property _02_IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property _03_IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property _06_IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property _04_IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property _05_IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property _08_COMMENTAIRE : TCtnXMLMemoField read FCOMMENTAIRE write FCOMMENTAIRE;
    property _09_HAUTEUR : longint read FHAUTEUR write FHAUTEUR;
    property _10_LARGEUR : longint read FLARGEUR write FLARGEUR;
    property _11_JpgQuality : longint read FJpgQuality write FJpgQuality;
    property _12_IdOrdre : longint read FIdOrdre write FIdOrdre;
    property _13_IdAlignement : longint read FIdAlignement write FIdAlignement;
    Property _14_CLEDossierDetail : AnsiString read FCLEDossierDetail write FCleDossierDetail;
    property _15_CrLeft : longint read FCRLEFT write FCrLeft;
    property _16_CrRight : longint read FCRRight write FCrRight;
    property _17_CrBottom : longint read FCRBottom write FCrBottom;
    property _18_CrTop : longint read FCRTop write FCrTop;
    property _19_Zoom : boolean read FZoom write FZoom;
    property _20_HAUTEURZoom : longint read FHAUTEURZoom write FHAUTEURZoom;
    property _21_LARGEURZoom : longint read FLARGEURZoom write FLARGEURZoom;
    property _22_JpgQualityZoom : longint read FJpgQualityZoom write FJpgQualityZoom;
//    Property _09_IDRECORD : longint read FIDRECORD write FIDRECORD;
    property _23_Telecharge : boolean read FTelecharge write FTelecharge;
    property _24_HAUTEURExporte : longint read FHAUTEURExporte write FHAUTEURExporte;
    property _25_LARGEURExporte : longint read FLARGEURExporte write FLARGEURExporte;
    property _26_JpgQualityExporte : longint read FJpgQualityExporte write FJpgQualityExporte;
    property _27_SignatureExporte : boolean read FSignatureExporte write FSignatureExporte;
    property _28_Commande : boolean read FCommande write FCommande;
    property _29_NomParam : AnsiString read FNomParam write FNomParam;
    property _30_Param : AnsiString read FParam write FParam;
    property _31_Vecteurs : TCtnImageField read FVecteurs write FVecteurs;
    Property _32_CLEPHOTOExpho : AnsiString read FCLEPHOTOExpho write FCLEPHOTOExPho;
  public
  end;

 TCustCtnHECPHOALBUMLocal = class(TCustCtnHECPHOALBUM)
  protected
    function GetAliasDatabase : String; override;
 end;

type
 TCustCtnParamInternet = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCLEDossier : AnsiString;
    FIdObj : longint;
    FIdRecord : longint;
    FHAUTEUR : longint;
    FLARGEUR : longint;
    FJPGQUALITY : longint;
    FIDOrdre : longint;
    FIDAlignement : longint;
    FHAUTEURZoom : longint;
    FLARGEURZoom : longint;
    FZoom : boolean;
    FJPGQUALITYZOOM : longint;
    FTelecharge : boolean;
    FCommande : boolean;
    FHAUTEURExporte : longint;
    FLARGEURExporte : longint;
    FJPGQUALITYExporte : longint;
    FSignatureExporte : boolean;
    fIndexerTagPublic : boolean;
    fIndexerTagPrivate : boolean;
    fIndexerTagKeyWords : boolean;
    fIndexerTitle : boolean;
    fIndexerAuteur : boolean;
    fIndexerDossier : boolean;
    procedure SetCleDossier (value : AnsiString);
    procedure SetIdObj (value : longint);
    procedure SetIdRecord (value : longint);
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property CleDossier : AnsiString read FCleDossier write SetCleDossier;
    Property IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property IDRECORD : longint read FIDRECORD write SetIDRECORD;
    property HAUTEUR : longint read FHAUTEUR write FHAUTEUR;
    property LARGEUR : longint read FLARGEUR write FLARGEUR;
    property JpgQuality : longint read FJpgQuality write FJpgQuality;
    property IdOrdre : longint read FIdOrdre write FIdOrdre;
    property IdAlignement : longint read FIdAlignement write FIdAlignement;
    property HAUTEURZoom : longint read FHAUTEURZoom write FHAUTEURZoom;
    property LARGEURZoom : longint read FLARGEURZoom write FLARGEURZoom;
    property Zoom : boolean read FZoom write FZoom;
    property JpgQualityZoom : longint read FJpgQualityZoom write FJpgQualityZoom;
    property Telecharge : boolean read FTelecharge write FTelecharge;
    property HAUTEURExporte : longint read FHAUTEURExporte write FHAUTEURExporte;
    property LARGEURExporte : longint read FLARGEURExporte write FLARGEURExporte;
    property JpgQualityExporte : longint read FJpgQualityExporte write FJpgQualityExporte;
    property SignatureExporte : boolean read FSignatureExporte write FSignatureExporte;
    property Commande : boolean read FCommande write FCommande;
    property IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
  published
    { Déclarations publiées }
    Property _00_CleDossier : AnsiString read FCleDossier write SetCleDossier;
    Property _01_IDOBJ : longint read FIDOBJ write SetIDOBJ;
    Property _02_IDRECORD : longint read FIDRECORD write SetIDRECORD;
    property _03_IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property _04_IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
//    property IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property _05_IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property _06_IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property _09_HAUTEUR : longint read FHAUTEUR write FHAUTEUR;
    property _10_LARGEUR : longint read FLARGEUR write FLARGEUR;
    property _11_JpgQuality : longint read FJpgQuality write FJpgQuality;
    property _13_IdAlignement : longint read FIdAlignement write FIdAlignement;
    property _19_Zoom : boolean read FZoom write FZoom;
    property _20_HAUTEURZoom : longint read FHAUTEURZoom write FHAUTEURZoom;
    property _21_LARGEURZoom : longint read FLARGEURZoom write FLARGEURZoom;
    property _22_JpgQualityZoom : longint read FJpgQualityZoom write FJpgQualityZoom;
    property _23_Telecharge : boolean read FTelecharge write FTelecharge;
    property _24_HAUTEURExporte : longint read FHAUTEURExporte write FHAUTEURExporte;
    property _25_LARGEURExporte : longint read FLARGEURExporte write FLARGEURExporte;
    property _26_JpgQualityExporte : longint read FJpgQualityExporte write FJpgQualityExporte;
    property _27_SignatureExporte : boolean read FSignatureExporte write FSignatureExporte;
    property _28_Commande : boolean read FCommande write FCommande;
  public
  end;

 TCustCtnParamInternetLocal = class(TCustCtnParamInternet)
  protected
    function GetAliasDatabase : String; override;
 end;

type
  TMasterCtnVignetteHECPHO50 = class(TMasterCtnHECPHO50)
  private
    { Déclarations privées }
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
  published
  end;

  TCustCtnVignetteHECPHO50 = class(TCustCtnHECPHO_metadata)
  private
    { Déclarations privées }
    FVIGNETTE : TCtnJPEGField;
  protected
  public
    { Déclarations publiques }
    Property VIGNETTE : TCtnJPEGField read FVIGNETTE write FVIGNETTE;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _08_VIGNETTE : TCtnJPEGField read FVIGNETTE write FVIGNETTE;
  public
  end;

  TCtnVignetteHECPHO50 = class(TCustCtnVignetteHECPHO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
// [Table('HECPHOORG')]
 TCtnHECPHOORG = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FCLE : AnsiString;
    FNOM : AnsiString;
    FCLEPROPRIETAIRE : AnsiString;
    FIDAUTEUR : longint;
    FDATECREATION : TDate;
    FPublication : boolean;
    FVisible : boolean;
    FClePhoto : AnsiString;
    FTypeDossier : integer;
    FAutorisation : boolean;
    FClePassword : AnsiString;
    FItemLevel : longint;
    FNumItems : longint;
    fIndexerTagPublic : boolean;
    fIndexerTagPrivate : boolean;
    fIndexerTagKeyWords : boolean;
    fIndexerTitle : boolean;
    fIndexerAuteur : boolean;
    fIndexerDossier : boolean;
    fAccesAuteurSeul : boolean;
    FTailleVignette: integer;
    FTailleVignetteImport: integer;
    FCompressionJPEGVignette : integer;
    FCompressionJPEG : integer;
    FLargeurMaxi : integer;
    FHauteurMaxi : integer;
    FRognage : integer;
    fcotation : AnsiString;
    fResampling : integer;
    fFondVignette : TColor;
    fOrdreAscendant : boolean;
    fCritereTri : integer;
    fTypeWebGallery : integer;
    fUrlWebGallery : AnsiString;
    fUsernameWebGallery : AnsiString;
    fPasswordWebGallery : AnsiString;
    procedure SetCle (Value : AnsiString);
    procedure SetNom (Value : AnsiString);
    procedure SetCleProprietaire (Value : AnsiString);
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure ResetDBFieldInfo (value : TDbFieldInfoType);
    class procedure SetupFieldsProperties; override;
    Property CLE : AnsiString read FCle write SetCle;
    property Nom : AnsiString read FNom write SetNom;
    Property CLEProprietaire : AnsiString read FCleProprietaire write SetCleProprietaire;
    property IdAUTEUR : longint read FIdAUTEUR write FIdAUTEUR;
    Property DATECREATION : TDate read FDATECREATION write FDATECREATION;
    property Publication : boolean read FPublication write FPublication;
    property Visible : boolean read FVisible write FVisible;
    property ClePhoto : AnsiString read FClePhoto write FClePhoto;
    property TypeDossier : integer read FTypeDossier write FTypeDossier;
    property Autorisation : boolean read FAutorisation write FAutorisation;
    Property ClePassword : AnsiString read FClePassword write FClePassword;
    Property ItemLevel : longint read FItemLevel write FItemLevel;
    Property NumItems : longint read FNumItems write FNumItems;
    property IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property AccesAuteurSeul : boolean read FAccesAuteurSeul write FAccesAuteurSeul;
    property TailleVignetteImport : integer read FTailleVignetteImport write FTailleVignetteImport;
    property TailleVignette : integer read FTailleVignette write FTailleVignette;
    property CompressionJPEGVignette : integer read FCompressionJPEGVignette write FCompressionJPEGVignette;
    property CompressionJPEG : integer read FCompressionJPEG write FCompressionJPEG;
    property LargeurMaxi : integer read FLargeurMaxi write FLargeurMaxi;
    property HauteurMaxi : integer read FHauteurMaxi write FHauteurMaxi;
    property Rognage : integer read FRognage write FRognage;
    property Cotation : AnsiString read FCotation write FCotation;
    property Resampling : integer read FResampling write fResampling;
    property FondVignette : TColor read ffondVignette write ffondVignette;
    property CritereTri : integer read FCritereTri write fCritereTri;
    property OrdreAscendant : boolean read FOrdreAscendant write fOrdreAscendant;
    property TypeWebGallery : integer read fTypeWebGallery write fTypeWebGallery;
    property UrlWebGallery : AnsiString read fUrlWebGallery write fUrlWebGallery;
    property UsernameWebGallery : AnsiString read fUserNameWebGallery write fUserNameWebGallery;
    property PasswordWebGallery : AnsiString read fPasswordWebGallery write fPasswordWebGallery;
  published
    { Déclarations publiées }
    property ReadWrite;
    Property _01_CLE : AnsiString read FCle write SetCle;
    property _02_Nom : AnsiString read FNom write FNom;
    Property _03_CLEProprietaire : AnsiString read FCleProprietaire write SetCleProprietaire;
    property _04_IdAUTEUR : longint read FIdAUTEUR write FIdAUTEUR;
    Property _05_DATECREATION : TDate read FDATECREATION write FDATECREATION;
    property _06_Publication : boolean read FPublication write FPublication;
    property _07_ClePhoto : AnsiString read FClePhoto write FClePhoto;
    property _08_TypeDossier : integer read FTypeDossier write FTypeDossier;
    property _09_Autorisation : boolean read FAutorisation write FAutorisation;
    Property _10_ClePassword : AnsiString read FClePassword write FClePassword;
    Property _11_ItemLevel : longint read FItemLevel write FItemLevel;
    Property _12_NumItems : longint read FNumItems write FNumItems;
    property _13_IndexertagPublic : boolean read FIndexerTagPublic write FIndexertagPublic;
    property _14_IndexertagKeywords : boolean read FIndexerTagKeyWords write FIndexertagKeywords;
    property _15_IndexerTitle : boolean read FIndexerTitle write FIndexerTitle;
    property _16_IndexerAuteur : boolean read FIndexerAuteur write FIndexerAuteur;
    property _17_IndexerDossier : boolean read fIndexerDossier write fIndexerDossier;
    property _18_AccesAuteurSeul : boolean read FAccesAuteurSeul write FAccesAuteurSeul;
    property _30_TailleVignetteImport : integer read FTailleVignetteImport write FTailleVignetteImport;
    property _31_TailleVignette : integer read FTailleVignette write FTailleVignette;
    property _32_CompJPEGVignette : integer read FCompressionJPEGVignette write FCompressionJPEGVignette;
    property _33_CompressionJPEG : integer read FCompressionJPEG write FCompressionJPEG;
    property _34_LargeurMaxi : integer read FLargeurMaxi write FLargeurMaxi;
    property _35_HauteurMaxi : integer read FHauteurMaxi write FHauteurMaxi;
    property _36_Rognage : integer read FRognage write FRognage;
    property _37_Cotation : AnsiString read FCotation write FCotation;
    property _38_Resampling : integer read FResampling write fResampling;
    property _39_FondVignette : TColor read ffondVignette write ffondVignette;
    property _40_Visible : boolean read FVisible write FVisible;
    property _43_CritereTri : integer read FCritereTri write fCritereTri;
    property _44_OrdreAscendant : boolean read FOrdreAscendant write fOrdreAscendant;
    property _45_TypeWebGallery : integer read fTypeWebGallery write fTypeWebGallery;
    property _46_UrlWebGallery : AnsiString read fUrlWebGallery write fUrlWebGallery;
    property _47_UsernameWebGallery : AnsiString read fUserNameWebGallery write fUserNameWebGallery;
    property _48_PasswordWebGallery : AnsiString read fPasswordWebGallery write fPasswordWebGallery;
  public
    procedure Store; override;
    procedure Load; override;
(*
    procedure LoadFromG2;
    procedure StoreToG2;
*)
  end;

 TCtnHECPHOORGLocal = class(TCtnHECPHOORG)
  protected
    function GetAliasDatabase : String; override;
 end;


procedure Register;

resourceString
     sdlDateCreation = 'Date de création';
     sdlDateModification = 'Date de modification';
     sdlTitre= 'Titre';
     sdlCoteClassement = 'Cote de classement';
     sdlFiltreEchantillonage = 'Filtre de réechantillonage';
     sdlCouleurFond= 'Couleur de fond de la vignette';
     sdlAuteurImage= 'Auteur image';
     sdlIdentifiantAuteur= 'Identifiant Auteur';
     sdlDescription= 'Description';
     sdlHauteurImage= 'Hauteur image (pixels)';
     sdlLargeurImage= 'Largeur image (pixels)';
     sdlDPIImage= 'Dot per Inch image (dpi)';
     sdlTailleImage= 'Taille de l''image (octets)';
     sdlZoomImage = 'Zoom image';
     sdlImagePublique = 'Image publiée dans la photothèque';
     sdlNecessiteAutorisation= 'Nécessite une autorisation';
     sdlFormatImage= 'Format de l''image';
     sdlSignatureImage= 'Signature de l''image';
     sdlIndexerZonePublique = 'Indexer la zone publique';
     sdlIndexerKeywords = 'Indexer la balise keywords';
     sdlIndexerTitre= 'Indexer le titre';
     sdlIndexerAuteur= 'Indexer l''auteur';
     sdlIndexerNomDossier= 'Indexer les noms des dossiers';
     sdlNomFichierSource= 'Nom du fichier source';
     sdlHauteurImageZoom= 'Hauteur image zoomée (pixels)';
     sdlLargeurImageZoom= 'Largeur image zoomée(pixels)';
     sdlPossibiliteZoomer= 'Possibilité de zoomer l''image';
     sdlPossibiliteTelecharger = 'Possibilité de télécharger l''image';
     sdlHauteurImageExporte= 'Hauteur image exportée (pixels)';
     sdlLargeurImageExporte= 'Largeur image exportée(pixels)';
     sdlQualiteJpegExporte= 'Qualité Jpeg exportation';
     sdlSigneImageExporte= 'Signe l''image exportée';
     sdlCommandeImage= 'Possibilité de commander l''image';
     sdlQualiteJpegZoom= 'Qualité Jpeg zoom';
     sdlNomParam= 'Nom Paramètre';
     sdlValeurParam= 'Valeur Paramètre';
     sdlQualiteJpeg= 'Qualité Jpeg';
     sdlAlignementImage= 'Alignement de l''image';
     sdlOrdreApparitionImage= 'Ordre d''apparition des images';
     sdlCleDossierDetail= 'Clé du dossier détail';
     sdlOrdreAscendant = 'Ordre d''afficage ascendant';
     sdlCritereTri = 'Critère de tri des images';
     sdlTypeWebGallery ='Type de gallery web (G2, Picasa)';
     sdlUrlWebGallery = 'Url de la gallery Web';
     sdlUsernameWebGallery = 'Utilisateur gallery web';
     sdlPasswordWebGallery ='Mot de passe Gallery Web';
(*
     siptcObjectName ='Object name';
     siptcCaption='Caption/Abstract';
     siptcKeywords='Keywords';
     siptcSpecialInstructions='Special Instructions';
     siptcDateCreated='Date Created (CCYYMMDD)';
     siptcTimeCreated='Time Created (HHMMSS±HHMM)';
     siptcByLine='By-line';
     siptcCity='City';
     siptcProvinceState='Province/State';
     siptcCountryCode='Country/Primary Location Code';
     siptcCountryName='Country/Primary Location Name';
     siptcTransmissionReference='Original Transmission Reference';
     siptccredit='Credit';
     sIptcSource='Source';
     sIptcWriterEditor='Writer/Editor';
     sIptcEditStatus='Edit status';
     sIptcUrgency='Urgency';
     sIptcCategory='Category';
     sIptcSupplementalCategory='Supplemental Category';
     sIptcFixtureIdentifier='Fixture Identifier';
     sIptcReleaseDate='Release Date (CCYYMMDD)';
     sIptcReleaseTime='Release Time (HHMMSS±HHMM)';
     sIptcReferenceService='Reference Service';
     sIptcReferenceDate='Reference Date (CCYYMMDD)';
     sIptcReferenceNumber='Reference Number';
     sIptcOriginatingProgram='Originating Program';
     sIptcProgramVersion='Program Version';
     sIptcObjectCycle='Object Cycle (a=morning, b=evening, c=both)';
     sIptcCopyrightNotice='Copyright Notice';
     sIptcImageType='Image Type';
*)
     siptcObjectName ='Nom de l''objet / titre';
     siptcCaption='Description, Résumé, Commentaire';
     siptcKeywords='Mots-clés';
     siptcSpecialInstructions='Instructions spéciales';
     siptcDateCreated='forme AAAAMMJJ  Date de création de l''objet';
     siptcTimeCreated='forme HHMMSS±HHMM  Heure de création de l''objet';
     siptcByLine='Créateur de l''objet (auteur): nom du rédacteur, du photographe, etc.';
     siptcByLineTitle='Titre du créateur ou des créateurs : Staff Photographer, Envoyé spécial';
     siptcCity='Ville';
     siptcProvinceState='Province/Etat';
     siptcCountryCode='Code du pays, suit la norme ISO3166 (codes pays sur 3 caractères)';
     siptcCountryName='Libellé du pays';
     siptcTransmissionReference='Référence de la transmission (code)';
     siptccredit='Crédit (fournisseur de l''objet)';
     sIptcSource='Source (propriétaire intellectuel de l''objet)';
     sIptcWriterEditor='Auteur de la Description (du champ 120)';
     sIptcEditStatus='Statut éditorial';
     sIptcUrgency='Priorité';
     sIptcCategory='Catégorie';
     sIptcSupplementalCategory='Catégorie supplémentaire';
     sIptcFixtureIdentifier='Identificateur';
     sIptcReleaseDate='forme AAAAMMJJ  Date de disponibilité';
     sIptcReleaseTime='forme HHMMSS±HHMM  Heure de disponibilité)';
     sIptcReferenceService='Service de référence';
     sIptcReferenceDate='forme AAAAMMJJ  Date de référence';
     sIptcReferenceNumber='Numéro de référence';
     sIptcOriginatingProgram='Programme ayant créé l''objet';
     sIptcProgramVersion='Version du programme ayant créé l''objet';
     sIptcObjectCycle='Cycle de l''objet a = le matin, b = l''après-midi, c = matin et après-midi';
     sIptcCopyrightNotice='Copyright';
     sIptcImageType='Type de l''image (cf. le document IPTC-NAA IIMV4)';
     sIptcHeadline ='Titre';

(*
http://perso.club-internet.fr/peccatte/software/Metadata.htm
DataSet  Nom  Description  Traduction et Commentaire
5  Object Name  non répétable, 64 caractères maximum  Nom de l'objet
7  Edit Status  non répétable, 64 caractères maximum  Statut éditorial
10  Urgency  non répétable, un seul caractère  Priorité
15  Category  non répétable, 3 caractères maximum  Catégorie - ce champ est obsolète dans IIMV4
20  Supplemental Category  répétable, 32 caractères maximum  Catégorie supplémentaire - ce champ est obsolète dans IIMV4
22  Fixture Identifier  non répétable, 32 caractères maximum  Identificateur
25  Keywords  répétable, 64 caractères maximum  Mots-clés
30  Release Date  non répétable, 8 caractères, forme AAAAMMJJ  Date de disponibilité
35  Release Time  non répétable, 11 caractères, forme HHMMSS±HHMM  Heure de disponibilité, suit la norme ISO8601.
Ex. 090000-0500 = disponible à 9h00, temps de New York (5 heures avant TU)
40  Special Instructions  non répétable, 256 caractères maximum  Instructions spéciales
45  Reference service  répétable, 10 caractères maximum. Optionnel  Service de référence (doit être suivi des champs 47 et 50)
47  Reference Date  obligatoire si le champ 45 est présent, 8 caractères, forme AAAAMMJJ  Date de référence
50  Reference Number  obligatoire si le champ 45 est présent, 10 caractères maximum  Numéro de référence
55  Date Created  non répétable, 8 caractères, forme AAAAMMJJ  Date de création de l'objet
60  Time Created  non répétable, 11 caractères, forme HHMMSS±HHMM  Heure de création de l'objet, suit la norme ISO8601.
65  Originating Program  non répétable, 32 caractères maximum  Programme ayant créé l'objet
70  Program version  non répétable, 10 caractères maximum  Version du programme ayant créé l'objet
75  Object cycle  non répétable, un seul caractère  Cycle de l'objet
'a' = le matin, 'b' = l'après-midi, 'c' = matin et après-midi
80  By-line  répétable, 32 caractères maximum  Créateur de l'objet (auteur): nom du rédacteur, du photographe, etc.
85  By-line Title  répétable, 32 caractères maximum  Titre du créateur ou des créateurs.
Ex. "Staff Photographer", "Envoyé spécial"
90  City  non répétable, 32 caractères maximum  Ville
95  Province/State  non répétable, 32 caractères maximum  Province/État
100  Country/Primary Location Code  non répétable, 3 caractères  Code du pays, suit la norme ISO3166 (codes pays sur 3 caractères)
101  Country/Primary Location Name  non répétable, 64 caractères maximum  Libellé du pays
103  Original Transmission Reference  non répétable, 32 caractères maximum  Référence de la transmission (code)
105  Headline  non répétable, 256 caractères maximum  Titre
110  Credit  non répétable, 32 caractères maximum  Crédit (fournisseur de l'objet)
115  Source  non répétable, 32 caractères maximum  Source (propriétaire intellectuel de l'objet)
116  Copyright Notice  non répétable, 128 caractères maximum  Copyright
118  Contact  répétable, 128 caractères maximum  Contact
120  Caption/Abstract  non répétable, 2000 caractères maximum  Description, Résumé, Commentaire
122  Writer/Editor  répétable, 32 caractères maximum  Auteur de la Description (du champ 120)
130  Image Type  non répétable, 2 caractères  Type de l'image (cf. le document IPTC-NAA IIMV4)
*)

type
	iptc_item=record
   	r:integer;
      d:integer;
      s:AnsiString;
   end;

const
  iptc:array [0..31] of iptc_item=(
    (r:2;	d:5;	s:siptcObjectName),
    (r:2;	d:120;	s:sIptcCaption),
    (r:2;	d:25;	s:sIptcKeywords),
    (r:2;	d:40;	s:siptcSpecialInstructions),
    (r:2;	d:55;	s:sIptcDateCreated),
    (r:2;	d:60;	s:sIptcTimeCreated),
    (r:2;	d:80;	s:sIptcByline),
    (r:2;	d:85;	s:sIptcByline),
    (r:2;	d:90;	s:sIptcCity),
    (r:2;	d:95;	s:sIptcProvinceState),
    (r:2;	d:100;	s:sIptcCountryCode),
    (r:2;	d:101;	s:sIptcCountryName),
    (r:2;	d:103;	s:sIptcTransmissionReference),
    (r:2;	d:110;	s:sIptcCredit),
    (r:2;	d:115;	s:sIptcSource),
    (r:2;	d:122;	s:sIptcWriterEditor),
    (r:2;	d:7;		s:sIptcEditstatus),
    (r:2;	d:10;	s:sIptcUrgency),
    (r:2;	d:15;	s:sIptcCategory),
    (r:2;	d:20;	s:sIptcSupplementalCategory),
    (r:2;	d:22;	s:sIptcFixtureIdentifier),
    (r:2;	d:30;	s:sIptcReleaseDate),
    (r:2;	d:35;	s:sIptcReleaseTime),
    (r:2;	d:45;	s:sIptcReferenceService),
    (r:2;	d:47;	s:sIptcReferenceDate),
    (r:2;	d:50;	s:sIptcReferenceNumber),
    (r:2;	d:65;	s:sIptcOriginatingProgram),
    (r:2;	d:70;	s:sIptcProgramVersion),
    (r:2;	d:75;	s:sIptcObjectCycle),
    (r:2;	d:116;	s:sIptcCopyrightNotice),
    (r:2;	d:130;	s:sIptcimageType),
    (r:2;	d:105;	s:sIptcHeadLine));

implementation

uses
  CtnConsts,Constantes,CtnDBTools,IDDictios,Dictios,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
//  G2Client,
  ControlTools,CtnSysTools,HtmlTools,
  GraphicEx,Jpeg, JpegConv, IniFiles;

(*
procedure TForm1.Button1Click(Sender: TObject);
var
	i,idx:integer;
begin
	// load values from the properties grid
	for i:=0 to high(iptc) do
   	with ImageEnView1.io.Params.IPTC_Info do begin
			idx:=IndexOf(iptc[i].r, iptc[i].d);
         if idx<0 then
         	AddStringItem(iptc[i].r, iptc[i].d, StringGrid1.Cells[1,i+1])	// item doesn't exist, create it
         else
         	StringItem[idx]:=StringGrid1.Cells[1,i+1];	// item already exists, just replace it
      end;
	// inject iptc
	ImageEnView1.io.InjectJpegIPTC( FileListBox1.FileName );
end;
*)

const
(*
EXIF_Orientation

The orientation of the camera relative to the scene, when the image was captured

1 top left side
2 top right side
3 bottom right side
4 bottom left side
5 left side top
6 right side top
7 right side bottom
8 left side bottom
*)
  Exif_Orientation : array [1..8] of AnsiString =
('1 top left side',
'2 top right side',
'3 bottom right side',
'4 bottom left side',
'5 left side top',
'6 right side top',
'7 right side bottom',
'8 left side bottom');

(*
EXIF_XResolution, EXIF_YResolution

Display/Print resolution of image. Default value is 1/72inch, but it has no mean because personal computer doesn't use this value to display/print out.


EXIF_ResolutionUnit

Unit of XResolution/YResolution.

1 means no-unit
2 means inch
3 means centimeter
Default value is 2 (inch)
*)
  Exif_ResolutionUnit : array [1..3] of AnsiString =
('no-unit',
'inch',
'centimeter');
(*
EXIF_Software

Shows firmware(internal software of digicam) version number


EXIF_DateTime

Date/Time of image was last modified. Data format is "YYYY:MM:DD HH:MM:SS"+0x00, total 20bytes. If clock has not set or digicam doesn't have clock, the field may be filled with spaces. In usual, it has the same value of DateTimeOriginal


EXIF_WhitePoint[0..1]

Defines chromaticity of white point of the image. If the image uses CIE Standard Illumination D65(known as international standard of 'daylight'), the values are '3127/10000,3290/10000'.


EXIF_PrimaryChromaticities[0..5]

Defines chromaticity of the primaries of the image.
If the image uses CCIR Recommendation 709 primaries, values are '640/1000,330/1000,300/1000,600/1000,150/1000,0/1000'.


EXIF_YCbCrCoefficients[0..2]

When image format is YCbCr, this value shows a constant to translate it to RGB format. In usual, values are '0.299/0.587/0.114'.


EXIF_YCbCrPositioning

When image format is YCbCr and uses 'Subsampling' (cropping of chroma data, all the digicam do that),
defines the chroma sample point of subsampling pixel array.

1 means the center of pixel array
2 means the datum point.

EXIF_ReferenceBlackWhite[0..5]

Shows reference value of black point/white point.
In case of YCbCr format, first 2 show black/white of Y, next 2 are Cb, last 2 are Cr.
In case of RGB format, first 2 show black/white of R, next 2 are G, last 2 are B.


EXIF_Copyright

Shows copyright information


EXIF_ExposureTime

Exposure time (reciprocal of shutter speed). Unit is second.


EXIF_FNumber

The actual F-number(F-stop) of lens when the image was taken.


EXIF_ExposureProgram

Exposure program that the camera used when image was taken.

1 means manual control
2 program normal
3 aperture priority
4 shutter priority
5 program creative (slow program)
6 program action(high-speed program)
7 portrait mode
8 landscape mode.
*)
  Exif_ExposureProgram : array [1..8] of AnsiString =
('manual control',
'program normal',
'aperture priority',
'shutter priority',
'program creative (slow program)',
'program action(high-speed program)',
'portrait mode',
'landscape mode');

(*
EXIF_ISOSpeedRatings[0..1]

CCD sensitivity equivalent to Ag-Hr film speedrate.


EXIF_ExifVersion

Exif version number. Stored as 4bytes of ASCII character. If the picture is based on Exif V2.1, value is "0210". Since the type is 'undefined', there is no NULL(0x00) for termination.


EXIF_DateTimeOriginal

Date/Time of original image taken. This value should not be modified by user program. Data format is "YYYY:MM:DD HH:MM:SS"+0x00, total 20bytes. If clock has not set or digicam doesn't have clock, the field may be filled with spaces. In the Exif standard, this tag is optional, but it is mandatory for DCF.


EXIF_DateTimeDigitized

Date/Time of image digitized. Usually, it contains the same value of DateTimeOriginal(0x9003). Data format is "YYYY:MM:DD HH:MM:SS"+0x00, total 20bytes. If clock has not set or digicam doesn't have clock, the field may be filled with spaces. In the Exif standard, this tag is optional, but it is mandatory for DCF.


EXIF_CompressedBitsPerPixel

The average compression ratio of JPEG (rough estimate)


EXIF_ShutterSpeedValue

Shutter speed by APEX value.
To convert this value to ordinary 'Shutter Speed'; calculate this value's power of 2, then reciprocal.
For example, if the ShutterSpeedValue is '4', shutter speed is 1/(24)=1/16 second.


EXIF_ApertureValue

The actual aperture value of lens when the image was taken. Unit is APEX.
To convert this value to ordinary F-number (F-stop), calculate this value's power of root 2 (=1.4142).
For example, if the ApertureValue is '5', F-number is 1.41425 = F5.6.


EXIF_BrightnessValue

Brightness of taken subject, unit is APEX.
To calculate Exposure(Ev) from BrigtnessValue(Bv), you must add SensitivityValue(Sv).

Ev=Bv+Sv   Sv=log2(ISOSpeedRating/3.125)
ISO100:Sv=5, ISO200:Sv=6, ISO400:Sv=7, ISO125:Sv=5.32.

EXIF_ExposureBiasValue

Exposure bias(compensation) value of taking picture. Unit is APEX(EV).


EXIF_MaxApertureValue

Maximum aperture value of lens.
You can convert to F-number by calculating power of root 2 (same process of ApertureValue).


EXIF_SubjectDistance

Distance to focus point, unit is meter.


EXIF_MeteringMode

Exposure metering method.

0 means unknown
1 average
2 center weighted average
3 spot
4 multi-spot
5 multi-segment
6 partial
255 other.
*)
function Exif_MeteringMode (value : integer) : AnsiString;
begin
  result := '';
  case value of
    0 : Result :='unknown';
    1 : Result :='average';
    2 : Result :='center weighted average';
    3 : Result :='spot';
    4 : Result :='multi-spot';
    5 : Result :='multi-segment';
    6 : Result :='partial';
    255 : Result :='other';
  end
end;

(*
EXIF_LightSource

Light source, actually this means white balance setting.

0 means unknown
1 daylight
2 fluorescent
3 tungsten
10 flash
17 standard light A
18 standard light B
19 standard light C
20 D55
21 D65
22 D75
255 other.
*)
function Exif_LightSource (value : integer) : AnsiString;
begin
  Result := '';
  case value of
    0 : Result := 'unknown';
    1 : Result := 'daylight';
    2 : Result := 'fluorescent';
    3 : Result := 'tungsten';
    10 : Result := 'flash';
    17 : Result := 'standard light A';
    18 : Result := 'standard light B';
    19 : Result := 'standard light C';
    20 : Result := 'D55';
    21 : Result := 'D65';
    22 : Result := 'D75';
    255 : Result := 'other';
  end;
end;
(*
EXIF_Flash

0 means flash did not fire
1 flash fired
5 flash fired but strobe return light not detected
7 flash fired and strobe return light detected
*)
function Exif_Flash (value : integer) : AnsiString;
begin
  result := '';
  case value of
    0 : result := 'flash did not fire';
    1 : result := 'flash fired';
    5 : result := 'flash fired but strobe return light not detected';
    7 : result := 'flash fired and strobe return light detected';
  end;
end;
(*
EXIF_FocalLength

Focal length of lens used to take image. Unit is millimeter.


EXIF_SubsecTime, EXIF_SubsecTimeOriginal, EXIF_SubsecTimeDigitized

Some of digicam can take 2~30 pictures per second, but DateTime/DateTimeOriginal/DateTimeDigitized tag can't record the sub-second time. SubsecTime tag is used to record it.
For example, DateTimeOriginal = "1996:09:01 09:15:30", SubSecTimeOriginal = "130", Combined original time is "1996:09:01 09:15:30.130"


EXIF_FlashPixVersion

Stores FlashPix version.
If the image data is based on FlashPix formar Ver.1.0, value is "0100".


EXIF_ColorSpace

Defines Color Space. DCF image must use sRGB color space so value is always '1'.
If the picture uses the other color space, value is '65535':Uncalibrated.


EXIF_ExifImageWidth, EXIF_ExifImageHeight

Size of main image.


EXIF_RelatedSoundFile

If this digicam can record audio data with image, shows name of audio data.


EXIF_FocalPlaneXResolution, EXIF_FocalPlaneYResolution

Pixel density at CCD's position.
If you have MegaPixel digicam and take a picture by lower resolution(e.g.VGA mode), this value is re-sampled by picture resolution. In such case, FocalPlaneResolution is not same as CCD's actual resolution.


EXIF_FocalPlaneResolutionUnit

Unit of FocalPlaneXResoluton/FocalPlaneYResolution.

1 means no-unit
2 inch
3 centimeter.

Note:Some of Fujifilm's digicam(e.g.FX2700,FX2900,Finepix4700Z/40i etc) uses value '3' so it must be 'centimeter', but it seems that they use a '8.3mm?'(1/3in.?) to their ResolutionUnit. Fuji's BUG? Finepix4900Z has been changed to use value '2' but it doesn't match to actual value also.
*)
const
  Exif_FocalPlaneResolutionUnit : array [1..3] of AnsiString =
('no-unit',
'inch',
'centimeter');

(*
EXIF_ExposureIndex

Same as ISOSpeedRatings(0x8827) but data type is unsigned rational.
Only Kodak's digicam uses this tag instead of ISOSpeedRating.


EXIF_SensingMethod

Shows type of image sensor unit.
'2' means 1 chip color area sensor, most of all digicam use this type.


EXIF_FileSource

Indicates the image source. Value '0x03' means the image source is digital still camera.


EXIF_SceneType

Indicates the type of scene. Value '0x01' means that the image was directly photographed.
*)



constructor TMasterCtnHECPHO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECPHO50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TMasterCtnHECPHO50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnParamHECPHO50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECPHO50.Doreport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('Images');
    if Assigned (CtnMasterSource) then
       CtnMasterSource.DoReport(Report);

    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

procedure TMasterCtnVignetteHECPHO50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnVignetteHECPHO50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnParamHECPHO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 3;
end;

destructor TCustCtnParamHECPHO50.Destroy;
begin
  inherited Destroy;
end;

procedure TCustCtnParamHECPHO50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnParamHECPHO50.SetIDOBJ (Value : longint);
begin
  if not Modified then
  If Value <> FIDOBJ then Modified:=True;
  FIDOBJ := Value;
end;

procedure TCustCtnParamHECPHO50.SetIDOBJLOC (Value : longint);
begin
  if not Modified then
  If Value <> FIDOBJLOC then Modified:=True;
  FIDOBJLOC := Value;
end;

procedure TCustCtnParamHECPHO50.SetIDRecord(Value: Integer);
begin
  if not Modified then
  If Value <> FIDRecord then Modified:=True;
  FIDRecord := Value;
end;

class function TCustCtnParamHecPHO50.GetCtnClassID : String;
begin
  Result := '';
end;

procedure TCustCtnParamHECPHO50.SetClephotoEx(Value: AnsiString);
begin
  if not Modified then
    If Value <> FClePhotoEx then Modified:=True;
       FClePhotoEx := Value;
end;

procedure TCustCtnParamHecPHO50.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
//       InsertNode (TCtnHecPho50.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

procedure TCustCtnHECPHO_metadata.InjectIPTC (ImageIO : TImageEnIO);
var
	i,idx:integer;
  s : AnsiString;
  fs : TFormatsettings;

begin
 	with imageIO.Params.IPTC_Info do
  begin
    // Titre
    i := 31;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.DESCRIPTION)	// item doesn't exist, create it
     else
       	StringItem[idx] := self.DESCRIPTION;	// item already exists, just replace it
    // Auteur
    i := 15;
    i := 6;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.AUTEUR)
     else
       	StringItem[idx] := self.Auteur;
    // Date création
    i := 4;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    fs.ShortDateFormat := 'YYYYMMDD';
    try
      s := DateToStr(self.dateCreation,fs);
    except
      s := '';
    end;
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, s)
     else
       	StringItem[idx] := s;
    // Logiciel
    i := 26;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, Application.Title)
     else
       	StringItem[idx] := Application.Title;
    // Version Logiciel
    i := 27;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, Application.Title)
     else
       	StringItem[idx] := Application.Title;
    // Description
    i := 1;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.COMMENTAIRE.AsString)
     else
       	StringItem[idx] := self.COMMENTAIRE.AsString;
    // Fichier source
    i := 14;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.SrcFileName)
     else
       	StringItem[idx] := self.SrcFileName;
    // Cote classement
    i := 16;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.Cotation)
      else
       	StringItem[idx] := self.Cotation;
(*
    // Dossiers
    i := 3;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.Cotation)
      else
       	StringItem[idx] := self.Cotation;
*)
    // Signature
    i := 13;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.Signature)
     else
       	StringItem[idx] := self.Signature;
    // Cle Photo
    i := 20;
	  idx := IndexOf (iptc[i].r, iptc[i].d);
    if idx<0 then
      	AddStringItem(iptc[i].r, iptc[i].d, self.ClePhotoEx)
     else
       	StringItem[idx] := self.ClePhotoEx;
  end;
end;

function TCustCtnParamHECPHO50.GetPhoto : TCustCtnHECPHO_metadata;
var
  i : integer;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    if CtnObjectNodes [i] is TCustCtnHECPHO_metadata then
       begin
         Result := CtnObjectNodes [i] as TCustCtnHECPHO_metadata;
         Break;
       end;
  end;
end;

class procedure TCustCtnParamHECPHO50.SetupFieldsProperties;
begin
end;

procedure TCustCtnParamHECPHO50.InfosImage (InfoIPTC,infoEXIF : TStringList);
var
  Imageen : TImageEnIO;
  i : integer;
  s : AnsiString;

begin
  ImageEn := TImageEnIO.Create(self);
  try
    Image.Position := 0;
    imageEn.LoadFromStream(Image.Memory);
    if InfoIPTC <> nil then
       begin
         InfoIPTC.Values['nom de la propriété'] := 'valeur';
         for i:=0 to high(iptc) do
         begin
  	       with ImageEn.Params.IPTC_Info do
             s := StringItem[ IndexOf(iptc[i].r,iptc[i].d) ];
             if s <> '' then
                InfoIPTC.Values[_(iptc[i].s)] := s;
         end;
       end;
     ExifInfo(ImageEn,InfoExif);  
  finally
    ImageEn.Free;
  end;
end;

procedure TCustCtnParamHECPHO50.ExifInfo (ImageEn : TImageEnIO; listeInfo : TStringList);
var
  i : integer;

begin
  if ListeInfo = nil then exit;
  ImageEn := TImageEnIO.Create(self);
  try
    Image.Position := 0;
    imageEn.LoadFromStream(Image.Memory);
    if ImageEn.Params.EXIF_HasEXIFData then
        with listeInfo do
        try
          Values['Make'] := ImageEn.Params.EXIF_Make;
          Values['Model'] := ImageEn.Params.EXIF_Model;
          Values['Software'] := ImageEn.Params.EXIF_Software;
          Values['Copyright'] := ImageEn.Params.EXIF_Copyright;
          Values['ImageDescription'] := ImageEn.Params.EXIF_ImageDescription;
          Values['DateTimeDigitized'] := ImageEn.Params.EXIF_DateTimeDigitized;
          Values['DateTime'] := ImageEn.Params.EXIF_DateTime;
          Values['DateTimeOriginal'] := ImageEn.Params.EXIF_DateTimeOriginal;
          Values['Orientation'] := exif_orientation[ImageEn.Params.EXIF_Orientation];
          Values['ResolutionUnit'] := exif_ResolutionUnit[ImageEn.Params.EXIF_ResolutionUnit];
          Values['Datetime'] := ImageEn.Params.EXIF_DateTime;
          Values['ExposureTime'] := FloatToStr(ImageEn.Params.EXIF_ExposureTime);
          Values['ExposureProgram'] := EXIF_ExposureProgram[ImageEn.Params.EXIF_ExposureProgram];
          Values['ISOSpeedRatings[0]'] := IntToStr(ImageEn.Params.EXIF_ISOSpeedRatings[0]);
          Values['ISOSpeedRatings[1]'] := IntToStr(ImageEn.Params.EXIF_ISOSpeedRatings[1]);
          Values['ShutterSpeedValue'] := FloatToStr(ImageEn.Params.EXIF_ShutterSpeedValue);
          Values['ApertureValue'] := FloatToStr(ImageEn.Params.EXIF_ApertureValue);
          Values['BrightnessValue'] := FloatToStr(ImageEn.Params.EXIF_BrightnessValue);
          Values['ExposureBiasValue'] := FloatToStr(ImageEn.Params.EXIF_ExposureBiasValue);
          Values['MaxApertureValue'] := FloatToStr(ImageEn.Params.EXIF_MaxApertureValue);
          Values['SubjectDistance'] := FloatToStr(ImageEn.Params.EXIF_SubjectDistance);
          Values['MeteringMode'] := Exif_MeteringMode(ImageEn.Params.EXIF_MeteringMode);

          Values['LightSource'] := Exif_LightSource(ImageEn.Params.EXIF_LightSource);
          Values['Flash'] := Exif_Flash(ImageEn.Params.EXIF_Flash);
          Values['FocalLength'] := FloatToStr(ImageEn.Params.EXIF_FocalLength);
          Values['SubsecTime'] := ImageEn.Params.EXIF_SubsecTime;
          Values['SubsecTimeOriginal'] := ImageEn.Params.EXIF_SubsecTimeOriginal;
          Values['SubsecTimeDigitized'] := ImageEn.Params.EXIF_SubsecTimeDigitized;
          Values['FlashPixVersion'] := ImageEn.Params.EXIF_FlashPixVersion;
          Values['ColorSpace'] := IntToStr(ImageEn.Params.EXIF_ColorSpace);
          Values['ExifImageWidth'] := IntToStr(ImageEn.Params.EXIF_ExifImageWidth);
          Values['ExifImageHeight'] := IntToStr(ImageEn.Params.EXIF_ExifImageHeight);
          Values['RelatedSoundFile'] := ImageEn.Params.EXIF_RelatedSoundFile;

          Values['FocalPlaneXResolution'] := FloatToStr(ImageEn.Params.EXIF_FocalPlaneXResolution);
          Values['FocalPlaneYResolution'] := FloatToStr(ImageEn.Params.EXIF_FocalPlaneYResolution);
          Values['FocalPlaneResolutionUnit'] := Exif_FocalPlaneResolutionUnit[ImageEn.Params.EXIF_FocalPlaneResolutionUnit];
          Values['ExposureIndex'] := FloatToStr(ImageEn.Params.EXIF_ExposureIndex);
          Values['SensingMethod'] := IntToStr(ImageEn.Params.EXIF_SensingMethod);
          Values['FileSource'] := IntToStr(ImageEn.Params.EXIF_FileSource);
          Values['SceneType'] := IntToStr(ImageEn.Params.EXIF_SceneType);
        except
        end;
  finally
    imageEn.Free;
  end;
(*
property EXIF_ImageDescription:AnsiString;
property EXIF_Make:AnsiString;
property EXIF_Model:AnsiString;
property EXIF_Orientation:integer;
property EXIF_XResolution:double;
property EXIF_YResolution:double;
property EXIF_ResolutionUnit:integer;
property EXIF_Software:AnsiString;
property EXIF_DateTime:AnsiString;

property EXIF_WhitePoint[index:integer]:double;
property EXIF_PrimaryChromaticities[index:integer]:double;
property EXIF_YCbCrCoefficients[index:integer]:double;
property EXIF_YCbCrPositioning:integer;
property EXIF_ReferenceBlackWhite[index:integer]:double;
property EXIF_Copyright:AnsiString;
property EXIF_ExposureTime:double;
property EXIF_FNumber:double;
property EXIF_ExposureProgram:integer;
property EXIF_ISOSpeedRatings[index:integer]:integer;

property EXIF_ExifVersion:AnsiString;
property EXIF_DateTimeOriginal:AnsiString;
property EXIF_DateTimeDigitized:AnsiString;
property EXIF_CompressedBitsPerPixel:double;
property EXIF_ShutterSpeedValue:double;
property EXIF_ApertureValue:double;
property EXIF_BrightnessValue:double;
property EXIF_ExposureBiasValue:double;
property EXIF_MaxApertureValue:double;
property EXIF_SubjectDistance:double;
property EXIF_MeteringMode:integer;

property EXIF_LightSource:integer;
property EXIF_Flash:integer;
property EXIF_FocalLength:double;
property EXIF_SubsecTime:AnsiString;
property EXIF_SubsecTimeOriginal:AnsiString;
property EXIF_SubsecTimeDigitized:AnsiString;
property EXIF_FlashPixVersion:AnsiString;
property EXIF_ColorSpace:integer;
property EXIF_ExifImageWidth:integer;
property EXIF_ExifImageHeight:integer;
property EXIF_RelatedSoundFile:AnsiString;

property EXIF_FocalPlaneXResolution:double;
property EXIF_FocalPlaneYResolution:double;
property EXIF_FocalPlaneResolutionUnit:integer;
property EXIF_ExposureIndex:double;
property EXIF_SensingMethod:integer;
property EXIF_FileSource:integer;
property EXIF_SceneType:integer;

EXIF_ImageDescription

Describes the image


EXIF_Model

Shows model number of digicam


*)
end;

procedure TCustCtnParamHECPHO50.UpdateData(ImageEnVect: TImageEnVect);
var
  ss: AnsiString;

begin
  JpegConv.UpdateData(Image.Memory,ImageEnVect);
(*
  ImageEnVect.IO.StreamHeaders := true;
  Image.Memory.Size := 0;
  try
    case ImageEnVect.IO.Params.FileType of
      ioBmp: ImageEnVect.IO.SaveToStreamBMP(Image.Memory);
      ioJpeg: ImageEnVect.IO.SaveToStreamJpeg(Image.Memory);
      ioGIF: ImageEnVect.IO.SaveToStreamGIF(Image.Memory);
      ioPCX: ImageEnVect.IO.SaveToStreamPCX(Image.Memory);
      ioTIFF: ImageEnVect.IO.SaveToStreamTIFF(Image.Memory);
{.$IFDEF IEINCLUDEPNG}
      ioPNG: ImageEnVect.IO.SaveToStreamPNG(Image.Memory);
{.$ENDIF}
      ioTGA: ImageEnVect.IO.SaveToStreamTGA(Image.Memory);
      ioPXM: ImageEnVect.IO.SaveToStreamPXM(Image.Memory);
      ioICO: ImageEnVect.IO.SaveToStreamICO(Image.Memory);
{.$IFDEF IEINCLUDEJPEG2000}
      ioJP2: ImageEnVect.IO.SaveToStreamJP2(Image.Memory);
      ioJ2K: ImageEnVect.IO.SaveToStreamJ2K(Image.Memory);
{.$ENDIF}
      ioWBMP: ImageEnVect.IO.SaveToStreamWBMP(Image.Memory);
    end;
    ImageEnVect.SaveToStreamIEV(Image.Memory);
    Image.Memory.position := 0;
  finally
  end;
*)
end;

procedure TCustCtnParamHECPHO50.LoadPictureEx (ImageEnVect: TImageEnVect);
(*
var
  ifm: TDataFieldImageFormat;
  bg: THYIEGraphicHeader;
  ss: AnsiString;
*)

begin
  JpegConv.LoadPictureEx (Image.Memory,ImageEnVect);
exit;
(*
  if (Image.Size > 0) then
  begin
    ImageEnVect.IO.StreamHeaders := true;
    ifm := LoadedFieldImageFormat;
    try
      Image.Memory.position := 0;
      if ifm = ifUnknown then
      begin
        // try paradox graphic
        image.memory.read(bg, sizeof(THYIEGraphicHeader));
        if (bg.Count = 1) and (bg.HType = $0100) then
          ifm := ifBitmap
        else
          image.Memory.position := 0;
      end;
      case ifm of
        ifBitmap: ImageEnVect.IO.LoadFromStreamBMP(image.Memory);
        ifJpeg: ImageEnVect.IO.LoadFromStreamJpeg(image.Memory);
        ifGIF: ImageEnVect.IO.LoadFromStreamGIF(image.Memory);
        ifPCX: ImageEnVect.IO.LoadFromStreamPCX(image.Memory);
        ifTIFF: ImageEnVect.IO.LoadFromStreamTIFF(image.Memory);
{.$IFDEF IEINCLUDEPNG}
        ifPNG: ImageEnVect.IO.LoadFromStreamPNG(image.Memory);
{.$ENDIF}
        ifTGA: ImageEnVect.IO.LoadFromStreamTGA(image.Memory);
        ifPXM: ImageEnVect.IO.LoadFromStreamPXM(image.Memory);
        ifICO: ImageEnVect.IO.LoadFromStreamICO(image.Memory);
{.$IFDEF IEINCLUDEJPEG2000}
        ifJP2: ImageEnVect.IO.LoadFromStreamJP2(image.Memory);
        ifJ2K: ImageEnVect.IO.LoadFromStreamJ2K(image.Memory);
{.$ENDIF}
        ifWBMP: ImageEnVect.IO.LoadFromStreamWBMP(image.Memory);
      else
        Image.Clear;
      end;
      ImageEnVect.RemoveAllObjects;
      ImageEnVect.LoadFromStreamIEV(image.Memory);
    finally
    end;
  end;
*)
end;

(*
function TCustCtnParamHECPHO50.LoadedFieldImageFormat: TDataFieldImageFormat;
var
  ss: AnsiString;

begin
  result := ifUnknown;
  try
    Image.Memory.position := 0;
    case FindStreamFormat(Image.Memory) of
      ioBMP: result := ifBitmap;
      ioJPEG: result := ifJpeg;
      ioGIF: result := ifGIF;
      ioPCX: result := ifPCX;
      ioTIFF: result := ifTIFF;
{.$IFDEF IEINCLUDEPNG}
      ioPNG: result := ifPNG;
{.$ENDIF}
      ioTGA: result := ifTGA;
      ioPXM: result := ifPXM;
      ioICO: result := ifICO;
{.$IFDEF IEINCLUDEJPEG2000}
      ioJP2: result := ifJP2;
      ioJ2K: result := ifJ2K;
{.$ENDIF}
      ioWBMP: result := ifWBMP;
    end;
  finally
  end;
end;
*)

(*
procedure TCustCtnParamHECPHO50.LoadImageFromG2(const url, username,password : AnsiString);
begin
//  G2LoadImage (self, url, username,password);

  LoadResult := true;
end;

procedure TCustCtnParamHECPHO50.StoreImageToG2 (const url, username,password : AnsiString);
begin
//  G2StoreImage (self, url, username,password);

  LoadResult := true;
end;
*)

procedure TCustCtnParamHECPHO50.CreateThumbnail(Metadata : TCustCtnHECPHO_metadata; Width, Height: Integer; FillColor: TColor; CompressionQuality : byte; AFilter : hyiedefs.TResampleFilter);
begin
  Image.Position := 0;
  Vignette.Size := 0;
// Recalcule la taille
  if (Metadata.flargeur = 0) or (Metadata.fhauteur = 0) then
     begin
       RotateImage (Metadata,0, hyiedefs.rfNone,0,0,0);
       Metadata.Format :=  UpperCase (copy (ExtractFileExt(Metadata.fsrcFileName),2,3));
     end;
  JpegConv.CreateThumbnail(IMAGE.Memory, Vignette.Memory,Metadata.Format,Width,Height,FillColor,CompressionQuality,AFilter);
end;

function TCustCtnParamHECPHO50.SaveToFile  (const AFileName : TFileName) : boolean;
begin
  Image.Position := 0;
  Image.SaveToFile(AFileName);
end;

function TCustCtnParamHECPHO50.SaveToFile(const AFileName: TFileName; AColorSpace: TIOJPEGColorspace): boolean;
var
  imageIO : TImageEnIO;

begin
  imageIO := TImageEnIO.create(self);
  try
    Image.Position := 0;
    imageIO.LoadFromStream(image.Memory);
//    imageio.Params.JPEG_ColorSpace := aColorSpace;
    imageIO.SaveToFileJpeg(afilename);
  finally
    imageIO.Free;
  end;
end;

function TCustCtnParamHECPHO50.SaveToTempFile (aFormat : string) : AnsiString;
begin
  SaveToFile(GetTempFile (aFormat));
end;

function TCustCtnParamHECPHO50.SaveToFile  (Metadata : TCustCtnHECPHO_metadata; ALargeur,AHauteur,Quality:integer;const AFileName : AnsiString) : boolean;
var
  BitMap : TBitMap;
  Jpg : TJpegImage;
  StreamTmp : TMemoryStream;
  Cadre : TRect;

begin
  Result := true;
  Cadre.Left := -1;
   StreamTmp := TMemoryStream.Create;
   try
     StreamTmp.LoadFromStream (Image.Memory);
     CreateImage (StreamTmp,Metadata.Format,Cadre,ALargeur,AHauteur,Quality,Metadata.Signature,Metadata.font,Metadata.PosX,Metadata.PosY);
     StreamTmp.SaveToFile(AFilename);
     Result := true;
   finally
     StreamTmp.Free;
   end;
(*
  if Signature = '' then
     begin
       StreamTmp := TMemoryStream.Create;
       try
         StreamTmp.LoadFromStream (Image);
         CreateImage (StreamTmp,Largeur,Hauteur,Quality,'',self.font,0,0);
         StreamTmp.SaveToFile(AFilename);
         Result := true;
       finally
         StreamTmp.Free;
       end;
       exit;
     end;
*)
end;

procedure TCustCtnParamHECPHO50.FlipImage (Metadata : TCustCtnHECPHO_metadata; dir : TFlipDir; AFilter : hyiedefs.TResampleFilter; const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor);
var
  ImageEn : TImageEnVect;
  ImageIo : TImageEnIO;
  ImageProc : TImageEnProc;
  oldLargeur,oldHauteur : integer;

begin
(*
Transform:TIEJpegTransform;
jtRotate90
jtRotate270
jtRotate180
jtHorizFlip
jtVertFlip
  if JpegLosslessTransformStream(Image.Memory, Image.Memory,jtRotate90,false,jcCopyAll ,(0,0,0,0) then
*)
  ImageEn := TImageEnVect.Create(nil);
  ImageIO := TImageEnIO.Create(nil);
  ImageProc := TImageEnProc.Create(nil);
  ImageIO.AttachedImageEn := ImageEn;
  ImageProc.AttachedImageEn := ImageEn;
  try
    OldLargeur := Metadata.Largeur;
    OldHauteur := Metadata.Hauteur;
    Image.Position := 0;
    ImageIO.LoadFromStream(Image.Memory);
    ImageProc.Flip (dir);
    Image.Position := 0;
    ImageIO.SaveToStream(Image.Memory,Metadata.IoFileType);
    Metadata.Largeur := ImageIO.Params.Width;
    Metadata.Hauteur := ImageIO.Params.Height;
    Metadata.Largeur := OldHauteur;
    Metadata.Hauteur := OldLargeur;
  finally
    ImageEn.Free;
    ImageProc.Free;
    ImageIO.Free;
  end;
  Metadata.TailleImage := Image.Size;
  Image.Position := 0;
  Vignette.Size := 0;
  Vignette.Position := 0;
//  JpegConv.CreateThumbnail(IMAGE.Memory, Vignette.Memory,Format,TailleVignette,TailleVignette,clWhite,QualityJPEGVignette);
  CreateThumbnail(Metadata,TailleVignette,TailleVignette,FillColor,QualityJPEGVignette,AFilter);
  Modified := true;
end;

function TCustCtnParamHECPHO50.Orientator(Metadata: TCustCtnHECPHO_metadata;
  Angle: double; AFilter: hyiedefs.TResampleFilter;
  const TailleVignette: integer; QualityJPEGVignette: integer;
  FillColor: TColor): double;
var
  ImageProc : TImageEnProc;
  ImageEn : TImageEnVect;
  ImageIo : TImageEnIO;
  oldLargeur,oldHauteur : integer;

begin
  ImageEn := TImageEnVect.Create(nil);
  ImageIO := TImageEnIO.Create(nil);
  ImageProc := TImageEnProc.Create(nil);
  ImageIO.AttachedImageEn := ImageEn;
  ImageProc.AttachedImageEn := ImageEn;
  try
    OldLargeur := Metadata.Largeur;
    OldHauteur := Metadata.Hauteur;
    Image.Position := 0;
    ImageIO.LoadFromStream(Image.Memory);
//    Result := ImageEnView1.Proc.SkewDetection(300, 15, 0.1, true)
    Result := ImageProc.SkewDetection(0, 15, 0.1, false); // another way
    if Result <> 0 then
       begin
         ImageProc.RotateAndCrop( Result);
         Image.Position := 0;
         ImageIO.SaveToStream(Image.Memory,Metadata.IoFileType);
       end;
    Metadata.Largeur := ImageIO.Params.Width;
    Metadata.Hauteur := ImageIO.Params.Height;
    if result <> 0 then
       begin
         Metadata.Largeur := OldHauteur;
         Metadata.Hauteur := OldLargeur;
       end;
  finally
    ImageEn.Free;
    ImageProc.Free;
    ImageIO.Free;
  end;
  Metadata.TailleImage := Image.Size;
  Image.Position := 0;
  Vignette.Size := 0;
  Vignette.Position := 0;
  if Angle <> 0 then
     CreateThumbnail(Metadata,TailleVignette,TailleVignette,FillColor,QualityJPEGVignette,AFilter);
  Modified := true;
end;


procedure TCustCtnParamHECPHO50.RotateImage (Metadata : TCustCtnHECPHO_metadata; Angle : double; AFilter : hyiedefs.TResampleFilter;const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor);
var
  ImageEn : TImageEnVect;
  ImageIo : TImageEnIO;
  ImageProc : TImageEnProc;
  oldLargeur,oldHauteur : integer;

begin
(*
Transform:TIEJpegTransform;
jtRotate90
jtRotate270
jtRotate180
jtHorizFlip
jtVertFlip
  if JpegLosslessTransformStream(Image.Memory, Image.Memory,jtRotate90,false,jcCopyAll ,(0,0,0,0) then
*)
  ImageEn := TImageEnVect.Create(nil);
  ImageIO := TImageEnIO.Create(nil);
  ImageProc := TImageEnProc.Create(nil);
  ImageIO.AttachedImageEn := ImageEn;
  ImageProc.AttachedImageEn := ImageEn;
  try
    OldLargeur := Metadata.Largeur;
    OldHauteur := Metadata.Hauteur;
    Image.Position := 0;
    ImageIO.LoadFromStream(Image.Memory);
    if angle <> 0 then
       begin
         ImageProc.Rotate(Angle,true);
         Image.Position := 0;
         ImageIO.SaveToStream(Image.Memory,Metadata.IoFileType);
       end;
    Metadata.Largeur := ImageIO.Params.Width;
    Metadata.Hauteur := ImageIO.Params.Height;
    if angle <> 0 then
       begin
         Metadata.Largeur := OldHauteur;
         Metadata.Hauteur := OldLargeur;
       end;
  finally
    ImageEn.Free;
    ImageProc.Free;
    ImageIO.Free;
  end;
  Metadata.TailleImage := Image.Size;
  Image.Position := 0;
  Vignette.Size := 0;
  Vignette.Position := 0;
  if Angle <> 0 then
     CreateThumbnail(Metadata,TailleVignette,TailleVignette,FillColor,QualityJPEGVignette,AFilter);
  Modified := true;
end;

function TCustCtnParamHECPHO50.LoadFromFile  (const AFileName : TFileName) : boolean;
begin
 Image.LoadFromFile(AFileName);
//  LoadFromFile (AFileName,100,graphicex.sfLanczos3,120,100,clWhite,0,0,0);
end;

function TCustCtnParamHECPHO50.LoadFromFile  (Metadata : TCustCtnHECPHO_metadata;const AFileName : TFileName; QualityJPEG : integer; AFilter : hyiedefs.TResampleFilter; nativeFormat : array of String; const TailleVignette:integer; QualityJPEGVignette : integer;FillColor: TColor; Rognage : integer;LargeurMaxi : integer; HauteurMaxi : integer) : boolean;
var
  ImportGraphic : TGraphic;
  FileName : String;
  IniSettings : TIniFile;
  CompQuality : TJPEGQualityRange;
  ImageSource : TImageEnIO;
  Cadre : TRect;
  OldCursor : TCursor;

  procedure SaveToImageMemory;
  begin
    if FileName <> '' then
       begin
         Metadata.Format :=  UpperCase (copy (ExtractFileExt(FileName),2,3));
         IniSettings := TIniFile.Create(IniFileName);
         try
           if QualityJPEG <> 0 then
              CompQuality := QualityJPEG
             else
               with IniSettings do
                 CompQuality := ReadInteger('JPEG','CompressionQuality',90);

           ImageSource.Params.JPEG_Quality := CompQuality;
           try
//                  ImageSource.SaveToFile (FileName);
             Image.Size := 0;

             if metadata.IOFileType = ioRaw then
                begin
//type TIOJPEGColorspace=(ioJPEG_RGB, ioJPEG_GRAYLEV, ioJPEG_YCbCr, ioJPEG_CMYK, ioJPEG_YCbCrK);
//  TIEColorSpace = (iecmsRGB, iecmsBGR, iecmsCMYK, iecmsCMYK6, iecmsCIELab, iecmsGray8, iecmsRGB48, iecmsRGB48_SE, iecmsYCBCR);
//                  imageSource.
                  ImageSource.SaveToStream(Image.Memory,ioJPEG);
                  Metadata.Format :=  'JPG';
                end
              else
                ImageSource.SaveToStream(Image.Memory,metadata.IOFileType);
           except
           end;
         finally
           IniSettings.Free;
         end;
       end;
  end;

begin
  Result := false;
  FileName := '';
  if not fileExists (AfileName) then exit;
  if AnsiCompareText (ExtractFileExt(AFileName),'.') = 0 then exit;
  Metadata.Format :=  UpperCase (copy (ExtractFileExt(AFileName),2,3));
  OldCursor := Screen.Cursor;
  try
    Screen.Cursor := crHourGlass;
// Formats conservés
  case StringIndex(Metadata.format,NativeFormat (*['jpg','png','jp2','jpk','gif','jif']*)) of
    0..20 :
      begin
        FileName := AFileName;
        IMAGE.LoadFromFile(Filename);
        ImageSource := TImageEnIO.Create(self);
(*
        ImageEn := TImageEnVect.Create(nil);
        ImageProc := TImageEnProc.Create(nil);
        ImageSource.AttachedImageEn := ImageEn;
        ImageProc.AttachedImageEn := ImageEn;
*)
         try
           Image.Memory.Position := 0;
           ImageSource.Params.EnableAdjustOrientation := true;
           ImageSource.LoadFromStreamFormat(Image.Memory,Metadata.IOFileType);
           Image.Memory.Position := 0;
           Metadata.Largeur := ImageSource.Params.Width;
           Metadata.Hauteur := ImageSource.Params.Height;
           Metadata.DPI := ImageSource.Params.Dpi;
           SaveToImageMemory;
         finally
           ImageSource.Free;
(*
           ImageEn.Free;
           imagePROC.Free;
*)
         end;
      end
    else
      begin
        ImageSource := TImageEnIO.Create(self);
(*
        ImageEn := TImageEnVect.Create(nil);
        ImageProc := TImageEnProc.Create(nil);
        ImageSource.AttachedImageEn := ImageEn;
        ImageProc.AttachedImageEn := ImageEn;
*)
        try
          try
            FileName := '~~temp.jpg';
            if not isImageEnFormat (Metadata.format) then
               begin
                 ImportGraphic := CreateGraphicEx (Metadata.format);
                 try
                   if ImportGraphic = nil then exit;
                   ImageSource.Params.EnableAdjustOrientation := true;
                   ImageSource.AttachedBitmap  := ImportGraphic as TBitMap;
                   ImageSource.Params.FileType :=  Metadata.IOFileType;
                   ImportGraphic.LoadFromFile(AFileName);
                   Metadata.Largeur := ImageSource.BitMap.Width;
                   Metadata.Hauteur := ImageSource.BitMap.Height;
                   Metadata.DPI := ImageSource.Params.Dpi;
                   SaveToImageMemory;
                 finally
                   ImportGraphic.Free;
                 end;
               end
             else
               begin
                 FileName := AFileName;
                 ImageSource.Params.EnableAdjustOrientation := true;
                 ImageSource.LoadFromFile (AFileName);
                 Metadata.Largeur := ImageSource.Params.Width;
                 Metadata.Hauteur := ImageSource.Params.Height;
                 Metadata.DPI := ImageSource.Params.Dpi;
                 SaveToImageMemory;
               end;
          except
          end;

        finally
          ImageSource.Free;
(*
          ImageEn.Free;
          imagePROC.Free;
*)
        end;
      end;
  end;

  if Rognage > 0 then
     begin
       Cadre.Left := Rognage;
       Cadre.Top := Rognage;
       Cadre.Right := Metadata.Largeur-(1*Rognage);
       Cadre.Bottom := Metadata.Hauteur-(1*Rognage);
       if LargeurMaxi = 0 then
          LargeurMaxi := Metadata.Largeur;
       if HauteurMaxi = 0 then
          HauteurMaxi := Metadata.Hauteur;
     end
   else
     begin
       Cadre.Left := 0;
       Cadre.Top := 0;
       Cadre.Right := 0;
       Cadre.Bottom := 0;
     end;

  if (Rognage <> 0) or
     (LargeurMaxi <> 0) or
     (HauteurMaxi <> 0) then
     begin
       CreateImage (Image.Memory,Metadata.Format,Cadre,LargeurMaxi,HauteurMaxi,QualityJPEG,'',nil,0,0);
//       Largeur := LargeurMaxi;
//       Hauteur := HauteurMaxi;
       Metadata.Largeur := Cadre.Right-Cadre.Left;
       Metadata.Hauteur := Cadre.Bottom-Cadre.Top;
     end;

    Metadata.TailleImage := Image.Size;
    Image.Position := 0;
    Vignette.Size := 0;
    Vignette.Position := 0;
    CreateThumbnail (Metadata,TailleVignette,TailleVignette,FillColor,QualityJPEGVignette,AFilter);
    Modified := true;
    Result := true;
  finally
    Screen.Cursor := OldCursor;
  end;
end;

procedure TCustCtnParamHECPHO50.SetModified (value : boolean);
begin
//  if Value and (Value <> Modified) then
//     FImage.Clear;
  inherited SetModified (value);
end;



function TCtnParamHECPHO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnParamHECPHO50;
end;

constructor TCustCtnHECPHOALBUM.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 1;
end;

procedure TCustCtnHECPHOALBUM.SetClePhoto (Value : longint);
begin
  if not Modified then
  If Value <> FClePhoto then Modified:=True;
  FClePhoto := Value;
end;

procedure TCustCtnHECPHOALBUM.SetIdRecord (Value : longint);
begin
  if not Modified then
  If Value <> FIdRecord then Modified := True;
  FIdRecord := Value;
end;

procedure TCustCtnHECPHOALBUM.SetCrLeft (value : longint);
begin
  if not Modified then
  If Value <> FCrLeft then Modified:=True;
  FCrLeft := Value;
end;

procedure TCustCtnHECPHOALBUM.SetCrRight (value : longint);
begin
  if not Modified then
  If Value <> FCrRight then Modified:=True;
  FCrRight := Value;
end;

procedure TCustCtnHECPHOALBUM.SetCrTop (value : longint);
begin
  if not Modified then
  If Value <> FCrTop then Modified:=True;
  FCrTop := Value;
end;

procedure TCustCtnHECPHOALBUM.SetCrBottom (value : longint);
begin
  if not Modified then
  If Value <> FCrBottom then Modified:=True;
  FCrBottom := Value;
end;

class procedure TCustCtnHECPHOALBUM.SetupFieldsProperties;
begin
   with FieldInfoByName ('CLEPHOTO') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stCOMMENTAIRE) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDescription);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('HAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlHauteurimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('LARGEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlLargeurimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('HAUTEURZOOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlHauteurImageZoom);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('LARGEURZOOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlLargeurimagezoom);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('zoom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlPossibiliteZoomer);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('telecharge') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlPossibiliteTelecharger);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('HAUTEURExporte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlHauteurImageExporte);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('LARGEURExporte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlLargeurImageExporte);

     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('JPGQUALITYExporte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlQualiteJpegExporte);
     EditMask := '';
     MinValue := 10;
     MaxValue := 100;
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('SignatureExporte') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := _(sdlSigneImageExporte);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('commande') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCommandeImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('JPGQUALITYZOOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlQualiteJpegZoom);
     EditMask := '';
     MinValue := 10;
     MaxValue := 100;
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('NOMPARAM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlNomParam);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size := 8;
   end;
   with FieldInfoByName ('PARAM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlValeurParam);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size := 30;
   end;
   with FieldInfoByName ('crleft') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('crright') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('crbottom') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('crtop') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('JPGQUALITY') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlQualiteJpeg);
     EditMask := '';
     MinValue := 10;
     MaxValue := 100;
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDALIGNEMENT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlAlignementImage);
     EditMask := '';
     MinValue := 10;
     MaxValue := 100;
     Visible := true;
     Dictionary := diDicAlignement;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDORDRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlOrdreApparitionImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('CleDossierDetail') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCleDossierDetail);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size:=8;
   end;
   with FieldInfoByName ('indexertagpublic') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerZonePublique);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertagkeywords') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerkeywords);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertitle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerTitre);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexerauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerauteur);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexerdossier') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerNomDossier);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

function TCustCtnHECPHOALBUM.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasPhoto_Base;
end;

function TCustCtnHECPHOALBUM.GetTableName : String;
begin
  Result := 'HECPHOALBUM';
end;

constructor TCustCtnParamInternet.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TCustCtnParamInternet.SetCleDossier (Value : AnsiString);
begin
  if not Modified then
  If Value <> FCleDossier then Modified:=True;
  FCleDossier := Value;
end;

procedure TCustCtnParamInternet.SetIdRecord (Value : longint);
begin
  if not Modified then
  If Value <> FIdRecord then Modified := True;
  FIdRecord := Value;
end;

procedure TCustCtnParamInternet.SetIdObj (value : longint);
begin
  if not Modified then
  If Value <> FIdObj then Modified:=True;
  FIdObj := Value;
end;

class procedure TCustCtnParamInternet.SetupFieldsProperties;
begin
end;

function TCustCtnParamInternet.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasPhoto_Base;
end;

function TCustCtnParamInternet.GetTableName : String;
begin
  Result := 'HECPHOALBUM';
end;


constructor TCustCtnHECPHO_metadata.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'IdObj';
  KeyFieldCount := 3;
  FFont := TFont.create;
end;

destructor TCustCtnHECPHO_metadata.Destroy;
begin
  FFont.Free;
  inherited Destroy;
end;

procedure TCustCtnHECPHO_metadata.Store;
begin
  inherited Store;
end;

procedure TCustCtnHECPHO_metadata.Load;
begin
  inherited Load;
end;

(*
procedure TCustCtnHECPHO50.LoadInfoFromG2(const url, username,password : AnsiString);
begin
  G2LoadInfoImage (self, url, username,password);

  LoadResult := true;
end;

procedure TCustCtnHECPHO50.StoreInfoToG2 (const url, username,password : AnsiString);
begin
  G2StoreInfoImage (self, url, username,password);

  LoadResult := true;
end;
*)

function TCustCtnHECPHO_metadata.CreateNewClePhotoEx : AnsiString;
begin
  FClePhotoEx := CreateUniqueID;
  Result := FClePhotoEx;
end;

procedure TCustCtnHECPHO_metadata.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECPHO_metadata.SetIDOBJ (Value : longint);
begin
  if not Modified then
  If Value <> FIDOBJ then Modified:=True;
  FIDOBJ := Value;
end;

procedure TCustCtnHECPHO_metadata.SetIDOBJLOC (Value : longint);
begin
  if not Modified then
  If Value <> FIDOBJLOC then Modified:=True;
  FIDOBJLOC := Value;
end;

procedure TCustCtnHECPHO_metadata.SetClePhotoEx (Value : AnsiString);
begin
  if not Modified then
  If Value <> FClePhotoEx then Modified:=True;
  FClePhotoEx := Value;
end;

procedure TCustCtnHECPHO_metadata.SetIDRecord (Value : longint);
begin
  if not Modified then
  If Value <> FIDRecord then Modified:=True;
  FIDRecord := Value;
end;

procedure TCustCtnHECPHO_metadata.SetFont(Value: TFont);
begin
  FFont.Assign(Value);
end;

function TCustCtnHECPHO_metadata.GetSignature : AnsiString;
begin
  if FSignature = '' then
     Result := ' '
   else
     Result := FSignature;
end;

procedure TCustCtnHECPHO_metadata.SetHauteur (value : longint);
begin
  if not Modified then
     if Value <> FHauteur then Modified:=True;
  FHauteur := Value;
end;

procedure TCustCtnHECPHO_metadata.SetLargeur (value : longint);
begin
  if not Modified then
     if Value <> FLargeur then Modified:=True;
  FLargeur := Value;
end;

procedure TCustCtnHECPHO_metadata.SetDPI (value : longint);
begin
  if not Modified then
     if Value <> FDPI then Modified:=True;
  FDPI := Value;
end;

class procedure TCustCtnHECPHO_metadata.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIDOBJLOC) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDOBJ) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stDATECREATION) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDatecreation);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName (stDATEmodification) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDatemodification);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName (stDESCRIPTION) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlTitre);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('cotation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCoteClassement);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('IDORDRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlOrdreApparitionImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('resampling') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlFiltreEchantillonage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicResamplingFilter;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fondvignette') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCouleurFond);
     EditMask := '';
     Visible := false;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('AUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlAuteurImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('IdAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := _(sdlIdentifiantAuteur);
     EditMask := '';
     Visible := true;
//     Dictionary := diDicVide;
     Dictionary := diDicAuteursPhototheque;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('TailleImage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlTailleimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName (stCOMMENTAIRE) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdldescription);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('HAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlHauteurImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('LARGEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlLargeurImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('DPI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDPIImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('Scale') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlZoomimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('PUBLICATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlImagepublique);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('AUTORISATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlNecessiteAutorisation);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('FORMAT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlFormatimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size := 3;
   end;
   with FieldInfoByName ('SIGNATURE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlSignatureimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('ClePhoto') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('ClePhotoEx') do
   begin
     Visible := false;
     Size :=40;
   end;
   with FieldInfoByName ('indexertagpublic') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerzonepublique);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertagkeywords') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerkeywords);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertitle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerTitre);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexerauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerauteur);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexerdossier') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerNomDossier);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('srcfilename') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlNomfichiersource);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size := 199;
   end;
end;

procedure TCustCtnHECPHO_metadata.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
  DateCreation := Date;
end;

procedure TCustCtnHECPHO_metadata.SetScale (Value : longint);
begin
  if not Modified then
     if Value <> FScale then
        Modified:=True;
  FScale := Value;
end;

function TCustCtnHECPHO_metadata.IOFileType : TIOFileType;
begin
  Result := JpegConv.IOFileType(Format);
end;

procedure TCustCtnHECPHO_metadata.DoReport (Report : TComponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur do
  begin
    Ecrit (
    DateToStr (DateCreation)+tab+
    Description+tab+
    Auteur
    );
    inherited DoReport (report);
  end;
{$endif}
end;

function TCustCtnHECPHO_metadata.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasPhoto_Base;
end;

function TCustCtnHECPHO_metadataLocal.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := StAliasPhoto_Local;
end;

function TCustCtnHECPHO_metadata.GetTableName : String;
begin
  Result := 'HECPHO_METADATA';
end;

class function TCustCtnHECPHO_metadata.GetCtnClassID : String;
begin
  Result := '{7F6DDDD5-E7F1-47D8-8744-22205DC1683F}';
//  Result := '';
end;

function TCustCtnHECPHO_metadata.GetFileName: String;
begin
  Result := sPhoto+'-'+IntToStr(IdRecord)+'.'+Format;
end;

function TCtnParamHECPHO50Local.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := StAliasPhoto_Local;
end;

function TCustCtnParamHECPHO50.GetTableName : String;
begin
  Result := 'HECPHO50';
end;

function TCustCtnParamHECPHO50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasPhoto_Base;
end;

function TCustCtnParamHECPHO50.GetTempFile (aFormat : string) : String;
begin
  Result := ChangeFileExt(CreateTempFile,'.'+aFormat);
end;

function TCtnVignetteHECPHO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnVignetteHECPHO50;
end;



constructor TCtnHECPHOORG.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := '';
  KeyFieldCount := 1;
end;

procedure TCtnHECPHOORG.Load;
begin
  inherited Load;
end;

procedure TCtnHECPHOORG.Store;
begin
  inherited Store;
end;

(*
procedure TCtnHECPHOORG.LoadFromG2;
begin
  G2LoadAlbum (self);
end;

procedure TCtnHECPHOORG.StoreToG2;
begin
  G2StoreAlbum (self);
end;
*)

procedure TCtnHECPHOORG.ResetDBFieldInfo (value : TDbFieldInfoType);
begin
   SetDBFieldInfo (['cle','CLEproprietaire','Nom',
   'idauteur','datecreation','publication','clephoto','typedossier',
   'autorisation','visible','clepassword','itemlevel','numitems',
   'IndexerTagPublic',
   'IndexerTagPrivate',
   'IndexerTagKeyWords',
   'IndexerTitle',
   'IndexerAuteur',
   'AccesAuteurSeul',
   'TailleVignette',
    'TailleVignetteImport',
    'CompressionJPEGVignette',
    'CompressionJPEG',
    'LargeurMaxi',
    'HauteurMaxi',
    'Rognage',
    'cotation',
    'Resampling',
    'fondvignette',
    'ordreascendant','criteretri',
    'typewebgallery','urlwebgallery','usernamewebgallery','passwordwebgallery'
   ],value);
end;

class procedure TCtnHECPHOOrg.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIDOBJLOC) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDOBJ) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stDATECREATION) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDateCreation);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName (stDATEmodification) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDateModification);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName (stDESCRIPTION) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlTitre);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName (stcotation) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCoteClassement);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('resampling') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlFiltreEchantillonage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicResamplingFilter;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('fondvignette') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCouleurFond);
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('AUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlAuteurImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('IdAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := _(sdlIdentifiantAuteur);
     EditMask := '';
     Visible := true;
//     Dictionary := diDicVide;
     Dictionary := diDicAuteursPhototheque;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName (stCOMMENTAIRE) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDescription);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('HAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlHauteurImage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('LARGEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlLargeurimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('DPI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlDPIimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('TailleImage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlTailleimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('Scale') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlZoomimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('PUBLICATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlImagepublique);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('AUTORISATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlNecessiteAutorisation);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('FORMAT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlFormatimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Visible := false;
     Size := 3;
   end;
   with FieldInfoByName ('SIGNATURE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := _(sdlSignatureimage);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('indexertagpublic') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerZonePublique);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertagkeywords') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerkeywords);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexertitle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexertitre);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('indexerauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexerauteur);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('OrdreAscendnant') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlOrdreAscendant);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('criteretri') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlCritereTri);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('urlwebgallery') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlUrlWebGallery);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size := 100;
   end;
   with FieldInfoByName ('typewebgallery') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlTypeWebGallery);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('usernamewebgallery') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlUsernameWebGallery);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size := 30;
   end;
   with FieldInfoByName ('passwordwebgallery') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlPasswordWebGallery);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size := 30;
   end;
   with FieldInfoByName ('indexerdossier') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := _(sdlIndexernomdossier);
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('ClePhoto') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

procedure TCtnHECPHOORG.SetCle (Value : AnsiString);
begin
  if not Modified then
     if Value <> FCle then
        Modified := true;
  FCle := Value;
end;

procedure TCtnHECPHOORG.SetNom (Value : AnsiString);
begin
  if not Modified then
     if Value <> FNom then
        Modified := true;
  FNom := Value;
end;

procedure TCtnHECPHOORG.SetCleProprietaire (Value : AnsiString);
begin
  if not Modified then
     if Value <> FCleproprietaire then
        Modified := true;
  FCleProprietaire := Value;
end;

function TCtnHECPHOORG.GetTableName : String;
begin
  Result := 'HECPHOORG';
end;

function TCtnHECPHOORG.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasPhoto_Base;
end;

function TCtnHECPHOORGLocal.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := StAliasPhoto_Local;
end;

function TCustCtnHECPHOALBUMLocal.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := StAliasPhoto_Local;
end;

function TCustCtnParamInternetLocal.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := StAliasPhoto_Local;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPHOORG,TCtnHECPHOORGLocal,TCustCtnHECPHOALBUMLocal]);
  RegisterComponents(stHeobject,[TCtnVignetteHECPHO50,TCtnParamHECPHO50,TCtnParamHECPHO50Local]);
  RegisterComponents(stHeobject,[TMasterCtnHECPHO50,TMasterCtnVignetteHECPHO50,TCustCtnHECPHO_metadata,TCustCtnHECPHO_metadataLocal,TCustCtnHecPhoAlbum]);
end;

Initialization
  try
    RegisterClasses([TCustCtnParamHECPHO50,TCtnParamHECPHO50,TCtnParamHECPHO50Local,TCustCtnHecPhoAlbum]);
    RegisterClasses([TMasterCtnVignetteHECPHO50,TCustCtnVignetteHECPHO50,TCtnVignetteHECPHO50]);
    RegisterClasses([TCustCtnHECPHO_metadata,TCustCtnHECPHO_metadataLocal]);
    RegisterClasses([TMasterCtnHECPHO50,TCtnHECPHOORG,TCtnHECPHOORGLocal,TCustCtnHECPHOALBUMLocal]);
    RegisterClasses([TCustCtnParamInternet,TCustCtnParamInternetLocal]);
  except
  end;
end.
