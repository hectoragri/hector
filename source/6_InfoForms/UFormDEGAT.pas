{ 29/06/2015 22:14:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 26/04/2012 20:45:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/04/2012 22:17:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 23:26:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/04/2012 23:52:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2005 10:46:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormDEGAT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, HeCtn, Db, DBGrids, dbGridPlus,
  Grids, dbgridsVert, dbGridVertPlus, DBSumLst,
  Constantes,JvDBControls, JvExExtCtrls, JvNetscapeSplitter,
  UMessages,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations,
  CtnHecDegat_masterLib,
  CtnHecDegat_detailLib;

type

  TFormDEGAT = class(TADetInfo)
    SetDEGAT: TCtnDataSet;
    SetDEGAT_DETAIL: TCtnDataSet;
    SDEGAT: TDataSource;
    SDEGAT_DETAIL: TDataSource;
    CtnListDEGAT: TCtnObjectList;
    DBSumList: TDBSumList;
    DEGAT_DETAIL: TCtnHECDegat_detail;
    Panel2: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Gr2: TDBControlGrid;
    NavigDTA: TDBNavigator;
    grDSA: TDBControlGrid;
    NavigSTA: TDBNavigator;
    DEGAT: TCtnHECDegat_master2;
    MDegat: TMasterCtnHECDegat;
    MDegat_detail: TMasterCtnHECDegat_detail;
    CtnListDegat_detail: TCtnObjectList;
    procedure DBSumListSumListChanged(Sender: TObject);
    procedure NavigDTABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure SetDEGATAfterScroll(DataSet: TDataSet);
    procedure SkrivClick(Sender: TObject);
    procedure SetDEGATAfterInsert(DataSet: TDataSet);
  private
    { Déclarations privées }
    TotalEffectif : double;
    procedure InternalSetSTAAfterScroll(DataSet: TDataSet);
  public
    { Déclarations publiques }
  end;



implementation

{$R *.DFM}
 uses
  UMAP;

procedure TFormDEGAT.DBSumListSumListChanged(Sender: TObject);
begin
  inherited;
  TotalEffectif:=DBSumList.SumCollection[0].SumValue;
end;

procedure TFormDEGAT.SetDEGATAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;
end;

procedure TFormDEGAT.SetDEGATAfterScroll(DataSet: TDataSet);
begin
  inherited;
  InternalSetSTAAfterScroll(DataSet);
end;

procedure TFormDEGAT.SkrivClick(Sender: TObject);
begin
  inherited;

end;

//partie des détails : se trouvait ainsi dans le code de départ
procedure TFormDEGAT.InternalSetSTAAfterScroll(DataSet: TDataSet);
var
  Ctn : TCustomCtnObject;
  CtnTmp : TCustomCtnObject;

begin
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

  Ctn := MDEGAT.ObjectItems[SetDEGAT.recno-1];
  if Assigned (Ctn) then
     begin
       CtnTmp := Ctn.CtnObjectByClassName (MDegat_detail.ClassName);
       if Assigned (CtnTmp) then
          begin
//            if setPRO.ctnObject =nil then
               SetDEGAT_DETAIL.CtnObject := CtnTmp.CtnList.CtnDetail;
            CtnTmp.CtnList.EnabledAddInsert := true;
          end;

     end;
end;

procedure TFormDEGAT.NavigDTABeforeAction(Sender: TObject;Button: TNavigateBtn);
begin
  Gr2.EndEdit;
  inherited;
  if setDegat.IsEmpty then
  begin
    showMessage('Il faut d''abord définir un dégat dans la grille du haut');
    exit;
  end;

  //ajt 27.03.2012
  case Button of
      nbInsert :
      begin
        try
           Gr2.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        abort;//Evite de créer un second objet.
      end;
   end;
   //fin ajt 27.03.2012
end;

//Partie STA : nouveau. Avant on créait une information ailleurs
procedure TFormDEGAT.NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  grDSA.EndEdit;
  inherited;
    case Button of
    nbInsert :
      begin
        try
          GrDSA.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
          Abort;
      end;
  end;
end;

initialization
   RegisterInformationForm (IDInfoDegat,TFormDEGAT,tfPetit,'MDEGAT',TMasterCtnHecDegat);
finalization
   UnRegisterInformationForm (idInfoDegat);
end.
