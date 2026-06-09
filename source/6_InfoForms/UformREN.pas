{ 24/08/2005 15:14:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UformREN;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecRen50Lib, Grids, dbgridsVert, dbGridVertPlus,umessages,
  Constantes,IniManager, Informations;

type
  TFormREN = class(TADetInfo)
    PageControl1: TPageControl;
    Gr: TDBControlGridVert;
    SetREN: TCtnDataSet;
    REN: TCtnHECREN50;
    SREN: TDataSource;
  Protected
      Procedure SetLectureSeule(Value:Boolean);Override;
    
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
USES
  UMAP;
  
 { TFormREN }

procedure TFormREN.SetLectureSeule(Value: Boolean);
begin
  inherited;
 
end;



initialization
  RegisterInformationForm (IDInfoRensCulturaux,TFormREN,tfPetit,'REN',TCtnHecREN50);
finalization
  UnRegisterInformationForm (IDInfoRensCulturaux);
end.
