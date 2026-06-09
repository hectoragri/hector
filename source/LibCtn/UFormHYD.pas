unit UFormHYD;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBGrids, dbGridPlus, Grids, dbgridsVert, dbGridVertPlus, ComCtrls,
  ToolWin, DBCtrls, StdCtrls, ExtCtrls, HeCtn, CtnHecMrl50Lib,
  CtnHecDrl50Lib;

type
  TFormHYD = class(TForm)
    DRL: TCtnHECDRL50;
    HYD: TCtnHECHYD50;
    CtnObjectList1: TCtnObjectList;
    SetDRL: TCtnDataSet;
    setHYD: TCtnDataSet;
    SDRL: TDataSource;
    SHYD: TDataSource;
    Splitter1: TSplitter;
    Panel1: TPanel;
    Label1: TLabel;
    DBText1: TDBText;
    ToolBar1: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    Gr1: TDBControlGridVert;
    Gr2: TDBControlGrid;
    Panel2: TPanel;
    Label2: TLabel;
    ToolBar2: TToolBar;
    ToolButton9: TToolButton;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton4: TToolButton;
    ToolButton8: TToolButton;
    ToolButton3: TToolButton;
    ToolButton5: TToolButton;
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;

var
  FormHYD: TFormHYD;

implementation

{$R *.DFM}
USES UMAP,UMAD,Informations;

procedure TFormHYD.NOClick(Sender: TObject);
begin
  CLOSE;
end;

procedure TFormHYD.OKClick(Sender: TObject);
begin
  DRL.Store;
  Hyd.store;
  Close;
end;

procedure TFormHYD.FormClose(Sender: TObject; var Action: TCloseAction);
begin
   OK.Enabled:=False;
   No.Enabled:=False;
   ToolBar2.Visible:=FALSE;
   GR1.ReadOnly:=TRUE;
   Gr2.ReadOnly:=TRUE;
end;

procedure TFormHYD.FormShow(Sender: TObject);
begin
   IF Parent<>NIL THEN EXIT;
   OK.Enabled:=True;
   No.Enabled:=True;
   ToolBar2.Visible:=True;
   GR1.ReadOnly:=False;
   Gr2.ReadOnly:=False;
end;
  initialization
  RegisterInformationForm (IdInfoProfilHydrique,TFormHYD,'DRL');
end.
