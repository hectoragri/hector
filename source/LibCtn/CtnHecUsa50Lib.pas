{ 10/07/2014 11:08:53 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 17/01/2011 23:08:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:59:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:18:31 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecUsa50Lib;

interface

uses
{$ifdef UseGnuGetText}
  GnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECUSA50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
  public
    procedure DoReport (Report:TComponent); override;
 end;

  TCustCtnHECUSA50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDORDRE : longint;
    FIDCULTURE : longint;
    FIDTYPEENNEMI : longint;
    FIDENNEMI : longint;
    FIDSTADE : longint;
    FDOSE : Double;
    FIDUNITE : longint;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property IDCULTURE : longint read FIDCULTURE write FIDCULTURE;
    Property IDTYPEENNEMI : longint read FIDTYPEENNEMI write FIDTYPEENNEMI;
    Property IDENNEMI : longint read FIDENNEMI write FIDENNEMI;
    Property IDSTADE : longint read FIDSTADE write FIDSTADE;
    Property DOSE : Double read FDOSE write FDOSE;
    Property IDUNITE : longint read FIDUNITE write FIDUNITE;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_IDORDRE : longint read FIDORDRE write FIDORDRE;
    Property _04_IDCULTURE : longint read FIDCULTURE write FIDCULTURE;
    Property _05_IDTYPEENNEMI : longint read FIDTYPEENNEMI write FIDTYPEENNEMI;
    Property _06_IDENNEMI : longint read FIDENNEMI write FIDENNEMI;
    Property _07_IDSTADE : longint read FIDSTADE write FIDSTADE;
    Property _08_DOSE : Double read FDOSE write FDOSE;
    Property _09_IDUNITE : longint read FIDUNITE write FIDUNITE;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECUSA50 = class(TCustCtnHECUSA50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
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
  CtnConsts,CtnDBTools,IDDictios,Dictios,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
  CtnSysTools,Constantes;

constructor TMasterCtnHECUSA50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECUSA50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TMasterCtnHECUSA50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECUSA50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECUSA50.Doreport(report:TComponent);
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

constructor TCustCtnHECUSA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECUSA50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECUSA50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDTYPEENNEMI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Ennemi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeEnnemi;
     ChildLinkDictionary := 'IDENNEMI';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDCULTURE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDENNEMI') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Ennemi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicInsectesRavageurs;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDSTADE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Stade de la culture';
     EditMask := '';
     Visible := true;
     Dictionary := diDicStadeBetterave;// stade de la culture pour l'usage d'un ppp diDicStadesEnnemi;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DOSE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Dose';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDUNITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;  // unité d'usage du ppp
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECUSA50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
  IDCulture := idBetteraveSucriere;
end;

procedure TCustCtnHECUSA50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECUSA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECUSA50;
end;

function TCtnHECUSA50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECUSA50.GetTableName : String;
begin
  Result := 'HECUSA50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECUSA50,TMasterCtnHECUSA50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECUSA50,TCtnHECUSA50]);
    RegisterClasses([TMasterCtnHECUSA50]);
  except
  end;
end.
