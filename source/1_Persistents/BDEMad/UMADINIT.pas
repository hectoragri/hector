unit UMADINIT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db, CtnHecRep50Lib, HeCtn;

type
  TMADinit = class(TDataModule)
    TOC: TTable;
    TOB: TTable;
    QTOC: TQuery;
    QTOB: TQuery;
    QREF: TQuery;
    QDEF: TQuery;
    QDID: TQuery;
    QDIC: TQuery;
    REF: TTable;
    DEF: TTable;
    DID: TTable;
    DIC: TTable;
    RepBase: TCtnHECREP50;
    RepLocal: TCtnHECREP50Local;
    Patch: TQuery;
    BIB: TQuery;
    EXP: TQuery;
    ADR: TQuery;
    procedure MADinitCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure RealiseReplication;
    procedure ReplicBase (ATableName : string; ADestination : TTable; ASource : TQuery);
  end;


implementation

{$R *.DFM}

uses
  CtnSysTools,USplash,UMAd,dbOutils,Bde,Dictios,IniFiles;

procedure TMADInit.ReplicBase (ATableName : string; ADestination : TTable; ASource : TQuery);
begin
  RepBase.IdentObj := ATableName;
  RepBase.Utilisateur := MAD.Param.CodeRegion;
  RepLocal.Utilisateur := RepBase.Utilisateur;
  RepBase.Load;
  if RepBase.LoadResult then
     begin
       RepLocal.IdentObj := RepBase.IdentObj;
       RepLocal.Load;
     end
   else
     begin
       RepBase.Modified := true;
       RepBase.Store;
       RepLocal.IdentObj := RepBase.IdentObj;
       RepBase.Version := RepLocal.Version +1;
     end;

  if RepBase.Version <> RepLocal.Version then
     begin
       with ADestination do
       begin
         Active := false;
         TableName := ATableName;
         ASource.open;
         if Assigned (CBSplash) then
            CBSplash ('Mise à jour de '+ATableName+' local...');
         try
           EmptyTable;
           BatchMove(ASource,BatAppend);
         except
         end;
       end;
       RepLocal.Version := RepBase.Version;
       RepLocal.Store;
     end
   else
     if Assigned (CBSplash) then
        CBSplash ('Mise à jour de '+ATableName+' local...');
end;

procedure TMADinit.MADinitCreate(Sender: TObject);
var
  TABLocal : TTable;
  Database : TDatabase;
  s : string;

begin
//  if not MAD.Param.IsDelegation then exit;
  s := GetVersion;
  if ord (s[5]) > ord ('j') then
  begin
//    Database := Session.FindDatabase (Patch.DatabaseName);
    Database := TDatabase.Create (self);
    Database.AliasName := 'Hector_Local';
    Database.DatabaseName := 'HectorLocal';
    Database.LoginPrompt := false;
    Database.Params.Add ('USER NAME=SYSDBA');
    Database.Params.Add ('PASSWORD=masterkey');
//    Database.Params.Add ('');
    Database.Open;
    Patch.DatabaseName := Database.DatabaseName;
    Database.StartTransaction;
   try
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hectoc50 add  IDTYPERECEPTION INTEGER;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table heceti50 add IdFormatEtiquette integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hecdid50 add OrdreAlpha varchar(1);');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table heceti50 add couleur integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table heceti50 add commentaire varchar(30);');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hecref50 add IdTypeMesure integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hecref50 add IdTypeCalculMesure integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hecref50 add IDDEF integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
    Database.StartTransaction;
    try
      try
        Patch.SQL.Clear;
        Patch.SQL.Add('alter table hecref50 add IDCALC integer;');
        Patch.ExecSQL;
      except
        Database.RollBack;
        SysUtils.Abort;
      end;
      Database.Commit;
    except
    end;
   finally
     Database.Free;
   end;
  end;

  TABLocal := TTable.Create (self);
  TABLocal.DatabaseName := 'Hector_Local';

  QTOC.ParamByName('annee').asString:=FormatDateTime('yyyy',Now);
  BIB.ParamByName('Cleannee').AsInteger := StrToInt(FormatDateTime('yyyy',Now));
  BIB.ParamByName('CodeRegion').AsString := MAD.Param.CodeRegion;
  EXP.ParamByName('CodeRegion').AsString := MAD.Param.CodeRegion;
  ADR.ParamByName('CodeRegion').AsString := MAD.Param.CodeRegion;

  try
    ReplicBase ('HECBIB50',TABLocal,BIB);
    ReplicBase ('HECEXP50',TABLocal,EXP);
    ReplicBase ('HECADR50',TABLocal,ADR);
  finally
    TABLocal.Free;
  end;

  RealiseReplication;
end;

procedure TMadInit.RealiseReplication;
var
  i : integer;
  j : integer;
  T : TTable;
  Q : TQuery;

begin
  RepBase.Utilisateur := 'P';
  RepLocal.Utilisateur := 'P';
  RepLocal.Version := 0;
  for i := 0 to ComponentCount-1 do
  begin
    if Components [i] is TTable then
       begin
         T := Components [i] as TTable;
         Q := nil;
         for j := 0 to ComponentCount-1 do
         begin
           if Components [j] is TQuery then
              if Components[j].Name = 'Q'+T.Name then
                 begin
                   Q := Components[j] as TQuery;
                   Break
                 end;
         end;
         if Assigned (Q) then
            begin
              RepBase.IdentObj := T.TableName;
              RepBase.Load;
              if RepBase.LoadResult then
                 begin
                   RepLocal.IdentObj := RepBase.IdentObj;
                   RepLocal.Load;
                 end
               else
                 begin
                   RepBase.Modified := true;
                   RepBase.Store;
                   RepLocal.IdentObj := RepBase.IdentObj;
                   RepBase.Version := RepLocal.Version +1;
                 end;

              if RepBase.Version <> RepLocal.Version then
                 begin
                   if Assigned (CBSplash) then
                      CBSplash ('Mise à jour de '+T.TableName+' local...');

                   try
                     Q.open;
                     T.EmptyTable;
                     T.BatchMove(Q,BatAppend);
                     RepLocal.Version := RepBase.Version;
                     RepLocal.Store;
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

end.
