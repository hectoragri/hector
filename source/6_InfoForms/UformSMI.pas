{ 23/05/2012 21:39:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:11:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UformSMI;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaform,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  Informations,HeCtn, CtnHecSmi50Lib, Grids, dbgridsVert, umessages,
  Constantes,dbGridVertPlus, IniManager;

type
  TFormSMI = class(TADetInfo)
    PageControl1: TPageControl;
    Gr: TDBControlGridVert;
    setSMI: TCtnDataSet;
    SMI: TCtnHECSMI50;
    SSMI: TDataSource;
  Protected
  private
    { Déclarations privées}
  public
  end;

implementation

{$R *.DFM}

USES
  UMaP;

  { TFormSMI }

initialization
  RegisterInformationForm (IDInfoSemis,TFormSMI,tfPetit,'SMI',TCtnHecSMI50);
finalization
  UnRegisterInformationForm (IDInfoSemis);
end.
