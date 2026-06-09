{ 17/03/2014 09:14:50 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 31/05/2012 21:45:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/05/2012 23:28:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/05/2012 22:50:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2012 23:39:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2012 23:27:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/01/2012 22:46:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 09/01/2012 23:13:34 (GMT+1:00) > [escriou2] checked in   }
{ 08/01/2012 23:03:54 (GMT+1:00) > [escriou2] checked in   }
{ 08/01/2012 01:11:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 07/01/2012 00:34:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2012 23:53:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2012 23:52:18 (GMT+1:00) > [escriou2] checked in   }
{ 01/01/2012 23:44:00 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 31/12/2011 19:09:50 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/12/2011 01:34:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/12/2011 18:49:46 (GMT+1:00) > [escriou2] checked in   }
{ 21/12/2011 00:37:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 20/12/2011 00:25:19 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/12/2011 22:40:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/12/2011 00:58:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/12/2011 00:11:17 (GMT+1:00) > [escriou2] checked in   }
{ 13/12/2011 23:54:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/11/2011 23:37:39 (GMT+1:00) > [escriou2] checked in   }
unit ctnQuestor_masterLib;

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
  TMasterCtnQuestor_ParObs = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : ansistring;
    FIdentobjEx : ansistring;
    FIdentobjPar : ansistring;
    FIdRecord : Longint;
    FIdEnquete : LongInt;
    FDate_reception_1 : TDate;
    FId_Avancement_1 : LongInt;
    FDate_reception_2 : TDate;
    FId_Avancement_2 : LongInt;
    procedure SetIdentobj(value: Ansistring);
    procedure SetIdentobjEx(value: Ansistring);
    procedure SetIdentobjPar(value: Ansistring);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName:String;Override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
    Property IdRecord : LongInt read FIdRecord write FIdRecord;
    Property IdEnquete : LongInt read FIdEnquete write FIdEnquete;
    Property Date_Reception_1 : TDate read FDate_reception_1 write FDate_reception_1;
    Property Id_Avancement_1 : LongInt read FId_Avancement_1 write FId_Avancement_1;
    Property Date_Reception_2 : TDate read FDate_reception_2 write FDate_reception_2;
    Property Id_Avancement_2 : LongInt read FId_Avancement_2 write FId_Avancement_2;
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
    Property _04_IdRecord : LongInt read FIdRecord write FIdRecord;
    Property _05_IdEnquete : LongInt read FIdEnquete write FIdEnquete;
    Property _06_Date_Reception_1 : TDate read FDate_reception_1 write FDate_reception_1;
    Property _07_Id_Avancement_1 : LongInt read FId_Avancement_1 write FId_Avancement_1;
    Property _08_Date_Reception_2 : TDate read FDate_reception_2 write FDate_reception_2;
    Property _09_Id_Avancement_2 : LongInt read FId_Avancement_2 write FId_Avancement_2;
  public
  end;

type
  TMasterCtnQuestor_ParObs_Master = class(TMasterCtnQuestor_ParObs)
    public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
  end;



   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnQuestor_ParObs = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : ansistring;
    FIdentobjEx : ansistring;
    FIdentobjPar : ansistring;
    fIdObj : integer;
    FIdRecord : longint;
    FIdInformation : longint;
    FIdObjloc : longint;
    procedure SetIdentobj(value: Ansistring);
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
    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdInformation : longint read FIdInformation write setIdInformation;
    Property IdObjloc : longint read FIdObjloc write setIdObjloc;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _01_IdentObjquestor : ansistring read FIdentObj write setIdentObj;
    Property _05_IdentObjEx : ansistring read FIdentObjEx write setIdentObjEx;
    Property _10_IdentObjPar : ansistring read FIdentObjPar write setIdentObjPar;
    Property _20_IdInformation : longint read FIdInformation write setIdInformation;
    Property _30_IdObjloc : longint read FIdObjloc write setIdObjloc;
