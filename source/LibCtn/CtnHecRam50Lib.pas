{ 03/05/2018 18:01:14 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 19:21:19 (GMT+2:00) > [sysdba] checked in   }
{$include directives.pas}
unit CtnHecRam50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows,
  Messages,
  HeCtnModelFibPlus,
{$else}
{$endif}
  SysUtils, Classes,
{$ifdef fmx}
  fmx.Controls,
{$else}
  Controls,
{$endif}
  DB,
{$ifndef Hectorlib}
{$ifdef fmx}
  fmx.forms,FMX.dialogs,
{$else}
  Graphics,  Forms, Dialogs,
  DbCtrls,StdCtrls,
  CtnDBCtrls,
{$endif}
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecRam50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FUtilisateur : string;
    FAppli : string;
    FVersion : String;
    FIdUtilisateur : longint;
    FCodeRegion : String;
    FDroitRegion : String;
    FEmail : String;
    FConnected : Boolean;
    FJour : TDate;
    FHeureDebut : TTime;
    FHeureFin : TTime;
    FPassword : String;
    FModerateur : boolean;
    FIdModerateur : longint;
    FIdUser : longint;
    FParametres : TCtnMemoField;
    fCrypted : boolean;
    fdebutPlage : longint;
    ffinPlage : longint;
    fIdDossierPhoto : string;
    fLibelleDossierPhoto : string;
    fMobistorConnect : Boolean;
    fsalt : string;
    procedure SetUtilisateur (value : String);
    procedure SetEmail (value : String);
    procedure SetAdminPhoto (value : boolean);
    procedure SetAdminInternet (value : boolean);
    procedure SetCodeRegion (value : String);
    procedure SetDroitRegion (value : String);
    procedure SetIdUser (value : longint);
    procedure SetPassword (value : String);
    function getPassword: String;
    procedure SetCryptedPassword (value : String);
    function getCryptedPassword: String;
    procedure SetCrypted (value : boolean);
    procedure setSalt(const Value: string);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property Utilisateur : String read FUtilisateur write SetUtilisateur;
    Property Password : String read getPassword write SetPassword;
    Property Application : String read FAppli write FAppli;
    Property Version : String read FVersion write FVersion;
    Property IdUtilisateur : longint read FIdUtilisateur write FIdUtilisateur;
    Property CodeRegion : String read FCodeRegion write SetCodeRegion;
    Property DroitRegion : String read FDroitRegion write SetDroitRegion;
    Property EMail : String read FEMail write SetEMail;
    Property Connected : Boolean read FConnected write FConnected;
    Property Jour : TDate read FJour write FJour;
    Property HeureDebut : TTime read FHeureDebut write FHeureDebut;
    Property HeureFin : TTime read FHeureFin write FHeureFin;
    property Moderateur : boolean read FModerateur write FModerateur;
    property IdModerateur : longint read FIdModerateur write FIdModerateur;
    property IdUser : longint read FIdUser write SetIdUser;
    property Parametres : TCtnMemoField read FParametres write FParametres;
    property debutPlage : longint read FDebutPlage write FDebutPlage;
    property FinPlage : longint read FFinPlage write FFinPlage;
    property IdDossierPhoto : string read FIdDossierPhoto write FIdDossierPhoto;
    property LibelleDossierPhoto : string read FLibelleDossierPhoto write FLibelleDossierPhoto;
    property MobistorConnect : boolean read FMobistorConnect write fMobistorConnect;
    property salt : string read fsalt write setSalt;
  published
    { Déclarations publiées }
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_Utilisateur : String read FUtilisateur write SetUtilisateur;
    Property _01_Appli : String read FAppli write FAppli;
    property _08_salt : string read fsalt write setSalt;  // doit être avant password
    Property _12_SPassword : String read getCryptedPassword write setCryptedPassword;
    Property _23_Version : String read FVersion write FVersion;
    Property _24_IdUtilisateur : longint read FIdUtilisateur write FIdUtilisateur;
    Property _25_CodeRegion : String read FCodeRegion write FCodeRegion;
    Property _26_DroitRegion : String read FDroitRegion write FDroitRegion;
    Property _27_EMail : String read FEMail write FEMail;
    Property _33_Connected : Boolean read FConnected write FConnected;
    Property _34_Jour : TDate read FJour write FJour;
    Property _35_HeureDebut : TTime read FHeureDebut write FHeureDebut;
    Property _36_HeureFin : TTime read FHeureFin write FHeureFin;
    property _37_Moderateur : boolean read FModerateur write FModerateur;
    property _38_IdModerateur : longint read FIdModerateur write FIdModerateur;
    property _39_IdUser : longint read FIdUser write SetIdUser;
    property _40_Parametres : TCtnMemoField read FParametres write FParametres;
