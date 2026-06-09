{ 18/11/2014 23:12:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 22/08/2010 16:50:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 12/11/2004 17:40:41 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/11/2004 18:13:01 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 02/11/2004 09:42:44 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 27/10/2004 17:14:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 18:23:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UExpertSTAT;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls, StdCtrls,
  Grids, dbgridsVert, dbGridVertPlus,
  CtnListView, Db, HeCtn, CtnHecCar50Lib, CtnHecRap50Lib, IniManager,
  EnhListView, ExtListView, ExpertManager;

type
  TExpertSTAT = class(TAexpert)
    TabSheet2: TTabSheet;
    Panel2: TPanel;
    GridCAR: TDBControlGridVert;
    DSRAP: TDataSource;
    SetRAP: TCtnDataSet;
    RAP: TCtnHECRAP50;
    ListeDonnees: TCtnListView;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    Panel4: TPanel;
    Panel5: TPanel;
    ListeCovariables: TCtnListView;
    ExpertManager: TExpertManager;
    procedure FormCreate(Sender: TObject);
    procedure ListeDonneesChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure btn_okClick(Sender: TObject);
    procedure ListeCovariablesKeyPress(Sender: TObject; var Key: Char);
    procedure ListeDonneesKeyPress(Sender: TObject; var Key: Char);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
  end;



implementation

{$R *.DFM}

uses CtnSysTools,UMessagesDialogs,ObjetsStatutLib, UMAD,
     WPToolsInterface,uediteur,UMessages, UMAP;

const
  Option1 : array[0..1] of integer=(1,2);
  Option2 : array[0..2] of integer=(1,2,3);
  Option3 : array[0..2] of integer=(1,2,4);

procedure TExpertSTAT.FormCreate(Sender: TObject);
begin
  inherited;
  ExpertManager.SetDefilement(Option1);
  ConfirmCancel := false;
  if not Mad.Ess.DispositifValide then
     begin
       MessageErreur (_(ids_10083)+' '+_(ids_10084));
       LibereMessageAction;
       exit;
     end;

  Mad.Ess.InformationRapport.IdentObj := MAD.Ess.IdentObj;
  RAP.CopyContentFrom (Mad.Ess.InformationRapport);
  RAP.Load;
  Mad.Ess.FicheImplantation := Mad.Bib;
  Mad.Ess.ListeTravail.CreeDonneeCalculee(Mad.Ess.Donnees,false);
  Mad.Ess.ListeTravail.AsListItems (ListeDonnees,false,true);
  Mad.Ess.ListeTravail.AsListItems (ListeCovariables,false,true);
end;

procedure TExpertSTAT.ListeCovariablesKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : Mad.Ess.Donnees.MultipleSelect (ListeCovariables, nil,KeyboardStateToShiftState,false);
  end;
end;

procedure TExpertSTAT.ListeDonneesChangeCheck(Sender: TObject;Item: TListItem; Change: TItemChange);
var
  i : integer;

begin
  inherited;
  i := ListeDonnees.Items.IndexOf(Item);
  Mad.Ess.ListeTravail.SetListItemsOrdreEdition (ListeDonnees,I+1,Item.Checked,true);
  Mad.Ess.ListeTravail.MultipleSelect (ListeDonnees, item,KeyboardStateToShiftState);

  if ListeDonnees.GetSelCount > 0 then
     begin
       btn_neste.enabled := true;
       btn_Ok.enabled := true;
     end
   else
     begin
       btn_neste.enabled := false;
       btn_Ok.enabled := false;
     end;
end;

procedure TExpertSTAT.ListeDonneesKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : Mad.Ess.Donnees.MultipleSelect (ListeDonnees, nil,KeyboardStateToShiftState,false);
  end;
end;

procedure TExpertSTAT.btn_okClick(Sender: TObject);
begin
  MAD.Ess.InformationRapport.CopyContentFrom (RAP);
  try
    RAP.Store;
  except
  end;
  Mad.Ess.ListeTravail.CopySelFrom (ListeDonnees.GetSelection);
  inherited;
end;

end.
