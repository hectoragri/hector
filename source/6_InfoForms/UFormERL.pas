{ 24/08/2005 15:44:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UFormERL;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecErl50Lib, Grids, dbgridsVert, dbGridVertPlus,UMessages,
  Constantes,IniManager, Informations;

type
  TFormERL = class(TADetInfo)
    Gr: TDBControlGridVert;
    ERL: TCtnHECERL50;
    SetERL: TCtnDataSet;
    SERL: TDataSource;
  Protected
    Procedure SetLectureSeule(Value:Boolean);Override;
    PROCEDURE WmStoreInfo(var Msg:TMessage);Message WM_STOREINFO;
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
 USES UMap;

 { TFormERL }

procedure TFormERL.SetLectureSeule(Value: Boolean);
begin
   Inherited;
   Gr.ReadOnly:=Value;
end;

procedure TFormERL.WmStoreInfo(var Msg: TMessage);
begin
end;

initialization
  RegisterInformationForm (IdInfoRensReliquat,TFormERL,tfPetit,'ERL',TCtnHecERL50);
finalization
  UnRegisterInformationForm (IDInfoRensReliquat);
end.
