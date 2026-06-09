{ 27/03/2018 18:21:48 (GMT+2:00) > [herve.escriou] checked in   }
{   PROJET : Objets containers
    unité HeCtnModelFibPlus.pas
    Mise à jour le 15/08/2010
    Copyright (c) 85,2015 Hervé Escriou,  Ver 6.0   }
unit HeCtnModelFibPlus;

interface

uses
  classes,Db,CtnDbTools,HeCtnModel,HeCtnSession;

type
  TCtnModelFibPlus = class (TCtnModel)
  protected
    function GetActive : boolean; override;
    procedure setActive (value : boolean); override;
    function GetMastersource : TDataSource; override;
    procedure setMastersource (value : TDataSource); override;
    function GetDatabase : TComponent; override;
    procedure setDatabase (value : TComponent); override;
    function GetTransaction : TComponent; override;
    procedure setTransaction (value : TComponent); override;
    function GetDefaultTransaction : TComponent; override;
    procedure setDefaultTransaction (value : TComponent); override;
    function GetTransactionActive : boolean; override;
    procedure setTransactionActive (value : boolean); override;
    function GetParamsCount : integer; override;
    procedure setParamsCount (value : integer); override;
    function GetParamsName (index : integer) : string; override;
  public
    function DatabaseConnected : boolean; override;
    function SelectSQL : TStrings; override;
    function InsertSQL : TStrings; override;
    function DeleteSQL : TStrings; override;
    function UpdateSQL : TStrings; override;
    procedure ApplyUpdates; override;
    function RecordCount : LongInt; override;
    procedure AddParam (const FieldName: string; Idx: Integer); override;
    procedure CreateDataset (ADatabaseName : String; CtnSession : TCtnSession;UserRegistry : boolean=true); override;
    procedure CreateStoredProc (ADatabaseName : string; AStoredProcName : string; CtnSession : TCtnSession; UserRegistry : boolean=true); override;
    procedure CreateSQLDefaultParams; override;
    function isDataset : Boolean; override;
    function isStoredProc : Boolean; override;
    function isDatasetQuery : Boolean; override;
    function haveDatabase : Boolean; override;
    procedure ExecProc; override;
    function CommitObject : boolean; override;
    function StartTransactionObject : boolean; override;
    function RollBackObject : boolean; override;
    function CommitRetainingObject : boolean; override;
    function GetCurrentTransaction : TComponent; override;
    procedure TransactionCommit; override;
    procedure setParams (value : string); override;
    procedure ResetTransaction; override;
    function CreateNewTransaction : TComponent; override;
    procedure TransfertToParams(ADataset : TDataset; aCtnDetail : TObject); override;
    procedure TransfertFromParams; override;
    procedure GetValueFromParam (Attribute : TObject; AParam : TObject); override;
    procedure PutValueToParam (Attribute : TObject; AParam : TObject); overload; override;
    procedure PutValueToParam (Attribute : TObject; AParamIndex : integer); overload; override;
 end;

implementation

uses
  System.SysUtils,StrUtil,HeCtn,
  FIBDatabase, FIBQuery, FIB,FIBDataset,pFIBDataset,pFIBdatabase,
  CtnFibDB;

{ TCtnModelFibPlus }


procedure TCtnModelFibPlus.AddParam(const FieldName: string; Idx: Integer);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
  with TCtnFIBDataset(Dataset).Params do
    AddName(FieldName,idx);
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.ApplyUpdates;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBDataset) then
     TCtnFIBDataset(Dataset).ApplyUpdates;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.RollBackObject : boolean;
var
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Tr : TCtnCustomFIBTransaction;
  o : TCustomCtnObject;
{$endif}
{$endif}
 CloseTr : boolean;

begin
  Result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if isDataset then
     try
       o := TCustomCtnObject(owner);
       Tr := o.GetTransaction as TCtnCustomFIBTransaction;
       if o.CtnSession <> nil then
          CloseTr := (o.CtnSession.Owner = o)
       else
          CloseTr := (Tr.Owner = self);

       if CloseTr then
          if Tr.inTransaction then
             Tr.RollBack;
     except
       Result := false;
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.CommitObject: boolean;
var
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Tr : TCtnCustomFIBTransaction;
  o : TCustomCtnObject;
{$endif}
{$endif}
 CloseTr : boolean;

