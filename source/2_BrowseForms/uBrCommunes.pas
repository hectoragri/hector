{ 14/10/2015 18:43:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 08/06/2013 19:22:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:09 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:44:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:21 (GMT+2:00) > [escriou2] checked in   }
unit uBrCommunes;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UABRFORM, Vcl.Menus, IniManager,
  Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx, AdvCombo,
  Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrCommunes = class(TAbrForm)
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  protected
    function PrepareSQLCherche (const ATableName,AliasTable : string): string; override;
    procedure ExecuteChercheLocal; override;
  public
    { Déclarations publiques }
  end;

const
  CommunesSectiondlg ='QUERYCOMMUNES';

implementation

{$R *.dfm}

uses
  uMadCommunes;

procedure TbrCommunes.ExecuteChercheLocal;
begin
  inherited;
  madCommunes.PrepareQueryCommunes(QueryChanged, True,PrepareSQLCherche('COMMUNES', 'CO'),0,'');
  QueryChanged := False;
end;

procedure TbrCommunes.FormCreate(Sender: TObject);
begin
  IniSection := CommunesSectiondlg;
  if madCommunes = nil then
     begin
       Application.CreateForm(TmadCommunes, madCommunes);
       madCommunes.Prepare;
     end;
  inherited;
//  PrepareQuery;
end;

procedure TbrCommunes.FormShow(Sender: TObject);
begin
  if BrGrid.Datasource = nil then
     BrGrid.Datasource := madCommunes.SBCommunes;
  inherited;
  brGrid.Datasource.dataset.active := true;
//  ExecuteChercheLocal;
end;

function TbrCommunes.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
