{ 13/01/2015 00:25:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/01/2015 00:07:38 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 22/06/2012 00:52:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:53:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecSol50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,Informations,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECSOL50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FIdOrdre : longint;
    FDateRealisation : TDate;
    FIdTypeOperation : longint;
    FIdTypeMateriel : longint;
    FMateriel : AnsiString;
    FLargeur : Double;
    FProfondeur : Double;
    FNbElements : Double;
    FVitesse : Double;
    FIdHumidite : longint;
    fIdLocalisation : longint;
    fIdGuidage : longint;
		FIdMarque  : LongInt;
		FIdModele  : LongInt;
    procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdTypeOperation : longint read FIdTypeOperation write FIdTypeOperation;
    Property IdTypeMateriel : longint read FIdTypeMateriel write FIdTypeMateriel;
    Property Materiel : AnsiString read FMateriel write FMateriel;
    Property Largeur : Double read FLargeur write FLargeur;
    Property Profondeur : Double read FProfondeur write FProfondeur;
    Property NbElements : Double read FNbElements write FNbElements;
    Property Vitesse : Double read FVitesse write FVitesse;
    Property IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property IdLocalisation : longint read FIdLocalisation write FIdLocalisation;
    property Idguidage : longint read fIdGuidage write fIdguidage;
		Property IdMarque  : LongInt read FIdMarque write FIdMarque;
		Property IdModele  : LongInt read FIdModele write FIdModele;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _06_IdTypeOperation : longint read FIdTypeOperation write FIdTypeOperation;
    Property _07_IdTypeMateriel : longint read FIdTypeMateriel write FIdTypeMateriel;
    Property _08_Materiel : AnsiString read FMateriel write FMateriel;
    Property _09_Largeur : Double read FLargeur write FLargeur;
    Property _10_Profondeur : Double read FProfondeur write FProfondeur;
    Property _11_NbElements : Double read FNbElements write FNbElements;
    Property _12_Vitesse : Double read FVitesse write FVitesse;
    Property _13_IdHumidite : longint read FIdHumidite write FIdHumidite;
    Property _20_IdLocalisation : longint read FIdLocalisation write FIdLocalisation;
    property _40_Idguidage : longint read fIdGuidage write fIdguidage;
		Property _50_IdMarque  : LongInt read FIdMarque write FIdMarque;
		Property _60_IdModele  : LongInt read FIdModele write FIdModele;
   public
    //function getXslDefault: AnsiString; override;
    procedure DoReport(report:TComponent);  Override;
    procedure Store; override;
    procedure Suppress; override;
  end;


  (* Classe composant *)
type
  TCtnHECSOL50 = class(TCustCtnHECSOL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTablename : String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools,CtnHecCal50Lib;

constructor TCustCtnHECSOL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := 'DateRealisation DESC';
  keyFieldCount := 3;
end;

procedure TCustCtnHECSOL50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECSOL50.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Date réalisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdTypeOperation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Opération';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeTravailSol; //56
     ChildLinkDictionary := 'IdTypeMateriel';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeMateriel') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Outils Travail du Sol';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsTravailSol;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Materiel') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description matériel';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('Largeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 8;
     DisplayLabel := 'Largeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Profondeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Profondeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NbElements') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Nb. éléments';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Vitesse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Vitesse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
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
   with FieldInfoByName ('Idlocalisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Localisation intervention';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLocalisationIntervention;
     ChildLinkDictionary := '';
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
		 ChildLinkDictionary := 'IdModele';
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
end;

procedure TCustCtnHECSOL50.Store;
var
  storeCal : Boolean;

begin
  storeCal := Modified;
  inherited Store;
  if storeCal then
     AddDateCalendrier (IdentObj,IdTravailDuSol,idBetteraveSucriere,IDinfoTravailSol,
                          idSourceLOC,self.IdRecord,
                          DateRealisation,DateRealisation,
                          AttributeByName('idtypeoperation').AsDictioItem);
end;

procedure TCustCtnHECSOL50.Suppress;
begin
  SuppressDateCalendrier (IdentObj,IdTravailDuSol,idBetteraveSucriere,IDinfoTravailSol,idSourceLOC,self.IdRecord);
  inherited Suppress;
end;

procedure TCustCtnHECSOL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject (nil);
end;


procedure TCustCtnHECSOL50.DoReport(report:TComponent);
begin
  with Report as TAfficheur do
  begin
    Ecrit (
    DateToStr (DateRealisation)+tab+
    AttributeByName ('IdTypeOperation').AsDictioItem+TAB+
    AttributeByName ('IdtypeMateriel').AsDictioItem+tab+
    AttributeByName ('IdMarque').AsDictioItem+tab+
    AttributeByName ('IdModele').AsDictioItem+tab+
    Materiel+tab+
    AttributeByName ('IdHumidite').AsDictioItem+tab+
    AttributeByName ('Idlocalisation').AsDictioItem+tab+
    AttributeByName ('IdGuidage').AsDictioItem
    );
    inherited DoReport (report);
   // EcritBordure (80);
  end;

  if LoadResult then
     with Report do
     begin
      (* if Texte <> 0 then
          begin
            Ecrit ('');
            Ecrit (' Description tracteur et organes d''adhérences ');
            EcritBordure (65);
            EcritTexteHandle (@Texte,@Attribut);
            Ecrit ('');
          end; *)

     //  EcritBordure (80);
     //  Ecrit ('');
     end;
end;

class function TCustCtnHECSOL50.GetCtnClassID: string;
begin
  Result := '{4500170F-CA3B-410E-92D5-DE109A8CD81B}';
end;

(*
function TCustCtnHECSOL50.getXslDefault: AnsiString;
begin
	result := '';
  result := result +'<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
                    '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
                     '<xsl:template match="/">' +
                     '<div class="CtnInformation">' +
                     '<h3>Semis</h3>'+
                     '<table>' +
                      '<xsl:for-each select="interchange/intrant">' +
                      	'<tr>' +
				              		'<td>'+UTF8Encode('Réalisé le:')+'</td>' +
                          '<td><xsl:value-of select="dateSemis"/></td>' +
                        '</tr>' +
                      	'<tr>' +
				              		'<td><xsl:value-of select="type_intrant"/>:</td>'+
                          '<td><xsl:value-of select="nom_intrant"/></td>' +
                        '</tr>' +
	              			'</xsl:for-each>'+
                     '</table>'+
                     '</div>' +
                     '</xsl:template>'+
                     '</xsl:stylesheet>';
end;
*)

function TCtnHECSOL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSOL50;
end;

function TCtnHECSOL50.getTableName: String;
begin
  Result:='HECSOL50';
end;

function TCtnHECSOL50.getaliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSOL50]);
end;



Initialization
  try
    RegisterClasses([TCustCtnHECSOL50,TCtnHECSOL50]);
  except
  end;

end.
