{ 01/10/2016 21:42:01 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/06/2016 23:50:05 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 28/06/2016 23:26:02 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/04/2016 23:50:46 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/04/2016 07:17:32 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/08/2015 21:47:08 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 23/08/2010 19:25:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/08/2010 22:43:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/08/2010 15:29:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/05/2010 22:12:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 24/06/2005 16:23:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 07/05/2003 10:35:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 02/05/2003 16:04:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 04/03/2002 14:19:50 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 24/01/2002 11:57:32 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit LibTools;

{.$i hectorlib.inc}

interface

uses
  Windows,Classes,
{$ifdef fmx}
{$else}
  Graphics,
{$endif}
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
   pFIBDatabase,CtnFibDB,
{$endif}

  fib,FIBDatabase,FIBDataset,FIBQuery,

{$if defined(UseFIB)}
  FIBTables,
{$ifend}
{$endif}
   Collection;

//function GetServerPathFromAlias (const AliasName : string; Key : HKEY; RegistrySubKey :string) : string;
//function GetServerTypeFromAlias (const AliasName : string; Key : HKEY; RegistrySubKey :string) : string;
//function _GetIBDatabasenameFromAlias (const AliasName : string; RegistrySubKey : string; Key : HKEY) : string;
//function GetStringKeyValue (const KeyName : string;const SubKeyBase : string; const subKeyName : string; Key : HKEY) : string;

{$ifndef UseSoapOnly}
{$ifdef UseFibFIBPlus}
(*
function _CreateIBDatabase (const AliasName : string; const IPSite : string) : TCtnFIBDatabase;
function ConnectDatabase (DB : TCtnFIBDatabase): boolean;
procedure DisConnectDatabase (DB : TCtnFIBDatabase);
function ConnectQuery (Query : TCtnFIBDataset; const AliasName: string;  CreateTransaction : boolean; const IPSite : string; const SessionID : string): boolean;
procedure DisConnectQuery (Query : TCtnFIBDataset; FreeTransaction : boolean);
{$elseif UseFIB}
*)
function _CreateIBDatabase (const AAliasName : Ansistring; const IPSite : Ansistring; CurrentUser : boolean =false) : TCtnFIBDatabase;
function ConnectDatabase (DB : TCtnFIBDatabase): boolean;
procedure DisConnectDatabase (DB : TCtnFIBDatabase);
//function ConnectQuery (Query : TCtnFIBCustomDataset; const AliasName: string;  CreateTransaction : boolean; const IPSite : string; const SessionID : string; UserRegistry : boolean = false): boolean; overload;
function ConnectQuery (Query : TFIBDataset; const AAliasName: Ansistring;  CreateTransaction : boolean; const IPSite : Ansistring; const SessionID : Ansistring; UserRegistry : boolean = false): boolean; overload;
//procedure DisConnectQuery (Query : TCtnFIBCustomDataset; FreeTransaction : boolean); overload;
procedure DisConnectQuery (Query : TFIBDataset; FreeTransaction : boolean); overload;
//function ConnectQuery (Query : TCtnFIBQuery; const AliasName: string;  CreateTransaction : boolean; const IPSite : string; const SessionID : string; UserRegistry : boolean = false): boolean; overload;
//procedure DisConnectQuery (Query : TCtnFIBQuery; FreeTransaction : boolean); overload;
function ConnectQuery (Query : TFIBQuery; const AAliasName: Ansistring;  CreateTransaction : boolean; const IPSite : Ansistring; const SessionID : Ansistring; UserRegistry : boolean = false): boolean; overload;
procedure DisConnectQuery (Query : TFIBQuery; FreeTransaction : boolean); overload;
procedure ReleaseDatabase (ADatabase : TCtnFIBDatabase);
{$endif}
procedure ReleaseConnection;
{$endif}



type
  TPoolDatabase = class
  private
    FLastUsedTime : TDateTime;
    FUsed : boolean;
    FIPSite : Ansistring;
    FSessionID : Ansistring;
    FCountConnect : integer;
{$ifndef UseSoapOnly}
{$ifdef UseFibFIBPlus}
    FDatabase : TCtnFIBDatabase;
//    FTransaction : TFIBTransaction;
    procedure SetTransaction (value : TCtnFIBTransaction);
    function GetTransaction : TCtnFIBTransaction;
{$endif}
{$endif}
  public
    constructor Create (const AAliasName : Ansistring; const IPSite : Ansistring; const SessionID : Ansistring; CurrentUser : boolean =false);
    destructor Destroy; override;
    function Open : boolean;
    function Close : boolean;
    function ForceClose : boolean;
    function TestConnected : boolean;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFIBPlus}
    Property Database : TCtnFIBDatabase read FDatabase;
    Property Transaction : TCtnFIBTransaction read GetTransaction write setTransaction;
{$endif}
{$endif}
  end;