//    property _22_debutPlage : longint read FDebutPlage write FDebutPlage;
//    property _23_FinPlage : longint read FFinPlage write FFinPlage;
    property _45_IdDossierPhoto : string read FIdDossierPhoto write FIdDossierPhoto;
    property _48_MobistorConnect : boolean read FMobistorConnect write fMobistorConnect;
    property _50_LibelleDossierPhoto : string read FLibelleDossierPhoto write FLibelleDossierPhoto;
  public
    function HaveRight(Region : String) : boolean; overload;
    function HaveRight(base : integer) : boolean; overload;
    function isDelegation : boolean;
    function isITB : boolean;
		function isSAS : boolean;
		function isCRISTAL : boolean;
		function isTEREOS : boolean;
		function isSLS : boolean;
    function isAdministrateurSAS : boolean;
    function isAdministrateurTEREOS : boolean;
    function isAdministrateurCRISTAL : boolean;
    function isAdministrateurSLS : boolean;
    function isAdministrateur : boolean;
    function isSiege : boolean;
    function isAdminPhoto : boolean;
    function isAdminInternet : boolean;
    function isUtilisateurValide (id : integer) : boolean;
    property AdminPhoto : boolean read isAdminPhoto write setAdminPhoto;
    property AdminInternet : boolean read isAdminInternet write setAdminInternet;
    procedure LoadUserFromRegistry;
    function IsMemberOfGroup (AGroup : integer) : boolean;
    property Crypted : boolean read fcrypted write setCrypted;
    function isPassword (Value : String) : boolean;
    function isLDAPUser (server : String = 'ldap.itbfr.org'): Boolean;
//    function CreateHashPassword : string;
    function HashPassword (aPassword : string) : string;
    function ExtractPassword : string;
  end;


  (* Classe composant *)
type
  TCtnHecRam50 = class(TCustCtnHecRam50)
  private
  protected
    procedure InternalCreateModel; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
    procedure SetAliasDatabase (value: String); override;
  public
    { Déclarations publiques }
   function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
    property AliasDatabase;
  end;

type
  TCtnHecUti50 = class(TCtnHecRam50)
  protected
    function GetTableName : String; override;
  public
  published
  end;

procedure Register;

var
  ParamUtilisateur : TCustCtnHecRam50;

{$ifndef Android}
{$ifdef AppliHector}
type
  TDBLookupDossierPhoto = class(TDBLookup)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}
{$endif}

implementation

uses
{$ifndef Android}
  CtnSysTools,constantes,
  Registry,
  CtnDBTools,
{$ifdef AppliHector}
  UExpertImagePho,
{$endif}
{$else}
  Android.CtnSysTools,
{$endif}
  CtnConsts,
  IDDictios,
  Dictios,
{$ifdef fmx}
{$else}
  Winapi.winsock,ldap,
{$endif}
  CtnHecNetGroupUserLib;

constructor TCustCtnhecram50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldcount := 2;
  ParamUtilisateur := self;
end;