begin
  Result := false;
  CloseTr := false;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if isDataset then
     begin
       o := TCustomCtnObject(owner);
       Tr := o.GetTransaction as TCtnCustomFIBTransaction;
       try
         if o.CtnSession <> nil then
            begin
              CloseTr := (o.CtnSession.Owner = o) or (o.CtnSession.Owner = nil);
            end
         else
            CloseTr := (Tr.Owner = self);

         if CloseTr then
            begin
              if Tr.inTransaction then
                 begin
                   if isStoredProc then
                      Tr.Commit
                    else
                      Tr.CommitRetaining;
                   Result := true;
                 end;
            end
          else
            begin
              if Tr.inTransaction then
                 begin
//                 Tr.CommitRetaining;
//                 Tr.Active := true;
                 end;
            end;
       except
         Tr.Active := false;
       end;
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.CommitRetainingObject: boolean;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
var
  Tr : TCtnCustomFIBTransaction;
  o : TCustomCtnObject;
{$endif}
{$endif}
begin
  Result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not DatabaseConnected then Exit;
  if isDataset then
     try
       o := TCustomCtnObject(owner);
       Tr := o.GetTransaction as TCtnCustomFIBTransaction;
       if Tr.inTransaction then
         begin
           Tr.CommitRetaining;
         end;
     except
       Result := false;
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.StartTransactionObject : boolean;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
var
  Tr : TCtnCustomFIBTransaction;
  o : TCustomCtnObject;
{$endif}
{$endif}

begin
  Result := true;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not DatabaseConnected then Exit;
  if isDataset then
     try
       o := TCustomCtnObject(owner);
       Tr := o.GetTransaction as TCtnCustomFIBTransaction;
       if not Tr.inTransaction then
         begin
           Tr.Active := true;
         end;
     except
       Result := false;
     end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.TransactionCommit;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
var
  Tr : TCtnCustomFIBTransaction;
{$endif}
{$endif}

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not DatabaseConnected then Exit;
  Tr := GetCurrentTransaction as TCtnCustomFIBTransaction;
  if tr.Active and Tr.InTransaction then
     Tr.Commit;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.TransfertFromParams;
var
  I : integer;
  Att : TAttribute;
  o : TCustomCtnObject;

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  o := TCustomCtnObject(owner);
  if isStoredProc then
     with Dataset as TCtnFIBStoredProc do
     for I := 0 to Params.Count-1 do
     begin
       Att := o.Attributes.ItemByName (Params[i].Name);
       if Assigned (Att) then
          with Att do
           try
//             if Params[i].ParamType in [ptOutput, ptInputOutput] then
                GetValueFromParam (o.attributes,Params [i]);
           except
           end;
     end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.TransfertToParams(ADataset: TDataset; aCtnDetail : TObject);
var
  I : integer;
  Att : TAttribute;
  o : TCustomCtnObject;

begin
  if ADataset = nil then exit;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  o := TCustomCtnObject(aCtnDetail);
  if ADataset is TpFIBDataset then
     with ADataset as TpFIBDataset do
     for I := 0 to Params.Count-1 do
     begin
       Att := o.Attributes.ItemByName (Params[i].Name);
       if Assigned (Att) then
          with Att do
           try
             PutValueToParam (o.Attributes,Params [i]);
           except
           end;
     end
   else
  if ADataset is TCtnFIBDataset then
     with ADataset as TCtnFIBDataset do
     for I := 0 to Params.Count-1 do
     begin
       Att := o.Attributes.ItemByName (Params[i].Name);
       if Assigned (Att) then
          with Att do
           try
             PutValueToParam (o.Attributes,Params [i]);
           except
           end;
     end
   else
  if ADataset is TCtnFIBStoredProc then
     with ADataset as TCtnFIBStoredProc do
     for I := 0 to Params.Count-1 do
     begin
       Att := o.Attributes.ItemByName (Params[i].Name);
       if Assigned (Att) then
          with Att do
           try
