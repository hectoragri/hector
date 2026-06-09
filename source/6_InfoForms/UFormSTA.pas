{ 26/09/2016 23:51:32 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/03/2016 22:45:54 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/02/2016 23:24:28 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/02/2016 00:40:16 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 29/06/2015 22:04:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 26/04/2012 20:45:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/04/2012 22:17:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/04/2012 23:26:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/04/2012 23:52:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2012 22:14:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/01/2005 10:46:43 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormSTA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls, HeCtn, Db, DBGrids, dbGridPlus,
  Grids, dbgridsVert, dbGridVertPlus, DBSumLst,
  Constantes,JvDBControls, JvExExtCtrls, JvNetscapeSplitter,
  UMessages,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations,
  CtnMasterHecSTA50Lib, CtnHecSTA50Lib,CtnHecDta50Lib;

type

  TFormSTA = class(TADetInfo)
    STA: TCtnHECSTA50;
    DTA: TCtnHECDTA50;
    SetSTA: TCtnDataSet;
    SetDTA: TCtnDataSet;
    SSTA: TDataSource;
    SDTA: TDataSource;
    CtnListATA: TCtnObjectList;
    Panel2: TPanel;
    Gr2: TDBControlGrid;
    NavigDTA: TDBNavigator;
    grDSA: TDBControlGrid;
    NavigSTA: TDBNavigator;
    MSTA: TMasterCtnHecSTA50;
    CtnListSta: TCtnObjectList;
    splStades: TJvNetscapeSplitter;
    DBSumList: TDBSumList;
    MDTA: TMasterCtnHecDTA50;
    Panel1: TPanel;
    EdtSetTotal: TEdit;
    lbTotal: TLabel;
    Panel3: TPanel;
		procedure SetSTAAfterScroll(DataSet: TDataSet);
		procedure SetSTAAfterInsert(DataSet: TDataSet);
		procedure Gr2DrawDataCell(Sender: TObject; const Rect: TRect;
      Field: TField; State: TGridDrawState);
    procedure NavigDTABeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
	private
		{ Déclarations privées }
		TotalEffectif : double;
	public
		{ Déclarations publiques }

	end;

implementation

{$R *.DFM}
 uses
	UMAP;


procedure TFormSTA.Gr2DrawDataCell(Sender: TObject; const Rect: TRect;
  Field: TField; State: TGridDrawState);
begin
	inherited;
	if DBSumList.DataSet.IsEmpty then
		TotalEffectif := 0
	else
		TotalEffectif := DBSumList.SumCollection[0].SumValue;

	 EdtSetTotal.Text :=  FloatToStr(TotalEffectif) ;
end;


procedure TFormSTA.NavigDTABeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormSTA.NavigSTABeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormSTA.SetSTAAfterInsert(DataSet: TDataSet);
begin
	inherited;
	if dataset.State in [dsInsert,dsEdit] then
		 dataset.Post;
end;


procedure TFormSTA.SetSTAAfterScroll(DataSet: TDataSet);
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


initialization
   RegisterInformationForm (IDInfoStadeDeveloppement,TFormSTA,tfPetit,'MSTA',TMasterCtnHecSTA50);
finalization
   UnRegisterInformationForm (IDInfoStadeDeveloppement);
end.
