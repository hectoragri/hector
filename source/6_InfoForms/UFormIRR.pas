{ 23/05/2016 00:28:34 (GMT+2:00) > [escriou3] checked in \\(Checked out to 169.254.185.87)  }
{ 29/06/2015 22:14:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 29/06/2015 22:12:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 15/05/2013 21:42:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 24/08/2005 15:34:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:44:48 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormIRR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaform,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  CtnHecIrd50Lib, HeCtn, CtnHecIrr50Lib, DBGrids, dbGridPlus, Grids,
  dbgridsVert, dbGridVertPlus,UMessages,
  Constantes,JvDBControls,
  IniManager, JvExDBGrids, JvDBGrid, Informations, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TFormIRR = class(TADetInfo)
    CtnList: TCtnObjectList;
    IRR: TCtnHECIRR50;
    SetIRR: TCtnDataSet;
    SIRR: TDataSource;
    SIRD: TDataSource;
    SetIRD: TCtnDataSet;
    IRD: TCtnhecIrd50;
    Gr1: TDBControlGridVert;
    Panel1: TPanel;
    NAVIG: TDBNavigator;
    Gr2: TDBControlGrid;
    JPSplitter1: TJvNetscapeSplitter;
    procedure SetIRDAfterScroll(DataSet: TDataSet);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
USES
  UMAP;

 { TFormIRR }

procedure TFormIRR.SetIRDAfterScroll(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;
  IRR.CalculTotalIrrigation;
  IRR.Refresh;
end;

procedure TFormIRR.NAVIGBeforeAction(Sender: TObject;  Button: TNavigateBtn);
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

initialization
  RegisterInformationForm (IDInfoIrrigation,TFormIRR,tfPetit,'IRR',TCtnHecIRR50);
finalization
  UnRegisterInformationForm (IDInfoIrrigation);
end.