//             if Params[i].ParamType in [ptInput, ptInputOutput] then
                PutValueToParam (o.Attributes,Params [i]);
           except
           end;
     end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.ResetTransaction;
{$ifndef UseSoapOnly}
var
  Tr : TCtnCustomFIBTransaction;
{$endif}

begin
{$ifndef UseSoapOnly}
  if not DatabaseConnected then Exit;
  tr := GetCurrentTransaction as TCtnCustomFIBTransaction;
  if tr = nil then exit;
  if tr.Owner <> self then
     begin
       if Tr <> nil then
          begin
            if tr.intransaction then
               tr.Commit;
               Tr.Free;
          end;
     end;
{$endif}
end;

procedure TCtnModelFibPlus.CreateDataset (ADatabaseName : String; CtnSession : TCtnSession;UserRegistry : boolean=true);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if CtnSession <> nil then
     Dataset := CtnSession.CreateQuery (self,Dataset,ADatabaseName)
    else
     Dataset := CtnDbTools.CreateQuery (self,Dataset,ADatabaseName,CtnSession,UserRegistry);
{$endif}
{$endif}
end;

function TCtnModelFibPlus.CreateNewTransaction: TComponent;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Result := TCtnFIBTransaction.Create (self);
  TCtnFIBTransaction(Result).DefaultDatabase := TCtnFIBCustomDataset(Dataset).Database;
  Transaction := Result;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.CreateStoredProc(ADatabaseName, AStoredProcName: string; CtnSession: TCtnSession; UserRegistry: boolean);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if CtnSession = nil then
     Dataset:= CtnDbTools.CreateStoredProc (self,dataset,ADatabaseName,AStoredProcName,CtnSession,UserRegistry)
   else
     begin
       Dataset := CtnSession.CreateStoredProc (self,Dataset,ADatabaseName,AStoredProcName);
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.DatabaseConnected: boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Result := haveDatabase;
  if Result then
     begin
       if Dataset is TCtnFIBCustomDataset then
          Result := (Dataset as TCtnFIBCustomDataset).Database.Connected;
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.DeleteSQL: TStrings;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBDataset) then
     Result := TCtnFIBDataset (Dataset).DeleteSQL;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.ExecProc;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Dataset is TCtnFIBStoredProc then
     TCtnFIBStoredProc(Dataset).ExecProc;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetActive: boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Dataset is TCtnFIBStoredProc then
     Result := true
   else
     Result := inherited;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetCurrentTransaction : TComponent;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
var
  Tr : TCtnCustomFIBTransaction;
  o : TCustomCtnObject;
{$endif}
{$endif}
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  o := TCustomCtnObject(owner);
  Result := o.GetMasterObject.InternalGetTransaction;
       if isDataset then
          begin

            if not haveDatabase then
               if o.CtnSession <> nil then
                  begin
                    Database := o.GetMasterObject.GetDatasetDatabase;
                    if not haveDatabase then
                       o.CtnSession.ConnectQuery(Dataset,o.AliasDatabase,true);
                  end;

            if (Transaction <> nil) then
               if (TCtnFIBCustomDataset (Dataset).Transaction.DefaultDatabase = nil) or
                  (TCtnFIBCustomDataset (Dataset).Transaction.DefaultDatabase <> TCtnFIBDatabase (Database)) then
                  begin
                    TCtnFIBCustomDataset (Dataset).Transaction.DefaultDatabase := TCtnFIBDatabase (Database);
                  end;

            if (Transaction <> Result) then
               begin
                 Tr := Transaction as TCtnCustomFIBTransaction;
                 Transaction := Result;
                 if TCtnFIBTransaction(Result).DefaultDatabase = nil then
                    begin
                      TCtnFIBTransaction(Result).DefaultDatabase := TCtnFIBDatabase (Database);
                    end;
{$ifdef UseFib}
                 if Tr <> nil then
                    if Tr.DatasetCount = 0 then
{$else}
                       begin
                         Tr.Free;
                         tr := nil;
                       end;
{$endif}
               end;
          end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetDatabase: TComponent;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Dataset is TCtnFIBCustomDataset then
     Result := (Dataset as TCtnFIBCustomDataset).Database;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetDefaultTransaction: TComponent;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (haveDatabase) then
     Result :=  TCtnFIBCustomDataset (Dataset).Database.DefaultTransaction;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetMastersource: TDataSource;
