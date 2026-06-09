{ 17/01/2011 23:08:24 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecTur50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CtnHecDur50Lib ,wpToolsInterface, Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTUR50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDRECORD : longint;
    FCAMPAGNE : longint;
    FSAU : Double;
    FUMO : Double;
    fSurfaceBetterave : double;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property CAMPAGNE : longint read FCAMPAGNE write FCAMPAGNE;
    Property SAU : Double read FSAU write FSAU;
    Property UMO : Double read FUMO write FUMO;
    property Surfacebetterave : double read fSurfaceBetterave write fsurfaceBetterave;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_CAMPAGNE : longint read FCAMPAGNE write FCAMPAGNE;
    Property _04_SAU : Double read FSAU write FSAU;
    Property _05_UMO : Double read FUMO write FUMO;
    property _10_Surfacebetterave : double read fSurfaceBetterave write fsurfaceBetterave;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECTUR50 = class(TCustCtnHECTUR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,
  Constantes,CtnSysTools;

constructor TCustCtnHECTUR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECTUR50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECTUR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('IDOBJLOC') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDRECORD') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('CAMPAGNE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Campagne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCampagnes;
     ChildLinkDictionary := '';
     DisplayFormat := '';
   end;
   with FieldInfoByName ('SAU') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'SAU en Ha';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('UMO') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Personnel sur l''exploitation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('surfacebetterave') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Surface totale en betterave HA';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


procedure TCustCtnHECTUR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECDUR50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECTUR50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport (Report);
end;

class function TCustCtnHECTUR50.GetCtnClassID: string;
begin
  Result := '{7B725D5B-7595-4135-8968-5DF70F686B52}';
end;

function TCtnHECTUR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTUR50;
end;

function TCtnHECTUR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTUR50.GetTableName : String;
begin
  Result := 'HECTUR50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTUR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTUR50,TCtnHECTUR50]);
  except
  end;
  RegisterInformationForm (IDInfoDescriptionCulture,nil,tfGrand,'',TCtnHECTUR50);
finalization
  UnRegisterInformationForm (IDInfoDescriptionCulture);
end.
