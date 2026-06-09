{   PROJET : Objets containers
    unité HeCtnSession.pas
    Mise à jour le 15/08/2010
    Copyright (c) 85,2015 Hervé Escriou,  Ver 6.0   }
unit HeCtnSession;

interface

uses
  Db,Collection,
{$ifndef UseSoapOnly}
  {$ifdef UseFIBPlus}
  CtnFibDB,
  FIBDatabase, FIBQuery, FIB,FIBDataset,pFIBDataset,pFIBdatabase,pFIBProps,
  {$else}
  {$ifdef UseFIB}
  FIBDatabase, FIBQuery, FIBTables,FIB,FIBDataset,
  {$endif}
  {$endif}
{$endif}
{$ifndef Android}
  Windows,
  {$endif}
  Classes;

{$ifdef UseFIBFibPlus}
{@exclude}
{$ifndef UseSoapOnly}
type
//  TIBCtnQuery = TCtnFIBDataset;
  TIBCtnStoredProc = TCtnFIBStoredProc;
  TIBCtnDatabase = TCtnFIBDatabase;
  TIBCtnTransaction = TCtnFIBTransaction;
{$endif}

{$endif}

type
  TIBCtnDataset = TDataset;
  TIBCtnDatasource = TDatasource;
  TIBCtnField = TField;

type
{Classe permettant d'isoler les connections à la base de donnée}
  TCtnSession = class;
{$ifdef UseFIBFibPlus}
{Classe permettant de gérer un pool de connexion aux bases de données}
  TIBDatabaseList = class (TObjectStringList)
  private
    FCtnIBSession : TCtnSession;
  protected
  public
    destructor Destroy; override;
{$ifndef UseSoapOnly}
    procedure CloseDatabase (Database: TIBCtnDatabase);
    function FindDatabase(const DatabaseName: Ansistring;const RegistrySubKey : Ansistring =''): TIBCtnDatabase;
    function OpenDatabase(const DatabaseName: Ansistring;const RegistrySubKey : Ansistring =''): TIBCtnDatabase;
    function AddDatabase(const DatabaseName: Ansistring;UserRegistry : boolean=true; RegistrySubKey : Ansistring =''): TIBCtnDatabase;
{$ifdef ver185}
    procedure dbLostConnect(Database: TFIBDatabase; E: EFIBError; var Actions: TOnLostConnectActions);
{$else}
    procedure dbLostConnect(Database: TFIBDatabase; E: EFIBError; var Actions: TOnLostConnectActions; var DoRaise:boolean);
{$endif}
    function ConnectDatabase (DB : TIBCtnDatabase): boolean;
    procedure DisConnectDatabase (DB : TIBCtnDatabase);
    function ResetConnectionDatabase (ADatabase : TCtnFIBDatabase) : boolean;
{$endif}
    procedure GetAliasNames(List: TStrings);
  end;
{$endif}

{@exclude}
  TAliasDatabase = class(TCollectionItem)
  private
    FAliasName : string;
    FDatabaseName : string;
    FAliasPersistent : boolean;
  protected
    function GetDisplayName: String; override;
  public
    constructor Create(Collection: TCollection); override;
    procedure Assign(Source: TPersistent); override;
  published
    property AliasName : string read FAliasName write FAliasName;
    property DatabaseName : string read FDatabaseName write FDatabaseName;
    property AliasPersistent : boolean read FAliasPersistent write FAliasPersistent;
  end;

{@exclude}
  TListAliasDatabase = class (TCollection)
  private
    FIBSession: TCtnSession;
    function GetItem(Index: Integer): TAliasDatabase;
    procedure SetItem(Index: Integer; Value: TAliasDatabase);
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(IBSession: TCtnSession);
    function Add: TAliasDatabase;
    property Items[Index: Integer]: TAliasDatabase read GetItem write SetItem; default;
    property IBSession: TCtnSession read FIBSession write FIBSession;
  end;


{Classe permettant d'isoler les connections à la base de donnée}
  TCtnSession = class (TComponent)
  private
{$ifndef Android}
{$ifdef UseFIBFibPlus}
    FDatabaseList : TIBDatabaseList;
{$ifndef UseSoapOnly}
    FDatabase : TCtnFIBDatabase;
{$endif}
{$endif}
    FAliasList : TListAliasDatabase;
    FCurrentUser : boolean;
    FMultiThread : boolean;
    FKey : HKey;
    FSubKey : Ansistring;
    FSessionId : Ansistring;
    FIPSite : Ansistring;
    procedure SetMultiThread (value : boolean);
    procedure SetCurrentUser (value : boolean);
    procedure SetKey (value : Hkey);
  public
    Dictionnaires : TObject;
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure Store;
    function GetServerPathFromAlias (ADatabaseName : Ansistring) : Ansistring;
    function ConnectQuery (Query : TDataset; const AliasName: Ansistring; CreateTransaction : boolean): boolean; overload;
{$ifdef UseFIBFibPlus}
    property IBDatabaseList : TIBDatabaseList read FDatabaseList write FDatabaseList;
{$ifndef UseSoapOnly}
    function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : Ansistring) : TCtnFIBDataset; overload;
    function ConnectQuery (Query : TCtnFIBQuery; const AliasName: Ansistring; CreateTransaction : boolean): boolean; overload;
    procedure DisConnectQuery (Query : TCtnFIBQuery; Freetransaction : boolean); overload;
    function CreateQuery (AOwner : TComponent; ADataset : TCtnFIBQuery; ADatabaseName : Ansistring) : TCtnFIBQuery; overload;
    function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : Ansistring; AStoredProcName : Ansistring) : TCtnFIBCustomDataset;
{$endif}
{$endif}
    procedure DisConnectQuery (Query : TDataset; Freetransaction : boolean); overload;
  published
    property Alias : TListAliasDatabase Read FAliasList Write FAliasList;
    property CurrentUser : boolean read FCurrentUser write SetCurrentUser;
    property MultiThread : boolean read FMultiThread write SetMultiThread;
    property Key : HKey read FKey write SetKey;
    property SubKey : Ansistring read FSubKey write FSubKey;
    property SessionID : Ansistring read FSessionID write FSessionID;
    property IPSite : Ansistring read FIPSite write FIPSite;
{$endif}
  end;