var
  fds : TDataSource;

begin
  fds := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   Result := nil;
   if Dataset = nil then Exit;

   if Dataset is TCtnFIBDataset then
      fds :=(TCtnFIBDataset (Dataset).Datasource);

  if fds = nil then
     begin
       FDs := TDatasource.Create (self);
       FDs.Dataset := Dataset;
     end;
   if Dataset is TCtnFIBDataset then
      Result :=(TCtnFIBDataset (Dataset).Datasource);
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetParamsCount: integer;
begin
  result := 0;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBCustomDataset) then
     Result := TCtnFIBCustomDataset (Dataset).Params.Count;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetParamsName(index: integer): string;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBCustomDataset) then
     Result := TCtnFIBCustomDataset (Dataset).Params[index].name;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetTransaction: TComponent;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Dataset is TCtnFIBCustomDataset then
     Result := (Dataset as TCtnFIBCustomDataset).Transaction;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.GetTransactionActive : boolean;
begin
  result := false;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if isDataset then
     begin
       Result := TCtnCustomFIBTransaction(GetCurrentTransaction).Active;
     end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.GetValueFromParam(Attribute, AParam: TObject);
begin
  try
   if AParam is TParam then
   with Attribute as TAttribute do
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      AsString := TParam (AParam).AsString;
    fldRBoolean :
      AsBoolean := TParam (AParam).AsBoolean;
    fldRWord :
      AsInteger := TParam (AParam).AsWord;
    fldRInteger:
      AsInteger := TParam (AParam).AsInteger;
    fldRColor,
    fldRAutoInc,
    fldRLongint :
      AsLongint := TParam (AParam).AsInteger;
    fldRLargeint :
      AsLargeint := TParam (AParam).value;
    fldRDouble :
      AsFloat := TParam (AParam).AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      AsString := TParam (AParam).AsString;
  end;
  except
  end;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  try
   if AParam is TCtnFIBXSQLVAR then
   with Attribute as TAttribute do
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      AsString := TCtnFIBXSQLVAR (AParam).AsString;
    fldRBoolean :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRWord :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRInteger :
      AsInteger := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRColor,
    fldRLongint,
    fldRAutoInc :
      AsLongint := TCtnFIBXSQLVAR (AParam).AsInteger;
    fldRLargeInt :
      AsLargeint := TCtnFIBXSQLVAR (AParam).AsInt64;
    fldRDouble :
      AsFloat := TCtnFIBXSQLVAR (AParam).AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      AsString := TCtnFIBXSQLVAR (AParam).AsString;
  end;
  except
  end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.PutValueToParam(Attribute: TObject;  AParamIndex: integer);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBCustomDataset) then
     PutValueToParam(Attribute, TCtnFIBCustomDataset (Dataset).Params[aParamIndex]);
{$endif}
{$endif}

end;


