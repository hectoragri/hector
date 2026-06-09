unit MADCtnHecSyn50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DBTables, Db;

type
  TMADCloture = class(TDataModule)
    QTYS: TQuery;
    QSYN: TQuery;
    QMOY: TQuery;
    UTYS: TUpdateSQL;
    USYN: TUpdateSQL;
    UMOY: TUpdateSQL;
    Query1: TQuery;
    QMOYIDENTOBJ: TStringField;
    QMOYIDOBJLISTE: TSmallintField;
    QMOYIDOBJFACTEUR: TSmallintField;
    QMOYIDOBJNIVEAU: TSmallintField;
    QMOYIDRECORD: TIntegerField;
    QMOYVALEUR: TFloatField;
    QMOYVALEURTEMOIN: TFloatField;
    QSYNIDENTOBJ: TStringField;
    QSYNIDOBJLISTE: TSmallintField;
    QSYNIDOBJFACTEUR: TSmallintField;
    QSYNIDRECORD: TIntegerField;
    QSYNMOYTEMOIN: TFloatField;
    QSYNECARTTYPE: TFloatField;
    QSYNMOYGENERALE: TFloatField;
    QSYNRISQUE: TFloatField;
    QBIB_NIV: TQuery;
    QBIB_SYN_MOY: TQuery;
    QBIB_SYN_MOYDATEREALISATION: TDateTimeField;
    QBIB_SYN_MOYNOM: TStringField;
    QBIB_SYN_MOYUNITE: TStringField;
    QBIB_SYN_MOYMOYTEMOIN: TFloatField;
    QBIB_SYN_MOYVALEUR: TFloatField;
    QBIB_SYN_MOYVALEURTEMOIN: TFloatField;
    QBIB_SYN_MOYIDOBJLISTE: TSmallintField;
    QBIB_SYN_MOYIDOBJFACTEUR: TSmallintField;
    QBIB_SYN_MOYIDENTOBJ: TStringField;
    DBIB_NIV: TDataSource;
    DBIB_SYN_MOY: TDataSource;
    QBIB_NIVANNEE: TStringField;
    QBIB_NIVLIEUESSAI: TStringField;
    QBIB_NIVDATESEMIS: TDateTimeField;
    QBIB_NIVDATERECOLTE: TDateTimeField;
    QBIB_NIVIDENTOBJ: TStringField;
    QBIB_NIVCODEIMPLANTATION: TStringField;
    QBIB_NIVCODEREGION: TStringField;
    QBIB_NIVIDOBJFACTEUR: TSmallintField;
    QBIB_NIVIDOBJNIVEAU: TSmallintField;
    QBIB_NIVAfficheEssai: TStringField;
    QBIB_SYN_MOYDECIMALE: TSmallintField;
    QBIB_SYN_MOYAfficheValeurTem: TStringField;
    QBIB_SYN_MOYAfficheValeur: TStringField;
    QNIV_MOY: TQuery;
    DNIV_MOY: TDataSource;
    QNIV_MOYIDENTOBJ: TStringField;
    QNIV_MOYIDOBJFACTEUR: TSmallintField;
    QNIV_MOYIDOBJNIVEAU: TSmallintField;
    QNIV_MOYDATEREALISATION: TDateTimeField;
    QNIV_MOYNOM: TStringField;
    QNIV_MOYRISQUE: TFloatField;
    QNIV_MOYVALEUR: TFloatField;
    QNIV_MOYVALEURTEMOIN: TFloatField;
    QNIV_MOYAfficheEssai: TStringField;
    QNIV_MOYAfficheValeurTem: TStringField;
    QNIV_MOYAfficheValeur: TStringField;
    QNIV_MOYDECIMALE: TSmallintField;
    QNIV_MOYANNEE: TStringField;
    QNIV_MOYDATESEMIS: TDateTimeField;
    QNIV_MOYDATERECOLTE: TDateTimeField;
    QNIV_MOYLIEUESSAI: TStringField;
    procedure MADClotureCreate(Sender: TObject);
    procedure QBIB_NIVCalcFields(DataSet: TDataSet);
    procedure QBIB_SYN_MOYCalcFields(DataSet: TDataSet);
    procedure QNIV_MOYCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
    FDatabase : TDatabase;
  public
    { Déclarations publiques }
    IdentObj : string;
    procedure ClearSynthese;
    procedure InitSynthese;
    procedure StoreSynthese;
  end;


