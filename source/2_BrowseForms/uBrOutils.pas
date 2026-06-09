{ 31/05/2014 22:30:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 11/02/2014 21:19:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 22:12:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 21:16:52 (GMT+1:00) > [escriou2] checked in   }
{ 08/06/2013 19:22:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2013 23:37:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/05/2013 23:43:09 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:44:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:21 (GMT+2:00) > [escriou2] checked in   }
unit uBrOutils;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UABRFORM, Vcl.Menus, IniManager,
  Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx, AdvCombo,
  Lucombo, HistoryCombo, Vcl.DBCtrls, DictiosCtrls, QuickRpt, QRCtrls,
  QRDBDicText;

type
  TbrOutils = class(TAbrForm)
    DBDicComboBox3: TDBDicComboBox;
    DBDicComboBox1: TDBDicComboBox;
    DBDicComboBox2: TDBDicComboBox;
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
  OutilsSectiondlg ='QUERYOUTILS';

implementation

{$R *.dfm}

uses
  uMadOutils;

procedure TbrOutils.ExecuteChercheLocal;
begin
  inherited;
  madOutils.PrepareQueryMachine(QueryChanged, True,PrepareSQLCherche('HECOUT50', 'OUT'),0,'');
  QueryChanged := False;
end;

procedure TbrOutils.FormCreate(Sender: TObject);
begin
  IniSection := OutilsSectiondlg;
  if MadOutils = nil then
     begin
       Application.CreateForm(TmadOutils, madOutils);
       madOutils.Prepare;
     end;
  inherited;
  DBDicComboBox1.Datasource := MADOutils.SBOutils;
  DBDicComboBox2.Datasource := MADOutils.SBOutils;
  DBDicComboBox3.Datasource := MADOutils.SBOutils;
//  PrepareQuery;
end;

procedure TbrOutils.FormShow(Sender: TObject);
begin
  if BrGrid.Datasource = nil then
     BrGrid.Datasource := madOutils.SBOutils;
  inherited;
  brGrid.Datasource.dataset.active := true;
//  ExecuteChercheLocal;
end;

function TbrOutils.PrepareSQLCherche(const ATableName, AliasTable: string): string;
begin
  Result := inherited;
end;

end.