procedure TCtnModelFibPlus.PutValueToParam(Attribute, AParam: TObject);
begin
  if AParam is TParam then
  try
   with Attribute as TAttribute do
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      TParam (AParam).AsString := AsString;
    fldRBoolean :
      TParam (AParam).AsBoolean := AsBoolean;
    fldRWord :
      TParam (AParam).AsInteger := AsWord;
    fldRInteger:
      TParam (AParam).AsInteger := AsInteger;
    fldRColor,
    fldRLongint :
      TParam (AParam).AsInteger := AsLongint;
    fldRLargeint :
      TParam (AParam).value := AsLargeint;
    fldRAutoInc :
      begin
        TParam (AParam).AsInteger := AsLongint;
      end;
    fldRDouble :
      TParam (AParam).AsFloat := AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      TParam (AParam).AsString := AsString;
  end;
  except
  end
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  else
  if AParam is TCtnFIBXSQLVAR then
  try
   with Attribute as TAttribute do
   case RealType of
    fldRString,fldRFileName,fldRMultiDictio :
      TCtnFIBXSQLVAR(AParam).AsString := AsString;
    fldRBoolean :
      TCtnFIBXSQLVAR(AParam).AsShort := AsInteger;
    fldRWord :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsWord;
    fldRInteger :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsInteger;
    fldRColor,
    fldRLongint :
      TCtnFIBXSQLVAR(AParam).AsInteger := AsLongint;
    fldRLargeint :
      TCtnFIBXSQLVAR(AParam).AsInt64 := AsLargeint;
    fldRAutoInc :
      begin
        TCtnFIBXSQLVAR(AParam).AsInteger := AsLongint;
      end;
    fldRDouble :
      TCtnFIBXSQLVAR(AParam).AsFloat := AsFloat;
    fldRDate,
    fldRTime,
    fldRDateTime :
      TCtnFIBXSQLVAR(AParam).AsDatetime := AsDateTime;
  end;
  except
  end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.haveDatabase: Boolean;
begin
  result := false;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBCustomDataset) then
     Result := TCtnFIBCustomDataset (Dataset).Database <> nil;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.InsertSQL: TStrings;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBDataset) then
     Result := TCtnFIBDataset (Dataset).InsertSQL;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.isDataset: Boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Result := (dataset is TCtnFIBCustomDataset);
{$endif}
{$endif}
end;

function TCtnModelFibPlus.isDatasetQuery: Boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Result := (dataset is TCtnFIBDataset);
{$endif}
{$endif}
end;

function TCtnModelFibPlus.isStoredProc: Boolean;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  Result := (dataset is  TCtnFIBStoredProc);
{$endif}
{$endif}
end;

function TCtnModelFibPlus.RecordCount: LongInt;
begin
  Result := dataset.RecordCount;
end;

function TCtnModelFibPlus.SelectSQL: TStrings;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBDataset) then
     Result := TCtnFIBDataset (Dataset).SelectSQL;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setActive(value: boolean);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if Dataset is TCtnFIBStoredProc then
   else
     inherited setActive (value);
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setDatabase(value: TComponent);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   if (Dataset is TCtnFIBCustomDataset) and (value is tCtnfIbDatabase) then
      TCtnFIBCustomDataset (Dataset).Database := tCtnFibDatabase(value);
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setDefaultTransaction(value: TComponent);
begin
end;

procedure TCtnModelFibPlus.setMastersource(value: TDataSource);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   if Dataset is TCtnFIBCustomDataset then
      TCtnFIBCustomDataset (Dataset).Datasource := value;

{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setParams(value: string);
var
  l : TStringList;
  i : Integer;
  s : string;

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   if not (Dataset is TCtnFIBCustomDataset) then Exit;
  l := TStringList.Create;
  try
    l.Delimiter := ';';
    l.DelimitedText := value;
    s := l.Values['bufferchunks'];
    if s <> '' then
       begin
         TCtnFIBCustomDataset (Dataset).BufferChunks := StrToInt(s);
         TCtnFIBCustomDataset (Dataset).CacheModelOptions.BufferChunks := StrToInt(s);
       end;
    s := l.Values['unidirectional'];
    if LowerCase(s) = 'true' then
       TCtnFIBCustomDataset (Dataset).UniDirectional := true
     else
       TCtnFIBCustomDataset (Dataset).UniDirectional := False;
    s := l.Values['cachedupdates'];
    if LowerCase(s) = 'true' then
       TCtnFIBCustomDataset (Dataset).CachedUpdates := True
     else
       begin
         TCtnFIBCustomDataset (Dataset).CachedUpdates := False;
         s := l.Values['cachemodelkind'];
         if LowerCase(s) = 'cmklimitedbuffersize' then
            TCtnFIBCustomDataset (Dataset).CacheModelOptions.CacheModelKind := cmkLimitedBufferSize
          else
            TCtnFIBCustomDataset (Dataset).CacheModelOptions.CacheModelKind := cmkStandard;
       end;
  finally
    l.Free;
  end;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setParamsCount(value: integer);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBCustomDataset) then
     TCtnFIBCustomDataset (Dataset).Params.Count := value;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setTransaction(value: TComponent);
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   if (Dataset is TCtnFIBCustomDataset) and (value is TCtnFIBTransaction) then
      TCtnFIBCustomDataset (Dataset).Transaction := TCtnFIBTransaction(value);
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.setTransactionActive(value: boolean);
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
var
  tr : TCtnCustomFIBTransaction;
{$endif}
{$endif}

begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if isDataset then
     begin
       if not DatabaseConnected then exit;
       tr := GetCurrentTransaction as TCtnCustomFIBTransaction;
       if not tr.InTransaction then
          tr.Active := true;
     end;
{$endif}
{$endif}
end;

function TCtnModelFibPlus.UpdateSQL: TStrings;
begin
  result := nil;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if (Dataset is TCtnFIBDataset) then
     Result := TCtnFIBDataset (Dataset).UpdateSQL;
{$endif}
{$endif}
end;

procedure TCtnModelFibPlus.CreateSQLDefaultParams;
{$ifndef UseSoapOnly}
var
  i : integer;
  Attr : TAttribute;
  S : string;
  o : TCustomCtnObject;
{$ifndef UseIBO}
{$ifndef UseFIBFibPlus}
  Param : TParams;
{$endif}
{$endif}
{$ifdef UseFIBFibPlus}
  Param : TCtnFIBXSQLDA;
  OldTrans : boolean;
{$endif}
{$endif}

begin
{$ifndef UseSoapOnly}
  o := TCustomCtnObject(owner);
{$ifdef UseFIBFibPlus}
  OldTrans := false;
{$endif}
{$ifndef UseIBO}
{$ifndef UseFIBFibPlus}
  if Dataset is TIBQuery then
     begin
       Param := TIBQuery (Dataset).Params;
       if Param = nil then exit;
       for i := 0 to KeyFieldCount-1 do
       begin
         Attr := Attributes [i];
         if (Attr.FieldInfo.DatabaseAccess)  then
            Param.CreateParam(DbiBPFieldTypeMap[Attr.RealType],Attr.Name,ptInput);
       end;
     end
   else
  if Dataset is TIBStoredProc then
     begin
       Param := TIBStoredProc (Dataset).Params;
       if Param = nil then exit;
       for i := 0 to KeyFieldCount-1 do
       begin
         Attr := Attributes [i];
         if (Attr.FieldInfo.DatabaseAccess)  then
            Param.CreateParam(DbiBPFieldTypeMap[Attr.RealType],Attr.Name,ptInput);
       end;
     end;
{$endif}
{$endif}

{$ifdef UseFIBFibPlus}
     OldTrans := TransactionActive;
     TransactionActive := True;

  if Dataset is TCtnFIBDataset then
     with TCtnFIBDataset (Dataset) do
     begin
       Param := Params;
       if Param = nil then exit;
       for i := 0 to o.KeyFieldCount-1 do
       begin
         Attr := o.Attributes [i];
         if (Attr.FieldInfo.DatabaseAccess)  then
{$ifdef UseFIB}
            AddParam(Attr.Name,i);
{$endif}
       end;
       if not Oldtrans then
          TransactionCommit;
     end
   else
  if isStoredProc then
     with TCtnFIBStoredProc (Dataset) do
     begin
       S := '';
       for i := 0 to o.KeyFieldCount-1 do
       begin
         Attr := o.Attributes [i];
        if (Attr.FieldInfo.DatabaseAccess)  then
           if i <> o.KeyFieldCount -1 then
              S := S+':'+Uppercase(Attr.Name)+', '
            else
              S := S+':'+Uppercase(Attr.Name);

       end;
       QSelect.SQL.Clear;
       QSelect.SQL.Add('EXECUTE PROCEDURE '+StoredProcName+' '+S);
       if not QSelect.Prepared then
          QSelect.Prepare;

       if not Oldtrans then
          TransactionCommit;
     end;
{$endif}
{$endif}
end;


initialization
  try
    RegisterClasses ([TCtnModelFibPlus]);
  except
  end;

end.
