{ 05/01/2012 23:53:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2012 23:23:54 (GMT+1:00) > [escriou2] checked in   }
{ 17/01/2011 23:08:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:24:57 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDegat_masterLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,Informations,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECDegat = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    procedure setIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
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
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    procedure Doreport (Report:TComponent); override;
  end;

  TCustCtnHECDegat_master = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FDateRealisation : TDate;
    FIdEchelleDegat : longint;
    FIdNatureDegat : longint;
    FValeurNote : longint;
    procedure setIdentObj(Value:AnsiString);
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
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdEchelleDegat : longint read FIdEchelleDegat write FIdEchelleDegat;
    Property IdNatureDegat : longint read FIdNatureDegat write FIdNatureDegat;
    Property ValeurNote : longint read FValeurNote write FValeurNote;

  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : LongInt read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _05_IdEchelleDegat : LongInt read FIdEchelleDegat write FIdEchelleDegat;
    Property _06_IdNatureDegat : Longint read FIdNatureDegat write FIdNatureDegat;
    Property _07_ValeurNote : longint read FValeurNote write FValeurNote;
  protected
  	function GetInternalAsEdiXML : String; override;
    function getXslDefault: String; override;
  public
    procedure Doreport (Report:TComponent); override;
  end;

  (* Classe composant *)
type
  TCtnHECDegat_master = class(TCustCtnHECDegat_master)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnLink (value : boolean); override;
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

  (* Classe composant *)
type
  TCtnHECDegat_master2 = class(TCtnHECDegat_master)
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
  end;

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes, CtnSysTools,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnHecLoc50Lib, CtnHecDegat_detailLib;


constructor TCustCtnHECDegat_master.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyfieldCount:=2;
end;

procedure TCustCtnHECDegat_master.setIdentObj(Value: AnsiString);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

class procedure TCustCtnHECDegat_master.SetupFieldsProperties;
begin
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taCenter;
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
   with FieldInfoByName ('IdEchelleDegat') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Echelle du dégat';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure ;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdNatureDegat') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nature du dégat';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEnnemi;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ValeurNote') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Note du dégat';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDegat_master.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECDegat_master.Doreport (Report:TComponent);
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

    Ecrit ('Date de réalisation'+Tab+DateToDateString (FDate,DateRealisation));
 //   Ecrit ('Stade betterave moyen'+Tab+IDToLibelle (IDDic[DiDicStadeBetterave],IdStade,''));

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
  end;
{$endif}
end;

class function TCustCtnHECDegat_master.GetCtnClassID: string;
begin
  result := '{C87BED08-09F8-4838-8488-5F9E537F74BC}';
end;

function TCustCtnHECDegat_master.GetInternalAsEdiXML: String;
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
              fIdElmObserve;
	end;
  result :=  TagStr('element_observe', result);
end;

function TCustCtnHECdegat_master.getXslDefault: String;
begin
  result :='<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
           '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
           '<xsl:template match="/">' +
           '<div class="CtnInformation">' +
           '<h3>Stade</h3>'+

           '</xsl:template>' +
           '</xsl:stylesheet>';
end;

function TCtnHECdegat_master.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDegat_master.getTableName: String;
begin
  result:='HECDEGAT_MASTER';
end;

function TCtnHECDegat_master.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDegat_master;
end;

procedure TCtnHecDegat_master.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDegat_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;



{ TCtnHECDegat_master2 }

constructor TCtnHECDegat_master2.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdobj;
  KeyFieldCount:=3;
end;


procedure TCtnHECDegat_master2.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
       CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDegat_detail.CreateWithDataset (self);
       //CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;IdObj:IdDegat';
       //CtnList.CtnDetail.LinkFieldbyName := true;
        CtnList.CtnDetail := TCtnHecDegat_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


constructor TMasterCtnHecDegat.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;


class function TMasterCtnHecDegat.GetCtnClassID: string;
begin
  Result := '';//TODO ctrl - alt - G?
end;

procedure TMasterCtnHecDegat.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDegat_master.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHecDegat.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;


procedure TMasterCtnHecDegat.Doreport(Report: TComponent);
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
    Ecrit ('Stades');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECDegat,TCtnHECDegat_master,TCtnHECDegat_master2]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECDegat,TCustCtnHECdegat_master,TCtnHECDegat_master,TCtnHECDegat_master2]);
  except
  end;

//  RegisterInformationForm (IDInfoDegat,nil,tfPetit,'',TCtnHECDegat_master);
//  RegisterInformationForm (IDInfoDegat,nil,tfPetit,'',TCtnHECDegat_master2);
  RegisterInformationForm (IDInfoDegat,nil,tfPetit,'',TMasterCtnHECDegat);
finalization
  UnRegisterInformationForm (IDInfoDegat);
end.
