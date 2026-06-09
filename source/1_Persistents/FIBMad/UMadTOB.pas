{ 31/01/2016 22:05:23 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 12/01/2016 22:18:26 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.124)  }
{ 22/12/2015 09:40:06 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 23/09/2015 21:52:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 22/09/2015 23:44:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 16/04/2015 22:27:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.22)  }
{ 03/06/2014 15:51:12 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 18/07/2013 23:52:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 19:25:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2013 23:16:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/05/2013 23:35:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.22)  }
{ 17/03/2013 22:29:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/02/2013 20:26:53 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:22:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/02/2006 17:16:36 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 17/10/2003 17:12:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 16/10/2003 18:58:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include Directives.pas}
unit UMadTOB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, FIBDataSet,pFIBDataset,
  CtnHecPro50Lib, HeCtn, CtnHecLot50Lib,
  CtnHecSem50Lib, CtnHecTob50Lib, CtnHecVen50Lib, CtnHecPho50Lib,
  CtnHecTob_VARPubLib, CtnHecTOB_DONPubLib,
  CtnHecTob_VALPubLib, ctnHecTOBGROUPEPUBLib, CtnHecTOB_PUBLib,
  CtnHecMes50Lib, Informations;

type
  TMADTOB = class(TDataModule)
    SLOTBIB: TDataSource;
    SEM: TCtnHECSEM50;
    LOT: TCtnHECLOT50;
    setLOT: TCtnDataSet;
    SLOT: TDataSource;
    LPRO: TCtnObjectList;
    setSEM: TCtnDataSet;
    SSEM: TDataSource;
    PRO: TCtnHECPRO50;
    setPRO: TCtnDataSet;
    SPRO: TDataSource;
    SBLOTS: TDataSource;
    SBTOB: TDataSource;
    TOB: TCtnHECTOB50;
    SetTOB: TCtnDataSet;
    SetTOBIdentObj: TStringField;
    SetTOBIdRecord: TIntegerField;
    SetTOBIdTypeObjet: TIntegerField;
    SetTOBDateCreation: TDateField;
    SetTOBNom: TStringField;
    SetTOBNomProvisoire: TStringField;
    SetTOBIdObtenteur: TIntegerField;
    SetTOBIdDistributeur: TIntegerField;
    SetTOBIdSpecification: TIntegerField;
    SetTOBIdPloidie: TIntegerField;
    SetTOBAnneeInscription: TDateField;
    SetTOBReInscription: TDateField;
    SetTOBCodeGEVES: TStringField;
    SetTOBCodeGNIS: TStringField;
    SetTOBDescription: TStringField;
    STOB: TDataSource;
    LVEN: TCtnObjectList;
    VEN: TCtnHECVEN50;
    setVEN: TCtnDataSet;
    SVEN: TDataSource;
    SBTOB_PUB: TDataSource;
    TOB_PUB: TCtnHECTOB_PUB;
    setTOB_PUB: TCtnDataSet;
    STOB_PUB: TDataSource;
    LTOB_DON: TCtnObjectList;
    MTOB_DON: TMasterCtnHECTOB_DONPUB;
    TOB_DON: TCtnHECTOB_DONPUB;
    MTOB_VAR: TMasterCtnHECTOB_VARPUB;
    TOB_VAR: TCtnHECTOB_VARPUB;
    LTOB_VAR: TCtnObjectList;
    SetTOB_DON: TCtnDataSet;
    SetTOB_VAR: TCtnDataSet;
    STOB_DON: TDataSource;
    STOB_VAR: TDataSource;
    LTOB_VAL: TCtnObjectList;
    MTOB_VAL: TMasterCtnHECTOB_VALPUB;
    TOB_VAL: TCtnHECTOB_VALPUB;
    SetTOB_VAL: TCtnDataSet;
    STOB_VAL: TDataSource;
    MTOBGROUPE: TMasterCtnHECTOBGROUPEPUB;
    TOBGROUPE: TCtnHECTOBGROUPEPUB;
    LTOB_GROUPE: TCtnObjectList;
    SetTOBGROUPE: TCtnDataSet;
    STOBGROUPE: TDataSource;
    LTOB_GRA: TCtnObjectList;
    TOB_GRA: TCtnHECTOB_GRAPUB;
    SetTOBAnneeResiliation: TDateField;
    SetTOBInternet: TBooleanField;
    SetTOB_GRA: TCtnDataSet;
    STOB_GRA: TDataSource;
    LOTBIB: TpFIBDataSet;
    LOTBIBIDENTOBJ: TFIBStringField;
    LOTBIBCODEPROTOCOLE: TFIBStringField;
    LOTBIBCODEIMPLANTATION: TFIBStringField;
    LOTBIBCODEREGION: TFIBStringField;
    LOTBIBLIEUESSAI: TFIBStringField;
    LOTBIBDATESEMIS: TDateTimeField;
    LOTBIBDATERECOLTE: TDateTimeField;
    BLOTS: TpFIBDataSet;
    BLOTSIDENTOBJ: TFIBStringField;
    BLOTSANNEE: TFIBStringField;
    BLOTSLIEU: TFIBStringField;
    BLOTSDATEPRELEVEMENT: TDateTimeField;
    BLOTSDELEGATION: TIntegerField;
    BLOTSNOM: TFIBStringField;
    BLOTSNUMEROLOT: TFIBStringField;
    BLOTSIDOBJ: TIntegerField;
    BLOTSNOTICKET: TIntegerField;
    BLOTSIDRECORD: TIntegerField;
    BLOTSStrDelegation: TStringField;
    BLOTSQUANTITE: TFloatField;
    BLOTSREPRESENTATIVITE: TFloatField;
    BLOTSIDOBJLOC: TIntegerField;
    BLOTSCODEVARIETE: TStringField;
    BLOTSIDECHANTILLON: TIntegerField;
    BLOTSCALIBREMINI: TFloatField;
    BLOTSCALIBREMAXI: TFloatField;
    BLOTSSPHERICITE: TFloatField;
    BLOTSIDTYPEENROBAGE: TIntegerField;
    BLOTSIDPROCEDEENROBAGE: TIntegerField;
    BLOTSIDENROBEUR: TIntegerField;
    BLOTSIDPROCEDEACTIVATION: TIntegerField;
    BLOTSIDCOULEUR: TIntegerField;
    BTOB: TpFIBDataSet;
    BTOBIDENTOBJ: TFIBStringField;
    BTOBNOM: TFIBStringField;
    BTOBIDOBTENTEUR: TIntegerField;
    BTOBANNEEINSCRIPTION: TDateTimeField;
    BTOBObtenteur: TStringField;
    BTOBIDRECORD: TIntegerField;
    BTOBIDTYPEOBJET: TIntegerField;
    BTOBDATECREATION: TDateTimeField;
    BTOBNOMPROVISOIRE: TFIBStringField;
    BTOBIDDISTRIBUTEUR: TIntegerField;
    BTOBIDSPECIFICATION: TIntegerField;
    BTOBIDPLOIDIE: TIntegerField;
    BTOBDESCRIPTION: TFIBStringField;
    BTOBREINSCRIPTION: TDateTimeField;
    BTOBCODEGEVES: TFIBStringField;
    BTOBCODEGNIS: TFIBStringField;
    BTOBIDELEMENT: TIntegerField;
    BTOB_PUB: TpFIBDataSet;
    SetTOBIdElement: TIntegerField;
    SetTOBVisibleDictionnaire: TBooleanField;
    pFIBDataSet1: TpFIBDataSet;
    FIBStringField1: TFIBStringField;
    FIBStringField2: TFIBStringField;
    FIBStringField3: TFIBStringField;
    FIBStringField4: TFIBStringField;
    FIBStringField5: TFIBStringField;
    DateTimeField1: TDateTimeField;
    DateTimeField2: TDateTimeField;
    pFIBDataSet2: TpFIBDataSet;
    FIBStringField6: TFIBStringField;
    FIBStringField7: TFIBStringField;
    FIBStringField8: TFIBStringField;
    FIBStringField9: TFIBStringField;
    FIBStringField10: TFIBStringField;
    DateTimeField3: TDateTimeField;
    DateTimeField4: TDateTimeField;
    MLot: TMasterCtnHECLot;
    lLot: TCtnObjectList;
    setLOTANNEE: TStringField;
    setLOTLIEU: TStringField;
    setLOTDATEPRELEVEMENT: TDateField;
    setLOTDELEGATION: TIntegerField;
    setLOTNumeroLot: TStringField;
    setLOTIDOBJ: TIntegerField;
    setLOTQUANTITE: TFloatField;
    setLOTREPRESENTATIVITE: TFloatField;
    LOTBIBANNEE: TStringField;
    procedure BLOTSAfterScroll(DataSet: TDataSet);
    procedure BLOTSCalcFields(DataSet: TDataSet);
    procedure BTOBAfterScroll(DataSet: TDataSet);
    procedure BTOBBeforeOpen(DataSet: TDataSet);
    procedure BTOBCalcFields(DataSet: TDataSet);
    procedure TOBAfterLoad(Sender: TObject);
    procedure setPHO_VUEAfterScroll(DataSet: TDataSet);
    procedure BTOB_PUBAfterScroll(DataSet: TDataSet);
    procedure SetTOB_DONPUBAfterScroll(DataSet: TDataSet);
    procedure TOB_PUBAfterLoad(Sender: TObject);
    procedure SetTOB_GRAAfterScroll(DataSet: TDataSet);
    procedure SetTOB_VARAfterScroll(DataSet: TDataSet);
    procedure SetTOB_VARBeforeScroll(DataSet: TDataSet);
    procedure DataModuleDestroy(Sender: TObject);
    procedure LOTAfterLoad(Sender: TObject);
    procedure setLOTAfterScroll(DataSet: TDataSet);
    procedure setLOTAfterInsert(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
//    FQueryTOBChanged : boolean;
//    FTOBSQLText : TStringList;
    procedure Prepare;
    procedure Quitte;
    procedure PrepareQueryTOB (ADataset : TFIBDataset;QueryChanged, QueryActive : boolean ; aLocalChercheText : string; SQLWhereClause : TStringList);
  end;

var
  MADTOB: TMADTOB;

implementation

uses
  CtnConsts,IdDictios,Dictios,CtnSysTools,CtnDBTools,UMessages,
  UMADLOGIN;

{$R *.DFM}

procedure TMADTOB.Prepare;
begin
  //BTOB
//  FQueryTOBChanged := true;
//  FTOBSQLText := TStringList.Create;
  CreateQuery (self,BTOB,stAliasHector_Base,nil);
  BTOB.Unidirectional := false;
  BTOB.Transaction.Active := true;

  CreateQuery (self,BLOTS,stAliasHector_Base,nil);
  BLOTS.Unidirectional := false;
  BLOTS.Transaction.Active := true;

  CreateQuery (self,LOTBIB,stAliasHector_Base,nil);
  LOTBIB.Transaction.Active := true;
  LOTBIB.Unidirectional := false;
  CreateQuery (self,BTOB_PUB,stAliasHector_Base,nil);
  BTOB_PUB.Transaction.Active := true;
  BTOB_PUB.Unidirectional := false;

end;

procedure TMADTOB.Quitte;
begin
  if BLOTS.Active then
     BLOTS.Close;
end;

procedure TMADTOB.BLOTSAfterScroll(DataSet: TDataSet);
begin
  LOT.ActiveScrollingLoad(Dataset);
end;

procedure TMADTOB.BLOTSCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
    FieldByName ('StrDelegation').AsString := IDToLibelle (idDic [diDicDelegation],
                                                        FieldByName ('Delegation').AsInteger,'');
end;

procedure TMADTOB.BTOBAfterScroll(DataSet: TDataSet);
begin
  TOB.ActiveScrollingLoad(Dataset);
end;

procedure TMADTOB.BTOBBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base variétés...');
end;

procedure TMADTOB.BTOBCalcFields(DataSet: TDataSet);
begin
  with Dataset,Dictionnaires do
    FieldByName ('Obtenteur').AsString := IDToLibelle (idDic [diDicObtenteur],
                                                        FieldByName ('Idobtenteur').AsInteger,'');
end;

procedure TMADTOB.TOBAfterLoad(Sender: TObject);
var
  st:Ansistring; //JRO 20.02.2012 Le type string et ansistring doivent être similaires lors de la conversion.

begin
  St := TOB.Nom+'-'+Dictionnaires.IDToLibelle(IdDic[DidicObtenteur],Tob.Idobtenteur,'');
  SendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeTOB,Longint(St));
