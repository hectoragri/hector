{ 03/01/2016 22:53:55 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.43)  }
{ 13/02/2014 13:26:53 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/11/2011 21:22:03 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/08/2007 00:52:34 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 05/03/2007 19:05:14 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 29/09/2006 11:40:16 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 28/09/2006 18:38:25 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 01/08/2006 18:56:56 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 12/10/2005 17:51:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 10/10/2005 18:19:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/07/2005 18:01:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/01/2005 10:15:47 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 20/12/2004 17:46:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/11/2004 15:39:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 09:58:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 11/04/2003 14:45:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UMADINIT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FIBDataset,pFibdataset,FIBBatchMove, 
  FIBDatabase,Db, CtnHecRep50Lib, HeCtn, FIBQuery,
//  IBUtils,
  FIBMiscellaneous,
  pFIBDatabase;

type
  TMADinit = class(TDataModule)
    RepBase: TCtnHECREP50;
    RepLocal: TCtnHECREP50Local;
    Tr: TpFIBTransaction;
    BatchTr: TpFIBTransaction;
    CHECBIB50: TFIBBatchMove;
    CHECEXP50: TFIBBatchMove;
    CHECADR50: TFIBBatchMove;
    CHECREF50: TFIBBatchMove;
    CHECDEF50: TFIBBatchMove;
    CHECDID50: TFIBBatchMove;
    CHECDIC50: TFIBBatchMove;
    CHECTOB50: TFIBBatchMove;
    CHECTOC50: TFIBBatchMove;
    SHECBIB50: TpFIBDataSet;
    SHECEXP50: TpFIBDataSet;
    SHECADR50: TpFIBDataSet;
    SHECREF50: TpFIBDataSet;
    SHECDEF50: TpFIBDataSet;
    SHECDID50: TpFIBDataSet;
    SHECDIC50: TpFIBDataSet;
    SHECTOB50: TpFIBDataSet;
    SHECTOC50: TpFIBDataSet;
    procedure MADinitCreate(Sender: TObject);
  private
    { Déclarations privées }
{$ifndef UseSoapOnly}
    procedure InternalMADinitCreate(Sender: TObject);
{$endif}
  public
    { Déclarations publiques }
{$ifndef UseSoapOnly}
    procedure RealiseReplication;
    procedure EmptyTable (ATableName : string);
    procedure BatchMove(Source, Dest : TFIBQuery);
{$endif}
  end;


implementation

{$R *.DFM}

uses
  CtnConsts,Registry,CtnSysTools,USplash,CtnDBTools,
  Dictios,
//  UMADLoginHector,
  UMADLOGIN;

{$ifndef UseSoapOnly}
procedure TMADinit.InternalMADinitCreate(Sender: TObject);
var
  Database : TFIBDatabase;
  s : string;
  Q : TFIBQuery;
  Reg : TRegistry;

  procedure ExecuteSQL (S : string);
  begin
      try
        Try
          Q.SQL.Clear;
          Q.SQL.Add (S);
          Q.ExecQuery;
        except
          Q.Transaction.RollBack;
          Q.Transaction.Active := true;
          SysUtils.Abort;
        end;
        Q.Transaction.CommitRetaining;
      except
      end;
  end;

begin
  s := GetVersion;
  Reg := TRegistry.Create;
  try
    Reg.RootKey := HKEY_CURRENT_USER;
    Reg.OpenKey(stKeyAliasDatabase, True);
    S := Reg.ReadString('Bpe_Base');
    if S = '' then
       Reg.WriteString('Bpe_Base','hector.itbfr.org:bpe');
    S := Reg.ReadString(stAliasHector_Base);
    if S = '' then
       Reg.WriteString(stAliasHector_Base,'hector.itbfr.org:hector');
    S := Reg.ReadString(stAliasHector_Local);
    if S = '' then
       Reg.WriteString(stAliasHector_Local,'localhost:c:\program files\hector\base\hector.gdb');
  finally
    Reg.Free;
  end;

//  if ord (s[5]) = ord ('l') then
  begin
    Database := TFIBDatabase.Create (self);
    Database.UseLoginPrompt := false;
    Database.DBParams.Add ('USER_NAME=SYSDBA');
    Database.DBParams.Add ('PASSWORD=masterkey');
    Database.DbParams.Add ('lc_ctype=ISO8859_1');
    Database.DBName := GetFIBDatabase (stAliasHector_Local,nil).DBName;
    Database.Open;
    Q := TFIBQuery.Create (self);
    Q.Transaction := TFIBTransaction.Create (Q);
    Q.Database := Database;
    Q.Transaction.DefaultDatabase := Database;
    Q.Transaction.Active := true;
    try


(*
      ExecuteSQL (
'ALTER TABLE HECREF50 ADD IDVERSION INTEGER, ADD DATEMODIFICATION TIMESTAMP'
);
//6.70p
      ExecuteSQL (
'alter table hecref50 add identvalidation varchar(100)'
);
      ExecuteSQL (
'alter table hecref50 add ididentvalidation integer'
);
      ExecuteSQL (
'alter table hecref50 add validation varchar(1)'
);
      ExecuteSQL (
'alter table hecref50 add formulecalcmesure varchar(100)'
);
      ExecuteSQL (
'ALTER TABLE HECDID50 ADD FILTRESQL BLOB SUB_TYPE 1 SEGMENT SIZE 80 CHARACTER SET ISO8859_1'
);
      ExecuteSQL (
'alter table hectoc50 add idtypeanalyse integer'
);
      ExecuteSQL (
'alter table hectoc50 add idtypeacces integer'
);
      ExecuteSQL (
'alter table hectob50 add idtypeanalyse integer'
);
// 6.60j
      ExecuteSQL (
'alter table hecref50 add idtypeanalyse integer'
);
// 6.60g
//      ExecuteSQL (
//'alter table hecref50 add idIDENTVALIDATION integer'
//);
// 6.54a
//      ExecuteSQL (
//'alter table hecref50 add IDENTVALIDATION VARCHAR(100), add FORMULECALCMESURE VARCHAR(100), add VALIDATION VARCHAR(1) DEFAULT ''F'' NOT NULL'
//);

//6.52k
//      ExecuteSQL (
//  'alter table hecadr50 add IDVERSION INTEGER, add DATEMODIFICATION DATE, add FTS_ID INTEGER, add CLASSEMENT VARCHAR(200),  add CATEGORIES BLOB SUB_TYPE 1 SEGMENT SIZE 80');
//6.51r
//      ExecuteSQL('alter table hecref50 add lectureseule varchar(1) default ''F'' not null');
//6.51m
//      ExecuteSQL ('alter table hectob50 add ANNEERESILIATION DATE');
//6.51j
//      ExecuteSQL ('alter table hecdic50 add Idphoto varchar(8)');
//      ExecuteSQL ('alter table hectob50 add Internet varchar(1)');
//6.51h
//      ExecuteSQL ('alter table hecref50 add Internet varchar(1)');
//6.51e
//      ExecuteSQL ('alter table hectob50 add FTS_ID INTEGER');
//      ExecuteSQL ('CREATE ASCENDING INDEX HECTOB50_IDX_FTS ON HECTOB50 (FTS_ID)');
//      ExecuteSQl('alter table hecadr50 add  email varchar (40)');
//6.51d
//      ExecuteSQL ('alter table hecbib50 add Internet varchar(1)');
//      ExecuteSQL ('alter table hecbib50 add Idrubrique integer');
//      ExecuteSQL ('alter table hectoc50 add Idrubrique integer');
//      ExecuteSQl('alter table hectoc50 add  infoProtocole BLOB SUB_TYPE 1 SEGMENT SIZE 80');
//6.50o
//      ExecuteSQL ('alter table hecrap50 add editionnumerolot varchar(1)');
//6.50f
//      ExecuteSQL ('alter table hectob50 add IDElement integer');
// 6.50d
//      ExecuteSQL ('alter table hecref50 add IDAUTEUR integer');
// 6.50b
*)
(*
      ExecuteSQL ('alter table hectoc50 drop IDTYPERECEPTION');
      ExecuteSQL ('alter table hectoc50 add IDAUTEUR integer');
      ExecuteSQL ('alter table hectoc50 add IDTYPERECEPTION integer');
      ExecuteSQL ('drop trigger delete_hecdef');
      ExecuteSQL ('drop trigger insert_hecdef');
      ExecuteSQL ('drop trigger update_hecdef');
      ExecuteSQL ('drop trigger delete_hecref');
      ExecuteSQL ('drop trigger insert_hecref');
      ExecuteSQL ('drop trigger update_hecref');
      ExecuteSQL ('drop trigger delete_hectoc');
      ExecuteSQL ('drop trigger insert_hectoc');
      ExecuteSQL ('drop trigger update_hectoc');
      ExecuteSQL ('drop trigger delete_hectob');
      ExecuteSQL ('drop trigger insert_hectob');
      ExecuteSQL ('drop trigger update_hectob');
      ExecuteSQL ('drop trigger delete_hecdid');
      ExecuteSQL ('drop trigger insert_hecdid');
      ExecuteSQL ('drop trigger update_hecdid');
      ExecuteSQL ('drop trigger delete_hecdic');
      ExecuteSQL ('drop trigger insert_hecdic');
      ExecuteSQL ('drop trigger update_hecdic');
*)
    finally
(*
     Q.Free;
     Database.Free;
*)
    end;
  end;


  BatchTr.DefaultDatabase := GetFIBDatabase(StAliasHector_Local,nil);
  Tr.DefaultDatabase := GetFIBDatabase(stAliasHector_Base,nil);
  Tr.Active := true;

  SHECTOC50.Database := GetFIBDatabase(stAliasHector_Base,nil);
//  SHECTOC50.Params.ByName['annee'].AsString := FormatDateTime('yyyy',Now);
  SHECTOC50.ParamByName('cleanneefin').AsInteger := -(StrToInt(YearToString(Now))-2);
  SHECTOC50.ParamByName('cleanneedebut').AsInteger := -(StrToInt(YearToString(Now))+2);

  SHECBIB50.Database := GetFIBDatabase(stAliasHector_Base,nil);
//  SHECBIB50.Params.ByName['Cleannee'].AsInteger := StrToInt(FormatDateTime('yyyy',Now));
//  SHECBIB50.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
  SHECEXP50.Database := GetFIBDatabase(stAliasHector_Base,nil);
//  SHECEXP50.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
  SHECADR50.Database := GetFIBDatabase(stAliasHector_Base,nil);
//  SHECADR50.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
  SHECTOB50.Database := GetFIBDatabase(stAliasHector_Base,nil);
  SHECDID50.Database := GetFIBDatabase(stAliasHector_Base,nil);
  SHECDIC50.Database := GetFIBDatabase(stAliasHector_Base,nil);
  SHECREF50.Database := GetFIBDatabase(stAliasHector_Base,nil);
  SHECDEF50.Database := GetFIBDatabase(stAliasHector_Base,nil);

  CHECBIB50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECEXP50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECADR50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECREF50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECDEF50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECDID50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECDIC50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECTOB50.Database := GetFIBDatabase(stAliasHector_Local,nil);
  CHECTOC50.Database := GetFIBDatabase(stAliasHector_Local,nil);

  RealiseReplication;
end;
{$endif}

procedure TMADinit.MADinitCreate(Sender: TObject);
begin
{$ifndef UseSoapOnly}
   InternalMadInitCreate(sender);
{$endif}
end;

{$ifndef UseSoapOnly}
procedure TMadInit.EmptyTable (ATableName : string);
var
  Query: TFIBQuery;

begin
  if ATableName = '' then exit;
(*
  Query := TFIBQuery.Create(self);
  try
    Query.Database := GetFIBDatabase (stAliasHector_Local,nil);
    Query.Transaction := TFIBTransaction.Create (Query);
    Query.Transaction.DefaultDatabase := Query.Database;
    Query.Transaction.Active := true;
    Query.SQL.Text := 'delete from ' + {do not localize}
      FormatIdentifier(3, ATableName);
    try
      Query.Prepare;
      Query.ExecQuery;
      Query.Transaction.Commit;
    except
    end;
  finally
    Query.Free;
  end;
*)
end;

procedure TMadInit.BatchMove(Source, Dest : TFIBQuery);
var
  FileName : string;
  RawOutput : TFIBOutputRawFile;
  RawInput : TFIBInputRawFile;

begin
  FileName := '~replic~.dat';
  Tr.Active := true;
  Source.Database := GetFIBDatabase(stAliasHector_Base,nil);
  Dest.Database := GetFIBDatabase(stAliasHector_Local,nil);
  Source.Close;
  Dest.Close;
  RawOutput := TFIBOutputRawFile.Create;
  try
    RawOutput.FileName := Filename;
    Source.BatchOutput (RawOutput);
  finally
    RawOutput.Free;
  end;
  Tr.Commit;

  BatchTr.Active := true;
  RawInput := TFIBInputRawFile.Create;
  try
    RawInput.FileName := Filename;
    Dest.BatchInput (RawInput);
  finally
    RawInput.Free;
  end;
  BatchTr.CommitRetaining;
  Source.Database := nil;
  Dest.Database := nil;
end;

procedure TMadInit.RealiseReplication;
var
  i : integer;
  j : integer;
  T : TFIBBatchMove;
  Q : TpFIBDataset;
  N : string;
  k : integer;
  s : string;

begin
  RepBase.Utilisateur := 'P';
  RepLocal.Utilisateur := 'P';
  RepLocal.Version := 0;
  for i := 0 to ComponentCount-1 do
  begin
    if Components [i] is TFIBBatchMove then
       begin
         T := Components [i] as TFIBBatchMove;
         Q := nil;
         N := UpperCase (T.Name);
         if copy(N,1,1) = 'C' then
            begin
              for j := 0 to ComponentCount-1 do
              begin
                if Components [j] is TpFIBDataset then
                   if (UpperCase(copy (Components[j].Name,2,length (Components[j].Name)-1)) = copy (N,2,length (N)-1)) and
                      (UpperCase(copy (Components[j].Name,1,1)) = 'S') then
                       begin
                         Q := Components[j] as TpFIBDataset;
                         Break
                       end;
              end;
              if Assigned (Q) then
                 begin
                   RepBase.IdentObj := copy (N,2,length (N)-1);;
                   if (AnsiCompareText (RepBase.IdentObj,'HECBIB50') = 0) or
                      (AnsiCompareText (RepBase.IdentObj,'HECADR50') = 0) or
                      (AnsiCompareText (RepBase.IdentObj,'HECEXP50') = 0) then
                      begin
                        RepBase.Utilisateur := MADLogin.CodeRegion;
                        RepLocal.Utilisateur := MADLogin.CodeRegion;
                        S := ' (';
                        with MADLogin do
                        for k := 1 to length (DroitRegion) do
                        begin
                          if k = Length (DroitRegion) then
                             S := S+'CodeRegion='''+copy (DroitRegion,k,1)+''')'
                           else
                             S := S + 'CodeRegion='''+copy (DroitRegion,k,1)+''' or ';
                        end;
                        q.selectSql.Add(s);
                      end
                    else
                      begin
                        RepBase.Utilisateur := 'P';
                        RepLocal.Utilisateur := 'P';
                      end;

                   RepBase.Load;
                   if RepBase.LoadResult then
                      begin
                        RepLocal.IdentObj := RepBase.IdentObj;
                        RepLocal.Load;
                      end
                    else
                      begin
                        RepBase.Modified := true;
                        RepBase.DATEMODIFICATION := Now;
                        RepBase.Store;
                        RepLocal.IdentObj := RepBase.IdentObj;
                        RepBase.Version := RepLocal.Version +1;
                      end;

                   if RepBase.Version <> RepLocal.Version then
                      begin
                        if Assigned (CBSplash) then
                           CBSplash ('Mise à jour de '+RepBase.IdentObj+' local...');

                        try
                          RepLocal.UTILISATEUR := 'P'; //MADLoginHector.Param.CodeRegion;

                          if RepBase.IdentObj<>'' then
                             begin
                               EmptyTable (RepBase.IdentObj);
                               if (AnsiCompareText (RepBase.IdentObj,'HECBIB50') = 0) then
                                  begin
                                    Q.Params.ByName['Cleannee'].AsInteger := StrToInt(FormatDateTime('yyyy',Now));
//                                    Q.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
                                    RepLocal.UTILISATEUR := MADLogin.CodeRegion;
                                  end
                                else
                               if (AnsiCompareText (RepBase.IdentObj,'HECADR50') = 0) then
                                  begin
//                                    Q.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
                                    RepLocal.UTILISATEUR := MADLogin.CodeRegion;
                                  end
                                else
                               if (AnsiCompareText (RepBase.IdentObj,'HECEXP50') = 0) then
                                  begin
//                                    Q.Params.ByName['CodeRegion'].AsString := MADLoginHector.Param.CodeRegion;
                                    RepLocal.UTILISATEUR := MADLogin.CodeRegion;
                                  end
                                else
                               if (AnsiCompareText (RepBase.IdentObj,'HECTOC50') = 0) then
                                  begin
//                                    Q.Params.ByName['annee'].AsString := FormatDateTime('yyyy',Now);
                                    q.ParamByName('cleanneefin').AsInteger := -(StrToInt(YearToString(Now))-2);
                                    q.ParamByName('cleanneedebut').AsInteger := -(StrToInt(YearToString(Now))+2);
                                  end;


                               T.BatchMove(Q);
                               Q.Close;
                               RepLocal.Version := RepBase.Version;
                               RepLocal.DATEMODIFICATION := Now;
                               repLocal.IdentObj := RepBase.identobj;
//                               RepLocal.UTILISATEUR := MADLoginHector.Param.CodeRegion;
                               RepLocal.Store;
                             end;
                          except
                          end;
                      end
                    else
                      if Assigned (CBSplash) then
                         CBSplash ('Mise à jour de '+RepBase.IdentObj+' local...');
                 end;
            end;
       end;
  end;
end;
{$endif}

end.
