{ 19/10/2016 22:50:02 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 12/10/2016 00:04:47 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 13/11/2011 21:21:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/08/2007 19:04:51 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 27/06/2003 13:03:24 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.134)  }
{ 11/04/2003 14:50:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit FIBMADCtnHecSyn50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  FIBDatabase, FIBDataSet,
  pfibDatabase,pFIBDataset,
  Db, HeCtn;
{$ifdef UseSoapOnly}
erreur
{$endif}
type
  TMADClotureEssai = class(TDataModule)
    DBIB_NIV: TDataSource;
    DBIB_SYN_MOY: TDataSource;
    DNIV_MOY: TDataSource;
    FIBDatabase1: TpFIBDatabase;
    FIBTransaction1: TpFIBTransaction;
    QTYS: TpFIBDataSet;
    QSYN: TpFIBDataSet;
    QMOY: TpFIBDataSet;
    QBIB_NIV: TpFIBDataSet;
    QBIB_NIVIDENTOBJ: TFIBStringField;
    QBIB_NIVANNEE: TFIBStringField;
    QBIB_NIVCODEPROTOCOLE: TFIBStringField;
    QBIB_NIVCODEIMPLANTATION: TFIBStringField;
    QBIB_NIVCODEREGION: TFIBStringField;
    QBIB_NIVLIEUESSAI: TFIBStringField;
    QBIB_NIVDATESEMIS: TDateTimeField;
    QBIB_NIVDATERECOLTE: TDateTimeField;
    QBIB_NIVIDOBJFACTEUR: TIntegerField;
    QBIB_NIVIDOBJNIVEAU: TIntegerField;
    QBIB_NIVAfficheEssai: TStringField;
    QBIB_SYN_MOY: TpFIBDataSet;
    QBIB_SYN_MOYDATEREALISATION: TDateTimeField;
    QBIB_SYN_MOYNOM: TFIBStringField;
    QBIB_SYN_MOYUNITE: TFIBStringField;
    QBIB_SYN_MOYMOYTEMOIN: TFloatField;
    QBIB_SYN_MOYVALEUR: TFloatField;
    QBIB_SYN_MOYVALEURTEMOIN: TFloatField;
    QBIB_SYN_MOYIDOBJLISTE: TIntegerField;
    QBIB_SYN_MOYIDOBJFACTEUR: TIntegerField;
    QBIB_SYN_MOYIDENTOBJ: TFIBStringField;
    QBIB_SYN_MOYDECIMALE: TIntegerField;
    QBIB_SYN_MOYAfficheValeurTem: TStringField;
    QBIB_SYN_MOYAfficheValeur: TStringField;
    QNIV_MOY: TpFIBDataSet;
    QNIV_MOYIDENTOBJ: TFIBStringField;
    QNIV_MOYIDOBJFACTEUR: TIntegerField;
    QNIV_MOYIDOBJNIVEAU: TIntegerField;
    QNIV_MOYDATEREALISATION: TDateTimeField;
    QNIV_MOYNOM: TFIBStringField;
    QNIV_MOYRISQUE: TFloatField;
    QNIV_MOYVALEUR: TFloatField;
    QNIV_MOYVALEURTEMOIN: TFloatField;
    QNIV_MOYAfficheEssai: TStringField;
    QNIV_MOYAfficheValeurTem: TStringField;
    QNIV_MOYAfficheValeur: TStringField;
    QNIV_MOYANNEE: TFIBStringField;
    QNIV_MOYDECIMALE: TIntegerField;
    QNIV_MOYDATESEMIS: TDateTimeField;
    QNIV_MOYDATERECOLTE: TDateTimeField;
    QNIV_MOYLIEUESSAI: TFIBStringField;
    procedure MADClotureCreate(Sender: TObject);
    procedure QBIB_NIVCalcFields(DataSet: TDataSet);
    procedure QBIB_SYN_MOYCalcFields(DataSet: TDataSet);
    procedure QNIV_MOYCalcFields(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Déclarations privées }
    FDatabase : TFIBDatabase;
    FTransaction : TFIBTransaction;
  public
    { Déclarations publiques }
(*
    IdentObj : string;
    IdrecordDonnee : integer;
    IdObjListe : integer;
*)
    procedure ClearSynthese(IdentObj : string; IdrecordDonnee : integer; IdTypeDonnee : integer; IdObjListe : integer; idObjFacteur : integer);
    procedure InitSynthese (IdentObj : string; idTypeDonnee : integer; IdObjListe : integer; idObjFacteur : integer);
(*
    procedure InitQTYS;
    procedure InitQMOY;
    procedure InitQSYN;
*)
    procedure StoreSynthese;
    function ChargeDonnee (Identobj : string; IdRecordDonnee : integer; IdTypeDonnee : integer; IdObjFacteur : integer) : boolean;
  end;


implementation

uses CtnConsts,CtnSysTools,CtnDBTools;

{$R *.DFM}

function TMADClotureEssai.ChargeDonnee (Identobj : string; IdRecordDonnee : integer; IdTypeDonnee : integer; IdObjFacteur : integer) : boolean;
begin
  Result := false;
  try
    FTransaction.Active := true;
// Nettoyage de la base
// test de présence de plusieurs lignes avec le même ordre dans la table hectys50
    with QTYS do
    begin
      Close;
      SelectSQL.Clear;
      SelectSQL.Text := 'select ordre,count(ordre) from hectys50 where IDENTOBJ = :identobj group by ordre';
//      deleteSQL.Text := 'delete from hectys50 where IDENTOBJ = :old_identobj and idrecord=:old_idrecord';
      deleteSQL.Text := 'delete from hectys50 where IDENTOBJ=:old_identobj and ordre=:old_ordre';
      Params.ByName ['IdentObj'].AsString := IdentObj;
      Active := true;
      while not qtys.eof do
      begin
        if qtys.fieldbyname('count').asinteger > 1 then
           begin
             // suppression  de la ligne
             qtys.delete;
             qtys.ApplyUpdates;
             FTransaction.CommitRetaining;
             qtys.Active := false;
             exit;
           end;
        qtys.next;
      end;
    end;

    with QTYS do
    begin
      Close;
      SelectSQL.Clear;
      SelectSQL.Text := 'select * from hectys50 where IDENTOBJ=:IDENTOBJ and idrecord=:idrecord and idtypedonnee=:idtypedonnee';
      deleteSQL.Text := 'delete from hectys50 where IDENTOBJ=:old_identobj and idrecord=:old_idrecord';
      Params.ByName ['IdentObj'].AsString := IdentObj;
      Params.ByName ['Idrecord'].AsInteger := IdrecordDonnee;
      Params.ByName ['IdTypeDonnee'].AsInteger := IdTypeDonnee;
      Active := true;
    end;
    QTYS.FetchAll;
    if QTYS.RecordCount <> 1 then
       begin
         while not qtys.eof do
         begin
           qtys.delete;
           qtys.next;
         end;
         qtys.ApplyUpdates;
         FTransaction.CommitRetaining;
         QTys.Active := false;
         exit;
       end;

    with QSYN do
    begin
      Close;
      SelectSQL.Clear;
      SelectSQL.Text := 'select * from hecsyn50 where IDENTOBJ=:IDENTOBJ and idobjliste=:idobjliste and idobjfacteur=:idobjfacteur';
      Params.ByName ['IdentObj'].AsString := IdentObj;
      Params.ByName ['Idobjliste'].AsInteger := QTYS.fieldbyname ('clefichier').AsInteger;
      Params.ByName ['IdObjFacteur'].AsInteger := IdobjFacteur;
      Active := true;
    end;
    with QMOY do
    begin
      Close;
      SelectSQL.Clear;
      SelectSQL.Text :=  'select * from hecmoy50 where IDENTOBJ=:IDENTOBJ and idobjliste=:idobjliste and idobjfacteur=:idobjfacteur';
      Params.ByName ['IdentObj'].AsString := IdentObj;
      Params.ByName ['Idobjliste'].AsInteger := QTYS.fieldbyname ('clefichier').AsInteger;
      Params.ByName ['IdObjFacteur'].AsInteger := IdobjFacteur;
      Active := true;
    end;
  except
    FTransaction.RollBack;
    Abort;
  end;
  FTransaction.CommitRetaining;
  Result := true;
end;

{ TMADCloture }

procedure TMADClotureEssai.ClearSynthese(IdentObj : string; IdrecordDonnee : integer; IdTypeDonnee : integer; IdObjListe : integer; idObjFacteur : integer);
begin
  try
  FTransaction.Active := true;
  if IdRecordDonnee = 0 then
     begin
       with QTYS do
       begin
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hectys50 where IDENTOBJ=:IDENTOBJ');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         QSelect.ExecQuery;
       end;
       with QSYN do
       begin
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hecsyn50 where IDENTOBJ=:IDENTOBJ and idobjfacteur=:idobjfacteur');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['Idobjfacteur'].AsInteger := IdObjfacteur;
         QSelect.ExecQuery;
       end;
       with QMOY do
       begin
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hecmoy50 where IDENTOBJ=:IDENTOBJ and idobjfacteur=:idobjfacteur ');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['Idobjfacteur'].AsInteger := IdObjfacteur;
         QSelect.ExecQuery;
       end;
     end
   else
     begin
       with QTYS do
       begin
(* Pas de supression de la donnée
         if Active then
            Close;
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hectys50 where IDENTOBJ=:IDENTOBJ and idrecord=:idrecord and idtypedonnee=:idtypedonnee ');//and clefichier=:idobjliste');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['Idrecord'].AsInteger := IdrecordDonnee;
//         Params.ByName ['Idobjliste'].AsInteger := IdObjListe;
         Params.ByName ['Idtypedonnee'].AsInteger := Idtypedonnee;
         QSelect.ExecQuery;
         FTransaction.CommitRetaining;
*)
       end;
       with QSYN do
       begin
         if Active then
            Close;
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hecsyn50 where IDENTOBJ=:IDENTOBJ and idobjliste=:idobjliste and idobjfacteur=:idobjfacteur');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['Idobjliste'].AsInteger := IdObjListe;
         Params.ByName ['Idobjfacteur'].AsInteger := IdObjfacteur;
         QSelect.ExecQuery;
  FTransaction.CommitRetaining;
       end;
       with QMOY do
       begin
         if Active then
            Close;
         SelectSQL.Clear;
         SelectSQL.Add ('delete from hecmoy50 where IDENTOBJ=:IDENTOBJ and idobjliste=:idobjliste and idobjfacteur=:idobjfacteur ');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['Idobjliste'].AsInteger := IdObjListe;
         Params.ByName ['Idobjfacteur'].AsInteger := IdObjFacteur;
         QSelect.ExecQuery;
       end;
     end;
  except
    FTransaction.RollBack;
    Abort;
  end;
  FTransaction.CommitRetaining;
