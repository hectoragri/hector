{ 13/08/2010 22:12:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 30/08/2005 11:24:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:38:21 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/03/2004 18:21:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 27/02/2004 11:27:30 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit uDetMel;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETFORM, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, dbgridsVert, dbGridVertPlus, JPSplitr, Grids, DBGrids,
  JvDBControls,
  dbGridPlus, JvExDBGrids, JvDBGrid;

type
  TdetMel = class(TADetSimple)
    Panel1: TPanel;
    Gr2: TDBControlGrid;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    NAVIG: TDBNavigator;
    JPSplitter1: TJPSplitter;
    Gr: TDBControlGridVert;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;

implementation

{$R *.dfm}

uses
  UMap,Informations,DictiosCtrls,Dictios, UMADTPR;


procedure TdetMel.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TdetMel.Gr2CloseUp(Sender: TObject; FieldName: String);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,madTPR.setPRO);

end;

end.
