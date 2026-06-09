{ 14/05/2013 20:24:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 15/07/2012 23:15:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2012 23:21:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/06/2012 00:52:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/06/2012 22:10:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2012 22:38:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/05/2012 20:45:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:00 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/05/2005 13:46:14 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecSmi50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  WPToolsInterface,Constantes,Informations,
  Graphics, Controls, Forms, Dialogs,
  HeCtn, CtnHecSem50Lib;

const
  TCustCtnHECSMI50_gui = '{5B44C26D-1F94-4B09-90AD-5D36B1102436}';
  TMasterCtnHECSMI50_gui = '{DA54BEC6-D8DF-4C59-B341-9CEBB601AAF1}';
   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECSMI50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj    : longint; //23.05.2012 - pour ajout d'un masterSMI
    FIdRecord : longint;
    FDateRealisation : TDate;
    FIdHumidite : longint;
    FIdEtatsurface : longint;
    FIdEtatProfil : longint;
    FIdSemoir : longint;
    FIdOrigineSemoir : longint;
    FNombreRangs : Double;
    FProfondeurSemis : Double;
    FEcartement : Double;
    FEspacement : Double;
    FAzotelocalise : Boolean;
    FIdAzotelocalise : longint;
    FMicroGranulateur : Boolean;
    FIdMicrogranulateur : longint;
    fSurface : double;
    fIdUniteSurface : longint;
    FAnneeSemoir : longint;
    fIdguidage : integer;
    procedure SetIdentObj (value : AnsiString);
  protected
    function GetInternalAsEdiXML : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property IdEtatsurface : longint read FIdEtatsurface write FIdEtatsurface;
    Property IdEtatProfil : longint read FIdEtatProfil write FIdEtatProfil;
    Property IdSemoir : longint read FIdSemoir write FIdSemoir;
    Property IdOrigineSemoir : longint read FIdOrigineSemoir write FIdOrigineSemoir;
    Property NombreRangs : Double read FNombreRangs write FNombreRangs;
    Property ProfondeurSemis : Double read FProfondeurSemis write FProfondeurSemis;
    Property Ecartement : Double read FEcartement write FEcartement;
    Property Espacement : Double read FEspacement write FEspacement;
    Property Azotelocalise : Boolean read FAzotelocalise write FAzotelocalise;
    Property IdAzotelocalise : longint read FIdAzotelocalise write FIdAzotelocalise;
    Property MicroGranulateur : Boolean read FMicroGranulateur write FMicroGranulateur;
    Property IdMicrogranulateur : longint read FIdMicrogranulateur write FIdMicrogranulateur;
    Property IdUniteSurface : longint read FIdUniteSurface write FIdUniteSurface;
    Property Surface : Double read FSurface write FSurface;
    Property AnneeSemoir : longint read FanneeSemoir write FAnneeSemoir;
    property Idguidage : integer read fIdGuidage write fIdguidage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _05_IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property _06_IdEtatsurface : longint read FIdEtatsurface write FIdEtatsurface;
    Property _07_IdEtatProfil : longint read FIdEtatProfil write FIdEtatProfil;
    Property _08_IdSemoir : longint read FIdSemoir write FIdSemoir;
    Property _09_IdOrigineSemoir : longint read FIdOrigineSemoir write FIdOrigineSemoir;
    Property _10_NombreRangs : Double read FNombreRangs write FNombreRangs;
    Property _11_ProfondeurSemis : Double read FProfondeurSemis write FProfondeurSemis;
    Property _12_Ecartement : Double read FEcartement write FEcartement;
    Property _13_Espacement : Double read FEspacement write FEspacement;
    Property _14_Azotelocalise : Boolean read FAzotelocalise write FAzotelocalise;
    Property _15_IdAzotelocalise : longint read FIdAzotelocalise write FIdAzotelocalise;
    Property _16_MicroGranulateur : Boolean read FMicroGranulateur write FMicroGranulateur;
    Property _17_IdMicrogranulateur : longint read FIdMicrogranulateur write FIdMicrogranulateur;
    Property _24_IdUnite : longint read FIdUniteSurface write FIdUniteSurface;
    Property _26_Surface : Double read FSurface write FSurface;
    Property _30_AnneeSemoir : longint read FanneeSemoir write FAnneeSemoir;
    property _40_Idguidage : integer read fIdGuidage write fIdguidage;
  public
    Procedure DoReport(report:TComponent); override;
    function getXslDefault: String; override;
  end;


  (* Classe composant *)
type
  TCtnHECSMI50 = class(TCustCtnHECSMI50)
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

  //22.05.2012 - dans le cadre de Questor.
  TMasterCtnHECSMI50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetInternalAsEdiXML : String; override;
    function GetInternalAsCSV : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  Public
    function getXslDefault: String; override;
    Procedure Doreport(Report:TComponent); Override;
  end;


procedure Register;

implementation

uses
  Ctnconsts,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnDBTools,Dictios,IDDictios,CtnHECLOC50Lib;

constructor TCustCtnHECSMI50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
{$ifdef hectorlib}
  KeyFieldcount := 2 ;//23.05.2012
{$else}
  KeyFieldcount := 3 ;//23.05.2012
{$endif}
end;

procedure TCustCtnHECSMI50.SetIdentobj (value : AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class function TCustCtnHECSMI50.GetCtnClassID: string;
begin
  Result := TCustCtnHECSMI50_gui;
end;

function TCustCtnHECSMI50.GetInternalAsEdiXML : String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
  aSem: TCtnHecSem50;
  sNomVariete: AnsiString;


begin
	result := '';
(*
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if CompareText(attr.Name,'Ecartement')=0 then
    begin
      result := result + TagStr('ecartement', Attr.AsString);
      //specific := true;
    end;
    if CompareText(attr.Name ,'ProfondeurSemis')=0 then
    begin
      result := result + TagStr('profondeursemis', Attr.AsString);
    end;
//    if not specific then
//	    Result := Result + TagStr (Attr.FieldInfo.FieldName, Attr.AsString);
  end;
*)

  result := result + TagStr('ecartement',self.AttributeByName ('ecartement').AsString);
  result := result + TagStr('profondeursemis' ,self.AttributeByName ('profondeursemis').AsString);

// non !!! pas correct : l'appel à l'objet sem doit être automatique
// probleme: liaison est décrite par vigibet_view.asp
// solution: liaison décrite ailleurs: fichier configuration XML?
  sNomVariete := '';
  aSem := TCtnHecSem50.create(nil);
	try
  	aSem.CtnSession := self.CtnSession;
    aSem.CreateDataset := true;
    aSem.IdentObj := self.IdentObj;
    aSem.IdObjLoc := self.IdObjLoc;
    aSem.IdObj := self.IdObj;
	  if aSem.Locate('identObj;idObjLoc;idobj;') then
    	sNomVariete := aSem.AttributeByName('nom').asString;
    if sNomVariete = '' then
	   	sNomVariete := 'non renseignée';
    result := TagStr('intrant', TagStr('type_intrant',UTF8Encode('Variété'))
    														+TagStr('nom_intrant',UTF8Encode(sNomVariete))
                                +TagStr('dateSemis', UTF8Encode(self.AttributeByName('dateRealisation').AsString)));
    result := TagStr('type_intervention', 'Semis')+result;
	finally
    aSem.free;
	end;
end;

//TODO: sortir une version par défaut
function TCustCtnHECSMI50.getXslDefault: String;
begin
  result := '<?xml version="1.0" encoding="UTF-8"?>' +
            '<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">' +
            //'<xsl:import href="libCtn.xsl"/>' +
            '<xsl:output method="text" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/>' +
            '<xsl:template match="/interchange" name="main">' +
            '<xsl:for-each select="ctnobject[@type=''TCtnHECSMI50'']">' +
            '<h1>Info semis</h1>' +
            '<table><tr>' +
            '			<xsl:for-each select="ctnnodes/ctnobject[@type=''TCtnHECSEM50'']">' +
            '				<td><xsl:text>variété:</xsl:text></td>' +
            '				<td><xsl:value-of select="field[@name=''NOM'']/@dicValue"></xsl:value-of></td>' +
            '			</xsl:for-each>' +
            '			</tr>' +
            '		</table>' +
            '		</xsl:for-each>' +
            '	</xsl:template>' +
            '</xsl:stylesheet>';
end;

class procedure TCustCtnHECSMI50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date réalisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdHumidite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Humidité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicHumidite;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEtatsurface') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Etat surface';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEtatSurface;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEtatProfil') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Etat profil';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEtatProfil;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdSemoir') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Semoir';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsSemisBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdOrigineSemoir') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Origine semoir';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrigineMateriel;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('anneesemoir') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année achat semoir';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('NombreRangs') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Nombre de rangs';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ProfondeurSemis') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Profondeur semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Ecartement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Ecartement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Espacement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Espacement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;

   with FieldInfoByName ('Azotelocalise') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Azote localisé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide; //didicOuinon?
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;

   with FieldInfoByName ('IdAzotelocalise') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Forme Azote localisé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEngraischimique;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('MicroGranulateur') do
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
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdMicrogranulateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Microgranulateur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsMicrogranulateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité surface semée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrigineMateriel;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('surface') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Surface semée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Idguidage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Guidage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicGuidageTravail;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECSMI50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

Procedure TCustCtnHECSMI50.DoReport(report:TComponent);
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
		Ecrit ('Information Semis');
		Ecrit ('Date réalisation'+tab+DateToDateString (FDate,DateRealisation));
		Ecrit ('Humidité'+tab+AttributeByName ('IdHumidite').AsDictioItem);
    Ecrit ('Etat de surface du sol'+tab+AttributeByName ('IdEtatSurface').AsDictioItem);
		Ecrit ('Etat profil'+tab+AttributeByName ('IdEtatProfil').AsDictioItem);
		Ecrit ('Semoir'+tab+AttributeByName ('IdSemoir').AsDictioItem);
		Ecrit ('Nombre de rangs'+tab+AttributeByName ('NombreRangs').AsDictioItem);
		Ecrit ('Profondeur du semis'+tab+AttributeByName ('ProfondeurSemis').AsDictioItem);
		Ecrit ('Ecartement entre rang'+tab+AttributeByName ('Ecartement').AsDictioItem);
		Ecrit ('Espacement du semis'+tab+AttributeByName ('Espacement').AsDictioItem);
		Ecrit ('Origine du Semoir'+tab+AttributeByName ('IdOrigineSemoir').AsDictioItem);
		if AzoteLocalise then
			 Ecrit ('Localisateur azote'+tab+AttributeByName ('IdAzotelocalise').AsDictioItem);
		if MicroGranulateur then
       Ecrit ('Microgranulateur'+tab+AttributeByName ('IdMicrogranulateur').AsDictioItem);
	end;
{$endif}
  inherited DoReport (Report); //passe objets suivts...
end;

function TCtnHecSMI50.GetTableName : String;
begin
  Result := 'HECSMI50';
end;

function TCtnHECSMI50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSMI50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSMI50;
end;

(*============================================================================
	===============        TMasterCtnHecSMI50          =========================
  ===========================================================================*)

constructor TMasterCtnHECSMI50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECSMI50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECSMI50.SetupFieldsProperties;
begin
end;

procedure TMasterCtnHECSMI50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSMI50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECSMI50.Doreport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHecLoc50 then
     CtnMasterSource.DoReport (Report);
end;

function TMasterCtnHECSMI50.GetInternalAsEdiXML : String;
begin
	result := '';
end;

function TMasterCtnHECSMI50.getXslDefault: String;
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


class function TMasterCtnHECSMI50.GetCtnClassID: string;
begin
   Result := '{DA54BEC6-D8DF-4C59-B341-9CEBB601AAF1}'; //Nouveau ID créé ctrl-alt-G
end;

function TMasterCtnHECSMI50.GetInternalAsCSV : String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;




procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSMI50]);
  RegisterComponents(stHeobject,[TMasterCtnHECSMI50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECSMI50,TCtnHECSMI50,TMasterCtnHECSMI50]);
  except
  end;
	RegisterInformationForm (IDInfoSemis2,nil,tfPetit,'',TMasterCtnHecSMI50); //N.B. : Form info Hector.
  RegisterInformationForm (IDInfoSemis,nil,tfPetit,'',TCtnHecSMI50); //N.B. : Form info Hector.
finalization
  UnRegisterInformationForm (IDInfoSemis);
end.