end;

procedure TMADClotureEssai.DataModuleDestroy(Sender: TObject);
begin
  //

end;

procedure TMADClotureEssai.StoreSynthese;
begin
  FTransaction.Active := true;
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
    FTransaction.RollBack;
    Abort;
  end;
  FTransaction.CommitRetaining;
end;

procedure TMADClotureEssai.InitSynthese(IdentObj : string; IdTypeDonnee : integer; IdObjListe : integer; idObjFacteur : integer);
begin
  FTransaction.Active := true;
  try
  with QMOY do
  begin
    Active := false;
    SelectSQL.Clear;
    if IdObjListe <> 0 then
       begin
         SelectSQL.Add ('select * from hecmoy50 where IDENTOBJ = :IDENTOBJ and idobjliste=:idobjliste and idobjfacteur=:idobjfacteur');
         Params.ByName ['IdentObj'].AsString := IdentObj;
         Params.ByName ['IdObjliste'].AsInteger := IdObjliste;
         Params.ByName ['IdObjfacteur'].AsInteger := IdObjfacteur;
       end
     else
       begin
         SelectSQL.Add ('select * from hecmoy50 where IDENTOBJ = :IDENTOBJ');
         Params.ByName ['IdentObj'].AsString := IdentObj;
       end;
    Open;
    FetchAll;
  end;
  if not QTys.Active then
  with QTYS do
  begin
    SelectSQL.Clear;
    if IdObjListe <> 0 then
       begin
         SelectSQL.Add ('select * from hectys50 where IDENTOBJ = :IDENTOBJ ');//and idtypedonnee =:idtypedonnee '); //and clefichier=:idobjliste');
         Params.ByName ['IdentObj'].AsString := IdentObj;
