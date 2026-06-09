{ 23/05/2015 21:26:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 13/11/2011 17:01:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 17/01/2011 23:07:17 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 30/05/2005 11:57:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 17/09/2004 13:15:29 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/09/2004 11:52:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/03/2004 18:22:23 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecIrr50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECIRR50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FIdIrrigTypeEquipement : longint;
    FIdIrrigOrganisation : longint;
    FIdIrrigOrigineEau : longint;
    FIdIrrigDeclenchement : longint;
    FTotalIrrigation : Double;
    FIdStationMeteo : longint;
    FDateDebutSuiviMeteo : TDate;
    FDateFinSuiviMeteo : TDate;
    FIdTypePompe : longint;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetTotalIrrigation(Value:double);
  protected
      function GetInternalAsEdiXML : String; override;
      function getXslDefault: String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypePompe : longint read FIdTypePompe write FIdTypePompe;
    Property IdIrrigTypeEquipement : longint read FIdIrrigTypeEquipement write FIdIrrigTypeEquipement;
    Property IdIrrigOrganisation : longint read FIdIrrigOrganisation write FIdIrrigOrganisation;
    Property IdIrrigOrigineEau : longint read FIdIrrigOrigineEau write FIdIrrigOrigineEau;
    Property IdIrrigDeclenchement : longint read FIdIrrigDeclenchement write FIdIrrigDeclenchement;
    Property IdStationMeteo : longint read FIdStationMeteo write FIdStationMeteo;
    Property TotalIrrigation : Double read FTotalIrrigation write SetTotalIrrigation;
    property DateDebutSuiviMeteo : TDate read FDateDebutSuiviMeteo write FDateDebutSuiviMeteo;
    property DateFinSuiviMeteo : TDate read FDateFinSuiviMeteo write FDateFinSuiviMeteo;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_IdIrrigTypeEquipement : longint read FIdIrrigTypeEquipement write FIdIrrigTypeEquipement;
    Property _04_IdTypePompe : longint read FIdTypePompe write FIdTypePompe;
    Property _05_IdIrrigOrganisation : longint read FIdIrrigOrganisation write FIdIrrigOrganisation;
    Property _06_IdIrrigOrigineEau : longint read FIdIrrigOrigineEau write FIdIrrigOrigineEau;
    Property _07_IdIrrigDeclenchement : longint read FIdIrrigDeclenchement write FIdIrrigDeclenchement;
    Property _08_TotalIrrigation : Double read FTotalIrrigation write FTotalIrrigation;
    Property _09_IdStationMeteo : longint read FIdStationMeteo write FIdStationMeteo;
    property _10_DateDebutSuiviMeteo : TDate read FDateDebutSuiviMeteo write FDateDebutSuiviMeteo;
    property _11_DateFinSuiviMeteo : TDate read FDateFinSuiviMeteo write FDateFinSuiviMeteo;
  private
    function getComment : AnsiString;
  public
    Property Comment : AnsiString read GetComment;
    procedure CalculTotalIrrigation;
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECIRR50 = class(TCustCtnHECIRR50)
  private
    { Déclarations privées }
    function getDataAsSoap : AnsiString;
  protected
    { Déclarations protégées }
    function getTablename: String; override;
    function getAliasDatabase: String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    Property DataAsSoap : AnsiString read getDataAsSoap;
    procedure LoadFromSoap (Xml : AnsiString);
    function GetChildCtnClass : TCtnClass; override;
    function ChercheDetail(Date : TDate): integer;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,WpToolsInterface,
  CtnSysTools,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  ConstantesEF,CtnHecLoc50Lib,CtnHecIrd50Lib,
  xmltools,
{$ifdef VER180}
  XDOMCore,
{$else}
{$ifdef ver185}
XDOM_3_1,
{$else}
  dkaDomCore,
{$endif}
{$endif}
  XMLDataset;

constructor TCustCtnHECIRR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
end;

procedure TCustCtnHECIRR50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Procedure TCustCtnHecIRR50.SetTotalIrrigation(Value:double);
begin
  if FTotalIrrigation <> value then Modified := true;
  FTotalIrrigation := value;
end;


class procedure TCustCtnHECIRR50.SetupFieldsProperties;
begin
  with FieldInfoByName ('IdentObj') do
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
   with FieldInfoByName ('IdIrrigTypeEquipement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Equipement irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigTypeEquipement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypePompe') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Equipement pompage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigTypePompe;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdIrrigOrganisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Organisation irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigOrganisation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdIrrigOrigineEau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Origine de l''eau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigOrigineEau;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdIrrigDeclenchement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Déclenchement irrigation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicIrrigDeclenchement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStationMeteo') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Station météo proche';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStationMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateDebutSuiviMeteo') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Début du suivi météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateFinSuiviMeteo') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fin du suivi météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
     EditFormat := '';
   end;
   with FieldInfoByName ('TotalIrrigation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Total ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECIRR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHecIrr50.CalculTotalIrrigation;
var
  i : integer;
  Tot : double;

begin
  Tot := 0;
  for i := 0 to CountElement -1 do
  begin
    Tot := Tot + TCustCtnHecird50(ObjectItems [i]).mmEau;
  end;
  TotalIrrigation := Tot;
end;

procedure TCustCtnHECIrr50.DoReport (Report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
  if not LoaDresult then exit;
  if CtnMasterSource is TCustCtnHecLoc50 then
  CtnMasterSource.DoReport (Report);

{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Irrigation ');
    EcritBordure (80);

    Tabulation :=TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (8,TkLeft);
      InsertTab (9,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit (FieldInfoByName ('IdIrrigTypeEquipement').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicIrrigTypeEquipement],IdIrrigTypeEquipement,Self.AliasDatabase));
    Ecrit (FieldInfoByName ('IdTypePompe').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicIrrigTypePompe],IdTypePompe,Self.AliasDatabase));
    Ecrit (FieldInfoByName ('IdIrrigOrganisation').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicIrrigOrganisation],IdIrrigOrganisation,Self.AliasDatabase));
    Ecrit (FieldInfoByName ('IdIrrigOrigineEau').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicIrrigOrigineEau],IdIrrigOrigineEau,Self.AliasDatabase));
    Ecrit (FieldInfoByName ('IdIrrigDeclenchement').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicIrrigDeclenchement],IdIrrigDeclenchement,Self.AliasDatabase));
    Ecrit (FieldInfoByName ('IdStationMeteo').DisplayLabel+Tab
           + IdToLibelle (IDDic[diDicStationMeteo],IdStationMeteo,Self.AliasDatabase));
    with FieldInfoByName ('DateDebutSuiviMeteo') do
      Ecrit (DisplayLabel+Tab+ DateToStr (DateDebutSuiviMeteo));

    Ecrit (FieldInfoByName ('DateFinSuiviMeteo').DisplayLabel+Tab
           + DateToStr (DateFinSuiviMeteo));
    Ecrit (FieldInfoByName ('TotalIrrigation').DisplayLabel+Tab
           + ValeurForm (0,TotalIrrigation)+tab+'mm');
    SAUTLIGNE;

    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (3.5,TkLeft);
      InsertTab (7.5,TkCenter);
    end;
    EcritTabulation (Tabulation);

    Ecrit ('Date'+Tab+'Quantité');
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (3.5,TkLeft);
      InsertTab (7.5,TkDecimal);
      InsertTab (8.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    CtnList.DoReport(Report);
    SAUTLIGNE;
    ClearTabulation;

    EcritBordure (80);
    SAUTLIGNE;
  end;
{$endif}
end;

Function TCustCtnHECIRR50.GetComment : AnsiString;
var
  obj : TCustCtnHecird50;
  I : Integer;
begin
  result := '';
  if Assigned (CtnList) then  // there's a details
    for i := 0 to CountElement -1 do
    begin
      Result := Result + TCustCtnHecird50(ObjectItems [i]).Comment + chr(13);
    end;
end;

class function TCustCtnHECIRR50.GetCtnClassID: string;
begin
  Result := '{11DC7873-E4CF-4CF6-A0A9-586713B7764E}';
end;

function TCustCtnHECIRR50.GetInternalAsEdiXML: String;
var
  detailIrr:AnsiString;
begin
	result := '';
  result := TagStr('type_intervention', 'Irrigation');
end;

function TCustCtnHECIRR50.getXslDefault: String;
begin
  result :='<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
           '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
           '<xsl:template match="/">' +
           '<div class="CtnInformation">' +
           '<h3>Irrigation</h3>'+
           '<table border="1" style="border-collapse:collapse;">' +
           '<xsl:for-each select="interchange/irrigation">' +
           '<xsl:for-each select="intrant">' +
           '<tr>' +
           '<xsl:if test="position() mod 2 = 0">' +
           '<xsl:attribute name="class">even</xsl:attribute>' +
           '</xsl:if>' +
           '<xsl:if test="position() mod 2 = 1">' +
           '<xsl:attribute name="class">odd</xsl:attribute>' +
           '</xsl:if>' +
           '<td><xsl:value-of select="DateIrrigation"/></td>' +
           '<td><xsl:value-of select="dose"/><xsl:value-of select="MmEau"/>mm</td>' +
           '</tr>' +
           '</xsl:for-each>' +
           '</xsl:for-each>' +
           '</table>' +
           '</div>' +
           '</xsl:template>' +
           '</xsl:stylesheet>';
end;

function TCtnHECIRR50.getDataAsSoap : AnsiString;
var
  i : Integer;
begin
  // browse details
  Result := '<tourdeaudatas>';
  if Assigned (CtnList) then  // there's a details
  begin
  //     CtnList.CtnDetail.DataAsSoap;
    for i := 0 to CountElement -1 do
    begin
      Result := Result + TCustCtnHecird50(ObjectItems [i]).DataAsSoap;
    end;
  end;
  Result := Result + '</tourdeaudatas>';
end;

procedure TCtnHECIRR50.LoadFromSoap(Xml : AnsiString);
var
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodeList;
  I : Integer;
  aValue : Double;
  aDate : TDate;
  str : AnsiString;
  ObjIrd : TCustCtnHecIrd50;
begin
  // 1. Creation d'une liste et d'un detail "vide"
  CreateCtnLink := True;
  if Trim(Xml)= '' then exit;
  try
    // parse xml
    XMLparser := TxmlToDomParser.Create(nil);
    try
      XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xml,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
      XMLdocument := XMLparser.ParseString(xmlversion + Xml,'','',nil) as TDomDocument;
{$else}
      XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xml,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
      aListe := TDomNodeList.create(nil);
      aListe := GetListeFromTagName(XMLdocument, stourdeaudata);
      For I := 0 to aListe.length-1  Do
         begin
           // 2. Création d'un pointeur vers le détail
           ObjIrd := Self.LCreateAndAddCtnObject As TCustCtnHecIrd50;
           // 3. et affectation de valeurs
           // aux propriétés du detail ...
           if NodeToAttributeValue(aListe.Item(i),'eau')<> '' then
              try
                ObjIrd.MmEau := StrToFloat(NodeToAttributeValue(aListe.Item(i),'eau'));
              except
                ObjIrd.MmEau := 0;
              end
            else
              ObjIrd.MmEau := 0;
           ObjIrd.DateIrrigation := EncodeDate(StrToInt(NodeToAttributeValue(aListe.Item(i),'annee')),StrToInt(NodeToAttributeValue(aListe.Item(i),'mois')),StrToInt(NodeToAttributeValue(aListe.Item(i),'jour')));
         end;
    finally
      //aListe.Free;
    end;
  finally
     XMLparser.Free;
  end;
end;

function TCtnHECIRR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIRR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIRR50;
end;

function TCtnHECIRR50.ChercheDetail(Date : TDate): integer;
// EF
var
  i : integer;
  obj : TCustCtnhecird50;
begin
  Result := -1;
  for i := 0 to CountElement-1 do
  begin
    Obj := ObjectItems[i] as TCustCtnhecird50;
    if (Obj.DateIrrigation = Date) then
        begin
          Result := i;
          Break;
        end;
  end;
end;

procedure TCtnHecIRR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecIrd50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECIRR50.getTablename: String;
begin
   Result:='HECIRR50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECIRR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECIRR50,TCtnHECIRR50]);
  except
  end;

  RegisterInformationForm (IDInfoIrrigation,nil,tfPetit,'',TCtnHecIRR50);
finalization
  UnRegisterInformationForm (IDInfoIrrigation);
end.