type
  TPoolDatabaseList = class (TObjectThreadList)
  public
    function NumDatabaseConnected : integer;
  end;


implementation

uses
  CtnConsts,CtnSysTools,SysUtils,
  debugTools,
//  unitComp_logtofile,
  JclDebug,JclDateTime,Registry;

var
  PoolDatabaseList : TPoolDatabaseList;

const
  FBDialect = 3;


{$ifndef UseSoapOnly}
procedure DisConnectDatabase (DB : TCtnFIBDatabase);
begin
  if (db.FIBQueryCount <> 0) or (db.FIBDataSetsCount<>0) then exit;
  try
    if db.Connected then
       db.Close;
  except

  end;
end;

function ResetConnectionDatabase (ADatabase : TCtnFIBDatabase) : boolean;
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
        ShowDebugError ('except:ResetConnectionDatabase - 186 db.Name:'+aDatabase.DBName+' '+E.Message);
        Result := false;
      end;
  end;
end;

function ConnectDatabase (DB : TCtnFIBDatabase): boolean;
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
              ShowDebugError (stexcept+'ConnectDatabase-165 db.Name:'+DB.DBName+' '+E.Message);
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

function ConnectQuery (Query : TFIBDataset; const AAliasName: Ansistring; CreateTransaction : boolean; const IPSite : Ansistring; const SessionID : Ansistring; UserRegistry : boolean = false): boolean;
//function ConnectQuery (Query : TCtnFIBCustomDataset; const AliasName: string; CreateTransaction : boolean; const IPSite : string; const SessionID : string; UserRegistry : boolean = false): boolean;
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  S : Ansistring;
  OldInTransaction : boolean;

begin
  Result := false;
  DB := nil;
  if userRegistry then
     S := CtnSysTools.GetServerPathFromAlias (AAliasName,HKEY_CURRENT_USER,IpSite)
   else
    S := CtnSysTools.GetServerPathFromAlias (AAliasName,HKEY_LOCAL_MACHINE,IpSite);

debugTools.ShowDebugError ('connectQuery : Alias :'+AAliasName + ' ipSite subKey : '+ipSite+'userregistry :'+strBoolean[userRegistry]+'Database.DBName'+s);

  if Query.Database <> nil then
     begin
       if AnsiCompareText(Query.Database.DBName,S) = 0 then
          begin
            Result := true;
            exit;
          end;
       DisconnectQuery (Query,CreateTransaction);
     end;

  L := PoolDatabaseList.LockList;
  try
    try
      for i := 0 to L.Count -1 do
      begin
        DB := TPoolDatabase(L.Items[i]);
        if ((DB.FSessionID <> '') and (DB.FSessionID=SessionID)) and
           (not DB.FUsed) then
           begin
             if (AnsiCompareText (DB.Database.DBName,S)= 0) and
                (AnsiCompareText (DB.FIPSite,IPSite) = 0) then
                begin
                  DB.FUsed := true;
                  DB.FSessionID := SessionID;
                  Break;
                end;
           end;
        DB := nil;
      end;
    finally
      PoolDatabaseList.UnlockList;
    end;
   except
      on E: Exception do
         begin
           ShowDebugError (stexcept+'connectQuery - 282 '+E.Message);
         end;
   end;

  if DB <> nil then
     try
       if CreateTransaction and (DB.Transaction = nil) then
          begin
            DB.Transaction := TCtnFIBTransaction.Create (DB.Database);
          end;

       Query.Database := DB.Database;
       if CreateTransaction then
          begin
            if Query.Transaction = nil then
               Query.Transaction := DB.Transaction
          end
        else
          if Query.Transaction <> nil then
             begin
               OldInTransaction := Query.transaction.InTransaction;
               Query.Transaction.DefaultDatabase := DB.Database;
               if OldInTransaction then
                  Query.transaction.StartTransaction;
               DB.Database.DefaultTransaction := Query.Transaction;
             end;

       DB.FUsed := true;
       DB.FCountConnect := DB.FCountConnect+1;
       Result := ConnectDatabase (DB.Database);
     except
       on E: Exception do
        ShowDebugError (stexcept+'connectQuery - 294 '+E.Message);
     end
   else
     try
       DB := TPoolDatabase.Create (AAliasName,IPSite,SessionID,userRegistry);
       if CreateTransaction and (DB.Transaction = nil) then
          begin
            DB.Transaction := TCtnFIBTransaction.Create (DB.Database);
          end;

       if Query.Transaction = nil then
          Query.Transaction := DB.Transaction;
       Query.Database := DB.Database;
       if Query.Transaction = nil then
          Query.Transaction := DB.Transaction
        else
          if Query.Transaction <> nil then
             begin
               OldInTransaction := Query.transaction.InTransaction;
               Query.Transaction.DefaultDatabase := DB.Database;
               if OldInTransaction then
                  Query.transaction.StartTransaction;
               DB.Database.DefaultTransaction := Query.Transaction;
             end;

       DB.FUsed := true;
       DB.FCountConnect := DB.FCountConnect+1;
       Result := ConnectDatabase (DB.Database);
       L := PoolDatabaseList.LockList;
       try
         L.Add (DB);
       finally
         PoolDatabaseList.UnlockList;
       end;
     except
       on E: Exception do
        ShowDebugError (stexcept+'connectQuery - 311 '+E.Message);
     end;
