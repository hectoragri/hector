{ 08/06/2013 19:24:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/05/2013 21:43:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 04/05/2013 15:13:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:46:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:43:38 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 14:39:10 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormENN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecEnn50Lib, CtnMasterHecENN50Lib, dbgridsVert, dbGridVertPlus,
  Grids, DBGrids, dbGridPlus,UMessages, DictiosCtrls, IniManager,
  Constantes,JvDBControls,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TFormENN = class(TADetInfo)
    CtnList: TCtnObjectList;
    ENN: TCtnHECENN50;
    SETENN: TCtnDataSet;
    SENN: TDataSource;
    MENN: TMasterCtnHECENN50;
    Gr2: TDBControlGridVert;
    Panel1: TPanel;
    Gr1: TDBControlGrid;
    NAVIG: TDBNavigator;
    JPSplitter1: TJvNetscapeSplitter;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure SETENNAfterScroll(DataSet: TDataSet);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
 UMAP;


 { TFormENN }

procedure TFormENN.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  Gr1.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr1.UnselectAll;
          (sender as TDBNavigator).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TFormENN.SETENNAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

initialization
  RegisterInformationForm (IDInfoEnnemis,TFormENN,tfGrand,'MENN',TMasterCtnHECENN50);
finalization
  UnRegisterInformationForm (IDInfoEnnemis);
end.
