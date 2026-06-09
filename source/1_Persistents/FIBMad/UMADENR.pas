{ 08/06/2013 19:24:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 08:47:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 01/06/2004 17:44:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include Directives.pas}
unit UMADENR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn, CtnHecDnr50Lib, CtnHecENR50Lib, Db,
//  FIBTables,
  FIBDataSet,pFIBDataset;

type
  TMADENR = class(TDataModule)
    SBENR: TDataSource;
    ENR: TCtnHECENR50;
    DNR: TCtnHECDNR50;
    LDNR: TCtnObjectList;
    setENR: TCtnDataSet;
    setDNR: TCtnDataSet;
    SENR: TDataSource;
    SDNR: TDataSource;
    BENR: TpFIBDataSet;
    BENRType: TStringField;
    BENRNOM: TFIBStringField;
    BENRSociete: TStringField;
    BENRDESCRIPTION: TFIBStringField;
    BENRIDENTOBJ: TFIBStringField;
    BENRIDOBJLOC: TIntegerField;
    BENRIDAMENDEMENT: TIntegerField;
    BENRIDRECORD: TIntegerField;
    BENRIDTYPEAMENDEMENT: TIntegerField;
    BENRIDENGRAIS: TIntegerField;
    BENRIDSOCIETE: TIntegerField;
    BENRIDORDRE: TIntegerField;
    procedure BENRAfterScroll(DataSet: TDataSet);
    procedure BENRCalcFields(DataSet: TDataSet);
    procedure ENRAfterLoad(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryENR(QueryChanged, QueryActive: boolean; aLocalChercheText : string; sqlWhereClause : TStringList;
      RechercheLibre: string; TypeRechercheLibre: integer); //Ajt JRO 09.12.2012 : RedMine #574
  end;

var
  MADENR: TMADENR;

implementation

{$R *.DFM}

uses
  CtnConsts,UMessages,IdDictios,Dictios,CtnDBTools,
  UMADLogin;

procedure TMADENR.Prepare;
begin
  //BENR
  CreateQuery (self,BENR,stAliasHector_Base,nil);
  BENR.Unidirectional := false;
  BENR.Transaction.Active := true;
end;

procedure TMADENR.BENRAfterScroll(DataSet: TDataSet);
begin
  ENR.ActiveScrollingLoad(Dataset);
end;

procedure TMADENR.BENRCalcFields(DataSet: TDataSet);
var
  Id : longint;
  S : string;

begin
  with Dataset,Dictionnaires do
  begin
    Id := FieldByName ('IdTypeAmendement').AsInteger;
    S := IDToLibelle (idDic [diDicTypeAmendement],Id,stAliasHector_base);

    FieldByName ('Type').AsString := S;
//                IDToLibelle (IDToIdSousDictio (IDDic[DiDicTypeAmendement],ID),ID);
(*
    FieldByName ('Nom').AsString :=
                IDToLibelle (IDToIdSousDictio (IDDic[DiDicTypeAmendement],ID),FieldByName ('IdAmendement').AsInteger);
*)
    FieldByName ('Societe').AsString := IDToLibelle (idDic [diDicSocietePhyto],
                                                        FieldByName ('IdSociete').AsInteger,stAliasHector_base);
  end;
end;

procedure TMADENR.ENRAfterLoad(Sender: TObject);
var
  st:Ansistring;

begin
  St := ENR.Nom;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeENR,Longint(St));
end;


//Ajt JRO 09.12.2012 : RedMine #574
procedure TMADENR.PrepareQueryENR (QueryChanged, QueryActive : boolean; aLocalChercheText : string; sqlWhereClause : TStringList; RechercheLibre : string; TypeRechercheLibre : integer);
var
  S : string;
  i : integer;
  OldActive : boolean;
  s2 : string;
  SaveCursor : TCursor;

const
  AliasTable ='enr';  //Ajt JRO RedMine #574 09.02.2012
  atableName ='hecenr50'; //Ajt JRO RedMine #574 09.02.2012

begin
  if (not QueryChanged)  and (BENR.Active) then Exit;

  with BENR,MADLogin do
  begin
    S := '';
    case typeRechercheLibre of
      0 : s2 := 'TS$Select_AND';
      1 : s2 := 'TS$Select_OR';
    end;
    OldActive := Active;
    Active := false;
    if not QueryActive  then
       begin
         SelectSQL.Clear;
         s := 'SELECT '+AliasTable+'.* '+
              'from '+aTableName+' '+AliasTable;

         SelectSQL.Add (S);
         SelectSQL.Add (aLocalChercheText);
         SelectSQL.Add ('order by '+aliasTable+'.nom');
       end
     else
       begin
         SelectSQL.Clear;
         if RechercheLibre <> '' then
            s := ' select '+AliasTable+'.* from '+s2+'('''+UpperCase(AtableName)+''',''' +Recherchelibre+''', 0) TS  '+
            ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id '
           else
            s := 'SELECT '+AliasTable+'.* '+
              'from '+aTableName+' '+AliasTable;

         SelectSQL.Add (S);
         SelectSQL.Add (aLocalChercheText);

         if sqlWhereClause <> nil then
            begin
              s := sqlWhereClause.Text;
              if s <> '' then
                 begin
                   SelectSQL.Add ('where ');
                   SelectSQL.Add (s);
                 end;
            end;

         SelectSQL.Add ('order by '+aliasTable+'.nom');

       end;

    SaveCursor := Screen.Cursor;
    try
      Screen.Cursor := crHourGlass;
      Prepare;
      Active := OldActive;
    finally
      Screen.Cursor := SaveCursor;
    end;
    Filtered := false;

  end;
end;
//FIN Ajt JRO 09.12.2012 : RedMine #574


end.
