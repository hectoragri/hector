{ 13/08/2010 22:13:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/01/2005 10:34:23 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit uBrNouveautes;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx, Menus,
  JvExDBGrids, JvDBGrid, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrNEW = class(TAbrForm)
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses uMADNouveautes;

{$R *.dfm}

procedure TbrNEW.FormShow(Sender: TObject);
begin
  inherited;
  if MadNouveautes = nil then
     begin
       Application.CreateForm(TMADNouveautes, MADNouveautes);
       MADNouveautes.Prepare;
     end;
  BRGrid.DataSource := MADNouveautes.SBNouveautes;
end;

end.
