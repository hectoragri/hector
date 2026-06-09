{ 08/09/2014 22:59:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/09/2014 21:25:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/05/2014 22:31:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 01/04/2014 22:19:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/03/2014 22:52:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/01/2014 20:50:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/01/2014 08:29:07 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 15/01/2014 22:12:05 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/01/2014 21:17:50 (GMT+1:00) > [escriou2] checked in   }
{ 03/09/2013 23:57:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2013 23:03:27 (GMT+2:00) > [escriou2] checked in   }
unit uDetOutils;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, UADETFORM, IniManager, Vcl.ComCtrls,
  Vcl.ToolWin, Vcl.DBCtrls, Vcl.StdCtrls, Wizard, Vcl.ExtCtrls, PageControlEx,
  Vcl.Grids, dbgridsVert, dbGridVertPlus, Vcl.DBGrids, JvExDBGrids, JvDBGrid,
  dbGridPlus, JvExExtCtrls, JvNetscapeSplitter, UFrameFileView;

type
  TdetOutils = class(TADetSimple)
    PC: TPageControlEx;
    TSDescription: TTabSheet;
    tsTSDocuments: TTabSheet;
    grOutils: TDBControlGridVert;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Fichiers: TframeFileView;
    Panel1: TPanel;
    grDetails: TDBControlGrid;
    ToolBar3: TToolBar;
    btnOptions: TToolButton;
    AssistantPro: TToolButton;
    NAVIGPRO: TDBNavigator;
    procedure OKClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure InterpreteMessage(WParam,Lparam:Longint); override;
  public
    { Déclarations publiques }
  end;



implementation

{$R *.dfm}

uses
  uMadOutils,UMessages,uMap;

procedure TdetOutils.InterpreteMessage(WParam, Lparam: Integer);
begin
  inherited;
  case wparam of
  wpRefresDetail :
    begin
      Fichiers.MFICHIER.IdentObj := MadOutils.OUTILS.IdentObj;
      Fichiers.MFICHIER.IdObjLoc := MadOutils.OUTILS.IdObjLoc;
      Fichiers.MFICHIER.Load;
      Fichiers.ShowFiles;

    end;
  end;
end;

procedure TdetOutils.OKClick(Sender: TObject);
begin
  inherited;
  with madOutils do
  begin
    Outils.TransferToDataSet(BOutils);
    if OUTILS.OneModified then
       OUTILS.Modified := True;
    Outils.Store;

    Fichiers.MFICHIER.IdentObj := OUTILS.IdentObj;
    Fichiers.MFICHIER.IdObjLoc := OUTILS.IdObjLoc;
    Fichiers.MFICHIER.Store;
  end;

end;

end.