{$ifdef UseFIBFibPlus}
var
  IBDatabaseList : TIBDatabaseList;
{$endif}

{Renvoie le chemin complet d'accès à une base de donnée dont l'alias est ADatabaseName
Cherche par défaut dans la clé de registre Current_USER et dans la clé Software/idbatabase}
function GetIBServerPathFromAlias (ADatabaseName : string; UserRegistry : boolean;const RegistrySubKey : string ='') : string;

implementation

uses
  ctnconsts,
{$ifndef Android}
  debugtools,
  CtnDbTools,
  Registry,
  Controltools,
{$endif}
  LibTools,Dictios,
  ctnsystools,System.SysUtils;


constructor TListAliasDatabase.Create(IBSession: TCtnSession);
begin
  inherited Create(TAliasDatabase);
  FIBSession := IBSession;
end;

function TListAliasDatabase.GetOwner: TPersistent;
begin
  Result := FIBsession;
end;

procedure TListAliasDatabase.SetItem (index : integer; value : TAliasDatabase);
begin
  inherited SetItem(Index, Value);
end;

function TListAliasDatabase.GetItem (index : integer) : TAliasDatabase;
begin
  Result := TAliasDatabase(inherited GetItem(Index));
end;

function TListAliasDatabase.Add: TAliasDatabase;
begin
  Result := TAliasDatabase(inherited Add);
end;

constructor TAliasDatabase.Create(Collection: TCollection);
begin
  inherited Create(Collection);
end;

procedure TAliasDatabase.Assign(Source: TPersistent);
begin
  if Source is TAliasDatabase then
  begin
  end
  else inherited Assign(Source);
end;


function TAliasDatabase.GetDisplayName: string;
begin
  Result := AliasName;
  if Result = '' then Result := inherited GetDisplayName;
end;

function GetIBServerPathFromAlias (ADatabaseName : string; UserRegistry : boolean; const RegistrySubKey : string ='') : string;
begin
  Result := '';
{$ifdef UseFIBFibPlus}
  if not Assigned (IBDatabaseList) then exit;
  with IBDatabaseList do
    if Assigned (FCtnIBSession) then
       Result := FCtnIBSession.GetServerPathFromAlias(ADatabaseName)
     else
{$endif}
       begin
         if UserRegistry then
            Result := CtnSysTools.GetServerPathFromAlias(ADatabaseName,HKEY_CURRENT_USER,RegistrySubKey)
          else
            Result := CtnSysTools.GetServerPathFromAlias(ADatabaseName,HKEY_LOCAL_MACHINE,RegistrySubKey);
       end;
