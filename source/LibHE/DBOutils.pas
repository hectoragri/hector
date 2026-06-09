{$INCLUDE Directives.pas}

unit DBOutils;

interface

uses
  Classes,Windows,SysUtils,DB, ee
{$ifdef UseFIB}
  FIBDatabase,FIBDataset,FIBTables,
{$endif}
{$ifdef UseIBX}
  IBDatabase, IBQuery, IBTable,IBCustomDataSet,IBStoredProc,IBUpdateSQL,
{$endif}
{$ifdef UseIBO}
  IB_Components, IB_StoredProc,
{$endif}
{$ifdef UseBDE}
  DBTables,DBClient,BDE,SConnect,
{$endif}
  HeCtn;

{*********************************************************************}
{*                          TJournaling                     }
{*********************************************************************}

type
  TCustJournaling = class (TCustomCtnObject)
  private
    FIdentObj    : string;
    FIdRecord    : longint;
    FIdObjAuteur : longint;
    FDate        : TDateTime;
    FHeure       : TDateTime;
    FVersion     : double;
    FEtat        : integer;
    procedure SetIdentObj (value : string);
  public
    property IdentObj : string read FIdentObj write SetIdentObj;
    property IdRecord : longint read FIdRecord write FIdRecord;
    property IdObjAuteur : longint read FIdObjAuteur write FIdObjAuteur;
    property Etat : integer read FEtat write FEtat;
    property Version : double read FVersion write FVersion;
    property Heure : TDateTime read FHeure write FHeure;
    property Date : TDateTime read FDate write FDate;
  published
    property _00_IdentObj : string read FIdentObj write SetIdentObj;
    property _01_IdRecord : longint read FIdRecord write FIdRecord;
    property _02_IdObjAuteur : longint read FIdObjAuteur write FIdObjAuteur;
    property _03_Etat : integer read FEtat write FEtat;
    property _04_Version : double read FVersion write FVersion;
    property _05_Heure : TDateTime read FHeure write FHeure;
    property _06_Date : TDateTime read FDate write FDate;
  end;

  TInternalJournaling = class (TCustJournaling)
  public
    procedure InternalCreateDataset; override;
  end;

  TDBAutoInc = class (TCustomCtnObject)
  private
    FIdentObj    : string;
    FUtilisateur  : string;
    FIdRecord    : longint;
    procedure SetIdentObj (value : string);
  public
    constructor Create (AOwner : TComponent); override;
    procedure Execute;
    function CreateIdRecord (Cle : String) : longint;
    property IdentObj : string  read FIdentObj write SetIdentObj;
    property Utilisateur : string  read FUtilisateur write FUtilisateur;
    property IdRecord : longint  read FIdRecord write FIdRecord;
  published
//    property _00_IdentObj : string  read FIdentObj write SetIdentObj;
//    property _01_Utilisateur : string  read FUtilisateur write FUtilisateur;
    property _00_CodeTable : string  read FIdentObj write SetIdentObj;
    property _01_CodeRegion : string  read FUtilisateur write FUtilisateur;
    property _02_Result : longint  read FIdRecord write FIdRecord;
  end;

type
  TInternalDBAutoInc = class (TDBAutoInc)
  protected
    function GetTableName : string; override;
  public
    procedure InternalCreateDataset; override;
  end;


procedure CreateInternalDBAutoInc (AOwner : TComponent);
function CreateAutoIncIdRecord (Cle : String) : longint;
procedure DestroyInternalDBAutoInc;
function CreateIdCtnObject (ACtn : TCustomCtnObject) : longint;

procedure CreateInternalJournaling (AOwner : TComponent);
//function AddJournalingRecord (Cle : String;value : longint; state : integer) : longint;
procedure DestroyInternalJournaling;

