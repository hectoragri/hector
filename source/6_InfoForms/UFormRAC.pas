{ 24/08/2005 15:17:51 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UFormRAC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecRac50Lib, Grids, dbgridsVert, dbGridVertPlus,UMessages,
  Constantes,IniManager;

type
  TFormRAC = class(TADetInfo)
    PageControl1: TPageControl;
    Gr: TDBControlGridVert;
    RAC: TCtnHECRAC50;
    SetRAC: TCtnDataSet;
    SRAC: TDataSource;
  protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  Informations;

{ TFormRAC }

initialization
  RegisterInformationForm (IDInfoTraction,TFormRAC,tfPetit,'RAC',TCtnHecRAC50);
finalization
  UnRegisterInformationForm (IDInfoTraction);
end.
