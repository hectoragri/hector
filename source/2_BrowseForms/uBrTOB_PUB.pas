{ 26/05/2013 23:43:49 (GMT+2:00) > [escriou2] checked in   }
{ 25/05/2013 22:45:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/08/2010 22:13:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 18/02/2005 10:48:08 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:35:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit uBrTOB_PUB;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, PageControlEx, JvExDBGrids, JvDBGrid,
  Menus, AdvCombo, Lucombo, HistoryCombo, Vcl.DBCtrls;

type
  TbrTOB_PUB = class(TAbrForm)
    procedure MoinsClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMad,UMadTOB,IdDictios,Dictios;

{$R *.DFM}

procedure TbrTOB_PUB.MoinsClick(Sender: TObject);
var
  Idtmp : longint;

begin
  with MADTOB do
  begin
    if not Question(TOB_PUB.Nom) then exit;
    IdTmp := TOB_PUB.IdPublication;

    Mad.SuppressLocal(TOB_PUB,BTOB_PUB);
    DeleteItem (IdDic[DidicPublicationType],IdTmp);
  end;

end;

end.