end;


constructor TCtnSession.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifdef UseFIBFibPlus}
  FDatabaseList := HeCtnSession.IBDatabaseList;
  if FDatabaseList <> nil then
     FDatabaseList.FCtnIBSession := self;
  FAliasList := TListAliasDatabase.Create (self);
//  FKey := HKEY_CURRENT_USER;
{$endif}
  FKey := HKEY_LOCAL_MACHINE;
  self.Dictionnaires := dictios.Dictionnaires;
end;

destructor TCtnSession.Destroy;
begin
  Store;
{$ifdef UseFIBFibPlus}
  if FDatabaseList <> nil then
     FDatabaseList.FCtnIBSession := nil;
  FDatabaseList := nil;
{$endif}
  FAliasList.Free;
{$ifndef UseSoapOnly}
  LibTools.ReleaseDatabase(FDatabase);
{$endif}
  inherited Destroy;
end;

function TCtnSession.ConnectQuery (Query : TDataset; const AliasName: Ansistring; CreateTransaction : boolean): boolean;
var
  OldInTransaction : boolean;

begin
  result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Query is TCtnFIBCustomDataset then
     begin
       if Query.Active then
          Query.Active := false;

       if FDatabase <> nil then
          begin
            if not AnsiSameText (FDatabase.DBName, GetIBServerPathFromAlias(AliasName,self.CurrentUser,self.SubKey)) then
               begin
//  A tester
                 try
                   DisconnectQuery (Query,false);
                   LibTools.DisConnectQuery (Query as TCtnFIBDataset,false);
                   FDatabase := nil;
                 except
                 end;
               end;
          end;

       if FDatabase <> nil then
          begin
            if TCtnFIBCustomDataset(Query).Database = nil then
               TCtnFIBCustomDataset(Query).Database := FDatabase;
(*
            if CreateTransaction then
               begin
                 if TFIBQuery(Query).Transaction = nil then
                    TFIBQuery(Query).Transaction := FDatabase.Transaction
               end
             else
*)


               if TCtnFIBCustomDataset(Query).Transaction <> nil then
                  begin
                    OldInTransaction := TCtnFIBCustomDataset(Query).transaction.InTransaction;
                    if TCtnFIBCustomDataset(Query).Transaction.DefaultDatabase <> FDatabase then
                       begin
                    if TCtnFIBCustomDataset(Query).transaction.InTransaction then
                       TCtnFIBCustomDataset(Query).transaction.Active := false;

                    TCtnFIBCustomDataset(Query).Transaction.DefaultDatabase := FDatabase;
                    if OldInTransaction then
                       TCtnFIBCustomDataset(Query).transaction.StartTransaction;
                       end;
                  end
                else
                  begin
                    TCtnFIBCustomDataset (Query).Transaction := TCtnFIBTransaction.Create (self);
                    TCtnFIBCustomDataset(Query).Transaction.DefaultDatabase := TCtnFIBCustomDataset(Query).Database;
                  end;
            Result := true;
          end
        else
          begin
            Result := LibTools.ConnectQuery (Query as TCtnFIBCustomDataset,AliasName,CreateTransaction,'',FSessionID,self.CurrentUser);
            FDatabase := TCtnFIBCustomDataset(Query).Database as TCtnFIBDatabase;
//            TFIBDataset(Query).transaction.StartTransaction;
          end;
     end;
{$endif}
{$endif}
end;

{$ifndef UseSoapOnly}
function TCtnSession.ConnectQuery (Query : TCtnFIBQuery; const AliasName: Ansistring; CreateTransaction : boolean): boolean;
var
  OldInTransaction : boolean;

begin
{$ifdef UseFIBFibPlus}
  if Query is TCtnFIBQuery then
     begin
       if Query.Open then
          Query.Close;

       if FDatabase <> nil then
          begin
            if not AnsiSameText (FDatabase.DBName, GetIBServerPathFromAlias(AliasName,self.CurrentUser,self.SubKey)) then
               begin
//  A tester
                 DisconnectQuery (Query,CreateTransaction);
                 LibTools.DisConnectQuery (Query as TCtnFIBQuery,CreateTransaction);
                 FDatabase := nil;
               end;
          end;

       if FDatabase <> nil then
          begin
            TCtnFIBQuery(Query).Database := FDatabase;
