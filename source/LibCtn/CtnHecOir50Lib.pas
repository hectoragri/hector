{ 17/01/2011 23:07:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/05/2005 13:54:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:59:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecOir50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  wpToolsInterface, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECOIR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    Procedure SetIdentObj(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
  Public
    Procedure Doreport(Report:TComponent); Override;
  end;

  TCustCtnHECOIR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDSEMOIR : longint;
    FOPTIONSEMOIR : AnsiString;
    FSEMENCE : AnsiString;
    FVITESSE : Double;
    FDISTSEMIS : Double;
    FDATESEMIS : TDate;
    FDATECOMPTAGE : TDate;
    FNBREPETITIONS : word;
    FNBPLANTES : word;
    FDONNEES : TCtnMemoField;
    FHISTOGRAMME : TCtnMemoField;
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
    Property IDSEMOIR : longint read FIDSEMOIR write FIDSEMOIR;
    Property OPTIONSEMOIR : AnsiString read FOPTIONSEMOIR write FOPTIONSEMOIR;
    Property SEMENCE : AnsiString read FSEMENCE write FSEMENCE;
    Property VITESSE : Double read FVITESSE write FVITESSE;
    Property DISTSEMIS : Double read FDISTSEMIS write FDISTSEMIS;
    Property DATESEMIS : TDate read FDATESEMIS write FDATESEMIS;
    Property DATECOMPTAGE : TDate read FDATECOMPTAGE write FDATECOMPTAGE;
    Property NBREPETITIONS : word read FNBREPETITIONS write FNBREPETITIONS;
    Property NBPLANTES : word read FNBPLANTES write FNBPLANTES;
    Property DONNEES : TCtnMemoField read FDONNEES write FDONNEES;
    Property HISTOGRAMME : TCtnMemoField read FHISTOGRAMME write FHISTOGRAMME;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_IDSEMOIR : longint read FIDSEMOIR write FIDSEMOIR;
    Property _04_OPTIONSEMOIR : AnsiString read FOPTIONSEMOIR write FOPTIONSEMOIR;
    Property _05_SEMENCE : AnsiString read FSEMENCE write FSEMENCE;
    Property _06_VITESSE : Double read FVITESSE write FVITESSE;
    Property _07_DISTSEMIS : Double read FDISTSEMIS write FDISTSEMIS;
    Property _08_DATESEMIS : TDate read FDATESEMIS write FDATESEMIS;
    Property _09_DATECOMPTAGE : TDate read FDATECOMPTAGE write FDATECOMPTAGE;
    Property _10_NBREPETITIONS : word read FNBREPETITIONS write FNBREPETITIONS;
    Property _11_NBPLANTES : word read FNBPLANTES write FNBPLANTES;
    Property _12_DONNEES : TCtnMemoField read FDONNEES write FDONNEES;
    Property _13_HISTOGRAMME : TCtnMemoField read FHISTOGRAMME write FHISTOGRAMME;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECOIR50 = class(TCustCtnHECOIR50)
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

constructor TMasterCtnHECOIR50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECOIR50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TMasterCtnHecOIR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecOir50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;


procedure TMasterCtnHECOIR50.DoReport(report:TComponent);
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
    Ecrit ('ECARTEMENTS SEMOIR');
    inherited Doreport (Report);
    ClearTabulation;
  end;
{$endif}
end;

constructor TCustCtnHECOIR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount := 2;
  SQLOrderByStatement := 'IDOBJ ASC';
end;

procedure TCustCtnHECOIR50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECOIR50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIDENTOBJ) do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIDOBJ) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDSEMOIR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Semoir';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOutilsSemisBetterave;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('OPTIONSEMOIR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Options';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('SEMENCE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Semence';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('VITESSE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Vitesse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DISTSEMIS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Distance semis';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DATESEMIS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date semis';
     DisplayFormat :='dd/mm/yyyy';
     EditMask := 'dd/mm/yyyy';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DATECOMPTAGE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date comptage';
     DisplayFormat :='dd/mm/yyyy';
     EditMask := 'dd/mm/yyyy';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('NBREPETITIONS') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Répétitions';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NBPLANTES') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre de plantes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DONNEES') do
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
   end;
   with FieldInfoByName ('HISTOGRAMME') do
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
   end;
end;

procedure TCustCtnHECOIR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
  NBPlantes := 30;
end;

procedure TCustCtnHECOIR50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECOIR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECOIR50;
end;

function TCtnHECOIR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECOIR50.GetTableName : String;
begin
  Result := 'HECOIR50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECOIR50,TMasterCtnHECOIR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECOIR50,TCtnHECOIR50,TMasterCtnHECOIR50]);
  except
  end;
end.
