{ 21/12/2015 23:08:08 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 17/01/2011 23:08:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecTob_VALPubLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTOB_VALPUB = class;
  TMasterCtnHECTOB_VALPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDGROUPEDONNEE : longint;
    FIDOBJDON : longint;
    procedure SetIDPUBLICATION (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    property IDOBJDON : longint read FIDOBJDON write FIDOBJDON;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property _01_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    property _02_IDOBJDON : longint read FIDOBJDON write FIDOBJDON;
  public
    procedure DoReport (Report:TComponent); override;
    function GetValByName (IDELEMENTVAR : longint):TCustCtnHECTOB_VALPUB;
 end;

  TCustCtnHECTOB_VALPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDGROUPEDONNEE : longint;
    FIDOBJDON : longint;
    FIDELEMENTVAR : longint;
    FIDRECORD : longint;
    FVALEUR : Double;
    FVALEURMODULE : Double;
    FIDTYPEIMAGE : longint;
    FTailleImage : longint;
    FIMAGE : TCtnJpegField;
    procedure SetIDPUBLICATION (value : longint);
  protected
    procedure Store; override;
    function GetAliasDatabase : String; override;
    function GetTableName : String; override;
    function GetTablePrefix : String; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    function CreateSQLSelect : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    property IDOBJDON : longint read FIDOBJDON write FIDOBJDON;
    property IDELEMENTVAR : longint read FIDELEMENTVAR write FIDELEMENTVAR;
    property IDRECORD : longint read FIDRECORD write FIDRECORD;
    property VALEUR : Double read FVALEUR write FVALEUR;
    property VALEURMODULE : Double read FVALEURMODULE write FVALEURMODULE;
    property IDTYPEIMAGE : longint read FIDTYPEIMAGE write FIDTYPEIMAGE;
    property TAILLEIMAGE : longint read FTAILLEIMAGE write FTAILLEIMAGE;
    property IMAGE : TCtnJpegField read FIMAGE write FIMAGE;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property _01_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    property _02_IDOBJDON : longint read FIDOBJDON write FIDOBJDON;
    property _03_IDELEMENTVAR : longint read FIDELEMENTVAR write FIDELEMENTVAR;
    property _04_IDRECORD : longint read FIDRECORD write FIDRECORD;
    property _05_VALEUR : Double read FVALEUR write FVALEUR;
    property _06_VALEURMODULE : Double read FVALEURMODULE write FVALEURMODULE;
    property _07_IDTYPEIMAGE : longint read FIDTYPEIMAGE write FIDTYPEIMAGE;
    property _08_IMAGE : TCtnJpegField read FIMAGE write FIMAGE;
    property _10_TAILLEIMAGE : longint read FTAILLEIMAGE write FTAILLEIMAGE;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECTOB_VALPUB = class(TCustCtnHECTOB_VALPUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
//    procedure SetCreateCtnNodes (value : boolean); override;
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
  CtnConsts,CtnDbTools,IDDictios,Dictios,
  CtnSysTools;


constructor TMasterCtnHECTOB_VALPUB.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 3;
end;

procedure TMasterCtnHECTOB_VALPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  if Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

procedure TMasterCtnHECTOB_VALPUB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECTOB_VALPUB.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECTOB_VALPUB.DoReport(report:TComponent);
begin
end;

function TMasterCtnHECTOB_VALPUB.GetValByName (IDELEMENTVAR : longint):TCustCtnHECTOB_VALPUB;
var
  i : integer;

begin
  Result := nil;
  for i := 0 to CountElement-1 do
  begin
    Result := ObjectItems [i] as TCustCtnHECTOB_VALPUB;
    if Result.FIDELEMENTVAR = IdElementVar then
       Break;
    Result := nil;
  end;
end;

constructor TCustCtnHECTOB_VALPUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 4;
  SQLOrderByStatement := ' var.ordretirage asc ';
end;

procedure TCustCtnHECTOB_VALPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  if Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

class procedure TCustCtnHECTOB_VALPUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDELEMENTVAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Variété';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVarietes;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDOBJDON') do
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
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('VALEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VALEURMODULE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Module';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDTYPEIMAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicTypeImage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TAILLEIMAGE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IMAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Module';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('CHEMINFICHIER') do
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
     Size :=80;
   end;
end;


procedure TCustCtnHECTOB_VALPUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdTypeImage := 33704103;
end;

procedure TCustCtnHECTOB_VALPUB.Store;
begin
  TailleImage := Image.Size;
  inherited Store;
end;

function TCustCtnHECTOB_VALPUB.CreateSQLSelect: string;
begin
  Result := inherited+' '
  + ' inner join hectobvarpub var on var.idpublication='+TablePrefix+'idpublication and var.idelement='+TablePrefix+'idelementvar ';
end;

function TCustCtnHECTOB_VALPUB.CreateSQLSelectWhere(ACtnMasterSource: TCustomCtnObject): String;
begin
  Result := inherited;
end;

procedure TCustCtnHECTOB_VALPUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCustCtnHECTOB_VALPUB.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECTOB_VALPUB.GetTableName : String;
begin
  Result := 'HECTOBVALPUB';
end;

function TCustCtnHECTOB_VALPUB.GetTablePrefix : String;
begin
  Result := 'VALPUB.';
end;

function TCtnHECTOB_VALPUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB_VALPUB;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTOB_VALPUB,TMasterCtnHECTOB_VALPUB]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOB_VALPUB,TCtnHECTOB_VALPUB]);
    RegisterClasses([TMasterCtnHECTOB_VALPUB]);
  except
  end;
end.
