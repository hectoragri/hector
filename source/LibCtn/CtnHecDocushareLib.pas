{ 20/12/2011 17:05:00 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 17/01/2011 23:06:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 04/01/2005 14:53:17 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 14:30:09 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 14:13:39 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit CtnHecDocushareLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDocushare = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FUrl : AnsiString;
    procedure SetIdentObj (Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Url : AnsiString read FUrl write FUrl;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _03_IdObj : word read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_Url : AnsiString read FUrl write FUrl;
  protected
    { Déclarations protégées }
    function GetTableName: String; override;
    function GetAliasDatabase: String; override;
  public
    procedure DoReport (Report : TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDocushare = class(TCustCtnHECDocushare)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TMasterCtnHECDocushare = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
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
  Public
  end;

procedure Register;


implementation
uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools,CtnHECLOC50Lib;


constructor TCustCtnHECDocushare.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  SQLOrderByStatement := 'IDOBJ ASC';
  KeyFieldCount:=3;
end;

class procedure TCustCtnHECDocushare.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('url') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 300;
     DisplayLabel := 'Url Docushare';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 400;
   end;
end;

procedure TCustCtnHECDocushare.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECDocushare.DoReport(report:TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
  Ligne      : AnsiString;
{$endif}

begin
{$ifdef UseWpTools}
{$endif}
end;

function TCustCtnHECDocushare.GetTableName: String;
begin
  Result:='HECDOCUSHARE';
end;

function TCustCtnHECDocushare.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TCustCtnHECDocushare.GetCtnClassID: string;
begin
  Result := '{E17482B2-22CB-462F-8806-F89F83D4C1FB}';
end;

function TCtnHECDocushare.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDocushare;
end;

procedure TCustCtnHECDocushare.SetIdentObj(Value: AnsiString);
begin
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

constructor TMasterCtnHECDocushare.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECDocushare.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TMasterCtnHECDocushare.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := true;
     Size :=8;
   end;
   with FieldInfoByName (stIdObjLoc) do
   begin
     Visible := true;
   end;
end;

class function TMasterCtnHECDocushare.GetCtnClassID: string;
begin
  Result := '{1D0F7CE4-5293-48C0-BDC2-33DB4B96B146}';
end;

procedure TMasterCtnHECDocushare.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDocushare.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDocushare]);
  RegisterComponents(stHeobject,[TMasterCtnHecDocushare]);
end;



Initialization
  try
    RegisterClasses([TCustCtnHECDocushare,TCtnHECDocushare]);
    RegisterClasses([TMasterCtnHECDocushare]);
  except
  end;
  RegisterInformationForm (IDInfoDocushare,nil,tfGrand,'',TMasterCtnHecDocushare);
finalization
  UnRegisterInformationForm (IDInfoDocushare);
end.
