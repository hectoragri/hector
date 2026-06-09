{ 20/12/2011 00:23:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 03/10/2006 17:28:14 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit CtnHecIPMLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,Informations, HeCtn, MSXML;

   (* Classe ancêtre utilisée comme classe détail*)

type
  TMasterCtnhecipm50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : longint;
    FIdRecord : longint;
    Procedure SetIdentObj(Value:AnsiString);
    function internalSeuilIPM:integer;
    function internalGenerateIconSeuiIPM:AnsiString;
  protected
	  function GetInternalAsEdiXML : String; override;
    //function GetInternalAsEdiXML2 : AnsiString; override;
    function GetInternalAsCSV : String; override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : longint read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    function generateSIGIcon : String; override;
    function getXslDefault: String; override;
		procedure XMLwithXSL(xslFilename: String; xslProducer:IXMLDOMDocument; xmlResult:IXMLDOMDocument); override;
  end;

type
  TCustCtnhecipm50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdTraitement : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;

(*
    FDateObservation : TDate;
    fIdMaladie : Integer;
    FValeur : Double;
*)

    FIdTypeEnnemi : longint;
    FIdEnnemi : longint;
    FIdStade : longint;
    FInfestation : Double;
    FIdUnite : longint;
    FDATEREALISATION : TDATE;

    Procedure SetIdentObj(Value:AnsiString);
    function internalSeuilProcess(value:double;t1,t2,t3:integer) : integer;
    function internalSeuilOidium : integer;
    function internalSeuilCercosporiose : integer;
    function internalSeuilRouille : integer;
    function internalSeuilRamulariose : integer;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property IdTypeEnnemi : longint read FIdTypeEnnemi write FIdTypeEnnemi;
    Property IdEnnemi : longint read FIdEnnemi write FIdEnnemi;
    Property IdStade : longint read FIdStade write FIdStade;
    Property Infestation : Double read FInfestation write FInfestation;
    Property IdUnite : longint read FIdUnite write FIdUnite;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property _03_IdObj : word read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _06_DateRealisation : TDate read FDateRealisation write FDateRealisation;
    Property _07_IdTypeEnnemi : longint read FIdTypeEnnemi write FIdTypeEnnemi;
    Property _08_IdEnnemi : longint read FIdEnnemi write FIdEnnemi;
    Property _09_IdStade : longint read FIdStade write FIdStade;
    Property _10_Infestation : Double read FInfestation write FInfestation;
    Property _11_IdUnite : longint read FIdUnite write FIdUnite;
  protected
    function GetInternalAsEdiXML : String; override;
    function GetInternalAsCSV: String; override;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnhecIpm50 = class(TCustCtnhecipm50)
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


procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,
  Constantes,CtnsysTools,WpToolsInterface;

constructor TMasterCtnhecipm50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=3;
end;

procedure TMasterCtnhecipm50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

function TMasterCtnhecipm50.GetInternalAsEdiXML: String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
(*
  for I := 0 to self.AttributesCount-1 do
  begin
  	if self.Attributes[i].Name = 'DateRealisation' then
    begin
      result := result + tagStr('date', self.Attributes[i].AsString);
      specific := true;
    end;
/*
    if not specific then
	  	Result := Result + TagStr (Attributes[i].FieldInfo.FieldName, Attributes[I].AsString);
    */
  end;
*)

   //MODIF CO: MasterIPM ne connait pas DateRealisation (le code ci dessus ne devait pas fonctionner auparavant...)
   //result := AttributeByName('DateRealisation').AsTag('date');
end;

function TMasterCtnhecipm50.getXslDefault: String;
begin
  result := '<xsl:stylesheet xmlns:xsl="http://www.w3.org/1999/XSL/Transform" version="1.0">' +
             '<xsl:output method="xml" version="1.0" omit-xml-declaration="yes" encoding="UTF-8" indent="yes"/>' +
             '<xsl:template match="/">' +
             '<div class="CtnInformation">' +
             '<h3>IPM</h3>'+
             '<table border="1" style="border-collapse:collapse;">' +
             '<xsl:for-each select="interchange/ipm">' +
             '<tr>' +
             '<xsl:if test="position() mod 2 = 0">' +
             '<xsl:attribute name="class">even</xsl:attribute>' +
             '</xsl:if>' +
             '<xsl:if test="position() mod 2 = 1">' +
             '<xsl:attribute name="class">odd</xsl:attribute>' +
             '</xsl:if>' +
             '<td><xsl:value-of select="date"/></td>' +
             '<xsl:for-each select="element_observe">' +
             '<td><xsl:value-of select="libelle_court"/>:<xsl:value-of select="valeur"/></td>' +
             '</xsl:for-each>' +
             '</tr>' +
             '</xsl:for-each>' +
             '</table>' +
             '</div>' +
             '</xsl:template>' +
             '</xsl:stylesheet>';
end;


procedure TMasterCtnhecipm50.XMLwithXSL(xslFilename: String; xslProducer:IXMLDOMDocument; xmlResult:IXMLDOMDocument);
var
  xslContent: AnsiString;
  l : TStringList;
begin
  xmlResult.loadXML(tagStr(self.classname, self.AsEdiXML));
  if xmlResult.xml <> '' then
	  inherited XMLwithXSL(xslFilename, xslProducer, xmlResult);
end;

function TCustCtnhecipm50.internalSeuilProcess(value : double; t1,t2,t3 : integer): integer;
begin
(*
  if value < t1 then
    result := 0
  else
  if (value >= t1) and (value < t2) then
  	result := 1
  else
  if (value >= t2) and (value < t3) then
  	result := 2
  else
  if value > t3 then
  	result := 3;
*)
	if value >= t3 then
  	result := 3;
  if (value >= t2) and (value <= t3) then
  	result := 2;
  if (value >= t1) and (value <= t2) then
  	result := 1;
  if (value < t1) then
  	result :=0;
end;


function TCustCtnhecipm50.internalSeuilCercosporiose: integer;
const
	seuilT1Cerco = 5;
  seuilT2Cerco = 20;
  seuilT3Cerco = 25;

begin
  result := internalSeuilProcess( infestation, seuilT1Cerco, seuilT2Cerco, seuilT3Cerco);
end;

function TCustCtnhecipm50.internalSeuilOidium: integer;
const
	seuilT1Odium = 15;
  seuilT2Odium = 30;
  seuilT3Odium = 31;
begin
	Result := internalSeuilProcess( infestation, seuilT1Odium, seuilT2Odium, seuilT3Odium);
end;

function TCustCtnhecipm50.internalSeuilRamulariose: integer;
const
  seuilT1Ramulariose = 5;
  seuilT2Ramulariose = 20;
  seuilT3Ramulariose = 25;

begin
  result := internalSeuilProcess( infestation, seuilT1Ramulariose, seuilT2Ramulariose, seuilT3Ramulariose);
end;

function TCustCtnhecipm50.internalSeuilRouille: integer;
const
	seuilT1Rouille = 15;
  seuilT2Rouille = 40;
  seuilT3Rouille = 41;

begin
	Result := internalSeuilProcess( infestation, seuilT1Rouille, seuilT2Rouille, seuilT3Rouille);
end;

//determine l'icone selon les seuils atteints et les traitements réalisés
function TMasterCtnhecipm50.internalGenerateIconSeuiIPM: AnsiString;
var
  seuil: integer;

begin
  Result := icongray;
	//on calcule le seuil correspondant a cette observation IPM
	try
    seuil := self.internalSeuilIPM;
  except
    seuil := -1;
  end;

	case seuil of
  	-1:result := icongray;
   	0:result := iconGreen;
    1:result := iconred;
    2:result := iconblue;
    3: result := iconblue;
  end;
end;

function TMasterCtnhecipm50.internalSeuilIPM: integer;
var
  o : TCustCtnHecIpm50;
  i, tSeuil : integer;

begin
	result := -1;
  for I := 0 to self.CountElement - 1 do
  begin
    o := self.ObjectItems[i] as TCustCtnHecIpm50;
    case  o.IdEnnemi of
      IdEnnemiCerco :
      	begin
					tSeuil := o.internalSeuilCercosporiose;
          if tSeuil > result then
          	result:= tSeuil;
        end;
      idEnnemiOidium :
      	begin
					tSeuil := o.internalSeuilOidium;
          if tSeuil > result then
          	result:= tSeuil;
        end;
      IdEnnemiRouille :
      	begin
					tSeuil := o.internalSeuilRouille;
          if tSeuil > result then
          	result:= tSeuil;
        end;
      idEnnemiRamulariose :
      	begin
					tSeuil := o.internalSeuilRamulariose;
          if tSeuil > result then
          	result:= tSeuil;
        end;
    end;
  end;
end;

//retourne l'icone
function TMasterCtnhecipm50.generateSIGIcon: String;
begin
  result := internalGenerateIconSeuiIPM;
end;

class function TMasterCtnhecipm50.GetCtnClassID: string;
begin
  Result := '{4BBA47EC-ACC1-4660-8BE4-828E802656B1}';
end;

function TMasterCtnhecipm50.GetInternalAsCSV : String;
var
	i:integer;
  specific : boolean;
  o : TCtnHecIpm50;

begin
	//result := self.AttributeByName('dateRealisation').AsString+';';
  result := '';
  for I := 0 to self.CountElement - 1 do
  begin
    o := self.ObjectItems[i] as TCtnHecIpm50;
    with o do
     Result := Result +(DateToStr (DateRealisation)+Tab+ AttributeByName ('idEnnenmi').AsDictioItem+ValeurForm (0,Infestation)+tab+AttributeByName ('idunite').AsDictioItem)+';';
  end;
end;

procedure TMasterCtnHecIPM50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecIpm50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;idObj:idTraitement';
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnhecipm50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdobj;
  KeyFieldCount:=4;
end;

procedure TCustCtnhecipm50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;




class procedure TCustCtnhecipm50.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DateRealisation') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date observation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Infestation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Valeur observation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEnnemi') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Maladie observée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicMaladiesPathogenes;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Unité valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnhecipm50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;