(*
            if CreateTransaction then
               begin
                 if TFIBQuery(Query).Transaction = nil then
                    TFIBQuery(Query).Transaction := FDatabase.Transaction
               end
             else
*)
               if TCtnFIBQuery(Query).Transaction <> nil then
                  begin
                    OldInTransaction := TCtnFIBQuery(Query).transaction.InTransaction;
                    if TCtnFIBQuery(Query).transaction.InTransaction then
                       TCtnFIBQuery(Query).transaction.Active := false;

                    TCtnFIBQuery(Query).Transaction.DefaultDatabase := FDatabase;
                    if OldInTransaction then
                       TCtnFIBQuery(Query).transaction.StartTransaction;
//                    FDatabase.DefaultTransaction := TFIBQuery(Query).Transaction;
                  end;

            Result := true;
          end
        else
          begin
            Result := LibTools.ConnectQuery (Query as TCtnFIBQuery,AliasName,CreateTransaction,'',FSessionID,self.CurrentUser);
            FDatabase := TCtnFIBQuery(Query).Database as TCtnFIBDatabase;
          end;
     end;
{$endif}
end;
{$endif}

procedure TCtnSession.DisConnectQuery (Query : TDataset; FreeTransaction : boolean);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  try
    if Query is TCtnFIBCustomDataset then
       begin
         TCtnFIBCustomDataset(Query).Database := nil;
         TCtnFIBCustomDataset(Query).Transaction := nil;
       end;
//       LibTools.DisConnectQuery (Query as TFIBDataset,FreeTransaction);
  finally
//    FDatabase := nil;
  end;
{$endif}
{$endif}
end;

{$ifndef UseSoapOnly}
procedure TCtnSession.DisConnectQuery (Query : TCtnFIBQuery; FreeTransaction : boolean);
begin
{$ifdef UseFIBFibPlus}
  try
    if Query is TCtnFIBQuery then
       begin
         TCtnFIBQuery(Query).Database := nil;
         TCtnFIBQuery(Query).Transaction := nil;
       end;
//       LibTools .DisConnectQuery (Query as TFIBQuery,FreeTransaction);
  finally
//    FDatabase := nil;
  end;
{$endif}
end;
{$endif}

{$ifndef UseSoapOnly}
function TCtnSession.CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : Ansistring) : TctnFIBDataset;
begin
  if not Assigned (ADataset) then
     Result := TCtnFIBDataset.Create (AOwner)
   else
     Result := ADataset as TCtnFIBDataset;

  with Result do
  if not Active then
     begin
       UniDirectional := true;
       CachedUpdates := true;
       PrepareOptions := PrepareOptions + [psUseLargeIntField];
     end;
end;
{$endif}

{$ifndef UseSoapOnly}
function TCtnSession.CreateQuery (AOwner : TComponent; ADataset : TCtnFIBQuery; ADatabaseName : Ansistring) : TCtnFIBQuery;
begin
  if not Assigned (ADataset) then
     Result := TCtnFIBQuery.Create (AOwner)
   else
     Result := ADataset as TCtnFIBQuery;
end;
{$endif}

{$ifndef UseSoapOnly}
function TCtnSession.CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : Ansistring; AStoredProcName : AnsiString) : TCtnFIBCustomDataset;
begin
  if not Assigned (ADataset) then
     Result := TCtnFIBStoredProc.Create (AOwner)
   else
     Result := ADataset as TCtnFIBCustomDataset;
//     Result := ADataset as TCtnFIBStoredProc;
  with Result as TCtnFIBStoredProc do
    StoredProcName := AStoredProcName;
end;
{$endif}

procedure TCtnSession.SetCurrentUser (value : boolean);
begin
  if value then
     FKey := hkey_current_user
   else
     FKey := hkey_local_machine;
  FCurrentuser := value;
end;

procedure TCtnSession.SetKey (value : Hkey);
begin
  FKey := Value;
end;

procedure TCtnSession.SetMultiThread (value : boolean);
begin
(*
  if FMultithread <> value then
     begin
       if FMultithread then
          begin
            FDatabaseList.Free;
            FDatabaseList := IBDatabaseList;
            FDatabaseList.FCtnIBSession := self;
          end
        else
          begin
            if FDatabaseList <> nil then
               FDatabaseList.FCtnIBSession := nil;
{$ifndef UseBDE}
            FDatabaseList := TIBDatabaseList.Create(false,dupIgnore);
            FDatabaseList.FCtnIBSession := self;
{$endif}
          end;
       FMultithread := value;
     end;
*)
  FMultithread := value;
end;

