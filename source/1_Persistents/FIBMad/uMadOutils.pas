{ 08/09/2014 22:56:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/05/2014 22:31:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 17/04/2014 08:26:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/04/2014 17:51:29 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 27/03/2014 22:52:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 11/02/2014 21:19:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 22:12:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 21:17:11 (GMT+1:00) > [escriou2] checked in   }
unit uMadOutils;

interface

uses
  System.SysUtils, System.Classes, Data.DB, FIBDataSet, pFIBDataSet, HeCtn,
  CtnHecOUTIL50Lib, Informations;

type
  TMadOutils = class(TDataModule)
    SBOutils: TDataSource;
    BOutils: TpFIBDataSet;
    OUTILS: TCtnHECOUT50;
    DetailOutils: TCtnHECDUT50;
    MasterCtnHECOUT501: TMasterCtnHECOUT50;
    loutils: TCtnObjectList;
    setOutils: TCtnDataSet;
    sOutils: TDataSource;
    setDetailOutils: TCtnDataSet;
    sDetailOutils: TDataSource;
    procedure BOutilsAfterScroll(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure PrepareQueryMachine (QueryChanged, QueryActive:boolean ; aLocalChercheText : string; Et_Ou:Integer;recherchelibre:string);
  end;

var
  MadOutils: TMadOutils;

implementation

uses
  ctndbtools,ctnconsts,Dictios;

{%CLASSGROUP 'System.Classes.TPersistent'}

{$R *.dfm}

{ TMadOutils }
const
  stsql = 'select out.* from hecout50 out where out.identobj=''REFERENC'' order by out.idtypeoutil,out.nom_modele';

procedure TMadOutils.BOutilsAfterScroll(DataSet: TDataSet);
begin
  Outils.ActiveScrollingLoad (Dataset);
end;

procedure TMadOutils.Prepare;
begin
 // Initialisation du fichier ini
  if Assigned (CBSplash) then
     CBSplash ('Préparation des requêtes...');

  CreateQuery (self,BOutils,stAliasHector_Base,nil);
  BOutils.Unidirectional := false;
  BOutils.Transaction.Active := true;
  BOutils.SelectSQL.Text := stSQL;

end;

procedure TMadOutils.PrepareQueryMachine(QueryChanged, QueryActive: boolean; aLocalChercheText: string; Et_Ou: Integer; recherchelibre: string);
var
  sql:string;

begin
  if (not QueryChanged)  and (BOutils.Active) then Exit;

   if aLocalChercheText <> '' then
      begin
        sql := 'select out.* from hecout50 out'+
               aLocalChercheText+
        ' where out.identobj=''REFERENC'' '+
        ' order by out.idtypeoutil,out.nom_modele'
      end
    else
      sql := stSql;
   try
     BOutils.Close;
     BOutils.SelectSQL.Clear;
     BOutils.SelectSQL.text:=SQL;
     BOutils.Open;
   finally

   end;

end;

end.
