{ 04/01/2011 22:51:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 30/12/2010 19:00:40 (GMT+1:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 10.62.62.10)  }
{ 03/10/2006 17:04:43 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit UFormSuiviIPM;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs,uaform, UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, Grids, DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus,uMessages,
  Constantes, HeCtn, CtnHecIPMLib, DB, Informations;

type
  TFormSuiviIPM = class(TADetInfo)
    Panel1: TPanel;
    NAVIG: TDBNavigator;
    Gr2: TDBControlGrid;
    DIPM: TCtnhecIpm50;
    IPM: TMasterCtnhecipm50;
    LIPM: TCtnObjectList;
    sIPM: TDataSource;
    setIPM: TCtnDataSet;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure setIPMAfterInsert(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  UMAP;

procedure TFormSuiviIPM.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormSuiviIPM.setIPMAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

initialization
  RegisterInformationForm (IDInfoSuiviIPM,TFormSuiviIPM,tfPetit,'IPM',TCtnHecIPM50);
finalization
  UnRegisterInformationForm (IDInfoSuiviIPM);
end.
