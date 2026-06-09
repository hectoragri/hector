{ 19/09/2016 22:56:19 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/09/2016 22:55:01 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 21/12/2011 00:37:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 18/12/2011 22:39:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/11/2011 23:33:11 (GMT+1:00) > [escriou2] checked in   }
{ 17/01/2011 23:07:57 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 21/02/2005 14:55:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 05/01/2004 12:02:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/08/2003 18:11:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecLoc_Class;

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
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECLoc_Class = class(TCustomCtnObject)
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    constructor Create (AOwner : TComponent); override;
  end;


   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECLoc_Class = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdObjLoc : longint;
    FIdRecord : longint;
    FTableName : AnsiString;
    FClassName : AnsiString;
    FDescription : TCtnMemoField;
    FIdObjLocParenNode : longint;
    FIdObjLocParenList : longint;
    FDateModification : TDatetime;
    FIdObjLocParentList: longint;
    FIdObjLocParentNode: longint;
    fClassId : ansistring;
    procedure setClassName(const Value: AnsiString);
    procedure SetIdObjloc(value: Integer);
    procedure setTableName(const Value: AnsiString);
    procedure setclassid(const Value: AnsiString);
    procedure setDateModification(const Value: TDateTime);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property TableName : AnsiString read FTableName write setTableName;
    Property ClassName : AnsiString read FClassName write setClassName;
    Property Description : TCtnMemoField read FDescription write FDescription;
    Property IdObjLocParentNode : longint read FIdObjLocParentNode write FIdObjLocParentNode;
    Property IdObjLocParentList : longint read FIdObjLocParentList write FIdObjLocParentList;
    Property DateModification : TDateTime read FDateModification write setDateModification;
    Property classid : AnsiString read Fclassid write setclassid;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_TableName : AnsiString read FTableName write setTableName;
    Property _03_ClassName : AnsiString read FClassName write setClassName;
    Property _04_Description : TCtnMemoField read FDescription write FDescription;
    Property _05_IdObjLocParentNode : longint read FIdObjLocParentNode write FIdObjLocParentNode;
    Property _06_IdObjLocParentList : longint read FIdObjLocParentList write FIdObjLocParentList;
    Property _07_DateModification : TDateTime read FDateModification write setDateModification;
    Property _20_classid : AnsiString read Fclassid write setclassid;
  public
  end;


  (* Classe composant *)
type
  TCtnHECLOC_Class = class(TCustCtnHECLoc_Class)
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
  Dictios,IdDictios,CtnConsts,Constantes,
  CtnDBTools, ctnSysTools;


constructor TCustCtnHECLoc_Class.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=1;
end;

class function TCustCtnHECLoc_Class.GetCtnClassID: string;
begin
  Result := '{B20E102A-2E83-48F6-9A0E-8F2FED3C2996}';
end;

procedure TCustCtnHECLoc_Class.setclassid(const Value: AnsiString);
begin
  if FClassid <> value then Modified := true;
  Fclassid := Value;
end;

procedure TCustCtnHECLoc_Class.setClassName(const Value: AnsiString);
begin
  if FClassName <> value then Modified := true;
  FClassName := value;
end;

procedure TCustCtnHECLoc_Class.setDateModification(const Value: TDateTime);
begin
  if FDateModification <> value then Modified := true;
  FDateModification := Value;
end;

procedure TCustCtnHECLoc_Class.SetIdObjloc(value: longint);
begin
  if FIdObjloc <> value then Modified := true;
  FIdObjloc := value;
end;



procedure TCustCtnHECLoc_Class.setTableName(const Value: AnsiString);
begin
  if FTableName <> value then Modified := true;
  FTableName := value;
end;

class procedure TCustCtnHECLoc_Class.SetupFieldsProperties;
begin
   with FieldInfoByName ('idobjloc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECLoc_Class.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECLoc_Class.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECLoc_Class.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECLoc_Class;
end;

function TCtnHECLoc_Class.GetTableName: String;
begin
   result:='HECLOC_CLASSE';
end;




{ TMasterCtnHECLoc_Class }

constructor TMasterCtnHECLoc_Class.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount:=0;
end;

class function TMasterCtnHECLoc_Class.GetCtnClassID: string;
begin
  Result := '{49E8C624-6AA8-4246-9554-ADC2F80FD841}';
end;

procedure TMasterCtnHECLoc_Class.SetCreateCtnLink(value: boolean);
begin
  inherited;

end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECLoc_Class,TMasterCtnHECLoc_Class]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECLoc_Class,TCtnHECLoc_Class,TMasterCtnHECLoc_Class]);
  except
  end;

finalization
end.
