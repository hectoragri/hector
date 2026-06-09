{ 12/01/2016 21:35:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 22/09/2015 23:44:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 11/10/2013 02:25:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.150.15.204)  }
{ 17/01/2011 23:07:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 21/02/2005 14:56:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 14:59:22 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 20/09/2004 18:46:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 14/05/2004 12:24:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 12:02:39 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 28/07/2003 13:25:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 11/04/2003 16:22:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 11/04/2003 14:45:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 08/02/2002 10:45:34 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 08/02/2002 10:44:44 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
{$INCLUDE Directives.pas}
unit CtnHecLot50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifndef HectorLib}
  CtnDBCtrls,DbCtrls,
{$endif}
  wpToolsInterface, HeCtn,CtnHecSem50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECLot = class(TCustomCtnObject)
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

  TCustCtnHECLOT50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FANNEE : AnsiString;
    FLIEU : AnsiString;
    FDATEPRELEVEMENT : TDate;
    FDELEGATION : longint;
    FNOTICKET : longint;
    FQUANTITE : Double;
    FREPRESENTATIVITE : Double;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property ANNEE : AnsiString read FANNEE write FANNEE;
    Property LIEU : AnsiString read FLIEU write FLIEU;
    Property DATEPRELEVEMENT : TDate read FDATEPRELEVEMENT write FDATEPRELEVEMENT;
    Property DELEGATION : longint read FDELEGATION write FDELEGATION;
    Property NOTICKET : longint read FNOTICKET write FNOTICKET;
    Property QUANTITE : Double read FQUANTITE write FQUANTITE;
    Property REPRESENTATIVITE : Double read  FREPRESENTATIVITE write FREPRESENTATIVITE;
  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_ANNEE : AnsiString read FANNEE write FANNEE;
    Property _04_LIEU : AnsiString read FLIEU write FLIEU;
    Property _05_DATEPRELEVEMENT : TDate read FDATEPRELEVEMENT write FDATEPRELEVEMENT;
    Property _06_DELEGATION : longint read FDELEGATION write FDELEGATION;
    Property _07_NOTICKET : longint read FNOTICKET write FNOTICKET;
    Property _08_QUANTITE : Double read FQUANTITE write FQUANTITE;
    Property _09_REPRESENTATIVITE : Double read FREPRESENTATIVITE write FREPRESENTATIVITE;
  public
    procedure DoReport (Report:TComponent); override;
    function GetSemence : TCustCtnHecSem50;
  end;


  (* Classe composant *)
