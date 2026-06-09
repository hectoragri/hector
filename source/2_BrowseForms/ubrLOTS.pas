{ 08/06/2013 19:23:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 21/02/2005 11:18:32 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 18/02/2005 10:47:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 14:40:29 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 28/01/2005 10:33:33 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 14:25:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 17/05/2004 14:08:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UbrLOTS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UABRFORM, IniManager, Grids, DBGrids,
  dbGridPlus, ComCtrls,
  ToolWin, StdCtrls, Wizard, ExtCtrls, DBCtrls, DictiosCtrls, PageControlEx,
  JvExDBGrids, JvDBGrid, Menus, AdvCombo, Lucombo, HistoryCombo;

type
  TbrLOTS = class(TAbrForm)
    DBText1: TDBText;
    btnImporter: TToolButton;
    procedure MoinsClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnImporterClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMad,UMADTOB,
  uMadLookup, UMessages,
//  UImportationLots,
  UMadLogin;

{$R *.DFM}

procedure TbrLOTS.MoinsClick(Sender: TObject);
begin
  inherited;
  with MADTOB do
  begin
    if not Question (SEM.NumeroLot)then exit;
    Mad.SuppressLocal(LOT,BLOTS);
    MadLookup.Refresh ('lot');
  end;
end;

procedure TbrLOTS.FormShow(Sender: TObject);
begin
  inherited;
  MADTOB.BLOTSAfterScroll(MADTOB.BLOTS);
  BrGrid.DataSource := MadTob.SBLOTS;
  if MadLogin.Param.IsAdministrateur then
     begin
       Plus.Visible := true;//empêche d'appeler l'expert de recensement variétés
       Moins.Visible := true;
     end
   else
     begin
       Plus.Visible:=false;//empêche d'appeler l'expert de recensement variétés
       Moins.Visible:=false;
     end;
  sendMessage(Application.MainForm.Handle,wm_TodetForm,WpUpdateNodeLOT,0);
end;

procedure TbrLOTS.btnImporterClick(Sender: TObject);
begin
  inherited;
(*
  with TImportationLots.Create(self) do
  try
    ShowModal;
  finally
    Free;
  end;
*)
end;

end.
