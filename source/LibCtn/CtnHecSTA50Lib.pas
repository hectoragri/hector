{ 21/03/2016 21:46:44 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/02/2016 23:52:02 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/04/2014 09:45:26 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 27/04/2012 19:31:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/04/2012 23:52:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 22/03/2012 23:16:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:08:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:24:57 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecSTA50Lib;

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
  HeCtn,Informations,
  WPToolsInterface,ctnMasterHecSTA50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
{$ifndef android}
  TCustCtnHECSTA50 = class(TCustomCtnInformation)
{$else}
  TCustCtnHECSTA50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FDateRealisation : TDate;
    FIdStade : longint;//stade moyen
    FIdObjstade : Longint;//Stade précis se retrouve dans DTA. Ajt 2012.02.20
    FPopulation : Double;
    fIdUnitePopulation : LongInt;
    fDescription : String;
    procedure setIdentObj(Value:String);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
//    function GetTableName : AnsiString; override;
//    function GetAliasDatabase : AnsiString; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObjStade : longint read FIdObjStade write FIdObjStade;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdStade : longint read FIdStade write FIdStade;
    Property Population : double read fPopulation write fPopulation;
    Property IdUnitePopulation : longint read fIdUnitePopulation write fIdUnitePopulation;
    Property Description : String read FDescription write fDescription;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _03_IdObjStade : longint read FIdObjStade write FIdObjStade;
    Property _05_IdRecord : longint read FIdRecord write FIdRecord;
    Property _08_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _10_IdStade : longint read FIdStade write FIdStade;
    Property _20_Population : double read fPopulation write fPopulation;
    Property _30_IdUnitePopulation : longint read fIdUnitePopulation write fIdUnitePopulation;
    Property _32_Description : String read FDescription write fDescription;
  protected
{$ifndef android}
    function GetInternalAsEdiXML : String; override;
    function getXslDefault: String; override;
{$else}
{$endif}
  public
    procedure Doreport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECSTA50 = class(TCustCtnHECSTA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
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
{$ifndef android}
  CtnDBTools,
  CtnSysTools,
{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnHecDTa50Lib;


constructor TCustCtnHECSTA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := 'idobjstade';
  KeyfieldCount:=3;
  SQLOrderByStatement := ' daterealisation ';
  //KeyfieldCount:=3; //Ajt 2012.02.21 à activer Ajout d'un champ clé étrangère vers DTA
end;

procedure TCustCtnHECSTA50.setIdentObj(Value: String);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

class procedure TCustCtnHECSTA50.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date Réalisation ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
       with FieldInfoByName ('IdStade') do
       begin
         Alignment := taLeftJustify;
         ReadOnly := false;
         Required := false;
         DisplayWidth := 30;
         DisplayLabel := 'Stade Moyen';
         EditMask := '';
         Visible := true;
         Dictionary := diDicStadeBetterave;
         ChildLinkDictionary := '';
         DisplayFormat := '';
         EditFormat := '';
       end; //Ajt 20.02.2012
       with FieldInfoByName ('IdObjStade') do
       begin
         Alignment := taLeftJustify;
         ReadOnly := false;
         Required := false;
         DisplayWidth := 0;
         DisplayLabel := '';// 'Stade Précis';
         EditMask := '';
         Visible := false;
         Dictionary := diDicVide;//diDicStadeBetterave;
         ChildLinkDictionary := '';
         DisplayFormat := '';
         EditFormat := '';
       end; //Fin ajt 20.02.2012
       with FieldInfoByName ('IdUnitePopulation') do
       begin
         Alignment := taLeftJustify;
         ReadOnly := false;
         Required := false;
         DisplayWidth := 30;
         DisplayLabel := 'Unité population';
         EditMask := '';
         Visible := true;
         Dictionary := diDicUniteMesure;
         ChildLinkDictionary := '';
         DisplayFormat := '';
         EditFormat := '';
       end;
       with FieldInfoByName ('Description') do
       begin
         Alignment := taLeftJustify;
         ReadOnly := false;
         Required := false;
         DisplayWidth := 100;
         DisplayLabel := 'Description';
         EditMask := '';
         Visible := true;
         Dictionary := diDicVide;
         ChildLinkDictionary := '';
         DisplayFormat := '';
         EditFormat := '';
         Size := 100;
       end;
       with FieldInfoByName ('Population') do
       begin
         Alignment := taLeftJustify;
         ReadOnly := false;
         Required := false;
         DisplayWidth := 30;
         DisplayLabel := 'Population';
         EditMask := '';
         Visible := true;
         Dictionary := diDicUniteMesure;
         ChildLinkDictionary := '';
         DisplayFormat := '';
         EditFormat := '';
         Precision := 4;
       end;
end;

procedure TCustCtnHECSTA50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObjStade := Owner.CreateNewIdObject(nil);
end;




procedure TCustCtnHECSTA50.Doreport (Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoadResult then exit;

 // if Assigned (CtnMasterSource) then  //désactivation 04.06.2012
 // CtnMasterSource.Doreport(Report);  //ctnMaster lui-même attaché au loc : "stack overflow"

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (7,TkLeft);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Date de réalisation'+Tab+DateToDateString (FDate,DateRealisation));
    Ecrit ('Stade betterave moyen'+Tab+IDToLibelle (IDDic[DiDicStadeBetterave],IdStade,''));
    Ecrit ('Population moyenne'+Tab+ValeurForm(0,Population)+tab+IDToLibelle (IDDic[diDicUniteMesure],IdUnitePopulation,''));

    SAUTLIGNE;

    EcritBordure  (80);
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit ('Effectif'+Tab+'Stade');
    if Assigned (CtnList) then
    CtnList.DoReport (Report);
    Tabulation := TTabCollection.Create;
    EcritTabulation (Tabulation);

    EcritBordure  (80);

    SAUTLIGNE;
    EcritBordure (80);
    SAUTLIGNE;
    SAUTLIGNE;
    ClearTabulation;  //Ajt 04.06.2012
  end;
{$endif}
    //Tabulation.Free;  //Ajt 04.06.2012    sert à rien
    //Tabulation:=NIL;  //Ajt 04.06.2012
end;

class function TCustCtnHECSTA50.GetCtnClassID: string;
begin
  result := '{7403ED31-8DA6-4C08-92A0-61D8B0AB14FD}';
end;

{$ifndef android}
function TCustCtnHECSTA50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :String;

begin
	result := '';
  result := tagStr('date',AttributeByName('DATEREALISATION').AsString );
  Attr := attributeByName('idStade');
  if attr.AsDictioItem <> '*' then
	begin
    fIdElmObserve := TagStr('id_element_observe', Attr.AsString);
    fLibCourt := TagStr('libelle_court','stade moyen');
    result := TagStr('dateRealisation',AttributeByName('dateRealisation').AsString)+
              fLibCourt +
              TagStr('valeur', AttributeByName('idStade').AsDictioItem)+
              TagStr('valeur', AttributeByName('Population').AsString)+
              TagStr('valeur', AttributeByName('idUnitePopulation').AsDictioItem)+
              fIdElmObserve;
	end;
  result :=  TagStr('element_observe', result);
end;

function TCustCtnHECSTA50.getXslDefault: String;
begin
  result :='<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
           '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
           '<xsl:template match="/">' +
           '<div class="CtnInformation">' +
           '<h3>Stade</h3>'+
           '<h3>Population</h3>'+
           '<h3>Unité population</h3>'+
           '</xsl:template>' +
           '</xsl:stylesheet>';
end;
{$endif}

function TCtnHECSTA50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSTA50.getTableName: String;
begin
  result:='HECSTA50';
end;

function TCtnHECSTA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSTA50;
end;

procedure TCustCtnHecSTA50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDTa50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSTA50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECSTA50,TCtnHECSTA50]);
  except
  end;

//  RegisterInformationForm (IDInfoStadeDeveloppement,nil,tfPetit,'',TCtnHecSta50);
finalization
//  UnRegisterInformationForm (IDInfoStadeDeveloppement);
end.
