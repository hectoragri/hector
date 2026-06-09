{ 25/08/2015 23:31:16 (GMT+2:00) > [escriou2] checked in   }
{ 24/08/2015 23:47:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.86)  }
{ 14/08/2015 21:48:54 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 09/05/2015 15:20:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 15/08/2010 13:41:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 13:33:44 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{@abstract(Objets Containers)
@author(Copyright 95,2010 Hervé Escriou,  Ver 6.0)
@created(1995)
@lastmod(20/08/2010)
}
unit CtnFibDB;

//{$DEFINE ver185}
//{$DEFINE usefibplus}

interface

uses
{$ifndef UseSoapOnly}
 FIBDatabase, FIBQuery, FIB,FIBDataset,
{$ifdef usefibplus}
{$ifdef ver185}
  pFIBScript,
{$else}
  pFIBScripter,
{$endif}
  pFIBDatabase, pFIBProps,pFIBQuery, pFIBDataset,pFIBStoredProc,
{$else}
//  FIBTables,FIBScript,
{$endif}
{$endif}
   Classes;

{$ifndef UseSoapOnly}
{$ifdef usefibplus}
type
   TCtnFIBQuery = class(TpFIBQuery);
   TCtnFIBCustomDataset = class(TpFIBDataset);
   TCtnFIBDataset = class (TCtnFIBCustomDataset)
   public
    procedure InternalPrepare;
    procedure TransactionActive;
    procedure TransactionCommit;
    procedure TransactionRollback;
    procedure TransactionCommitretaining;
   end;
   TCtnFIBDatabase = class(TpFIBDatabase)
   public
    procedure ReleaseConnections;
//    procedure ForceCommitTransactions;
   end;
   TCtnCustomFIBTransaction = class(TpFIBTransaction)
   public
    procedure StopTransaction;
   end;
   TCtnFIBTransaction = class(TCtnCustomFIBTransaction);
   TCtnFIBXSQLDA = TFIBXSQLDA;
   TCtnFIBXSQLVAR = TFIBXSQLVAR;
{$ifdef ver185}
   TCtnFIBScript = class(TpFIBScript);
{$else}
   TCtnFIBScript = class(TpFIBScripter);
{$endif}
   ECtnFIBReinitialized = class(EFIBError);

type
  TCtnFIBCustomStoredProc = class(TCtnFIBCustomDataset)
  private
    FStoredProcName : string;
    procedure SetStoredProcName (value : string);
  protected
  public
    property Params;
    property Prepared;
    property QSelect;
    property StatementType;
    property Fields;

    procedure ExecProc;
  published
    property StoredProcName : string read FStoredProcName write SetStoredProcName;
  end;

   TFIBStoredProc = class(TCtnFIBCustomStoredProc);
   TCtnFIBStoredProc = class (TFIBStoredProc);
{$else}
type
   TCtnFIBQuery = class(TFIBQuery);
   TCtnFIBDataset = class (TFIBDataset);
   TCtnFIBCustomDataset =  class(TFIBCustomDataset);
   TCtnFIBStoredProc = class (TFIBStoredProc);
   TCtnFIBDatabase = TFIBDatabase;
   TCtnFIBTransaction = TFIBTransaction;
   TCtnCustomFIBTransaction = TCustomFIBTransaction;
   TCtnFIBXSQLDA = TFIBXSQLDA;
   TCtnFIBXSQLVAR = TFIBXSQLVAR;
   TCtnFIBScript = class(TFIBScript);

   ECtnFIBReinitialized = class(EFIBReinitialized);

{$endif}
{$endif}


implementation

uses
  DB,Forms,sysUtils;


{$ifndef UseSoapOnly}
{$if defined(usefibplus)}
procedure TCtnFIBCustomStoredProc.SetStoredProcName (value : string);
begin
  if FStoredProcName <> Value then
     begin
       FStoredProcName := Value;
     end;
end;

procedure TCtnFIBCustomStoredProc.ExecProc;
begin
  QSelect.ExecQuery;
end;
procedure TCtnFIBDataset.InternalPrepare;
begin
  try
    Prepare;
  except
  end;
end;

procedure TCtnFIBDataSet.TransactionActive;
begin
  if Assigned(Transaction) then
     if not Transaction.InTransaction then
        Transaction.StartTransaction;
end;

procedure TCtnFIBDataSet.TransactionCommit;
begin
  if Assigned(Transaction) then
     if Transaction.InTransaction then
        Transaction.Commit;
end;

procedure TCtnFIBDataSet.TransactionRollback;
begin
  if Assigned(Transaction) then
     if Transaction.InTransaction then
        Transaction.Rollback;
end;

procedure TCtnFIBDataSet.TransactionCommitretaining;
begin
  if Assigned(Transaction) then
     if Transaction.InTransaction then
        Transaction.CommitRetaining;
end;

procedure TCtnFIBDatabase.ReleaseConnections;
begin
(*
  RemoveDatasets;
  FDataSets.Clear;
  RemoveTransactions;
  FTransactions.Clear;
*)
end;

procedure TCtnCustomFIBTransaction.StopTransaction;
begin
  if InTransaction then
    EndTransaction(FTimeoutAction, True);
end;

(*
procedure TFIBBatchMove.BatchMove (ASource : TFIBDataset);
var
  i : integer;

begin
  ASource.Transaction.Active := true;
  ASource.Prepare;
  ASource.Open;
  Transaction.Active := true;
  Open;
  try
    ASource.FetchAll;
    ASource.First;
    while not ASource.Eof do
    begin
     Insert;
//     for i := 0 to ASource.Fields.Count -1 do
     for i := 0 to Fields.Count -1 do
        try
//          Fields [i].AsVariant := ASource.Fields[i].AsVariant;
          Fields [i].AsVariant := ASource.FieldByName(Fields[i].FieldName).AsVariant;
        except
        end;
      ASource.Next;
    end;
    if State in [dsEdit,dsInsert] then
       Post
  except
    ASource.Transaction.Commit;
    ASource.Close;
    Transaction.RollBack;
    Exit;
  end;
  Transaction.Commit;
end;

procedure TFIBBatchMove.BatchMove (ASource : TFIBQuery);
var
  i : integer;

begin
  ASource.Transaction.Active := true;
  ASource.Prepare;
  ASource.ExecQuery;
  Transaction.Active := true;
  Open;
  try
    while not ASource.Eof do
    begin
      Insert;
      for i := 0 to Fields.Count -1 do
        try
//          Fields [i].AsVariant := ASource.Fields[i].AsVariant;
          Fields [i].AsVariant := ASource.FieldByName(Fields[i].FieldName).AsVariant;
        except
        end;
      ASource.Next;
    end;
    if State in [dsEdit,dsInsert] then
       Post
  except
    ASource.Close;
    Transaction.RollBack;
    Exit;
  end;
  Transaction.Commit;
end;
*)

{
function TFIBDataSet.GetRecordCountInQuery: Integer;
var QueryCount:TFIBQuery;
    i:integer;

function CountSelect  (const select : string) : string;
var
  s : string;
  i : integer;

begin
  i := pos ('from',select);
  S := copy (s,i,length(select));
  Result := 'select count(*) '+S;
end;

begin
 Result:=0;

 if (FQSelect=nil) or (FQSelect.Transaction=nil) or
  (not FQSelect.Transaction.Active)
 then Exit;
 QueryCount:=TFIBQuery.Create(nil);
 with QueryCount do
 try
   Database   :=FQSelect.Database;
   Transaction:=FQSelect.Transaction;
   SQL.Text   :=CountSelect(FQSelect.SQL.Text);
   if SQL.Text='' then Exit;
   for i:=0 to Pred(Params.Count) do
    Params[i].Value:=FQSelect.Params.ByName[Params[i].Name].Value;
   ExecQuery;
   Result:=Fields[0].asInteger
 finally
  QueryCount.Free
 end
end;

}

{$ifend}
{$endif}
end.
