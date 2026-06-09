{ 05/01/2012 23:23:00 (GMT+1:00) > [escriou2] checked in   }
{ 17/01/2011 23:06:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 19:02:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:24:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDegat_detailLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;


type
  TMasterCtnHECDegat_detail = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdDegat : longint;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdDegat : longint read FIdDegat write FIdDegat;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
    Property _03_IdDegat : LongInt read FIdDegat write FIdDegat;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    procedure DoReport (Report:TComponent); override;
  end;



   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDegat_detail = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdDegat : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FEffectif : Double;
    FIdEchelleDegat : longint;
    FIdNatureDegat : longint;
    FIdOrdre : longint;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdDegat : longint read FIdDegat write FIdDegat;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Effectif : Double read FEffectif write FEffectif;
    Property IdEchelleDegat : longint read FIdEchelleDegat write FIdEchelleDegat;
    Property IdNatureDegat : longint read FIdNatureDegat write FIdNatureDegat;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : LongInt read FIdObjLoc write FIdObjLoc;
    Property _03_IdDegat : LongInt read FIdDegat write FIdDegat;
    Property _04_IdObj : LongInt read FIdObj write FIdObj;
    Property _05_IdRecord : LongInt read FIdRecord write FIdRecord;
    Property _06_Effectif : Double read FEffectif write FEffectif;
    Property _07_IdEchelleDegat : LongInt read FIdEchelleDegat write FIdEchelleDegat;
    Property _08_IdNatureDegat : LongInt read FIdNatureDegat write FIdNatureDegat;
    Property _09_IdOrdre : LongInt read FIdOrdre write FIdOrdre;

  protected
    function GetInternalAsEdiXML : String; override;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDegat_detail = class(TCustCtnHECDegat_detail)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName:String; override;
    function GetAliasDatabase:String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,
  CtnHecLoc50Lib,
  CtnSysTools;

constructor TMasterCtnHECDegat_detail.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3; //IdentObj,IdObjLoc,IdObjStade
end;


class function TMasterCtnHECDegat_detail.GetCtnClassID: string;
begin
  Result := '{391946CE-E056-4A08-B9CB-3BEAC04CBA8D}';
end;

procedure TMasterCtnHECDegat_detail.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECDegat_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := false;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECDegat_detail.SetIdentObj(Value: AnsiString);
begin
   if FIdentObj <> value then Modified := true;
    FIdentObj := value;
end;

procedure TMasterCtnHECDegat_detail.Doreport(Report: TComponent);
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
    SAUTLIGNE;
    Ecrit ('Stades');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;


constructor TCustCtnHECDegat_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := 'IDOrdre ASC';
  KeyFieldCount:=4;
end;

procedure TCustCtnHECDegat_detail.SetIdentObj(Value: AnsiString);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECDegat_detail.SetupFieldsProperties;
begin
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
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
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
     Dictionary := diDicTypeEchelleDegat ;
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
end;


procedure TCustCtnHECDegat_detail.DoReport (Report:TComponent);
begin
  with Report as TAfficheur,Dictionnaires do
  begin
 //   Ecrit (ValeurForm (0,Effectif)+Tab+ IdToLibelle (iddic[FieldInfoByName ('IdStade').Dictionary],IdStade,Self.AliasDatabase));
  end;
end;

class function TCustCtnHECDegat_detail.GetCtnClassID: string;
begin
  Result := '{23A62C2A-2DB7-4AE0-A74C-7D3D7EDD410F}';
end;

function TCustCtnHECDegat_detail.GetInternalAsEdiXML: String;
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

function TCtnHECDegat_detail.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDegat_detail.GetTableName: String;
begin
  Result:='HECDEGAT_DETAIL';
end;

function TCtnHECDegat_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDegat_detail;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHECDegat_detail,TCtnHECDegat_detail]);
end;



Initialization
  try
    RegisterClasses([TMasterCtnHECDegat_detail,TCustCtnHECDegat_detail, TCtnHECDegat_detail]);
  except
  end;

finalization
  UnRegisterInformationForm (IDInfoDegat);
end.