function CreateTableName (ADatabaseName : string;ATableName : string) : string;
{$ifdef useFIB}
function CreateFIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBDataset;
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBCustomDataset;
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBDataset;
function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TFIBCustomDataset;
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TFIBDataset;
function GetFIBDatabase (ADatabaseName : string) : TFIBDatabase;
function ResetConnectionDatabase (ADatabase : TFIBDatabase) : boolean;
{$endif}
{$ifdef useIBO}
function CreateIBODataset (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
function _CreateQuery (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
function CreateQuery (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
function CreateStoredProc (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string; AStoredProcName : string) : TIBCtnDataset;
function CreateTable (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string;ATableName : string) : TIBCtnDataset;
function GetIBODatabase (ADatabaseName : string) : TIBCtnDatabase;
//function ResetConnectionDatabase (ADatabase : TFIBDatabase) : boolean;
{$endif}
{$ifdef useFIBIBX}
function CreateIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBCustomDataset;
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TIBCustomDataset;
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TIBDataset;
{$endif}
{$ifdef useIBX}
function CreateIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBCustomDataset;
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBQuery;
function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TIBCustomDataset;
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TIBDataset;
{$endif}
{$ifdef useBDE}
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TQuery;
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TTable;
function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TStoredProc;
function CreateClientDataset (AOwner : TComponent; ADataset : TDataset;  ARemoteServer : TSocketConnection;ATableName : string) : TClientDataset;
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TQuery;
function GetDatabase (ADatabaseName : string) : TDatabase;
{$endif}

function GetValidIBUserName (s : string) : string;
function GetFIBAliasName (ADatabaseName : string) : string;

procedure MessageSauve;
procedure MessageCharge;
procedure MessageDetruit;
procedure MessageFin;


var
  InternalJournaling : TInternalJournaling;
  CodeRegion : string;

implementation

uses
  Registry,CtnSysTools,Forms,Dialogs,CtnConsts,UMessages;

procedure MessageSauve;
var
  S : string;

begin
  S := 'Enregistrement...';
  if Assigned (Application.MainForm) then
     SendMessage (Application.MainForm.Handle,wm_MessageTravail,0,longint (S));
end;

procedure MessageCharge;
var
  S : string;
begin
  S := 'Chargement...';
  if Assigned (Application.MainForm) then
     SendMessage (Application.MainForm.Handle,wm_Messagetravail,0,longint (S));
end;

procedure MessageDetruit;
var
  S : string;
begin
  S := 'Destruction...';
  if Assigned (Application.MainForm) then
     SendMessage (Application.MainForm.Handle,wm_Messagetravail,0,longint (S));
end;

procedure MessageFin;
var
  S : string;
begin
  if Assigned (Application.MainForm) then
     SendMessage (Application.MainForm.Handle,wm_Messagetravail,0,longint (S));
end;

function GetFIBAliasName (ADatabaseName : string) : string;
var
  Reg : TRegistry;

begin
  Result := '';
  Reg := TRegistry.Create;
       //  Reg.LazyWrite := False;
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    Reg.OpenKey('\Software\FIBDatabase', True);
    Result := Reg.ReadString(ADatabaseName);
  finally
    Reg.Free;
  end; //try
end;

function GetValidIBUserName (s : string) : string;
var
  i : integer;
  St : string;

begin
  St := '';
  for i := 1 to length (S) do
  if S [i] <> '-' then
     St := St + s[i];
  Result := St;
end;

{$ifdef UseBDE}
function GetDatabase (ADatabaseName : string) : TDatabase;
var
  St : string;

begin
  Result := Session.FindDatabase (ADatabaseName);

  if not Assigned (Result) then
     begin
       if Session.isAlias (ADatabaseName) then
          begin
//             L : TStringList.Create;
//             Session.GetAliasParams(ADatabaseName,L);
             Result := Session.FindDatabase (ADatabaseName);
          end;
       if Result = nil then
          begin
            Result := TDatabase.Create (Session);
            if Assigned (Result) then
               begin
                 Result.DatabaseName := ADatabasename;
                 result.loginPrompt:= false;

                 St := UpperCase (NomUtilisateurReseau);
                 St := GetValidIBUserName (St);

                 if St <> '' then
                    begin
                      Result.Params.Add ('USER NAME='+ST);
                      Result.Params.Add ('PASSWORD=ibitb');
                    end
                  else
                    begin
                      Result.Params.Add ('USER NAME=SYSDBA');
                      Result.Params.Add ('PASSWORD=masterkey');
                    end;
               end;
             try
               Result.Open;
             except
               ShowMessage ('Connection à la base de donnée impossible !');
               Halt;
               Application.Terminate;
             end;
          end;
     end;
end;
{$endif}

{$ifdef UseIBO}
function GetIBODatabase (ADatabaseName : string) : TIBCtnDatabase;
var
  St : string;

begin
  Result := IBODatabaseList.FindDatabase (ADatabaseName);

  if not Assigned (Result) then
     begin
       Result := IBODatabaseList.AddDatabase (ADatabaseName);
       if not Assigned (Result) then
          exit;
       if not Result.Connected then
          begin
            result.LoginPrompt:= false;
            St := UpperCase (NomUtilisateurReseau);
            St := GetValidIBUserName (St);

            if St <> '' then
               begin
                 Result.Username := ST;
                 Result.Password := 'ibitb';
                 Result.CharSet := 'ISO8859_1';
               end
             else
               begin
                 Result.Username :='SYSDBA';
                 Result.Password := 'masterkey';
                 Result.CharSet := 'ISO8859_1';
               end;
          end;
     end;
  try
    if not Result.Connected then
       Result.Open;
  except
    ShowMessage ('Connection à la base de donnée impossible !');
    Halt;
    Application.Terminate;
  end;
end;
{$endif}

{$ifdef UseFIB}
function ResetConnectionDatabase (ADatabase : TFIBDatabase) : boolean;
begin
  Result := true;
  try
    ADatabase.ForceClose;
  except
  end;
  try
    ADatabase.Open;
  except
    Result := false;
  end;
end;

function GetFIBDatabase (ADatabaseName : string) : TFIBDatabase;
var
  St : string;

begin
  Result := FIBDatabaseList.FindDatabase (ADatabaseName);

  if not Assigned (Result) then
     begin
       Result := FIBDatabaseList.AddDatabase (ADatabaseName);
       if not Assigned (Result) then
          exit;
       if not Result.Connected then
          begin
            result.UseLoginPrompt:= false;
            St := UpperCase (NomUtilisateurReseau);
            St := GetValidIBUserName (St);

            if St <> '' then
               begin
                 Result.DBParams.Add ('USER_NAME='+ST);
                 Result.DBParams.Add ('PASSWORD=ibitb');
                 Result.DBParams.Add ('lc_ctype=ISO8859_1');
               end
             else
               begin
                 Result.DBParams.Add ('USER_NAME=SYSDBA');
                 Result.DBParams.Add ('PASSWORD=masterkey');
                 Result.DBParams.Add ('lc_ctype=ISO8859_1');
               end;
          end;
     end;
  try
    if not Result.Connected then
       Result.Open;
  except
    ShowMessage ('Connection à la base de donnée impossible !');
    Halt;
    Application.Terminate;
  end;
end;
{$endif}
{$ifdef UseIBX}
function GetIBDatabase (ADatabaseName : string) : TIBDatabase;
var
  St : string;

begin
  Result := IBDatabaseList.FindDatabase (ADatabaseName);

  if not Assigned (Result) then
     begin
       Result := IBDatabaseList.AddDatabase (ADatabaseName);
       if not Assigned (Result) then
          exit;
       result.LoginPrompt:= false;
       St := UpperCase (NomUtilisateurReseau);
       St := GetValidIBUserName (St);

       if St <> '' then
          begin
            Result.Params.Add ('USER_NAME='+ST);
            Result.Params.Add ('PASSWORD=ibitb');
            Result.Params.Add ('lc_ctype=ISO8859_1');
          end
        else
          begin
            Result.Params.Add ('USER_NAME=SYSDBA');
            Result.Params.Add ('PASSWORD=masterkey');
            Result.Params.Add ('lc_ctype=ISO8859_1');
          end;
     end;
  try
    Result.Open;
  except
    ShowMessage ('Connection à la base de donnée impossible !');
    Halt;
    Application.Terminate;
  end;
end;
{$endif}

function CreateTableName (ADatabaseName : string; ATableName : string) : string;
var
  i : integer;

begin
  Result := ATableName;

{$ifdef UseBDE}
  if Session.GetAliasDriverName(ADatabaseName) = 'STANDARD' then
     Result := ATableName+'.DB'
   else
{$endif}
     begin
       i := pos ('.',ATableName);
       if i <> 0 then
          Result := copy (ATableName,1,i-1);
     end;
end;

{$ifdef USeBDE}
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TTable;
var
  DBTmp : TDatabase;
  i : integer;

begin
  Result := nil;
  DBTmp := GetDatabase (ADatabaseName);
  if not Assigned (DBTmp) then exit;
(*
  with DBTmp do
  begin
    Connected := false;
    AliasName := ADatabaseName;
    Connected := true;
  end;
*)

  if Session.GetAliasDriverName(ADatabaseName) = 'STANDARD' then
     ATableName := ATableName+'.DB'
   else
     begin
       i := pos ('.',ATableName);
       if i <> 0 then
          ATableName := copy (ATableName,1,i-1);
     end;

  if not Assigned (ADataset) then
     Result := TTable.Create (AOwner)
   else
     Result := ADataset as TTable;
  Result.DatabaseName := DBTmp.DatabaseName;
  Result.TableName := ATableName;
end;

function CreateClientDataset (AOwner : TComponent; ADataset : TDataset;  ARemoteServer : TSocketConnection;ATableName : string) : TClientDataset;
var
  i : integer;

begin
  if not Assigned (ADataset) then
     Result := TClientDataset.Create (AOwner)
   else
     Result := ADataset as TClientDataset;
  Result.RemoteServer := ARemoteServer;
  Result.ProviderName := ATableName;
end;


function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TQuery;
var
  DBTmp : TDatabase;

begin
  DBTmp := GetDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TQuery.Create (AOwner)
   else
     Result := ADataset as TQuery;
  Result.DatabaseName := DBTmp.DatabaseName;
  Result.UniDirectional := true;
  Result.RequestLive := false;
  Result.CachedUpdates := true;
  Result.UpdateMode := upWhereKeyOnly;
  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;
{$endif}

{$ifdef UseFIBIBX}
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBCustomDataset;
var
  DBTmp : TIBDatabase;

begin
  DBTmp := GetIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIBDataset.Create (AOwner)
   else
     Result := ADataset as TIBCustomDataset;
  Result.Database := DBTmp;
  Result.Transaction := TIBTransaction.Create (AOwner);
  Result.Transaction.DefaultDatabase := DbTmp;

  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;

function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
begin
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName) as TIBDataset;
  with Result do
  begin
    UniDirectional := true;
    CachedUpdates := true;
  end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TIBCustomDataset;
begin
  Result := _CreateQuery (AOwner,TFIBStoredProc.Create (AOwner),ADatabaseName);
  with Result as TFIBStoredProc do
    StoredProcName := AStoredProcName;
end;

function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TIBDataset;
var
  DBTmp : TIBDatabase;

begin
  Result := nil;
end;
{$endif}

{$ifdef UseFIB}
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBCustomDataset;
var
  DBTmp : TFIBDatabase;

begin
  DBTmp := GetFIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TFIBDataset.Create (AOwner)
   else
     Result := ADataset as TFIBCustomDataset;

  if Result.Database <> DBTmp then
     Result.Database := DBTmp;
  if not (AOwner is TCustomctnObject) then
     begin
       if Result.Transaction = nil then
          Result.Transaction := TFIBTransaction.Create (AOwner);
       Result.Transaction.DefaultDatabase := DbTmp;
     end;

  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;

function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBDataset;
begin
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName) as TFIBDataset;
  with Result do
  if not Active then
     begin
       UniDirectional := true;
       CachedUpdates := true;
     end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TFIBCustomDataset;
begin
  Result := _CreateQuery (AOwner,TFIBStoredProc.Create (AOwner),ADatabaseName);
  with Result as TFIBStoredProc do
    StoredProcName := AStoredProcName;
end;

function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TFIBDataset;
var
  DBTmp : TFIBDatabase;

begin
  Result := nil;
end;
{$endif}

{$ifdef UseIBO}
function _CreateQuery (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
var
  DBTmp : TIBCtnDatabase;

begin
  DBTmp := GetIBODatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIB_Query.Create (AOwner)
   else
     Result := ADataset as TIBCtnDataset;

  if Result.IB_Connection <> DBTmp then
     Result.IB_Connection := DBTmp;
  if not (AOwner is TCustomctnObject) then
     begin
       if Result.IB_Transaction = nil then
          Result.IB_Transaction := TIB_TransactionSingle.Create (AOwner);
       Result.IB_Transaction.AutoCommit := false;
       TIB_TransactionSingle (Result.IB_Transaction).IB_Connection := DbTmp;
     end;

  if AOwner is TCustomctnObject then
     begin
//       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
//       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
//       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;

function CreateQuery (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
begin
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName) as TIBCtnDataset;
  with Result do
  if not Active then
     begin
       if Result is TIB_Query then
          TIB_Query (Result).CachedUpdates := true;
     end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string; AStoredProcName : string) : TIBCtnDataset;
begin
  Result := _CreateQuery (AOwner,TIB_StoredProc.Create (AOwner),ADatabaseName);
  with Result as TIB_StoredProc do
    StoredProcName := AStoredProcName;
end;

function CreateTable (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string;ATableName : string) : TIBCtnDataset;
var
  DBTmp : TIBCtnDatabase;

begin
  Result := nil;
end;
{$endif}

{$ifdef UseBDE}
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TQuery;
var
  DBTmp : TDatabase;

begin
  DBTmp := GetDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TQuery.Create (AOwner)
   else
     Result := ADataset as TQuery;
  Result.DatabaseName := DBTmp.DatabaseName;
  Result.UniDirectional := true;
  Result.RequestLive := false;
  Result.CachedUpdates := true;
  Result.UpdateMode := upWhereKeyOnly;
  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TStoredProc;
var
  DBTmp : TDatabase;

begin
  DBTmp := GetDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TStoredProc.Create (AOwner)
   else
     Result := ADataset as TStoredProc;
  Result.DatabaseName := DBTmp.DatabaseName;
  Result.StoredProcName := AStoredProcName;
end;
{$endif}

{$IFDEF UseFIB}
function CreateFIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TFIBDataset;
var
  DBTmp : TFIBDatabase;

begin
  DBTmp := GetFIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TFIBDataset.Create (AOwner)
   else
     Result := ADataset as TFIBDataset;
  Result.Database := DBTmp;
  Result.UniDirectional := true;
//  Result.RequestLive := false;
  Result.CachedUpdates := true;
//  Result.UpdateMode := upWhereKeyOnly;
//  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;
{$endif}

{$IFDEF UseIBO}
function CreateIBODataset (AOwner : TComponent; ADataset : TIBCtnDataset; ADatabaseName : string) : TIBCtnDataset;
var
  DBTmp : TIBCtnDatabase;

begin
  DBTmp := GetIBODatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIB_Query.Create (AOwner)
   else
     Result := ADataset as TIBCtnDataset;
  Result.IB_Connection := DBTmp;
//  Result.UniDirectional := true;
//  Result.RequestLive := false;
  if Result is TIB_Query then
     TIB_Query(Result).CachedUpdates := true;
//  Result.UpdateMode := upWhereKeyOnly;
//  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
//       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
//       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
//       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;
{$endif}

{$IFDEF UseFIBIBX}
function CreateIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
var
  DBTmp : TIBDatabase;

begin
  DBTmp := GetIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIBDataset.Create (AOwner)
   else
     Result := ADataset as TIBDataset;
  Result.Database := DBTmp;
  Result.UniDirectional := true;
//  Result.RequestLive := false;
  Result.CachedUpdates := true;
//  Result.UpdateMode := upWhereKeyOnly;
//  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;
{$endif}

{$IFDEF UseIBX}
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBCustomDataset;
var
  DBTmp : TIBDatabase;

begin
  DBTmp := GetIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIBQuery.Create (AOwner)
   else
     Result := ADataset as TIBCustomDataset;
  Result.Database := DBTmp;
  Result.Transaction := TIBTransaction.Create (AOwner);
  Result.Transaction.DefaultDatabase := DbTmp;

  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;

function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBQuery;
begin
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName) as TIBQuery;
  with Result do
  begin
    UniDirectional := true;
    CachedUpdates := true;
  end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string; AStoredProcName : string) : TIBCustomDataset;
