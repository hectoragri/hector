{ 07/11/2015 11:39:04 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 28/11/2010 19:20:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/11/2010 00:20:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 24/08/2010 08:25:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/08/2010 16:50:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2010 14:15:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/05/2008 11:16:02 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/11/2004 18:12:59 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 29/10/2004 16:17:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
unit UExpertRAP;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,Umessages, Grids,
  dbgridsVert, StdCtrls, DBCtrls, Db, HeCtn, CtnHecRap50Lib,
  dbGridVertPlus, CtnListView, CtnHecLoc50Lib, CtnHecBib50Lib, CtnTreeView,
  ObjetsBlocDefEssai, Mask, IniManager, EnhListView, ExtListView;

type
  TExpertRAP = class(TAexpert)
    EdiAdresseExperimentateurs: TDBCheckBox;
    EdiEtiquettesVisite: TCheckBox;
    EdiDescriptionDispositif: TDBCheckBox;
    EdiImplantationEssai: TDBCheckBox;
    TSInformations: TTabSheet;
    TSDonnees: TTabSheet;
    TSParamCalcul: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    EdiPlanDeVisite: TCheckBox;
    Panel5: TPanel;
    gr: TDBControlGridVert;
    CBClassement: TComboBox;
    CBIndice: TComboBox;
    RAP: TCtnHECRAP50;
    setRAP: TCtnDataSet;
    sRAP: TDataSource;
    setRAPIdentObj: TStringField;
    setRAPIdRecord: TIntegerField;
    setRAPIdTestStatistique: TIntegerField;
    setRAPSeuil: TWordField;
    setRAPEditionResidu: TBooleanField;
    setRAPEditionStat: TBooleanField;
    setRAPIndiceTableau: TBooleanField;
    setRAPEditionClasse: TBooleanField;
    setRAPIdRefDonneeClasser: TIntegerField;
    setRAPIdDonneeClasser: TIntegerField;
    setRAPIdRefDonneeIndicer: TIntegerField;
    setRAPIdDonneeIndicer: TIntegerField;
    setRAPEditionProtocole: TBooleanField;
    setRAPEditionDispositif: TBooleanField;
    setRAPEditionDonnees: TBooleanField;
    setRAPEditionInformations: TBooleanField;
    setRAPEditionImplantation: TBooleanField;
    setRAPEditionExperimentateur: TBooleanField;
    ListViewDonnee: TCtnListView;
    EdiProtocole: TDBCheckBox;
    EdiInformations: TDBCheckBox;
    EdiMesuresEtObservations: TDBCheckBox;
    setRAPEditionNumeroObjet: TBooleanField;
    setRAPEditionNomObtenteur: TBooleanField;
    Label1: TLabel;
    Label2: TLabel;
    setRAPEditionNumeroLot: TBooleanField;
    chkSauveRapport: TCheckBox;
    EdiGrilleDeVisite: TCheckBox;
    ListeInformations: TCtnListView;
    procedure FormShow(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure ListViewDonneeChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure EdiImplantationEssaiClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure ListViewDonneeChanging(Sender: TObject; Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
    procedure ListViewDonneeKeyPress(Sender: TObject; var Key: Char);
    procedure ListeInformationsChangeCheck(Sender: TObject; Item: TListItem;Change: TItemChange);
    procedure ListeInformationsKeyPress(Sender: TObject; var Key: Char);
    procedure ListeInformationsColumnClick(Sender: TObject; Column: TListColumn);
//    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées}
    Function PermetSuite:BOOLEAN;
    Function PermetValidation:Boolean;
  public
    { Déclarations publiques}
    EssaiTmp : TCtnDefEssai;
    ShowGrilleVisite : boolean;
    function Description : string;
  end;


implementation

{$R *.DFM}
Uses
  UMAP,
  constantes,
  CtnSysTools,UMessagesDialogs,
  ObjetsStatutLib, UMADLoginHector;

CONST //Numéros de pages TTabSheet =>(Ne pas changer les valeurs des cstes)
  VALIDE=1;
  NONVALIDE=0;
  CPAGEACCUEIL=0;
  CPAGEINFOS=1;
  CPAGESELECTIONDONNEES=2;
  CPAGEPARAMETRESCALCUL=3;

procedure TExpertRAP.FormShow(Sender: TObject);
begin
	PC.ActivePage :=  TSParametres;
  ConfirmCancel := false;
  if not ShowGrilleVisite then
     begin
       RAP.IdentObj := EssaiTmp.Identobj;
       RAP.Load;
       if not RAP.LoadResult then
          RAP.IdentObj := EssaiTmp.Identobj;
       EssaiTmp.InformationRapport.copyContentFrom(RAP);
			 TSParametres.Visible := true;
			 PC.ActivePage :=  TSParametres;
     end
   else
     begin
       TSParametres.Visible := false;
       EdiGrilleDeVisite.Checked := true;
       EdiMesuresEtObservations.Checked := true;
       cbClassement.Visible := false;
			 cbIndice.Visible := false;
       btn_nesteClick(Sender);
       PC.ActivePage :=  TSDonnees;
     end;
     
  inherited;

  Btn_Neste.Enabled := PermetSuite;
  if Btn_Neste.Enabled then
     Btn_OK.Enabled:=False
   else
     Btn_OK.Enabled := PermetValidation;
end;


procedure TExpertRAP.ListeInformationsChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  inherited;
  EssaiTmp.SelectionInformation.MultipleSelect (ListeInformations, item,KeyboardStateToShiftState,false);
end;

procedure TExpertRAP.ListeInformationsColumnClick(Sender: TObject;Column: TListColumn);
begin
  inherited;
  EssaiTmp.SelectionInformation.CtnParentList.SortBy(Column.Caption+';datecreation:desc');
end;

procedure TExpertRAP.ListeInformationsKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : EssaiTmp.SelectionInformation.MultipleSelect (TCtnListView(Sender), nil,KeyboardStateToShiftState+[ssshift],true);
  end;
end;

procedure TExpertRAP.ListViewDonneeChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
var
  i : integer;
  
begin
  inherited;
  if not (sender is TCtnListView) then exit;
  i := TCtnListView(Sender).Items.IndexOf(Item);
  if not (ssshift in KeyboardStateToShiftState) then
  EssaiTmp.ListeTravail.SetListItemsOrdreEdition (TCtnListView(Sender),I+1,Item.Checked,true);
  EssaiTmp.ListeTravail.MultipleSelect (TCtnListView(Sender), item,KeyboardStateToShiftState,true);

  if TCtnListView(Sender).GetSelCount > 0 then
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

procedure TExpertRAP.ListViewDonneeChanging(Sender: TObject;Item: TListItem; Change: TItemChange; var AllowChange: Boolean);
var
  i : integer;

begin
  inherited;
  if not (sender is TCtnListView) then exit;
  i := TCtnListView(Sender).Items.IndexOf(Item);
  if (not (sender as TCtnListView).Updating) then
     case Change of
       ctState	:
         AllowChange := EssaiTmp.ListeTravail.AccesPossible(i+1);
     end;
end;

procedure TExpertRAP.ListViewDonneeKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
   ^A : EssaiTmp.ListeTravail.MultipleSelect (TCtnListView(Sender), nil,KeyboardStateToShiftState+[ssshift],true);
  end;
end;

(*
function TExpertRAP.AccesPossible (NoD : integer) : boolean;
begin
  if EssaiTmp.ListeTravail[NoD] = nil then exit;
  with EssaiTmp.ListeTravail[NoD] do
  Result := DonneeValide and ((IdTypeAcces=0 )
     or (IdTypeAcces=idTypeAccesAuteur) and (MadLoginHector.Param.IdUtilisateur= IdAuteur)
     or ((idTypeAcces = idTypeAccesGroupe) and MadloginHector.Param.isITB ));
end;
*)

function TExpertRAP.PermetValidation: Boolean;
begin
  Result := false;
  if EdiAdresseExperimentateurs.Checked OR
     EdiEtiquettesVisite.Checked Or
		 EdiProtocole.Checked Or
     EdiDescriptionDispositif.Checked Or
     EdiImplantationEssai.Checked Or
     EdiInformations.Checked Or
     EdiMesuresEtObservations.Checked Or
     EdiGrilleDeVisite.Checked Or
     EdiPlanDeVisite.Checked then
     result:=True;
end;

function TExpertRAP.PermetSuite: boolean;
begin
  result:=false;
  if EdiInformations.Checked Or
     EdiMesuresEtObservations.Checked Or
     EdiGrilleDeVisite.Checked Or
		 EdiPlanDeVisite.Checked Or
		 EdiDescriptionDispositif.Checked then
     result:=True;
end;

procedure TExpertRAP.EdiImplantationEssaiClick(Sender: TObject);
begin
  inherited;
  Btn_Neste.Enabled:=PermetSuite;
  Btn_OK.Enabled:=Not PermetSuite;
end;

procedure TExpertRAP.btn_nesteClick(Sender: TObject);
Var // accès au bouton<=>Case cochée
 IdxSuiv : Integer;
 DonTemp : integer;
 L : TStringList;

begin
	Btn_Forrige.Enabled := true;

	//Par défaut : toute les feuilles sont cachés
	TSDonnees.Tag := NONVALIDE;
	TSInformations.Tag := NONVALIDE;
	TSParamCalcul.Tag := NONVALIDE;

	if (EdiMesuresEtObservations.Checked and EdiMesuresEtObservations.Visible) Or
		 (EdiGrilleDeVisite.Checked and EdiGrilleDeVisite.Visible) Or
		 (EdiPlanDeVisite.Checked and EdiPlanDeVisite.Visible)
	 Then TSDonnees.Tag := VALIDE;

	if (EdiInformations.Checked and EdiInformations.Visible)
	 Then TSInformations.Tag := VALIDE;

	if (EdiMesuresEtObservations.Checked and EdiMesuresEtObservations.Visible) Or
		 (EdiDescriptionDispositif.Checked and EdiDescriptionDispositif.Visible)
	 Then TSParamCalcul.Tag := VALIDE;

	IdxSuiv:=PC.activePage.pageindex;

  repeat
      Inc(Idxsuiv);
	until (PC.Pages[IdxSuiv].Tag<>NONVALIDE) Or (IdxSuiv=PC.pageCount-1);

  if (IdxSuiv=PC.PageCount-1) then
     begin
       Btn_OK.Enabled:=True;
       Btn_Neste.Enabled:=False;//On est a la fin
       PC.activepage:=Pc.pages[IDxSuiv];
     end
    else
     begin
       PC.activepage:=Pc.pages[IDxSuiv];
       repeat
         Inc(Idxsuiv);
       until (PC.Pages[IdxSuiv].Tag<>NONVALIDE) Or (IdxSuiv=PC.pageCount-1);
       if (PC.Pages[IdxSuiv].Tag=NONVALIDE) and (IdxSuiv=PC.PageCount-1) then
          begin
            Btn_OK.Enabled:=True;
            Btn_Neste.Enabled:=False;//On est a la fin
          end
        else
          Btns; //Méthode héritée (ccerne les boutons.Enabled)
     end;
     //ci-dessus gestion défilement pur
     //ci dessous Trt des infos

  case PC.Activepage.pageIndex of
  CPAGEINFOS :  //page infos
     Begin
       EssaiTmp.SelectionInformation.Load;
       IF EssaiTmp.SelectionInformation.CtnParentList.count = 0 then
//          showmessage('Il n''y a aucune information')
        else
          begin
            EssaiTmp.SelectionInformation.AsListItems(ListeInformations); //Remplit le TreeView
          end;
     end;
  CPAGESELECTIONDONNEES:  //page Données
     Begin
       EssaiTmp.ChargeListeDonnee;
       EssaiTmp.ListeTravail.CreeDonneeCalculee(EssaiTmp.Donnees,false);
       EssaiTmp.ListeTravail.AsListItems (ListViewDonnee,false,true);
     end;
  CPAGEPARAMETRESCALCUL :
     begin

       EssaiTmp.ListeTravail.AsStringList(CBClassement.Items,false,false);
       CBClassement.Items.Insert (0,'');
       DonTemp := 1+EssaiTmp.ListeTravail.AtCle (RAP.IdRefDonneeClasser,RAP.IdDonneeClasser);
       if DonTemp > 0 then
          CBClassement.Text := CBClassement.Items[DonTemp]
         else
           CBClassement.Text := '';

       EssaiTmp.ListeTravail.AsStringList(CBIndice.Items,false,false);
       CBIndice.Items.Insert (0,'');
       DonTemp := 1+EssaiTmp.ListeTravail.AtCle (RAP.IdRefDonneeIndicer,RAP.IdDonneeIndicer);

       if DonTemp > 0 then
          CBIndice.Text := CBIndice.Items[DonTemp]
         else
           CBIndice.Text := '';
     end;
  end;
end;

procedure TExpertRAP.btn_forrigeClick(Sender: TObject);
var // accès au bouton<=>Case cochée
 IdxPreced:Integer;

begin
  Btn_OK.enabled := false; // Si on n'est pas au bout, interdit de valider
  Btn_Neste.Enabled:=True;
  IdxPreced:=PC.ActivePage.PageIndex;
  Repeat
     Dec(IdxPreced);
  until (PC.Pages[IdxPreced].Tag<>NONVALIDE) Or (IdxPreced=0);

  PC.ActivePage:=PC.Pages[IdxPreced];
  if IdxPreced = 0 then Btn_Forrige.Enabled:=false;
end;

procedure TExpertRAP.btn_okClick(Sender: TObject);
var
  i,j : integer;
  indexTemp : integer;
  f : TCustCtnHecLoc50;

begin
  if not PermetValidation then
     begin
       Close;
       Exit;
     end;


  EssaiTmp.ListeTravail.CopySelFrom (ListViewDonnee.GetSelection);

  try
    RAP.CtnDataset.Edit;
    RAP.CtnDataSet.Post;
  except
  end;

  IndexTemp := CBClassement.Items.IndexOf (CBClassement.Text)-1;
  if not EssaiTmp.Listetravail.isInSelection (IndexTemp) then
     IndexTemp := 0;

  if IndexTemp <> 0 then
     with EssaiTmp.ListeTravail [IndexTemp+1] do
     begin
       RAP.IdDonneeClasser := IdRecord;
       RAP.IdRefDonneeClasser := IdTypeDonnee;
     end
   else
     begin
       RAP.IdDonneeClasser := 0;
       RAP.IdRefDonneeClasser := 0;
     end;

  IndexTemp := CBIndice.Items.IndexOf (CBIndice.Text)-1;
   if not EssaiTmp.Listetravail.isInSelection (IndexTemp) then
      IndexTemp := 0;

   if IndexTemp <> 0 then
      with EssaiTmp.ListeTravail [IndexTemp+1] do
      begin
        RAP.IdDonneeIndicer := IdRecord;
        RAP.IdRefDonneeIndicer := IdTypeDonnee;
      end
    else
      begin
        RAP.IdDonneeIndicer := 0;
        RAP.IdRefDonneeIndicer := 0;
      end;

  EssaiTmp.SelectionInformation.Selection := ListeInformations.GetSelection;
(*
  if Assigned (EssaiTmp.SelectionInformation.Selection) then
     for i := 0 to EssaiTmp.SelectionInformation.Selection.Count - 1 do
      begin
        j := EssaiTmp.SelectionInformation.Selection.Selections[i];
        f := TCustCtnHecLoc50(ctnTV.Items[j].Data);
        EssaiTmp.SelectionInformation.Selection.Selections[i] := EssaiTmp.SelectionInformation.CtnParentList.IndexOfObject(f);
      end;
*)

	with EssaiTmp.InformationRapport do
	begin
		EditionPlanVisite := EdiPlanDeVisite.Checked;
    EditionGrilleVisite := EdiGrilleDeVisite.Checked;
		EditionEtiquettes := EdiEtiquettesVisite.Checked;
		CopyContentFrom (RAP);
		Sauverapport := chkSauveRapport.Checked;
	end;

  try
    if not ShowGrilleVisite then RAP.Store;
  except
  end;
  inherited;
end;

function TExpertRAP.Description : string;
begin
  Result := '';
end;

end.
