{ 25/02/2014 18:31:29 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 19/06/2012 00:21:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/03/2012 21:55:40 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/03/2012 19:49:52 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UMADFILTRE;

interface

uses
  System.SysUtils, System.Classes,
  DB, FIBDataSet, pFIBDataSet, HeCtn, Informations,
  CtnHecFiltreLib, FIBDatabase, pFIBDatabase;

type
  TMADFiltre = class(TDataModule)
    filtre: TCtnHecFiltre;
    MFiltre: TMasterCtnHecFiltre;
    dsfiltre: TDataSource;
    fbUser: TpFIBDataSet;
    dsFiltre2: TDataSource;
    LFiltre: TCtnObjectList;
    setFiltre: TCtnDataSet;
    fbUserUTILISATEUR: TFIBStringField;
    fbUserIDUTILISATEUR: TFIBIntegerField;
    fbUseridfiltre: TIntegerField;
    procedure fbUserAfterScroll(DataSet: TDataSet);
    procedure fbUserCalcFields(DataSet: TDataSet);
    procedure DataModuleCreate(Sender: TObject);
    procedure fbFiltre_AfterScroll(DataSet: TDataSet);
  private
    FQueryChanged:Boolean;
    { Déclarations privées }
  public
    { Déclarations publiques }
    function VerifieSql(sql:string):string;//renvoie vide si ok.
    procedure prepare;
    procedure PrepareQuery(ADataset: TFIBDataset; QueryActive: boolean; SQLText: TStringList);
    Property  QueryChanged : Boolean Read FQueryChanged write FqueryChanged;
  end;

var
  MADFiltre: TMADFiltre;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}
uses
  CtnConsts,CtnDbTools,umadlogin,
  CtnSysTools,Constantes,ObjetsStatutLib, UMAP,
  DBDateTime,uMessagesDialogs,
  dictios,IdDictios,
  ControlTools;


{ TMADFiltre }
//Table temporaire pour champs calculés
procedure TMADFiltre.DataModuleCreate(Sender: TObject);
begin
(*
  CreateQuery (self,TmpDataSet,stAliasHector_Base,nil);
  TmpDataSet.Unidirectional := false;
  TmpDataSet.Transaction.Active := true;
*)
end;



procedure TMADFiltre.fbFiltre_AfterScroll(DataSet: TDataSet);
begin
//  MFILTRE.ActiveScrollingLoad(dataset);
end;

procedure TMADFiltre.fbUserAfterScroll(DataSet: TDataSet);
begin
  MFILTRE.ActiveScrollingLoad(Dataset);
end;

procedure TMADFiltre.fbUserCalcFields(DataSet: TDataSet);
var
 sql:String;
begin
    with Dataset,Dictionnaires do
    begin
(*
    FieldByName('NOM_UTILISATEUR').AsString:=
    IDToLibelle (idDic [diDicDelegation],FieldByName ('IdUtilisateur').AsInteger,'');
*)
    FieldByName('idfiltre').AsInteger:= 1;
    end;
end;


procedure TMADFiltre.prepare;
begin
  QueryChanged := true;
  CreateQuery (self,FbUSER,stAliasHector_Base,nil);
  FbUSER.Unidirectional := false;
  FbUSER.Transaction.Active := true;
end;

procedure TMADFiltre.PrepareQuery(ADataset : TFIBDataset; QueryActive : boolean; SQLText : TStringList);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  with ADataset,MADLogin do
  begin
(*
    S := '';
    OldActive := Active;
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hecFiltre');

    if (QueryActive) and (SQLText.Count > 0) then
       begin
         SelectSQL.Add (' where ');
         SelectSQL.AddStrings (SQLText);
       end;

    SelectSQL.Add (S);
    SelectSQL.Add (' order by NomFiltre');
    Prepare;
    Active := OldActive;
    Filtered := false;
*)
  end;
end;


function TMADFiltre.VerifieSql(sql: string): string;
var
  temp:TpFibDataSet;

begin
  result:='';
  temp:=TpFibDataSet.Create(nil);
  CreateQuery (self,temp,stAliasHector_Base,nil);
  temp.SelectSQL.Text:=sql;
  try
     temp.Open;
  except
     on e:Exception do
     result:='Mauvaise condition : '+e.Message;
  end;
  temp.Close;
  temp.Free;
  temp:=nil;
end;

end.
