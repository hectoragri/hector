{ 28/01/2005 10:47:18 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormTUR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uAForm,UADETINFO, CtnHecTur50Lib, HeCtn, CtnHecDur50Lib, Db, JPSplitr, DBCtrls,
  DBGrids, dbGridPlus, Grids, dbgridsVert, dbGridVertPlus, IniManager,
  ComCtrls, ToolWin,
  Constantes,JvDBControls,
  StdCtrls, Wizard, ExtCtrls, JvExDBGrids, JvDBGrid, Informations;

type
  TFormTUR = class(TADetInfo)
    GrTUR: TDBControlGridVert;
    Panel2: TPanel;
    JPSplitter1: TJPSplitter;
    ListeC: TCtnObjectList;
    SETDUR: TCtnDataSet;
    SDUR: TDataSource;
    DUR: TCtnHECDUR50;
    TUR: TCtnHECTUR50;
    setTUR: TCtnDataSet;
    STUR: TDataSource;
    Navig: TDBNavigator;
    GrDUR: TDBControlGrid;
    procedure NavigBeforeAction(Sender: TObject;
      Button: TNavigateBtn);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;



implementation

{$R *.DFM}
 //IDInfoDescriptionCulture    = 31403153;
 //   IDInfoDescriptionElevage    = 31403154;
USES
 UMAP;

procedure TFormTUR.NavigBeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrDur.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

initialization
  RegisterInformationForm (IDInfoDescriptionCulture,TFormTUR,tfGrand,'TUR',TCtnHECTUR50);
finalization
  UnRegisterInformationForm (IDInfoDescriptionCulture);
end.
