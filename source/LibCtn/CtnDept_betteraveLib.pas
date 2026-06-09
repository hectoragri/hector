{ 30/04/2016 21:34:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 02:42:18 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:58:54 (GMT+2:00) > [escriou3] checked in   }
{ 15/12/2015 00:58:04 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 14/07/2015 23:15:57 (GMT+2:00) > [escriou2] checked in   }
{ 10/07/2015 23:21:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 10/07/2015 00:19:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 18/06/2014 13:19:30 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 04/06/2014 16:03:18 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 30/05/2014 18:48:17 (GMT+2:00) > [escriou2] checked in   }
{ 28/05/2012 10:09:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
unit CtnDept_betteraveLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
    CtnLkupCommune,ctnDbCtrls,
{$endif}
  Informations,HeCtn,WPToolsInterface;

const
  TCustCtnDept_betterave_gui= '{9C7B8E7D-9950-4079-8AB6-B49C062F5868}';

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnDept_betterave = class(TCustomCtnObject)
  private
    { Déclarations privées }
    Fdepartement : AnsiString;
    FNom : AnsiString;
    FAltitude : Double;
    FLatitude : Double;
    FLongitude : Double;
    fBetterave : Boolean;
    fChefLieu : AnsiString;
    fCodeInsee : Integer;
    fIdTypeZone : integer;
    fIdCodeZone : integer;
    fIdAuteur : LongInt;
    FIdTypeAcces : LongInt;
    procedure setDepartement(Value:AnsiString);
    procedure setLatitude (value : double);
    procedure setLongitude (value : double);
    procedure setAltitude (value : double);
    procedure setIdAuteur(const Value: longint);
    procedure setIdCodeZone(const Value: integer);
    procedure setIdTypeAcces(const Value: longint);
    procedure setIdTypeZone(const Value: integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property Departement : AnsiString read FDepartement write setDepartement;
    Property Nom : AnsiString read FNom write FNom;
    Property IdTypeZone : integer read FIdTypeZone write setIdTypeZone;
    Property IdCodeZone : integer read FIdCodeZone write setIdCodeZone;
    Property Altitude : Double read FAltitude write setAltitude;
    Property Latitude : Double read FLatitude write setLatitude;
    Property Longitude : Double read FLongitude write setLongitude;
    Property IdAuteur : longint read FIdAuteur write setIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write setIdTypeAcces;
(*
    Property Betterave : boolean read FBetterave write FBetterave;
    property ChefLieu : AnsiString read fChefLieu write fChefLieu;
    property CodeInsee : integer read fCodeInsee write fCodeInsee;
*)
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _10_Departement : AnsiString read FDepartement write setDepartement;
    Property _20_Nom : AnsiString read FNom write FNom;
    Property _30_IdTypeZone : integer read FIdTypeZone write setIdTypeZone;
    Property _40_IdCodeZone : integer read FIdCodeZone write setIdCodeZone;
    Property _30_Altitude : Double read FAltitude write FAltitude;
    Property _40_Latitude : Double read FLatitude write FLatitude;
    Property _50_Longitude : Double read FLongitude write FLongitude;
    Property _60_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _70_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
(*
    Property _60_Betterave : boolean read FBetterave write FBetterave;
    property _25_ChefLieu : AnsiString read fChefLieu write fChefLieu;
    property _70_CodeInsee : integer read fCodeInsee write fCodeInsee;
*)
  PUBLIC
    procedure Doreport (Report:TComponent); Override;
  end;


  (* Classe composant *)
type
  TCtnDept_betterave = class(TCustCtnDept_betterave)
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
  end;

type
  TCustCtnDept_betterave_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FDepartement : AnsiString;
    FIdObj : integer;
    fIdCampagne : LongInt;
    fIdOption : LongInt;
    fValeur : Double;
    FIdUniteValeur : longint;
    FIdReference : LongInt;
    fValide : Boolean;
    fDescription : Ansistring;
    fIdQualite : LongInt;
    fIdAuteur : LongInt;
    FIdTypeAcces : LongInt;
    fIdRedressement : LongInt;
    fIdTypeCalcul : LongInt;
    fIdTypeZone : integer;
    fIdCodeZone : integer;
    fIdSousOption : LongInt;
    Procedure SetDepartement(Value:AnsiString);
    procedure setValeur (value : Double);
    procedure setDescription(const Value: AnsiString);
    procedure setIdAuteur(const Value: longint);
    procedure setIdCampagne(const Value: longint);
    procedure setIdOption(const Value: longint);
    procedure setIdQualite(const Value: longint);
    procedure setIdRedressement(const Value: longint);
    procedure setIdReference(const Value: longint);
    procedure setIdTypeAcces(const Value: longint);
    procedure setIdTypeCalcul(const Value: longint);
    procedure setIdUniteValeur(const Value: longint);
    procedure setValide(const Value: boolean);
    procedure setIdCodeZone(const Value: integer);
    procedure setIdTypeZone(const Value: integer);
    procedure setIdSousOption(const Value: longint);
    procedure setIdObj(const Value: integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property Departement : AnsiString read FDepartement write SetDepartement;
    Property IdObj : integer read FIdObj write setIdObj;
    Property IdCampagne : longint read fIdCampagne write setIdCampagne;
    Property IdOption : longint read fIdOption write setIdOption;
    Property Valeur : Double read FValeur write setValeur;
    Property IdUniteValeur : longint read FIdUniteValeur write setIdUniteValeur;
    Property IdReference : longint read FIdReference write setIdReference;
    Property Valide : boolean read FValide write setValide;
    property Description : AnsiString read FDescription write setDescription;
    Property IdQualite : longint read FIdQualite write setIdQualite;
    Property IdAuteur : longint read FIdAuteur write setIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write setIdTypeAcces;
    Property IdRedressement : longint read fIdRedressement write setIdRedressement;
    Property IdTypeCalcul : longint read fIdTypeCalcul write setIdTypeCalcul;
    Property IdTypeZone : integer read FIdTypeZone write setIdTypeZone;
    Property IdCodeZone : integer read FIdCodeZone write setIdCodeZone;
    Property IdSousOption : longint read fIdSousOption write setIdSousOption;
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
    property OnSQLSelectWhere;
    Property _10_Departement : AnsiString read FDepartement write SetDepartement;
    Property _12_IdObj : integer read FIdObj write setIdObj;
    Property _30_IdCampagne : longint read fIdCampagne write fIdCampagne;
    Property _40_IdOption : longint read fIdOption write fIdOption;
    Property _50_Valeur : Double read FValeur write setValeur;
    Property _60_IdUniteValeur : longint read FIdUniteValeur write FIdUniteValeur;
    Property _70_IdReference : longint read FIdReference write FIdReference;
    Property _80_Valide : boolean read FValide write FValide;
    property _90_Description : AnsiString read FDescription write FDescription;
    Property _92_IdQualite : longint read FIdQualite write FIdQualite;
    Property _94_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _96_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _100_IdRedressement : longint read fIdRedressement write FIdRedressement;
    Property _110_IdTypeCalcul : longint read fIdTypeCalcul write FIdTypeCalcul;
    Property _120_IdTypeZone : integer read FIdTypeZone write setIdTypeZone;
    Property _130_IdCodeZone : integer read FIdCodeZone write setIdCodeZone;
    Property _140_IdSousOption : longint read fIdSousOption write setIdSousOption;
  PUBLIC
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnDept_betterave_detail = class(TCustCtnDept_betterave_detail)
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

{$ifdef AppliHector}
type
  TDBLookupCommuneDepartement = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools;


constructor TCustCtnDept_betterave.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := '';
  KeyfieldCount := 1;
end;

procedure TCustCtnDept_betterave.setDepartement(Value: AnsiString);
begin
  if not Modified then
     If Value <> Fdepartement then Modified:=True;
  Fdepartement := Value;
end;

procedure TCustCtnDept_betterave.setIdAuteur(const Value: longint);
begin
  if not Modified then
     If Value <> FIdAuteur then Modified:=True;
  FIdAuteur := Value;
end;

procedure TCustCtnDept_betterave.setIdCodeZone(const Value: integer);
begin
  if not Modified then
     If Value <> FIdCodeZone then Modified:=True;
  FIdCodeZone := Value;
end;

procedure TCustCtnDept_betterave.setIdTypeAcces(const Value: longint);
begin
  if not Modified then
     If Value <> FIdTypeAcces then Modified:=True;
  FIdTypeAcces := Value;
end;

procedure TCustCtnDept_betterave.setIdTypeZone(const Value: integer);
begin
  if not Modified then
     If Value <> FIdTypeZone then Modified:=True;
  FIdTypeZone := Value;
end;

procedure TCustCtnDept_betterave.setAltitude(value: double);
begin
  if not modified then
     if Value <> FAltitude then Modified := true;
  fAltitude := Value;
end;

procedure TCustCtnDept_betterave.setLatitude(value: double);
begin
  if not modified then
     if Value <> FLatitude then Modified := true;
  flatitude := Value;
end;

procedure TCustCtnDept_betterave.setLongitude(value: double);
begin
  if not modified then
     if Value <> FLongitude then Modified := true;
  flongitude := Value;
end;

class procedure TCustCtnDept_betterave.SetupFieldsProperties;
begin
  with FieldInfoByName ('departement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Code de la zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 8;
   end;
  with FieldInfoByName ('nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom de la zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 100;
   end;
   with FieldInfoByName ('idtypezone') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteTypezone;
     ChildLinkDictionary := 'idcodezone';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idcodezone') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Code de la zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteTypezone;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('betterave') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Betterave';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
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
end;

procedure TCustCtnDept_betterave.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnDept_betterave.Doreport (Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.Doreport(Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);

    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnDept_betterave.GetCtnClassID: string;
begin
  Result := TCustCtnDept_betterave_gui;
end;

function TCtnDept_betterave.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnDept_betterave.getTableName: String;
begin
  result:='Dept_betterave';
end;

function TCtnDept_betterave.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnDept_betterave;
end;

procedure TCtnDept_betterave.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnDept_betterave_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnDept_betterave_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := '';
  NameIdObject := stIdobj;
  NameIdOrdre := '';
//  SQLOrderByStatement := ' idoption asc, idcampagne desc ';
  SQLOrderByStatement := ' idoption asc,  (select libelle from dictio_libellereduit_select ('+IntToStr(idDic[diDicListeAnnee])+',idcampagne)) desc ';
  KeyFieldCount := 2;
end;

procedure TCustCtnDept_betterave_detail.SetDepartement(Value: AnsiString);
begin
  if not Modified then
     if FDepartement <> value then Modified := true;
  FDepartement := value;
end;

procedure TCustCtnDept_betterave_detail.setDescription(const Value: AnsiString);
begin
  if not Modified then
     if FDescription <> value then Modified := true;
  FDescription := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdAuteur(const Value: longint);
begin
  if not Modified then
     if FIdAuteur <> value then Modified := true;
  FIdAuteur := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdCampagne(const Value: longint);
begin
  if not Modified then
     if FidCampagne <> value then Modified := true;
  fIdCampagne := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdCodeZone(const Value: integer);
begin
  if not Modified then
     if FidCodeZone <> value then Modified := true;
  FIdCodeZone := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdObj(const Value: integer);
begin
  if not Modified then
     if FidObj <> value then Modified := true;
  FIdObj := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdOption(const Value: longint);
begin
  if not Modified then
     if FidOption <> value then Modified := true;
  fIdOption := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdQualite(const Value: longint);
begin
  if not Modified then
     if FidQualite <> value then Modified := true;
  FIdQualite := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdRedressement(const Value: longint);
begin
  if not Modified then
     if FidRedressement <> value then Modified := true;
  fIdRedressement := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdReference(const Value: longint);
begin
  if not Modified then
     if FidReference <> value then Modified := true;
  FIdReference := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdSousOption(const Value: longint);
begin
  if not Modified then
     if FidSousOption <> value then Modified := true;
  fIdSousOption := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdTypeAcces(const Value: longint);
begin
  if not Modified then
     if FidTypeAcces <> value then Modified := true;
  FIdTypeAcces := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdTypeCalcul(const Value: longint);
begin
  if not Modified then
     if FidTypeCalcul <> value then Modified := true;
  fIdTypeCalcul := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdTypeZone(const Value: integer);
begin
  if not Modified then
     if FidTypeZone <> value then Modified := true;
  FIdTypeZone := Value;
end;

procedure TCustCtnDept_betterave_detail.setIdUniteValeur(const Value: longint);
begin
  if not Modified then
     if FidUniteValeur <> value then Modified := true;
  FIdUniteValeur := Value;
end;

class procedure TCustCtnDept_betterave_detail.SetupFieldsProperties;
begin
  with FieldInfoByName ('departement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Code de la zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;//diDicSiteTypezone;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 8;
     DisplayOrder := 1;
   end;
  with FieldInfoByName ('idobj') do
   begin
     DisplayOrder := 2;
   end;
   with FieldInfoByName ('IdCampagne') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     DisplayOrder := 3;
   end;
   with FieldInfoByName ('IdOption') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteOptionsReferences;
     ChildLinkDictionary := 'idSousOption';
     DisplayFormat := '';
     EditFormat := '';
     ChildLinkUnit := 'IdUniteValeur';
     DisplayOrder := 5;
   end;
   with FieldInfoByName ('IdSousOption') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteOptionsReferences;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     ChildLinkUnit := '';
     DisplayOrder := 6;
   end;
   with FieldInfoByName ('Valeur') do
   begin
     Alignment := taleftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
     DisplayOrder := 7;
   end;
   with FieldInfoByName ('IdUnitevaleur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteUniteOption;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     DisplayOrder := 8;
   end;
   with FieldInfoByName ('IdReference') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Source information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteSourceReferences;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
  with FieldInfoByName ('description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 60;
   end;
  with FieldInfoByName ('valide') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Donnée validée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdQualite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Qualité de la donnée';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeQualiteDonnee;
     ChildLinkDictionary := '';
     DisplayValues := '';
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
   with FieldInfoByName ('Idredressement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Redressement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteRedressement;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeCalcul') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type calcul';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteTypeCalcul;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('idtypezone') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type de zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteTypezone;
     ChildLinkDictionary := 'idcodezone';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idcodezone') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Code de la zone';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSiteTypezone;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


procedure TCustCtnDept_betterave_detail.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnDept_betterave_detail.setValeur(value: Double);
begin
  if not Modified then
     if fValeur <> value then
        Modified := True;
  fValeur := value;
end;


procedure TCustCtnDept_betterave_detail.setValide(const Value: boolean);
begin
  if not Modified then
     if fValide <> value then
        Modified := True;
  FValide := Value;
end;

procedure TCustCtnDept_betterave_detail.DoReport (Report:TComponent);
begin
  with Report AS TAfficheur,Dictionnaires do
  begin
(*
    Ecrit (IDToLibelle (IDDic[DiDicTypeAnalyseSol],IDTypeAnalyse,Self.AliasDatabase)+#9+ ValeurForm (2,Valeur)+
           #9+ IdToLibelle (IDDic[DiDicUniteMesure],IdUnite,Self.AliasDatabase));
*)
  end;
end;

class function TCustCtnDept_betterave_detail.GetCtnClassID: string;
begin
  Result := '{6F86C11A-6E4C-48A1-92B7-D9BF14D86556}';
end;

function TCtnDept_betterave_detail.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnDept_betterave_detail.GetTableName: String;
begin
  Result:='DEPT_BETT_DETAIL';
end;

function TCtnDept_betterave_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnDept_betterave_detail;
end;

{$ifdef AppliHector}
procedure TDBLookupCommuneDepartement.DropDown;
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
        self.datasource.dataset.fieldByName('cheflieu').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.datasource.dataset.fieldByName('codeinsee').AsString := LkupDataset.fieldbyname('codeinsee').AsString;
       end;
  finally
    freeForm;
  end;
end;

{$endif}


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnDept_betterave,TCtnDept_betterave_detail]);
end;

Initialization
  try
    RegisterClasses([TCustCtnDept_betterave,TCtnDept_betterave,TCustCtnDept_betterave_detail,TCtnDept_betterave_detail]);
    RegisterInformationClass ([TCtnDept_betterave]);
  except
  end;
  try
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnDept_betterave','Cheflieu',TDBLookupCommuneDepartement);
{$endif}
  except
  end;

finalization
end.
