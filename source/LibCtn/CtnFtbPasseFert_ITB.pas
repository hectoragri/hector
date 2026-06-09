{ 19/09/2016 23:19:31 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 13/11/2011 18:29:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{$include directives.pas}
unit CtnFtbPasseFert_ITB;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, wpToolsInterface, HeCtn, ctnsystools;

   (* Classe ancêtre utilisée comme classe détail*)
type
	TStringArray = array of string;

type
  TMasterCtnFtbPasseFert_ITB = class(TCustomCtnObject)
  private
    FNumVersion: integer;
    FTypeFerti: integer;
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor destroy; override;
    property NumVersion: integer read FNumVersion write FNumVersion;
  	property TypeFerti: integer read FTypeFerti write FTypeFerti;
    function getPfItb(tValue: double): integer;
    function viewSeuils(): TStringArray;
  published
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property _00_NumVersion : integer read FNumVersion write FNumVersion;
    property _01_TypeFerti : integer read FTypeFerti write FTypeFerti;
 end;

  TCustCtnFtbPasseFert_ITB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FNumVersion: integer;
    FTypeFerti: integer;
    FPasseFertITB: integer;
  	FOperateurMin: integer;
    FMinValue: double;
  	FOperateurMax: integer;
    FMaxValue: double;
    function processOperation(tValue, refValue:double; tOperator: string):boolean;
    function showInterval:string;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    property NumVersion: integer read FNumVersion write FNumVersion;
  	property TypeFerti: integer read FTypeFerti write FTypeFerti;
    property PasseFertITB : integer read FPasseFertITB write FPasseFertITB;
    property OperateurMin: integer read FOperateurMin write FOperateurMin;
    property MinValue: double read FMinValue write FMinValue;
    property OperateurMax: integer read FOperateurMax write FOperateurMax;
    property MaxValue: double read FMaxValue write FMaxValue;
    property asString: string read showInterval;
    function isValueIncluded(aValue: double): boolean;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property _00_NumVersion: integer read FNumVersion write FNumVersion;
  	property _01_TypeFerti : integer read FTypeFerti write FTypeFerti;
    property _02_PasseFertITB : integer read FPasseFertITB write FPasseFertITB;
    property _03_OperateurMin: integer read FOperateurMin write FOperateurMin;
    property _04_MinValue: double read FMinValue write FMinValue;
    property _05_OperateurMax: integer read FOperateurMax write FOperateurMax;
    property _06_MaxValue: double read FMaxValue write FMaxValue;
  end;

  (* Classe composant *)
type
  TCtnFtbPasseFert_ITB = class(TCustCtnFtbPasseFert_ITB)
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
  DebugTools,
  CtnDBTools,
  IDDictios,
  Dictios,
  CtnConsts,
  StrUtils,
  LibTools;


constructor TMasterCtnFtbPasseFert_ITB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;

end;

destructor TMasterCtnFtbPasseFert_ITB.Destroy;
begin
  inherited Destroy;
end;

function TMasterCtnFtbPasseFert_ITB.getPfItb(tValue: double): integer;
var
  i: Integer;
  tPasseFert: TCustCtnFtbPasseFert_ITB;
begin
	result := 0;
	try
    if self.CtnDetail <> nil then
    begin
      if self.CtnDetail.CountDetail > 0 then
      begin
        for i := 0 to self.CtnList.Count -1 do
        begin
          tPasseFert := self.CtnList[i] as TCustCtnFtbPasseFert_ITB;
          if tPasseFert.isValueIncluded(tValue) then
          begin
            result := tPasseFert.AttributeByName('passeFertItb').AsInteger;
            exit;
          end;
        end;
      end;
    end
  	else
    begin
      raise Exception.Create(self.classname + '.getPfItb: Erreur lors du chargement.');
    end;
  except
  	begin
	  	WriteDebugInfo(self.ClassName + '.getPfItb');
    end;
  end;
end;

procedure TMasterCtnFtbPasseFert_ITB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnFtbPasseFert_ITB.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := true;
       CtnList.CtnDetail.CtnMasterFields := 'numversion; typeferti;';
       CtnList.CtnDetail.CreateCtnLink := false;
     end;
  inherited SetCreateCtnLink (value);
end;

function TMasterCtnFtbPasseFert_ITB.viewSeuils: TStringArray;
var
	aSeuil: TCtnFtbPasseFert_ITB;
  i: Integer;
  tabStrSeuils: TStringArray;
begin
  WriteDebugInfo('viewSeuils CtnList.count = ' + intToStr(CtnList.Count));
  if CtnList.Count > 0 then
  begin
    SetLength(tabStrSeuils, ctnList.Count);
    for i := 0 to ctnList.Count - 1 do
    begin
      aSeuil := TCtnFtbPasseFert_ITB(ctnList[i]);
      tabStrSeuils[i] := aSeuil.asString;
      WriteDebugInfo('viewSeuils seuil.asString:'+tabStrSeuils[i]);
    end;
    result := tabStrSeuils;
  end;
end;

constructor TCustCtnFtbPasseFert_ITB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
  SQLOrderByStatement := 'minValue';
end;

class procedure TCustCtnFtbPasseFert_ITB.SetupFieldsProperties;
begin
   with FieldInfoByName ('numversion') do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName ('passefertitb') do
   begin
     Dictionary := diDicPfItb;
     Visible := false;
   end;
   with FieldInfoByName ('operateurmin') do
   begin
     Dictionary := diDicOpCmp;
     Visible := false;
   end;
   with FieldInfoByName ('min') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('operateurmax') do
   begin
   	 Dictionary := diDicOpCmp;
     Visible := false;
   end;
   with FieldInfoByName ('max') do
   begin
			Visible := false;
   end;
end;


function TCustCtnFtbPasseFert_ITB.isValueIncluded(aValue: double): boolean;
begin
	result := false;
  if processOperation(aValue, AttributeByName('minValue').AsFloat, AttributeByName('operateurMin').AsDictioItemReduit) then
  begin
  	if AttributeByName('operateurMax').AsInteger <> 0 then
    begin
      if processOperation(aValue, AttributeByName('maxValue').AsFloat, AttributeByName('operateurMax').AsDictioItemReduit ) then
        result := true;
    end
    else
      result := true;
  end;
end;

function TCustCtnFtbPasseFert_ITB.processOperation(tValue, refValue: double; tOperator: string): boolean;
begin
  if tOperator <> '' then
  begin
    case AnsiIndexStr(tOperator, ['<', '<=', '>','>=']) of
      0 : result := tValue <  refValue;
      1 : result := tValue <= refValue;
      2 : result := tValue <  refValue;
      3 : result := tValue >= refValue;
      -1 : result := false;
    end;
  end;
end;

function TCustCtnFtbPasseFert_ITB.showInterval: string;
begin
	result := '';
  result := attributeByName('passefertitb').AsDictioItem+': b '
  				+attributeByName('operateurMin').AsDictioItemReduit + attributeByName('minValue').AsString;
  if attributeByName('operateurMax').AsInteger <> 0 then
		result := result + ' et b '+ attributeByName('operateurMax').AsDictioItemReduit+attributeByName('maxValue').AsString;
end;

procedure TCustCtnFtbPasseFert_ITB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  FPasseFertITB := Owner.CreateNewIdObject(nil);
end;

function TCtnFtbPasseFert_ITB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnFtbPasseFert_ITB;
end;

function TCtnFtbPasseFert_ITB.getAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;


function TCtnFtbPasseFert_ITB.GetTableName : String;
begin
  Result := 'FERTIBET_PASSEFERT_ITB_SEUIL';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnFtbPasseFert_ITB]);
  RegisterComponents(stHeobject,[TMasterCtnFtbPasseFert_ITB]);
end;


Initialization
  try
    RegisterClasses([TCustCtnFtbPasseFert_ITB,TCtnFtbPasseFert_ITB]);
    RegisterClasses([TMasterCtnFtbPasseFert_ITB]);
  except
  end;
end.

