unit CtnBeta_utilisateurLib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnBeta_Utilisateur = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FEMAIl : String;
   FAppli : String;
   fIdUtilisateur : string;
   FNom : String;
   FPrenom : String;
   FIdUserDic : integer;
   fPassword : string;
   fValidation : boolean;
   fDateValidation : TDateTime;

(*
    EMAIL                hec$libelle200 not null,
    APPLI                HEC$LIBELLE40 NOT NULL /* HEC$LIBELLE10 = VARCHAR(10) */,
    IDUTILISATEUR        hec$guid not null,
    NOM          hec$libelle200 /* HEC$LIBELLE20 = VARCHAR(20) */,
    PRENOM          hec$libelle200 /* HEC$LIBELLE20 = VARCHAR(20) */,
    "VERSION"            HEC$LIBELLE10 /* HEC$LIBELLE10 = VARCHAR(10) */,
    CONNECTED            HEC$BOOLEAN DEFAULT 'F' /* HEC$BOOLEAN = VARCHAR(1) DEFAULT 'F' NOT NULL CHECK (VALUE IN ('F','T')) */,
    JOUR                 TIMESTAMP,
    HEUREDEBUT           TIMESTAMP,
    HEUREFIN             TIMESTAMP,
    DROIT                INTEGER,
    SPASSWORD            hec$libelle200,
    PARAMETRES           hec$memo,
    iduserDic hec$integer,
    IDDOSSIERPHOTO       HEC$IDENTOBJ_NULLABLE /* HEC$IDENTOBJ_NULLABLE = VARCHAR(40) */,
    MOBISTORCONNECT      HEC$BOOLEAN DEFAULT 'F' /* HEC$BOOLEAN = VARCHAR(1) DEFAULT 'F' NOT NULL CHECK (VALUE IN ('F','T')) */,
    LIBELLEDOSSIERPHOTO  HEC$LIBELLE60 /* HEC$LIBELLE60 = VARCHAR(60) DEFAULT '' */,
*)

    fCrypted : boolean;
    procedure SetEmail (value : String);
    procedure SetPassword (value : String);
    function getPassword: String;
    procedure SetCryptedPassword (value : String);
    function getCryptedPassword: String;
    procedure SetCrypted (value : boolean);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property Email : String read FEmail write SetEmail;
   Property Appli : String read FAppli write fAppli;
   Property IdUtilisateur : String read FIdUtilisateur write fIdUtilisateur;
   Property Nom : String read FNom write fNom;
   Property Prenom : String read FPrenom write fPrenom;
   Property SPassword : String read getPassword write setPassword;
   Property IdUserDic : integer read FIduserDic write fIdUserDic;
   property Validation : boolean read fValidation write fValidation;
   property DateValidation : TDateTime read fDateValidation write fDateValidation;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _01_Email : String read FEmail write SetEmail;
   Property _02_Appli : String read FAppli write fAppli;
   Property _03_IdUtilisateur : String read FIdUtilisateur write fIdUtilisateur;
   Property _04_Nom : String read FNom write fNom;
   Property _05_Prenom : String read FPrenom write fPrenom;
   Property _06_SPassword : String read getCryptedPassword write setCryptedPassword;
   Property _07_IdUserDic : integer read FIduserDic write fIdUserDic;
   property _08_Validation : boolean read fValidation write fValidation;
   property _09_DateValidation : TDateTime read fDateValidation write fDateValidation;
  public
    function isPassword (Value : String) : boolean;
    property Crypted : boolean read fcrypted write setCrypted;
  end;


  (* Classe composant *)
type
  TCtnBeta_utilisateur = class(TCusTCtnBeta_utilisateur)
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

constructor TCustCtnBeta_utilisateur.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

class procedure TCustCtnBeta_utilisateur.SetupFieldsProperties;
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

procedure TCustCtnBeta_utilisateur.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCustCtnBeta_Utilisateur.getCryptedPassword: String;
begin
  if fCrypted  then
     begin
       if copy(fpassword,1,4)<>'key=' then
          result := 'key='+CEncryptString (keystring,fPassword)
        else
          result := fPassword;
     end
   else
     result := fPassword;
end;

function TCustCtnBeta_Utilisateur.getPassword: String;
begin
  result := getCryptedPassword;
end;

function TCustCtnBeta_Utilisateur.isPassword(Value: String): boolean;
begin
  Result := (fpassword= 'key='+CEncryptString (keystring,value));
end;

procedure TCustCtnBeta_Utilisateur.SetCrypted(value: boolean);
var
  s : String;

begin
  s := fpassword;
  if copy(fpassword,1,4)='key=' then
     begin
       if not value then
          fpassword := CDecryptString(keystring,copy (s,5,length(s)));
     end
   else
     begin
       if value then
          fpassword := 'key='+CEncryptString (keystring,fPassword);
     end;
  fcrypted := value;
  if s <> FPassword then Modified := true;
end;

procedure TCustCtnBeta_Utilisateur.SetCryptedPassword(value: String);
var
  s : String;

begin
  s := value;
  if copy(value,1,4)='key=' then
     begin
       // decrypte
       if fCrypted then
          s:= CDecryptString(keystring,copy (value,5,length(value)));
     end
   else
     begin
       if fCrypted then
          s := 'key='+CEncryptString (keystring,value);
     end;

  if s <> FPassword then Modified := true;
  FPassword := s;
end;

procedure TCustCtnBeta_utilisateur.SetEmail (value : String);
begin
  if Value <> FEmail then Modified := true;
  FEmail := value;
end;

procedure TCustCtnBeta_Utilisateur.SetPassword(value: String);
begin
  SetCryptedPassword(value);
end;

function TCtnBeta_utilisateur.GetTableName : String;
begin
  Result := 'BETA_UTILISATEUR';
end;

function TCtnBeta_utilisateur.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnBeta_utilisateur.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnBeta_utilisateur;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnBeta_utilisateur]);
end;

Initialization
  try
    RegisterClasses([TCustCtnBeta_utilisateur,TCtnBeta_utilisateur]);
  except
  end;

end.
