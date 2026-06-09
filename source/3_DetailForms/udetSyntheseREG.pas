{ 30/08/2005 11:22:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:39:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 18:23:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 14/09/2004 18:34:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit udetSyntheseREG;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, DBGrids,
  JvDBControls,
  dbGridPlus, JPSplitr, Grids,
  dbgridsVert, dbGridVertPlus, JvExDBGrids, JvDBGrid;

type
  TdetSyntheseREG = class(TADetSimple)
    Panel1: TPanel;
    grSyntheseReg: TDBControlGridVert;
    JPSplitter1: TJPSplitter;
    grDetailSynthesReg: TDBControlGrid;
    ToolBar1: TToolBar;
    Plus: TToolButton;
    Moins: TToolButton;
    procedure PlusClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  uMadReg,UExpertRegSyn;

procedure TdetSyntheseREG.PlusClick(Sender: TObject);
begin
  inherited;
//
   with TExpertREGSYN.Create(self) do
   try
     RegSyn.IdentObj := MadReg.REGSYN.IdentObj;
     RegSyn.Load;
     if ShowModal = mrok then
        begin
          MadReg.RegSyn.Modified := true;
          MadReg.RegSyn.Load;
        end;
   finally
     Free;
   end;

end;

procedure TdetSyntheseREG.OKClick(Sender: TObject);
begin
  inherited;
  MadReg.REGSYN.Store;
end;

end.