type
  TCtnHECLOT50 = class(TCustCtnHECLOT50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
   property CtnMasterFields;
  end;


{$ifndef Hectorlib}
type
  TDBCustomLookupComboBoxLOT = class(TDBTableLookupComboBox)
  private
    FInternalOnCloseUp : TNotifyEvent;
    procedure CMExit(var Message: TWMNoParams); message CM_EXIT;
  protected
    procedure DoUpdate (Sender : TObject); override;
  public
    constructor Create (AOwner : TComponent); override;
    procedure DoOnCloseUp (Sender : TObject);
  end;

type
  TDBLookupComboBoxLOTSEM = class(TDBCustomLookupComboBoxLOT)
  end;
{$endif}

function LitLotObjet (IdentObj : AnsiString;IdLot : longint): AnsiString;
  {-Lit le lot d'objet dans la base lot}

function LotNoTicketToIdObj (NoTicket : integer) : longint;
  {-Lit le lot d'objet dans la base lot}
function LotIdObjToNoTicket (IdLot : longint) : integer;
  {-Lit le lot d'objet dans la base lot}

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  CtnSysTools;

constructor TCustCtnHECLOT50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  SQLOrderByStatement := 'annee desc, identobj';
  KeyFieldCount := 2;
end;

procedure TCustCtnHECLOT50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECLOT50.SetupFieldsProperties;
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
   with FieldInfoByName ('ANNEE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('LIEU') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Lieu prélévement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('DATEPRELEVEMENT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date prélévement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('DELEGATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Délégation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDelegation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NOTICKET') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Ticket';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('QUANTITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Quantite';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('REPRESENTATIVITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Representativité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECLOT50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Annee := YearToString(Today);
  IdObj := CreateIdCtnObject (self);
end;

procedure TCustCtnHECLOT50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

class function TCustCtnHECLOT50.GetCtnClassID: string;
begin
  Result := '{926815AE-F74B-49BC-96B0-52202FCE3C76}';
end;

function TCustCtnHECLot50.GetSemence : TCustCtnHecSem50;
var
  i : integer;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    if CtnObjectNodes [i] is TCustCtnHecSem50 then
       begin
         Result := CtnObjectNodes [i] as TCustCtnHecSem50;
         Break;
       end;
  end;
end;


function TCtnHECLOT50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECLOT50;
end;

procedure TCtnHecLOT50.SetCreateCtnNodes (value : boolean);
var
 o : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       o := InsertNode (TCtnHecSem50.CreateWithDataset (self));
       o.CreateCtnLink := true;
       o.CtnMasterFields := 'IDENTOBJ;IDOBJ:IdObjLoc;';
       o.LinkFieldbyName := true;
       o.MergeToMaster := True;
     end;
end;

function TCtnHECLOT50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECLOT50.GetTableName : String;
begin
  Result := 'HECLOT50';
end;

 //*********************************************
 //                Lookups
 //*********************************************
{$ifndef Hectorlib}

constructor TDBCustomLookupComboBoxLOT.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
  try
    LkupDataset.Active := true;
    ListSource := ListDataSource;
    KeyField := 'Idobj';
    Listfield := 'Annee;Numerolot;Lieu';
  except
  end;
  DropDownWidth := 450;
  DropdownRows := 20;
  DropDownAlign := daRight;
  Color := clYellow;

  FInternalOnCloseup := OnCloseUp;
  OnCloseUp := DoOnCloseUp;
{$endif}
end;

procedure TDBCustomLookupComboBoxLOT.DoOnCloseUp (Sender : TObject);
begin
  DoUpdate (sender);
  if Assigned (FInternalOnCloseup) then
     FInternalOnCloseUp (self);
end;

procedure TDBCustomLookupComboBoxLOT.DoUpdate(Sender : TObject);
var
  N : AnsiString;
  ObjTmp : TCustomCtnObject;
  Refr : boolean;
  ObjLot : TCtnHecLot50;
  ObjSem : TCustCtnHecSem50;

begin
{$ifndef UseSoapOnly}
  ObjTmp := GetCtnObjectFromComponent (Owner);
  Refr := false;
  if ObjTmp  is TCustCtnHecSem50 then
     begin
       N := LkupDataset.FieldByName ('Numerolot').AsString;
       if TCustCtnHecSem50 (ObjTmp).NumeroLot <> N then
          begin
            Refr := true;
            with TCustCtnHecSem50 (ObjTmp) do
            begin
              NumeroLot := N;
              ObjLot := TCtnHecLot50.CreateWithDataset (nil);
              try
                ObjLot.CreateCtnLink := true;
                ObjLot.IDOBJ := IdEchantillon;
                ObjLot.Locate ('idobj',IdEchantillon);
                if ObjLot.LoadResult then
                   begin
                     ObjSem := ObjLot.GetSemence;
                     if ObjSem.CountElement <> 0 then
                        begin
                          ObjTmp.CtnList.SuppressAll;
                          ObjTmp.CtnList.CopyObjectsFrom (ObjSem.CtnList);
                          CalibreMini := ObjSem.CalibreMini;
                          CalibreMaxi := ObjSem.CalibreMaxi;
                          Sphericite := ObjSem.Sphericite;
                          IdTypeEnrobage := ObjSem.IdTypeEnrobage;
                          IdProcedeEnrobage := ObjSem.IdProcedeEnrobage;
                          IdEnrobeur := ObjSem.IdEnrobeur;
                          IdProcedeActivation := ObjSem.IdProcedeActivation;
                          IdCouleur := ObjSem.IdCouleur;
                        end;
                   end;
              finally
                ObjLot.Free;
              end;
            end;
          end;
     end;

  if Assigned (ObjTmp) then
     if Refr then
        ObjTmp.Refresh;
{$endif}
end;

procedure TDBCustomLookupComboBoxLOT.CMExit(var Message: TWMNoParams);
begin
  inherited;
  DoUpdate (self);
end;
{$endif}

function LitLotObjet (IdentObj : AnsiString;IdLot : longint) : AnsiString;
  {-Lit le lot d'objet dans la base lot}
var
 Obj : TCtnHecLot50;
 Sem : TCustCtnHecSem50;

begin
  Result := '';
  if IdentObj = '' then exit;
  if IdLot = 0 then exit;
  Obj := TCtnHecLot50.CreateWithDataset (nil);
  try
    Obj.CreateCtnLink := true;
    Obj.IdentObj := IdentObj;
    Obj.IDOBJ := IdLot;
    Obj.Load;
    Sem := Obj.GetSemence;
    if Assigned (Sem) then
       Result := Sem.NumeroLot
     else
       Result := '';
  finally
    Obj.Free
  end;
end;

function LotNoTicketToIdObj (NoTicket : integer) : longint;
  {-Lit le lot d'objet dans la base lot}
var
 Obj : TCtnHecLot50;

begin
  Result := 0;
  if NoTicket = 0 then exit;
  Obj := TCtnHecLot50.CreateWithDataset (nil);
  try
    Obj.NoTicket := NoTicket;
    Obj.Locate('noticket',noticket);
    Result := Obj.IdObj;
  finally
    Obj.Free
  end;
end;

function LotIdObjToNoTicket (IdLot : longint) : integer;
  {-Lit le lot d'objet dans la base lot}
var
 Obj : TCtnHecLot50;

begin
  Result := 0;
  if IdLot = 0 then exit;
  Obj := TCtnHecLot50.CreateWithDataset (nil);
  try
    Obj.IdObj := IdLot;
    Obj.Locate('idobj',idlot);
    Result := Obj.NOTICKET;
  finally
    Obj.Free
  end;
end;


{ TMasterCtnHECLot }

constructor TMasterCtnHECLot.Create(AOwner: TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECLot.DoReport(Report: TComponent);
begin
  inherited;

end;

procedure TMasterCtnHECLot.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECLot50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECLot.SetIDENTOBJ(Value: AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECLOT50,TMasterCtnHECLot]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECLOT50,TCtnHECLOT50,TMasterCtnHECLot]);
  except
  end;
end.