end;

//function ConnectQuery (Query : TCtnFIBQuery; const AliasName: string; CreateTransaction : boolean; const IPSite : string; const SessionID : string; UserRegistry : boolean = false): boolean;
function ConnectQuery (Query : TFIBQuery; const AAliasName: Ansistring; CreateTransaction : boolean; const IPSite : Ansistring; const SessionID : Ansistring; UserRegistry : boolean = false): boolean;
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  S : Ansistring;
  OldInTransaction : boolean;

begin
  Result := false;
  DB := nil;
  if Query.Database <> nil then
     begin
       Result := true;
       exit;
     end;

  if userRegistry then
     S := GetServerPathFromAlias (AAliasName,HKEY_CURRENT_USER,IpSite)
   else
    S := GetServerPathFromAlias (AAliasName,HKEY_LOCAL_MACHINE,Ipsite);
  L := PoolDatabaseList.LockList;
  try
  try
    for i := 0 to L.Count -1 do
    begin
      DB := TPoolDatabase(L.Items[i]);
      if ((DB.FSessionID <> '') and (DB.FSessionID=SessionID)) and
         (not DB.FUsed) then
         begin
           if (AnsiCompareText (DB.Database.DBName,S)= 0) and
              (AnsiCompareText (DB.FIPSite,IPSite) = 0) then
              begin
                DB.FUsed := true;
                DB.FSessionID := SessionID;
                Break;
              end;
         end;
      DB := nil;
    end;
  finally
    PoolDatabaseList.UnlockList;
  end;
   except
      on E: Exception do
         begin
           ShowDebugError (stexcept+'connectQuery - 282 '+E.Message);
         end;
   end;

  if DB <> nil then
     try
       Query.Database := DB.Database;
       if CreateTransaction then
          begin
            if Query.Transaction = nil then
               Query.Transaction := DB.Transaction
          end
        else
          if Query.Transaction <> nil then
             begin
               OldInTransaction := Query.transaction.InTransaction;
               Query.Transaction.DefaultDatabase := DB.Database;
               if OldInTransaction then
                  Query.transaction.StartTransaction;
               DB.Database.DefaultTransaction := Query.Transaction;
             end;

       DB.FUsed := true;
       DB.FCountConnect := DB.FCountConnect+1;
       Result := ConnectDatabase (DB.Database);
     except
       on E: Exception do
        ShowDebugError (stexcept+'connectQuery - 294 '+E.Message);
     end
   else
     try
       DB := TPoolDatabase.Create (AAliasName,IPSite,SessionID,userRegistry);
       Query.Database := DB.Database;
       if Query.Transaction = nil then
          Query.Transaction := DB.Transaction
        else
          if Query.Transaction <> nil then
             begin
               OldInTransaction := Query.transaction.InTransaction;
               Query.Transaction.DefaultDatabase := DB.Database;
               if OldInTransaction then
                  Query.transaction.StartTransaction;
               DB.Database.DefaultTransaction := Query.Transaction;
             end;

       DB.FUsed := true;
       DB.FCountConnect := DB.FCountConnect+1;
       Result := ConnectDatabase (DB.Database);
       L := PoolDatabaseList.LockList;
       try
         L.Add (DB);
       finally
         PoolDatabaseList.UnlockList;
       end;
     except
       on E: Exception do
        ShowDebugError (stexcept+'connectQuery - 311 '+E.Message);
     end;
