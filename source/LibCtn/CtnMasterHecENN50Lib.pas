{ 17/01/2011 23:08:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 05/01/2004 15:16:29 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnMasterHecENN50Lib;
interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Informations,
  WPToolsInterface,
{$else}
{$endif}
  Classes,
  HeCtn;

type
{$ifndef Android}
  TMasterCtnHECENN50 = class(TCustomCtnInformation)
{$else}
  TMasterCtnHECENN50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdObj:longint;
    Procedure SetIdentObj(Value:String);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
  	function GetInternalAsCSV : String; override;
{$else}
{$endif}
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj:longint read FIdObj Write FidObj;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj:longint read FIdObj Write FidObj;
  Public
{$ifndef Android}
  	function getXslDefault: String; override;
{$else}
{$endif}
    Procedure Doreport(Report:TComponent); Override;
  end;

procedure Register;

implementation

uses
  CtnConsts,
  IDDictios,
  Dictios,
  Constantes,
{$ifndef Android}
  CtnSysTools,
  CtnHECLOC50Lib,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
{$else}
{$endif}
  CtnHecEnn50Lib;

constructor TMasterCtnHECENN50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3;
end;

procedure TMasterCtnHECENN50.SetIdentObj(Value: String);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECENN50.SetupFieldsProperties;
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

procedure TMasterCtnHecENN50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecEnn50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := true;
       CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;IdObj:IdTraitement;';
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECENN50.Doreport(report:TComponent);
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
    Ecrit ('Ennemis');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

{$ifndef Android}
function TMasterCtnHECENN50.GetInternalAsEdiXML : String;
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

function TMasterCtnHECENN50.getXslDefault: String;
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

function TMasterCtnHECENN50.GetInternalAsCSV : String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;

{$else}
{$endif}


class function TMasterCtnHECENN50.GetCtnClassID: string;
begin
  Result := '{42E643FB-315F-43A1-8BF9-04DBE273C9DF}';
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECENN50]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHECENN50]);
  except
  end;

{$ifndef Android}
  RegisterInformationForm (IDInfoEnnemis,nil,tfGrand,'',TMasterCtnHECENN50);
{$else}
{$endif}
finalization
{$ifndef Android}
  UnRegisterInformationForm (IDInfoEnnemis);
{$else}
{$endif}
end.

