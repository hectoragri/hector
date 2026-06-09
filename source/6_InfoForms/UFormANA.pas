{ 26/09/2016 22:52:17 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 15/05/2013 21:43:27 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 14/05/2013 17:32:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 24/08/2005 15:05:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/05/2005 11:32:06 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:42:09 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormANA;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaform,UADETInfo, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls,
  CtnHecDna50Lib, HeCtn, Db, CtnHecAna50Lib, DBGrids, dbGridPlus, Grids,
  dbgridsVert, dbGridVertPlus,UMessages, Dictios,IdDictios, CtnHecDic50Lib,
  DictiosCtrls, IniManager, SplitterPanel,
  Constantes,JvDBControls,
  JPSplitr, JvExDBGrids, JvDBGrid, Informations;

type
  TFormANA = class(TADetInfo)
    ANA: TCtnHECANA50;
    SetANA: TCtnDataSet;
    SANA: TDataSource;
    CtnListANA: TCtnObjectList;
    DNA: TCtnHECDNA50;
    SetDNA: TCtnDataSet;
    SDNA: TDataSource;
    Gr1: TDBControlGridVert;
    Panel1: TPanel;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    btnAssistant: TToolButton;
    Gr2: TDBControlGrid;
    JPSplitter1: TJPSplitter;
    btnModeleAnalyseSol: TToolButton;
    dbnvgrNAVIG: TDBNavigator;
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
    procedure btnAssistantClick(Sender: TObject);
    procedure btnModeleAnalyseSolMouseDown(Sender: TObject;
      Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure SetDNAAfterInsert(DataSet: TDataSet);
    procedure dbnvgrNAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
  Protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses
  UMAP,UExpertANA;
 { TFormANA }


procedure TFormANA.SetDNAAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormANA.btnModeleAnalyseSolMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.OBJTemp := setDNA.CtnObject;
end;

procedure TFormANA.dbnvgrNAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormANA.Gr2CloseUp(Sender: TObject;FieldName: String);
begin
  inherited;
(*
  if UpperCase(FieldName)='IDTYPEANALYSE' then
     FillIdUnite (Sender,setDNA);
*)
end;

procedure TFormANA.btnAssistantClick(Sender: TObject);
Var
  Helper:TForm;
Begin
  inherited;
  Helper := TExpertANA.Create(self);
  (helper as TExpertANA).LocalANA := ANA;
   Helper.ShowModal;
   Helper.Release;
end;

initialization
  RegisterInformationForm (IDInfoAnalyseSol,TFormANA,tfPetit,'ANA',TCtnHecAna50);
finalization
  UnRegisterInformationForm (IDInfoAnalyseSol);
end.