begin
  Result := _CreateQuery (AOwner,TIBStoredProc.Create (AOwner),ADatabaseName);
  with Result as TIBStoredProc do
    StoredProcName := AStoredProcName;
end;

function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string;ATableName : string) : TIBDataset;
var
  DBTmp : TIBDatabase;

begin
  Result := nil;
end;

function CreateIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : string) : TIBDataset;
var
  DBTmp : TIBDatabase;

begin
  DBTmp := GetIBDatabase (ADatabaseName);
  if not Assigned (ADataset) then
     Result := TIBDataset.Create (AOwner)
   else
     Result := ADataset as TIBDataset;
  Result.Database := DBTmp;
  Result.UniDirectional := true;
//  Result.RequestLive := false;
  Result.CachedUpdates := true;
//  Result.UpdateMode := upWhereKeyOnly;
//  Result.CacheBlobs := false;
  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
end;
{$endif}


var
  InternalDBAutoInc : TInternalDBAutoInc;

constructor TDBAutoInc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TDBAutoInc.SetIdentObj (value : string);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

procedure TDBAutoInc.Execute;
begin
  ReadWrite := true;
  Load;
end;

function TDBAutoInc.CreateIdRecord (Cle : String) : longint;
begin
  IdentObj := Cle;
  Modified := true;
  FUtilisateur := DBOutils.CodeRegion;
  if FUtilisateur = 'X' then
     FUtilisateur :='P';
  if FUtilisateur = '' then
     FUtilisateur := 'P';
  Execute;
  Result := FIdRecord
