unit CtnBeta_photosCaptureLib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnBeta_PhotoCapture = class(TCustomCtnObject)
  private
    { Déclarations privées }
    fIDENTOBJPAR : string;
    fIDENTOBJ : string;
    fDATEREALISATION : TdateTime;
    fNOM : string;
    fPATH : string;
    fLONGITUDE : double;
    fLATITUDE : double;
    fPARAMS : TCtnMemoField;
    fPIXELS : integer;
    fPIXELSVERTS : integer;
    fNBRANGS: integer;
    fNBPLANTES : integer;
    procedure SetIdentobjPar (value : String);
    procedure SetIdentobj (value : String);
    procedure SetLatitude (value : double);
    procedure SetLongitude (value : double);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentobjPar : String read FIdentobjPar write SetidentobjPar;
    Property Identobj : String read FIdentobj write Setidentobj;
    property DateRealisation : TDateTime read fDateRealisation write fDateRealisation;
    Property Nom : String read FNom write fNom;
    Property Path : String read FPath write fPath;
    Property Pixels : integer read FPixels write fPixels;
    Property PixelsVerts : integer read FPixelsVerts write fPixelsVerts;
    Property NbRangs : integer read FNbRangs write fnbRangs;
    Property NbPlantes : integer read FNbPlantes write fnbPlantes;
    Property Params : TCtnMemoField read FParams write FParams;
    property Latitude : double read flatitude write setlatitude;
    property Longitude : double read flongitude write setlongitude;
  published
    { Déclarations publiées }
    Property _01_IdentobjPar : String read FIdentobjPar write SetidentobjPar;
    Property _02_Identobj : String read FIdentobj write Setidentobj;
    property _03_DateRealisation : TDateTime read fDateRealisation write fDateRealisation;
    Property _04_Nom : String read FNom write fNom;
    Property _05_Path : String read FPath write fPath;
    Property _06_Pixels : integer read FPixels write fPixels;
    Property _07_PixelsVerts : integer read FPixelsVerts write fPixelsVerts;
    Property _08_NbRangs : integer read FNbRangs write fnbRangs;
    Property _09_NbPlantes : integer read FNbPlantes write fnbPlantes;
    Property _10_Params : TCtnMemoField read FParams write FParams;
    property _11_Latitude : double read flatitude write setlatitude;
    property _12_Longitude : double read flongitude write setlongitude;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
  public
  end;


  (* Classe composant *)
type
  TCtnBeta_photoCapture = class(TCusTCtnBeta_photoCapture)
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


procedure Register;

implementation

uses
  CtnConsts,
  CtnDBTools,
  IDDictios,
  CtnSystools;

constructor TCusTCtnBeta_photoCapture.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

class procedure TCusTCtnBeta_photoCapture.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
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
     Size :=8;
   end;
end;

procedure TCustCtnBeta_PhotoCapture.SetIdentobj(value: String);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnBeta_PhotoCapture.SetIdentobjPar(value: String);
begin
  if FIdentObjPar <> Value then Modified := true;
  FIdentObjPar := value;
end;

procedure TCustCtnBeta_PhotoCapture.SetLatitude(value: double);
begin
  if FLatitude <> Value then Modified := true;
  FLatitude := value;
end;

procedure TCustCtnBeta_PhotoCapture.SetLongitude(value: double);
begin
  if FLongitude <> Value then Modified := true;
  FLongitude := value;
end;

procedure TCusTCtnBeta_photoCapture.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;


function TCtnBeta_photoCapture.GetTableName : String;
begin
  Result := 'BETA_PHOTOSCAPTURE';
end;

function TCtnBeta_photoCapture.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnBeta_photoCapture.GetChildCtnClass : TCtnClass;
begin
  Result := TCusTCtnBeta_photoCapture;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnBeta_photoCapture]);
end;

Initialization
  try
    RegisterClasses([TCusTCtnBeta_photoCapture,TCtnBeta_photoCapture]);
  except
  end;

end.