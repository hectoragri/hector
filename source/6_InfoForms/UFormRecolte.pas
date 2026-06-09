{ 11/06/2013 21:35:33 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/08/2011 22:12:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.128)  }
unit UFormRecolte;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADETINFO, IniManager, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard,
  ExtCtrls,Constantes,Informations, HeCtn, CtnHecRecolteLib, DB, DBGrids,
  JvExDBGrids, JvDBGrid, dbGridPlus, JvExExtCtrls, JvNetscapeSplitter, Grids,
  dbgridsVert, dbGridVertPlus;

type
  TformRecolte = class(TADetInfo)
    REC: TCtnHECRecolte;
    DREC: TCtnHECRecolte_detail;
    LRec: TCtnObjectList;
    SetREC: TCtnDataSet;
    SREC: TDataSource;
    SetDREC: TCtnDataSet;
    SDREC: TDataSource;
    PanelREC: TPanel;
    grRec: TDBControlGridVert;
    SplitterRec: TJvNetscapeSplitter;
    PanelDREC: TPanel;
    grDRec: TDBControlGrid;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    btnAssistantRec: TToolButton;
    dbnvgrNAVIG: TDBNavigator;
    procedure btnAssistantRecClick(Sender: TObject);
  private
    { Déclarations privées }
  protected
    procedure SetLectureSeule(Value:Boolean); Override;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.dfm}


procedure TformRecolte.btnAssistantRecClick(Sender: TObject);
Var
  Helper:TForm;
  
Begin
  inherited;
//  Helper := TExpertRec.Create(self);
//  (helper as TExpertRec).LocalANA := REC;
//   Helper.ShowModal;
//   Helper.Release;
end;

procedure TFormRecolte.SetLectureSeule(Value: Boolean);
begin
  Inherited;
	ToolBar1.Visible := not Value;
	dbnvgrNAVIG.Visible := not Value;
end;

initialization
  RegisterInformationForm (IDInfoRecolte,TFormRecolte,tfPetit,'REC',TCtnHecRecolte);
finalization
  UnRegisterInformationForm (IDInfoRecolte);
end.