//    Property _12_IdObj : longint read FIdObj write FIdObj;
    Property _55_IdRecord : longint read FIdRecord write FIdRecord;
  private
    fLoc : tCustCtnHecloc50;
    function Getloc: TCustCtnHecloc50;
  public
    property Loc : TCustCtnHecloc50 read Getloc;
    procedure Load; override;
    procedure Store; override;
//    procedure StoreInformations(aPar : TCustCtnHecPar50;aDescription :AnsiString);
//    procedure LoadInformations(aPar : TCustCtnHecPar50);
  end;


  (* Classe composant *)
type
  TCtnQuestor_ParObs = class(TCustCtnQuestor_ParObs)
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

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnQuestor_Master = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : ansistring;
    FIdRecord : longint;
    FDescription : AnsiString;
    FDateModification : TDate;
    FIdAuteur : longint;
    fIdTypeAcces : longint;
    FParams : TCtnMemoField;
    fFormClassName : ansistring;
    fIdusage :integer;
    procedure SetIdentobj(value: Ansistring);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Description : AnsiString read FDescription write FDescription;
    Property DateModification : TDate read FDateModification write FDateModification;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property Params : TCtnMemoField read FParams write FParams;
    Property FormClassName : ansistring read FFormClassName write fFormClassName;
    Property IdUsage : integer read FIdUsage write fIdUsage;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : ansistring read FIdentObj write setIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_Description : AnsiString read FDescription write FDescription;
    Property _03_DateModification : TDate read FDateModification write FDateModification;
    Property _05_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _10_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
    Property _12_Params : TCtnMemoField read FParams write FParams;
    Property _14_FormClassName : ansistring read FFormClassName write fFormClassName;
    Property _20_IdUsage : integer read FIdUsage write fIdUsage;
  public
  end;


  (* Classe composant *)
type
  TCtnQuestor_Master = class(TCustCtnQuestor_Master)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    class function GetCtnClassID : string; override;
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
    ParcelleEnCours : TCustCtnHecPar50;
    procedure Loadinformations;
    procedure StoreInformations;
    procedure ClearInformations;
  end;

