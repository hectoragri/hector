unit udglShapeInfo;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, Grids, dbgridsVert, dbGridVertPlus, IniManager,
  ImgList, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, DB, HeCtn;

type
  TdlgShapeInfo = class(TADlgForm)
    GRInfo: TDBControlGridVert;
    setShapeInfo: TCtnDataSet;
    DS: TDataSource;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}

end.
