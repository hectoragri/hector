{ 13/08/2010 22:13:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 28/01/2005 10:36:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 09/01/2004 16:08:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$include directives.pas}
unit UDetDesh;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, Grids, dbgridsVert, dbGridVertPlus, DBGrids,
  JvDBControls,
  dbGridPlus, JPSplitr, JvExDBGrids, JvDBGrid;

type
  TdetDesh = class(TADetSimple)
    Panel1: TPanel;
    JPSplitter1: TJPSplitter;
    Panel2: TPanel;
    grBETDESH: TDBControlGridVert;
    DBNavigPRO: TDBNavigator;
    grPRO: TDBControlGrid;
    procedure DBNavigPROBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure OKClick(Sender: TObject);
    procedure grPROCloseUp(Sender: TObject; FieldName: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  UMADDesh,Dictios,Dictiosctrls;

{$R *.DFM}

procedure TdetDesh.DBNavigPROBeforeAction(Sender: TObject;   Button: TNavigateBtn);
begin
  inherited;
  grPRO.EndEdit;
  case Button of
    nbInsert :
      begin
        try
          GrPRO.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TdetDesh.OKClick(Sender: TObject);
begin
  inherited;
  if MADDESH.BETDES.Modified then
     begin
       MADDESH.BETDES.TransferToDataset (MADDESH.BDESH);
     end;
  MADDESH.BETDES.Store;
end;

procedure TdetDesh.grPROCloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,MadDesh.setPRO);
end;

end.
