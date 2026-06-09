{ 15/05/2013 21:41:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 28/01/2005 10:43:18 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormELE;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, Db, HeCtn, CtnHecDLE50Lib, CtnHecELE50Lib, DBCtrls, Grids,
  DBGrids, dbGridPlus, IniManager, ComCtrls, ToolWin, StdCtrls, Wizard,
  Constantes,JvDBControls,
  ExtCtrls, JvExDBGrids, JvDBGrid, Informations;

type
  TFormELE = class(TADetInfo)
    GrElv: TDBControlGrid;
    DBNavigator1: TDBNavigator;
    ELE: TCtnHECELE50;
    ListeE: TCtnObjectList;
    DLE: TCtnHECDLE50;
    setDLE: TCtnDataSet;
    SDLE: TDataSource;
    procedure DBNavigator1BeforeAction(Sender: TObject;
      Button: TNavigateBtn);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}
USES
 UMAP;

procedure TFormELE.DBNavigator1BeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrElv.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

initialization
  RegisterInformationForm (IDInfoDescriptionElevage,TFormELE,tfpetit,'ELE',TCtnHECELE50);
finalization
  UnRegisterInformationForm (IDInfoDescriptionElevage);
end.
