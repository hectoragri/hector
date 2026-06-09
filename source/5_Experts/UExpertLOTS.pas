{ 20/02/2013 20:26:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/04/2005 14:36:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 29/04/2005 11:59:47 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:40:49 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{$include directives.pas}
unit UExpertLOTS;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, HeCtn,
  CtnHecPro50Lib, CtnHecSem50Lib, Grids, dbgridsVert, dbGridVertPlus, Db,
  CtnHecLot50Lib, DBCtrls, DBGrids,
  dbGridPlus, Menus, IniManager, JvExDBGrids, JvDBGrid, Informations;

type
  TExpertLOTS = class(TAexpert)
    LOT: TCtnHECLOT50;
    setLOT: TCtnDataSet;
    SLOT: TDataSource;
    DBControlGridVert1: TDBControlGridVert;
    SEM: TCtnHECSEM50;
    PRO: TCtnHECPRO50;
    LPRO: TCtnObjectList;
    setPRO: TCtnDataSet;
    SPRO: TDataSource;
    TabSheet2: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    ToolBar2: TToolBar;
    ToolButton4: TToolButton;
    NAVIG: TDBNavigator;
    gr2: TDBControlGrid;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure gr2CloseUp(Sender: TObject; FieldName: String);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
  end;


implementation

uses
  CtnDBTools,CtnSysTools,UMADTOB,UMadlookup,
  IdDictios,Dictios,Constantes, UMAP,DictiosCtrls;

{$R *.DFM}

procedure TExpertLOTS.FormShow(Sender: TObject);
begin
  inherited;
  ConfirmCancel := false;
  Btn_OK.Enabled := true; //Minimum requis
  Btn_neste.Enabled := true; //Minimum requis
  LOT.IDENTOBJ := MADTOB.TOB.IdentObj;
  LOT.IdObj := CreateIdCtnObject (LOT);
  LOT.DATEPRELEVEMENT := Date;
end;

procedure TExpertLOTS.btn_okClick(Sender: TObject);
begin
  inherited;
{$ifndef UseBDE}
  MADTOB.BLOTS.Transaction.Active;
{$endif}
  //Met l'affichage et le TQuery "AUX" à jour
  MADTOB.BLOTS.Insert;
  setLOT.FieldByName('ANNEE').AsString := YearToString (Lot.DatePrelevement);
  setLOT.TransferToDataset (MADTOB.BLOTS);
  try
//    MADTOB.BLOTS.ApplyUpdates;
  except
  end;
  TransactionCommitRetaining(MADTOB.BLOTS.Transaction);

  LOT.Annee :=  YearToString (Lot.DatePrelevement);
  LOT.Store;
  MADTOB.LOT.IdentObj := LOT.IdentObj;
  MADTOB.LOT.IDOBJ := LOT.IDOBJ;
  MADTOB.LOT.Load;
  MadLookup.Refresh ('lot');
end;

procedure TExpertLOTS.NAVIGBeforeAction(Sender: TObject;  Button: TNavigateBtn);
begin
  inherited;
  case Button of
    nbInsert :
      begin
        try
          Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;

end;

procedure TExpertLOTS.ToolButton4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTemp := PRO;
end;

procedure TExpertLOTS.gr2CloseUp(Sender: TObject; FieldName: String);
var
 obj:TCustCtnHECPRO50;

begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
  if (sender is TDBDicComboBox) then //il faudrait renvoyer IdUnité comme idsousDic
     begin
       if setPRO.State = dsInsert then
          Obj := setPRO.InsertedObject as TCustCtnHecPRO50
        else
          Obj:=(setPRO.CtnObject.ObjectDetails[SetPRO.RecNo-1] as TCustCtnHecPRO50);
    Obj.IdUnite := (Sender as TDbDicComboBox).UnitId;
  end;

end;

end.
