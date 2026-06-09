unit UAnalyseStat;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, Grids, dbgridsVert, HeCtn, CtnHecCar50Lib, CtnMasterHecTyp50Lib,
  ExtCtrls, StdCtrls, CheckLst, ComCtrls, ToolWin, CtnHecOrd50Lib,
  CtnHecDis50Lib, DBCtrls;

type
  TanalyseStat = class(TForm)
    Cadran: TPanel;
    ToolBar5: TToolBar;
    Panel1: TPanel;
    CheckListBox1: TCheckListBox;
    Splitter1: TSplitter;
    CtnDataSet1: TCtnDataSet;
    DBGridVert1: TDBGridVert;
    CtnDataSet1IdTestStatistique: TIntegerField;
    CtnDataSet1Seuil: TWordField;
    CtnDataSet1EditionResidu: TBooleanField;
    CtnDataSet1EditionStat: TBooleanField;
    CtnDataSet1EditionClasse: TBooleanField;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    Label1: TLabel;
    DBText1: TDBText;
     procedure ToolButton2Click(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
 USES Umap,UMAD;



procedure TanalyseStat.ToolButton2Click(Sender: TObject);
begin
  close;
end;

end.
