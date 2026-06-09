{ 08/05/2018 22:32:00 (GMT+2:00) > [herve.escriou] checked in   }
{ 30/04/2016 17:48:18 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/05/2014 15:34:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/04/2014 17:03:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 16/04/2014 23:24:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/04/2014 18:24:02 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 01/04/2014 22:19:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2014 21:00:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 22:11:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 21:17:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/08/2012 23:23:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.10)  }
{ 18/07/2012 19:24:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/07/2012 00:22:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2012 23:34:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2012 19:26:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2012 07:02:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/07/2012 06:57:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/07/2012 20:21:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/07/2012 20:13:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/07/2012 19:11:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2012 23:21:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)
 }
unit CtnHecOUTIL50Lib;

(* Objets gestion des Outils
	 11050, // localisation des intervention travail du sol
	 11051, // type de guidage travail du sol
	 11052, // Options des machines
	 11053, //diDicTypeEngin,
	 11054, //diDicMarqueOutil
	 11055, //diDicModeleOutil
	 11056, //diDicTypeOptionMachine
	 11057, //Type localisation (fourriere)
*)

interface
uses
 {$ifdef UseGnuGetText}
  JvGnuGetText,
  {$endif}
  Informations,System.SysUtils, System.Classes, HeCtn,WPToolsInterface,
  CtnHecLOC50Lib;

 const
	 TMasterCtnHECOUT50_gui = '{18E6512E-A867-40B4-8B02-1F5EEA4B4C70}';
   TCustCtnHECOUT50_gui = '{309EE47F-B959-428C-A516-DC1E44B67E40}';
   TCustCtnHECDUT50_gui = '{21CF0D6E-30D6-4A35-9DE3-726B56EA1E4C}';

