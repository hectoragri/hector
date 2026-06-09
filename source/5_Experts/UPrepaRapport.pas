unit UPrepaRapport;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UAEXPERT, ComCtrls, Buttons, ToolWin, Wizard, ExtCtrls,Umessages, Grids,
  dbgridsVert, CheckLst, StdCtrls, DBCtrls, Db, HeCtn, CtnHecRap50Lib,
  dbGridVertPlus, CtnListView, CtnHecLoc50Lib, CtnHecBib50Lib;

type
  TPrepaRapport = class(TAexpert)
    EdiAdresseExperimentateurs: TDBCheckBox;
    EdiEtiquettesVisite: TCheckBox;
    EdiDescriptionDispositif: TDBCheckBox;
    EdiImplantationEssai: TDBCheckBox;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    Panel2: TPanel;
    Panel4: TPanel;
    EdiInformations: TCheckBox;
    EdiMesuresEtObservations: TCheckBox;
    EdiPlanDeVisite: TCheckBox;
    TreeView1: TTreeView;
    TabSheet5: TTabSheet;
    Panel6: TPanel;
    CheckListBox2: TCheckListBox;
    Panel5: TPanel;
    DBControlGridVert1: TDBControlGridVert;
    ComboBox1: TComboBox;
    ComboBox2: TComboBox;
    RAP: TCtnHECRAP50;
    CtnDataSet1: TCtnDataSet;
    DataSource1: TDataSource;
    CtnDataSet1IdentObj: TStringField;
    CtnDataSet1IdRecord: TIntegerField;
    CtnDataSet1IdTestStatistique: TIntegerField;
    CtnDataSet1Seuil: TWordField;
    CtnDataSet1EditionResidu: TBooleanField;
    CtnDataSet1EditionStat: TBooleanField;
    CtnDataSet1IndiceTableau: TBooleanField;
    CtnDataSet1EditionClasse: TBooleanField;
    CtnDataSet1IdRefDonneeClasser: TIntegerField;
    CtnDataSet1IdDonneeClasser: TIntegerField;
    CtnDataSet1IdRefDonneeIndicer: TIntegerField;
    CtnDataSet1IdDonneeIndicer: TIntegerField;
    CtnDataSet1EditionProtocole: TBooleanField;
    CtnDataSet1EditionDispositif: TBooleanField;
    CtnDataSet1EditionDonnees: TBooleanField;
    CtnDataSet1EditionInformations: TBooleanField;
    CtnDataSet1EditionImplantation: TBooleanField;
    CtnDataSet1EditionExperimentateur: TBooleanField;
    ListView: TCtnListView;
    EdiProtocole: TDBCheckBox;
    procedure btn_okClick(Sender: TObject);
    procedure ListViewChangeCheck(Sender: TObject; Item: TListItem;
      Change: TItemChange);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure EdiImplantationEssaiClick(Sender: TObject);
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure TreeView1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure TreeView1Collapsing(Sender: TObject; Node: TTreeNode;
      var AllowCollapse: Boolean);
//    procedure btn_okClick(Sender: TObject);
  private
    { Déclarations privées}
    Procedure InitialiseImagesTreeView(Sender:TObject);
    Function PermetSuite:BOOLEAN;
    Function PermetValidation:Boolean;
  public
    { Déclarations publiques}
  end;


implementation

{$R *.DFM}
Uses UMad,UMAP,ObjetsBlocDefEssai,WPToolsInterface,uediteur,
     CtnSysTools,UMessagesDialogs,ObjetsStatutLib;

procedure TPrepaRapport.FormCreate(Sender: TObject);
begin
  inherited;
  If Mad.ess.IdentObj<>Mad.Bib.IdentObj then
     Begin
       Mad.ess.IdentObj:=Mad.Bib.Identobj;
     end;

  RAP.IdentObj := Mad.Bib.Identobj;
  RAP.Load;

(*
  Mad.Donnees.Load;
  Mad.Ess.ChargeTableauValeurDonnee;
  Mad.Ess.ListeTravail.CreeDonneeCalculee(Mad.Ess.Donnees);
  Mad.Ess.ListeTravail.AsListItems (ListView,false);
*)
end;

procedure TPrepaRapport.FormShow(Sender: TObject);
begin
  inherited;
  Btn_Neste.Enabled:=PermetSuite;
  If Btn_Neste.Enabled
    then Btn_OK.Enabled:=False else
    Btn_OK.Enabled:=PermetValidation;
end;




procedure TPrepaRapport.ListViewChangeCheck(Sender: TObject;
  Item: TListItem; Change: TItemChange);
var
  i : integer;
begin
  inherited;
  i := ListView.Items.IndexOf(Item);
  Mad.Ess.ListeTravail.SetListItemsOrdreEdition (ListView,I+1);
  if ListView.GetSelCount > 0 then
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

function TPrepaRapport.PermetValidation: Boolean;
begin
  Result:=FALSE;
  if EdiAdresseExperimentateurs.Checked OR
     EdiEtiquettesVisite.Checked Or
     EdiProtocole.Checked Or
     EdiDescriptionDispositif.Checked Or
     EdiImplantationEssai.Checked Or
     EdiInformations.Checked Or
     EdiMesuresEtObservations.Checked Or
     EdiPlanDeVisite.Checked then
     result:=True;
end;

function TPrepaRapport.PermetSuite: BOOLEAN;
begin
  result:=false;
  if EdiInformations.Checked Or
     EdiMesuresEtObservations.Checked Or
     EdiPlanDeVisite.Checked then
     result:=True;
