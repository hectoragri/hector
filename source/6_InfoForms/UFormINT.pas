{ 14/05/2013 15:52:13 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 04/07/2012 20:43:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2005 15:33:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 13/05/2005 18:26:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit UFormINT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO,ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, Db,
  HeCtn, CtnHecInt50Lib, Grids, dbgridsVert, dbGridVertPlus,UMessages,
  Constantes,IniManager, Informations, Vcl.DBGrids, JvExDBGrids, JvDBGrid,
  dbGridPlus, JvExExtCtrls, JvNetscapeSplitter;

type
  TFormINT = class(TADetInfo)
    PageControl1: TPageControl;
    INT: TCtnHECINT50;
    SetINT: TCtnDataSet;
    SINT: TDataSource;
    DINT: TCtnHECDINT50;
    LDINT: TCtnObjectList;
    sDINT: TDataSource;
    setDINT: TCtnDataSet;
    Panel1: TPanel;
    Gr: TDBControlGridVert;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    Panel2: TPanel;
    NAVIG: TDBNavigator;
    grDINT: TDBControlGrid;
    procedure setDINTAfterInsert(DataSet: TDataSet);
    procedure NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
  Protected
   Procedure SetLectureSeule(Value:Boolean);OVerride;
//   PROCEDURE WmStoreInfo(var Msg:TMessage);Message WM_STOREINFO;
  private
    { Déclarations privées}

  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}
USES
  UMAP;
{ TFormINT }

procedure TFormINT.NAVIGBeforeAction(Sender: TObject; Button: TNavigateBtn);
begin
  GrDINT.EndEdit;
  inherited;
  case Button of
    nbInsert :
      begin
        try
          GrDINT.UnselectAll;
          TDBNavigator(sender).Datasource.Dataset.Append;
        except
        end;
        Abort;
      end;
  end;
end;

procedure TFormINT.setDINTAfterInsert(DataSet: TDataSet);
begin
  inherited;
  if dataset.State in [dsInsert,dsEdit] then
     dataset.Post;

end;

procedure TFormINT.SetLectureSeule(Value: Boolean);
begin
   inherited;
   Gr.readOnly:=Value;
end;

(*
procedure TFormINT.WmStoreInfo(var Msg: TMessage);
begin
  INT.STORE;
end;
*)

initialization
  RegisterInformationForm (IDInfoInterculture,TFormINT,tfPetit,'INT',TCtnHecINT50);
finalization
  UnRegisterInformationForm (IDInfoInterculture);
end.