class procedure TCustCtnhecram50.SetupFieldsProperties;
begin
   with FieldInfoByName ('Utilisateur') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Nom auteur';
     ReadOnly := true;
     Visible := true;
     Size :=20;
   end;
   with FieldInfoByName ('Appli') do
   begin
     Visible := false;
     Size :=10;
   end;
   with FieldInfoByName ('SPassword') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Mot de passe';
     Visible := false;
     Size :=20;
   end;
   with FieldInfoByName ('Version') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Version';
     EditMask := '';
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Visible := true;
     Size :=10;
   end;

   with FieldInfoByName ('IdUtilisateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Identifiant';
     EditMask := '';
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Visible := true;
   end;
   with FieldInfoByName ('CodeRegion') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Accès régions';
     EditMask := '';
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Visible := true;
     Size :=1;
   end;
   with FieldInfoByName ('DroitRegion') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Droit région';
     EditMask := '';
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Visible := true;
     Size :=20;
   end;
   with FieldInfoByName ('EMail') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Mail';
     Visible := true;
     Size :=60;
   end;
   with FieldInfoByName ('MobistorConnect') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Connexion Mobistor possible';
     Visible := true;
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('IdDossierPhoto') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Dossier photo associé';
     Visible := true;
     DisplayValues := '';
     Size := 8;
   end;
   with FieldInfoByName ('LibelleDossierPhoto') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Nom dossier photo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('Connected') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('moderateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Modérateur de document';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('idmoderateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Modéré par';
     EditMask := '';
     Visible := true;
     Dictionary := diDicModerateursWebtheque;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('Jour') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := true;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('HeureDebut') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'hh:mm:ss';
   end;
   with FieldInfoByName ('HeureFin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'hh:mm:ss';
   end;
end;

function TCtnHecRAM50.GetTableName : String;
begin
  Result := 'HECUTI50';
end;

function TCtnHecRam50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecRam50.SetAliasDatabase (value: String);
begin
  inherited SetAliasDatabase (value);
end;

procedure TCtnHecRAM50.InternalCreateModel;
begin
{$ifndef UseSoapOnly}
  inherited;
{$endif}
end;

function TCtnhecram50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecram50;
end;

function TCustCtnHecRam50.HaveRight(Region : String) : boolean;
begin
  Result := true;
  if FDroitRegion = '*' then exit;
  if FDroitRegion = '?' then exit;
  if Pos (Region,FDroitRegion) <> 0 then exit;
  Result := false;
end;

function TCustCtnHecRam50.HaveRight(base : integer) : boolean;
begin
  Result := true;
end;

function TCustCtnHecRam50.isDelegation : boolean;
begin
  Result := (pos (FCodeRegion,'ABCDEILMNOSRUFGHJQTK') <> 0);
end;

function TCustCtnHecRam50.isLDAPUser(server: String='ldap.itbfr.org'): Boolean;
var
 ldap:integer;
 dn  :string;
 id : string;
 fullName : string;

begin
{$ifdef fmx}
{$else}
 ldap := LDAPOpen(server);
 if (ldap=INVALID_SOCKET) then
    raise Exception.Create('Serveur de sécurité introuvable');
 try
  dn:=LDAPSearch(ldap,Utilisateur);
  if (dn='') then raise Exception.Create('Compte inconnu');
  if LDAPBind(ldap,dn,password)=false then
     raise Exception.Create('Mot de passe invalide');
  id:=LDAPAttribute(ldap,dn,'EmployeeID');
  if id='' then
     raise Exception.Create('Annuaire incomplet');
  FullName:=LDAPAttribute(ldap,dn,'cn');
 finally
  LDAPClose(ldap);
 end;
{$endif}
end;

function TCustCtnHecRam50.isPassword(Value: String): boolean;
begin
  Result := (fpassword= 'key='+CEncryptString (keystring,value));
end;


function TCustCtnHecRam50.isITB : boolean;
begin
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeITB],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
	//Result := (pos (FCodeRegion,'ABCDEILMNOSPRUXVK') <> 0);
end;


function TCustCtnHecRam50.isSAS : boolean;
begin
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeAdministrateurSAS],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
 //	Result := (pos (FCodeRegion,'FGHJQT') <> 0); // ne garder que CU Tereos, SLS et SNfS
end;


function TCustCtnHecRam50.isSiege : boolean;
begin
  Result := (pos (FCodeRegion,'PXV*?') <> 0);
end;

function TCustCtnHecRam50.isSLS: boolean;
begin
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeSLS],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isTEREOS: boolean;
begin
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeTEREOS],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isCRISTAL: boolean;
begin
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeCRISTAL],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isUtilisateurValide(id: integer): boolean;
var
  s : String;

begin
  Result := (idUtilisateur=id);
  if not Result  then
     begin
       s := Dictionnaires.IDToLibelleReduit(iddic[diDicListeUtilisateursHector],cLangage,0,id,stAliasHector_base);
       result := (pos (s,FDroitRegion) <> 0);
     end;
