{ 07/01/2012 13:46:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 19:03:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDLE50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDLE50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : word;
    FIDORDRE : longint;
    FIDRECORD : longint;
    FIDTYPEELEVAGE : longint;
    FUGB : Double;
    FNOMBRETETES : longint;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDOBJ : word read FIDOBJ write FIDOBJ;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDTYPEELEVAGE : longint read FIDTYPEELEVAGE write FIDTYPEELEVAGE;
    Property UGB : Double read FUGB write FUGB;
    Property NOMBRETETES : longint read FNOMBRETETES write FNOMBRETETES;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _02_IDOBJ : word read FIDOBJ write FIDOBJ;
    Property _03_IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property _04_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _05_IDTYPEELEVAGE : longint read FIDTYPEELEVAGE write FIDTYPEELEVAGE;
    Property _06_UGB : Double read FUGB write FUGB;
    Property _08_NOMBRETETES : longint read FNOMBRETETES write FNOMBRETETES;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDLE50 = class(TCustCtnHECDLE50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetaliasDatabase : String; override;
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
  CtnConsts,CtnDbTools,IDDictios,Dictios,
  constantes,CtnSysTools;

constructor TCustCtnHECDLE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 3;
end;

procedure TCustCtnHECDLE50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECDLE50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IDOBJLOC') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDOBJ) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDORDRE) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDTYPEELEVAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type élevage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeElevage;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('UGB') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre UGB';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;

   with FieldInfoByName ('NOMBRETETES') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre têtes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDLE50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECDLE50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

class function TCustCtnHECDLE50.GetCtnClassID: string;
begin
  Result := '{352CCB86-55CE-4FE5-8CBC-305B26BA5D3F}';
end;

function TCtnHECDLE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDLE50;
end;

function TCtnHECDLE50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDLE50.GetTableName : String;
begin
  Result := 'HECDLE50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDLE50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDLE50,TCtnHECDLE50]);
  except
  end;
//  RegisterInformationForm (IDInfoDescriptionElevage,nil,tfpetit,'',TCtnHECDLE50);
finalization
//  UnRegisterInformationForm (IDInfoDescriptionElevage);
end.
 