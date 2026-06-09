{ 17/01/2011 23:06:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 14/08/2010 11:13:07 (GMT+2:00) > [escriou2] checked in   }
{ 18/03/2002 18:09:43 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:09:19 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecDon_detailLib;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  HeCtn,CtnHecMon50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDON_detail = class;
  TCtnHECDON_detail = class;
  TMasterCtnHECDON_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    fidDonnee :integer;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdDonnee (value : integer);
    function getValeurs(lig, col: integer): double;
    procedure setValeurs(lig, col: integer; const Value: double);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdDonnee : integer read FIdDonnee write SetIdDonnee;
  published
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _02_IdDonnee : integer read FIdDonnee write SetIdDonnee;
  private
    function getParcelle (lig,col : integer) : TCustCtnHecDon_detail;
  public
    ValeurDonneeManquante : double;
    property Valeurs[lig,col : integer] : double read getValeurs write setValeurs; default;
  end;

  TCustCtnHECDON_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    fIdDonnee :integer;
    fIdObj : integer;
    FIdRecord : longint;
    FLig : integer;
    fCol : integer;
    fValeur : double;
    FIdVersion : longint;
    FDateModification : TDate;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdDonnee (value : integer);
    procedure SetIdObj(const Value: integer);
    procedure setValeur (value : double);
    procedure setCol(const Value: integer);
    procedure setLig(const Value: integer);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdDonnee : integer read FIdDonnee write SetIdDonnee;
    Property IdObj : integer read FIdObj write SetIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Lig : integer read FLig write setLig;
    Property Col : integer read FCol write setCol;
    Property Valeur : double read FValeur write setValeur;
    Property IdVersion : longint read FIdVersion write FIdVersion;
    Property DateModification : TDate read FDateModification write FDateModification;
  published
    { Déclarations publiées }
    property Active;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _02_IdDonnee : integer read FIdDonnee write SetIdDonnee;
    Property _03_IdObj : integer read FIdObj write SetIdObj;
    Property _06_IdRecord : longint read FIdRecord write FIdRecord;
    Property _07_Lig : integer read FLig write FLig;
    Property _08_Col : integer read FCol write FCol;
    Property _09_Valeur : double read FValeur write setValeur;
  private
    function CalculeNumeroParcelle (lig,col : integer) : integer;
  end;


  (* Classe composant *)
  TCtnHECDON_detail = class(TCustCtnHECDON_detail)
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
  private
  public
  end;


procedure Register;

implementation

uses
  CtnDBTools,IDDictios,CtnConsts,Variants;

constructor TMasterCtnHECDON_detail.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

class procedure TMasterCtnHECDON_detail.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
end;

function TMasterCtnHECDON_detail.getParcelle(lig, col: integer): TCustCtnHecDon_detail;
begin
  Result := nil;
  if ctnList = nil then exit;
  Result := CtnList.locate ('lig;col',VarArrayOf([lig,col])) as TCustCtnHecDon_detail;
end;

function TMasterCtnHECDON_detail.getValeurs(lig, col: integer): double;
var
  o : TCustCtnHecDon_detail;

begin
  Result := ValeurDonneeManquante;
  o := GetParcelle(lig,col);
  if o <> nil then
     Result := o.Valeur;
end;

procedure TMasterCtnHECDON_detail.setValeurs(lig, col: integer; const Value: double);
var
  o : TCustCtnHecDon_detail;

begin
  o := GetParcelle(lig,col);
  if o <> nil then
     o.Valeur := value
   else
     begin
       o := self.LCreateAndAddCtnObject as TCustCtnHecDon_detail;
       o.lig := lig;
       o.Col := col;
       o.Valeur := value;
     end;
end;

procedure TMasterCtnHecDon_detail.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDon_detail.CreateWithDataset (Self);
       CtnList.CtnDetail.LinkFieldbyName := False;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECDON_detail.SetIdDonnee(value: integer);
begin
  if Value = FIdDonnee then exit;
  Modified := true;
  FIdDonnee := Value;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        with CtnList.CtnDetail as TCtnHecDon_detail do SetIdDonnee (value);
end;

procedure TMasterCtnHECDON_detail.SetIdentobj (Value : AnsiString);
begin
  if Value = FIdentObj then exit;
  Modified := true;
  FIdentObj := Value;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        with CtnList.CtnDetail as TCtnHecDon_detail do SetIdentobj (value);
end;

constructor TCustCtnHECDON_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 3;
end;

class procedure TCustCtnHECDON_detail.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECDON_detail.setValeur(value: double);
begin
  if FValeur = Value then exit;
  Modified := true;
  FValeur := value;
end;

procedure TCustCtnHECDON_detail.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;


procedure TCustCtnHECDON_detail.SetIdDonnee(value: integer);
begin
  if FIdDonnee = Value then exit;
  Modified := true;
  FIdDonnee := value;
end;

procedure TCustCtnHECDON_detail.SetIdentObj (value : AnsiString);
begin
  if FIdentobj = Value then exit;
  Modified := true;
  FIdentobj := value;
end;

procedure TCustCtnHECDON_detail.SetIdObj(const Value: integer);
begin
  if FIdObj = Value then exit;
  Modified := true;
  FIdObj := Value;
end;

procedure TCustCtnHECDON_detail.setLig(const Value: integer);
begin
  FLig := Value;
  fIdObj := CalculeNumeroParcelle (fLig,fCol);
end;

procedure TCustCtnHECDON_detail.setCol(const Value: integer);
begin
  FCol := Value;
  fIdObj := CalculeNumeroParcelle (fLig,fCol);
end;

function TCustCtnHECDON_detail.CalculeNumeroParcelle(lig, col: integer): integer;
var
  v : double;

begin
  if col<100 then
     v := (lig*100)+Col
   else
     v := (lig*1000)+Col;
   Result := trunc(v);
end;


function TCtnHECDON_detail.GetTableName : String;
begin
  Result := 'HECDON50_DETAIL';
end;

function TCtnHECDon_detail.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDON_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDON_detail;
end;

procedure Register;
begin
//  RegisterComponents('Heobject',[TCtnHECDON50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECDON_detail,TCustCtnHECDON_detail,TCtnHECDON_detail]);
  except
  end;
end.
