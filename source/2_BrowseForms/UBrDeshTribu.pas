{ 29/04/2012 17:28:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:13:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:46:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:32:22 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UBrDeshTribu;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx, JvExDBGrids, JvDBGrid,
  Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrDeshTribu = class(TAbrForm)
    procedure FormCreate(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

implementation

Uses UMadDesh;
{$R *.DFM}

procedure TbrDeshTribu.FormCreate(Sender: TObject);
begin
  IniSection := 'QUERYDESHTRIBU';
  inherited;
  BRGrid.DataSource := MadDesh.SBDeshIBU;
  PrepareQuery;
end;

end.