type
  TCustCtnQuestor_detail = class(TCustomCtnObject)
  private
    { Déclarations privées }
    fIdentobj : Ansistring;
    FIdObj : longint;
    FIdRecord : longint;
    FDateModification : TDate;
    FIdProprietaire : longint;
    FIdInformation : longint;
    FCtnObjectClassName : AnsiString;
    FDescription : AnsiString;
    fAutoCreateCtnLink : boolean;
    fAutoCreateCtnNode : boolean;
    FIdObjLocParentList: longint;
    FIdObjLocParentNode: longint;
    FCtnObjectClassNameNode : AnsiString;
    FCtnObjectClassNameDetail : AnsiString;
    fActive : boolean;
    fVisible : boolean;
    fReadOnly : boolean;
    fMergeToMaster : boolean;
    fMergeToCtnMaster : integer;
    procedure setIdentobj(const Value: AnsiString);
    procedure setIdinformation (value : longint);
    procedure setIdProprietaire (value : longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : ansistring read FIdentObj write setIdentObj;
    Property IdObj : longint read FIdObj write fIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateModification : TDate read FDateModification write FDateModification;
    Property IdInformation : longint read FIdinformation write setIdInformation;
    Property IdProprietaire : longint read FIdProprietaire write setIdProprietaire;
    Property CtnObjectClassName : AnsiString read FCtnObjectClassName write fCtnObjectClassName;
    Property Description : AnsiString read FDescription write FDescription;
    property AutoCreateCtnLink : boolean read fAutoCreateCtnLink write fAutoCreateCtnLink;
    property AutoCreateCtnNode : boolean read fAutoCreateCtnNode write fAutoCreateCtnNode;
    Property IdObjLocParentNode : longint read FIdObjLocParentNode write FIdObjLocParentNode;
    Property IdObjLocParentList : longint read FIdObjLocParentList write FIdObjLocParentList;
    Property CtnObjectClassNameNode : AnsiString read FCtnObjectClassNameNode write fCtnObjectClassNameNode;
    Property CtnObjectClassNameDetail : AnsiString read FCtnObjectClassNameDetail write fCtnObjectClassNameDetail;
    property Active : boolean read fActive write fActive;
    property Visible : boolean read fVisible write fVisible;
//    property Readonly : boolean read freadOnly write fReadOnly;
    property MergeToCtnMaster : integer read fMergeToCtnMaster write fMergeToCtnMaster;
    property MergeToMaster : boolean read fMergeToMaster write fMergeToMaster;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : ansistring read FIdentObj write setIdentObj;
    Property _01_IdObj : longint read FIdObj write fIdObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdInformation : longint read FIdinformation write setIdInformation;
    Property _06_IdProprietaire : longint read FIdProprietaire write setIdProprietaire;
    Property _08_CtnObjectClassName : AnsiString read FCtnObjectClassName write fCtnObjectClassName;
    Property _10_Description : AnsiString read FDescription write FDescription;
    Property _12_IdObjLocParentNode : longint read FIdObjLocParentNode write FIdObjLocParentNode;
    Property _14_IdObjLocParentList : longint read FIdObjLocParentList write FIdObjLocParentList;
    Property _16_DateModification : TDate read FDateModification write FDateModification;
    property _18_AutoCreateCtnLink : boolean read fAutoCreateCtnLink write fAutoCreateCtnLink;
    property _20_AutoCreateCtnNode : boolean read fAutoCreateCtnNode write fAutoCreateCtnNode;
    Property _22_CtnObjectClassNameNode : AnsiString read FCtnObjectClassNameNode write fCtnObjectClassNameNode;
    Property _24_CtnObjectClassNameDetail : AnsiString read FCtnObjectClassNameDetail write fCtnObjectClassNameDetail;
    property _26_Active : boolean read fActive write fActive;
    property _28_Visible : boolean read fVisible write fVisible;
    property _30_MergeToMaster : boolean read fMergeToMaster write fMergeToMaster;
    property _32_MergeToCtnMaster : integer read fMergeToCtnMaster write fMergeToCtnMaster;
  private
    fParObs : TCtnQuestor_parobs;
    function GetcreateInformationObjectCtnDataset: TCustomCtnObject;
    function GetInformationObject: TCustomCtnObject;
  public
    property InformationObject : TCustomCtnObject read GetInformationObject;
    property CreateInformationObjectCtnDataset : TCustomCtnObject read GetCreateInformationObjectCtnDataset;
    procedure StoreInformations(aPar : TCustCtnHecPar50;aDescription :AnsiString);
    procedure LoadInformations(aPar : TCustCtnHecPar50);
    procedure ClearInformations;
  end;


  (* Classe composant *)
type
  TCtnQuestor_Detail = class(TCustCtnQuestor_Detail)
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


{$ifdef AppliHector}
type
  TDBCtnLookupQuestor_detail = class(TDBCtnLookupComboBox)
  public
    function InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean; override;
  end;

type
  TDBLookupQuestor_detail = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}

procedure Register;

implementation

uses
  Dictios,IdDictios,CtnConsts,
  Constantes,Informations,
  IniManager,
  Variants,
  CtnDBTools, ctnSysTools;


constructor TCustCtnQuestor_Master.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount:=1;
end;