end;



procedure TPrepaRapport.EdiImplantationEssaiClick(Sender: TObject);
begin
  inherited;
  Btn_Neste.Enabled:=PermetSuite;
  Btn_OK.Enabled:=Not PermetSuite;
end;

procedure TPrepaRapport.btn_nesteClick(Sender: TObject);
Var // accès au bouton<=>Case cochée
 IdxSuiv:Integer;
begin
  Btn_Forrige.Enabled:=TRUE;
  IF EdiInformations.Checked then
     TabSheet2.tag:=1
   Else
     TabSheet2.Tag:=0;
  IF EdiMesuresEtObservations.Checked then
     Begin
       TabSheet3.tag:=1;
       TabSheet4.tag:=1;
     end
   else
     begin
       TabSheet3.tag:=0;
       TabSheet4.tag:=0;
     end;
  IF EdiPlanDeVisite.Checked Then
     TabSheet5.tag:=1
    Else
     TabSheet5.Tag:=0;
  IdxSuiv:=PC.activePage.pageindex;
  Repeat
      Inc(Idxsuiv);
  Until (PC.Pages[IdxSuiv].Tag<>0) Or (IdxSuiv=PC.pageCount-1);
  IF (IdxSuiv=PC.PageCount-1) then
     Begin
       Btn_OK.Enabled:=True;
       Btn_Neste.Enabled:=False;//On est a la fin
       PC.activepage:=Pc.pages[IDxSuiv];
     end
    else
     Begin
       PC.activepage:=Pc.pages[IDxSuiv];
        repeat
           Inc(Idxsuiv);
        Until (PC.Pages[IdxSuiv].Tag<>0) Or (IdxSuiv=PC.pageCount-1);
        IF (PC.Pages[IdxSuiv].Tag=0) and (IdxSuiv=PC.PageCount-1)
        then
         Begin
            Btn_OK.Enabled:=True;
            Btn_Neste.Enabled:=False;//On est a la fin
         end
          Else
            Btns; //Méthode héritée (ccerne les boutons.Enabled)
     end;
     //ci-dessus gestion défilement pur
     //ci dessous Trt des infos
  IF PC.Activepage.pageIndex=1 Then  //page infos
     Begin
       IF mad.loc.ctnParentList.count=0 then
          showmessage('Il n''y a aucune information')
        else
          begin
            MAD.LOC.AsListItems(TreeView1); //Fait le TreeView
            InitialiseImagesTreeView(TreeView1);
            TreeView1.FullExpand;
          end;
      end;
end;



procedure TPrepaRapport.btn_forrigeClick(Sender: TObject);
Var // accès au bouton<=>Case cochée
 IdxPreced:Integer;
begin
  Btn_OK.enabled:=FALSE; // Si on n'est pas au bout, interdit de valider
  Btn_Neste.Enabled:=True;
  IdxPreced:=PC.ActivePage.PageIndex;
    Repeat
       Dec(IdxPreced);
    Until (PC.Pages[IdxPreced].Tag<>0) Or (IdxPreced=0);
    PC.ActivePage:=PC.Pages[IdxPreced];
    IF IdxPreced=0 THEN Btn_Forrige.Enabled:=false;
 end;

procedure TPrepaRapport.TreeView1MouseUp(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
   IF not (sender Is TTreeView) then Exit; //sécurité
   If not assigned((Sender as TTreeView).selected) then EXIT;
    With (Sender as TTreeview).selected do
    begin
      IF imageIndex=2 then
      Begin
          imageIndex:=0 ;
          SelectedIndex:=0 ;
       end
       else
        IF imageIndex=0 then
       begin
          imageIndex:=2;
          SelectedIndex:=2;
       end;
    (Sender as TTreeView).Refresh;
    end;
end;

procedure TPrepaRapport.InitialiseImagesTreeView(Sender:TObject);
Var
  i:Integer;
begin
   IF not (sender is TTreeview) then exit;
   With (Sender as TtreeView) Do
   Begin
     IF Not assigned(Images) then exit;
     IF (Images as TImageList).count<3 then exit;
     For i:=0 to Items.count-1 Do
     If Items[i].Count=0 then
     begin
        Items[i].ImageIndex:=0;
        Items[i].SelectedIndex:=0;
     end
      else
     begin
        Items[i].ImageIndex:=1;
        Items[i].SelectedIndex:=1;
     end;
    Refresh;
    End;
end;

procedure TPrepaRapport.TreeView1Collapsing(Sender: TObject;
  Node: TTreeNode; var AllowCollapse: Boolean);
begin
  inherited;
  allowcollapse:=false;
end;

procedure TPrepaRapport.btn_okClick(Sender: TObject);
Var
  Editeur:TEditeur;
begin
  IF not PermetValidation then
     Begin
       Close;
       EXIT;
     End;
  Application.CreateForm(TEditeur,Editeur);
  Editeur.Caption := 'Rapport Essai '+Mad.BIB.IdentObj;
  SendMessage(Application.Mainform.Handle,WM_AJOUTEPAGE,0,Longint(Editeur));

  RAP.Store;
  Mad.Ess.FicheImplantation := MAd.Bib;
  Mad.Ess.InformationRapport.CopyContentFrom (RAP);
  Mad.Ess.EditeRapportSynthese (Editeur.WPRichText,TYTexte);
  Mad.Ess.InformationRapport.ClearContent;
  Mad.Ess.FicheImplantation := nil;
  inherited;
end;

end.