end;

procedure TMADTOB.setLOTAfterInsert(DataSet: TDataSet);
begin
  SendMessage(Application.MainForm.Handle,WM_TODETFORM,WpUpdateNodeLOT,0);
end;

procedure TMADTOB.setLOTAfterScroll(DataSet: TDataSet);
begin
  MADTOB.LotBIB.Close;
  MADTOB.LotBIB.ParamByName('idobj').AsInteger := LOT.IDOBJ;
  MADTOB.LotBIB.ParamByName('CodeNFacteur').AsString := LOT.IDENTOBJ;
  MADTOB.LotBIB.Open;
end;

procedure TMADTOB.setPHO_VUEAfterScroll(DataSet: TDataSet);
begin
  inherited;
//  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpRefreshPlanchePhoto,0);
end;

procedure TMADTOB.BTOB_PUBAfterScroll(DataSet: TDataSet);
begin
  TOB_PUB.ActiveScrollingLoad(Dataset);
end;

procedure TMADTOB.SetTOB_DONPUBAfterScroll(DataSet: TDataSet);
var
  Ctn : TCustomCtnObject;
  CtnTmp : TCustomCtnObject;

begin
  inherited;
  if setTOB_DON.State in [dsInsert,dsEdit] then
     setTOB_DON.Post;
  Ctn := setTOB_DON.CtnObject.ObjectItems[setTOB_DON.recno-1];
  Ctn := setTOB_DON.CtnObject.CtnObjectByClassName (MTOB_VAL.ClassName);
  if Assigned (Ctn) then
     begin
       CtnTmp := Ctn.CtnObjectByClassName (MTOB_VAL.ClassName);
       if Assigned (CtnTmp) then
          begin