function TCtnSession.GetServerPathFromAlias (ADatabaseName : Ansistring) : Ansistring;
var
  i : integer;

begin
  for i := 0 to Alias.Count -1 do
  with Alias [i] do
  begin
    if SameText (AliasName,ADatabaseName) then
       begin
         Result := DatabaseName;
         Exit;
       end;
  end;
  Result := CtnSysTools.GetServerpathFromAlias(ADatabaseName,FKey,FSubKey);
end;

procedure TCtnSession.Store;
var
  Reg : TRegistry;
  i : integer;

begin
  Reg := TRegistry.Create(KEY_ALL_ACCESS {or KEY_WOW64_32KEY});
  try
    if CurrentUser then
       Reg.RootKey := HKEY_CURRENT_USER
     else
       Reg.RootKey := HKEY_LOCAL_MACHINE;

    Reg.OpenKey(stKeyAliasDatabase, True);
    for i := 0 to Alias.Count -1 do
    with Alias [i] do
    if AliasPersistent then
       begin
         try
           Reg.WriteString(AliasName,DatabaseName);
         except
         end;
       end;
  finally
    Reg.Free;
  end; //try
end;


{$ifdef UseFIBFibPlus}
destructor TIBDatabaseList.Destroy;
var
  i,j : integer;

begin
  for i := 0 to Count-1 do
  begin
    for j := 0 to Count -1 do
     if i <> j then
        if Objects[i] = Objects[j] then
           Objects[j] := nil;
  end;
  inherited Destroy;
end;


{$ifndef UseSoapOnly}
procedure TIBDatabaseList.DisConnectDatabase(DB: TIBCtnDatabase);
begin
  if (db.FIBQueryCount <> 0) or (db.FIBDataSetsCount<>0) then exit;
  try
    if db.Connected then
       db.Close;
  except

  end;
end;
function TIBDatabaseList.ResetConnectionDatabase (ADatabase : TCtnFIBDatabase) : boolean;
begin
  Result := true;
  try
    ADatabase.ExTestConnected (laWaitRestore);
  except
    on E: Exception do
      begin
        ShowDebugError ('except:ResetConnectionDatabase - 181 '+E.Message);
        ADatabase.ForceCloseTransactions;
      end;
  end;
  try
    ADatabase.Open;
  except
    on E: Exception do
      begin
        ShowDebugError ('except:ResetConnectionDatabase - 186 '+E.Message);
        Result := false;
      end;
  end;
end;

function TIBDatabaseList.ConnectDatabase(DB: TIBCtnDatabase): boolean;
begin
  result := false;
  if DB = nil then exit;
  try
    if not DB.TestConnected then
       try
         try
           DB.SQLDialect := fBDialect;
         except
         end;
         DB.Open;
         if DB.DefaultTransaction <> nil then
            begin
              if not DB.DefaultTransaction.InTransaction then
                 DB.DefaultTransaction.StartTransaction;
            end;
         Result := DB.Connected;
       except
         on E: Exception do
            begin
              ShowDebugError (stexcept+'ConnectDatabase-165 '+E.Message);
              if ResetConnectionDatabase (DB) then
                 if DB.DefaultTransaction <> nil then
                    begin
                      if not DB.DefaultTransaction.InTransaction then
                         DB.DefaultTransaction.StartTransaction;
                    end;
              Result := DB.Connected;
            end;
       end
     else
       try
         if DB.DefaultTransaction <> nil then
            begin
              if not DB.DefaultTransaction.InTransaction then
                 DB.DefaultTransaction.StartTransaction;
            end;
         Result := DB.Connected;
       except
         on E: Exception do
            ShowDebugError (stexcept+'ConnectDatabase-172 '+E.Message);
       end;
  except
         on E: Exception do
            ShowDebugError (stexcept+'ConnectDatabase-174 '+E.Message);
  end;
end;

procedure TIBDatabaseList.CloseDatabase (Database: TIBCtnDatabase);
begin
  Database.Close;
end;


function TIBDatabaseList.FindDatabase(const DatabaseName: Ansistring; const RegistrySubKey : Ansistring =''): TIBCtnDatabase;
var
  i : integer;

begin
  if RegistrySubKey = '' then
     i := IndexOf (DatabaseName)
   else
     i := IndexOf (DatabaseName+'/'+Trim(RegistrySubKey));
  if i >= 0 then
     Result := Objects[i] as TIBCtnDatabase
   else
     Result := nil;
