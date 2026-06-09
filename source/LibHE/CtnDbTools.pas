{ 01/10/2016 21:42:12 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/09/2016 21:46:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/07/2016 16:47:43 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/06/2016 23:25:54 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/02/2016 14:12:10 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/08/2015 23:31:13 (GMT+2:00) > [escriou2] checked in   }
{ 24/08/2015 23:47:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.86)  }
{ 14/08/2015 21:51:02 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 21/02/2015 22:09:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.26)  }
{ 11/05/2014 15:50:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/02/2014 22:47:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/12/2011 20:17:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 16:31:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 13/08/2010 22:43:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/01/2005 11:56:45 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/09/2004 13:15:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/09/2004 11:53:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/03/2004 18:21:58 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/03/2004 17:28:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/02/2004 10:18:53 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/01/2004 11:20:30 (GMT+1:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 16:54:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{.$INCLUDE Directives.pas}

unit CtnDbTools;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Classes,Windows,SysUtils,DB,
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
   CtnFibDB,
  FIBDatabase,FIBDataset,FIBQuery,pFIBDataset,pFIBDatabase,pFIBProps,
{$elseif defined(UseFIB)}
  FIBDatabase,FIBDataset,FIBQuery,
  FIBTables,
{$ifend}
{$endif}
  MemoryDataset,
//  XMLWorks2,
  HeCtnSession,HeCtn;


{$ifndef UseSoapOnly}
{$ifndef Hectorlib}
type
  TScriptOkNotifyEvent =
    procedure(sender : TObject; const ScriptName : AnsiString; const ScriptId : AnsiString; State : integer;const sqltext : AnsiString) of object;

(*
  TSQLScriptCollectionItem = class;
  TSQLScriptCollection = class(TXMLCollection)
  private
    FDatabase : TCtnFIBDatabase;
    FUserName : AnsiString;
    FPassword : AnsiString;
    FScript : TCtnFIBScript;
    FQuery : TCtnFIBQuery;
    FScriptError : integer;
    FOnScriptOk : TScriptOkNotifyEvent;
    FOnScriptError: TScriptOkNotifyEvent;
    FSQLScript : TSQLScriptCollectionItem;
    function ExecuteSQl (const S : AnsiString; const ScriptName : AnsiString; const ScriptId : AnsiString) : integer;
  public
    destructor Destroy; override;
    procedure Execute (DbVersion : integer; const Application : AnsiString;IdUtilisateur : integer;const ADefaultDatabaseName : AnsiString; const fileName : AnsiString); overload;
    procedure Execute (DbVersion : integer; const Application : AnsiString; const ADatabaseName : AnsiString; const fileName : AnsiString; ScriptList : AnsiString); overload;
{$ifdef UseFib}
    procedure DoScriptError(const Line: AnsiString; SqlCode : integer; const LineNo, NumLines: integer;const sqltext : AnsiString);
{$elseif defined(useFibPlus)}
    procedure DoScriptError(Sender: TObject; Error: AnsiString; SQLText: AnsiString; LineIndex: Integer; var Ignore: Boolean);
{$ifend}
    property UserName : AnsiString read FUserName write FUSerName;
    property Password : AnsiString read FPassword write FPassword;
    property OnScriptError: TScriptOkNotifyEvent read fOnScriptError write fOnScriptError;
    property OnScriptOk: TScriptOkNotifyEvent read fOnScriptOk write fOnScriptOk;
  end;

  TSQLScriptCollectionItem = class(TXMLCollectionItem)
  private
    fScriptID: AnsiString;
    fScriptDate: AnsiString;
    fScriptname: AnsiString;
    fAppli: AnsiString;
    fDatabaseName: AnsiString;
    fUserName: AnsiString;
    fPassword: AnsiString;
    fSQLScript: AnsiString;
  public
    function GetScriptID : integer;
  published
    property ScriptID : AnsiString read fScriptID write fScriptID;
    property ScriptDate : AnsiString read fScriptDate write fScriptDate;
    property ScriptName : AnsiString read fScriptName write fScriptName;
    property DatabaseName : AnsiString read fDatabaseName write fDatabaseName;
    property UserName : AnsiString read fUserName write fUserName;
    property Password : AnsiString read fPassword write fPassword;
    property Script : AnsiString read fSQLScript write fSQLScript;
    property Appli : AnsiString read fAppli write fAppli;
  end;
*)
{
        <SQLScript-list>
          <SQLScript>
            <ScriptID>0</ScriptID>
            <ScriptDate>29/07/2001</ScriptDate>
            <ScriptName>Table</ScriptName>
            <DatabaseName>Hector_base</DatabaseName>
            <UserName>SYSDBA</UserName>
            <Password>masterkey</Password>
            <Script>alter table</Script>
          </SQLScript>
        </SQLScript-list>
}
{$endif}
{$endif}

type
  TDBAutoInc = class (TCustomCtnObject)
  private
    FIdentObj    : Ansistring;
    FUtilisateur  : Ansistring;
    FIdRecord    : longint;
    procedure SetIdentObj (value : Ansistring);
  public
    constructor Create (AOwner : TComponent); override;
    procedure Execute;
    function CreateIdRecord (const Cle : Ansistring) : longint;
    property IdentObj : Ansistring  read FIdentObj write SetIdentObj;
    property Utilisateur : Ansistring  read FUtilisateur write FUtilisateur;
    property IdRecord : longint  read FIdRecord write FIdRecord;
  published
//    property _00_IdentObj : AnsiString  read FIdentObj write SetIdentObj;
//    property _01_Utilisateur : AnsiString  read FUtilisateur write FUtilisateur;
    property _00_CodeTable : Ansistring  read FIdentObj write SetIdentObj;
    property _01_CodeRegion : Ansistring  read FUtilisateur write FUtilisateur;
    property _02_Result : longint  read FIdRecord write FIdRecord;
  end;

type
  TInternalDBAutoInc = class (TDBAutoInc)
  private
    FUserRegistry : boolean;
  protected
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
    procedure SetAliasDatabase (value: string); override;
  public
    procedure InternalCreateModel; override;
  published
    property AliasDatabase;
  end;


{Creéation et Initialisation de l'objet interne de gestion des identifiant unique d'objet }
function CreateInternalDBAutoInc (AOwner : TComponent; const DefaultDatabaseName : String; UserRegistry : boolean = true; const RegistrySubKey : String ='') : TInternalDBAutoInc;
//procedure SetInternalDBAutoIncDatabaseName (value : AnsiString);
procedure DestroyInternalDBAutoInc;

//function CreateAutoIncIdRecord (Cle : AnsiString) : longint;
{Crée un identifiant unique pour la table tablename. Utilise la valeur de la variable coderegion pour obtenir une valeur numérique unique pour la table tablename.
Cette valeur est obtenue par l'intermédiaire d'une procédure stockée qui lit pour tablename et coderegion la dernière valeur utilisée dans la table dbautoinc. Après lecture la dernière valeur utilisée est incrémentée de 1.
Par défaut coderegion ='P'}
function _CreateAutoIncIdRecord (UseSoap : boolean; const Cle : String; const ADatabaseName : String =''; UserRegistry : boolean = true; const RegistrySubKey : String ='') : longint;
{Crée un identifiant unique pour la table tablename associée à l'objet ACtn.
@link(_CreateAutoIncIdRecord)}
function CreateIdCtnObject (ACtn : TCustomCtnObject; UserRegistry : boolean = true;const RegistrySubKey : String ='') : longint;
function CreateUniqueKey (UseSoap : boolean; const tablename: String;const fieldName : String;keysize : integer; AliasDatabaseName : String; CtnIBSession : TCtnSession; UserRegistry : boolean = true;const RegistrySubKey : String ='') : String;

function CreateTableName (ADatabaseName : String; ATableName : String) : String;
{$ifdef useFIBFibPlus}
{$ifndef UseSoapOnly}
procedure TransactionActive (ATransaction : TFIBTransaction);
procedure TransactionCommit (ATransaction : TFIBTransaction);
procedure TransactionRollback (ATransaction : TFIBTransaction);
procedure TransactionCommitretaining (ATransaction : TFIBTransaction);
function CreateFIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession) : TCtnFIBDataset;
function _CreateQuery (AOwner : TComponent; AQuery : TCtnFIBQuery; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TCtnFIBQuery; overload ;
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TCtnFIBCustomDataset; overload ;
function CreateQuery (AOwner : TComponent; AQuery : TCtnFIBQuery; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TCtnFIBQuery; overload;
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TCtnFIBDataset; overload ;
function CreateQuery (AOwner : TComponent; ADataset : TpFIBDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TpFIBDataset; overload ;
function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; AStoredProcName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TCtnFIBCustomDataset;
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString;ATableName : AnsiString) : TCtnFIBDataset;
function GetFIBDatabase (ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean =true) : TCtnFIBDatabase;
function ResetConnectionDatabase (ADatabase : TCtnFIBDatabase) : boolean;
procedure ConnectDatabase (DB : TCtnFIBDatabase; const DBName : AnsiString; const RegistrySubKey : AnsiString);
procedure SetparamsAsXML (params :TCtnFIBXSQLDA; const xml : AnsiString);
{$else}
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString;ATableName : AnsiString) : TDataset;
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TDataset; overload
{$endif}
{$endif}
procedure SetSQLParamsAsXML (SQLParams : TParams; const value : AnsiString);
function GetSQLParamsAsXML (SQLParams : TParams) : AnsiString; overload;
function GetSQLParamsAsXML (paramType : array of TFieldType; ParamValues : array of const;paramNames : array of AnsiString) : AnsiString; overload;

function GetValidIBUserName (s : AnsiString) : AnsiString;
procedure GetAliasList (Key : HKey;AliasList : TStringList);

procedure MessageSauve;
procedure MessageCharge;
procedure MessageDetruit;
procedure MessageFin;

// Pass TDateTime in Values (array of const)
// typecasted to Variant
function SqlInsert(Values : array of const;TableName : AnsiString;ColNames : array of AnsiString) : AnsiString; overload;
function SqlInsert(Values : array of const; TableName : AnsiString) : AnsiString; overload;
function SqlUpdate(Values : array of const; TableName : AnsiString; ColNames : array of AnsiString; WhereClause : AnsiString) : AnsiString;

function SqlInsertStr(TableName : AnsiString; ColNames : array of AnsiString) : AnsiString;
function SqlUpdateStr (TableName : AnsiString; ColNames : array of AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
function SqlSelectStr (TableName : AnsiString; ColNames : array of AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
function SqlDeleteStr (TableName : AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
{$ifndef UseSoapOnly}
function RecordCountInQuery(FQuery:TFIBQuery):integer; overload;
function RecordCountInQuery(FQuery:TCtnFIBDataset):integer; overload;
{$endif}
function RecordCountInQuery(FQuery:TMemoryDataset):integer; overload;
function FirstRecordSelect (FirstRecord,PacketRecords : integer; const Select : AnsiString) : AnsiString;

function ExistRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
function DeleteRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
function UpdateRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
function InsertRecords (UseSoap : boolean; const DatabaseName,tableName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
function ExecuteStoredProc (UseSoap : boolean; const DatabaseName,storedProcName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
function SelectRecordsAsXML (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; ParamValues : array of const;Compress,MimeEncode,Encrypt,DataOnly : boolean) : AnsiString; overload;
function SelectRecordsAsXML (UseSoap : boolean; const DatabaseName,SelectClause,SQLParamsXML : AnsiString; Compress,MimeEncode,Encrypt,DataOnly : boolean) : AnsiString; overload;
function CopyRecords (UseSoap : boolean; const SourceDatabaseName,DestDatabaseName,DesttableName : AnsiString;
                      const SourceSelectClause : AnsiString;
                      colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;

function TableNamefromSQL (const select : String) : String;

var
  CodeRegion : String;
  isComDll : boolean;

const
  stAdmin='VWXYZ*?';
  FBDialect = 3;

implementation

uses
{$ifdef fmx}
  fmx.Controls,fmx.Forms,fmx.Dialogs,
  System.UITypes,
{$else}
  vcl.Controls,vcl.Forms,vcl.Dialogs,
{$endif}
  ObjetsStatutLib,
  JclRegistry,Math,
  CtnConsts,Constantes,CtnSysTools,
  JclStrings,jclMime,UMessages,HeCtnXML,
{$ifdef VER180}
  xdomCore,
{$else}
{$ifdef ver185}
  xdom_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  SetString,SoapClient,
  HeCtnModelFibPlus,
  CtnMathTools,XMLTools;

//const                               //CtnConst.pas
//   cUsername='APPLICATION2';
//   cPassword = 'ibitb_75';
//   cPasswordAdmin='masterkey';


procedure MessageSauve;
begin
  if Assigned (Application.MainForm) then
     MessageStatusBar (cSBAction,sEnregistrement);
end;

procedure MessageCharge;
begin
  if Assigned (Application.MainForm) then
     MessageStatusBar (cSBAction,SChargement);
end;

procedure MessageDetruit;
begin
  if Assigned (Application.MainForm) then
     MessageStatusBar (cSBAction,sDestruction);
end;

procedure MessageFin;
begin
  if Assigned (Application.MainForm) then
     MessageStatusBar (cSBAction,'');
end;

function GetValidIBUserName (s : AnsiString) : AnsiString;
var
  i : integer;
  St : AnsiString;

begin
  St := '';
  for i := 1 to length (S) do
  if S [i] <> '-' then
     St := St + s[i];
  Result := St;
end;


{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
function ResetConnectionDatabase (ADatabase : TCtnFIBDatabase) : boolean;
begin
  Result := true;
  try
    ADatabase.ForceClose;
  except
  end;
  try
    try
      ADatabase.SQLDialect := FBDialect;
    except
    end;
    ADatabase.Open;
  except
    Result := false;
  end;
end;

procedure ConnectDatabase (DB : TCtnFIBDatabase; const DBName : AnsiString; const RegistrySubKey : AnsiString);
var
  St : AnsiString;
  roleName, PasswordTmp : AnsiString;
  Key : hkey;

begin
  if application is TApplication then
     Key := Hkey_current_user
   else
     Key := Hkey_local_machine;

  PasswordTmp := '';
  DB.UseLoginPrompt:= false;
  DB.DBName := DBName;
  St := UpperCase (NomUtilisateurReseau(KEY,RegistrySubKey));
  PasswordTmp := PasswordUtilisateurReseau(KEY,RegistrySubKey);
  RoleName := RoleUtilisateurReseau(KEY,RegistrySubKey);

  St := GetValidIBUserName (St);

  St := cUsername;
  PasswordTmp := cPassword;

  if RoleName='' then
     RoleName:='hector';

  if (St <> '') and (AnsiCompareText (St,stsysdba) <> 0) then
     begin
       if PasswordTmp = '' then
          PasswordTmp := cPassword;
       DB.DBParams.Clear;
       DB.DBParams.Add (stUSER_NAME+'='+ST);
       DB.DBParams.Add (stPASSWORD+'='+cPassword);
       DB.DBParams.Add (stlc_ctype);
       DB.DBParams.Add (stRoleName+'='+Rolename);
     end
   else
     begin
       if PasswordTmp = '' then
          PAsswordTmp := cPasswordAdmin;
       DB.DBParams.Clear;
       DB.DBParams.Add (stUSER_NAME+'='+stSYSDBA);
       DB.DBParams.Add (stPASSWORD+'='+cPasswordAdmin);
       DB.DBParams.Add (stlc_ctype);
       DB.DBParams.Add (stRoleName+'='+Rolename);
     end;

  if not DB.Connected then
     begin
       try
         DB.SQLDialect := FBDialect;
       except
       end;
       DB.Open;
     end;

end;

function GetFIBDatabase (ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean =true) : TCtnFIBDatabase;
var
  St : AnsiString;
  PasswordTmp : AnsiString;
  RoleName : AnsiString;
  key : hkey;

begin
  if UserRegistry then
     Key := Hkey_current_user
   else
     Key := Hkey_local_machine;

  PasswordTmp := '';
  if CtnIBSession <> nil then
     Result := CtnIBSession.IBDatabaseList.FindDatabase (ADatabaseName,CtnIBSession.SubKey)
    else
     Result := IBDatabaseList.FindDatabase (ADatabaseName,'');

  if not Assigned (Result) then
     begin
       if CtnIBSession <> nil then
          Result := CtnIBSession.IBDatabaseList.AddDatabase (ADatabaseName,CtnIBSession.CurrentUser, CtnIBSession.SubKey)
        else
          Result := IBDatabaseList.AddDatabase (ADatabaseName,UserRegistry,'');

       if not Assigned (Result) then
          exit;
       if not Result.Connected then
          begin
            result.UseLoginPrompt:= false;
            if CtnIBSession <> nil then
               begin
                 St := UpperCase (NomUtilisateurReseau(CtnIBSession.Key,CtnIBSession.SubKey));
                 PasswordTmp := PasswordUtilisateurReseau(CtnIBSession.Key,CtnIBSession.SubKey);
                 RoleName := RoleUtilisateurReseau(CtnIBSession.Key,CtnIBSession.SubKey);
               end
             else
               begin
                 if UserRegistry then
                    begin
                      St := UpperCase (NomUtilisateurReseau(KEY,''));
                      PasswordTmp := PasswordUtilisateurReseau(KEY,'');
                      RoleName := RoleUtilisateurReseau(KEY,'');
                      St := cUsername;  //!!!
                      PasswordTmp := cPassword;
                    end
                  else
                    begin
                      St := UpperCase (NomUtilisateurReseau(KEY,''));
                      PasswordTmp := PasswordUtilisateurReseau(KEY,'');
                      RoleName := RoleUtilisateurReseau(KEY,'');
                    end;
               end;

            if RoleName='' then
               RoleName:='hector';

            St := GetValidIBUserName (St);

            if ((St <> '') and (AnsiCompareText (St,stsysdba) <> 0)) then
               begin
                 if PasswordTmp = '' then
                    PasswordTmp := cPassword;
                 Result.DBParams.Add (stUSER_NAME+'='+ST);
                 Result.DBParams.Add (stPASSWORD+'='+PasswordTmp);
                 Result.DBParams.Add (stlc_ctype);
                 Result.DBParams.Add (stRoleName+'='+Rolename);
               end
             else
               begin
               // if PasswordTmp = '' then
                 PasswordTmp := cPasswordAdmin;
                 Result.DBParams.Add (stUSER_NAME+'='+stSYSDBA);
                 Result.DBParams.Add (stPASSWORD+'='+PasswordTmp);
                 Result.DBParams.Add (stlc_ctype);
                 Result.DBParams.Add (stRoleName+'='+Rolename);
               end;
          end;
     end;
  try
    if not Result.Connected then
       begin
         try
           Result.SQLDialect := FBDialect;
         except
         end;
         Result.Open;
       end;
  except
//    ShowMessage ('Connection à la base de donnée impossible !');
//    Halt;
//    Application.Terminate;
  end;
end;
{$endif}
{$endif}

function CreateTableName (ADatabaseName : String; ATableName : String) : String;
var
  i : integer;

begin
  Result := ATableName;

     begin
       i := pos ('.',ATableName);
       if i <> 0 then
          Result := copy (ATableName,1,i-1);
     end;
end;

{$ifdef UseFIBFibPlus}
{$ifdef UseSoapOnly}
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TDataset;
var
  Key : hkey;
{$else}
function _CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TCtnFIBCustomDataset;
var
  DBTmp : TCtnFIBDatabase;
  Key : hkey;
{$endif}
begin
  result := nil;
  if ADataset is TMemoryDataset then
     begin
       TMemoryDataset(ADataset).DatabaseAliasName := ADatabaseName;
(*
       if isUsingSoap then
          TMemoryDataset(ADataset).DatasetType := mdtSoap
        else
          TMemoryDataset(ADataset).DatasetType := mdtFirebird;
*)
       Result := nil;
       exit;
     end;

  if UserRegistry then
     Key := Hkey_current_user
   else
     Key := Hkey_local_machine;

  if GetServerTypeFromAlias (AdatabaseName,Key) = stSoap then
     begin
       if AOwner is TCustomCtnObject then
          TCustomCtnObject (AOwner).UseSoapAccess := true;
       exit;
     end;

{$ifndef UseSoapOnly}
  if not Assigned (ADataset) then
     Result := TCtnFIBDataset.Create (AOwner)
   else
//     Result := ADataset as TCtnFIBCustomDataset;
     Result := TCtnFIBCustomDataset(ADataset);   // A cchanger

  DBTmp := GetFIBDatabase (ADatabaseName,CtnIBSession,UserRegistry);

  if Result.Database <> DBTmp then
     Result.Database := DBTmp;

  if not (AOwner is TCustomctnObject) then
     begin
       if Result.Transaction = nil then
          Result.Transaction := TCtnFIBTransaction.Create (AOwner);
       Result.Transaction.DefaultDatabase := DbTmp;
     end;

  if AOwner is TCustomctnObject then
     begin
       Result.OnEditError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnDeleteError := TCustomCtnObject(AOwner).OnDatasetError;
       Result.OnPostError := TCustomCtnObject(AOwner).OnDatasetError;
     end;
{$endif}
end;

{$ifndef UseSoapOnly}
function _CreateQuery (AOwner : TComponent; AQuery : TCtnFIBQuery; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TCtnFIBQuery;
var
  DBTmp : TCtnFIBDatabase;
  Key : hkey;

begin
  result := nil;
//function GetServerPathFromAlias (const AliasName : AnsiString; Key : HKEY= HKEY_CURRENT_USER; RegistrySubKey :AnsiString = '') : AnsiString;
  if UserRegistry then
     Key := Hkey_current_user
   else
     Key := Hkey_local_machine;

  if GetServerTypeFromAlias (AdatabaseName,Key) = stSoap then
     begin
       if AOwner is TCustomCtnObject then
          TCustomCtnObject (AOwner).UseSoapAccess := true;
       exit;
     end
   else
     begin
       if AOwner is TCustomCtnObject then
          TCustomCtnObject (AOwner).UseSoapAccess := false;
     end;

  DBTmp := GetFIBDatabase (ADatabaseName,CtnIBSession,UserRegistry);
  if not Assigned (AQuery) then
     Result := TCtnFIBQuery.Create (AOwner)
   else
     Result := AQuery as TCtnFIBQuery;

  if Result.Database <> DBTmp then
     Result.Database := DBTmp;
  if not (AOwner is TCustomctnObject) then
     begin
       if Result.Transaction = nil then
          Result.Transaction := TCtnFIBTransaction.Create (AOwner);
       Result.Transaction.DefaultDatabase := DbTmp;
     end;

end;

function CreateQuery (AOwner : TComponent; AQuery : TCtnFIBQuery; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TCtnFIBQuery;
begin
  Result := _CreateQuery (AOwner,AQuery,ADatabaseName,CtnIBSession,UserRegistry) as TCtnFIBQuery;
  if Result = nil then
     exit;
end;

function CreateQuery (AOwner : TComponent; ADataset : TpFIBDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession; UserRegistry : boolean=true) : TpFIBDataset;
begin
  if CtnIBSession <> nil then
     UserRegistry := CtnIBSession.CurrentUser;
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName,CtnIBSession,UserRegistry) as TpFIBDataset;
  if Result = nil then
     exit;
  with Result do
  if not Active then
     begin
       UniDirectional := true;
       CachedUpdates := true;
       PrepareOptions := PrepareOptions + [psUseLargeIntField];
     end;
end;

function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TCtnFIBDataset;
begin
  if CtnIBSession <> nil then
     UserRegistry := CtnIBSession.CurrentUser;
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName,CtnIBSession,UserRegistry) as TCtnFIBDataset;
  if Result = nil then
     exit;
  with Result do
  if not Active then
     begin
       UniDirectional := true;
       CachedUpdates := true;
       PrepareOptions := PrepareOptions + [psUseLargeIntField];
     end;
end;

function CreateStoredProc (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; AStoredProcName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean = true) : TCtnFIBCustomDataset;
begin
  if CtnIBSession <> nil then
     UserRegistry := CtnIBSession.CurrentUser;
  Result := _CreateQuery (AOwner,TCtnFIBStoredProc.Create (AOwner),ADatabaseName,CtnIBSession,UserRegistry);
  with Result as TCtnFIBStoredProc do
    StoredProcName := AStoredProcName;
end;

procedure TransactionActive (ATransaction : TFIBTransaction);
begin
  if Assigned(ATransaction) then
     if not ATransaction.InTransaction then
        ATransaction.StartTransaction;
end;

procedure TransactionCommit (ATransaction : TFIBTransaction);
begin
  if Assigned(ATransaction) then
     if ATransaction.InTransaction then
        ATransaction.Commit;
end;
procedure TransactionRollback (ATransaction : TFIBTransaction);
begin
  if Assigned(ATransaction) then
     if ATransaction.InTransaction then
        ATransaction.Rollback;
end;
procedure TransactionCommitretaining (ATransaction : TFIBTransaction);
begin
  if Assigned(ATransaction) then
     if ATransaction.InTransaction then
        ATransaction.CommitRetaining;
end;




{$else}
function CreateQuery (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean=true) : TDataset;
begin
  Result := _CreateQuery (AOwner,ADataset,ADatabaseName,CtnIBSession,UserRegistry) as TDataset;
end;
{$endif}
{$endif}

{$ifdef UseSoapOnly}
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString;ATableName : AnsiString) : TDataset;
begin
//  Result := CreateTable (AOwner,ADataset,ADatabaseName,ATableName);
end;
{$else}
function CreateTable (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString;ATableName : AnsiString) : TCtnFIBDataset;
begin
  result := nil;
end;
{$endif}


{$IFDEF UseFIBFibPlus}
{$ifndef UseSoapOnly}
function CreateFIBDataset (AOwner : TComponent; ADataset : TDataset; ADatabaseName : AnsiString; CtnIBSession : TCtnSession) : TCtnFIBDataset;
var
  DBTmp : TCtnFIBDatabase;

begin
  DBTmp := GetFIBDatabase (ADatabaseName,CtnIBSession);
  if not Assigned (ADataset) then
     Result := TCtnFIBDataset.Create (AOwner)
   else
     Result := ADataset as TCtnFIBDataset;
  Result.Database := DBTmp;
  Result.UniDirectional := true;
//  Result.RequestLive := false;
  Result.CachedUpdates := true;
  Result.PrepareOptions := Result.PrepareOptions + [psUseLargeIntField];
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
{$endif}


var
  InternalDBAutoInc : TInternalDBAutoInc;

constructor TDBAutoInc.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TDBAutoInc.SetIdentObj (value : Ansistring);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := value;
end;

procedure TDBAutoInc.Execute;
begin
  ReadWrite := true;
  Load;
end;

function TDBAutoInc.CreateIdRecord (const Cle : Ansistring) : longint;
begin
  IdentObj := Cle;
  Modified := true;
  FUtilisateur := CtnDBTools.CodeRegion;
  if pos (FUtilisateur,stAdmin) <> 0 then
//  if FUtilisateur = 'X' then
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

procedure TInternalDBAutoInc.SetAliasDatabase (value: string);
begin
  inherited SetAliasDatabase (value);
end;

function TInternalDBAutoInc.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_base;
end;

procedure TInternalDBAutoInc.InternalCreateModel;
begin
{$ifdef useFIBFibPlus}
{$ifndef UseSoapOnly}
  if Model = nil then
     Model := TCtnModelFIBPlus.Create(self);
  Model.CreateStoredProc(AliasDatabase,TableName,CtnSession);

{$endif}
{$endif}
end;

(*

function DoInternalPing (Host : AnsiString) : integer;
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

procedure GetAliasList (Key : HKey; AliasList : TStringList);
var
  s : AnsiString;
  i : integer;

begin
  if AliasList = nil then exit;
(*
  with TRegistry.Create do
  try
    RootKey := Key;
    OpenKey(stKeyAliasDatabase, True);
    GetValueNames (AliasList);
*)
    try
      RegGetValueNames(Key ,stKeyAliasDatabase, AliasList);
    except
    end;

    i := 0;
    while i <> AliasList.Count  do
    begin
      s := AliasList[i];
      if (AnsiCompareText (s,stUsername) <> 0) and
         (AnsiCompareText (s,stPassword) <> 0) then
         inc(i)
       else
         AliasList.Delete (i);
    end;
    AliasList.Sort;
(*
  finally
    Free;
  end;
*)
end;

function _CreateAutoIncIdRecord (UseSoap : boolean; const Cle : String; const ADatabaseName : String = ''; UserRegistry : boolean = true; const RegistrySubKey : String ='') : longint;
begin
  Result := 0;
  if not Assigned (InternalDBAutoInc) then exit;

  if (ADatabaseName <> InternalDBAutoinc.AliasDatabase) or
     (UserRegistry <>  InternalDBAutoinc.FUserRegistry) then
     begin
       InternalDBAutoinc.CreateDataset := false;
       InternalDBAutoinc.FUserRegistry := UserRegistry;
       InternalDBAutoinc.AliasDatabase := ADatabaseName;
       InternalDBAutoinc.UseSoapAccess := UseSoap;

       InternalDBAutoinc.CreateDataset := true;
     end;

  if not InternalDBAutoInc.CreateDataset then
     InternalDBAutoInc.CreateDataset := true;

  Result := InternalDBAutoInc.CreateIdRecord (Cle);
end;

{Renvoi un identifiant unique d'un objet sur la base de donnée
ACtn TCustomCtnObject : objet concerné
UserRegistry boolean : clé de registre à utiliser pour retrouver l'alias de base de donnée
registrysubkey AnsiString : sous clé de registre à utliser. Cette sous clé est utilisée dans les dll d'objets com+ pour lire les alias correspondants aux appels.
En général il existe une sous clé par adresse ip du site web hébergé}
function CreateIdCtnObject (ACtn : TCustomCtnObject; UserRegistry : boolean = true;const RegistrySubKey : String ='') : longint;
var
  Cle : String;

begin
  Result := 0;
{$ifndef HectorLib}
  if not Assigned (InternalDBAutoInc) then exit;
{$else}
  CreateInternalDBAutoInc (ACtn, ACtn.AliasDatabase, UserRegistry,RegistrySubKey);
  try
{$endif}
  if not Assigned (ACtn) then exit;
  Cle := ACtn.TableName;
  if Cle = '' then
     begin
       if Assigned (ACtn.Model) then
          Cle := ACtn.TableName
        else
          if Assigned (ACtn.CtnParentList) then
             begin
               if Assigned (ACtn.CtnParentList.CtnDetail) then
                  Cle := ACtn.CtnParentList.CtnDetail.TableName
                else
                  Cle := ACtn.TableName;
             end;
     end;
  result := _CreateAutoIncIdRecord (ACtn.UseSoapAccess, Cle,ACtn.AliasDatabase,UserRegistry,RegistrySubKey);

(*
  if ACtn.DatabaseName <> InternalDBAutoinc.DatabaseName then
     begin
       InternalDBAutoinc.CreateDataset := false;
       InternalDBAutoinc.FUserRegistry := UserRegistry;
       InternalDBAutoinc.FDatabasename := ACtn.DatabaseName;
       InternalDBAutoinc.CreateDataset := true;
     end;

  Result := InternalDBAutoInc.CreateIdRecord (Cle);
*)
{$ifdef HectorLib}
  finally
    DestroyInternalDBAutoInc;
  end;
{$endif}

end;

function CreateInternalDBAutoInc (AOwner : TComponent; const DefaultDatabaseName : String; UserRegistry : boolean = true; const RegistrySubKey : String ='') : TInternalDBAutoInc;
var
  Key : hkey;

begin
  if not Assigned (InternalDBAutoInc) then
     begin
       InternalDBAutoInc := TInternalDBAutoInc.Create (AOwner);
       InternalDBAutoinc.FUserRegistry := UserRegistry;
       if UserRegistry then
          Key := HKEY_CURRENT_USER
        else
          Key := HKEY_LOCAL_MACHINE;
{$ifdef HectorLib}
       InternalDBAutoInc.CtnSession := TCtnSession.Create (InternalDBAutoInc);
       InternalDBAutoInc.CtnSession.CurrentUser := false;
{$endif}
       InternalDBAutoInc.UseSoapAccess := (GetServerTypeFromAlias (DefaultDatabaseName,key)= stSoap);
       InternalDBAutoInc.AliasDatabase := DefaultDatabaseName;

//       InternalDBAutoInc.CreateDataset := true;
       InternalDBAutoInc.Utilisateur := CodeRegion;
     end;
  Result := InternalDBAutoInc;
end;

procedure SetInternalDBAutoIncDatabaseName (value : AnsiString);
begin
  if Assigned (InternalDBAutoInc) then
     begin
       InternalDBAutoInc.AliasDatabase := value;
     end;
end;

procedure DestroyInternalDBAutoInc;
begin
  if Assigned (InternalDBAutoInc) then
     InternalDBAutoInc.Free;
  InternalDBAutoInc := nil;
end;

(*
{$ifndef UseSoapOnly}
{$ifndef HectorLib}
function TSQLScriptCollectionItem.GetScriptID : integer;
begin
  if ScriptID = '' then
     Result := 0
   else
    try
      Result := StrToInt (ScriptID);
    except
      Result := 0;
    end;
end;

destructor TSQLScriptCollection.Destroy;
begin

  inherited Destroy;
end;

function CompareSQLScriptCollectionItem(Item1, Item2: Pointer): Integer;
begin
  if TSQLScriptCollectionItem (Item1).GetScriptID < TSQLScriptCollectionItem(Item2).GetScriptID then
     Result := -1
   else
  if TSQLScriptCollectionItem (Item1).GetScriptID > TSQLScriptCollectionItem(Item2).GetScriptID then
     result := 1
   else
     result := 0;
end;

{$ifdef UseFib}
procedure TSQLScriptCollection.DoScriptError(const Line: AnsiString; SqlCode : integer; const LineNo, NumLines: integer;const sqltext : AnsiString);
begin
  if (SQLCode = 0) or (SQLCode=-104) or (SQLCode=-206) then
     FScriptError := SQLCode
   else
     FScriptError := 0;

   if Assigned (FOnScriptError) and (FSQLScript <> nil) then
      FonScriptError (self,FSQLScript.ScriptName,FSQLScript.ScriptID,3,sqltext);
end;
{$elseif defined(useFibPlus)}
procedure TSQLScriptCollection.DoScriptError(Sender: TObject; Error: AnsiString; SQLText: AnsiString; LineIndex: Integer; var Ignore: Boolean);
begin
end;
{$ifend}

procedure TSQLScriptCollection.Execute (DbVersion : integer; const Application : AnsiString;IdUtilisateur : integer;const ADefaultDatabaseName : AnsiString; const fileName : AnsiString);
var
  i : integer;
  DbName : AnsiString;
  newScript : boolean;
  ConnectString : AnsiString;
  ExecuteOk : AnsiString;

  procedure CreateDBVersion;
  begin
    try
      DbName := GetFIBDatabase (ADefaultDatabaseName,nil).DBName;
      if FDatabase.Connected then
          FDatabase.Close;
      FDatabase.DBName := DBName;
      FDatabase.Open;
      try
        FDatabase.SQLDialect := FBDialect;
      except
      end;
      FScript.Transaction.Active := true;
      if ExecuteSQL ('set term ^ ; '+crlf+
'CREATE TABLE DBVERSION (APPLI varCHAR(10) not null,IDVERSION integer not null,VERSION varCHAR(10),'
+'  IDUTILISATEUR INTEGER, JOUR TIMESTAMP, constraint primary_dbversion primary key (appli,idversion))^'
+'  grant all on dbversion to public '
         +' ^','','') = 0 then ;
    except
    end;
  end;

begin
  LoadFromFile (FileName);
  Sort (CompareSQLScriptCollectionItem);
  if Count = 0 then exit;
  FDatabase := TCtnFIBDatabase.Create (nil);
  try
    FDatabase.UseLoginPrompt := false;
    FScript := TCtnFIBScript.Create (FDatabase);
    FScript.Transaction := TCtnFIBTransaction.Create (FDatabase);
    FScript.Transaction.DefaultDatabase := FDatabase;
    FScript.Database := FDatabase;
{$ifdef UseFib}
    FScript.OnError := DoScriptError;
{$elseif defined(UseFibPlus)}
{$ifdef ver185}
    FScript.OnExecuteError := DoScriptError;
{$else}
{$endif}
{$ifend}
    FQuery := TctnFIBQuery.Create (FDatabase);
    FQuery.Database := FDatabase;
    FQuery.Transaction := FScript.Transaction;
    try
    DbName := '';
    fDatabase.libraryName := 'fbclient.dll';

    FScript.Script.Text := 'set term ^ ;';
    if DbVersion < 2 then
       CreateDBVersion;

    for i := 0 to Count-1 do
    begin
      FSQLScript := Items[i] as TSQLScriptCollectionItem;
      if (FSQLScript.Script <> '')
      and (AnsiCompareText (FSQLScript.Appli,Application) = 0) then
//      and (AnsiCompareText (SQLScript.DatabaseName,ADefaultDatabaseName) = 0) then
         begin
           DbName := GetFIBDatabase (FSqlScript.DatabaseName,nil).DBName;

           if AnsiCompareText (DBName,FDatabase.DBName) <> 0 then
              begin
                if FDatabase.Connected then
                   FDatabase.Close;
                FDatabase.DBName := DBName;
                FDatabase.DBParams.Clear;
                FDatabase.DBParams.Add (stUSER_NAME+'='+FSqlScript.UserName);
                FDatabase.DBParams.Add (stPASSWORD+'='+FSqlScript.Password);
                FDatabase.DbParams.Add (stlc_ctype);
                FDatabase.Open;
                try
                  FDatabase.SQLDialect := FBDialect;
                except
                end;
                FScript.Transaction.Active := true;
                ConnectString := 'connect '''+DBName+''' USER '''+FSqlScript.UserName+''' password '''+FSqlScript.password+''';';
              end;
           try
             if FQuery.Open then
                FQuery.Close;
             try
               FScript.Transaction.Active := true;
               FQuery.SQL.Clear;
               FQuery.SQL.Add ('select idversion from dbversion where appli=''HECTOR'' and idversion='+FSQLScript.ScriptID);
               FQuery.ExecQuery;
             except
               CreateDbVersion;
             end;

             NewScript := true;
             try
               if FQuery.Open then
                  begin
                    NewScript := FQuery.FieldByName ('idversion').AsInteger <>  StrToInt(FSQLScript.ScriptID);
                    FQuery.Close;
                  end;
             except
             end;
             if newScript then
                begin
                  if ExecuteSQL ('set term ^ ; '+crlf+FSqlScript.Script+' ^',FSqlScript.fScriptname,FSqlScript.fScriptID) = 0 then
                     ExecuteOk := 'ok'
                   else
                     ExecuteOk := 'err';

                  if FQuery.Open then
                     FQuery.Close;
                  FScript.Transaction.Active := true;
                  FQuery.SQL.Text := 'insert into dbversion (appli,idversion,version,idutilisateur,jour) values (''HECTOR'','''+FSQLScript.ScriptID+''','''+ExecuteOk+''','''+IntToStr(IdUtilisateur)+''',''now'')';
                  try
                    FQuery.ExecQuery;
                    FQuery.Transaction.Commit;
                  except
                  end;
                end;
           except
           end;
         end;
    end;
    finally
      FQuery.Free;
      FScript.Free;
    end;
  finally
    FDatabase.Free;
    FSQLScript := nil;
  end;
end;

procedure TSQLScriptCollection.Execute (DbVersion : integer; const Application : AnsiString; const ADatabaseName : AnsiString; const fileName : AnsiString; ScriptList : AnsiString);
var
  i : integer;
  DbName : AnsiString;
  newScript : boolean;
  ConnectString : AnsiString;
  L : TStringList;
  ExecuteOk : AnsiString;

  procedure CreateDBVersion;
  begin
    try
      DbName := GetFIBDatabase (ADatabaseName,nil).DBName;
      if FDatabase.Connected then
          FDatabase.Close;
      FDatabase.DBName := DBName;
      FDatabase.DBParams.Clear;
      FDatabase.DBParams.Add (stUSER_NAME+'='+UserName);
      FDatabase.DBParams.Add (stPASSWORD+'='+Password);
      FDatabase.DbParams.Add (stlc_ctype);
      FDatabase.Open;
      try
        FDatabase.SQLDialect := FBDialect;
      except
      end;
      FScript.Transaction.Active := true;
      if ExecuteSQL ('set term ^ ; '+crlf+
'CREATE TABLE DBVERSION (APPLI varCHAR(10) not null,IDVERSION integer not null,VERSION varCHAR(10),'
+'  IDUTILISATEUR INTEGER, JOUR TIMESTAMP, constraint primary_dbversion primary key (appli,idversion))^'
+'  grant all on dbversion to public '
         +' ^','Création DBVersion','0') = 0 then ;
    except
    end;
  end;

begin
  if ADatabaseName = '' then exit;
  L := nil;
  if trim(ScriptList) <> '' then
     begin
       L := TStringList.Create;
       CreateSelectionList (ScriptList,L);
     end;

  LoadFromFile (FileName);
  Sort (CompareSQLScriptCollectionItem);
  if Count = 0 then exit;
  FDatabase := TCtnFIBDatabase.Create (nil);
  try
    FDatabase.UseLoginPrompt := false;
    fDatabase.libraryName := 'fbclient.dll';

    FScript := TCtnFIBScript.Create (FDatabase);
    FScript.Transaction := TCtnFIBTransaction.Create (FDatabase);
    FScript.Transaction.DefaultDatabase := FDatabase;
    FScript.Database := FDatabase;
{$ifdef UseFib}
    FScript.OnError := DoScriptError;
{$elseif defined(UseFibPlus)}
{$ifdef ver185}
    FScript.OnExecuteError := DoScriptError;
{$else}
{$endif}
{$ifend}
    FQuery := TCtnFIBQuery.Create (FDatabase);
    FQuery.Database := FDatabase;
    FQuery.Transaction := FScript.Transaction;
    try
    DbName := '';
    FScript.Script.Text := 'set term ^ ;';
    if DbVersion < 2 then
       CreateDBVersion;

    for i := 0 to Count-1 do
    begin
      FSQLScript := Items[i] as TSQLScriptCollectionItem;
      if (FSQLScript.Script <> '')
      and (AnsiCompareText (FSQLScript.Appli,Application) = 0) and
      isInSelectionList (FSqlScript.GetScriptId,L) then
//      and (AnsiCompareText (SQLScript.Databasename,ADatabaseName) = 0) then
         begin
//           DbName := GetFIBDatabase (SqlScript.DatabaseName,nil).DBName;
           DbName := GetFIBDatabase (ADatabaseName,nil).DBName;

           if AnsiCompareText (DBName,FDatabase.DBName) <> 0 then
              begin
                if FDatabase.Connected then
                   FDatabase.Close;
                FDatabase.DBName := DBName;
                FDatabase.DBParams.Clear;
                FDatabase.DBParams.Add (stUSER_NAME+'='+UserName);
                FDatabase.DBParams.Add (stPASSWORD+'='+Password);
                FDatabase.DbParams.Add (stlc_ctype);
                FDatabase.Open;
                try
                  FDatabase.SQLDialect := FBDialect;
                except
                end;
                FScript.Transaction.Active := true;
                ConnectString := 'connect '''+DBName+''' USER '''+UserName+''' password '''+password+''';';
              end;
           try
             if FQuery.Open then
                FQuery.Close;
             try
               FScript.Transaction.Active := true;
               FQuery.SQL.Clear;
               FQuery.SQL.Add ('select idversion from dbversion where appli=''HECTOR'' and idversion='+FSQLScript.ScriptID);
               FQuery.ExecQuery;
             except
               CreateDbVersion;
             end;

             NewScript := true;
             try
               if FQuery.Open then
                  begin
                    NewScript := FQuery.FieldByName ('idversion').AsInteger <>  StrToInt(FSQLScript.ScriptID);
                    FQuery.Close;
                  end;

               if StrToInt(FSQLScript.ScriptID) < 0 then
                  NewScript := true;
             except
             end;
             if newScript then
                begin
                  if ExecuteSQL ('set term ^ ; '+crlf+FSqlScript.Script+' ^',FSQLScript.fScriptname,FSqlScript.fScriptID) = 0 then
                     ExecuteOk := 'ok'
                   else
                     ExecuteOk := 'err';

                  if FQuery.Open then
                     FQuery.Close;
                  FScript.Transaction.Active := true;
                  FQuery.SQL.Text := 'insert into dbversion (appli,idversion,version,idutilisateur,jour) values (''HECTOR'','''+FSQLScript.ScriptID+''','''+ExecuteOk+''','''+'0'+''',''now'')';
                  try
                    FQuery.ExecQuery;
                    FQuery.Transaction.Commit;
                  except
                  end;
                end
              else
                begin
                  if Assigned(fOnScriptOk) then
                     FOnScriptOk(Self,FSQLScript.ScriptName,FSqlScript.ScriptID,1,FSqlScript.Script);
                end;
           except
           end;
         end;
    end;
    finally
      FQuery.Free;
      FScript.Free;
    end;
  finally
    FDatabase.Free;
    FSQLScript := nil;
    if L <> nil then
       L.Free;
  end;
end;

function TSQLScriptCollection.ExecuteSQl (const S : AnsiString; const ScriptName : AnsiString; const ScriptId : AnsiString) : integer;
begin
  Result := -104;
  try
    try
{$ifdef UseFib}
      if FScript.Open then
         FScript.Close;
{$endif}
      FScript.Transaction.Active := true;
      FScript.Script.Text := S;
      FScriptError := 0;
{$ifdef UseFib}
      FScript.Execute;
{$elseif defined(UseFibPlus)}
      FScript.ExecuteScript;
{$ifend}
      Result := FScriptError;
      if Assigned(fOnScriptOk) then
         FOnScriptOk(Self,ScriptName,ScriptID,Result,S);
    except
      Result := FScriptError;
      SysUtils.Abort;
    end;
  except
  end;
end;
{$endif}
{$endif}
*)


function SqlInsert(Values : array of const; TableName : AnsiString; ColNames : array of AnsiString) : AnsiString;
var
  RetVar : AnsiString;
  i : integer;
const
  crlf=#10+#13;

begin
  RetVar := 'insert into ' + TableName + CrLf +
            '(' + ColNames[0];
  for i := 1 to High(ColNames) do
   RetVar := RetVar + ',' + ColNames[i];
  RetVar := RetVar + ')' + CrLf;

  RetVar := RetVar + 'values (';

  for i := 0 to High(Values) do
  begin
    RetVar := RetVar + VarRecToString (values[i],true);
(*
    case Values[i].VType of
      vtInteger,
      vtInt64    : RetVar := RetVar + IntToStr(Values[i].VInteger);
      vtChar     : RetVar := RetVar + QuotedStr(Values[i].VChar);
      vtString   : RetVar := RetVar + QuotedStr(Values[i].VString^);
      vtPChar    : RetVar := RetVar + QuotedStr(Values[i].VPChar);
      vtExtended : RetVar := RetVar + FloatToStr(Values[i].VExtended^);
      vtAnsiString : RetVar := RetVar + QuotedStr(AnsiString(Values[i].VAnsiString));
      // TDateTime - otherwise comes thru as vtExtended
      vtVariant  : RetVar := RetVar + 'to_date(' +
                      QuotedStr(FormatdateTime('dd/mm/yyyy',
                      TDateTime(Values[i].VVariant^))) + ',' +
                      QuotedStr('dd/mm/yyyy') + ')';
     else
      RetVar := RetVar + '??????';
    end;
*)

    RetVar := RetVar + ',';
  end;

  Delete(RetVar,length(RetVar),1);
  RetVar := RetVar + ')';
  if High(Values) < High(ColNames) then
     ShowMessage('SQL Insert - Not enough values.');
  if High(Values) > High(ColNames) then
     ShowMessage('SQL Insert - Too many values.');

  Result := RetVar;
end;

function SqlInsert(Values : array of const; TableName : AnsiString) : AnsiString; overload;
var
  RetVar : AnsiString;
  i : integer;
const
  crlf=#10+#13;

begin
  RetVar := 'insert into ' + TableName + CrLf;
  RetVar := RetVar + 'values (';

  for i := 0 to High(Values) do
  begin
    RetVar := RetVar + VarRecToString (values[i],true);
(*
    case Values[i].VType of
      vtInteger,
      vtInt64    : RetVar := RetVar + IntToStr(Values[i].VInteger);
      vtChar     : RetVar := RetVar + QuotedStr(Values[i].VChar);
      vtString   : RetVar := RetVar + QuotedStr(Values[i].VString^);
      vtPChar    : RetVar := RetVar + QuotedStr(Values[i].VPChar);
      vtExtended : RetVar := RetVar + FloatToStr(Values[i].VExtended^);
      vtAnsiString : RetVar := RetVar + QuotedStr(AnsiString(Values[i].VAnsiString));
      // TDateTime - otherwise comes thru as vtExtended
      vtVariant  : RetVar := RetVar + 'to_date(' +
                       QuotedStr(FormatdateTime('dd/mm/yyyy',
                       TDateTime(Values[i].VVariant^))) + ',' +
                       QuotedStr('dd/mm/yyyy') + ')';
    else
      RetVar := RetVar + '??????';
    end;
*)
    RetVar := RetVar + ',';
  end;

  Delete(RetVar,length(RetVar),1);
  RetVar := RetVar + ')';

  Result := RetVar;
end;

function SqlUpdate(Values : array of const; TableName : AnsiString; ColNames : array of AnsiString; WhereClause : AnsiString) : AnsiString;
var
  RetVar,Parm : AnsiString;
  i : integer;
const
  crlf=#10+#13;

begin
  RetVar := 'update ' + TableName + ' set ' + CrLf;

  for i := 0 to Min(High(Values),High(ColNames)) do
  begin
    Parm :=  VarRecToString (values[i],true);
(*
    case Values[i].VType of
      vtInteger,
      vtInt64    : Parm := IntToStr(Values[i].VInteger);
      vtChar     : Parm := QuotedStr(Values[i].VChar);
      vtString   : Parm := QuotedStr(Values[i].VString^);
      vtPChar    : Parm := QuotedStr(Values[i].VPChar);
      vtExtended : Parm := FloatToStr(Values[i].VExtended^);
      vtAnsiString : Parm := QuotedStr(AnsiString(Values[i].VAnsiString));
      // TDateTime - otherwise comes thru as vtExtended
      vtVariant  : Parm := 'to_date(' +
                       QuotedStr(FormatdateTime('dd/mm/yyyy',
                       TDateTime(Values[i].VVariant^))) + ',' +
                       QuotedStr('dd/mm/yyyy') + ')';
     else
      Parm := '??????';
    end;
*)
    RetVar := RetVar + ColNames[i] + '=' + Parm + ',';
  end;

  Delete(RetVar,length(RetVar),1);
  RetVar := RetVar + CrLf + ' where ' + WhereClause;
  if High(Values) < High(ColNames) then
     ShowMessage('SQL Update - Not enough values.');
  if High(Values) > High(ColNames) then
     ShowMessage('SQL Update - Too many values.');

  Result := RetVar;
end;

function SqlInsertStr(TableName : AnsiString; ColNames : array of AnsiString) : AnsiString;
var
  RetVar : AnsiString;
  i : integer;
const
  crlf=#10+#13;

begin
  RetVar := 'insert into ' + TableName + CrLf +
            '(' + ColNames[0];
  for i := 1 to High(ColNames) do
   RetVar := RetVar + ',' + ColNames[i];
  RetVar := RetVar + ')' + CrLf;

  RetVar := RetVar + ' values (';

  for i := 0 to High(ColNames) do
  begin
    RetVar := RetVar + ':'+ColNames[i];
    RetVar := RetVar + ',';
  end;

  Delete(RetVar,length(RetVar),1);
  RetVar := RetVar + ')';
  Result := RetVar;
end;

function SqlUpdateStr (TableName : AnsiString; ColNames : array of AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
var
  RetVar : AnsiString;
  i : integer;

const
  crlf=#10+#13;

begin
  RetVar := 'update ' + TableName + ' set' + CrLf;
  for i := 0 to High(ColNames) do
  begin
    RetVar := RetVar + ColNames[i] + '=:' + ColNames[i] + ',';
  end;
  Delete(RetVar,length(RetVar),1);
  RetVar := RetVar + CrLf + ' where ';
  for i := 0 to High(ColKeyNames) do
  begin
    RetVar := RetVar + ColKeyNames[i] + '=:OLD_' + ColKeyNames[i] + ' and';
  end;
  Delete(RetVar,length(RetVar)-3,4);
  Result := RetVar;
end;

function SqlSelectStr (TableName : AnsiString; ColNames : array of AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
var
  RetVar : AnsiString;
  i : integer;

const
  crlf=#10+#13;

begin
  RetVar := 'select ';
  for i := 0 to High(ColNames) do
  begin
    RetVar := RetVar + ColNames[i] + ',';
  end;
  Delete(RetVar,length(RetVar),1);
  Retvar := Retvar +crlf+' from '+ TableName;
  RetVar := RetVar + CrLf + ' where ';
  for i := 0 to High(ColKeyNames) do
  begin
    RetVar := RetVar + ColKeyNames[i] + '=:' + ColKeyNames[i] + ' and';
  end;
  Delete(RetVar,length(RetVar)-3,4);
  Result := RetVar;
end;

function SqlDeleteStr (TableName : AnsiString; ColKeyNames : array of AnsiString) : AnsiString;
var
  RetVar : AnsiString;
  i : integer;

const
  crlf=#10+#13;

begin
  RetVar := 'delete from ' + TableName + CrLf;
  RetVar := RetVar + CrLf + ' where ';
  for i := 0 to High(ColKeyNames) do
  begin
    RetVar := RetVar + ColKeyNames[i] + '=:OLD_' + ColKeyNames[i] + ' and';
  end;
  Delete(RetVar,length(RetVar)-3,4);
  Result := RetVar;
end;

function IBCreateUniqueKey (const tablename: AnsiString;const fieldName : AnsiString;keysize : integer; AliasDatabaseName : AnsiString; CtnIBSession : TCtnSession;UserRegistry : boolean = true;const RegistrySubKey : AnsiString ='') : AnsiString;
{$ifndef UseSoapOnly}
var
  ADatabase : TCtnFIBDatabase;
  AQuery : TCtnFIBQuery;
  S : AnsiString;
{$endif}

begin
  Result := '';
{$ifndef UseSoapOnly}
  ADatabase := GetFIBDatabase (AliasDatabaseName, CtnIBSession,UserRegistry);
  AQuery := TCtnFIBQuery.Create (nil);
  try
    AQuery.Database := ADatabase;
    AQuery.Transaction := TCtnFIBTransaction.Create (AQuery);
    AQuery.Transaction.DefaultDatabase := AQuery.Database;
    AQuery.Transaction.StartTransaction;
    AQuery.SQL.Text := 'select '+fieldname+' from '+tablename+' where '+Fieldname+'=?'+FieldName;
    repeat
      S := RandomStr (KeySize);
      AQuery.Params[0].AsString := s;
      AQuery.ExecQuery;
      if AQuery.RecordCount <> 0 then
         Result := ''
       else
         Result := S
    until Result <> '';
    AQuery.Close;
    AQuery.Transaction.Commit;
  finally
    AQuery.Free;
  end;
{$endif}
end;

function SoapCreateUniqueKey (const tablename: AnsiString;const fieldName : AnsiString;keysize : integer; AliasDatabaseName : AnsiString) : AnsiString;
var
  Soap : TSoapClientRequest;

begin
  Result := '';
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,AliasDatabaseName);
  try
    Soap.RequestName := stCreateuniquekey;
    Soap.ClearRequest;
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddTag(stfieldname,fieldname);
    Soap.AddTag(stKeysize, IntToStr(keysize));
    Soap.AddAndMimeEncode(stAliasdatabase,AliasDatabaseName);

    Soap.Execute;
    if SOAP.Success then
       begin
         Result := Soap.Values [stResult];
       end;
  finally
    Soap.Free;
  end;
end;

function CreateUniqueKey (UseSoap : boolean; const tablename: String; const fieldName : String; keysize : integer; AliasDatabaseName : String; CtnIBSession : TCtnSession; UserRegistry : boolean = true; const RegistrySubKey : String ='') : String;
begin
  if UseSoap then
     Result := SoapCreateUniqueKey (tablename,fieldName,keysize,AliasDatabaseName)
   else
     Result := IBCreateUniqueKey (tablename,fieldName,keysize,AliasDatabaseName,CtnIBSession,UserRegistry,RegistrySubKey);
end;

function TableNamefromSQL (const select : String) : String;
var
  s,st : AnsiString;
  i,j,k : integer;

begin
  st := AnsiUppercase (select);
  i := pos ('FROM',st);
  j := pos ('WHERE',st);
  if j = 0 then
     k := length(select)
   else
     k := j-i;
  S := copy (select,i+4,k-4);
  Result := s;
//  Result := CtnSysTools.ExtractWord(1,copy(St,i+4,length(st)),[' ']);
end;

function SelectWhereClauseFromSQL  (const select : AnsiString) : AnsiString;
var
  s : AnsiString;
  i,j,k : integer;
  st : AnsiString;

begin
  st := AnsiUppercase (select);
  i := pos ('WHERE',st);
  j := pos ('ORDER',st);
  if j = 0 then
     k := length(select)
   else
     k := j-i;
  S := copy (select,i+5,k-5);
  Result := S;
end;

function CountSelect  (const select : AnsiString) : AnsiString;
var
  s : AnsiString;
  i,j,k : integer;
  st : AnsiString;

begin
  st := AnsiUppercase (select);
  i := pos ('FROM',st);
  j := pos ('ORDER',st);
  if j = 0 then
     k := length(select)
   else
     k := j-i;
  S := copy (select,i,k);
  Result := 'select count(*) '+S;
end;

function FirstRecordSelect (FirstRecord,PacketRecords : integer; const Select : AnsiString) : AnsiString;
var
  i : integer;
  st : AnsiString;

begin
  st := AnsiUppercase (select);
  i := pos ('SELECT',st)+7;
  if PacketRecords = 0 then
     Result := 'select '
   else
     Result := 'select first '+inttostr(PacketRecords)+' ';
  if FirstRecord > 0 then
     Result := Result +' skip '+IntToStr(FirstRecord)+' ';
  Result := Result+copy (select,i,length(select));

end;

{$ifndef UseSoapOnly}
function RecordCountInQuery (FQuery:TFIBQuery) : integer;
var
  QueryCount : TFIBQuery;
  i : integer;

begin
 Result := 0;

 if (FQuery = nil) or (FQuery.Transaction = nil) or
  (not FQuery.Transaction.Active) then Exit;

 QueryCount := TFIBQuery.Create (nil);
 with QueryCount do
 try
   Database := FQuery.Database;
   Transaction := FQuery.Transaction;
   if not Transaction.InTransaction then
      Transaction.StartTransaction;
   SQL.Text := CountSelect(FQuery.SQL.Text);
   if SQL.Text = '' then Exit;
   for i := 0 to Pred(Params.Count) do
    Params[i].Value := FQuery.Params.ByName[Params[i].Name].Value;
   ExecQuery;
   Result:=Fields[0].asInteger
 finally
  QueryCount.Free
 end
end;

function RecordCountInQuery (FQuery:TCtnFIBDataset) : integer;
var
  QueryCount : TCtnFIBQuery;
  i : integer;

begin
 Result := 0;

 if (FQuery = nil) or (FQuery.Transaction = nil) or
  (not FQuery.Transaction.Active) then Exit;

 QueryCount := TCtnFIBQuery.Create (nil);
 with QueryCount do
 try
   Database := FQuery.Database;
   Transaction := FQuery.Transaction;
   if not Transaction.InTransaction then
      Transaction.StartTransaction;
   SQL.Text := CountSelect(FQuery.SelectSQL.Text);
   if SQL.Text = '' then Exit;
   for i := 0 to Pred(Params.Count) do
    Params[i].Value := FQuery.Params.ByName[Params[i].Name].Value;
   ExecQuery;
   Result:=Fields[0].asInteger
 finally
  QueryCount.Free
 end
end;

{$endif}

function ColNamesStr (colnames : array of AnsiString) : AnsiString;
var
  i : integer;

begin
  Result := '';
  for i := 0 to High (colNames) do
    Result := Result + colnames[i]+';';
end;

function SOAPExistRecords (const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
var
  Soap : TSoapClientRequest;

begin
  Result := 0;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stSqlexistrecord;
    Soap.ClearRequest;
    Soap.Encrypt := false;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddAndCompress(stWhereclause,whereclause);
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues,[]));

    Soap.Execute;
    if SOAP.Success then
       begin
         Result :=  StrToInt(Soap.Values [stResult]);
       end;
  finally
    Soap.Free;
  end;
end;

{$ifndef UseSoapOnly}
procedure setValueSQLParam (Param : TCtnFIBXSQLVAR; fldt : TFieldType; const parm : AnsiString);
var
  s : TDateTime;

begin
  case fldt of
    ftdatetime,ftdate,fttime :
      begin
        if StrConsistsOfNumberChars(parm) then
           s := StrToFloat(Parm)
         else
           S := StrToDate(parm);
(*
           try
             S := StrToDate(parm);
             except
          s := StrToFloat(Parm);
        end;
*)
      param.AsDateTime := s;
      end;
    ftBoolean :
      param.AsString := StrToBooleanFT(parm);
    else
      param.AsString := parm;
    end;
end;
{$endif}
function SQLExistRecords (const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  Query : TCtnFIBDataset;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  Query := TCtnFIBDataset.Create (nil);
  try
    CreateQuery (nil,Query,DatabaseName,nil);
    Query.Transaction.Active;
    if WhereClause = '' then
       S := WhereClause
     else
       S := ' where '+WhereClause;
    Query.SelectSQL.Text := 'select count(*) from '+TableName+S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      P := Query.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    Query.Open;
    Result := Query.Fields[0].AsInteger;
    Query.Close;
  finally
    Query.Free;
  end;
{$endif}
end;

function RecordCountInQuery (FQuery:TMemoryDataset) : integer;
var
  i : integer;
  TableName : AnsiString;
  WhereClause : AnsiString;
  ParamType : array of TFieldType;
  paramValues : TConstArray; //array of TVarRec;
  Param : TParam;

begin
  Result := 0;
  if (FQuery = nil) then Exit;
  WhereClause := SelectWhereClauseFromSQL (FQuery.SelectSQL.Text);
  TableName := TableNamefromSQL (FQuery.SelectSQL.Text);
  setLength (paramType,FQuery.sqlParams.Count);
  setLength (paramValues,FQuery.sqlParams.Count);
  try
    for i := 0 to Pred(FQuery.sqlParams.Count) do
    begin
      Param := FQuery.sqlParams.Items[i];
      ParamType[i] := Param.DataType;
      ParamValues[i] := ParamToVarRec (Param);
    end;

    Result := ExistRecords((CtnSysTools.GetServerTypeFromAlias(FQuery.DatabaseAliasName,RegistryKey)='soap'),FQuery.DatabaseAliasName,TableName, WhereClause,ParamType,paramValues);
  finally
    FinalizeConstArray(paramValues);
  end;
end;

function ExistRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
    if UseSOAP then
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crCursorSoap;
{$else}
         Screen.Cursor := crCursorSoap;
{$endif}
         result := SOAPExistRecords (DatabaseName,tableName,whereClause,paramType,ParamValues);
       end
   else
     begin
{$ifdef fmx}
         Application.MainForm.Cursor := crSQLWait;
{$else}
         Screen.Cursor := crSQLWait;
{$endif}
       result := SQLExistRecords (DatabaseName,tableName,whereClause,paramType,ParamValues);
     end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

function SOAPSelectRecordsAsXML (const DatabaseName,SelectClause,SQLParamsXML : AnsiString; Compress,MimeEncode,Encrypt,DataOnly : boolean) : AnsiString;
var
  Soap : TSoapClientRequest;

begin
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stSqlselect;
    Soap.ClearRequest;
    Soap.Compress := compress;
    Soap.MimeEncode := mimeEncode;
    Soap.Encrypt := Encrypt;
    Soap.AddTag(stdataonly,StrBoolean[dataonly]);
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndCompress(stSelectClause,SelectClause);
    Soap.AddAndCompress(stSqlparams,SQLParamsXML);

    Soap.Execute;
    if SOAP.Success then
       begin
         if StrToBoolean(Soap.Values [stSelectResult]) then
            Result := DecompressString (Compress,MimeEncode,Soap.Values [stResult],Encrypt);
       end;
  finally
    Soap.Free;
  end;
end;

function SQLSelectRecordsAsXML (const DatabaseName,SelectClause : AnsiString;paramType : array of TFieldType; ParamValues : array of const; Compress,MimeEncode,Encrypt,Dataonly : boolean) : AnsiString;
begin
end;

function SelectRecordsAsXML (UseSoap : boolean; const DatabaseName,SelectClause,SQLParamsXML : AnsiString; Compress,MimeEncode,Encrypt,DataOnly : boolean) : AnsiString; overload;
begin
  if UseSOAP then
     Result := SOAPSelectRecordsAsXML (DatabaseName,SelectClause,SQLParamsXML,Compress,MimeEncode,Encrypt,DataOnly);
end;

function SelectRecordsAsXML (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString;colnames : array of AnsiString; paramType : array of TFieldType; ParamValues : array of const;Compress,MimeEncode,Encrypt,DataOnly : boolean) : AnsiString;
var
  SelectClause : AnsiString;
  i : integer;

begin
  SelectClause := 'select from '+TableName+' ';
  for i := 0 to High(colNames) do
  begin
    selectClause := selectClause + colnames[i];
    if i <> High(colNames) then
       selectClause := selectClause + ',';
  end;
  if WhereClause <> '' then
     begin
       if pos ('WHERE',UpperCase (WhereClause)) = 0 then
          selectClause := SelectClause +' where '+WhereClause
        else
          selectClause := ' '+WhereClause;
     end;

  if UseSOAP then
     Result := SOAPSelectRecordsAsXML (DatabaseName,SelectClause,GetSQLParamsAsXML (paramType,ParamValues,[]),Compress,MimeEncode,Encrypt,DataOnly)
   else
     Result := SQLSelectRecordsAsXML (DatabaseName,SelectClause,paramType,ParamValues,Compress,MimeEncode,Encrypt,Dataonly);
end;

function SOAPDeleteRecords (const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
var
  Soap : TSoapClientRequest;

begin
  Result := 0;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stsqldelete;
    Soap.ClearRequest;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddAndCompress(stWhereclause,whereclause);
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues,[]));

    Soap.Execute;
    if SOAP.Success then
       begin
//         Result := Soap.Values ['result'];
       end;
  finally
    Soap.Free;
  end;
end;

function SQLDeleteRecords (const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  Query : TCtnFIBQuery;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  Query := TCtnFIBQuery.Create (nil);
  try
    CreateQuery (nil,Query,DatabaseName,nil);
    Query.Transaction.Active := true;
    if WhereClause = '' then
       S := WhereClause
     else
       S := ' where '+WhereClause;
    Query.SQL.Text := 'delete from '+TableName+S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      P := Query.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    Query.ExecQuery;
    Query.Transaction.Commit;
  finally
    Query.Free;
  end;
{$endif}
end;

function DeleteRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; paramType : array of TFieldType; ParamValues : array of const) : integer;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
    if UseSoap then
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crCursorSoap;
{$else}
         Screen.Cursor := crCursorSoap;
{$endif}
         result := SOAPDeleteRecords (DatabaseName,tableName,whereClause,paramType,ParamValues);
       end
     else
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crSQLWait;
{$else}
         Screen.Cursor := crSQLWait;
{$endif}
         result := SQLDeleteRecords (DatabaseName,tableName,whereClause,paramType,ParamValues);
       end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

function SOAPUpdateRecords (const DatabaseName,tableName,whereClause : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  Soap : TSoapClientRequest;

begin
  Result := 0;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stsqlupdate;
    Soap.ClearRequest;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddAndCompress(stwhereClause,whereclause);
    Soap.AddAndCompress (stcolnames,ColNamesStr(colnames));
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues,[]));

    Soap.Execute;
    if SOAP.Success then
       begin
//         Result := Soap.Values ['result'];
       end;
  finally
    Soap.Free;
  end;
end;

function SQLUpdateRecords (const DatabaseName,tableName,whereClause : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  Query : TCtnFIBQuery;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  Query := TCtnFIBQuery.Create (nil);
  try
    CreateQuery (nil,Query,DatabaseName,nil);
    Query.Transaction.Active := true;
    s := 'update '+tablename+' set ';
    for i := 0 to High(colNames) do
    begin
      s := s + colnames[i]+'=:'+colNames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;

    if WhereClause <> '' then
       S := S+' where '+WhereClause;

    Query.SQL.Text := S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      P := Query.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    Query.ExecQuery;
    Query.Transaction.Commit;
  finally
    Query.Free;
  end;
{$endif}
end;

function UpdateRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
    if UseSOAP then
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crCursorSoap;
{$else}
         Screen.Cursor := crCursorSoap;
{$endif}
         Result := SOAPUpdateRecords (DatabaseName,tableName,whereClause,colnames,paramType,paramValues);
       end
     else
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crSQLWait;
{$else}
         Screen.Cursor := crSQLWait;
{$endif}
         Result := SQLUpdateRecords (DatabaseName,tableName,whereClause,colnames,paramType,paramValues);
       end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

function SQLInsertRecords (const DatabaseName,tableName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  Query : TCtnFIBQuery;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  Query := TCtnFIBQuery.Create (nil);
  try
    CreateQuery (nil,Query,DatabaseName,nil);
    Query.Transaction.Active := true;
    s := 'insert into '+tablename+' (';
    for i := 0 to High(colNames) do
    begin
      s := s + colnames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;
    s := s+ ') values (';
    for i := 0 to High(colNames) do
    begin
      s := s + ':'+colNames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;
    s := s+ ')';

    Query.SQL.Text := S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      P := Query.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    Query.ExecQuery;
    Query.Transaction.Commit;
  finally
    Query.Free;
  end;
{$endif}
end;

function SOAPInsertRecords (const DatabaseName,tableName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  Soap : TSoapClientRequest;

begin
  Result := 0;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stSqlinsert;
    Soap.ClearRequest;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stTablename,tablename);
    Soap.AddAndCompress (stColnames,ColNamesStr(colnames));
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues,[]));

    Soap.Execute;
    if SOAP.Success then
       begin
//         Result := Soap.Values ['result'];
       end;
  finally
    Soap.Free;
  end;
end;

function InsertRecords (UseSoap : boolean; const DatabaseName,tableName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
    if UseSoap then
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crCursorSoap;
{$else}
         Screen.Cursor := crCursorSoap;
{$endif}
         Result := SOAPInsertRecords (DatabaseName,TableName,colNames,paramType,paramValues);
       end
     else
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crSQLWait;
{$else}
         Screen.Cursor := crSQLWait;
{$endif}
         Result := SQLInsertRecords (DatabaseName,TableName,colNames,paramType,paramValues);
       end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

function SQLExecuteStoredProc (const DatabaseName,storedProcName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  Query : TCtnFIBQuery;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  Query := TCtnFIBQuery.Create (nil);
  try
    CreateQuery (nil,Query,DatabaseName,nil);
    Query.Transaction.Active := true;
    s := 'execute procedure '+storedprocname;
    if High(colNames) > 0 then
       S := S+' (';
    for i := 0 to High(colNames) do
    begin
      s := s + ':'+colnames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;
    if High(colNames) > 0 then
       S := S+' )';

    Query.SQL.Text := S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (paramValues[i],false);
      P := Query.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    Query.ExecQuery;
    Query.Transaction.Commit;
  finally
    Query.Free;
  end;
{$endif}
end;

function SOAPExecuteStoredProc (const DatabaseName,storedProcName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  Soap : TSoapClientRequest;

begin
  Result := 0;
  Soap := TSoapClientRequest.CreateAndLoadSettings (nil,DatabaseName);
  try
    Soap.RequestName := stSqlExecStoredProc;
    Soap.ClearRequest;
    Soap.AddAndMimeEncode(stAliasdatabase,DatabaseName);
    Soap.AddAndMimeEncode(stStoredProcname,StoredProcname);
    Soap.AddAndCompress (stColnames,ColNamesStr(colnames));
    Soap.AddAndCompress(stSqlparams,GetSQLParamsAsXML (paramType,ParamValues,[]));

    Soap.Execute;
    if SOAP.Success then
       begin
//         Result := Soap.Values ['result'];
       end;
  finally
    Soap.Free;
  end;
end;

function ExecuteStoredProc (UseSoap : boolean; const DatabaseName,storedProcName : AnsiString; colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
var
  SaveCursor: TCursor;

begin
{$ifdef fmx}
  SaveCursor := Application.MainForm.Cursor;
{$else}
  SaveCursor := Screen.Cursor;
{$endif}
  try
    if UseSoap then
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crCursorSoap;
{$else}
         Screen.Cursor := crCursorSoap;
{$endif}
         Result := SOAPExecuteStoredProc (DatabaseName,storedProcName,colnames,paramType,paramValues);
       end
     else
       begin
{$ifdef fmx}
         Application.MainForm.Cursor := crSQLWait;
{$else}
         Screen.Cursor := crSQLWait;
{$endif}
         Result := SQLExecuteStoredProc (DatabaseName,storedProcName,colnames,paramType,paramValues);
       end;
  finally
{$ifdef fmx}
    Application.MainForm.Cursor := SaveCursor;
{$else}
    Screen.Cursor := SaveCursor;
{$endif}
  end;
end;

function CopyRecords (UseSoap : boolean; const SourceDatabaseName,DestDatabaseName,DesttableName : AnsiString;
                      const SourceSelectClause : AnsiString;
                      colnames : array of AnsiString; paramType : array of TFieldType; paramValues : array of const) : integer;
{$ifndef UseSoapOnly}
var
  SourceQuery : TCtnFIBQuery;
  DestQuery : TCtnFIBQuery;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  i : integer;
  parm : AnsiString;
  s : AnsiString;
{$endif}

begin
  Result := 0;
{$ifndef UseSoapOnly}
  if High(paramType) <> High(paramValues) then exit;
  DestQuery := TCtnFIBQuery.Create (nil);
  SourceQuery := TCtnFIBQuery.Create (nil);
  try
    CreateQuery (nil,SourceQuery,SourceDatabaseName,nil);
    CreateQuery (nil,DestQuery,DestDatabaseName,nil);
    SourceQuery.Transaction.Active := true;
    DestQuery.Transaction.Active := true;
    s := 'insert into '+Desttablename+' (';
    for i := 0 to High(colNames) do
    begin
      s := s + colnames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;
    s := s+ ') values (';
    for i := 0 to High(colNames) do
    begin
      s := s + colNames[i];
      if i <> High(colNames) then
         s := s + ',';
    end;
    s := s+ ')';

    DestQuery.SQL.Text := S;
    for i := 0 to High(paramType) do
    begin
      fldt := paramType[i];
      Parm := VarRecToString (Paramvalues[i],false);
      P := DestQuery.Params[i];
      setValueSQLParam(p,fldt,parm);
    end;
    DestQuery.ExecQuery;
  finally
    DestQuery.Free;
  end;
{$endif}
end;

procedure SetSQLParamsAsXML (SQLParams : TParams; const value : AnsiString);
var
  i : integer;
  p : TParam;
  fldt : TFieldType;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  XMLListe : TDomNodeList;
  Node : TDomNode;
  paramName : AnsiString;
  paramType : AnsiString;
  fs : TFormatSettings;

begin
  SQLParams.Clear;
  GetLocaleFormatSettings(GetThreadLocale,fs);
  fs.decimalseparator := '.';
  XMLparser := TxmlToDomParser.Create(nil);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + value,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlversion+value,'','',nil) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + value,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
    XMLliste := GetListeFromTagName(XMLdocument, stparams);
    for i := 0 to XMLListe.length-1 do
    begin
      Node := XMLliste.item(i);
      paramName := NodeToAttributeValue(Node,stName);
      paramtype := NodeToAttributeValue(Node,stdatatype);
      fldt := TFieldType(StringToOrd (TypeInfo(TFieldType),paramType));
      p := SQLParams.CreateParam (fldt,paramname,ptUnknown);
      case p.datatype of
        ftdatetime,ftdate,fttime :
          try
            p.AsDateTime := StrToDate(MimedecodeString(Node.textContent));
          except
            p.AsDateTime := 0;
          end;
        ftFloat :
          try
            p.AsFloat := StrToFloat (MimedecodeString(Node.textContent),fs);
          except
            p.AsFloat := 0;
          end;
      else
        p.AsString := MimedecodeString(Node.textContent);
      end;
    end;

  finally
    XMLdocument.Free;
    XMLParser.Free;
  end;
end;

function GetSQLParamsAsXML (SQLParams : TParams) : AnsiString;
var
  i : integer;
  p : TParam;
//  DecimalSeparatorTmp: char;
  fs : TFormatSettings;
  s : AnsiString;

begin
//  decimalSeparatorTmp := decimalseparator;
//  decimalseparator := '.';
  GetLocaleFormatSettings(GetThreadLocale,fs);
  fs.decimalseparator := '.';
  try
    Result := BeginTag(stParams);
    for i := 0 to SQLParams.Count - 1 do
    begin
      P := SQLParams.Items [i];
      case p.DataType of
        ftFloat :
          s := FloatToStr (p.AsFloat,fs);
        else
          S := P.AsString;
      end;
      Result := Result + Begintag(stparam+' '+ stName+'="'+P.Name+'" '+stdatatype+'="'+
      OrdToString (TypeInfo(TFieldType), ord(P.DataType))+
      '"')+MimeEncodeString(s)+EndTag(stparam);
    end;
    Result := Result+EndTag(stParams);
  finally
//    decimalSeparator := decimalseparatorTmp;
  end;
end;

function GetSQLParamsAsXML (paramType : array of TFieldType; ParamValues : array of const;paramNames : array of AnsiString) : AnsiString;
var
  i : integer;
  parm : AnsiString;
  fldt : TFieldType;
  v : TVarRec;
  addParamName : boolean;

begin
  Result := beginTag(stParams);
  try
    if high(paramtype) <> high(paramValues) then
       exit;
    addParamName := (high(paramNames) = high(paramtype));

    for i:= 0 to high(ParamType) do
    begin
      fldt := paramType[i];
      v := Paramvalues[i];
      Parm := VarRecToString (v,false);
      Result := Result + '<'+stParam+' ';
      if addParamName then
         Result := Result +stName+'="'+paramNames[i]+'" ';
      Result := Result+stDatatype+'="'+
                OrdToString (TypeInfo(TFieldType), ord(fldt))+
    '">'+MimeEncodeString(Parm)+EndTag(stParam);
    end;
  finally
    Result := Result +EndTag(stParams);
  end;
end;

{$ifndef UseSoapOnly}
procedure SetparamsAsXML (params :TCtnFIBXSQLDA; const xml : AnsiString);
var
  i : integer;
  p : TCtnFIBXSQLVAR;
  fldt : TFieldType;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  XMLListe : TDomNodeList;
  Node : TDomNode;
  paramName : AnsiString;
  paramType : AnsiString;
  d : TDateTime;
  s : AnsiString;
  fs : TFormatSettings;

begin
  GetLocaleFormatSettings(GetThreadLocale,fs);
  fs.decimalseparator := '.';
//  fs.ThousandSeparator:=' ';
  XMLparser := TxmlToDomParser.Create(nil);
  try
    s := MimeEncodeString(xml);
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + TagStr(stSqlparams,(xml)),'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlversion+TagStr(stSqlparams,(xml)),'','',nil) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + TagStr(stSqlparams,(xml)),'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}

    XMLliste := GetListeFromTagName(XMLdocument, stParam);
    for i := 0 to XMLListe.length-1 do
    begin
      Node := XMLliste.item(i);
      paramName := NodeToAttributeValue(Node,stName);
      paramtype := NodeToAttributeValue(Node,stDatatype);
      fldt := TFieldType(StringToOrd (TypeInfo(TFieldType),paramType));
      if paramName <> '' then
         P := Params.ByName [paramName]
       else
         P := Params [i];

      if P <> nil then
         case fldt of
           ftboolean :
             P.AsString := StrToBooleanFT (MimedecodeString(Node.textContent));
           ftinteger : p.AsInteger := StrToInt(MimedecodeString(Node.textContent));
           ftSmallInt,ftWord : P.AsShort := StrToInt(MimedecodeString(Node.textContent));
           ftFloat :
             begin
               if trim(Node.textContent) = '' then
                  p.AsFloat := 0
                else
                  try
                    p.AsFloat := StrToFloat(Trim(MimeDecodeString(Node.textContent)),fs);
                  except
                    p.AsFloat := 0;
                  end;
             end;
           ftdatetime,ftdate,fttime :
             begin
               try
                 d := StrToDate(MimedecodeString(Node.textContent),fs);
               except
                 d := -1;
               end;
               if d = -1 then
                  try
                    d := StrToFloat(MimedecodeString(Node.textContent),fs);
                  except
                    d := 0;
                  end;
               p.AsDateTime := d;
             end;
           ftBlob :
             begin
               if trim(Node.textContent) = '' then
                  p.AsString := ''
                else
                  p.AsString := MimeDecodeString(Node.textContent);
             end;
           else
             begin
               if trim(Node.textContent) = '' then
                  p.AsString := ''
                else
               p.AsString := Trim(MimeDecodeString(Node.textContent));
             end;
         end;
    end;
  finally
    XMLParser.Free;
  end;
end;
{$endif}


initialization
  CodeRegion := '';
  InternalDBAutoInc := nil;
  isComDll := false;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
{$ifdef UseGnuGetText}
  TP_GlobalIgnoreClass(TpFIBDatabase);
  TP_GlobalIgnoreClass(TpFIBDataset);
  TP_GlobalIgnoreClass(TFIBDataset);
{$endif}
{$endif}
{$endif}
  RegisterClasses ([TInternalDBAutoInc,TDBAutoInc]);
finalization
end.

interface
// Function prototypes
// ---------------------------------------------------------------------------
implementation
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