end;

function TCustCtnHecRam50.isAdministrateur : boolean;
begin
  Result := (pos (FCodeRegion,'X*?') <> 0);
end;

function TCustCtnHecRam50.isAdministrateurCRISTAL: boolean;
begin
//  Result := (pos (FCodeRegion,'J*?') <> 0);
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeAdministrateurCRISTAL],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isAdministrateurSAS : boolean;
begin
  Result := (pos (FCodeRegion,'TJG*?') <> 0);
end;

function TCustCtnHecRam50.isAdministrateurSLS: boolean;
begin
//  Result := (pos (FCodeRegion,'G*?') <> 0);
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeAdministrateurSLS],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isAdministrateurTEREOS: boolean;
begin
//  Result := (pos (FCodeRegion,'H*?') <> 0);
	Result := False;
	if Dictionnaires.LibelleToID(idDic[diDicGroupeAdministrateurTEREOS],clangage,0,Utilisateur,stAliasHector_base)<>0 Then
	Result := True;
end;

function TCustCtnHecRam50.isAdminPhoto : boolean;
begin
  Result := (pos (FDroitRegion,'YZ*?') <> 0);
end;


function TCustCtnHecRam50.isAdminInternet : boolean;
begin
  Result := (pos (FDroitRegion,'YZ*?') <> 0);
end;

procedure TCustCtnHecRam50.SetIdUser(value: longint);
begin
  if value <> FIdUser then Modified := true;
  FIdUser := value;
end;

procedure TCustCtnHecRam50.SetUtilisateur(value: String);
begin
  if value <> FUtilisateur then Modified := true;
  FUtilisateur := AnsiUpperCase (ReplaceAccentStr(value));
end;

procedure TCustCtnHecRam50.SetEmail(value: String);
begin
  if value <> FEmail then Modified := true;
  FEmail := value;
end;

procedure TCustCtnHecRam50.SetCryptedPassword(value: String);
var
  s : String;

begin
  s := value;
  if copy(value,1,4)='key=' then
     begin
       // decrypte
//       if fCrypted then
//          s:= copy (value,5,length(value)); //CDecryptString(keystring,copy (value,5,length(value)));
     end
   else
     begin
       if fCrypted then
          s := 'key='+ HashPassword (value);  //CEncryptString (keystring,value);
     end;

  if s <> FPassword then Modified := true;
  FPassword := s;
end;

procedure TCustCtnHecRam50.SetCrypted(value: boolean);
var
  s : String;

begin
//  fCrypted := true;
//  exit;
  s := fpassword;
  if copy(fpassword,1,4)='key=' then
     begin
//       if not value then
//          fpassword := copy (s,5,length(s)); //CDecryptString(keystring,copy (s,5,length(s)));
     end
   else
     begin
       if value then
          fpassword := 'key='+HashPassword (fPassword); //CEncryptString (keystring,fPassword);
     end;
  fcrypted := value;
  if s <> FPassword then Modified := true;
end;

(*
function TCustCtnHecRam50.CreateHashPassword: string;
begin
  if fSalt = '' then
     salt := CreateUniqueID8Digit;
  Password := MD5 (fPassword+fsalt);
end;
*)

function TCustCtnHecRam50.HashPassword(aPassword: string): string;
begin
  if fSalt = '' then
     salt := CreateUniqueID8Digit;
  Result := MD5 (aPassword+fsalt);
end;


function TCustCtnHecRam50.ExtractPassword: string;
begin
  if copy(fpassword,1,4)='key=' then
     Result := copy (fPassword,5,length(fPassword))
   else
     Result := fPassword;
end;

function TCustCtnHecRam50.getCryptedPassword: String;
begin
  if fCrypted  then
     begin
       if copy(fpassword,1,4)<>'key=' then
          result := 'key='+HashPassword (fPassword) //CEncryptString (keystring,fPassword)
        else
          result := fPassword;
     end
   else
     result := fPassword;
end;


class function TCustCtnHecRam50.GetCtnClassID: string;
begin
  Result := '{5E9A2141-7E29-482F-801F-B1C6DF7EF7A2}';
end;

procedure TCustCtnHecRam50.SetPassword(value: String);
begin
  SetCryptedPassword(value);