end;
{$endif}

procedure TIBDatabaseList.GetAliasNames(List: TStrings);
var
  Reg : TRegistry;

begin
  if not Assigned (List) then exit;
  Reg := TRegistry.Create(KEY_ALL_ACCESS {or KEY_WOW64_32KEY});
  try
    Reg.RootKey := RegistryKey;
    if not Reg.KeyExists (stKeyAliasDatabase) then exit;
    Reg.OpenKey(stKeyAliasDatabase, false);
    Reg.GetValueNames (List);
  finally
    Reg.Free;
  end; //try
end;

{$ifndef UseSoapOnly}
{$ifdef ver185}
procedure TIBDatabaseList.dbLostConnect(Database: TFIBDatabase; E: EFIBError; var Actions: TOnLostConnectActions);
{$else}
procedure TIBDatabaseList.dbLostConnect(Database: TFIBDatabase; E: EFIBError; var Actions: TOnLostConnectActions; var DoRaise:boolean);
{$endif}
begin
  Actions := laWaitRestore;
end;


function TIBDatabaseList.AddDatabase(const DatabaseName: Ansistring; UserRegistry : boolean=true; RegistrySubKey : Ansistring =''): TIBCtnDatabase;
var
  i : integer;
  D : TIBCtnDatabase;
  S : ansistring;
  AliasName : Ansistring;

  function FindDBName(const DBName: Ansistring): TIBCtnDatabase;
  var
    i : integer;

  begin
    Result := nil;
    for i := 0 to Count -1 do
      if (Objects[i] as TIBCtnDatabase).DbName = DBName then
         begin
           Result := Objects[i] as TIBCtnDatabase;
           Break;
         end;
  end;

begin
  D := nil;
  i := pos ('/',DatabaseName);
  if  i <> 0 then
     begin
       AliasName := Copy (Databasename,0,i-1);
       RegistrySubKey := copy (DatabaseName,i+1,length(Databasename));
     end
   else
     Aliasname := DatabaseName;

  if RegistrySubKey = '' then
     i := IndexOf (AliasName)
   else
     i := IndexOf (AliasName+'/'+RegistrySubKey);

  if i >= 0 then
     D := Objects[i] as TIBCtnDatabase
   else
     begin
       try
         if self.FCtnIBSession <> nil then
            S := FCtnIBSession.GetServerPathFromAlias(DatabaseName)
          else
            S := GetIBServerPathFromAlias(DatabaseName,UserRegistry,RegistrySubKey);
         if S <> '' then
            begin
              D := FindDBName(S);
              if D = nil then
                 begin
                   D := TIBCtnDatabase.Create (nil);
                   D.Name := AliasName;
                   d.SqlDialect := fBDialect;
                   D.DbName := S;
                   d.WaitForRestoreConnect := 100;
                   d.OnLostConnect := dbLostConnect;
                   with d.CacheSchemaOptions do
                   begin
                     AutoSaveToFile := false;
                     AutoLoadFromFile:= false;
//                     LocalCacheFile := ExtractFileDir (Application.EXEname)+'\cache.dat';
                     LocalCacheFile := GetDataPathName+'\cache.dat';
                   end;
                   with d.BlobSwapSupport do
                   begin
                     Active := true;
                     MinBlobSizeToSwap := 120000;  //octets
//                     SwapDir := '{APP_PATH}'+'\blob';
                     SwapDir := GetDataPathName+'\blob';
                   end;
                   d.useRepositories := [];// [urFieldsInfo,urDataSetInfo,urErrorMessagesInfo];
                 end;
              if RegistrySubKey = '' then
                 AddObject (D.Name,D)
               else
                 AddObject (D.Name+'/'+RegistrySubKey,D);
            end;
       except
       end; //try
     end;
  Result := D;
end;

function TIBDatabaseList.OpenDatabase(const DatabaseName: Ansistring; const RegistrySubKey : Ansistring =''): TIBCtnDatabase;
var
  D : TIBCtnDatabase;

begin
  D := FindDatabase (DatabaseName,RegistrySubKey);
  if Assigned (D) then
     D.Open;
  Result := D;
end;
{$endif}
{$endif}

initialization
{$ifdef UseFIBFibPlus}
  IBDatabaseList := TIBDatabaseList.Create(false,dupIgnore);
{$endif}

finalization
{$ifdef UseFIBFibPlus}
  IBDatabaseList.Free;
  IBDatabaseList := nil;
{$endif}
end.
