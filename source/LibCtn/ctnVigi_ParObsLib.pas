{ 19/09/2016 23:21:39 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/09/2016 23:14:44 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/08/2013 10:19:10 (GMT+2:00) > [escriou2] checked in   }
unit ctnVigi_ParObsLib;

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
  CtnHecPar50Lib,CtnHecLoc50Lib,HeCtn;

type
  TMasterCtnVigiStor_ParObs = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : ansistring;
    FIdentobjEx : ansistring;
    FIdentobjPar : ansistring;
    FIdRecord : Longint;
    procedure SetIdentobj(value: Ansistring);
    procedure SetIdentobjEx(value: Ansistring);
    procedure SetIdentobjPar(value: Ansistring);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property CtnMasterSource;
    property CtnMasterFields;
    Property _01_IdentObj : ansistring read FIdentObj write setIdentObj;
    Property _02_IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property _03_IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
  public
  end;


   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnVigistor_ParObs = class(TCustomCtnObject)
  private
    { Déclarations privées }
//    FIdentobj : ansistring;
    FIdentobjEx : ansistring;
    FIdentobjPar : ansistring;
    fIdObj : integer;
    FIdRecord : longint;
    FIdInformation : longint;
    FIdObjloc : longint;
    FIdUser : LongInt;
    FIdCampagne : longint;
