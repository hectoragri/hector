{ 08/05/2018 22:32:43 (GMT+2:00) > [herve.escriou] checked in   }
{ 17/01/2011 23:08:30 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 07/12/2006 16:23:41 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 21/02/2005 14:57:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 03/11/2004 18:17:03 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 20/09/2004 18:46:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 12:05:19 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecVen50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECVEN50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJ : word;
    FIDORDRE : longint;
    FIDRECORD : longint;
    FIDCAMPAGNE : longint;
    FIDLISTEITB : longint;
    FVENTES : Double;
    FTYPECOMMERCIAL : AnsiString;
    FOrdreTirage : integer;
    FPRIXSTANDARD : Double;
    procedure SetIDENTOBJ (Value : AnsiString);
    procedure SetIDOBJ (Value : word);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : word read FIDOBJ write setIDOBJ;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    Property IDLISTEITB : longint read FIDLISTEITB write FIDLISTEITB;
    Property VENTES : Double read FVENTES write FVENTES;
    property TypeCommercial : AnsiString read FTYPECOMMERCIAL write FTYPECOMMERCIAL;
    Property Ordretirage : integer read FOrdreTirage write FOrdreTirage;
    property PrixStandard : double read FPrixStandard write FPrixStandard;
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
    Property _01_IDOBJ : word read FIDOBJ write setIDOBJ;
    Property _02_IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    Property _05_IDLISTEITB : longint read FIDLISTEITB write FIDLISTEITB;
    Property _06_VENTES : Double read FVENTES write FVENTES;
    property _07_TypeCommercial : AnsiString read FTYPECOMMERCIAL write FTYPECOMMERCIAL;
    Property _08_Ordretirage : integer read FOrdreTirage write FOrdreTirage;
    property _09_PrixStandard : double read FPrixStandard write FPrixStandard;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECVEN50 = class(TCustCtnHECVEN50)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios, Constantes,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
  CtnSysTools;

constructor TCustCtnHECVEN50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'idordre desc';
end;

procedure TCustCtnHECVEN50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
     If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECVEN50.SetIDOBJ(Value: word);
begin
  if not Modified then
     If Value <> FIDOBJ then Modified:=True;
  FIDOBJ := Value;
end;

class procedure TCustCtnHECVEN50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDCAMPAGNE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Campagne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCampagnes;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDLISTEITB') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Liste ITB';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeVarieteITB;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VENTES') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ventes % camp. suivante';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TYPECOMMERCIAL') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Type';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size :=8;
   end;
   with FieldInfoByName ('ORDRETIRAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Ordre Liste';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PRIXSTANDARD') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Prix standard';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECVEN50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;
  attr : TAttribute;

begin
//  Idobj := Owner.CreateNewIdObject(nil);
  if owner <> nil then
     o := Owner.FirstObject;

  Attr := AttributeByName('idcampagne');
  if o <> nil then
     begin
       IDCAMPAGNE := Dictionnaires.LibelleReduitToID(attr.FieldInfo.IDDictionary,cLangage,0,YearToString(now),''); //TCustCtnHecVen50(o).IdCampagne;
       IDLISTEITB := TCustCtnHecVen50(o).IDLISTEITB;
     end
   else
     begin
       IDCAMPAGNE := Dictionnaires.LibelleReduitToID(attr.FieldInfo.IDDictionary,cLangage,0,YearToString(now),'');
     end;
end;

procedure TCustCtnHECVEN50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECVEN50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECVEN50;
end;

function TCtnHECVen50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECVEN50.GetTableName : String;
begin
  Result := 'HECVEN50';
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECVEN50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECVEN50,TCtnHECVEN50]);
  except
  end;
end.
