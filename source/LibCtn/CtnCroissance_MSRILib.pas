{ 07/03/2006 10:58:52 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/06/2005 11:11:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 01/06/2005 18:18:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 14/06/2004 14:57:11 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/11/2003 18:14:50 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 30/07/2003 14:22:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit CtnCroissance_MSRILib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, wpToolsInterface, HeCtn, ctnsystools;
  
type
  TMasterCtnCroissance_MSRI = class(TCustomCtnObject)
  private
    { Déclarations privées }
    //      Non utilisé      //
    // Propriétés n-1 champs //
    // pour agréger sur l'un des champs //
    FIdentobj : string;
    FIDOBJLOC : longint;
    procedure SetIdentobj (Value : string);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor destroy; override;
    Property Identobj : string read FIdentobj write SetIdentobj;
    Property IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_Identobj : string read FIdentobj write SetIdentobj;
    Property _01_IDOBJLoc : longint read FIDOBJLoc write FIDOBJLoc;
  public
    procedure DoReport (Report:TComponent); override;
  private
  public
 end;

  TCustCtnCroissance_MSRI = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDAnnee : integer;
    FIDCommune : integer;
    FIDRECORD : longint;
    FMSRI : double;
    FIDUnite : integer;
    FDateEvaluation : TDate;
    procedure SetIdAnnee(const Value: integer);
    procedure SetIdCommune(const Value: integer);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDAnnee : integer read FIDAnnee write SetIdAnnee;
    Property IDCommune : integer read FIDCommune write SetIdCommune;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property MSRI : double read FMsri write FMsri;
    Property IDUnite : integer read FIDUnite write FIDUnite;
    Property DateEvaluation : TDate read FDateEvaluation write FDateEvaluation;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDAnnee : integer read FIDAnnee write FIdAnnee;
    Property _01_IDCommune : integer read FIDCommune write FIDCommune;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_MSRI : double read FMsri write FMsri;
    Property _04_IDUnite : integer read FIDUnite write FIDUnite;
    Property _05_DateEvaluation : TDate read FDateEvaluation write FDateEvaluation;
  public
    procedure DoReport (Report:TComponent); override;
  end;

  (* Classe composant *)
type
  TCtnCroissance_MSRI = class(TCustCtnCroissance_MSRI)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function getAliasDatabase: String; override;
    function GetTableName : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

procedure Register;

implementation

uses
  CtnDBTools, IDDictios, Dictios, CtnConsts, Variants;

constructor TMasterCtnCroissance_MSRI.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

destructor TMasterCtnCroissance_MSRI.Destroy;
begin
  inherited Destroy;
end;

// Debut TmasterTCtnCroissance_MSRI

procedure TMasterCtnCroissance_MSRI.SetIdentobj (Value : string);
begin
  if not Modified then
     if Value <> FIdentobj then Modified := true;
  FIdentobj := Value;
end;

procedure TMasterCtnCroissance_MSRI.SetCreateCtnLink (value : boolean);
begin
{
  Non utilisé ... 

  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnIrrigation_cc.CreateWithDataset (self);
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
  }
end;

procedure TMasterCtnCroissance_MSRI.Doreport(report:TComponent);
begin
  inherited Doreport (Report);
end;

// Fin TmasterTCtnCroissance_MSRI


// Debut TCustCtnTCtnCroissance_MSRI

constructor TCustCtnCroissance_MSRI.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'idannee,idcommune'
end;

class procedure TCustCtnCroissance_MSRI.SetupFieldsProperties;
begin
{
// parametrage de l'afficage dans les grilles
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdOrdre) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdAnnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdStation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Station météo';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ru') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Réserve utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('rfu') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Réserve facilement utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
}
end;

procedure TCustCtnCroissance_MSRI.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject;
end;

procedure TCustCtnCroissance_MSRI.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);
end;

// Fin TCustCtnTCtnCroissance_MSRI

// Debut TCustCtnTCtnCroissance_MSRI

function TCtnCroissance_MSRI.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnCroissance_MSRI;
end;

function TCtnCroissance_MSRI.getAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnCroissance_MSRI.GetTableName : String;
begin
  Result := 'CROISSANCE_MSRI';
end;

// Fin TCustCtnTCtnCroissance_MSRI


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnCroissance_MSRI]);
  RegisterComponents(stHeobject,[TMasterCtnCroissance_MSRI]);
end;


procedure TCustCtnCroissance_MSRI.SetIdAnnee(const Value: integer);
begin
  if not Modified then
     if Value <> FIDAnnee then Modified := true;
  FIDAnnee := Value;
end;

procedure TCustCtnCroissance_MSRI.SetIdCommune(const Value: integer);
begin
  if not Modified then
     if Value <> FIDCommune then Modified := true;
  FIDCommune := Value;
end;

Initialization
  try
    RegisterClasses([TCustCtnCroissance_MSRI,TCtnCroissance_MSRI]);
    RegisterClasses([TMasterCtnCroissance_MSRI]);
  except
  end;
end.
