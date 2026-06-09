{ 13/01/2015 08:49:38 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 13/01/2015 00:07:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 13/05/2013 22:18:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 20:58:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:45:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:16:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/07/2003 13:21:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{$include directives.pas}
unit CtnHecCal50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows, Messages,
  Graphics, Controls,
  Forms, Dialogs,
  wpToolsInterface,
{$else}
  fmx.graphics,
  system.UITypes,
{$endif}
  SysUtils, Classes,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECCAL50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : String;
    FIDENTOBJPARC : String;
    FIDSOURCE : longint;
    procedure SetIDENTOBJ (Value : String);
    procedure SetIDENTOBJPARC (Value : String);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
    Property IDENTOBJPARC : String read FIDENTOBJPARC write SetIDENTOBJPARC;
    Property IDSOURCE : longint read FIDSOURCE write FIDSOURCE;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDENTOBJPARC : String read FIDENTOBJPARC write SetIDENTOBJPARC;
    Property _02_IDSOURCE : longint read FIDSOURCE write FIDSOURCE;
  public
    procedure DoReport (Report:TComponent); override;
    function Locate (ADate : TDate) : integer;
    function AddDate (IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint;
                       DateDebut,DateFin : TDateTime;
                       Description : String): integer;
 end;

  TCustCtnHECCAL50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : String;
    FIDOBJ : longint;
    FIDRECORD : TAutoInc;
    FIDTYPEOPERATION : longint;
    FIDOPERATION : longint;
    FIDSOURCE : longint;
    FIDINFORMATION : longint;
    FIDRECORDSOURCE : longint;
    FDATEDEBUT : TDate;
    FDATEFIN : TDate;
    FDESCRIPTION : String;
    FCOULEUR : TColor;
    procedure SetIDENTOBJ (Value : String);
    procedure SetDateDebut (Value : TDate);
    procedure SetDateFin (Value : TDate);
    procedure SetIdRecordSource (Value : longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : String read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : TAutoInc read FIDRECORD write FIDRECORD;
    Property IDTYPEOPERATION : longint read FIDTYPEOPERATION write FIDTYPEOPERATION;
    Property IDOPERATION : longint read FIDOPERATION write FIDOPERATION;
    Property IDSOURCE : longint read FIDSOURCE write FIDSOURCE;
    Property IDINFORMATION : longint read FIDINFORMATION write FIDINFORMATION;
    Property IDRECORDSOURCE : longint read FIDRECORDSOURCE write SetIDRECORDSOURCE;
    Property DATEDEBUT : TDate read FDATEDEBUT write SetDATEDEBUT;
    Property DATEFIN : TDate read FDATEFIN write SetDATEFIN;
    Property DESCRIPTION : String read FDESCRIPTION write FDESCRIPTION;
    Property COULEUR : TColor read FCOULEUR write FCOULEUR;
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
    Property _01_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _02_IDRECORD : TAutoInc read FIDRECORD write FIDRECORD;
    Property _03_IDTYPEOPERATION : longint read FIDTYPEOPERATION write FIDTYPEOPERATION;
    Property _04_IDOPERATION : longint read FIDOPERATION write FIDOPERATION;
    Property _05_IDSOURCE : longint read FIDSOURCE write FIDSOURCE;
    Property _06_IDINFORMATION : longint read FIDINFORMATION write FIDINFORMATION;
    Property _07_IDRECORDSOURCE : longint read FIDRECORDSOURCE write SetIDRECORDSOURCE;
    Property _08_DATEDEBUT : TDate read FDATEDEBUT write SetDATEDEBUT;
    Property _09_DATEFIN : TDate read FDATEFIN write SetDATEFIN;
    Property _10_DESCRIPTION : String read FDESCRIPTION write FDESCRIPTION;
    Property _11_COULEUR : TColor read FCOULEUR write FCOULEUR;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECCAL50 = class(TCustCtnHECCAL50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
//    procedure InternalCreateDataset; override;
    function getAliasDatabase: String; override;
    function GetTableName : String; override;
    function GetChildCtnClass : TCtnClass; override;
    function CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String; override;
    procedure CreateSQLParams (ACtnMasterSource: TCustomCtnObject); override;
    function QueryForLocate : boolean; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
   property CtnMasterFields;
  end;


procedure Register;

const
  idsourceNull = 0;
  idsourceBIB = 1;
  idsourceTYP = 2;
  idsourceLOC = 3;

function AddDateCalendrier (IdentObj : string;
                  IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint;
                  DateDebut,DateFin : TDateTime;
                  Description : String): integer;

function SuppressDateCalendrier (IdentObj : string; IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint): integer;

function CouleurOperation (TypeOperation : integer) : TColor;


implementation

uses
  Constantes,
{$ifndef Android}
  CtnDbTools,
  Informations,
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
  CtnFIbDB,
{$endif}
{$endif}
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  CtnSysTools,

{$else}
  Android.CtnSysTools,
  system.UIConsts,
{$endif}
  IDDictios,Dictios,
  CtnConsts,
  Variants,
  CtnHecBib50Lib;

function CouleurOperation (TypeOperation: integer) : TColor;
begin
  case TYPEOPERATION of
{$ifndef android}
    IdSemis : Result := clLime;
    IdIrrigation : Result := clAqua; //irrigation
    IdRecolte : Result := clOlive; // Récolte
    IdtraitementPhyto : Result := clRed;
    IdBinage : Result := clTeal;
    IdFertilisation : Result := clYellow;
    IdtravailDuSol : Result := clMaroon;
    IdDestructionMontees : Result := clRed;
    idAnalyseSol : Result := clPurple;
    IdMesureObservation : Result := clPurple;


//    IdObservations : Result := clYellow;
  else
    Result := clWindow;
{$else}
    IdSemis : Result := claChartreuse;
    IdIrrigation : Result := claBlue; //irrigation
    IdRecolte : Result := claPeru; // Récolte
    IdtraitementPhyto : Result := claRed;
    IdBinage : Result := claTeal;
    IdFertilisation : Result := claYellow;
    IdtravailDuSol : Result := claMaroon;
    IdDestructionMontees : Result := claRed;
    idAnalyseSol : Result := claPurple;
    IdMesureObservation : Result := claPurple;
//    IdObservations : Result := clYellow;
  else
    Result := claDarkGray;
{$endif}
  end;
end;


function AddDateCalendrier (IdentObj : string;
                  IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint;
                  DateDebut,DateFin : TDateTime;
                  Description : String): integer;
var
  ObjCal : TCtnHecCal50;

begin
  ObjCal := TCtnHecCal50.CreateWithDataset (nil);
  try
    ObjCal.Locate ('IdSource;IdRecordSource;IdTypeOperation;',VarArrayOf ([aidSource,IdRecordSource,IdTypeOperation]));
    ObjCal.IdentObj := Identobj;
    ObjCal.IDRECORD := ObjCal.GetNewId;
//    ObjCal.CreateAutoincValue;
    ObjCal.IDOBJ := ObjCal.IDRECORD;
    ObjCal.IdSource := aidSource;
    ObjCal.IdTypeOperation := IdTypeOperation;
    ObjCal.IdOperation := IDOperation;
    ObjCal.DateDebut := DateDebut;
    ObjCal.Description := Description;
    ObjCal.DateFin := DateFin;
    ObjCal.IdRecordSource := IdRecordSource;
    ObjCal.Couleur := CouleurOperation (IdTypeOperation);
    ObjCal.Store;
  finally
    ObjCal.Free;
  end;
end;

function SuppressDateCalendrier (IdentObj : string; IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint): integer;
var
  ObjCal : TCtnHecCal50;

begin
  ObjCal := TCtnHecCal50.CreateWithDataset (nil);
  try
    if ObjCal.Locate ('IdSource;IdRecordSource;IdTypeOperation;',VarArrayOf ([aidSource,IdRecordSource,IdTypeOperation])) then
       ObjCal.Suppress;
  finally
    ObjCal.Free;
  end;
end;


constructor TMasterCtnHECCAL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECCAL50.SetIDENTOBJ (Value : String);
begin
  if not Modified then
     if Value <> FIDENTOBJ then Modified := true;
  FIDENTOBJ := Value;
end;

procedure TMasterCtnHECCAL50.SetIDENTOBJPARC (Value : String);
begin
  if not Modified then
     if Value <> FIDENTOBJPARC then Modified := true;
  FIDENTOBJPARC := Value;
end;

procedure TMasterCtnHECCAL50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnMaster := self;
       CtnDetail := TCtnHECCAL50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECCAL50.Doreport(report:TComponent);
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

class function TMasterCtnHECCAL50.GetCtnClassID: string;
begin
  Result := '{211F9C9A-6DF0-4BC1-B842-663015A77F31}';
end;

function TMasterCtnHECCAL50.Locate (ADate : TDate) : integer;
var
  i : integer;

begin
  Result := -1;
  for i := 0 to CountElement - 1 do
  begin
    with ObjectItems [i] as TCustCtnHeccal50 do
    begin
      if ADate = DateDebut then
         begin
           Result := i;
           Break;
         end
       else
      if (ADate > DateDebut) and (ADate <= DateFin)then
         begin
           Result := i;
           Break;
         end;
    end;
  end;
end;

function TMasterCtnHECCAL50.AddDate (IdTypeOperation,IDOperation,IDInformation,AIdSource,IdRecordSource : longint;
                       DateDebut,DateFin : TDateTime;
                       Description : String) : longint;
var
  i : integer;
  Obj : TCustCtnHecCal50;

begin
  Result := -1;
  for i := 0 to CountElement -1 do
  begin
    Obj := ObjectItems [i] as TCustctnHecCal50;
    if (Obj.IdTypeOperation = IdTypeOperation) and
       (Obj.IdOperation = IdOperation) and
       (Obj.IdSource = AIdSource) and
       (Obj.IdRecordSource = IdRecordSource) then
       begin
         Result := i;
         Break;
       end;
  end;
  if Result = -1 then
     begin
       Obj := LCreateAndAddCtnObject as TCustCtnHecCal50;
       Result := CountElement -1;
     end;
  Obj.IdTypeOperation := IdTypeOperation;
  Obj.IdSource := AIdSource;
  Obj.IdRecordSource := IdRecordSource;
  Obj.IdOperation := IdOperation;
  Obj.DateDebut := DateDebut;
  Obj.DateFin := DateFin;
  Obj.Description := Description;
  Obj.Couleur := CouleurOperation (IdTypeOperation);
end;

constructor TCustCtnHECCAL50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'IdObj';
  KeyFieldCount := 2;
  SQLOrderByStatement := 'DATEDEBUT ASC';
end;

procedure TCustCtnHECCAL50.SetIDENTOBJ (Value : String);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnHecCal50.SetDateDebut (Value : TDate);
begin
  if not Modified then
     if Value <> FDateDebut then Modified:=True;
  FDateDebut := Value;
end;

procedure TCustCtnHecCal50.SetDateFin (Value : TDate);
begin
  if not Modified then
     if Value <> FDateFin then Modified:=True;
  FDateFin := Value;
end;

procedure TCustCtnHecCal50.SetIdRecordSource (Value : longint);
begin
  if not Modified then
     if Value <> FIdRecordSource then Modified:=True;
  FIdRecordSource := Value;
end;

class procedure TCustCtnHECCAL50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IDOBJ') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDRECORD') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDTYPEOPERATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Opération';
     EditMask := '';
     Visible := true;
     Dictionary := diDicNatureIntervention;
     ChildLinkDictionary := 'IDOPERATION';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDOPERATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Opération';
     EditMask := '';
     Visible := true;
     Dictionary := diDicNatureIntervention;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDSOURCE') do
   begin
     Visible := false;
     Dictionary := diDicVide;
   end;
   with FieldInfoByName ('IDINFORMATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Information';
     EditMask := '';
     Visible := false;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDRECORDSOURCE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DATEDEBUT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date début';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DATEFIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date fin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DESCRIPTION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('COULEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Couleur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECCAL50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHECCAL50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

class function TCustCtnHECCAL50.GetCtnClassID: string;
begin
  Result := '{60981209-DF10-4C83-BB7A-A87BA9DAEDEE}';
end;

function TCtnHECCAL50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECCAL50;
end;

(*
procedure TCtnHECCAL50.InternalCreateDataset;
begin
  Dataset := CreateQuery (self,Dataset,'Hector_Base',CtnSession);
end;
*)

function TCtnHECCAL50.getAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecCal50.QueryForLocate : boolean;
begin
  Result := true;
end;

function TCtnHecCal50.CreateSQLSelectWhere (ACtnMasterSource: TCustomCtnObject) : String;
begin
  if ACtnMasterSource is TCustCtnHecBib50 then
     Result := ' where IdentObj=:IdentObj or IdentObj=:IdentObjParc or identobj=:identobjex'
   else
     Result := inherited CreateSQLSelectWhere (ACtnMasterSource);
end;

procedure TCtnHecCal50.CreateSQLParams (ACtnMasterSource: TCustomCtnObject);
begin
{$ifndef UseSoapOnly}
     begin
{$ifdef UseFIB}
       Model.AddParam('IdentObj',0);
       Model.AddParam('IdentObjParc',1);
{$endif}
     end;
{$endif}
end;

function TCtnHECCAL50.GetTableName : String;
begin
  Result := 'HECCAL50';
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECCAL50]);
  RegisterComponents('Heobject',[TMasterCtnHECCAL50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECCAL50,TCtnHECCAL50]);
    RegisterClasses([TMasterCtnHECCAL50]);
  except
  end;
{$ifdef registerLoc_class}
//  RegisterDescription (TCtnHECCAL50,'Calendrier');
{$endif}
end.

