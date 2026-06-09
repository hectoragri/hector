{ 15/06/2012 23:05:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2012 22:37:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/05/2012 23:28:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/04/2012 20:46:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/04/2012 20:39:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/04/2012 20:26:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecPre50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPRE50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj    : Longint;
    FIdRecord : longint;
    FDateDerniereBett : TDate;
    FAnnee : AnsiString;
    fDateSemis : TDate;
    fDateRecolte : TDate;
    FIdAntePrecedent : longint;
//    FAntePrecedent : AnsiString;
    FIdPrecedent : longint;
//    FPrecedent : AnsiString;
    FRendPrecedent : Double;
    FFumNPrecedent : word;
    FIdPailleEnfouie : longint;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    property IdObj:Longint read FidObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateDerniereBett : TDate read FDateDerniereBett write FDateDerniereBett;
    Property Annee : AnsiString read FAnnee write FAnnee;
    Property Datesemis : TDate read FDateSemis write FDateSemis;
    Property DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property IdAntePrecedent : longint read FIdAntePrecedent write FIdAntePrecedent;
//    Property AntePrecedent : AnsiString read FAntePrecedent write FAntePrecedent;
    Property IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
//    Property Precedent : AnsiString read FPrecedent write FPrecedent;
    Property RendPrecedent : Double read FRendPrecedent write FRendPrecedent;
    Property FumNPrecedent : word read FFumNPrecedent write FFumNPrecedent;
    Property IdPailleEnfouie : longint read FIdPailleEnfouie write FIdPailleEnfouie;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : Longint Read FidObj write FidObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_Annee : AnsiString read FAnnee write FAnnee;
    Property _07_IdPrecedent : longint read FIdPrecedent write FIdPrecedent;
    Property _10_Datesemis : TDate read FDateSemis write FDateSemis;
    Property _15_DateRecolte : TDate read FDateRecolte write FDateRecolte;
    Property _19_RendPrecedent : Double read FRendPrecedent write FRendPrecedent;
    Property _20_FumNPrecedent : word read FFumNPrecedent write FFumNPrecedent;
    Property _21_IdPailleEnfouie : longint read FIdPailleEnfouie write FIdPailleEnfouie;
    Property _30_DateDerniereBett : TDate read FDateDerniereBett write FDateDerniereBett;
    Property _36_IdAntePrecedent : longint read FIdAntePrecedent write FIdAntePrecedent;
//    Property _06_AntePrecedent : AnsiString read FAntePrecedent write FAntePrecedent;
//    Property _08_Precedent : AnsiString read FPrecedent write FPrecedent;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECPRE50 = class(TCustCtnHECPRE50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName: String; override;
    function GetAliasDatabase: String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


    //Ajt demande #719 - 254.04.2012
type
   TMasterCtnHecPRE50 = class(TCustomCtnInformation)
   private
     FIdentObj : AnsiString;
     FIdObjLoc : longint;
     Procedure SetIdentObj(Value:AnsiString);
   protected
      procedure SetCreateCtnLink (value : boolean); override;
      class function GetCtnClassID : string; override;
      function GetInternalAsEdiXML : String; override;
      function GetInternalAsCSV : String; override;
   public
      constructor Create (AOwner : TComponent); override;
      class procedure SetupFieldsProperties; override;
      Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
      Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
      function getXslDefault: String; override;
      Procedure Doreport(Report:TComponent); Override;
   published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   end;



procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnSysTools,CtnHECLOC50Lib;

constructor TCustCtnHECPRE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  {$ifdef hectorlib}
  KeyFieldcount := 2 ;//23.05.2012
  {$else}
  KeyFieldcount := 3 ;//23.05.2012
  {$endif}
end;

procedure TCustCtnHECPRE50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECPRE50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DateDerniereBett') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date dernière Betterave';
     EditMask := '';
     Visible := true;
{$ifdef Hectorlib}
     Dictionary := diDicVide;
{$else}
     Dictionary := diDicListeAnnee;
{$endif}
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('DateSemis') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date semis précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'mm/yyyy';
   end;
   with FieldInfoByName ('DateRecolte') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date récolte précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année de culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('IdAntePrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Anté Précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;

   with FieldInfoByName ('IdPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Précédent';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;

   with FieldInfoByName ('RendPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Rendt. Précéd.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('FumNPrecedent') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Fum. N Précéd.';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdPailleEnfouie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Paille enfouie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOuiNonParfois;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECPRE50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject (nil);
end;

procedure TCustCtnHECPRE50.DoReport (Report : TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;

  if CtnMasterSource is TCustCtnHecLoc50 then
     CtnMasterSource.DoReport (Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Année des derniéres betteraves'+Tab+DateToDateString ('yyyy',DateDerniereBett));
//    Ecrit ('Anté-précédent'+Tab+IdToLibelle (IdDic[diDicCulture],IdAntePrecedent,Self.AliasDatabase));
    Ecrit ('Anté-précédent'+Tab+AttributeByName ('IdAntePrecedent').AsDictioItem);
//    Ecrit ('Précédent'+Tab+IdToLibelle (idDic[diDicCulture],IdPrecedent,Self.AliasDatabase));
    Ecrit ('Précédent'+Tab+AttributeByName ('IdPrecedent').AsDictioItem);
    Ecrit ('Rendement du Précédent'+Tab+ValeurForm (1,RendPrecedent));
    Ecrit ('Fumure azotée du précédent'+Tab+ValeurForm (0,FumNPrecedent));
//    Ecrit ('Paille enfouie'+Tab+IdToLibelle (idDic[diDicOuiNonPArfois],IdPailleEnfouie,Self.AliasDatabase));
    Ecrit ('Paille enfouie'+Tab+AttributeByName ('IdPailleEnfouie').AsDictioItem);

    EcritBordure (80);
    ClearTabulation;
    SAUTLIGNE;
  end;
{$endif}
end;

class function TCustCtnHECPRE50.GetCtnClassID: string;
begin
  Result := '{DFDDA457-4F27-4812-881C-BFE7138AF798}';
end;

function TCtnHECPRE50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECPRE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPRE50;
end;

function TCtnHECPRE50.GetTableName: String;
begin
  Result:='HECPRE50';
end;


{ TMasterCtnHecPRE50 }

constructor TMasterCtnHecPRE50.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;



class function TMasterCtnHecPRE50.GetCtnClassID: string;
begin
  Result := '{0BBAFC91-0556-4359-AEB8-82350E8E9B1E}';//  /TODO ctrl - alt - G?
end;

function TMasterCtnHecPRE50.GetInternalAsCSV: String;
var
  i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;

function TMasterCtnHecPRE50.GetInternalAsEdiXML: String;
begin
	result := '';
end;

procedure TMasterCtnHecPRE50.Doreport(Report: TComponent);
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
    Ecrit ('Précédents culturaux');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;


function TMasterCtnHecPRE50.getXslDefault: String;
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


//24.04.2012 #719
procedure TMasterCtnHecPRE50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPRE50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHecPRE50.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;

class procedure TMasterCtnHecPRE50.SetupFieldsProperties;
begin
  // inherited;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPRE50,TMasterCtnHecPRE50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECPRE50,TCtnHECPRE50,TMasterCtnHecPRE50]);
  except
  end;
  //A vérifier. question faut il laisser les 2
//  RegisterInformationForm (IDInfoPrecedent,nil,tfPetit,'',TCtnHecPRE50);
  RegisterInformationForm (IDInfoPrecedent,nil,tfGrand,'',TMasterCtnHecPRE50);
finalization
  UnRegisterInformationForm (IDInfoPrecedent);

end.