//    procedure SetIdentobj(value: Ansistring);
    procedure SetIdentobjEx(value: Ansistring);
    procedure SetIdentobjPar(value: Ansistring);
    procedure SetIdinformation(value: longint);
    procedure SetIdobjloc(value: longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
//    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdInformation : longint read FIdInformation write setIdInformation;
    Property IdObjloc : longint read FIdObjloc write setIdObjloc;
    Property IdUser : longint read FIdUser write FIdUser;
    Property IdCampagne : longint read FIdCampagne write FIdCampagne;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
//    Property _01_IdentObjquestor : ansistring read FIdentObj write setIdentObj;
    Property _05_IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property _10_IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
    Property _20_IdInformation : longint read FIdInformation write setIdInformation;
    Property _30_IdObjloc : longint read FIdObjloc write setIdObjloc;
    Property _55_IdRecord : longint read FIdRecord write FIdRecord;
    Property _60_IdUser : longint read FIdUser write FIdUser;
    Property _70_IdCampagne : longint read FIdCampagne write FIdCampagne;
  private
    fLoc : tCustCtnHecloc50;
    function Getloc: TCustCtnHecloc50;
  public
    property Loc : TCustCtnHecloc50 read Getloc;
    procedure Load; override;
    procedure Store; override;
  end;


  (* Classe composant *)
type
  TCtnVigistor_ParObs = class(TCustCtnVigistor_ParObs)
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
    property OnAfterLoad;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
  public
  end;


procedure Register;

implementation

uses
  Dictios,IdDictios,CtnConsts,
  Constantes,Informations,
  IniManager,
  Variants,
  CtnDBTools, ctnSysTools;


{ TCustCtnQuestor_ParObs }
constructor TCustCtnVigistor_ParObs.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount:=4;
end;

class function TCustCtnVigistor_ParObs.GetCtnClassID: string;
begin
  Result := '';
end;

function TCustCtnVigistor_ParObs.Getloc: TCustCtnHecloc50;
begin
  if fLoc = nil  then
     begin
       fLoc := TCtnHecLoc50.CreateWithDataset (self);
       fLoc.CtnMaster := self;
       fLoc.CtnMasterFields := 'IdentobjPar:identobj;idinformation:idinformation;idobjloc:ibobjloc';
       fLoc.LinkFieldbyName := true;
     end;
  Result := floc;
end;

(*
procedure TCustCtnVigistor_ParObs.SetIdentobj(value: Ansistring);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;
*)

procedure TCustCtnVigistor_ParObs.SetIdentobjEx(value: Ansistring);
begin
  if FIdentObjEx <> value then Modified := true;
  FIdentObjEx := value;
end;

procedure TCustCtnVigistor_ParObs.SetIdentobjPar(value: Ansistring);
begin
  if FIdentObjPar <> value then Modified := true;
  FIdentObjPAr := value;
end;

procedure TCustCtnVigistor_ParObs.SetIdInformation(value: longint);
begin
  if FIdInformation <> value then Modified := true;
  FIdInformation := value;
end;

procedure TCustCtnVigistor_ParObs.SetIdObjloc(value: longint);
begin
  if FIdobjloc <> value then Modified := true;
  FIdobjloc := value;
end;

procedure TCustCtnVigistor_ParObs.SetupChildCtnObject(Owner: TCtnObjectList);
begin
end;

procedure TCustCtnVigistor_ParObs.Load;
begin
  inherited load;
end;

procedure TCustCtnVigistor_ParObs.Store;
var
  aPar : TCustCtnHecPar50;

begin
  aPar := nil;
(*
  if floc <> nil then
     begin
        if self.Owner is TCustCtnQuestor_Detail then
          if TCustCtnQuestor_Detail (self.Owner).CtnParentList.CtnMaster is TCustCtnQuestor_Master then
             with TCtnQuestor_Master (TCustCtnQuestor_Detail (self.Owner).CtnParentList.CtnMaster) do
             begin
               floc.IdAuteur :=idAuteur;
               floc.IdTypeAcces := idTypeAcces;
               floc.Description := Description;
               aPar := ParcelleEnCours;
             end;
        floc.IdInformation := self.IdInformation;
      //  floc.IdObjLoc := self.FIdObjloc;
        floc.IdentObj := self.FIdentobjPar;
        floc.Proprietaire := aPar.Nom;
        floc.IdProprietaire := 3100319;
        floc.Description := apar.Description;
        floc.DateCreation := today;
        floc.DateModification := today;
        floc.IdLocalisation :=0;
     end;
*)
(*
       if LOCTmp.IdProprietaire = idPropExploitation then
          begin
            if TCustCtnHECBIB50 (LOCLocal.CtnMasterSource).IdentObjEx = '' then
               LOCTmp.IdProprietaire := IdPropEssai
             else
               begin
                 LOCTmp.IdentObj := TCustCtnHECBIB50(LOCLocal.CtnMasterSource).IdentObjEx;
                 LOCTmp.IDProprietaire := IdPropExploitation;
                 LocTmp.proprietaire :='Exploitation '+LOCTmp.Identobj;
                 LocTmp.Idlocalisation := IdExploitation ;
                 Label2.Caption := LocTmp.proprietaire;
                 Nom.Caption := LocTmp.proprietaire;
*)

  inherited Store;
end;

{ TCtnQuestor_ParObs }

function TCtnVigistor_ParObs.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnVigistor_ParObs.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnVigistor_ParObs
end;

function TCtnVigistor_ParObs.GetTableName: String;
begin
  result := 'VIGI_PAROBS'
end;

{ TMasterCtnQuestor_ParObs }

constructor TMasterCtnVigistor_ParObs.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;


class function TMasterCtnVigistor_ParObs.GetCtnClassID: string;
begin
  Result := '{1688B1B7-DCB1-4CAF-86BC-B881EA61B92B}';
end;


procedure TMasterCtnVigistor_ParObs.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnVigistor_ParObs.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnVigistor_ParObs.SetIdentobj(value: Ansistring);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TMasterCtnVigistor_ParObs.SetIdentobjEx(value: Ansistring);
begin
  if FIdentObjEx <> value then Modified := true;
  FIdentObjEx := value;
end;

procedure TMasterCtnVigistor_ParObs.SetIdentobjPar(value: Ansistring);
begin
  if FIdentObjPar <> value then Modified := true;
  FIdentObjPAr := value;
end;

class procedure TMasterCtnVigistor_ParObs.SetupFieldsProperties;
begin
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnVigistor_ParObs,TMasterCtnVigistor_ParObs]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnVigistor_ParObs,TCtnVigistor_ParObs,TCustCtnVigistor_ParObs]);
  except
  end;
finalization
end.
