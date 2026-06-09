{ 03/02/2017 22:22:14 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/09/2016 22:40:53 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 08/06/2013 19:24:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2013 23:16:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:38:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:44:02 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/01/2012 00:02:35 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
unit UbrUTI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, Menus, IniManager, Grids, DBGrids, JvExDBGrids, JvDBGrid,
  dbGridPlus, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx, UMADLoginHector,
  DB, HeCtn, CtnHecRam50Lib, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrUTI = class(TAbrForm)
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  protected
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}
Uses
  UMADUtilisateur,UMessages,IdDictios,Dictios,CtnDBTools,ctnConsts;

procedure TbrUTI.ExecuteChercheLocal;
begin
  inherited;
  MadUtilisateur.PrepareQueryUtilisateur (QueryChanged, True,PrepareSQLCherche('HECUTI50', 'UTI'),0,'');
  QueryChanged := False;
end;

procedure TbrUTI.FormCreate(Sender: TObject);
begin
	IniSection := 'QUERYUTI';
  inherited;
  PrepareQuery;
  if MadUtilisateur = nil then
     begin
       MadUtilisateur := TMadUtilisateur.Create(nil);
       MadUtilisateur.Prepare;
     end;
  brGrid.Datasource := MadUtilisateur.SBUTI;
end;

function TbrUTI.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
