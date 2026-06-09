{ 03/04/2016 23:04:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/08/2005 15:08:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:46:26 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormSOL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  CtnHecDol50Lib, HeCtn, CtnHecSol50Lib, Grids, DBGrids, dbGridPlus,Umessages,
  dbgridsVert, dbGridVertPlus, AdvancedPanel, SplitterPanel,
  Constantes,JvDBControls,
  JPSplitr,
  IniManager, JvExDBGrids, JvDBGrid, Informations, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TFormSOL = class(TADetInfo)
    CtnList: TCtnObjectList;
    SOL: TCtnHECSOL50;
    setSOL: TCtnDataSet;
    SSOL: TDataSource;
    DOL: TCtnHECDOL50;
    Gr1: TDBControlGridVert;
    Panel1: TPanel;
    NAVIG: TDBNavigator;
    Gr2: TDBControlGrid;
    JPSplitter1: TJvNetscapeSplitter;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure setSOLAfterInsert(DataSet: TDataSet);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
USES
  Umap;
{ TFormSOL }


procedure TFormSOL.NAVIGBeforeAction(Sender: TObject;   Button: TNavigateBtn);
begin
  Gr2.EndEdit;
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

procedure TFormSOL.setSOLAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

initialization
  RegisterInformationForm (IDInfoTravailSol,TFormSOL,tfGrand,'DOL',TCtnHecDol50);
finalization
  UnRegisterInformationForm (IDInfoTravailSol);
end.
