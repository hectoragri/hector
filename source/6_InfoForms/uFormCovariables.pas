{ 01/12/2013 22:26:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/11/2013 23:53:18 (GMT+1:00) > [escriou2] checked in   }
{ 07/04/2011 22:31:42 (GMT+2:00) > [escriou2] checked in   }
unit uFormCovariables;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  CtnHecCovariablesLib,Constantes,
  ExtCtrls, HeCtn, Data.DB, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus,
  JvExExtCtrls, JvNetscapeSplitter, Vcl.Grids, dbgridsVert, dbGridVertPlus,
  Informations;

type
  TformCovariables = class(TADetInfo)
    SetMCOV: TCtnDataSet;
    SMCOV: TDataSource;
    CtnListCOV: TCtnObjectList;
    SetCOV: TCtnDataSet;
    SCOV: TDataSource;
    MCOV: TMasterCtnHECCovariables;
    cov: TCtnHECCovariables;
    PnPrincipal: TPanel;
    DBControlGridVert1: TDBControlGridVert;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    DBControlGrid1: TDBControlGrid;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

uses
  Informations;

initialization
  RegisterInformationForm (IDInfoCovariables,TFormCovariables,tfGrand,'COVARIABLES',TCtnHecCovariables);
finalization
  UnRegisterInformationForm (IDInfoCovariables);
end.