procedure TCustCtnQuestor_Master.SetIdentObj(value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnQuestor_Master.SetupFieldsProperties;
begin
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     size:= 100;
   end;
   with FieldInfoByName ('IdTypeacces') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''accès';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Idauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('DateModification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Date Modification';
     DisplayFormat :='dd/mm/yyyy';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := true;
     DisplayWidth := 0;
     DisplayLabel := 'Usage Enquête';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;

end;

class function TCustCtnQuestor_Master.GetCtnClassID: string;
begin
  Result := '{8D20D9D8-3E6F-48E8-BF3C-6AF47E73957C}';
end;

procedure TCustCtnQuestor_Master.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnQuestor_detail.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnQuestor_Master.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnQuestor_Master.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnQuestor_Master.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnQuestor_Master;
end;

class function TCtnQuestor_Master.GetCtnClassID: string;
begin
  Result := '{260D4C43-3E31-4172-B032-A51DC432D111}';
end;

function TCtnQuestor_Master.GetTableName: String;
begin
   result:='QUES_MASTER';
end;

procedure TCtnQuestor_Master.ClearInformations;
var
  i : integer;
  o : TCustCtnQuestor_detail;

begin
  if ParcelleEnCours = nil then exit;
  if ParcelleEnCours.Annee='' then exit;

  for i := 0 to CountElement -1 do
  begin
    o := ObjectItems [i] as TCustCtnQuestor_detail;
    o.ClearInformations;
  end;
end;

procedure TCtnQuestor_Master.Loadinformations;
var
  i : integer;
  o : TCustCtnQuestor_detail;

begin
  if ParcelleEnCours = nil then exit;
  if ParcelleEnCours.Annee='' then exit;

  for i := 0 to CountElement -1 do
  begin
    o := ObjectItems [i] as TCustCtnQuestor_detail;
    o.LoadInformations (ParcelleEnCours);
  end;
end;

procedure TCtnQuestor_Master.StoreInformations;
var
  i : integer;
  o : TCustCtnQuestor_detail;

begin
  if ParcelleEnCours = nil then exit;
  if ParcelleEnCours.Annee='' then exit;
  for i := 0 to CountElement -1 do
  begin
    o := ObjectItems [i] as TCustCtnQuestor_detail;
    o.StoreInformations (ParcelleEnCours,Description);
  end;
end;

{ TCustCtnQuestor_detail }

constructor TCustCtnQuestor_detail.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount:=2;
  NameIdObject := stIdObj;
end;

class function TCustCtnQuestor_detail.GetCtnClassID: string;
begin
  Result := '{79B56240-9E45-4759-9AA8-2A4FC11E9C66}';
end;

function TCustCtnQuestor_detail.GetInformationObject: TCustomCtnObject;
begin
  Result := nil;

  if fParObs = nil then
     fParObs := TCtnQuestor_parObs.CreateWithDataset(self.CtnParentList.CtnDetail);

  Result:= fParObs.Loc.GetObjectInfo (fParObs.Loc,CtnObjectClassname);
end;

function TCustCtnQuestor_detail.GetCreateInformationObjectCtnDataset: TCustomCtnObject;
var
  i : integer;

begin
  Result := GetInformationObject;

  if Result = nil then exit;

  Result.CtnMasterSource :=fParObs.Loc;

  Result.CreateCtnLink := AutoCreateCtnLink;
  Result.CreateCtnNodes := AutoCreateCtnNode;
  if Result.CtnDataSet = nil then
     Result.CtnDataSet := TCtnDataset.Create(self);
  result.CtnDataset.Active := true;
  result.name := result.classname+'_'+IntToStr(IdObj)+'_'+IntToStr(Idinformation);
    if Result.CtnDetail<>nil then
       begin
         result.ctnlist.EnabledAddInsert := true;
         if Result.CtnDetail.CtnDataSet = nil then
            Result.CtnDetail.CtnDataSet := TCtnDataset.Create(self);
        result.ctndetail.name := result.ctndetail.classname+'_'+IntToStr(IdObj)+'_'+IntToStr(Idinformation);
      end;
  if Result.CtnObjectNodes<>nil then
     begin
       for I := 0 to Result.CtnObjectNodes.Count-1 do
       begin
         Result.CtnObjectNodes[i].MergeToMaster := true;
       end;
     end;

end;

procedure TCustCtnQuestor_detail.setIdentobj(const Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnQuestor_detail.setIdinformation(value: Integer);
begin
  if FIdInformation <> value then
     begin
       Modified := true;
       if fParObs <> nil then
          FreeAndNil (fParObs);
     end;
  FIdInformation := value;
end;

procedure TCustCtnQuestor_detail.setIdProprietaire(value: Integer);
begin
  if FIdProprietaire <> value then Modified := true;
  FIdProprietaire := value;
end;

procedure TCustCtnQuestor_detail.SetupChildCtnObject(Owner: TCtnObjectList);
begin
//  FIdObj := CreateIdCtnObject (self);
  fActive := true;
  fVisible := true;
  fAutoCreateCtnLink := true;
  fAutoCreateCtnNode := true;
end;

class procedure TCustCtnQuestor_detail.SetupFieldsProperties;
begin
   with FieldInfoByName ('Description') do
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
     size:=100;
   end;

   with FieldInfoByName ('IdProprietaire') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := False;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Propriétaire mesure';
     EditMask := '';
     Visible := true;
     Dictionary := diDicProprietaireMesure;
     ChildLinkDictionary := stIdInformation;
     DisplayFormat := '';
     EditFormat := '';
   end;

   with FieldInfoByName ('idinformation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CtnObjectclassname') do
   begin
     DisplayLabel := 'Classe objet container';
     ReadOnly := true;
     Visible := true;
     DisplayWidth := 30;
     Size :=40;
   end;
   with FieldInfoByName ('DateModification') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Date Modification';
     DisplayFormat :='dd/mm/yyyy';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('AutoCreateCtnLink') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Création auto des liens 1:n';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('AutoCreateCtnNode') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Création auto des liens 1:1';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('Active') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Création module de saisie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('visible') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Module de saisie visible';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('mergetomaster') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fusion des modules de saisie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('mergetoctnmaster') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Fusion du module de saisie avec ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('IdObjLocParentNode') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information du parent 1:1';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjLocParentList') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type information du parent 1:n';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeInformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnQuestor_detail.ClearInformations;
var
  o : TCustomCtnObject;
  ini : TIniManager;

begin
  if fParObs=nil then exit;
  
  fParObs.ClearAllContent;
  if FParObs.Loc.CtnObjectNodes<> nil then
     begin
       O := FParObs.Loc.CtnObjectNodes[0];
       Ini := TIniManager.Create (self);
       try
         Ini.NomSection:='questorEmbeded';
         Ini.LoadCtnObject(o,false);
         if o.CtnDetail <> nil then
           Ini.LoadCtnObject(o.CtnDetail,false);

       finally
         ini.Free;
       end;
     end;
end;

procedure TCustCtnQuestor_detail.LoadInformations (aPar : TCustCtnHecPar50);
begin
  if fparobs = nil then exit;
  fParObs.IdentObj := self.identobj;
  fParObs.IdentObjEx := aPar.IdentObjEx;
  if self.IdProprietaire=idPropExploitation then
     fParObs.IdentObjpar := aPar.IdentObjEx
   else
     fParObs.IdentObjpar := aPar.IdentObjPar;

  fParObs.IdInformation := idInformation;
  fParObs.IdObj := idObj;
  if not fParObs.modified then exit;

  fParObs.locate ('identobjquestor;identobjex;identobjpar;idinformation');
  if fParObs.IdentObj='' then
     begin
        fParObs.IdentObj := self.identobj;
        fParObs.IdentObjEx := aPar.IdentObjEx;
        if self.IdProprietaire=idPropExploitation then
           fParObs.IdentObjpar := aPar.IdentObjEx
         else
           fParObs.IdentObjpar := aPar.IdentObjPar;
        fParObs.IdInformation := idInformation;
        fParObs.IdObj := idObj;
        if fParObs.Loc.idObjLoc=0 then
           begin
             fParObs.Loc.IdObjLoc := fParObs.loc.GetNewId
           end;
        fParObs.IdObjloc := fParObs.Loc.idObjLoc;

     end;
end;


procedure TCustCtnQuestor_detail.StoreInformations (aPar : TCustCtnHecPar50; aDescription : AnsiString);
begin
if fparobs = nil then exit;

  fParObs.IdentObj := self.identobj;
  fParObs.IdentObjEx := aPar.IdentObjEx;
  if self.IdProprietaire=idPropExploitation then
     fParObs.IdentObjpar := aPar.IdentObjEx
   else
     fParObs.IdentObjpar := aPar.IdentObjPar;
  fParObs.IdInformation := idInformation;
  fParObs.IdObj := idObj;
  fParObs.IdObjloc := fParObs.Loc.idObjLoc;

  fParObs.Store;
end;

{ TCtnQuestor_Detail }
function TCtnQuestor_Detail.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnQuestor_Detail.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnQuestor_Detail;
end;

function TCtnQuestor_Detail.GetTableName: String;
begin
   result:='QUES_DETAIL';
end;


{ TCustCtnQuestor_ParObs }
constructor TCustCtnQuestor_ParObs.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount:=4;
end;

class function TCustCtnQuestor_ParObs.GetCtnClassID: string;
begin
  Result := '{7494400D-8C26-4999-9896-6F0BAF57A200}';
end;

function TCustCtnQuestor_ParObs.Getloc: TCustCtnHecloc50;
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

procedure TCustCtnQuestor_ParObs.SetIdentobj(value: Ansistring);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnQuestor_ParObs.SetIdentobjEx(value: Ansistring);
begin
  if FIdentObjEx <> value then Modified := true;
  FIdentObjEx := value;
end;

procedure TCustCtnQuestor_ParObs.SetIdentobjPar(value: Ansistring);
begin
  if FIdentObjPar <> value then Modified := true;
  FIdentObjPAr := value;
end;

procedure TCustCtnQuestor_ParObs.SetIdInformation(value: longint);
begin
  if FIdInformation <> value then Modified := true;
  FIdInformation := value;
end;

procedure TCustCtnQuestor_ParObs.SetIdObjloc(value: longint);
begin
  if FIdobjloc <> value then Modified := true;
  FIdobjloc := value;
end;

procedure TCustCtnQuestor_ParObs.SetupChildCtnObject(Owner: TCtnObjectList);
begin
end;

procedure TCustCtnQuestor_ParObs.Load;
begin
  inherited load;
end;

procedure TCustCtnQuestor_ParObs.Store;
var
  aPar : TCustCtnHecPar50;

begin
  aPar := nil;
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

(*
procedure TCustCtnQuestor_ParObs.StoreInformations (aPar : TCustCtnHecPar50; ADescription : ansiString);
begin
  floc.IdInformation := self.IdInformation;
  floc.IdObjLoc := self.FIdObjloc;
  floc.IdentObj := self.FIdentobjPar;
  floc.Proprietaire := aPar.Nom;
  floc.IdProprietaire := 3100319;
  floc.Description := aDescription;
  floc.DateCreation := today;
  floc.DateModification := today;
  floc.IdLocalisation :=0;
  if self.CtnMaster is TCustCtnQuestor_Detail then
    if self.CtnMaster.CtnParentList.CtnMaster is TCustCtnQuestor_Master then
       with TCustCtnQuestor_Master (self.CtnMaster.CtnParentList.CtnMaster) do
       begin
         floc.IdAuteur :=idAuteur;
         floc.IdTypeAcces := idTypeAcces;
         floc.Description := Description;
       end;

  inherited Store;
end;
*)

{ TCtnQuestor_ParObs }

function TCtnQuestor_ParObs.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnQuestor_ParObs.GetChildCtnClass: TCtnClass;
begin
  Result := TCustCtnQuestor_ParObs
end;

function TCtnQuestor_ParObs.GetTableName: String;
begin
  result := 'QUES_PAROBS'
end;

{ TMasterCtnQuestor_ParObs }

constructor TMasterCtnQuestor_ParObs.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;

function TMasterCtnQuestor_ParObs.GetAliasDatabase: string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TMasterCtnQuestor_ParObs.GetCtnClassID: string;
begin
  Result := '{65D74AEC-882C-410D-9AAC-F1C4024E3DFB}';
end;

function TMasterCtnQuestor_ParObs.GetTableName: String;
begin
  result:='QUES_PAROBS_MASTER';
end;

procedure TMasterCtnQuestor_ParObs.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnQuestor_ParObs.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnQuestor_ParObs.SetIdentobj(value: Ansistring);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TMasterCtnQuestor_ParObs.SetIdentobjEx(value: Ansistring);
begin
  if FIdentObjEx <> value then Modified := true;
  FIdentObjEx := value;
end;

procedure TMasterCtnQuestor_ParObs.SetIdentobjPar(value: Ansistring);
begin
  if FIdentObjPar <> value then Modified := true;
  FIdentObjPAr := value;
end;




class procedure TMasterCtnQuestor_ParObs.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdEnquete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Numéro de l''enquête';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Date_reception_1') do
   begin
     Alignment := taCenter;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date d''arrivée serie 1';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Id_Avancement_1') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
		 DisplayLabel := 'Etat serie 1';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicAvancementFormulaire;
		 ChildLinkDictionary := '';
		 DisplayFormat := '';
		 EditFormat := '';
	 end;
	 with FieldInfoByName ('Date_reception_2') do
	 begin
		 Alignment := taCenter;
		 ReadOnly := false;
		 Required := false;
		 DisplayWidth := 0;
		 DisplayLabel := 'Date d''arrivée serie 2';
		 EditMask := '';
		 Visible := true;
		 Dictionary := diDicVide;
		 ChildLinkDictionary := '';
		 DisplayFormat := 'dd/mm/yyyy';
	 end;
	 with FieldInfoByName ('Id_Avancement_2') do
	 begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
		 DisplayLabel := 'Etat serie 2';
     EditMask := '';
     Visible := true;
		 Dictionary := diDicAvancementFormulaire;
     ChildLinkDictionary := '';
     DisplayFormat := '';
	 end;