end;

function TInternalDBAutoInc.GetTableName : string;
begin
  Result := 'GET_IDRECORD';
end;
  
procedure TInternalDBAutoInc.InternalCreateDataset;
begin
  Dataset := CreateStoredProc (self,Dataset,stAliasHector_Base,TableName);
end;

procedure TCustJournaling.SetIdentObj (value : string);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;


procedure TInternalJournaling.InternalCreateDataset;
begin
{$ifdef UseBDE}
  Dataset := CreateTable (self,Dataset,'Hector_Local','HECMAJ50');
  try
    with Dataset as TTable do
    begin
      Active := true;
    end;
  except
    Dataset.Free;
  end;
{$endif}
end;

(*
function getIpAdresse (HostName : string) : string;
var
  IPAddr : u_long; 	{ 32 bit IP address }  Phe: PHostEnt;    szData  : array[0..256] of char;begin  Result := '255.255.255.255';  StrPCopy(szData, Trim(HostName));  Phe := WinSock.GetHostByName(szData);  if Phe <> nil then     begin       IPAddr := PInAddr(Phe^.h_addr_list^)^.s_addr;       with PInAddr(Phe^.h_addr_list^)^.s_un_b do         Result := IntToStr (ord (s_b1))+'.'+IntToStr (ord(s_b2))+'.'+IntToStr (ord(s_b3))+'.'+IntToStr (ord (s_b4));     end;end;

function DoInternalPing (Host : string) : integer;
begin
  if not Assigned (InternalPing) then
     begin
       InternalPing := TPing.Create (nil);
     end;
  InternalPing.Address := Host;
  InternalPing.Ping;
  Result := 0;
end;

procedure Ping;
begin
  try
    DoInternalPing (IpHost);
  except
  end;
end;
*)

