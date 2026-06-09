{ 03/06/2013 23:24:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2012 22:38:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/05/2012 20:45:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2012 23:14:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 21/02/2005 14:55:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 05/01/2004 12:02:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/08/2003 18:11:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecSem50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
{$ifndef Hectorlib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  WPToolsInterface,
  HeCtn,Informations,CtnHecTob50Lib,CtnHecPro50Lib,CtnHecLOC50Lib;

const
   TCustCtnHECSEM50_gui = '{DCEEC325-BFCB-48B2-8D38-44BED2DB26EE}';
   TMasterCtnHECSEM50_gui = '{708BEB51-A2E3-4A7B-B195-222E6DDC3344}'; //§ajt 23.05.2012

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECSEM50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj    : longint;
    FIdRecord : longint;
    FCodeVariete : AnsiString;
    FNom : AnsiString;
    FNumeroLot : AnsiString;
    FCalibreMini : Double;
    FCalibreMaxi : Double;
    FSphericite : Double;
    FIdTypeEnrobage : longint;
    FIdProcedeEnrobage : longint;
    FIdEnrobeur : longint;
    FIdProcedeActivation : longint;
    FIdCouleur : longint;
    FIdEchantillon : longint;
    fQuantite : double;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdEchantillon (value : longint);
    procedure SetNom (value : AnsiString);
  protected
    function GetInternalAsEdiXML : String; override;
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
    Property CodeVariete : AnsiString read FCodeVariete write FCodeVariete;
    Property Nom : AnsiString read FNom write setNom;
    Property NumeroLot : AnsiString read FNumeroLot write FNumeroLot;
    Property CalibreMini : Double read FCalibreMini write FCalibreMini;
    Property CalibreMaxi : Double read FCalibreMaxi write FCalibreMaxi;
    Property Sphericite : Double read FSphericite write FSphericite;
    Property IdTypeEnrobage : longint read FIdTypeEnrobage write FIdTypeEnrobage;
    Property IdProcedeEnrobage : longint read FIdProcedeEnrobage write FIdProcedeEnrobage;
    Property IdEnrobeur : longint read FIdEnrobeur write FIdEnrobeur;
    Property IdProcedeActivation : longint read FIdProcedeActivation write FIdProcedeActivation;
    Property IdCouleur : longint read FIdCouleur write FIdCouleur;
    Property IdEchantillon : longint read FIdEchantillon write SetIdEchantillon;
    property Quantite : double read fQuantite write fQuantite;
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
    Property _04_CodeVariete : AnsiString read FCodeVariete write FCodeVariete;
    Property _05_Nom : AnsiString read FNom write setNom;
    Property _06_IdEchantillon : longint read FIdEchantillon write SetIdEchantillon;
    Property _07_NumeroLot : AnsiString read FNumeroLot write FNumeroLot;
    Property _08_CalibreMini : Double read FCalibreMini write FCalibreMini;
    Property _09_CalibreMaxi : Double read FCalibreMaxi write FCalibreMaxi;
    Property _10_Sphericite : Double read FSphericite write FSphericite;
    Property _11_IdTypeEnrobage : longint read FIdTypeEnrobage write FIdTypeEnrobage;
    Property _12_IdProcedeEnrobage : longint read FIdProcedeEnrobage write FIdProcedeEnrobage;
    Property _13_IdEnrobeur : longint read FIdEnrobeur write FIdEnrobeur;
    Property _14_IdProcedeActivation : longint read FIdProcedeActivation write FIdProcedeActivation;
    Property _15_IdCouleur : longint read FIdCouleur write FIdCouleur;
    property _16_Quantite : double read fQuantite write fQuantite;
  public
    Procedure DoReport(report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECSEM50 = class(TCustCtnHECSEM50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


  TMasterCtnHECSEM50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
//    FIdObj : longint;      // cela n'a pas de sens ! HE 3/6/2013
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
//    Property IdObj : longint read FIdObj write FIdObj;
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
//    Property _02_IdObj : Longint read FIdObj write FIdObj;
  Public
    function getXslDefault: String; override;
    Procedure Doreport(Report:TComponent); Override;
  end;

{$ifndef Hectorlib}
type
  TDBLookupComboBoxTOB = class(TDBCustomLookupComboBoxTOB)
  private
  end;
{$endif}

procedure Register;

implementation

uses
  Dictios,IdDictios,CtnConsts,Constantes,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  CtnHecLot50Lib,CtnDBTools, ctnSysTools;

(*
type
  TDBLookupComboBoxLOT = class(TDBCustomLookupComboBoxLOT)
  private
  end;
*)

constructor TCustCtnHECSEM50.Create (AOwner : TComponent);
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


procedure TCustCtnHECSEM50.setIdentObj(Value: AnsiString);
begin
  if not Modified then
     If Value <> FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;


procedure TCustCtnHECSEM50.SetNom(value: AnsiString);
var
  s : AnsiString;

begin
  fNom := value;
  if LitCodeObjet (s,fnom) then
     fCodeVariete := s;
end;

procedure TCustCtnHECSem50.SetIdEchantillon (value : longint);
begin
  if not Modified then
     if FIdEchantillon <> Value then Modified := true;
  FIdEchantillon := value;
end;

class function TCustCtnHECSEM50.GetCtnClassID: string;
begin
  Result := TCustCtnHECSEM50_gui;
end;

function TCustCtnHECSEM50.GetInternalAsEdiXML : String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;
begin
	result := '';
  for I := 0 to self.AttributesCount-1 do
  begin
    attr := attributes[I];
  	specific := false;
    if CompareText(attr.Name,'nom') = 0 then
    begin
      result := result + TagStr('type_intrant', 'Variété');
      result := result + TagStr('nom_intrant', Attr.AsString);
      specific := true;
    end;
    if CompareText(attr.Name,'IDPROCEDEACTIVATION')=0then
    begin
    	result := result + TagStr('procede_activation', Attr.AsDictioItem);
    end;


    (*
    if not specific then
	    Result := Result + TagStr (Attr.FieldInfo.FieldName, Attr.AsString);
    *)
  end;
  result :=  TagStr('intrant', result);
  result := TagStr('type_intervention', 'Semence') + result;
end;


class procedure TCustCtnHECSEM50.SetupFieldsProperties;
begin
   with FieldInfoByName ('CodeVariete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Code Variété';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nom variété';
     EditMask := '';
     Visible := true;
//     Dictionary := diDicVide;
     Dictionary := diDicVarietes;
//     Dictionary := diDicVarietesCommerciales;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('NumeroLot') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Numéro du Lot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('CalibreMini') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Calibre mini';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CalibreMaxi') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Calibre Maxi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Sphericite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Sphéricité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeEnrobage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Enrobage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEnrobage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdProcedeEnrobage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Procédé Enrobage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicProcedeEnrobage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEnrobeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Enrobeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEnrobeur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdProcedeActivation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Procédé Activation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicProcedeActivation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdCouleur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Couleur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCouleur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idechantillon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 8;
     DisplayLabel := 'Code lot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('quantite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 8;
     DisplayLabel := 'Nombre d''unités utilisées';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECSEM50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

Procedure TCustCtnHECSEM50.DoReport(report:TComponent);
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
    Ecrit ('Information Semences');
    Ecrit ('Nom'+TAB+Nom);
    Ecrit ('Numéro lot'+TAB+NumeroLot);

    Ecrit ('Type enrobage'+tab+AttributeByName ('IdTypeEnrobage').AsDictioItem);
    Ecrit ('Procédé enrobage'+tab+AttributeByName ('IdProcedeEnrobage').AsDictioItem);
    Ecrit ('Enrobeur'+tab+AttributeByName ('IdEnrobeur').AsDictioItem);
    Ecrit ('Activation'+tab+AttributeByName ('IdProcedeActivation').AsDictioItem);
    Ecrit ('Couleur'+tab+AttributeByName ('IdCouleur').AsDictioItem);
  end;
{$endif}
  inherited DoReport (Report); //passe objets suivts...
end;

function TCtnHECSEM50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSEM50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECSEM50;
end;

procedure TCtnHecSEM50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPro50.CreateWithDataset (self);
       CtnList.CtnDetail.CtnMasterFields := 'IdentObj;IdObjLoc;IdObj:IdTraitement;';
       CtnList.CtnDetail.LinkFieldbyName := True;
       CtnList.CtnDetail.SortDetailBy(stIdObj);
       CtnList.CtnDetail.CreateCtnLink := True;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECSEM50.GetTableName: String;
begin
   result:='HECSEM50';
end;



(*============================================================================
  ====== TMasterCtnHecSEM50 fait le 23.05.2012 ===============================
  ===========================================================================*)

constructor TMasterCtnHECSEM50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2; //IdentObj,IdObjLoc
end;

procedure TMasterCtnHECSEM50.SetIdentObj(Value: AnsiString);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECSEM50.SetupFieldsProperties;
begin
end;


class function TMasterCtnHECSEM50.GetCtnClassID: string;
begin
   Result := '{708BEB51-A2E3-4A7B-B195-222E6DDC3344}'; //Nouveau ID créé ctrl-shift-G
end;


procedure TMasterCtnHECSEM50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSEM50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHECSEM50.Doreport(report:TComponent);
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
    Ecrit ('Composantes Semis');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

function TMasterCtnHECSEM50.GetInternalAsEdiXML : String;
var
  i:integer;
  specific : boolean;
begin
	result := '';
end;

function TMasterCtnHECSEM50.getXslDefault: String;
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


function TMasterCtnHECSEM50.GetInternalAsCSV : String;
var
	i:integer;
  specific : boolean;
begin
	result := '';
	//result := self.AttributeByName('dateRealisation').AsString+';';
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECSEM50]);
  RegisterComponents(stHeobject,[TMasterCtnHECSEM50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECSEM50,TCtnHECSEM50,TMasterCtnHECSEM50]);
  except
  end;
  try
{$ifndef Hectorlib}
    RegisterCtnPropertyEditor('TCtnHECSEM50','CodeVariete',TDBLookupComboBoxTOB);
    RegisterCtnPropertyEditor('TCustCtnHECSEM50','CodeVariete',TDBLookupComboBoxTOB);
{$endif}
  except
  end;
  try
{$ifndef Hectorlib}
    RegisterCtnPropertyEditor('TCtnHECSEM50','IdEchantillon',TDBLookupComboBoxLOTSEM);
    RegisterCtnPropertyEditor('TCustCtnHECSEM50','IdEchantillon',TDBLookupComboBoxLOTSEM);
{$endif}
  except
  end;

  RegisterInformationForm (IDInfoSemence2,nil,tfPetit,'',TMasterCtnHECSEM50,'Description des semences');
  RegisterInformationForm (IDInfoSemence,nil,tfPetit,'',TCtnHecSEM50,'Description des semences');
finalization
  UnRegisterInformationForm (IDInfoSemence);
  UnRegisterInformationForm (IDInfoSemence2);
end.