//            setTOB_VALPUB.CtnObject := CtnTmp.CtnList.CtnDetail;
//            CtnTmp.CtnList.EnabledAddInsert := false;
          end;
     end;
end;

procedure TMADTOB.TOB_PUBAfterLoad(Sender: TObject);
begin
  SendMessage(Application.MainForm.Handle,WM_ToDetForm,WpRefreshDetTOB_PUB,0);
end;

procedure TMADTOB.SetTOB_GRAAfterScroll(DataSet: TDataSet);
begin
  SendMessage(Application.MainForm.Handle,WM_ToDetForm,WpAfterScrollTOB_GRAPUB,0);
end;

procedure TMADTOB.SetTOB_VARAfterScroll(DataSet: TDataSet);
begin
  SendMessage(Application.MainForm.Handle,WM_ToDetForm,WpAfterScrollTOB_VARPUB,0);
end;

procedure TMADTOB.SetTOB_VARBeforeScroll(DataSet: TDataSet);
begin
  SendMessage(Application.MainForm.Handle,WM_ToDetForm,WpBeforeScrollTOB_VARPUB,0);
end;

procedure TMADTOB.PrepareQueryTOB(ADataset : TFIBDataset;QueryChanged, QueryActive : boolean; aLocalChercheText : string;  SQLWhereClause : TStringList);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  if (not QueryChanged)  and (aDataset.Active) then  exit;
  
  with ADataset,MADLogin do
  begin
    S := '';
    OldActive := Active;
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hectob50 tob ');
    SelectSQL.Add (aLocalChercheText);

(*
)    FTOBSQLText.Clear;
    if not Assigned (SQLWhereClause) then
       QueryActive := false
     else
       FTOBSQLText.AddStrings (SQLWhereClause);
*)

    if (QueryActive) and (SQLWhereClause.Count > 0) then
       begin
         SelectSQL.Add ('where');
         SelectSQL.AddStrings (SQLWhereClause);
       end;

    SelectSQL.Add (S);
    SelectSQL.Add (' order by nom');
//    InternalPrepare;
    Prepare;
    Active := OldActive;
    Filtered := false;
  end;
end;

procedure TMADTOB.DataModuleDestroy(Sender: TObject);
begin
//  FTOBSQLText.Free;
end;

procedure TMADTOB.LOTAfterLoad(Sender: TObject);
var
  st:Ansistring;

begin
//  St := LOT.IDENTOBJ;
//  sendMessage(Application.MainForm.Handle,wm_TodetForm,WpUpdateNodeLOT,Longint(St));
end;


end.

