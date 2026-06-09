{ 25/04/2012 20:45:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:20:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UFormPRE;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecPre50Lib, Grids, dbgridsVert, dbGridVertPlus,UMessages,
  UADetInfo, Constantes,IniManager, Informations, JvExExtCtrls,
  JvNetscapeSplitter, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus;

type
  TFormPRE = class(TADetInfo)
    PRE: TCtnHECPRE50;
    SetPRE: TCtnDataSet;
    SPRE: TDataSource;
    MPRE: TMasterCtnHecPRE50;
    LPRE: TCtnObjectList;
    grMaitre: TDBControlGrid;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Gr: TDBControlGridVert;
    NavigPRE: TDBNavigator;
    procedure NavigPREBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure SetPREAfterInsert(DataSet: TDataSet);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

USES UMAP;


procedure TFormPRE.NavigPREBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  grMaitre.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrMaitre.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
          Abort;
      end;
  end;
end;


procedure TFormPRE.SetPREAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

initialization
  RegisterInformationForm (IDInfoPrecedent,TFormPRE,tfPetit,'MPRE',TmASTERCtnHecPRE50);
finalization
  UnRegisterInformationForm (IDInfoPrecedent);
end.
