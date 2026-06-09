{ 22/03/2007 19:00:59 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2005 15:54:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 28/01/2005 10:42:26 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 30/01/2004 18:24:27 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UformAzote;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  uaForm,UADETINFO, ComCtrls, ToolWin, DBCtrls, StdCtrls, Wizard, ExtCtrls, HeCtn,
  CtnHecDrl50Lib, Grids, Ctngrids, dbgridsVert, dbGridVertPlus,
  CtnHecLoc50Lib,UMessages, IniManager, JPSplitr, CtnHecAna50Lib, Db,
  CtnHecMrl50Lib, DBGrids, dbGridPlus, CtnHecRel50Lib, CtnHecErl50Lib,
  Constantes,JvDBControls,
  PageControlEx,
  WordImpl,
  WordXP,
  OleServer, JvExDBGrids, JvDBGrid, Informations, Word12_TLB;

type
  TFormAzote = class(TADetInfo)
    DBText2: TDBText;
    Label2: TLabel;
    PC: TPageControlEx;
    TSInfo: TTabSheet;
    TSMesure: TTabSheet;
    TSSynthese: TTabSheet;
    Panel2: TPanel;
    Gr2: TDBControlGrid;
    Navig: TDBNavigator;
    MDRL: TMasterCtnHECDRL50;
    DRL: TCtnHECDRL50;
    CtnList: TCtnObjectList;
    MRL: TCtnHECMRL50;
    SetDRL: TCtnDataSet;
    SetDRLIdLaboratoire: TIntegerField;
    SetDRLDateRealisation: TDateField;
    SetDRLIdentObj: TStringField;
    SetDRLIdObjLoc: TIntegerField;
    SetDRLIdRecord: TIntegerField;
    SetDRLVL0: TFloatField;
    SetDRLDenApp: TFloatField;
    SetDRLPoidsEchant: TFloatField;
    SetDRLSaisieMgParL2: TBooleanField;
    SetDRLUtile: TWordField;
    SetDRLCoefUtile: TFloatField;
    SetMRL: TCtnDataSet;
    SDRL: TDataSource;
    SMRL: TDataSource;
    ANA: TCtnHECANA50;
    Panel1: TPanel;
    JPSplitter1: TJPSplitter;
    Gr1: TDBControlGridVert;
    Gr3: TDBControlGridVert;
    JPSplitter2: TJPSplitter;
    Gr: TDBControlGridVert;
    ERL: TCtnHECERL50;
    SetERL: TCtnDataSet;
    SERL: TDataSource;
    Gr4: TDBControlGridVert;
    REL: TCtnHECREL50;
    setREL: TCtnDataSet;
    SREL: TDataSource;
    ToolButton4: TToolButton;
    procedure VoirTexteClick(Sender: TObject);
    procedure NavigBeforeAction(Sender: TObject; Button: TNavigateBtn);
    procedure ToolButton4Click(Sender: TObject);
  protected
  private
    { Déclarations privées}
    WordObject : TWordObject;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
uses
  WPToolsInterface,Umap, UMAD,uediteur;


procedure TFormAzote.VoirTexteClick(Sender: TObject);
Var
  Editeur:TEditeur;
  TableAff  : TAfficheur;

begin
  TableAff := TAfficheur.Create(Self);
  Editeur := TEditeur(SendMessage(Application.MainForm.handle,WM_ShowEditeur,0,Longint(Caption)));
  try
    MDrl.DoReport (TableAff);
    if TableAff.NombreLigne <> 0 then
       TableAff.Visualise(Editeur.WPRichText);
  finally
    TableAff.Free;
  end;

  //inherited; //mène à un éditeur modal basé sur MES et ne convient pas
end;

procedure TFormAzote.NavigBeforeAction(Sender: TObject; Button: TNavigateBtn);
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

procedure TFormAzote.ToolButton4Click(Sender: TObject);
begin
  inherited;
(*
  try
    WordApp.Connect;
    WordApp.Visible := true;
    MDRL.DoReportInterpretation (WordApp);
  finally
  end;
*)
  try
    if WordObject = nil then
       WordObject := TWordObject.Create(self);
//    WordObject.Application.Connect;
    WordObject.Application.Visible := true;
    MDRL.DoReportInterpretation (WordObject);
  finally
  end;
end;

initialization
  RegisterInformationForm (IDInfoInterReliquatAzote,TFormAzote,tfGrand,'MDRL',TMasterCtnHecDRL50);
finalization
  UnRegisterInformationForm (IDInfoInterReliquatAzote);
end.
