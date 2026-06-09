{ 14/10/2015 18:43:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 31/05/2014 22:31:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 18/07/2013 22:19:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 08/06/2013 19:24:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/05/2013 08:48:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 26/05/2013 23:44:25 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:31 (GMT+2:00) > [escriou2] checked in   }
unit uMadCommunes;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FIBDataSet, pFIBDataSet, HeCtn,
  Windows,CtnCommunesLib;

type
  TmadCommunes = class(TDataModule)
    SBCommunes: TDataSource;
    BCommunes: TpFIBDataSet;
    setCommune: TCtnDataSet;
    dsCommune: TDataSource;
    Commune: TCtnCommunes;
    procedure BCommunesAfterScroll(DataSet: TDataSet);
    procedure CommuneAfterLoad(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryCommunes (QueryChanged, QueryActive:boolean ; aLocalChercheText : string; Et_Ou:Integer;recherchelibre:string);
  end;

var
  madCommunes: TmadCommunes;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

uses
  Forms,Dictios,CtndbTools,CtnConsts,UMessages,Controltools;

const
  stsql = 'select * from communes order by codeinsee';


procedure TmadCommunes.BCommunesAfterScroll(DataSet: TDataSet);
begin
  Commune.ActiveScrollingLoad (Dataset);
end;

procedure TmadCommunes.CommuneAfterLoad(Sender: TObject);
begin
  SendMessage (Application.MainForm.handle,WM_TODETFORM,wpRefresDetail,0);
end;

procedure TMADCommunes.Prepare;
begin
// Initialisation du fichier ini
  if Assigned (CBSplash) then
     CBSplash ('Préparation des requêtes...');

  CreateQuery (self,BCommunes,stAliasHector_Base,nil);
  BCommunes.Unidirectional := false;
  BCommunes.Transaction.Active := true;
  BCommunes.SelectSQL.Text := stSQL;
end;

procedure TmadCommunes.PrepareQueryCommunes (QueryChanged, QueryActive:boolean ; aLocalChercheText : string; Et_Ou:Integer; rechercheLibre:string);
var
  sql:string;

begin
  if (not QueryChanged)  and (BCommunes.Active) then Exit;
  
   if aLocalChercheText <> '' then
      begin
        sql := 'select co.* from communes co'+
               aLocalChercheText+
        ' order by co.codeinsee'
      end
    else
      sql := stsql;
   try
     BCommunes.Close;
     BCommunes.SelectSQL.Clear;
     BCommunes.SelectSQL.text:=SQL;
     BCommunes.Open;
   finally

   end;

end;

end.