implementation

uses CtnSysTools,CtnDBTools;

{$R *.DFM}

{ TMADCloture }

procedure TMADCloture.ClearSynthese;
begin
  FDatabase.StartTransaction;
  try
  with QMOY do
  begin
    SQL.Clear;
    SQL.Add ('delete from hecmoy50 where IDENTOBJ = :IDENTOBJ');
    ParamByName ('IdentObj').AsString := IdentObj;
    ExecSQL;
  end;
  with QTYS do
  begin
    SQL.Clear;
    SQL.Add ('delete from hectys50 where IDENTOBJ = :IDENTOBJ');
    ParamByName ('IdentObj').AsString := IdentObj;
    ExecSQL;
  end;
  with QSYN do
  begin
    SQL.Clear;
    SQL.Add ('delete from hecsyn50 where IDENTOBJ = :IDENTOBJ');
    ParamByName ('IdentObj').AsString := IdentObj;
    ExecSQL;
  end;
  except
    FDatabase.RollBack;
    Abort;
  end;
  FDatabase.Commit;
end;

procedure TMADCloture.StoreSynthese;
begin
  FDatabase.StartTransaction;
  try
  with QMOY do
  begin
    ApplyUpdates;
  end;
  with QTYS do
  begin
    ApplyUpdates;
  end;
  except
    FDatabase.RollBack;
    Abort;
  end;
  FDatabase.Commit;
end;

procedure TMADCloture.InitSynthese;
begin
  try
  with QMOY do
  begin
    SQL.Clear;
    SQL.Add ('select * from hecmoy50 where IDENTOBJ = :IDENTOBJ');
    ParamByName ('IdentObj').AsString := IdentObj;
    Open;
  end;
  with QTYS do
  begin
    SQL.Clear;
    SQL.Add ('select * from hectys50 where IDENTOBJ = :IDENTOBJ');
    ParamByName ('IdentObj').AsString := IdentObj;
    Open;
  end;
  except
    Abort;
  end;
end;

procedure TMADCloture.MADClotureCreate(Sender: TObject);
begin
  FDatabase := Session.FindDatabase (QMoy.DatabaseName);
end;

procedure TMADCloture.QBIB_NIVCalcFields(DataSet: TDataSet);
begin
  With QBIB_NIV DO  //Champ calculé pour affichage du CodeEssai
  BEGIN
    FieldByName('AfficheEssai').AsString:=
    Copy(FieldByName('IdentOBj').asString,3,5);
  END;
end;

procedure TMADCloture.QBIB_SYN_MOYCalcFields(DataSet: TDataSet);
begin
  QBIB_SYN_MOYAfficheValeurTem.AsString := ValeurForm (QBIB_SYN_MOYDECIMALE.AsInteger,QBIB_SYN_MOYVALEURTEMOIN.Asfloat);
  QBIB_SYN_MOYAfficheValeur.AsString := ValeurForm (QBIB_SYN_MOYDECIMALE.AsInteger,QBIB_SYN_MOYVALEUR.Asfloat);
end;

procedure TMADCloture.QNIV_MOYCalcFields(DataSet: TDataSet);
begin
  QNIV_MOYAfficheValeurTem.AsString := ValeurForm (QNIV_MOYDECIMALE.AsInteger,QNIV_MOYVALEURTEMOIN.Asfloat);
  QNIV_MOYAfficheValeur.AsString := ValeurForm (QNIV_MOYDECIMALE.AsInteger,QNIV_MOYVALEUR.Asfloat);
  QNIV_MOYAfficheEssai.AsString := Copy(QNIV_MOYIDENTOBJ.AsString,3,5);
end;

end.
