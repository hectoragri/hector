{ 28/09/2016 22:26:55 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/09/2016 23:51:54 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 21/03/2016 21:46:05 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/03/2016 22:48:09 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/02/2016 23:24:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/02/2016 00:27:22 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/02/2016 00:39:33 (GMT+1:00) > [escriou3] checked in   }
unit UfrmFormSTA;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, DBSumLst, IniManager,
  CtnHecDta50Lib, Data.DB, HeCtn, CtnHecSTA50Lib, Informations,
  CtnMasterHecSTA50Lib, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls,
  JvNetscapeSplitter, Vcl.Grids, Vcl.DBGrids, JvExDBGrids, JvDBGrid, dbGridPlus,
  Vcl.DBCtrls, dbgridsVert, dbGridVertPlus, CtnHecLoc50Lib;

type
  TfrmStadesBetterave = class(TFrame)
    STA: TCtnHECSTA50;
    SetSTA: TCtnDataSet;
    SSTA: TDataSource;
    CtnListATA: TCtnObjectList;
    DTA: TCtnHECDTA50;
    SetDTA: TCtnDataSet;
    SDTA: TDataSource;
    splStades: TJvNetscapeSplitter;
    Gr2: TDBControlGrid;
    Panel1: TPanel;
    NavigDTA: TDBNavigator;
    Panel3: TPanel;
    lbTotal: TLabel;
    EdtSetTotal: TEdit;
    LOC: TCtnHecloc50;
    grDSA: TDBControlGrid;
    MSTA: TMasterCtnHecSTA50;
    CtnListSta: TCtnObjectList;
    NavigSTA: TDBNavigator;
    MDTA: TMasterCtnHecDTA50;
    procedure SetSTAAfterInsert(DataSet: TDataSet);
    procedure SetSTAAfterScroll(DataSet: TDataSet);
    procedure Gr2DrawDataCell(Sender: TObject; const Rect: TRect; Field: TField;State: TGridDrawState);
    procedure NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure NavigDTABeforeAction(Sender: TObject; Button: TNavigateBtn);
  private
    { Déclarations privées }
		TotalEffectif : double;
  public
    { Déclarations publiques }
    procedure postGrid;
  end;

implementation

{$R *.dfm}

procedure TfrmStadesBetterave.Gr2DrawDataCell(Sender: TObject; const Rect: TRect; Field: TField; State: TGridDrawState);
begin
(*
	if DBSumList.DataSet.IsEmpty then
		TotalEffectif := 0
	else
		TotalEffectif := DBSumList.SumCollection[0].SumValue;
*)
	 EdtSetTotal.Text :=  FloatToStr(TotalEffectif) ;
end;

procedure TfrmStadesBetterave.NavigDTABeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  gr2.EndEdit;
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

procedure TfrmStadesBetterave.NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TfrmStadesBetterave.postGrid;
begin
	if setSTA.State in [dsInsert,dsEdit] then
		 setSTA.Post;
	if setDTA.State in [dsInsert,dsEdit] then
		 setDTA.Post;
end;

procedure TfrmStadesBetterave.SetSTAAfterInsert(DataSet: TDataSet);
begin
	if dataset.State in [dsInsert,dsEdit] then
		 dataset.Post;
end;

procedure TfrmStadesBetterave.SetSTAAfterScroll(DataSet: TDataSet);
var
	Ctn : TCustomCtnObject;
	CtnTmp : TCustomCtnObject;

begin
	inherited;
	if dataset.State in [dsInsert,dsEdit] then
		 dataset.Post;

(*
	Ctn := MSTA.ObjectItems[setSTA.recno-1];
	if Assigned (Ctn) then
		 begin
			 CtnTmp := Ctn.CtnObjectByClassName (MDTA.ClassName);
			 if Assigned (CtnTmp) then
					begin
            TMasterCtnHecdta50(ctnTmp).IdObjStade := TCustCtnHecSta50(Ctn).IdObjStade;
            MDTA.IdObjStade := TCustCtnHecSta50(Ctn).IdObjStade;
						setDTA.CtnObject := CtnTmp.CtnList.CtnDetail;
						CtnTmp.CtnList.EnabledAddInsert := true;
					end;
		 end;
*)

end;

end.