end;

procedure ReleaseConnection;
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  Reg : TRegistry;
  minConn : integer;
  ReleaseTimeOut : word;
  disconnectFreeConnection : boolean;
  duree : TDateTime;

//const
//  ReleaseTimeOut = 1;

begin
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_LOCAl_MACHINE;
    Reg.OpenKey(stKeyHectorLib, True);
    try
      minConn := Reg.ReadInteger(stNumConnectionMin);
    except
      Reg.writeInteger(stNumConnectionMin,0);
      minConn := 0;
    end;
    try
      disconnectFreeConnection := boolean(Reg.ReadInteger(stdisconnectFreeConnection));
    except
      Reg.writeInteger(stdisconnectFreeConnection,0);
      disconnectFreeConnection := false;
    end;
    try
      ReleaseTimeOut := Reg.ReadInteger(stReleaseTimeout);
    except
      Reg.writeInteger(stReleaseTimeOut,1);
      ReleaseTimeOut := 1;
    end;
  finally
    Reg.Free;
  end; //try

  L := PoolDatabaseList.LockList;
  try
    if minConn >= L.Count then exit;
    for i := L.Count -1 downto 0 do
    begin
      DB := TPoolDatabase(L.Items[i]);
      if (not DB.FUsed) {or (DB.FDatabase.FIBQueryCount=0)} then
         begin
           duree := now-DB.FLastUsedTime;
           if duree < 0 then
              Duree := now;

           if TimeOfDateTimeToSeconds(duree) > 60*ReleaseTimeOut then
              begin
//                ShowDebugInfo ('Hectorlib : ReleaseConnection connexion : '+IntToStr(i)+'/'+IntToStr(l.Count-1));
                L.Delete (i);
                DB.Free;
                db := nil;
                break;
              end;
         end;

      if disconnectFreeConnection and (db <> nil)then
         DisConnectDatabase (DB.Database);
    end;
  finally
    PoolDatabaseList.UnlockList;
  end;
end;

procedure ReleaseDatabase (ADatabase : TCtnFIBDatabase);
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  DbTmp : TCtnFIBDatabase;

begin
  if Adatabase = nil then exit;
  L := PoolDatabaseList.LockList;
  try
    for i := 0 to L.Count -1 do
    begin
      DB := TPoolDatabase(L.Items[i]);
      if (DB.Database=ADatabase) and (DB.FUsed) then
         begin
           DB.Database.DefaultTransaction := nil;

           DbTmp := ADatabase;
           try
             DbTmp.ReleaseConnections;
           except
           end;

           DB.FLastUsedTime := Now;
           if DB.FCountConnect > 0 then
              DB.FCountConnect := DB.FCountConnect-1;
           if (DB.FCountConnect <= 0) then
              begin
                DB.FCountConnect := 0;
                DB.Fused := false;
              end;
           if (DB.FCountConnect > 0) or (DB.FDatabase.FIBQueryCount=0) then
              begin
                DB.FCountConnect := 0;
                DB.Fused := false;
//                ShowDebugInfo ('Hectorlib : ReleaseDatabase connexion : '+IntToStr(i)+'/'+IntToStr(l.Count-1));
              end;

           Break;
         end;
    end;
  finally
    PoolDatabaseList.UnlockList;
  end;
  ReleaseConnection;
end;

//procedure DisConnectQuery (Query : TCtnFIBCustomDataset; FreeTransaction : boolean);
procedure DisConnectQuery (Query : TFIBDataset; FreeTransaction : boolean);
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  DbTmp : TCtnFIBDatabase;

begin
  if Query.database = nil then exit;
  L := PoolDatabaseList.LockList;
  try
    for i := 0 to L.Count -1 do
    begin
      DB := TPoolDatabase(L.Items[i]);
      if (DB.Database=Query.Database) and (DB.FUsed) then
         begin
           try
             if Query.Transaction <> nil then
{$ifdef UseFib}
                Query.Transaction.StopTransaction;
{$else}
                Query.Transaction.Active := false;
{$endif}
           except
           end;
           Query.Close;
           if FreeTransaction then
              Query.Transaction := nil
            else
              begin
                if Query.Transaction <> nil then
                   Query.Transaction.DefaultDatabase := nil;
                DB.Database.DefaultTransaction := nil;
              end;

           DbTmp := Query.Database as TCtnFIBDatabase;
           Query.Database := nil;
           try
             DbTmp.ReleaseConnections;
           except
           end;

           DB.FLastUsedTime := Now;
           if DB.FCountConnect > 0 then
              DB.FCountConnect := DB.FCountConnect-1;
           if (DB.FCountConnect <= 0) then
              begin
                DB.FCountConnect := 0;
                DB.Fused := false;
              end;
           if (DB.FCountConnect > 0) or (DB.FDatabase.FIBQueryCount=0) then
              begin
                DB.FCountConnect := 0;
                DB.Fused := false;
