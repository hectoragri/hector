{ 12/11/2014 23:11:22 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.30)  }
{ 03/01/2014 21:26:09 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 14/05/2013 20:30:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 14/05/2013 17:32:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 14/05/2013 15:52:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 24/08/2005 15:37:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:44:27 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/11/2004 11:13:29 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UFormIND;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  CtnHecOpe50Lib, HeCtn, CtnHecInd50Lib, DBGrids, dbGridPlus, Grids,
  dbgridsVert, dbGridVertPlus,UMessages, UADetInfo,
  Constantes,JvDBControls,
  IniManager, JPSplitr, JvExDBGrids, JvDBGrid, JvExExtCtrls, JvNetscapeSplitter;

type
  TFormIND = class(TADetInfo)
    CtnList: TCtnObjectList;
    SetIND: TCtnDataSet;
    SIND: TDataSource;
    SOPE: TDataSource;
    SetOPE: TCtnDataSet;
    IND: TCtnHECIND50;
    OPE: TCtnHecOpe50;
    Panel2: TPanel;
    Gr1: TDBControlGridVert;
    Gr2: TDBControlGrid;
    NAVIG: TDBNavigator;
    JPSplitter1: TJvNetscapeSplitter;
    procedure Gr2ColExit(Sender: TObject);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure SetOPEBeforeScroll(DataSet: TDataSet);
    procedure SetOPEAfterInsert(DataSet: TDataSet);
    procedure Gr1CloseUp(Sender: TObject; FieldName: string);
  protected
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
uses
  Informations,UMAP;

 { TFormIND }


procedure TFormIND.Gr1CloseUp(Sender: TObject; FieldName: string);
begin
  inherited;
  if SameText(FieldName,'IdModeRecolte') then
     begin
       with Gr1.DataSource.dataset do
       begin
         if State in [dsInsert,dsEdit] then Post;
				 if  FieldByName ('IdModeRecolte').AsInteger = 1000085 then  //MECANIQUE ITB
						 begin
							 FieldByName ('IdModeReception').AsInteger := 936202; //STATION GRIFFON
							 FieldByName ('IdTypeReception').AsInteger := 32203366; //B1 B2 B2-2 B3 B4 RAPE
							 FieldByName('IdLaboratoire').AsInteger :=  4736228 ; //LABO ITB GRIFFON
						 end;
			 end;
		 end;
end;

procedure TFormIND.Gr2ColExit(Sender: TObject);
begin
  with Gr2.DataSource.dataset do
    FieldByName ('Total').AsFloat := FieldByName ('Quantite').AsFloat *FieldByName ('Tarif').AsFloat;
  inherited;
  IND.CalculTotal;
  IND.Refresh;
end;

procedure TFormIND.SetOPEAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormIND.SetOPEBeforeScroll(DataSet: TDataSet);
begin
  inherited;
  if not Gr2.ReadOnly then
     Gr2ColExit(Self);
end;

procedure TFormIND.NAVIGBeforeAction(Sender: TObject;   Button: TNavigateBtn);
begin
  Gr2.EndEdit;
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


initialization
  RegisterInformationForm (IDInfoIndemnites,TFormIND,tfGrand,'IND',TCtnHecIND50);
finalization
  UnRegisterInformationForm (IDInfoIndemnites);
end.
