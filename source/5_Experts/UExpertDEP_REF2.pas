{ 30/04/2016 21:34:39 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/09/2015 23:29:14 (GMT+2:00) > [escriou2] checked in   }
{ 08/07/2015 22:55:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 02/07/2015 23:11:59 (GMT+2:00) > [escriou2] checked in   }
{ 26/10/2010 00:06:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{$include Directives.pas}
unit UExpertDEP_REF2;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, Db, HeCtn,
  CtnDept_betteraveLib, Grids, dbgridsVert, dbGridVertPlus, StdCtrls,CtnDBTools,
  IniManager, FIBDataSet, pFIBDataSet, Vcl.DBGrids;

type
  TExpertDEP_REF2 = class(TAexpert)
    Label1: TLabel;
    ref: TCtnDept_betterave;
    det: TCtnDept_betterave_detail;
    GRDet: TDBControlGridVert;
    dsDet: TDataSource;
    setDET: TCtnDataSet;
  private
		{ Déclarations privées}
	public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}

uses
	 UMADLookup,UMadLogin, constantes,
   Dictios,IDDictios,uMadDepartements,
   CtnSysTools,CtnMathTools;

end.