function CreateAutoIncIdRecord (Cle : String) : longint;
begin
  Result := 0;
  if Assigned (InternalDBAutoInc) then
     Result := InternalDBAutoInc.CreateIdRecord (Cle);
end;

function CreateIdCtnObject (ACtn : TCustomCtnObject) : longint;
var
  Cle : string;

begin
  Result := 0;
  if not Assigned (ACtn) then exit;
  if Assigned (ACtn.Dataset) then
     Cle := ACtn.TableName
   else
     if Assigned (ACtn.CtnParentList) then
        if Assigned (ACtn.CtnParentList.CtnDetail) then
           Cle := ACtn.CtnParentList.CtnDetail.TableName
         else
           Cle := ACtn.TableName;

  Result := CreateAutoIncIdRecord (Cle);
end;

procedure CreateInternalDBAutoInc (AOwner : TComponent);
begin
  if not Assigned (InternalDBAutoInc) then
     begin
       InternalDBAutoInc := TInternalDBAutoInc.CreateWithDataset (AOwner);
       InternalDBAutoInc.Utilisateur := CodeRegion;
     end;
end;

procedure DestroyInternalDBAutoInc;
begin
  if Assigned (InternalDBAutoInc) then
     InternalDBAutoInc.Free;
  InternalDBAutoInc := nil;