(*
  if value <> FPassword then Modified := true;
  FPassword := value;
*)
end;

procedure TCustCtnHecRam50.setSalt(const Value: string);
begin
  if value <> Fsalt then Modified := true;
  fsalt := Value;
end;

function TCustCtnHecRam50.getPassword: String;
begin
//  result := getCryptedPassword;
  result := fPassword;
end;

procedure TCustCtnHecRam50.SetCodeRegion(value: String);
begin
  if value <> FCodeRegion then Modified := true;
  FCodeRegion := value;
end;

procedure TCustCtnHecRam50.SetDroitRegion(value: String);
begin
  if value <> FDroitRegion then Modified := true;
  FDroitRegion := value;
end;

procedure TCustCtnHecRam50.SetAdminPhoto (value : boolean);
begin
  if value <> isAdminPhoto then
     modified := true
    else
     exit;

  if Value then
     FDroitRegion := 'Y'
   else
     FDroitRegion := 'P';
end;

procedure TCustCtnHecRam50.SetAdminInternet (value : boolean);
begin
  if value <> isAdminInternet then
     modified := true
    else
     exit;

  if Value then
     FDroitRegion := 'Z'
   else
     FDroitRegion := 'P';
end;

procedure TCustCtnHecRam50.LoadUserFromRegistry;
begin
{$ifndef Android}
  with TRegistry.Create do
  try
    RootKey := HKEY_CURRENT_USER;
    OpenKey(stKeySoftware+Application, True);
    try
      Utilisateur := UpperCase(ReadString (stUsername));
    except
    end;
    try
      Password := ReadString (stPassword);
    except
    end;
  finally
    Free;
  end;
{$else}
{$endif}
end;

function TCustCtnHecRam50.IsMemberOfGroup (AGroup : integer) : boolean;
var
  i : integer;
  Obj : TCustCtnHECMemberOfGroupUser;

begin
  Result := (self.IdUtilisateur = AGroup);
  if Result then exit;
  Result := (self.IdUser = AGroup);
  if Result then exit;

  if CtnList <> nil then
     begin
       if CtnList.CtnDetail is TCustCtnHECMemberOfGroupUser then
          begin
            for i := 0 to CountElement -1 do
            begin
              Obj := ObjectItems[i] as  TCustCtnHECMemberOfGroupUser;
              if Obj.IDGROUPE = AGroup then
//              if Obj.IDUser = AGroup then
                 begin
                   Result := true;
                   Break;
                 end;
            end;
          end;
       end
     else
       Result := (IdUser = AGroup);
end;

function TCtnHecUti50.GetTableName : String;
begin
  Result := 'HECUTI50';
end;

{$ifndef Android}
{$ifdef AppliHector}
//TDBLookup
procedure TDBLookupDossierPhoto.DropDown;
begin
  with TExpertImagePho.Create (self) do
  try
    ChoixDossier := true;
    FreeTreeNode := false;
    CleAlbum := self.DataSource.DataSet.FieldByName('cle').AsString;
    Haut0.Caption := 'Choisir votre album';

    Self.ModalResult := ShowModal;
    if Self.ModalResult = mrOk then
       begin
        self.Text := AlbumName;
        self.DataSource.DataSet.FieldByName('iddossierphoto').AsString := CleAlbum;
        self.DataSource.DataSet.FieldByName('libelledossierphoto').AsString := AlbumName;
//        self.DataSource.DataSet.FieldByName('idauteur').AsInteger := IdAuteurAlbum;

       end;
  finally
    Free;
  end;
end;
{$endif}
{$endif}


procedure Register;
begin
  RegisterComponents('Heobject',[TCtnhecram50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnhecram50,TCtnhecram50, TCtnHecUti50]);
{$ifndef Android}
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECUti50','iddossierphoto',TDBLookupDossierPhoto);
    RegisterCtnPropertyEditor('TCtnHECUti50','libelleDossierPhoto',TDBLookupDossierPhoto);
    RegisterCtnPropertyEditor('TCtnHECRam50','iddossierphoto',TDBLookupDossierPhoto);
    RegisterCtnPropertyEditor('TCtnHECRam50','libelleDossierPhoto',TDBLookupDossierPhoto);
{$endif}
{$endif}
except
  end;
end.
