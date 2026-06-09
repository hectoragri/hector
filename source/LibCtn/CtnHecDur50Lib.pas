{ 20/04/2016 20:54:40 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/01/2012 00:34:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:43 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 19:02:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDur50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDUR50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDOBJ : word;
    FIDORDRE : longint;
    FIDRECORD : longint;
    FIDTYPECULTURE : longint;
    FSURFACE : Double;
    FSURFACEIRR : Double;
    FNOMBREPARCELLE : longint;
    FRendement : Double;
    FIdUnite_rdt : longint;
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
    Property IDTYPECULTURE : longint read FIDTYPECULTURE write FIDTYPECULTURE;
    Property SURFACE : Double read FSURFACE write FSURFACE;
    Property SURFACEIRR : Double read FSURFACEIRR write FSURFACEIRR;
    Property NOMBREPARCELLE : longint read FNOMBREPARCELLE write FNOMBREPARCELLE;
    Property Rendement : Double read FRendement write FRendement;
    Property IdUnite_rdt : longint read FIDUnite_rdt write FIDUnite_rdt;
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
    Property _05_IDTYPECULTURE : longint read FIDTYPECULTURE write FIDTYPECULTURE;
    Property _06_SURFACE : Double read FSURFACE write FSURFACE;
    Property _07_SURFACEIRR : Double read FSURFACEIRR write FSURFACEIRR;
    Property _08_NOMBREPARCELLE : longint read FNOMBREPARCELLE write FNOMBREPARCELLE;
    Property _20_Rendement : Double read FRendement write FRendement;
    Property _24_IdUnite_rdt : longint read FIDUnite_rdt write FIDUnite_rdt;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDUR50 = class(TCustCtnHECDUR50)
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

constructor TCustCtnHECDUR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 3;
end;

procedure TCustCtnHECDUR50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECDUR50.SetupFieldsProperties;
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
   with FieldInfoByName ('IDTYPECULTURE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SURFACE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Surface';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('SURFACEIRR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Surface irriguée';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('rendement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Rendement culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idunite_rdt') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Unité Rendement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesureRendement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NOMBREPARCELLE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre parcelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDUR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECDUR50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);
end;

class function TCustCtnHECDUR50.GetCtnClassID: string;
begin
  Result := '{5A993945-0988-443C-821F-4BC3AF82964B}';
end;

function TCtnHECDUR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDUR50;
end;

function TCtnHECDUR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDUR50.GetTableName : String;
begin
  Result := 'HECDUR50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDUR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDUR50,TCtnHECDUR50]);
  except
  end;
//  RegisterInformationForm (IDInfoDescriptionCulture,nil,tfGrand,'',TCtnHECDUR50);
finalization
//  UnRegisterInformationForm (IDInfoDescriptionCulture);
end.