end;

{$ifdef applihector}
function TDBCtnLookupQuestor_detail.InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean;
var
  Ctn : TCustomCtnObject;

begin
//  'setDQuestor'
  Ctn := ACtnObject.CtnObjectByName('');
  Result:= inherited InitCtnDataset (Ctn);
  if Result then
     begin
       Dataset.Active := true;
       ListSource := ListDatasource;
       KeyField := 'idrecord';
       Listfield := 'Nom;Annee';
       Color := clYellow;
       DropDownWidth := 350;
       DropdownRows := 20;
       DropDownAlign := daRight;
     end;
end;

procedure TDBLookupQuestor_detail.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'mergetoctnmaster';
    Listfield := 'identobjpar;Annee;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := false;

    if ShowModal = mrOk then
       begin
        self.Text := keyValue;
        self.datasource.dataset.fieldByName('parcelle').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.SelectAll;
       end;
  finally
    freeForm;
  end;
end;

{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnQuestor_Master,TCtnQuestor_Detail,TCtnQuestor_ParObs,TMasterCtnQuestor_ParObs,TMasterCtnQuestor_ParObs_Master]);
end;


{ TMasterCtnQuestor_ParObs_Master }

constructor TMasterCtnQuestor_ParObs_Master.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;



Initialization
  try
    RegisterClasses([TCustCtnQuestor_Master,TCtnQuestor_Master,TCtnQuestor_Detail,TCustCtnQuestor_Detail,TMasterCtnQuestor_ParObs,TCtnQuestor_ParObs,TCustCtnQuestor_ParObs,TMasterCtnQuestor_ParObs_Master]);
  except
  end;
{$ifdef AppliHector}
//    RegisterCtnPropertyEditor('TCtnQuestor_Detail','MergeToCtnMaster',TDBCtnLookupQuestor_detail);
    RegisterCtnPropertyEditor('TCtnQuestor_Detail','MergeToCtnMaster',TDBLookupQuestor_detail);
{$endif}
finalization
end.