//         Params.ByName ['IdObjliste'].AsInteger := IdObjliste;
//         Params.ByName ['Idtypedonnee'].AsInteger := Idtypedonnee;
       end
     else
       begin
         SelectSQL.Add ('select * from hectys50 where IDENTOBJ = :IDENTOBJ ');
         Params.ByName ['IdentObj'].AsString := IdentObj;
       end;
    Open;
    FetchAll;
  end;
  except
    Abort;
  end;
  FTransaction.CommitRetaining;
end;

(*
procedure TMADClotureEssai.InitQMOY;
begin
  FTransaction.Active := true;
  try
  with QMOY do
  begin
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hecmoy50 where IDENTOBJ = :IDENTOBJ and idobjliste=:idobjliste');
    Params.ByName ['IdentObj'].AsString := IdentObj;
    Params.ByName ['IdObjliste'].AsInteger := IdObjListe;
    Open;
  end;
  except
    Abort;
  end;
  FTransaction.CommitRetaining;
end;

procedure TMADClotureEssai.InitQSYN;
begin
  FTransaction.Active := true;
  try
  with QMOY do
  begin
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hecmoy50 where IDENTOBJ = :IDENTOBJ');
    Params.ByName ['IdentObj'].AsString := IdentObj;
    Open;
  end;
  with QTYS do
  begin
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hectys50 where IDENTOBJ = :IDENTOBJ');
    Params.ByName ['IdentObj'].AsString := IdentObj;
    Open;
  end;
  except
    Abort;
  end;
  FTransaction.CommitRetaining;
end;

procedure TMADClotureEssai.InitQTYS;
begin
  FTransaction.Active := true;
  try
  with QTYS do
  begin
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hectys50 where IDENTOBJ = :IDENTOBJ and idrecord=:idrecord');
    Params.ByName ['IdentObj'].AsString := IdentObj;
    Params.ByName ['Idrecord'].AsInteger := Idrecorddonnee;
    Open;
  end;
  except
    Abort;
  end;
  FTransaction.CommitRetaining;
end;
*)

