{ 15/05/2013 09:22:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 22/08/2010 16:50:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 16/04/2007 18:41:06 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/08/2005 17:31:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 02/08/2005 17:30:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 01/08/2005 18:57:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit UAssistantStat;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UAAssistant, Grids, dbgridsVert, dbGridVertPlus, ComCtrls,
  EnhListView, ExtListView, CtnListView, JvWizard, DB, HeCtn,
  CtnHecRap50Lib, IniManager, JvWizardRouteMapNodes, JvExControls,
  JvComponent, StdCtrls;

type
  TAssistantStat = class(TAssistant)
    DSRAP: TDataSource;
    RAP: TCtnHECRAP50;
    SetRAP: TCtnDataSet;
    ChoixDonnees: TJvWizardInteriorPage;
    ListeDonnees: TCtnListView;
    JvWizardInteriorPage2: TJvWizardInteriorPage;
    GridCAR: TDBControlGridVert;
    JvWizardInteriorPage3: TJvWizardInteriorPage;
    ListeCovariables: TCtnListView;
    chkReinit: TCheckBox;
    procedure ListeDonneesChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure WizardFinishButtonClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure WizardSelectNextPage(Sender: TObject;
      FromPage: TJvWizardCustomPage; var ToPage: TJvWizardCustomPage);
    procedure FormShow(Sender: TObject);
    procedure ListeDonneesChanging(Sender: TObject; Item: TListItem;
      Change: TItemChange; var AllowChange: Boolean);
    procedure ListeCovariablesChangeCheck(Sender: TObject; Item: TListItem;
      Change: TItemChange);
    procedure ListeCovariablesChanging(Sender: TObject; Item: TListItem;
      Change: TItemChange; var AllowChange: Boolean);
  private
    { Déclarations privées }
    procedure InternalChargeDonneesSynthese;
    function AccesPossible (NoD : integer) : boolean;
  public
    { Déclarations publiques }
    ChargeDonneesSynthese : boolean;
  end;


implementation

uses
  CtnSysTools,UMessagesDialogs,ObjetsStatutLib,
  Constantes,CtnHecTys50Lib,UMAD, UMadLogin;

{$R *.dfm}


const
  Option1 : array[0..1] of integer=(0,1);
  Option2 : array[0..2] of integer=(1,2,3);
  Option3 : array[0..2] of integer=(1,2,4);

procedure TAssistantStat.ListeCovariablesChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
var
  i : integer;

begin
  inherited;
  i := ListeCovariables.Items.IndexOf(Item);
  Mad.Ess.ListeCovariables.SetListItemsOrdreEdition (ListeCovariables,I+1,Item.Checked,true);
end;

procedure TAssistantStat.ListeCovariablesChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
var
  i : integer;

begin
  inherited;
  if not (sender is TCtnListView) then exit;
  i := TCtnListView(Sender).Items.IndexOf(Item);
  if (not (sender as TCtnListView).Updating) then
     case Change of
       ctState	:
         AllowChange := AccesPossible(i+1);
     end;
end;

procedure TAssistantStat.ListeDonneesChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
var
  i : integer;

begin
  inherited;
  if not (sender is TCtnListView) then exit;
  i := TCtnListView(Sender).Items.IndexOf(Item);
  if (not (sender as TCtnListView).Updating) then
     case Change of
       ctState	:
         AllowChange := AccesPossible(i+1);
     end;
end;

procedure TAssistantStat.ListeDonneesChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
var
  i : integer;

begin
  inherited;
  i := ListeDonnees.Items.IndexOf(Item);
  if not (ssshift in KeyboardStateToShiftState) then
  Mad.Ess.ListeTravail.SetListItemsOrdreEdition (ListeDonnees,I+1,Item.Checked,true);
  Mad.Ess.ListeTravail.MultipleSelect (ListeDonnees, item,KeyboardStateToShiftState,false);



  if ListeDonnees.GetSelCount > 0 then
     begin
       wizard.ActivePage.EnableButton(bkNext,true);
       wizard.ActivePage.VisibleButtons := wizard.ActivePage.VisibleButtons +[bkFinish];
       wizard.ActivePage.EnableButton(bkFinish,true);
       wizard.ActivePage.EnableButton(bkCancel,true);
     end
   else
     begin
       wizard.ActivePage.EnableButton(bkNext,false);
       wizard.ActivePage.VisibleButtons := wizard.ActivePage.VisibleButtons -[bkFinish];
       wizard.ActivePage.EnableButton(bkCancel,true);
       wizard.ActivePage.EnableButton(bkFinish,false);
     end;

end;

procedure TAssistantStat.WizardFinishButtonClick(Sender: TObject);
begin
  inherited;
  MAD.Ess.InformationRapport.CopyContentFrom (RAP);
  try
    RAP.Store;
  except
  end;
  Mad.Ess.ListeTravail.CopySelFrom (ListeDonnees.GetSelection);
end;

procedure TAssistantStat.FormCreate(Sender: TObject);
begin
  inherited;
//  SetPagesVisibles(option1,true);

  ConfirmCancel := false;
  if not Mad.Ess.DispositifValide then
     begin
       MessageErreur (_(ids_10083)+' '+_(ids_10084));
       LibereMessageAction;
       exit;
     end;

(*
  Mad.Ess.InformationRapport.IdentObj := MAD.Ess.IdentObj;
  RAP.CopyContentFrom (Mad.Ess.InformationRapport);
  RAP.Load;
  Mad.Ess.FicheImplantation := Mad.Bib;
  Mad.Ess.ListeTravail.CreeDonneeCalculee(Mad.Ess.Donnees,false);
  if ChargeDonneesSynthese then
     begin
       InternalChargeDonneesSynthese;

     end;
  Mad.Ess.ListeTravail.AsListItems (ListeDonnees,ChargeDonneesSynthese,true);
  Mad.Ess.ListeTravail.AsListItems (ListeCovariables,false,true);
*)
end;

procedure TAssistantStat.InternalChargeDonneesSynthese;
var
  Obj : TMasterCtnHecTys502;

begin
  obj := TMasterCtnHecTys502.CreateWithDataset(self);
  try
    Obj.CreateCtnLink := true;
    Obj.IdentObj := Mad.Ess.IdentObj;
    Obj.Load;
    Mad.Ess.ListeTravail.InitSelOrdre (obj);

  finally
    Obj.Free;
  end;
end;

procedure TAssistantStat.WizardSelectNextPage(Sender: TObject; FromPage: TJvWizardCustomPage; var ToPage: TJvWizardCustomPage);
begin
  inherited;
  if (bkFinish in FromPage.VisibleButtons) then
     ToPage.VisibleButtons := ToPage.VisibleButtons + [bkFinish];
  ToPage.EnableButton (bkNext,(bkNext in FromPage.EnabledButtons));
(*
  ToPage.VisibleButtons := FromPage.VisibleButtons;
  ToPage.EnabledButtons := FromPage.EnabledButtons;
*)
end;

procedure TAssistantStat.FormShow(Sender: TObject);
begin
  inherited;

  Mad.Ess.InformationRapport.IdentObj := MAD.Ess.IdentObj;
  RAP.CopyContentFrom (Mad.Ess.InformationRapport);
  RAP.Load;
  RAP.IdTypeAnalyse := 0;
  RAP.IdDispositif := MAD.ESS.Description.IdDispositif;
  Mad.Ess.FicheImplantation := Mad.Bib;
  Mad.Ess.ListeTravail.CreeDonneeCalculee(Mad.Ess.Donnees,false);
  Mad.Ess.ListeCovariables.CopyAllContentFrom(Mad.ESS.ListeTravail);
  if ChargeDonneesSynthese then
     begin
       InternalChargeDonneesSynthese;

     end;
  Mad.Ess.ListeTravail.AsListItems (ListeDonnees,ChargeDonneesSynthese,true);
  Mad.Ess.ListeCovariables.AsListItems (ListeCovariables,false,true);
end;

function TAssistantStat.AccesPossible (NoD : integer) : boolean;
begin
  if Mad.Ess.ListeTravail[NoD] = nil then exit;
  with Mad.Ess.ListeTravail[NoD] do
  Result := ((IdTypeAcces=0 )
     or (IdTypeAcces=idTypeAccesAuteur) and (MadLogin.Param.IdUtilisateur= IdAuteur)
     or ((idTypeAcces = idTypeAccesGroupe) and MadLogin.Param.isITB ));
end;


end.