{*
---------------------------------------------------------------------------
		TCustCtnHECOUT50
---------------------------------------------------------------------------
*}
TYPE
	TCustCtnHECOUT50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
		FIdObjLoc : LongInt;
		FIdObj    : LongInt;
		FIdRecord : LongInt;
		FDateSortie : TDateTime;
		FIdTypeOutil : LongInt;
		FIdMarque  : LongInt;
		FIdModele  : LongInt;
		FNom_Modele : AnsiString;
		FInternet : Boolean;
		FIdTypeModele  : LongInt;
		procedure SetIdentObj (value : AnsiString);
		procedure SetNom (value : AnsiString);
	protected
		function GetInternalAsEdiXML : String; override;
		class function GetCtnClassID : string; override;
	public
		{ Déclarations publiques }
		constructor Create (AOwner : TComponent); override;
		class procedure SetupFieldsProperties; override;
		procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
		Property IdentObj : AnsiString read FIdentObj write setIdentObj;
		Property IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
		Property IdObj : LongInt read FIdObj write FIdObj;
		Property IdRecord : LongInt read FIdRecord write FIdRecord;
		Property DateSortie : TDateTime read FDateSortie write FDateSortie;
		Property IdTypeOutil : LongInt read FIdTypeOutil write FIdTypeOutil;
		Property IdMarque  : LongInt read FIdMarque write FIdMarque;
		Property IdModele  : LongInt read FIdModele write FIdModele;
		Property Nom_Modele : AnsiString read FNom_Modele write FNom_Modele;
		Property Internet : Boolean read FInternet write FInternet;
		Property IdTypeModele  : LongInt read FIdTypeModele write FIdTypeModele;
	published
		{ Déclarations publiées }
		property CtnDataSet;
		property CtnParentList;
		property CtnList;
		property ReadWrite;
		Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
		Property _01_IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
		Property _02_IdObj : LongInt read FIdObj write FIdObj;
		Property _03_IdRecord : LongInt read FIdRecord write FIdRecord;
		Property _04_DateSortie : TDateTime read FDateSortie write FDateSortie;
		Property _05_IdTypeOutil : LongInt read FIdTypeOutil write FIdTypeOutil;
		Property _06_IdMarque  : LongInt read FIdMarque write FIdMarque;
		Property _07_IdModele  : LongInt read FIdModele write FIdModele;
		Property _08_Nom_Modele : AnsiString read FNom_Modele write FNom_Modele;
		Property _09_Internet : Boolean read FInternet write FInternet;
		Property _20_IdTypeModele  : LongInt read FIdTypeModele write FIdTypeModele;
	public
    Procedure DoReport(report:TComponent); override;
  end;

  TCtnHECOUT50 = class(TCustCtnHECOUT50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


	TMasterCtnHECOUT50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
		FIdObjLoc : LongInt;
    Procedure SetIdentObj(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    function  GetInternalAsEdiXML : String; override;
    function  GetInternalAsCSV : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
		Property IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
  published
		{ Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
		Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
		Property _01_IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
  Public
    function  getXslDefault: String; override;
    Procedure Doreport(Report:TComponent); Override;
  end;

{*
---------------------------------------------------------------------------
		TCustCtnHECDUT50
---------------------------------------------------------------------------
*}

	 TCustCtnHECDUT50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
		FIdObjLoc : LongInt;
		FIdMachine : LongInt;
		FIdObj    : LongInt;
		FIdRecord : LongInt;
		FIdOptionMachine : LongInt;
		FIdOption : LongInt;
		FValeur : Double;
		FValide : Boolean;
		FIdUniteValeur : LongInt;
		FIdTypeValeur : LongInt;
		FValeur_String : AnsiString;
		FValeur_Date : TDate;
		FValeur_Boolean : Boolean;
    procedure SetIdentObj (value : AnsiString);
    procedure setIdMachine(const Value: LongInt);
    procedure setIdObj(const Value: LongInt);
    procedure setIdObjLoc(const Value: LongInt);
  protected
    function GetInternalAsEdiXML : String; override;
    class function GetCtnClassID : string; override;
    function GetTableName : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
		Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
		Property IdObjLoc : LongInt read FIdObjLoc write setIdObjLoc;
		Property IdMachine : LongInt read FIdMachine write setIdMachine;
		Property IdObj : LongInt read FIdObj write setIdObj;
		Property IdRecord : LongInt read FIdRecord write FIdRecord;
		Property IdOptionMachine: LongInt read FIdOptionMachine Write FIdOptionMachine ;
		Property IdOption : LongInt read FIdOption write FIdOption;
		Property Valeur : Double read FValeur write FValeur;
		Property Valide : Boolean read FValide write FValide;
		Property IdUniteValeur : LongInt read FIdUniteValeur write FIdUniteValeur;
		Property IdTypeValeur : LongInt read FIdTypeValeur write FIdTypeValeur;
		Property Valeur_String : AnsiString read FValeur_String write FValeur_String;
		Property Valeur_Date : TDate read FValeur_Date write FValeur_Date;
		Property Valeur_Boolean : Boolean read FValeur_Boolean write FValeur_Boolean;

  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
		Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
		Property _01_IdObjLoc : LongInt read FIdObjLoc write setIdObjLoc;
		Property _02_IdMachine : LongInt read FIdMachine write setIdMachine;
		Property _03_IdObj : LongInt read FIdObj write setIdObj;
		Property _04_IdRecord : LongInt read FIdRecord write FIdRecord;
		Property _05_IdOptionMachine : LongInt read FIdOptionMachine Write FIdOptionMachine ;
		Property _06_IdOption : LongInt read FIdOption write FIdOption;
		Property _07_Valeur : Double read FValeur write FValeur;
		Property _08_Valide : Boolean read FValide write FValide;
		Property _09_IdUniteValeur : LongInt read FIdUniteValeur write FIdUniteValeur;
		Property _10_IdUniteValeur : LongInt read FIdUniteValeur write FIdUniteValeur;
		Property _11_IdTypeValeur : LongInt read FIdTypeValeur write FIdTypeValeur;
		Property _12_Valeur_String : Ansistring read FValeur_String write FValeur_String;
		Property _13_Valeur_Date : TDate read FValeur_Date write FValeur_Date;
		Property _14_Valeur_Boolean : Boolean read FValeur_Boolean write FValeur_Boolean;

  public
    Procedure DoReport(report:TComponent); override;
		procedure AjouteOptionsMachineString (const value : AnsiString);
	end;

  TCtnHECDUT50 = class(TCustCtnHECDUT50)
	private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;  //???
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;



 procedure Register;

implementation

uses
  Dictios,IdDictios,CtnConsts,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnDBTools, ctnSysTools;


constructor TCustCtnHECOUT50.Create(AOwner: TComponent);
begin
inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldcount := 3 ;
end;

//TODO : A Compléter
procedure TCustCtnHECOUT50.DoReport(report: TComponent);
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
    Ecrit ('Information Outils');
    Ecrit ('Type Outil'+tab+AttributeByName ('IdTypeOutil').AsDictioItem);
    Ecrit ('Type du modéle'+tab+AttributeByName ('IdtypeModel').AsDictioItem);
    Ecrit ('Marque'+tab+AttributeByName ('IdMarque').AsDictioItem);
    Ecrit ('Modéle'+tab+AttributeByName ('IdModel').AsDictioItem);
    Ecrit ('Nom'+TAB+Nom_modele);
  end;
{$endif}
  inherited DoReport (Report); //passe objets suivts...
end;



class function TCustCtnHECOUT50.GetCtnClassID: string;
begin
     result:=TCustCtnHECOUT50_gui;
end;

function TCustCtnHECOUT50.GetInternalAsEdiXML: String;
begin
   //TODO : a compléter
end;


procedure TCustCtnHECOUT50.SetIdentObj(value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;



procedure TCustCtnHECOUT50.SetNom(value: AnsiString);
var
  i : integer;
begin
		 FNOM_MODELE := value;
     i:=dictionnaires.LibelleToID(idDic[diDicModeleOutil],cLangage,0,Fnom_modele,'');
     if  i>0   then
     fIdModele := i;
end;

//TODO
procedure TCustCtnHECOUT50.SetupChildCtnObject(Owner: TCtnObjectList);
begin
  inherited;
end;


class procedure TCustCtnHECOUT50.SetupFieldsProperties;
begin
	 with FieldInfoByName ('IdTypeOutil') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
		 Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Type de machine';
     EditMask := '';
     Visible := true;
		 Dictionary := diDicTypeEngin;
 //		 ChildLinkDictionary := 'IdModele';
		 ChildLinkDictionary := '';
     DisplayOrder := 1;
   end;
	 with FieldInfoByName ('IdtypeModele') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Type du modèle';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicModeleOutil;
		 ChildLinkDictionary := '';
     DisplayOrder := 2;
	 end;
	 with FieldInfoByName ('IdMarque') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Marque';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicMarqueOutil;
		 ChildLinkDictionary := 'idmodele';
	 end;
	 with FieldInfoByName ('IdModele') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Modèle';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicModeleOutil;
		 ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('Nom_Modele') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Nom modèle';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
		 Size := 60;
	 end;
	 with FieldInfoByName ('Internet') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 10;
		 DisplayLabel := 'Visible sur internet';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
end;

{*
---------------------------------------------------------------------------
		TCtnHECOUT50
---------------------------------------------------------------------------
*}

function TCtnHECOUT50.GetAliasDatabase: String;
begin
    Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECOUT50.GetChildCtnClass: TCtnClass;
begin
   Result := TCustCtnHECOUT50;
end;

function TCtnHECOUT50.GetTableName: String;
begin
  Result:='HECOUT50';
end;


procedure TCtnHECOUT50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
        CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDUT50.CreateWithDataset (self);
       CtnList.Ctndetail.CtnMasterfields := 'identobj;idobjloc;idobj:idmachine';
       CtnList.CtnDetail.LinkFieldbyName := true;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


{*
---------------------------------------------------------------------------
		TCustCtnHECDUT50
---------------------------------------------------------------------------
*}

constructor TCustCtnHECDUT50.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;

  KeyFieldCount := 4;
end;

//Todo : a compléter
procedure TCustCtnHECDUT50.DoReport(report: TComponent);
begin
  inherited;
end;

class function TCustCtnHECDUT50.GetCtnClassID: string;
begin
   result:=TCustCtnHECDUT50_gui;
end;

//TODO : à compléter
function TCustCtnHECDUT50.GetInternalAsEdiXML: String;
begin

end;

procedure TCustCtnHECDUT50.SetIdentObj(value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECDUT50.setIdMachine(const Value: LongInt);
begin
  if FIdMachine <> value then Modified := true;
  FIdMachine := Value;
end;

procedure TCustCtnHECDUT50.setIdObj(const Value: LongInt);
begin
  if FIdObj <> value then Modified := true;
  FIdObj := Value;
end;

procedure TCustCtnHECDUT50.setIdObjLoc(const Value: LongInt);
begin
  if FIdObjLoc <> value then Modified := true;
  FIdObjLoc := Value;
end;

function TCustCtnHECDUT50.GetTableName: String;
begin
   Result:='HECDUT50';
end;


class procedure TCustCtnHECDUT50.SetupFieldsProperties;
begin
  inherited;
	 with FieldInfoByName ('IdOptionMachine') do
	 begin
		 Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
		 DisplayLabel := 'Type Option Machine';
     EditMask := '';
     Visible := true;
		 Dictionary := diDicTypeOptionMachine;
		 ChildLinkDictionary :='IdOption';
	 end;
	 with FieldInfoByName ('IdOption') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Option Machine';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicOptionMachine;
		 ChildLinkDictionary := '';
		 ChildLinkUnit := 'IdUniteValeur';
	 end;
	 with FieldInfoByName ('Valeur') do   //Mis visible=False correspond au type de valeur Valeur_Double
   begin
     Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
     DisplayWidth := 20;
		 DisplayLabel := 'Valeur';
     EditMask := '';
		 Visible := False;
		 Dictionary := diDicVide;
     ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('Valeur_String') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 60;
		 DisplayLabel := 'Valeur';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
		 Size := 60;
	 end;
	 with FieldInfoByName ('IdTypeValeur') do
	 begin
		 Alignment := taLeftJustify;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 20;
		 DisplayLabel := 'Type de Valeur';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicFieldType;
		 ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('Valide') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Validité';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
	 end;
	 with FieldInfoByName ('IdUniteValeur') do
   begin
     Alignment := taLeftJustify;
		 ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
		 DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
	 end;

end;
procedure TCustCtnHECDUT50.AjouteOptionsMachineString (const value : AnsiString);
var
  Obj : TCustCtnHecDUT50;

begin
  inherited;
  if not Assigned (CtnParentList) then exit;
	Obj := CtnParentList.CreateAndAddCtnObject as TCustCtnHecDUT50;
  with Dictionnaires do
  begin
		try
			Obj.FIdOptionMachine := StrToInt(ExtractWord (2,value,[';']));
		except
		end;
		try
			Obj.FIdOption := StrToInt (ExtractWord (3,value,[';']));
		except
		end;
		try
			Obj.FValeur := StrToFloat(ExtractWord (4,Value,[';']));
		except
		end;
		try
			Obj.FValide := Boolean(StrToInt (ExtractWord (5,Value,[';'])));
    except
    end;
  end;
end;

{*
---------------------------------------------------------------------------
		TCtnHECDUT50
---------------------------------------------------------------------------
*}


function TCtnHECDUT50.GetAliasDatabase: String;
begin
     Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDUT50.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnHECDUT50;
end;

{*
---------------------------------------------------------------------------
		TMasterCtnHECOUT50
---------------------------------------------------------------------------
*}

constructor TMasterCtnHECOUT50.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
	KeyFieldCount := 2;
end;

procedure TMasterCtnHECOUT50.Doreport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHecLoc50 then
     CtnMasterSource.DoReport (Report);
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
    Ecrit ('Composantes Outils');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

class function TMasterCtnHECOUT50.GetCtnClassID: string;
begin
	 Result := TMasterCtnHECOUT50_gui;
end;

function TMasterCtnHECOUT50.GetInternalAsCSV: String;
begin
   //Todo compléter
end;

function TMasterCtnHECOUT50.GetInternalAsEdiXML: String;
begin
   //Todo compléter
end;

function TMasterCtnHECOUT50.getXslDefault: String;
begin
   result := '<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
             '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
             '<xsl:template match="/">' +
             '<div class="CtnInformation">' +
             '<h3>Ennemis</h3>'+
             '<table border="1" style="border-collapse:collapse;">' +
             '<xsl:for-each select="interchange/element_observe">' +
             '<tr>' +
             '<xsl:if test="position() mod 2 = 0">' +
             '<xsl:attribute name="class">even</xsl:attribute>' +
             '</xsl:if>' +
             '<xsl:if test="position() mod 2 = 1">' +
             '<xsl:attribute name="class">odd</xsl:attribute>' +
             '</xsl:if>' +
             '<td>' +
             '<xsl:value-of select="libelle"/>' +
             '</td>' +
             '<td>' +
             '<xsl:value-of select="valeur"/>' +
             '</td>' +
             '</tr>' +
             '</xsl:for-each>' +
             '</table>' +
             '</div>' +
             '</xsl:template>' +
             '</xsl:stylesheet>';
end;

procedure TMasterCtnHECOUT50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecOUT50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECOUT50.SetIdentObj(Value: AnsiString);
begin
	if FIdentObj <> value then Modified := true;
	FIdentObj := Value;
end;

class procedure TMasterCtnHECOUT50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := true;
   end;
   with FieldInfoByName (stIdObj) do
   begin
     Visible := true;
   end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECOUT50,TMasterCtnHECOUT50,TCtnHECDUT50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHECOUT50,TCustCtnHECOUT50,TCtnHECOUT50,TCustCtnHECDUT50,TCtnHECDUT50]);
  except
  end;


  RegisterInformationForm (IDInfoOutils,nil,tfGrand,'',TMasterCtnHecOUT50);
finalization
  UnRegisterInformationForm (IDInfoOutils);
end.
