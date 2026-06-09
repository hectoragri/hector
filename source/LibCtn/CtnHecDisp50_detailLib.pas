{ 17/01/2011 23:06:21 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 14/08/2010 20:00:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2010 17:50:22 (GMT+2:00) > [escriou2] checked in   }
{ 18/03/2002 18:06:15 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecDisp50_DetailLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDis_detail = class;
  TCtnHECDis_detail = class;
  TMasterCtnHECDIs_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    fIdFacteur : integer;
    procedure SetIdentObj (value : AnsiString);
    function getValeurs(fact,lig, col: integer): integer;
    procedure setValeurs(fact,lig, col: integer; const Value: integer);
  private
    procedure setIdFacteur(const Value: integer);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property idFacteur : integer read FidFacteur write setIdFacteur;
  published
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _02_idFacteur : integer read FidFacteur write setIdFacteur;
  private
    function getParcelle (fact,lig,col : integer) : TCustCtnHecDis_detail;
  published
  public
    property Valeurs[fact,lig,col : integer] : integer read getValeurs write setValeurs; default;
  end;



  TCustCtnHECDIS_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    fidfacteur :integer;
    fidObj : integer;
    FIdRecord : longint;
    flig : integer;
    fcol : integer;
    fvaleur : integer;
    FIdVersion : longint;
    FDateModification : TDate;
    procedure SetIdentObj (value : AnsiString);
    procedure setCol(const Value: integer);
    procedure setIdFacteur(const Value: integer);
    procedure setIdObj(const Value: integer);
    procedure setLig(const Value: integer);
    procedure setValeur(const Value: integer);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property idFacteur : integer read FidFacteur write setIdFacteur;
    Property IdObj : integer read FIdObj write setIdObj;
    Property Lig : integer read FLig write setLig;
    Property Col : integer read FCol write setCol;
    Property Valeur : integer read FValeur write setValeur;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdVersion : longint read FIdVersion write FIdVersion;
    Property DateModification : TDate read FDateModification write FDateModification;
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
    Property _02_idFacteur : integer read FIdFacteur write setIdFacteur;
    Property _04_IdObj : integer read FIdObj write setIdObj;
    Property _05_IdRecord : longint read FIdRecord write FIdRecord;
    Property _06_Lig : integer read FLig write setLig;
    Property _08_Col : integer read FCol write setCol;
    Property _10_Valeur : integer read FValeur write setValeur;
  private
    function CalculeNumeroParcelle (fact,lig,col : integer) : integer;
  end;


  (* Classe composant *)
  TCtnHECDIS_detail = class(TCustCtnHECDIS_detail)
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
  CtnDbTools,IDDictios,CtnConsts,Variants;

{ TMasterCtnHECDIs_detail }

constructor TMasterCtnHECDIs_detail.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

function TMasterCtnHECDIs_detail.getParcelle(fact, lig, col: integer): TCustCtnHecDis_detail;
begin
  Result := nil;
  if ctnList = nil then exit;
  Result := CtnList.locate ('idfacteur;lig;col',VarArrayOf([fact,lig,col])) as TCustCtnHecDis_detail;
end;

function TMasterCtnHECDIs_detail.getValeurs(fact, lig, col: integer): integer;
var
  o : TCustCtnHecDis_detail;

begin
  Result := 0;
  o := GetParcelle(fact,lig,col);
  if o <> nil then
     Result := o.Valeur;
end;

procedure TMasterCtnHECDIs_detail.SetCreateCtnLink(value: boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDis_detail.CreateWithDataset (Self);
       CtnList.CtnDetail.LinkFieldbyName := False;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECDIs_detail.SetIdentObj(value: AnsiString);
begin
  if Value = FIdentObj then exit;
  Modified := true;
  FIdentObj := Value;
  if Assigned (CtnList) then
     if Assigned (CtnList.CtnDetail) then
        with CtnList.CtnDetail as TCtnHecDis_detail do SetIdentobj (value);
end;

procedure TMasterCtnHECDIs_detail.setIdFacteur(const Value: integer);
begin
  if FidFacteur = Value then exit;
  Modified := true;
  FidFacteur := Value;
  if fIdFacteur = -1  then
     KeyFieldCount := 2
   else
      KeyFieldCount := 1;
end;

class procedure TMasterCtnHECDIs_detail.SetupFieldsProperties;
begin
  inherited;

end;

procedure TMasterCtnHECDIs_detail.setValeurs(fact, lig, col: integer; const Value: integer);
var
  o : TCustCtnHecDis_detail;

begin
  o := GetParcelle(fact,lig,col);
  if o <> nil then
     o.Valeur := value
   else
     begin
       o := self.LCreateAndAddCtnObject as TCustCtnHecDis_detail;
       o.IdFacteur := fact;
       o.lig := lig;
       o.Col := col;
       o.Valeur := value;
     end;
end;



constructor TCustCtnHECDIS_detail.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 3;
end;

class procedure TCustCtnHECDIS_detail.SetupFieldsProperties;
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

procedure TCustCtnHECDIS_detail.setValeur(const Value: integer);
begin
  if FValeur = Value then exit;
  Modified := true;
  FValeur := Value;
end;

procedure TCustCtnHECDIS_detail.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECDIS_detail.setCol(const Value: integer);
begin
  if FCol = Value then exit;
  Modified := true;
  FCol := Value;
  fIdObj := CalculeNumeroParcelle (fidfacteur,fLig,fCol);
end;

procedure TCustCtnHECDIS_detail.setIdFacteur(const Value: integer);
begin
  if FidFacteur = Value then exit;
  Modified := true;
  FidFacteur := Value;
  fIdObj := CalculeNumeroParcelle (fidfacteur,fLig,fCol);
end;

procedure TCustCtnHECDIS_detail.SetIdentObj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
  FIdrecord := 0;
end;

procedure TCustCtnHECDIS_detail.setIdObj(const Value: integer);
begin
  FIdObj := Value;
end;

procedure TCustCtnHECDIS_detail.setLig(const Value: integer);
begin
  if Flig = Value then exit;
  Modified := true;
  FLig := Value;
  fIdObj := CalculeNumeroParcelle (fidfacteur,fLig,fCol);
end;

function TCustCtnHECDis_detail.CalculeNumeroParcelle(fact,lig, col: integer): integer;
var
  v : double;

begin
  if col<100 then
     v := (lig*100)+Col
   else
     v := (lig*1000)+Col;
   Result := trunc(v);
   v := fact*1000000;
   if v < 0 then
      Result := -Result +trunc(v)
    else
      Result := Result +trunc(v);
end;

function TCtnHECDIS_detail.GetTableName : String;
begin
  Result := 'HECDISP50_DETAIL';
end;

function TCtnHECDIS_detail.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDIS_detail.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDIS_detail;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECDIS_detail]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHECDIs_detail,TCustCtnHECDIS_detail,TCtnHECDIS_detail]);
  except
  end;
end.