procedure TMADClotureEssai.MADClotureCreate(Sender: TObject);
begin
  FTransaction := TpFIBTransaction.Create (self);
  QMOY.Transaction := FTransaction;
  CreateQuery (self,QMOY,StAliasHector_Base,nil);
  QMOY.BufferChunks := 100;
  QMOY.UniDirectional := false;
  QTYS.Transaction := FTransaction;
  CreateQuery (self,QTYS,stAliasHector_Base,nil);
  QTYS.BufferChunks := 25;
  QTYS.UniDirectional := false;
  QSYN.Transaction := FTransaction;
  CreateQuery (self,QSYN,stAliasHector_Base,nil);
  QSYN.BufferChunks := 25;
  QSYN.UniDirectional := false;
  FDatabase := QMOY.Database;

  QBIB_NIV.Transaction := FTransaction;
  CreateQuery (self,QBIB_NIV,stAliasHector_Base,nil);
  QBIB_NIV.Unidirectional := false;
  QBIB_SYN_MOY.Transaction := FTransaction;
  CreateQuery (self,QBIB_SYN_MOY,stAliasHector_Base,nil);
  QBIB_SYN_MOY.Unidirectional := false;
  QNIV_MOY.Transaction := FTransaction;
  CreateQuery (self,QNIV_MOY,stAliasHector_Base,nil);
  QNIV_MOY.Unidirectional := false;
  FTransaction.Active := true;
end;

procedure TMADClotureEssai.QBIB_NIVCalcFields(DataSet: TDataSet);
begin
  QBIB_NIVAfficheEssai.AsString := QBIB_NIVCODEPROTOCOLE.AsString +
                                     QBIB_NIVCODEIMPLANTATION.AsString+
                                     QBIB_NIVCODEREGION.AsString;
end;

procedure TMADClotureEssai.QBIB_SYN_MOYCalcFields(DataSet: TDataSet);
begin
  QBIB_SYN_MOYAfficheValeurTem.AsString := ValeurForm (QBIB_SYN_MOYDECIMALE.AsInteger,QBIB_SYN_MOYVALEURTEMOIN.Asfloat);
  QBIB_SYN_MOYAfficheValeur.AsString := ValeurForm (QBIB_SYN_MOYDECIMALE.AsInteger,QBIB_SYN_MOYVALEUR.Asfloat);
end;

procedure TMADClotureEssai.QNIV_MOYCalcFields(DataSet: TDataSet);
begin
  QNIV_MOYAfficheValeurTem.AsString := ValeurForm (QNIV_MOYDECIMALE.AsInteger,QNIV_MOYVALEURTEMOIN.Asfloat);
  QNIV_MOYAfficheValeur.AsString := ValeurForm (QNIV_MOYDECIMALE.AsInteger,QNIV_MOYVALEUR.Asfloat);
  QNIV_MOYAfficheEssai.AsString := Copy(QNIV_MOYIDENTOBJ.AsString,3,5);
end;

end.
