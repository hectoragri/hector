{ 08/05/2018 22:32:56 (GMT+2:00) > [herve.escriou] checked in   }
{ 04/12/2016 19:26:49 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.188.171.236)  }
{ 22/04/2015 20:49:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.42)  }
{ 22/04/2015 19:55:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.42)  }
{ 22/04/2015 19:03:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.42)  }
{ 18/01/2015 18:07:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.6)  }
{ 14/01/2015 23:40:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 17/03/2014 09:14:47 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 17/01/2011 23:08:19 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 26/06/2006 17:47:30 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/01/2004 15:23:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:14:59 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:13:18 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecToc50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows, Messages,
  Graphics, Controls, Forms, Dialogs,
{$else}
{$endif}
  SysUtils, Classes,
  Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTOC50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdRecord : longint;
    FAnnee : String;
    FCleAnnee : integer;
    FCodeProtocole : String;
    FRubrique : String;
    FTypeExperimentation : String;
    FTypeEssai : String;
    FPermutation : Boolean;
    FValide : boolean;
    FIdTypeReception : longint;
    FIdAuteur : longint;
    FIdRubrique : longint;
    FInfoProtocole : TCtnMemoField;
//    fAccesPublic : Boolean;
    fIdTypeAcces : longint;
    FIdTypeEssai : longint;
    FIdGestionnaire : longint;
    FAdresseNotification : TCtnMemoField;
    FSendNotification : boolean;
    fIdAnalytique : LongInt;
    procedure SetIdRecord (value : longint);
    procedure SetIdentobj (value : String);
    procedure setRubrique(const Value: String);
  protected
    function GetObjectName : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write SetIdRecord;
    Property Annee : String read FAnnee write FAnnee;
    Property CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property CodeProtocole : String read FCodeProtocole write FCodeProtocole;
    Property Rubrique : String read FRubrique write setRubrique;
    Property TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
    Property TypeEssai : String read FTypeEssai write FTypeEssai;
    Property Permutation : Boolean read FPermutation write FPermutation;
    Property Valide : boolean read FValide write FValide;
    Property IdTypeReception : longint read FIdTypeReception write FIdTypeReception;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdRubrique : longint read FIdRubrique write FIdRubrique;
    Property InfoProtocole : TCtnMemoField read FInfoProtocole write FInfoProtocole;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
    Property IdGestionnaire : longint read FIdGestionnaire write FIdGestionnaire;
    Property AdresseNotification : TCtnMemoField read FAdresseNotification write FAdresseNotification;
    Property SendNotification : boolean read fSendNotification write fSendNotification;
    Property IdAnalytique : longint read FIdAnalytique write FIdAnalytique;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    PROPERTY OnAfterLOAD;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdRecord : longint read FIdRecord write SetIdRecord;
    Property _02_Annee : String read FAnnee write FAnnee;
    Property _03_CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property _04_CodeProtocole : String read FCodeProtocole write FCodeProtocole;
    Property _05_Rubrique : String read FRubrique write FRubrique;
    Property _06_TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
    Property _07_TypeEssai : String read FTypeEssai write FTypeEssai;
    Property _08_Permutation : Boolean read FPermutation write FPermutation;
    Property _09_Valide : boolean read FValide write FValide;
    Property _10_IdTypeReception : longint read FIdTypeReception write FIdTypeReception;
    Property _11_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _12_IdRubrique : longint read FIdRubrique write FIdRubrique;
    Property _13_InfoProtocole : TCtnMemoField read FInfoProtocole write FInfoProtocole;
    Property _22_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _26_IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
    Property _30_IdGestionnaire : longint read FIdGestionnaire write FIdGestionnaire;
    Property _40_AdresseNotification : TCtnMemoField read FAdresseNotification write FAdresseNotification;
    Property _50_SendNotification : boolean read fSendNotification write fSendNotification;
    Property _60_IdAnalytique : longint read FIdAnalytique write FIdAnalytique;
  end;


  (* Classe composant *)
type
  TCtnHECTOC50 = class(TCustCtnHECTOC50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
    procedure Store; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

  TCtnHECTOC50Local = class(TCtnHECTOC50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetaliasDatabase : String; override;
  end;

procedure Register;

implementation

uses
{$ifndef android}
  CtnDBTools,
{$else}
{$endif}
  IDDictios,
  Dictios,
  CtnHecIpr50Lib,
  CtnHecIoc50Lib,
  constantes,
  CtnConsts;

constructor TCustCtnHECTOC50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 1;
end;

procedure TCustCtnHECTOC50.SetIdRecord (value : longint);
begin
  if FIdRecord <> Value then Modified := true;
  FIdRecord := value;
end;

procedure TCustCtnHECTOC50.setRubrique(const Value: String);
begin
  If uppercase(Value)<>FRubrique then Modified:=True;
  FRubrique := uppercase(Value);
end;

procedure TCustCtnHECTOC50.SetIdentobj (value : String);
begin
  if FIdentobj <> Value then Modified := true;
  FIdentobj := value;
end;

function TCustCtnHECTOC50.GetObjectName : String;
begin
  Result := 'Protocoles : '+ Annee+' '+CodeProtocole+' '+TypeExperimentation;// TVStrBaseTOC;
end;

class procedure TCustCtnHECTOC50.SetupFieldsProperties;
begin
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année';
     EditMask := '0000';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('CleAnnee') do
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
   with FieldInfoByName ('CodeProtocole') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code du protocole';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=3;
   end;
   with FieldInfoByName ('Rubrique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicRubrique;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('idRubrique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicRubrique;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('TypeExperimentation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Expérimentation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('TypeEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type d''Essai';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Permutation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Permutation interdite';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdentObj') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Clé du protocole';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Valide') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Protocole publié';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeReception') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de Réception';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeReceptionEssai;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('InfoProtocole') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Résumé objectif protocole';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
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
   with FieldInfoByName ('IdGestionnaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Gestionnaire du projet';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('AdresseNotification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Adresses notifications';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IdTypeEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Usage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEssai;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('sendNotification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Envoi des notifications';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('idAnalytique') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Rubrique analytique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicRubriqueAnalytique;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECTOC50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCtnHECTOC50.Store;
begin
  IdRubrique := Dictionnaires.LibelleToId (idDic[diDicRubrique],cLangage,0,Rubrique,Self.AliasDatabase);
  inherited Store;
end;

function TCtnHECTOC50.GetTableName : String;
begin
  Result := 'HECTOC50';
end;

function TCtnHECTOC50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTOC50Local.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Local;
end;

function TCtnHECTOC50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOC50;
end;

procedure TCtnHecTOC50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Owner);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecIpr50.CreateWithDataset (Owner);
       CtnList.CtnDetail.CreateCtnLink := true;
       CtnList.CtnDetail.LinkFieldbyName := False;
       InsertNode (TMasterCtnHecIoc50.CreateWithDataset (Owner));
     end;
  inherited SetCreateCtnLink (value);
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECTOC50,TCtnHECTOC50Local]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOC50,TCtnHECTOC50,TCtnHECTOC50Local]);
  except
  end;

end.
