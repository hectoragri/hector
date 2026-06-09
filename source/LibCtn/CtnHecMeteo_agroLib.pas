{ 21/12/2016 23:06:54 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.103)  }
{ 13/12/2016 23:32:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 04/12/2016 23:31:40 (GMT+1:00) > [escriou3] checked in   }
unit CtnHecMeteo_agroLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECMeteo_agro = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : String;
    procedure SetIDENTOBJ (Value : String);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
  public
    procedure DoReport (Report:TComponent); override;
 end;


  TCustCtnHECMeteo_agro = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : String;
    FIDOBJ : integer;
    FIDRECORD : longint;
    FIDParametre : longint;
    FDateValeur : TDateTime;
    FValeur : Double;
    FIdUnite : longint;
    procedure SetIDENTOBJ (Value : String);
    procedure setDateValeur(const Value: TDateTime);
    procedure setIDOBJ(const Value: integer);
    procedure setIDParametre(const Value: longint);
    procedure setIDUnite(const Value: longint);
    procedure setValeur(const Value: Double);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : integer read FIDOBJ write setIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDParametre : longint read FIDParametre write setIDParametre;
    Property DateValeur : TDateTime read FDateValeur write setDateValeur;
    Property Valeur : Double read FValeur write setValeur;
    Property IDUnite : longint read FIDUnite write setIDUnite;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJ : integer read FIDOBJ write FIDOBJ;
    Property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _04_IDParametre : longint read FIDParametre write FIDParametre;
    Property _06_DateValeur : TDateTime read FDateValeur write FDateValeur;
    Property _10_Valeur : Double read FValeur write FValeur;
    Property _12_IDUnite : longint read FIDUnite write FIDUnite;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECMeteo_agro = class(TCustCtnHECMeteo_agro)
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
  CtnSysTools;

constructor TCustCtnHecMeteo_agro.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'datevaleur, idparametre asc';
end;

procedure TCustCtnHecMeteo_agro.SetIDENTOBJ (Value : String);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHECMeteo_agro.setIDOBJ(const Value: integer);
begin
  if value <> fIdObj then modified := true;
  FIDOBJ := Value;
end;

procedure TCustCtnHECMeteo_agro.setIDParametre(const Value: longint);
begin
  if value <> fIdParametre then modified := true;
  FIDParametre := Value;
end;

procedure TCustCtnHECMeteo_agro.setIDUnite(const Value: longint);
begin
  if value <> fIdUnite then modified := true;
  FIDUnite := Value;
end;

procedure TCustCtnHECMeteo_agro.setDateValeur(const Value: TDateTime);
begin
  if value <> fDateValeur then modified := true;
  FDateValeur := Value;
end;

procedure TCustCtnHECMeteo_agro.setValeur(const Value: Double);
begin
  if value <> fValeur then modified := true;
  FValeur := Value;
end;


class procedure TCustCtnHecMeteo_agro.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDParametre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Paramétre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeDonneeCalculMeteo;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Valeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idunite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateValeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Data valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHecMeteo_agro.SetupChildCtnObject (Owner : TCtnObjectList);
var
  attr : TAttribute;

begin
//  Idobj := Owner.CreateNewIdObject(nil);

(*
  Attr := AttributeByName('idcampagne');
  IDCAMPAGNE := Dictionnaires.LibelleReduitToID(attr.FieldInfo.IDDictionary,YearToString(now),'');
*)
end;

procedure TCustCtnHecMeteo_agro.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECMeteo_agro.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecMeteo_agro;
end;

function TCtnHECMeteo_agro.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMeteo_agro.GetTableName : String;
begin
  Result := 'HECMETEO_AGRO';
end;


{ TMasterCtnHECMeteo_agro }

constructor TMasterCtnHECMeteo_agro.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECMeteo_agro.DoReport(Report: TComponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('INFO');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

procedure TMasterCtnHECMeteo_agro.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECMeteo_agro.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECMeteo_agro.SetIDENTOBJ(Value: String);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECMeteo_agro,TMasterCtnHECMeteo_agro]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHecMeteo_agro,TCtnHECMeteo_agro,TMasterCtnHECMeteo_agro]);
  except
  end;
end.
