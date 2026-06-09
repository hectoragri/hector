{ 23/05/2012 21:39:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:13:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:46:02 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormSEM;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADetInfo,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecSem50Lib, Grids, dbgridsVert, dbGridVertPlus,UMessages,
  IniManager, CtnHecPro50Lib, DBGrids,
  Constantes,JvDBControls,
  dbGridPlus, JPSplitr, JvExDBGrids, JvDBGrid, Informations, JvExExtCtrls,
  JvNetscapeSplitter;

type
  TFormSEM = class(TADetInfo)
    Gr: TDBControlGridVert;
    SEM: TCtnHECSEM50;
    SetSEM: TCtnDataSet;
    SSEM: TDataSource;
    Panel1: TPanel;
    Gr2: TDBControlGrid;
    CtnListPRO: TCtnObjectList;
    PRO: TCtnHECPRO50;
    SPRO: TDataSource;
    setPRO: TCtnDataSet;
    ToolBar1: TToolBar;
    ToolButton4: TToolButton;
    NAVIG: TDBNavigator;
    JPSplitter1: TJvNetscapeSplitter;
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure Gr2CloseUp(Sender: TObject; FieldName: String);
    procedure ToolButton4MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  Protected
    
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;

implementation

{$R *.DFM}

uses
  UMap,DictiosCtrls,Dictios;

{ TFormSEM }

procedure TFormSEM.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormSEM.Gr2CloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if UpperCase(FieldName)='IDPRODUIT' then
     FillIdUnite (Sender,setPRO);
end;

procedure TFormSEM.ToolButton4MouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  MAP.ObjTEmp := PRO;
end;

initialization
	RegisterInformationForm (IDInfoSemence,TFormSEM,tfPetit,'SEM',TCtnHecSEM50);
	RegisterInformationForm (IDInfoSemence2,TFormSEM,tfPetit,'SEM',TMasterCtnHECSEM50);
finalization
	UnRegisterInformationForm (IDInfoSemence);
	UnRegisterInformationForm (IDInfoSemence2);
end.