//                ShowDebugInfo ('Hectorlib : ReleaseDatabase connexion : '+IntToStr(i)+'/'+IntToStr(l.Count-1));
              end;


           Break;
         end;
    end;
  finally
    PoolDatabaseList.UnlockList;
  end;
  ReleaseConnection;
end;

//procedure DisConnectQuery (Query : TCtnFIBQuery; FreeTransaction : boolean);
procedure DisConnectQuery (Query : TFIBQuery; FreeTransaction : boolean);
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  DbTmp : TCtnFIBDatabase;

begin
  if Query.database = nil then exit;
  L := PoolDatabaseList.LockList;
  try
    for i := 0 to L.Count -1 do
    begin
      DB := TPoolDatabase(L.Items[i]);
      if (DB.Database=Query.Database) and (DB.FUsed) then
         begin
           try
{$ifdef UseFIB}
             Query.Transaction.StopTransaction;
{$else}
             Query.Transaction.Active := false;
{$endif}
           except
           end;
           Query.Close;
           if FreeTransaction then
              Query.Transaction := nil
            else
              begin
                Query.Transaction.DefaultDatabase := nil;
                DB.Database.DefaultTransaction := nil;
              end;

           DbTmp := Query.Database as TCtnFIBDatabase;;
           Query.Database := nil;
           try
             DbTmp.ReleaseConnections;
           except
           end;

           DB.FLastUsedTime := Now;
           if DB.FCountConnect > 0 then
              DB.FCountConnect := DB.FCountConnect-1;
           if DB.FCountConnect = 0 then
              DB.Fused := false;
           Break;
         end;
    end;
  finally
    PoolDatabaseList.UnlockList;
  end;
  ReleaseConnection;
end;
{$endif}

{$ifndef UseSoapOnly}
function _CreateIBDatabase (const AALiasName : Ansistring; const IPSite : Ansistring; CurrentUser : boolean =false) : TCtnFIBDatabase;
var
  subKey : Ansistring;
  s : Ansistring;


begin
  if IPSite <> '' then
     subKey := stKeyAliasDatabase+IPSite
   else
     subKey := stKeyAliasDatabase;

  Result := TCtnFIBDatabase.Create (nil);
  try
    with Result do
    begin
      if CurrentUser then
         s := GetServerPathFromAlias(AAliasName,HKEY_Current_user,Ipsite)
        else
         s := GetServerPathFromAlias(AAliasName,HKEY_LOCAL_MACHINE,Ipsite);

      if s = '' then
         begin
{$ifdef Hectorlib}
           WriteToLogFile ('AliasName : '+AAliasName+'-'+IPSite);
{$endif}
         end;
         
      DBName := s;
      libraryName := 'fbclient.dll';
//      DBName := GetServerPathFromAlias(AliasName,HKEY_LOCAL_MACHINE,Ipsite);
      UseLoginPrompt := false;
      DBParams.Add (stUSER_NAME+'='+GetStringKeyValue (stUSERNAME,stKeyAliasDatabase,subKey,HKEY_LOCAL_MACHINE));
      DBParams.Add (stPASSWORD+'='+GetStringKeyValue (stPASSWORD,stKeyAliasDatabase,subKey,HKEY_LOCAL_MACHINE));
      DBParams.Add (stlc_ctype);
      DBParams.Add (stRoleName+'='+GetStringKeyValue (stRolename,stKeyAliasDatabase,subKey,HKEY_LOCAL_MACHINE));
      WaitForRestoreConnect := 100;
//      OnLostConnect := dbLostConnect;
      with CacheSchemaOptions do
      begin
        AutoSaveToFile := false;
        AutoLoadFromFile:= false;
