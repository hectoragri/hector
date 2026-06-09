{ 14/02/2014 09:42:54 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 13/02/2014 23:04:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/02/2014 20:21:45 (GMT+1:00) > [escriou2] checked in   }
unit UFormDonneesMeteo;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADETFORM, UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecEte50Lib,Umessages,
  CtnMasterHecETE50Lib, Grids, DBGrids, dbGridPlus, IniManager, JvExExtCtrls,
  JvNetscapeSplitter, JvExDBGrids, JvDBGrid, PageControlEx, DragDropListBox,
  DictiosCtrls, CtnHecStm50Lib, dbgridsVert, dbGridVertPlus, CtnHecTeo50Lib;

type
  TFormDonneesMeteo = class(TADetInfo)
    L1: TCtnObjectList;
    SetTEO: TCtnDataSet;
    STEO: TDataSource;
    PnlStation: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    pnlData: TPanel;
    STM: TCtnHECSTM50;
    DicListBox1: TDicListBox;
    TabControlEx1: TTabControlEx;
    DBControlGrid1: TDBControlGrid;
    grSTM: TDBControlGridVert;
    Panel3: TPanel;
    grTEODATA: TDBControlGrid;
    setSTM: TCtnDataSet;
    sSTM: TDataSource;
    MMeteoData: TCtnHECDATATEO50;
    MTEO: TMasterCtnHECTEO50;
    TEO: TCtnHECTEO50;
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

procedure TFormDonneesMeteo.WmStoreInfo(var Msg: TMessage);
begin
   inherited;

//   MMeteoData.STORE;
end;

initialization
  RegisterInformationForm (IDInfoDonneesMeteo,TFormDonneesMeteo,tfPetit,'MMeteoData',TCtnHECDATATEO50);
finalization
  UnRegisterInformationForm (IDInfoDonneesMeteo);

end.
