{ 02/05/2003 17:35:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit UdlgChampSup;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, Db, HeCtn, Grids, dbgridsVert, dbGridVertPlus, ImgList,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, IniManager, XPMenu;

type
  TdlgChampSup = class(TADlgForm)
    DBControlGridVert1: TDBControlGridVert;
    setDBFieldDesc: TCtnDataSet;
    ds: TDataSource;
    DBFieldDesc: TDBCtnFieldDesc;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

end.
