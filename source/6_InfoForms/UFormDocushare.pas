{ 28/01/2005 10:42:40 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 14:53:05 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 14:30:15 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
unit UFormDocushare;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  uaForm,Dialogs, UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls,
  Wizard, ExtCtrls, OleCtrls, SHDocVw, JPSplitr, HeCtn, CtnHecDocushareLib,
  Grids, DBGrids,
  Constantes,JvDBControls,
  dbGridPlus, DB, JvExDBGrids, JvDBGrid;

type
  TformDocushare = class(TADetInfo)
    Panel1: TPanel;
    JPSplitter1: TJPSplitter;
    WebDocushare: TWebBrowser;
    MDoc: TMasterCtnHECDocushare;
    Docushare: TCtnHECDocushare;
    CtnList: TCtnObjectList;
    setDoc: TCtnDataSet;
    DDoc: TDataSource;
    GrDocushare: TDBControlGrid;
    NAVIG: TDBNavigator;
    procedure setDocAfterScroll(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  UMAP,Informations;



procedure TformDocushare.setDocAfterScroll(DataSet: TDataSet);
begin
  inherited;
  WebDocushare.Navigate(Dataset.FieldByName('url').AsString);
end;

initialization
  RegisterInformationForm (IDInfoDocushare,TFormDocushare,tfGrand,'MDOC',TMasterCtnHECDocushare);
finalization
  UnRegisterInformationForm (IDInfoDocushare);
end.
