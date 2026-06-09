{ 08/05/2018 22:32:29 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/04/2012 19:34:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/04/2012 23:52:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:13:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 19:02:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:24:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDta50Lib;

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
  Informations,HeCtn,
  WPToolsInterface;


type
{$ifndef android}
  TMasterCtnHecDTA50 = class(TCustomCtnInformation)
{$else}
  TMasterCtnHecDTA50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdObjStade : longint;
    Procedure SetIdentObj(Value:String);
  protected
    { Déclarations protégées }
     procedure SetCreateCtnLink (value : boolean); override;
     class function GetCtnClassID : string; override;
{$ifndef android}
     function GetInternalAsEdiXML : String; override;
     function GetInternalAsCSV : String; override;
{$else}
{$endif}
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObjStade : longint read FIdObjStade write FIdObjStade;
    //-------------------------------------------------------------
{$ifndef android}
    function getXslDefault: String; override;
{$else}
{$endif}
    Procedure Doreport(Report:TComponent); Override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _10_IdObjStade : longint read FIdObjstade write FIdObjstade;
  end;

   (* Classe ancêtre utilisée comme classe détail*)
type
{$ifndef android}
  TCustCtnHECDTA50 = class(TCustomCtnInformation)
{$else}
  TCustCtnHECDTA50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdObjStade : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FEffectif : double;
    FIdStade : longint;
    Procedure SetIdentObj(Value:String);
  protected
    class function GetCtnClassID : string; override;
    function GetTableName:String; override;
    function GetAliasDatabase:String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObjStade : longint read FIdObjStade write FIdObjStade;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property Effectif : double read FEffectif write FEffectif;
    Property IdStade : longint read FIdStade write FIdStade;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _10_IdObjStade : longint read FIdObjstade write FIdObjstade;
    Property _20_IdObj : word read FIdObj write FIdObj;
    Property _30_IdRecord : longint read FIdRecord write FIdRecord;
    Property _40_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _50_Effectif : double read FEffectif write FEffectif;
    Property _60_IdStade : longint read FIdstade write FIdstade;
  protected
{$ifndef android}
    function GetInternalAsEdiXML : String; override;
{$else}
{$endif}
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDTA50 = class(TCustCtnHECDTA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  CtnConsts,
{$ifndef android}
  CtnDBTools,
  CtnSysTools,
{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,Dictios,
  Constantes,
  CtnHECLOC50Lib;

{ TMasterCtnHecSTA50 }

constructor TMasterCtnHecDTA50.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3; //IdentObj,IdObjLoc,IdObjStade
end;


class function TMasterCtnHecDTA50.GetCtnClassID: string;
begin
  Result := '{7210C9E6-1E50-4DFF-90CA-8CF1276D38D9}';
end;

{$ifndef android}
function TMasterCtnHecDTA50.GetInternalAsCSV: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;



function TMasterCtnHecDTA50.GetInternalAsEdiXML: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
  for I := 0 to self.AttributesCount-1 do
  begin
  	if self.Attributes[i].Name = 'DateRealisation' then
    begin
      result := result + tagStr('date', self.Attributes[i].AsString);
      specific := true;
    end;

    if not specific then
    Result := Result + TagStr (Attributes[i].FieldInfo.FieldName, Attributes[I].AsString);
  end;
end;
{$endif}



procedure TMasterCtnHecDTA50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDTA50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;



procedure TMasterCtnHecDTA50.SetIdentObj(Value: String);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;

//------------------------------------------------------------------------------
{$ifndef android}

function TMasterCtnHecDTA50.getXslDefault: String;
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
{$endif}

procedure TMasterCtnHecDTA50.Doreport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  if CtnmasterSource <> nil then
     if CtnMasterSource is TCustCtnHecLoc50 then
     CtnMasterSource.DoReport (Report);
  with Report as TAfficheur,Dictionnaires do
  begin
    SAUTLIGNE;
    Ecrit ('Stades');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;



constructor TCustCtnHECDTA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := ' IDOrdre ASC ';
  KeyFieldCount:=4;
end;

procedure TCustCtnHECDTA50.SetIdentObj(Value: String);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECDTA50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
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
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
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
   with FieldInfoByName ('IdObj') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdRecord') do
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

   with FieldInfoByName ('Effectif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Effectif';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStade') do  //Stade Moyen
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Stade Betterave';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjStade') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel :='';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;   //?
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDTA50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECDTA50.DoReport (Report:TComponent);
begin
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (ValeurForm (0,Effectif)+Tab+ IdToLibelle (iddic[FieldInfoByName ('IdStade').Dictionary],cLangage,0,IdStade,Self.AliasDatabase));
  end;
end;

class function TCustCtnHECDTA50.GetCtnClassID: string;
begin
  Result := '{B970F7F6-1F28-4F77-92E1-318F6A7D46E9}';
end;         {B970F7F6-1F28-4F77-92E1-318F6A7D46E9}

{$ifndef android}
function TCustCtnHECDTA50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :String;
begin
	result := '';
  attr := AttributeByName('IdStade');
  if attr.asDictioItem <> '*' then
	begin
    fIdElmObserve := TagStr('id_element_observe', Attr.AsString);
    fLibCourt := TagStr('libelle_court', attributeByName('effectif').asString +' bett.');
    fvaleur := TagStr('valeur', AttributeByName('idStade').AsDictioItem);
    result := fLibCourt +
              fvaleur+
              fIdElmObserve;
	end;
  result :=  TagStr('element_observe', result);
end;
{$endif}

function TCustCtnHECDTA50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECDTA50.GetTableName: String;
begin
  Result:='HECDTA50';
end;

function TCtnHECDTA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDTA50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDTA50,TMasterCtnHecDTA50]);
end;



Initialization
  try
    RegisterClasses([TCustCtnHECDTA50,TCtnHECDTA50,TMasterCtnHecDTA50]);
{$ifndef android}
    RegisterInformationClass ([TCtnHECdta50]);
{$else}
{$endif}
  except
  end;

// Objet détail  RegisterInformationForm (IDInfoStadeDeveloppement,nil,tfPetit,'',TCtnHecdta50);
finalization
//  UnRegisterInformationForm (IDInfoStadeDeveloppement);
end.
