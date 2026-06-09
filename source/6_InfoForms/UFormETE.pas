{ 13/02/2014 22:59:34 (GMT+1:00) > [escriou2] checked in   }
unit UFormETE;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecEte50Lib,Umessages,
  CtnMasterHecETE50Lib, Grids, DBGrids, dbGridPlus, JvExDBGrids, JvDBGrid,
  IniManager;

type
  TFormETE = class(TADetInfo)
    Gr: TDBControlGrid;
    ETE: TCtnHECETE50;
    L1: TCtnObjectList;
    SetETE: TCtnDataSet;
    SETE: TDataSource;
    METE: TMasterCtnHECETE50;
  private
    { Déclarations privées}
    PROCEDURE WmStoreInfo(var Msg:TMessage);Message
       WM_STOREINFO;
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
USES
  UMAD,UMAP,Informations,Constantes;

 { TFormETE }

procedure TFormETE.WmStoreInfo(var Msg: TMessage);
begin
   METE.STORE;
end;

initialization
  RegisterInformationForm (IDInfoInfoMeteO,TFormETE,tfPetit,'METE',TMasterCtnHECETE50);

end.