begin
  Idobj := Owner.CreateNewIdObject(nil);
  //IdTraitement := 0;
  IdTypeEnnemi := 4000280;  // Maladies
  IdUnite := 2724541;
  if owner <> nil then
     o := Owner.LastObject;
  if o<> nil then
     DateRealisation := TCustCtnHecIpm50(o).DateRealisation;
end;

procedure TCustCtnHecIpm50.DoReport(Report:TComponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (DateToStr (DateRealisation)+Tab+ AttributeByName ('idEnnenmi').AsDictioItem+ValeurForm (0,Infestation)+tab+AttributeByName ('idunite').AsDictioItem);
  end;
{$endif}
end;

function TCustCtnhecipm50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

  //var pr reordonnancement
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :String;
begin
	result := '';
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if attr.Name = 'Infestation' then
    begin
      fvaleur := TagStr('valeur', Attr.AsString);
      //specific := true;
    end;
    if attr.Name = 'IdEnnemi' then
    begin
      fIdElmObserve := TagStr('id_element_observe', Attr.AsString);
      fLib := TagStr('libelle', Attr.AsDictioItem);
      fLibCourt := TagStr('libelle_court', Attr.AsDictioItemReduit);
    end;
  end;
  result := fLib + fLibCourt + fvaleur + fIdElmObserve;
  result :=  TagStr('element_observe', result);
  (* ajout des commentaires sur l'interface Vigicultures
  fComm := TagStr('commentaire', '<![CDATA[test commentaires]]>');
  result := result + fComm;
  *)
end;

class function TCustCtnhecipm50.GetCtnClassID: string;
begin
  Result := '{E5480633-B65D-45FD-B60D-DCE10915E512}';
end;

function TCustCtnhecipm50.GetInternalAsCSV: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

  //var pr reordonnancement
  fvaleur, fIdElmObserve, fLib, fLibCourt, fComm :String;
begin
	result := '';
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if attr.Name = 'Infestation' then
    begin
      fvaleur := Attr.AsString;
      //specific := true;
    end;
    if attr.Name = 'IdEnnemi' then
    begin
      //fIdElmObserve := TagStr('id_element_observe', Attr.AsString);
      fLibCourt := Attr.AsDictioItem;
      //fLibCourt := Attr.AsDictioItemReduit;
    end;
  end;
  result := result + fLibCourt +':'+ fvaleur+';';
end;

function TCtnHECIpm50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnhecipm50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnhecipm50;
end;

function TCtnhecIpm50.GetTableName: String;
begin
  Result:='HECENN50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnhecipm50,TMasterCtnhecipm50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnhecipm50,TCtnhecipm50,TMasterCtnhecipm50]);
  except
  end;
  RegisterInformationForm (IDInfoSuiviIPM,nil,tfPetit,'',TMasterCtnHecIPM50);
finalization
  UnRegisterInformationForm (IDInfoSuiviIPM);
end.