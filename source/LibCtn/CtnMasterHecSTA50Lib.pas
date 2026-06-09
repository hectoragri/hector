{ 13/04/2012 23:52:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }

unit CtnMasterHecSTA50Lib;

interface

uses
  {$ifdef UseGnuGetText}
  JvGnuGetText,
  {$endif}
  Informations,
  System.SysUtils,
  System.Classes,
  HeCtn,
  WPToolsInterface;

type
{$ifndef android}
  TMasterCtnHecSTA50 = class(TCustomCtnInformation)
{$else}
  TMasterCtnHecSTA50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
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
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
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
  end;

procedure Register;

implementation

uses
  CtnConsts,IDDictios,Dictios,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
{$ifndef android}
  CtnSysTools,
{$else}
  Android.CtnSysTools,
{$endif}
  CtnHECLOC50Lib,CtnHecSTA50Lib,CtnHecDTA50Lib;



{ TMasterCtnHecSTA50 }

constructor TMasterCtnHecSTA50.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;


class function TMasterCtnHecSTA50.GetCtnClassID: string;
begin
  Result := '{8C977FC6-BF9D-4903-8762-67160092DDC3}';//TODO ctrl - alt - G?
end;

{$ifndef android}
function TMasterCtnHecSTA50.GetInternalAsCSV: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;



function TMasterCtnHecSTA50.GetInternalAsEdiXML: String;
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



procedure TMasterCtnHecSTA50.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSTA50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;



procedure TMasterCtnHecSTA50.SetIdentObj(Value: String);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;



class procedure TMasterCtnHecSTA50.SetupFieldsProperties;
begin
 // inherited;
  with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := true;
   end;
end;

//------------------------------------------------------------------------------

{$ifndef android}
function TMasterCtnHecSTA50.getXslDefault: String;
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

procedure TMasterCtnHecSTA50.Doreport(Report: TComponent);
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
  RegisterComponents('heObject', [TMasterCtnHecSTA50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHecSTA50]);
  except
  end;

{$ifndef android}
  RegisterInformationForm (IDInfoStadeDeveloppement,nil,tfGrand,'',TMasterCtnHecSTA50);
{$else}
{$endif}
finalization
{$ifndef android}
  UnRegisterInformationForm (IDInfoStadeDeveloppement);
{$else}
{$endif}

end.
