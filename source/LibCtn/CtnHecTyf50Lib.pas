{ 17/01/2011 23:08:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 12/09/2010 23:47:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/09/2004 18:50:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:21:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/07/2003 13:24:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
unit CtnHecTyf50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  DB,
{$ifndef HectorLib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTYF50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDRECORDDONNEE : longint;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDORDRE : longint;
    FNOMVARIABLE : AnsiString;
    FIDDONNEE : longint;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetIDDonnee (Value : longint);
    procedure SetNomVariable (Value : AnsiString);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDRECORDDONNEE : longint read FIDRECORDDONNEE write FIDRECORDDONNEE;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property NOMVARIABLE : AnsiString read FNOMVARIABLE write SetNomVariable;
    Property IDDONNEE : longint read FIDDONNEE write SetIDDonnee;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDRECORDDONNEE : longint read FIDRECORDDONNEE write FIDRECORDDONNEE;
    Property _02_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property _05_NOMVARIABLE : AnsiString read FNOMVARIABLE write SetNomVariable;
    Property _06_IDDONNEE : longint read FIDDONNEE write SetIDDonnee;
  public
    Utile : boolean;
    StatistiqueDonnee : TObject;
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECTYF50 = class(TCustCtnHECTYF50)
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

  (* Classe composant *)
type
  TCtnHECTYP_COVARIABLE = class(TCustCtnHECTYF50)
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
  CtnConsts,Constantes,CtnDBTools,IDDictios,Dictios,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
{$ifndef HectorLib}
 ObjetsBlocDefEssai,
{$endif}
 CtnSysTools;

constructor TCustCtnHECTYF50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 3;
end;

destructor TCustCtnHECTYF50.Destroy;
begin
  if StatistiqueDonnee <> nil then
     StatistiqueDonnee.Free;
  StatistiqueDonnee := nil;
  inherited Destroy;
end;

procedure TCustCtnHECTYF50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECTYF50.SetIDDonnee (Value : longint);
begin
  if not Modified then
  If Value <> FIDDonnee then Modified:=True;
  FIDDonnee := Value;
end;

procedure TCustCtnHECTYF50.SetNomVariable (Value : AnsiString);
begin
  if not Modified then
  If Value <> FNomVariable then Modified:=True;
  FNomVariable := Value;
end;


class procedure TCustCtnHECTYF50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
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
     Size :=8;
   end;
   with FieldInfoByName ('IDRECORDDONNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDOBJ) do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIDRECORD) do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIDORDRE) do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NOMVARIABLE') do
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
     Size :=8;
   end;
   with FieldInfoByName ('IDDONNEE') do
   begin
     Visible := false;
   end;
end;

procedure TCustCtnHECTYF50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECTYF50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECTYF50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTYF50;
end;

function TCtnHECTYF50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTYF50.GetTableName : String;
begin
  Result := 'HECTYF50';
end;


function TCtnHECTYP_COVARIABLE.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTYF50;
end;

function TCtnHECTYP_COVARIABLE.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTYP_COVARIABLE.GetTableName : String;
begin
  Result := 'HECTYP_COVARIABLE';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTYF50,TCtnHECTYP_COVARIABLE]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTYF50,TCtnHECTYF50,TCtnHECTYP_COVARIABLE]);
  except
  end;
end.