//        LocalCacheFile := GetDataPathName+'\cache.dat';
      end;
      with BlobSwapSupport do
      begin
        Active := true;
        MinBlobSizeToSwap := 120000;  //octets
        SwapDir := '{APP_PATH}'+'\blob';
      end;
    end;
  finally
  end;
end;
{$endif}


constructor TPoolDatabase.Create (const AALiasName : Ansistring; const IPSite : Ansistring; const SessionID : Ansistring; CurrentUser : boolean =false);
begin
  inherited Create;
  FUsed := false;
  FIPSite := IPSite;
  FSessionID := SessionID;
{$ifndef UseSoapOnly}
  try
    FDatabase := _CreateIBDatabase (AAliasName,IPSite,CurrentUser);
  except
    on E: Exception do
       ShowDebugError (stexcept+self.classname+'.Create -582 '+E.Message);
  end;
(*
  try
{$ifdef UseFIBPlus}
    FTransaction := TpFIBTransaction.Create (nil);
    FDatabase.DefaultTransaction := FTransaction;
{$else}
{$ifdef UseIbObjects}
    FTransaction := TIB_Transaction.Create (nil);
    FTransaction.ib_connection := FDatabase;
{$else}
    FTransaction := TFIBTransaction.Create (nil);
    FDatabase.DefaultTransaction := FTransaction;
{$endif}
{$endif}
  except
    on E: Exception do
       ShowDebugError (stexcept+self.classname+'.Create - 599 '+E.Message);
  end;
*)
{$endif}
end;

destructor TPoolDatabase.Destroy;
begin
{$ifndef UseSoapOnly}
  try
    if FDatabase.Connected then
       FDatabase.ForceClose;

  except
    on E: Exception do
        ShowDebugError (stexcept+self.classname+'.Destroy - 141 '+E.Message);
  end;
  try
    FDatabase.Free;
  except
    on E: Exception do
       ShowDebugError (stexcept+self.classname+'.Destroy - 147 '+E.Message);
  end;
{$endif}

  inherited Destroy;
end;

function TPoolDatabase.Open : boolean;
begin
  Result := false;
{$ifndef UseSoapOnly}
  try
    Result := ConnectDatabase (FDatabase);
  except
     on E: Exception do
        ShowDebugError ('except:'+self.classname+'.Open '+E.Message);
  end;
{$endif}
end;

function TPoolDatabase.ForceClose : boolean;
begin
  Result := false;
{$ifndef UseSoapOnly}
  try
{$ifdef UseIbObjects}
    FDatabase.Close;
{$else}
    FDatabase.ForceClose;
{$endif}
    Result := true;
  except
     on E: Exception do
        ShowDebugError (stexcept+self.classname+'.Forceclose '+E.Message);
  end;
{$endif}
end;

function TPoolDatabase.Close : boolean;
begin
  Result := false;
{$ifndef UseSoapOnly}
  try
    FDatabase.Close;
    Result := true;
  except
     on E: Exception do
        ShowDebugError (stexcept+self.classname+'.Close '+E.Message);
  end;
{$endif}
end;

function TPoolDatabase.TestConnected : boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
  Result := FDatabase.ExTestConnected (laWaitRestore);
{$else}
{$ifdef UseIbObjects}
  Result := FDatabase.Connected;
{$else}
  Result := FDatabase.TestConnected;
{$endif}
{$endif}
{$endif}
end;

{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
procedure TPoolDatabase.SetTransaction (value : TCtnFIBTransaction);
begin
//  fTransaction := value;
  if fdatabase = nil then exit;
  fDatabase.DefaultTransaction := value;
  value.DefaultDatabase := fDatabase;
end;
function TPoolDatabase.GetTransaction : TCtnFIBTransaction;
begin
  Result := nil;
  if fdatabase = nil then exit;
  Result := fDatabase.DefaultTransaction as TCtnFIBTransaction;
end;
{$endif}
{$endif}

{ TPoolDatabaseList }

function TPoolDatabaseList.NumDatabaseConnected: integer;
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
var
  DB : TPoolDatabase;
  L : TList;
  i : integer;
  DbTmp : TCtnFIBDatabase;
{$endif}
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
  L := PoolDatabaseList.LockList;
  try
    for i := 0 to L.Count -1 do
    begin
      DB := TPoolDatabase(L.Items[i]);

    end;
  finally
    PoolDatabaseList.UnlockList;
  end;

{$endif}
{$endif}
end;

initialization
  PoolDatabaseList := TPoolDatabaseList.Create;
finalization
  PoolDatabaseList.Free;
end.