end;

procedure CreateInternalJournaling (AOwner : TComponent);
begin
  if not Assigned (InternalJournaling) then
     InternalJournaling := TInternalJournaling.CreateWithDataset (AOwner);
end;

procedure DestroyInternalJournaling;
begin
  if Assigned (InternalJournaling) then
     InternalJournaling.Free;
  InternalJournaling := nil;
end;

initialization
  CodeRegion := '';
  InternalDBAutoInc := nil;
  InternalJournaling := nil;
  RegisterClasses ([TCustJournaling,TInternalJournaling,TInternalDBAutoInc,TDBAutoInc]);
finalization
end.

(*
    unit dbughelp;    interface    uses
      Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
      StdCtrls, DB;    type      TForm1 = class(TForm)      Memo1: TMemo;
      procedure FormCreate(Sender: TObject);      private
        { Private declarations }      public        { Public declarations }
        procedure MyHandler(Sender: TObject; E:Exception);      end;    var
      Form1: TForm1;    implementation    {$R *.DFM}
    procedure TForm1.FormCreate(Sender: TObject);    begin
      Application.OnException := MyHandler;    end;
    procedure TForm1.MyHandler(Sender: TObject; E: Exception);    var
      i: Word;      F: BDEEngineError;    begin
      Memo1.Lines.Add('== Begin Entries for Exceptions ==');
      Memo1.Lines.Add(E.ClassName);      if (E is BDEEngineError) then begin
        F := BDEEngineError(E);
        Memo1.Lines.Add('ErrorCount = ' + IntToStr(F.ErrorCount));
        for i := 0 to F.ErrorCount - 1  do begin          Memo1.Lines.Add(' ');
          Memo1.Lines.Add('----------');          Memo1.Lines.Add(' ');
          Memo1.Lines.Add('NativeError = ' + IntToStr(F.Errors[i].NativeError));
          Memo1.Lines.Add('Message = ' + F.Errors[i].Message);
          Memo1.Lines.Add('ErrorCode = ' + IntToStr(F.Errors[i].ErrorCode));
        end;      end;      Memo1.Lines.Add('== End Entries for Exceptions ==');
    end;             end.
    *)

