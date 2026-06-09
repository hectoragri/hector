{ 08/05/2018 22:33:06 (GMT+2:00) > [herve.escriou] checked in   }
{ 15/02/2017 23:25:21 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.118)  }
{ 22/11/2016 22:10:48 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 10/03/2016 22:50:06 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/06/2015 23:11:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 13/01/2015 08:49:37 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:07:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 21/04/2014 21:18:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/03/2014 20:03:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/03/2014 10:17:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.190)  }
{ 03/03/2014 20:39:50 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/06/2013 17:28:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.41)  }
{ 13/05/2013 22:18:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/03/2013 23:29:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/06/2012 22:57:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2012 22:42:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/05/2012 22:18:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 20:58:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 11/07/2010 23:30:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/06/2010 16:49:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 20:43:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{$INCLUDE Directives.pas}

unit CtnHecBib50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows, Messages,
  Graphics, Controls,
  DB, ComObj,
{$ifdef AppliHector}
   Forms, Dialogs,
   UMessages,DbCtrls,StdCtrls, CtnDbCtrls,  CtnLkupCommune,
{$endif}
  WPToolsInterface,

{$else}

{$endif}
  SysUtils, Classes,
  HeCtn,
  CtnHecPar50Lib;


const
  Class_IntCtnHecBib50 = '{30093872-F5A5-11D2-BAA9-00902707D925}';

type
  TMasterCtnHECBib50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObjEx : String;
    FIdentObjParc : String;
    Procedure SetIdentObjEx(Value:String);
    Procedure SetIdentObjParc(Value:String);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObjEx : String read FIdentObjEx write SetIdentObjEx;
    Property IdentObjParc : String read FIdentObjParc write SetIdentObjParc;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _01_IdentObjEx : String read FIdentObjEx write SetIdentObjEx;
    Property _03_IdentObjParc : String read FIdentObjParc write SetIdentObjParc;
  Public
  end;


type
  TCustCtnHECBIB50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdRecord : longint;
    FAnnee : String;
    FCleAnnee : integer;
    FCodeProtocole : String;
    FIdProtocole : longint;
    FCodeImplantation : String;
    FCodeRegion : String;
    FRubrique : String;
    FCloture : Boolean;
    FDateCloture : TDate;
    FTypeExperimentation : String;
    FTypeEssai : String;
    FLieuEssai : String;
    FDateImplantation : TDate;
    FDateSemis : TDate;
    FDateRecolte : TDate;
    FIdentObjEx : String;
    FParcelle : String;
    FIdentObjParc : String;
    FIdTypeEssai : longint;
    FValide : Boolean;
    FInternet : Boolean;
    FIdRubrique : longint;
    FIdentobjToc : String;
    fCodeInsee : integer;
    FIdAuteur : longint;
    fIdTypeAcces : longint;
    Procedure setIdentObj(Value:String);
    function GetParcelleEssai: TCustCtnHecPar50;
    procedure setRubrique(const Value: String);
  protected
    function GetObjectName : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write setIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Annee : String read FAnnee write FAnnee;
    Property CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property CodeProtocole : String read FCodeProtocole write FCodeProtocole;
    Property IdProtocole : longint read FIdProtocole write FIdProtocole;
    Property CodeImplantation : String read FCodeImplantation write FCodeImplantation;
    Property CodeRegion : String read FCodeRegion write FCodeRegion;
    Property Rubrique : String read FRubrique write setRubrique;
    Property Cloture : Boolean read FCloture write FCloture;
    Property DateCloture : TDate read FDateCloture write FDateCloture;
    Property TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
    Property TypeEssai : String read FTypeEssai write FTypeEssai;
    Property LieuEssai : String read FLieuEssai write FLieuEssai;
    Property DateImplantation : TDate read FDateImplantation write FDateImplantation;
    Property DateSemis : TDate read FDateSemis write FDateSemis;
    Property DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property IdentObjEx : String read FIdentObjEx write FIdentObjEx;
    Property Parcelle : String read FParcelle write FParcelle;
    Property IdentObjParc : String read FIdentObjParc write FIdentObjParc;
    Property IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
    Property Valide : Boolean read FValide write FValide;
    Property Internet : Boolean read FInternet write FInternet;
    Property IdRubrique : longint read FIdRubrique write FIdRubrique;
    Property IdentObjToc : String read FIdentObjToc write fIdentObjToc;
    property codeInsee : integer read fcodeinsee write fcodeinsee;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property ReadOnly;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_Annee : String read FAnnee write FAnnee;
    Property _03_CleAnnee : integer read FCleAnnee write FCleAnnee;
    Property _04_CodeProtocole : String read FCodeProtocole write FCodeProtocole;
    Property _05_IdProtocole : longint read FIdProtocole write FIdProtocole;
    Property _06_CodeImplantation : String read FCodeImplantation write FCodeImplantation;
    Property _07_CodeRegion : String read FCodeRegion write FCodeRegion;
    Property _08_Rubrique : String read FRubrique write FRubrique;
    Property _10_Cloture : Boolean read FCloture write FCloture;
    Property _11_DateCloture : TDate read FDateCloture write FDateCloture;
    Property _12_TypeExperimentation : String read FTypeExperimentation write FTypeExperimentation;
    Property _13_TypeEssai : String read FTypeEssai write FTypeEssai;
    Property _14_LieuEssai : String read FLieuEssai write FLieuEssai;
    Property _15_DateImplantation : TDate read FDateImplantation write FDateImplantation;
    Property _16_DateSemis : TDate read FDateSemis write FDateSemis;
    Property _17_DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property _18_IdentObjEx : String read FIdentObjEx write FIdentObjEx;
    Property _19_Parcelle : String read FParcelle write FParcelle;
    Property _20_IdentObjParc : String read FIdentObjParc write FIdentObjParc;
    Property _21_IdTypeEssai : longint read FIdTypeEssai write FIdTypeEssai;
    Property _22_Valide : Boolean read FValide write FValide;
    Property _23_Internet : Boolean read FInternet write FInternet;
    Property _24_IdRubrique : longint read FIdRubrique write FIdRubrique;
    Property _26_IdentObjToc : String read FIdentObjToc write fIdentObjToc;
    property _28_codeInsee : integer read fcodeinsee write fcodeinsee;
    Property _30_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _32_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  public
    procedure DoReport (Report : TComponent); override;
    property ParcelleEssai : TCustCtnHecPar50 read GetParcelleEssai;
  end;


  (* Classe composant *)
type
  T_CtnHECBIB50 = class(TCusTCtnHECBIB50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

  TCtnHECBIB50Local = class(T_CtnHECBIB50)
  public
    { Déclarations publiques }
    function GetAliasDatabase : String; override;
  end;

  TCtnHECBIB50 = class(T_CtnHECBIB50)
  protected
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    procedure Store; override;
    procedure Suppress; override;
  end;

{$ifndef Android}
{$ifdef AppliHector}
type
  TDBCtnLookupParcelle = class(TDBCtnLookupComboBox)
  public
    function InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean; override;
  end;

type
  TDBLookupParcelle = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;

 type
  TDBCtnLookupImplantation = class(TDBCtnLookupComboBox)
  public
    function InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean; override;
  end;

type
  TDBLookupComboBoxExper = class(TDBTableLookupComboBox)
  public
    constructor Create (AOwner : TComponent); override;
  end;

type
  TDBLookupExperimentateur = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;

type
  TDBLookupCommuneEssai = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  public
  end;

type
  TDBLookupComboBoxProtocole = class(TDBTableLookupComboBox)
  public
    constructor Create (AOwner : TComponent); override;
  end;

type
  TDBLookupProtocole = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;


type
  TDBLookupImplantation = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;

{$endif}
{$endif}


procedure Register;

implementation

uses
// ComServ,
  Variants,
  CtnConsts,
{$ifndef Android}
  CtnDbTools,
  CtnSysTools,
{$ifdef usewptools}
  WprteDefs,
{$endif}
  {$ifdef UseFIBPlus}
  CtnFibDB,
{$endif}
  MemoryDataset,

{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,
  Dictios,
  Constantes,
  CtnHECLOC50Lib,
  CtnHECRAM50Lib,
  CtnHecCal50Lib;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECBIB50,TMasterCtnHecBib50]);
end;


constructor TCusTCtnHECBIB50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldcount := 1;
  SQLOrderByStatement := 'cleannee,codeprotocole,codeimplantation';
end;

procedure TCusTCtnHECBIB50.setIdentObj(Value: String);
begin
  If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

procedure TCustCtnHECBIB50.setRubrique(const Value: String);
begin
  If uppercase(Value)<>FRubrique then Modified:=True;
  FRubrique := uppercase(Value);
end;

class function TCustCtnHECBIB50.GetCtnClassID: string;
begin
  Result := Class_IntCtnHecBib50;
end;

function TCusTCtnHECBIB50.GetObjectName : String;
begin
	Result := CodeProtocole+CodeImplantation+CodeRegion+' '+TypeExperimentation+' '+Lieuessai;
end;

function TCustCtnHECBIB50.GetParcelleEssai: TCustCtnHecPar50;
begin
	Result := GetnodeByClassName ('tctnhecpar50') as TCustCtnHecPar50;
end;

class procedure TCusTCtnHECBIB50.SetupFieldsProperties;
begin
	 with FieldInfoByName ('Rubrique') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Rubrique';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicRubrique;
		 ChildLinkDictionary := '';
		 Size :=100;
	 end;
	 with FieldInfoByName ('idRubrique') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Rubrique';
		 EditMask := '';
		 Visible := false;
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
	 with FieldInfoByName ('LieuEssai') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 100;
		 DisplayLabel := 'Commune de l''essai';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=100;
	 end;
	 with FieldInfoByName ('DateSemis') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Date de Semis';
		 DisplayFormat :='dd/mm/yyyy';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('DateRecolte') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Date de Récolte';
		 DisplayFormat :='dd/mm/yyyy';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('IdentObjEx') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Code exploitation';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=8;
	 end;
	 with FieldInfoByName ('Parcelle') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Parcelle';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size := 100;
	 end;
	 with FieldInfoByName ('IdentObjParc') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := FALSE;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := '';
		 EditMask := '';
		 Visible := FALSE;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=8;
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
	 with FieldInfoByName ('Valide') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
     DisplayWidth := 0;
		 DisplayLabel := 'Essai validé';
     EditMask := '';
		 Visible := true;
     Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayValues := 'Oui;Non';
	 end;
	 with FieldInfoByName ('internet') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Publié sur internet';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayValues := 'Oui;Non';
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
		 Dictionary := diDicListeUtilisateursHector;// diDicAuteursHector;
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
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Année';
     EditMask := '0000';
     Visible := false;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
	 end;
	 with FieldInfoByName ('CodeProtocole') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 30;
		 DisplayLabel := '';
		 EditMask := '000';
		 Visible := false;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=3;
	 end;
	 with FieldInfoByName ('CodeImplantation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Code Implantation';
		 EditMask := '>A';
		 Visible := false;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=1;
	 end;
	 with FieldInfoByName (stIdentObj) do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Code de l''essai';
		 EditMask := '';
		 Visible := false;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 Size :=8;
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

   with FieldInfoByName ('IdProtocole') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identification protocole';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Identobjtoc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identification protocole';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size :=8;
	 end;
   with FieldInfoByName ('CodeRegion') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicdelegation;
     ChildLinkDictionary := '';
     Size :=1;
	 end;
   with FieldInfoByName ('Cloture') do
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
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('DateCloture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date cloture';
     DisplayFormat :='dd/mm/yyyy';
     EditMask := 'dd/mm/yyyy';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('DateImplantation') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Date Implantation';
		 DisplayFormat :='dd/mm/yyyy';
		 EditMask := '';
		 Visible := false;
		 Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;

end;


procedure TCusTCtnHECBIB50.DoReport(Report:Tcomponent);
	{-Edite un rapport de la fiche d'implantation}
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Implantation de l''essai ');
    EcritBordure (65);

    Ecrit ('Année'+Tab+Annee);
    Ecrit ('Code de l''essai'+Tab+CodeProtocole+CodeImplantation+CodeRegion);
    Ecrit ('Rubrique'+Tab+Rubrique);

    Ecrit ('Expérimentation'+Tab+TypeExperimentation);

    Ecrit ('Type d''essai'+Tab+TypeEssai);
//    Ecrit ('Implantation le'+Tab+DateToDateString (FDATE,DateImplantation));
    Ecrit ('Semis le'+Tab+DateToDateString (FDATE,Datesemis));
    Ecrit ('Récolte le'+Tab+DateToDateString (FDATE,DateRecolte));

    Ecrit ('Commune du lieu de l''essai'+Tab+ LieuEssai);

    SautLigne;

(*
    if CommentLen <>1 then
       begin
         HectorOk := Ecrit ('Remarques générales ');
         HectorOk := EcritBordure (65);
         TableAff^.AfficheChampMemo (@Texte);
         HectorOk := Ecrit ('');
       end;
*)
   ClearTabulation;
   EcritBordure (65);
   SautLigne;
   SautLigne;
  end;
{$endif}
end;

function T_CtnHECBIB50.GetTableName : String;
begin
  Result := 'HECBIB50';
end;

function T_CtnHecBIB50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecBIB50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHECBIB50.Store;
var
  CtnLocal : TCustomCtnObject;
  StoreCal : boolean;

begin
  StoreCal := Modified;
  IdRubrique := Dictionnaires.LibelleToId (idDic[diDicRubrique],cLangage,0,Rubrique,Self.AliasDatabase);
  inherited Store;
  if StoreCal and (DateSemis > 100) then
     begin
       AddDateCalendrier (IdentObj,IdSemis,idBetteraveSucriere,0,
                          idSourceBIB,self.IdRecord,
                          DateSemis,DateSemis,
                          'Semis essai');
     end;
  if StoreCal and (DateRecolte > 100) then
     begin
       AddDateCalendrier (IdentObj,IdRecolte,idBetteraveSucriere,0,
                          idSourceBIB,self.IdRecord,
                          DateRecolte,DateRecolte,
                          'Récolte essai');
     end;

  if not Assigned (ParamUtilisateur) then exit;
  if not ParamUtilisateur.IsDelegation then exit;
  CtnLocal := TCtnHECBIB50Local.CreateWithDataset (self);
  try
    CtnLocal.CopyContentFrom (self);
    CtnLocal.Store;
  finally
    CtnLocal.Free;
  end;
end;

procedure TCtnHECBIB50.Suppress;
begin
  if not ReadOnly then
     begin
       SuppressDateCalendrier (IdentObj,IdSemis,idBetteraveSucriere,0,idSourceBIB,self.IdRecord);
       SuppressDateCalendrier (IdentObj,IdRecolte,idBetteraveSucriere,0,idSourceBIB,self.IdRecord);
     end;
  inherited Suppress;
end;

function TCtnHecBIB50Local.GetAliasDatabase : String;
begin
//  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := stAliasHector_Local;
end;

function T_CtnHECBIB50.GetChildCtnClass : TCtnClass;
begin
  Result := TCusTCtnHECBIB50;
end;


{$ifdef AppliHector}

function TDBCtnLookupImplantation.InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean;
var
  Ctn : TCustomCtnObject;

begin
  Ctn := ACtnObject.CtnObjectByName('TOC');
  Result:= inherited InitCtnDataset (Ctn);
  if Result then
     begin
       Dataset.Active := true;
       ListSource := ListDatasource;
//       KeyField := 'CodeImplantation';
       KeyField := 'IdentObj';
       Listfield := 'CodeProtocole;CodeImplantation;CodeRegion';
       Ctn.CtnDataset.Active := true;
       Color := clYellow;
       DropDownWidth := 450;
       DropdownRows := 20;
       DropDownAlign := daRight;
     end;
end;

constructor TDBLookupComboBoxExper.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
(*
  CreateQuery (self,LkupDataset,stAliasHector_Local,nil);
  if LkupDataset is TMemoryDataset then
     with TMemoryDataset(LkupDataset) do
     begin
       TransactionActive;
       if not Active then
          begin
            SelectSQL.Text := 'select Identobj, experimentateur from hecexp50 order by experimentateur';
          end;
     end;
*)
{$endif}
  if LkupDataset = nil then exit;
  if LkupDataset is TCtnFIBDataset then
     if TCtnFIBDataset(LkupDataset).Database = nil then exit;
  LkupDataset.Open;
  ListSource := ListDataSource;
  KeyField := 'Identobj';
  Listfield := 'identobj;Experimentateur';
  DropDownWidth := 450;
  DropdownRows := 20;
  DropDownAlign := daRight;
  Color := clYellow;
{$endif}
end;

function TDBCtnLookupParcelle.InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean;
var
  Ctn : TCustomCtnObject;
begin
  Ctn := ACtnObject.CtnObjectByName('IAR');
//  Ctn := ACtnObject.CtnObjectByName('BIB');
  Result:= inherited InitCtnDataset (Ctn);
  if Result then
     begin
       Dataset.Active := true;
       ListSource := ListDatasource;
       KeyField := 'Nom';
       Listfield := 'Nom;Annee';
       Color := clYellow;
       DropDownWidth := 350;
       DropdownRows := 20;
       DropDownAlign := daRight;
     end;
end;

{ TDBLookupParcelle }
function TDBLookupParcelle.AddItem: boolean;
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertPar);
  inherited AddItem;
end;

procedure TDBLookupParcelle.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'identobjpar;Annee;nom';
    DropdownRows := 20;
    EnableAddItem := true;
    EnableSearch := false;

    if ShowModal = mrOk then
       begin
        self.Text := keyValue;
        self.datasource.dataset.fieldByName('parcelle').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.datasource.dataset.fieldByName('identobjparc').AsString := LkupDataset.fieldbyname('identobjpar').AsString;
        self.SelectAll;
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupParcelle.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result :=  'select par.* from hecpar50 par where par.identobjex='''+self.datasource.dataset.fieldByName('identobjex').AsString+''' order by par.annee desc,par.nom';
end;


function TDBLookupExperimentateur.AddItem: boolean;
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertEXP);
 inherited AddItem;
end;

procedure TDBLookupExperimentateur.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'Identobj';
    Listfield := 'identobj;Experimentateur';
    DropdownRows := 20;
    EnableAddItem := true;
    EnableSearch := true;

    if ShowModal = mrOk then
       begin
        self.Text := keyValue;
//        self.Text := lkupDataset.fieldbyname(keyField).AsString;
        self.SelectAll;
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupExperimentateur.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := 'select distinct exp.IdentObj,exp.Experimentateur '+
'from  '+
'TS$Select_or(''HECEXP50'', :cherche, 0) TS2 , '+
'TS$Select_or(''HECADR50'', :cherche, 0) TS '+
'left join hecexp50 exp on ts2.obj_id= exp.fts_id '+
'left join hecadr50 adr on adr.fts_id=ts.obj_id  '+
'left join hecexp50 exp2 on EXP2.idadresse = adr.idadresse '+
'   order by exp.Experimentateur ';
end;

procedure TDBLookupCommuneEssai.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:10;codepostal:12;nom';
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
       end;
  finally
    freeForm;
  end;
end;

constructor TDBLookupComboBoxProtocole.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
(*
  CreateQuery (self,LkupDataset,stAliasHector_Local,nil);
  with LkupDataset do
  begin
    TransactionActive;
    if not Active then
       begin
       end;
  end;
*)
{$endif}
  if LkupDataset = nil then exit;
  if LkupDataset is TCtnFIBDataset then
     if TCtnFIBDataset(LkupDataset).Database = nil then exit;
  LkupDataset.Open;
  ListSource := ListDataSource;
//  KeyField := 'IdRecord';
  KeyField := 'Identobj';
  Listfield := 'CodeProtocole;Annee;TypeExperimentation';
  DropDownWidth := 450;
  DropdownRows := 20;
  DropDownAlign := daRight;
  Color := clYellow;
{$endif}
end;

{ TDBLookupProtocole }

function TDBLookupProtocole.AddItem: boolean;
begin

end;

procedure TDBLookupProtocole.DropDown;
begin
  inherited;
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
		KeyField := 'identobj';
    Listfield := 'CodeProtocole:8;Annee:8;TypeExperimentation:40';
		DropdownRows := 20;
		EnableAddItem := false;
		EnableSearch := true;


    if ShowModal = mrOk then
			 begin
			 //self.Text := keyValue;
(*
				self.Text := keyValue;
				self.SelectAll;
*)
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupProtocole.SQLSearch(const ATableName, AliasTable: String): String;
var
  s2 : string;

begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
(*  Trouver comment faire
         ' left join hecuti50 uti on (toc.idauteur=uti.idutilisateur and uti.appli = ''HECTOR'') '+

    s2 :='where ('+AliasTable+'.idTypeacces= 0 or ('+AliasTable+'.idtypeacces='+IntToStr(idTypeAccesAuteur)+' and '+AliasTable+'.idauteur='+IntToStr(MadloginHector.Param.idutilisateur)+')';
// ITB
  if MadloginHector.Param.isITB then
     s2:= s2+  ' or ('+AliasTable+'.idTypeAcces = '+IntToStr(idTypeAccesGroupe)+' and position(uti.coderegion,''ABCDEILMNOSPRUXV'')<>0))'
   else
// SAS
     s2 := s2+ ' or ('+AliasTable+'.idTypeAcces = '+IntToStr(idTypeAccesGroupe)+' and position(uti.coderegion,''FGHJQT'')<>0))';
*)

  ' order by '+AliasTable+'.cleannee, '+AliasTable+'.identobj ';
end;


{ TDBLookupImplantation }

function TDBLookupImplantation.AddItem: boolean;
begin

end;

procedure TDBLookupImplantation.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'identobj';
    Listfield := 'CodeProtocole:8;CodeImplantation:3;CodeRegion:3;TypeExperimentation:40';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := false;

    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
//        self.datasource.dataset.fieldByName('identobj').AsString := LkupDataset.fieldbyname('').AsString;
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupImplantation.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := '';
end;
{$endif}


constructor TMasterCtnHECBib50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECBib50.SetIdentObjEx(Value: String);
begin
  if FIdentObjEx <> value then Modified := true;
  FIdentObjEx := value;
end;

procedure TMasterCtnHECBib50.SetIdentObjParc(Value: String);
begin
  if FIdentObjParc <> value then Modified := true;
  FIdentObjParc := value;
end;

class procedure TMasterCtnHECBib50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObjEx') do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName ('IdentObjParc') do
   begin
     Visible := true;
     Size :=8;
   end;
end;

procedure TMasterCtnHecBib50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecBib50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


Initialization
  try
    RegisterClasses([TCusTCtnHECBIB50,TCtnHECBIB50,TCtnHECBIB50Local,TMasterCtnHecBib50]);
  except
  end;
  try
{$ifdef AppliHector}
//    RegisterCtnPropertyEditor('TCtnHECBIB50','Parcelle',TDBCtnLookupParcelle);
    RegisterCtnPropertyEditor('TCtnHECBIB50','Parcelle',TDBLookupParcelle);
//    RegisterCtnPropertyEditor('TCtnHECBIB50','IdentObjEx',TDBLookupComboBoxExper);
    RegisterCtnPropertyEditor('TCtnHECBIB50','IdentObjEx',TDBLookupExperimentateur);
//    RegisterCtnPropertyeditor('TCtnHECBIB50','IdProtocole',TDBLookUpComboBoxProtocole);
    RegisterCtnPropertyEditor('TCtnHECBIB50','LieuEssai',TDBLookupCommuneEssai);
//    RegisterCtnPropertyEditor('TCtnHECBIB50','IdentObj',TDBCtnLookupImplantation);
    RegisterCtnPropertyEditor('TCtnHECBIB50','IdentObj',TDBLookupImplantation);
//    RegisterCtnPropertyeditor('TCtnHECBIB50','Identobjtoc',TDBLookUpComboBoxProtocole);
    RegisterCtnPropertyeditor('TCtnHECBIB50','Identobjtoc',TDBLookUpProtocole);
{$endif}
  except
  end;
(*
  TComObjectFactory.Create(ComServer, TIntCtnHecBib50, Class_IntCtnHecBib50,
    'IntCtnHecbib50', '', ciMultiInstance, tmApartment);
*)
end.
