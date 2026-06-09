{ 10/01/2017 20:27:33 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/01/2017 00:32:28 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.104)  }
{ 03/01/2017 22:19:10 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.110)  }
{ 01/11/2016 00:35:52 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 17/10/2016 22:13:26 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 03/10/2016 21:25:22 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 29/08/2016 23:16:45 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 26/08/2016 13:18:35 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 28/09/2015 23:20:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 27/09/2015 21:49:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 27/09/2015 21:44:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.144)  }
{ 06/05/2015 22:57:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.70)  }
{ 04/05/2015 22:22:17 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.22)  }
{ 11/12/2014 23:23:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 20/11/2014 23:27:46 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.6)  }
{ 11/11/2014 21:33:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.6)  }
{ 19/10/2014 22:13:46 (GMT+2:00) > [escriou2] checked in   }
{ 17/10/2014 23:38:40 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.62)  }
{ 15/10/2014 23:25:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.74)  }
{ 19/06/2012 23:41:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/06/2012 22:53:45 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/05/2012 20:23:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/05/2012 22:55:53 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/05/2012 23:50:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/05/2012 23:46:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 25/08/2010 18:40:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.33)  }
{ 24/08/2010 08:25:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 11/07/2010 19:35:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/10/2003 17:23:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UExpertDON;

interface

uses
  UAEXPERT,
  Windows, Messages,
  SysUtils, Classes,
  Graphics, Controls,
  Forms, Dialogs,
  ComCtrls, Buttons,
  ToolWin, Wizard,
  ExtCtrls, StdCtrls, Grids,
  dbgridsVert, dbGridVertPlus,
  Db, HeCtn, DBDateTime,
  ObjetsBlocDefEssai, CheckLst,
  CtnCheckListBox,
  DBGrids, dbGridPlus,
  CtnListView, CtnTreeView,
  JPSplitr, DragDropListBox,
  CtnMasterHecTyp50Lib,
  CtnHecTyf50Lib, CtnHecFor50Lib,
  DBCtrls, DictiosCtrls, IniManager,
  EnhListView, ExtListView, JvStringHolder;

type
  TExpertDon = class(TAexpert)
    Panel2: TPanel;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    Label2: TLabel;
    Panel4: TPanel;
    Label5: TLabel;
    setTYP: TCtnDataSet;
    setTYPDateRealisation: TDateField;
    setTYPLgParc: TFloatField;
    setTYPNbRg: TWordField;
    setTYPEcartRg: TFloatField;
    setTYPEspSem: TFloatField;
    STYP: TDataSource;
    Panel7: TPanel;
    Label1: TLabel;
    DBControlGridVert1: TDBControlGridVert;
    Panel6: TPanel;
    Label4: TLabel;
    TabSheet5: TTabSheet;
    Panel5: TPanel;
    Label3: TLabel;
    tc: TTabControl;
    ListViewChoixNiveauxFacteurs: TCtnListView;
    TYP: TCustCtnHECTYP50;
    chkRep: TCtnListView;
    TV2: TCtnTreeView;
    LabelChoixDonnee: TLabel;
    TabSheet6: TTabSheet;
    TabSheet7: TTabSheet;
    Panel8: TPanel;
    Label6: TLabel;
    Panel9: TPanel;
    Label7: TLabel;
    ListeSource: TDragDropListBox;
    DonneesUtilisees: TDragDropListBox;
    JPSplitter1: TJPSplitter;
    VariablesDispo: TListBox;
    VariablesPredefinie: TListBox;
    Button1: TButton;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    EditFormule: TMemo;
    TypeCalcul: TDicComboBox;
    setTYPDonManq: TBooleanField;
    setTYPValDM: TFloatField;
    setTYPNom: TStringField;
    setTYPEntete_Ligne1: TStringField;
    setTYPEntete_Ligne2: TStringField;
    setTYPEntete_Ligne3: TStringField;
    setTYPEntete_Ligne4: TStringField;
    setTYPUnite: TStringField;
    setTYPIdUniteSaisie: TIntegerField;
    setTYPIdUniteCalcul: TIntegerField;
    Formules: TJvMultiStringHolder;
    chkChoixVariables: TCtnCheckListBox;
    procedure btn_nesteClick(Sender: TObject);
    procedure btn_forrigeClick(Sender: TObject);
    procedure TV2Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ListViewChoixNiveauxFacteursExit(Sender: TObject);
    procedure tcChange(Sender: TObject);
    procedure btn_okClick(Sender: TObject);
    procedure chkRepExit(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure ListViewChoixNiveauxFacteursKeyPress(Sender: TObject; var Key: Char);
    procedure ListViewChoixNiveauxFacteursChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure chkRepChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
    procedure chkRepKeyPress(Sender: TObject; var Key: Char);
    procedure chkChoixVariablesClickCheck(Sender: TObject);
  private
    { Déclarations privées}
    IDNouvelleDonnee:longint;
    ProchainNumero : integer;
    CtnFormule : TCtnHecFor50;
    ChoixListeChecked: boolean;
    ChoixEspacementPlanteChecked:boolean;
    ChoixQualiteLeveeChecked:boolean;
    ChoixMesureBecamChecked:boolean;
    ChoixNotationMaladiesFreqGraviteChecked:boolean;
    ChoixNotationMaladiesGraviteChecked:boolean;
    ChoixAudpcNotationMaladiesChecked:boolean;
    ChoixCasseChecked:boolean;
    ChoixDecolletageChecked:boolean;
    ChoixCalibrageChecked:boolean;

    ChoixCamionChecked:boolean;
    ChoixBarquetteChecked:boolean;
    ChoixFourchageRacineChecked:boolean;
    ChoixAnalyseNematodeChecked:boolean;
    ChoixVarCalculeeChecked: Boolean;
    ChoixSucreriechecked:Boolean;
    ChoixObservationsConservationChecked:Boolean;
    ChoixCoordonneesPArcellairesGPSChecked:Boolean;
    ChoixMesuresDroneChecked:Boolean;
    ChoixIntegraleDroneChecked:Boolean;
    ChoixMesuresPrevibetChecked:boolean;
    ChoixIntegralePrevibetChecked:boolean;
    ChoixMesureMatiereSecheChecked:boolean;

    function CreeDonneesMesureSurface (aNom : string) : boolean;
    function CreeDonneesIntegraleSurface (aNom : string) : boolean;

    Function VerifieCochage:Boolean;
    function CreeDonnee : boolean;
    function CreeDonneeCalculee : boolean;
    function CreeDonneeIntegrale : boolean;
    function CreeDonneeIntegraleDJ : boolean;
    function CreeDonneesReceptionStation  : boolean;
    function CreeDonneesAnalyseBarquettes : boolean;
    function CreeDonneesReceptionSucrerie : boolean;
    function CreeDonneesControleCasse : boolean;
    function CreeDonneesControleDecolletage : boolean;
    function CreeDonneesControleCalibrage : boolean;
    function CreeDonneesNotationMaladiesFreqGravite : boolean;
    function CreeDonneesNotationMaladiesGravite : boolean;
    function CreeDonneesAudpcNotationMaladies : boolean;
    function CreeDonneesEspacementPlante : boolean;
    function CreeDonneesQualiteLevee: boolean;
    function CreeDonneesIntegralePrevibet: boolean;
		function CreeDonneesMesureBecam: boolean;
		function CreeDonneesAnalyseNematode: boolean;
		function CreeDonneesNotationFourchage : boolean;
		function CreeDonneesObservationsConservation : boolean;
		function CreeDonneesCoordonneesParcellairesGPS : boolean;
		function CreeDonneesMesuresDrone : boolean;
		function CreeDonneesMesuresPrevibet : boolean;
		function CreeDonneesIntegraleDrone : boolean;
		function CreeDonneesMesureMatiereSeche : boolean;
    procedure PreparePageFormule;
    procedure ValideCheckList;
	public
    { Déclarations publiques}
    Essai: TCtnDefEssai;
  end;

const //pages du PageControl "PC"
   PageAccueil=0;
   PageChoixDonneesDansTreeView=1;
   PageInfosDonnees=2;
   PageChoixNiveauxFacteurs=3;
   PageChoixRepetitions=4;
   pageChoixDonneesUtilisee=5;
   PagechoixDescriptionCalculs=6;

implementation

uses
  ObjetsEssaiLib,
  Constantes,
  ApproxStrUtils,
  CtnDBTools,
  CtnConsts,
  CtnSysTools,
  IdDictios,
  Dictios,
  UMAD,
  UMADLogin;

{$R *.DFM}

function ApproxContains(const AText, ASubText: AnsiString) : boolean;
begin
//  Result := ApproxContainsText(AText, ASubText,trunc(length (aText)*0.1));
//  Result := ApproxContainsText(AText, ASubText,1);
  Result := StringsIsInStringList(asubText,aText,1);
end;

procedure TExpertDon.btn_okClick(Sender: TObject);
begin
  if ChoixListeChecked then
     CreeDonnee;
  if ChoixVarCalculeeChecked then
     CreeDonneeCalculee;
  if ChoixObservationsConservationChecked then
     CreeDonneesObservationsConservation;
  if ChoixCoordonneesPArcellairesGPSChecked then
     CreeDonneesCoordonneesParcellairesGPS;
  if ChoixMesuresDroneChecked then
     CreeDonneesMesuresDrone;

  if ChoixIntegraleDroneChecked then
     CreeDonneesIntegraleDrone;

  if ChoixMesureMatiereSecheChecked then
     CreeDonneesMesureMatiereSeche;

  if ChoixCasseChecked then
     CreeDonneesControleCasse;
  if ChoixDecolletageChecked then
     CreeDonneesControleDecolletage;
  if ChoixCalibrageChecked then
     CreeDonneesControleCalibrage;
  if ChoixCamionChecked then
     CreeDonneesReceptionStation;
  if ChoixBarquetteChecked then
     CreeDonneesAnalyseBarquettes;
  if ChoixSucrerieChecked then
     CreeDonneesReceptionSucrerie;

  if ChoixNotationMaladiesFreqGravitechecked then
     CreeDonneesNotationMaladiesFreqGravite;
  if ChoixNotationMaladiesGravitechecked then
     CreeDonneesNotationMaladiesGravite;

  if ChoixAudpcNotationMaladieschecked then
     CreeDonneesAudpcNotationMaladies;

  if ChoixEspacementPlantechecked then
     CreeDonneesEspacementPlante;
  if ChoixQualiteLeveeChecked then
     CreeDonneesQualiteLevee;
  if ChoixMesuresPrevibetChecked then
     CreeDonneesMesuresPrevibet;
  if ChoixIntegralePrevibetChecked then
		 CreeDonneesIntegralePrevibet;

	if ChoixMesureBecamChecked then
		 CreeDonneesMesureBecam;
	if ChoixAnalyseNematodeChecked then
		 CreeDonneesAnalyseNematode;
  if ChoixFourchageRacineChecked then
     CreeDonneesNotationFourchage;
	inherited;
end;

procedure TExpertDon.chkChoixVariablesClickCheck(Sender: TObject);
begin
  inherited;
  ValideCheckList;

  Btn_Neste.enabled := VerifieCochage;
end;

procedure TExpertDon.chkRepChangeCheck(Sender: TObject; Item: TListItem;Change: TItemChange);
begin
  inherited;
  ChkRep.MultipleSelect (item,KeyboardStateToShiftState);
end;

procedure TExpertDon.chkRepExit(Sender: TObject);
begin
  inherited;
//  If Essai.Donnees.CountElement = 0 then exit;
//  Essai.ListeSelRepetition [ProchainNumero] := ChkRep.getSelection;
end;

procedure TExpertDon.chkRepKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
 case (Char(Key)) of
   ^A : ChkRep.SelectAll;
  end;
end;

function TexpertDon.VerifieCochage:Boolean;
begin
  if (((not ChoixListechecked) and (not ChoixCamionchecked))
     and ((not ChoixBarquetteChecked) and (not ChoixSucrerieChecked)))
     and (not ChoixVarCalculeeChecked)
     and (not ChoixCasseChecked)
     and (not ChoixDecolletageChecked)
     and (not ChoixCalibrageChecked)
     and (not ChoixNotationMaladiesFreqGraviteChecked)
     and (not ChoixNotationMaladiesGraviteChecked)
     and (not ChoixAudpcNotationMaladiesChecked)
     and (not ChoixEspacementPlanteChecked)
     and (not ChoixQualiteLeveeChecked)
     and (not ChoixMesuresPrevibetChecked)
     and (not ChoixIntegralePrevibetChecked)
     and (not ChoixMesuresDroneChecked)
     and (not ChoixIntegraleDroneChecked)
		 and (not ChoixMesureBecamChecked)
		 and (not ChoixAnalyseNematodeChecked)
     and (not ChoixSucreriechecked)
     and (not ChoixFourchageRacinechecked)
     and (not ChoixObservationsConservationchecked)
     and (not ChoixCoordonneesPArcellairesGPSChecked)
     and (not ChoixMesureMatiereSecheChecked)
     then
     Result:=false
   else
     Result:=true;

  setTYPDonManq.visible := ChoixListechecked or ChoixVarCalculeechecked;
  setTYPValDM.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPNom.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPEntete_Ligne1.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPEntete_Ligne2.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPEntete_Ligne3.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPEntete_Ligne4.visible:= ChoixListechecked;
  setTYPUnite.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPIdUniteSaisie.visible:= ChoixListechecked or ChoixVarCalculeechecked;
  setTYPIdUniteCalcul.visible:= ChoixListechecked or ChoixVarCalculeechecked;

end;

procedure TExpertDon.PreparePageFormule;
var
  i : integer;

begin
  VariablesDispo.Items.Clear;
  VariablesPredefinie.Items.Clear;
  for i := 0 to DonneesUtilisees.Items.Count -1 do
  begin
    VariablesDispo.Items.Add ('V'+Chr (65+i)+' : '+DonneesUtilisees.Items[i]);
  end;
  Essai.InfoVariablesFormule (VariablesPredefinie.Items);
end;

procedure TExpertDon.ValideCheckList;
var
  s : TMultiSelRec;

begin
  // recupere la selection et
  s := chkChoixVariables.GetSelection;
    ChoixListeChecked:= s.IsInMultiSelRec(0);
    ChoixEspacementPlanteChecked:= s.IsInMultiSelRec(1);
    ChoixQualiteLeveeChecked:= s.IsInMultiSelRec(2);
    ChoixMesureBecamChecked:= s.IsInMultiSelRec(3);
    ChoixMesuresPrevibetChecked:= s.IsInMultiSelRec(4);
    ChoixIntegralePrevibetChecked:= s.IsInMultiSelRec(5);
    ChoixNotationMaladiesFreqGraviteChecked:= s.IsInMultiSelRec(6);
    ChoixNotationMaladiesGraviteChecked:= s.IsInMultiSelRec(7);
    ChoixAudpcNotationMaladiesChecked:= s.IsInMultiSelRec(8);
    ChoixCasseChecked:= s.IsInMultiSelRec(9);
    ChoixDecolletageChecked:= s.IsInMultiSelRec(10);
    ChoixCalibrageChecked:= s.IsInMultiSelRec(11);

    ChoixCamionChecked:= s.IsInMultiSelRec(12);
    ChoixBarquetteChecked:= s.IsInMultiSelRec(13);
    ChoixFourchageRacineChecked:= s.IsInMultiSelRec(14);
    ChoixAnalyseNematodeChecked:= s.IsInMultiSelRec(15);
    ChoixVarCalculeeChecked:= s.IsInMultiSelRec(16);
    ChoixObservationsConservationChecked:= s.IsInMultiSelRec(17);
    ChoixCoordonneesPArcellairesGPSChecked:= s.IsInMultiSelRec(18);
    ChoixMesuresDroneChecked:= s.IsInMultiSelRec(19);
    ChoixIntegraleDroneChecked:= s.IsInMultiSelRec(20);
    ChoixMesureMatiereSecheChecked:= s.IsInMultiSelRec(21);

//    ChoixSucrerie.Checked:= s.IsInMultiSelRec(1);
end;


procedure TExpertDon.btn_nesteClick(Sender: TObject);
begin
  case PC.ActivePage.PageIndex of
   PageAccueil:
     begin
       ValideCheckList;

        case ChoixListeChecked of
         True:
           begin
             PC.ActivePage := PC.pages[PageChoixDonneesDansTreeView];
             Btn_Forrige.Enabled:=True;
             Btn_Neste.Enabled:=False;
             // Active les champs de saisie
           end;
         False:
           begin
             PC.ActivePage := PC.Pages[PageInfosDonnees];
             Btn_Forrige.enabled:=True;
             // desActive les champs de saisie

           end;
       end;
     end;
   PageChoixDonneesDansTreeView:
     begin
       PC.ActivePage := PC.Pages[PageInfosDonnees];
       Btn_Forrige.enabled:=True;
     end;
   PageInfosDonnees:
     begin
       Pc.activepage := Pc.pages[PageChoixNiveauxFacteurs];
       TC.tabIndex:=0;
       Essai.factEnCours:=1;
       Btn_Ok.enabled:=true;
     end;
   PageChoixNiveauxFacteurs:
     begin
       //déplacement ds l'expert
       Pc.activePage := Pc.pages[PageChoixRepetitions];
       Btn_Neste.enabled := ChoixVarCalculeeChecked;
     end;
   PageChoixrepetitions:
     begin
        Pc.activePage := Pc.pages[ pageChoixDonneesUtilisee];
        if DonneesUtilisees.Items.Count = 0 then
           Essai.Donnees.AsStringList (ListeSource.Items);
        Btn_Neste.enabled:=True;
     end;
   pageChoixDonneesUtilisee:
     begin
       pc.ActivePage := PC.Pages[ PagechoixDescriptionCalculs];
       PreparePageFormule;
       Btn_Neste.enabled:=False; //derniere pge
     end;
   end;
end;

procedure TExpertDon.btn_forrigeClick(Sender: TObject);
begin
  case PC.ActivePage.PageIndex of
    PageChoixDonneesDanstreeView:
      begin
        PC.activePage := PC.pages[PageAccueil];
        Btn_Forrige.enabled := False;
        Btn_Neste.Enabled := True;
        TV2.FullCollapse;
        LabelChoixDonnee.Caption := 'Aucun choix';
      end;
   PageInfosDonnees:
     begin
       case ChoixListeChecked of
         TRUE:
           begin
             PC.ActivePage := Pc.Pages[PageChoixDonneesDansTreeView];
           end;
         False:
           begin  //CCt
             PC.Activepage := Pc.pages[PageAccueil];
             Btn_Forrige.enabled := False;
           end;
       end;
     end;
   PageChoixNiveauxFacteurs:
     begin
       PC.Activepage:=Pc.pages[PageInfosDonnees];
     end;
   PageChoixRepetitions:
     begin
       Btn_Neste.enabled:=True;
       Pc.activePage:=Pc.Pages[PageChoixNiveauxFacteurs];
       TC.tabIndex:=0;
       Essai.factEnCours:=1;
     end;
   pageChoixDonneesUtilisee:
     begin
       PC.ActivePage:=Pc.Pages[ pageChoixrepetitions];
       btn_Neste.Enabled:=True;
     end;
   PagechoixDescriptioncalculs:
     begin
       PC.ActivePage:=Pc.Pages[ pageChoixDonneesUtilisee];
       btn_Neste.Enabled:=True;
     end;
   end;
end;


procedure TExpertDon.TV2Click(Sender: TObject);
begin
  inherited;
  IdNouvelleDonnee:=0;
  if tv2.Selected.count <> 0 then
     begin
       TV2.Selected.Expand(False);//non recurse
       Btn_Neste.Enabled:=False;
       LabelChoixDonnee.Caption:='Aucun choix';
     end
   else
     begin
       IdNouvelleDonnee := TV2.Selected.selectedIndex;
       if idNouvelleDonnee <> 0 then
          begin
            Btn_Neste.Enabled:=True;
            LabelChoixDonnee.Caption:=TV2.Selected.text;

            if (ChoixListeChecked or ChoixVarCalculeeChecked) then
               begin
                 InitTableIntituleDonnee;
                 TableReferences.IntituleRefDonnee (IdNouvelleDonnee, typ);
                 TYP.DateRealisation := today;
                 TYP.EcartRg := Essai.Description.EcartRg;
                 TYP.LgParc := Essai.Description.LgParc;
                 TYP.NbRg := Essai.Description.NbRg;
               end;
          end;
     end;
end;

procedure TExpertDon.FormShow(Sender: TObject);
var
 t : TTreeNode;

 procedure TabsFacteurs; //Onglets
 var
  i:integer;

 begin
   if (Essai.NombreFacteursReels>=1) then
      begin
        for i:=1 to Essai.NombreFacteursReels do
          Tc.Tabs.Add(Essai.description.NomFacteur[i]);
        while tc.Tabs.count>Essai.nombreFacteursReels do
          Tc.tabs.delete(0);
      end;
   Tc.TabIndex:=0;
 end;

 procedure RemplitCheckListRepetitions;
 begin
   Essai.RepetitionAsListItems (ChkRep);
   ChkRep.SelectAll;
 End;


begin
  inherited;
  ConfirmCancel := false;
  TYP.DateRealisation := today;
  TYP.EcartRg := Essai.Description.EcartRg;
  TYP.LgParc := Essai.Description.LgParc;
  TYP.NbRg := Essai.Description.NbRg;

  TabsFacteurs; //Met les onglets dyns
  Essai.FactEnCours := 1;
  ProchainNumero := Essai.Donnees.CountElement+1;
  with Essai.Description.Facteurs[Essai.factEnCours] do
  begin  //init la liste des niv de fact
    ListeNiveaux.AsListItems (ListViewChoixNiveauxFacteurs);
    ListViewChoixNiveauxFacteurs.RefreshSelection (ListeNiveaux.NiveauxUtileSel[ListViewChoixNiveauxFacteurs.ItemIndex+1]);
  end;
  //A améliorer
  MAD.CreeTreeViewChoixDonnee(TV2,false);
  // Ouvre le treeview sur l'élément ouvert précédement
  IniManager.Open;
  t := TV2.Selected;
  if t <> nil then
     t.Expanded := true;
  RemplitCheckListRepetitions;//Répétitions choisies
end;

procedure TExpertDon.ListViewChoixNiveauxFacteursChangeCheck(Sender: TObject; Item: TListItem; Change: TItemChange);
begin
  inherited;
  ListViewChoixNiveauxFacteurs.MultipleSelect (item,KeyboardStateToShiftState);

end;

procedure TExpertDon.ListViewChoixNiveauxFacteursExit(Sender: TObject);
begin
   //Code pour mettre le choix dans l'objet
  with Essai.Description.Facteurs[Essai.FactEnCours] do //N° de Donnée???
   ListeNiveaux.NiveauxUtileSel[ProchainNumero] := ListViewChoixNiveauxFacteurs.GetSelection;
   if Essai.NombreFacteursReels >= 2 then
      Essai.initUtilNiveauFacteur(3);
  inherited;
end;

procedure TExpertDon.ListViewChoixNiveauxFacteursKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
 case (Char(Key)) of
   ^A : ListViewChoixNiveauxFacteurs.SelectAll;
  end;

end;

procedure TExpertDon.tcChange(Sender: TObject);
begin
  if Essai.NombreFacteursReels<1 then exit;
  with Essai.Description.Facteurs[Essai.factEnCours] DO
  begin
    ListeNiveaux.NiveauxUtileSel [ProchainNumero] :=
           ListViewChoixNiveauxFacteurs.GetSelection;
  end;
  if Essai.NombreFacteursReels >= 2 then
     Essai.initUtilNiveauFacteur(3);
  Essai.FactEnCours:=TC.TabIndex+1;
  with Essai.Description.Facteurs[Essai.factEnCours] do
  begin
    ListeNiveaux.AsListItems(ListViewChoixNiveauxFacteurs);
    ListViewChoixNiveauxFacteurs.RefreshSelection(ListeNiveaux.NiveauxUtileSel[ProchainNumero]);
  end;
end;

function TExpertDon.CreeDonnee : boolean;
var
  Numero   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;
  Essai.CreeNouvelledonnee (IdNouvelleDonnee,Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur,true);
end;

function TExpertDon.CreeDonneeIntegrale : boolean;
begin
end;


function TExpertDon.CreeDonneeIntegraleDJ : boolean;
var
  Numero   : integer;
  i : integer;
  Obj : TCustCtnHecTyf50;
  TypTmp : TCustCtnHecTyp50;

begin
  Result := false;
  Typ.CoefCalc := 1;
  Essai.CreeNouvelledonnee (ord(DonIntegraleDJ),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  TypTmp := Essai.Donnees[Numero];
  CtnFormule := TypTmp.FormuleDonneeCalculee;

  with CtnFormule do
  begin
    IdentObj := Essai.IdentObj;
    IDRECORD := TypTmp.IdRecord;
    IdTypeCalcul := 0;
    Formule := EditFormule.Lines.text;
    IdTypeCalcul := Dictionnaires.LibelleToId(idDic[diDicTypeCalculFormule],TypeCalcul.Text,stAliasHector_Base);
  end;
  for i := 0 to DonneesUtilisees.Items.Count -1 do
  begin
    Obj := CtnFormule.LCreateAndAddCtnObject as TCustCtnHecTyf50;
    Obj.NOMVARIABLE := 'V'+Chr (65+i);
    Obj.IDDonnee := StrToInt(ExtractWord (1,DonneesUtilisees.Items[i],[' ']));
  end;
  Essai.CalculValeurDonneeCalculee (Numero);
end;


function TExpertDon.CreeDonneeCalculee : boolean;
var
  Numero   : integer;
  i : integer;
  Obj : TCustCtnHecTyf50;
  TypTmp : TCustCtnHecTyp50;

begin
  Result := false;
  Typ.CoefCalc := 1;
  Essai.CreeNouvelledonnee (ord(DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur,true);
  TypTmp := Essai.Donnees[Numero];
  CtnFormule := TypTmp.FormuleDonneeCalculee;

  with CtnFormule do
  begin
    IdentObj := Essai.IdentObj;
    IDRECORD := TypTmp.IdRecord;
    IdTypeCalcul := 0;
    Formule := EditFormule.Lines.Text;
    IdTypeCalcul := Dictionnaires.LibelleToId(idDic[diDicTypeCalculFormule],TypeCalcul.Text,stAliasHector_Base);
  end;
  for i := 0 to DonneesUtilisees.Items.Count -1 do
  begin
    Obj := CtnFormule.LCreateAndAddCtnObject as TCustCtnHecTyf50;
    Obj.NOMVARIABLE := 'V'+Chr (65+i);
    Obj.IDDonnee := StrToInt(ExtractWord (1,DonneesUtilisees.Items[i],[' ']));
  end;
  Essai.CalculValeurDonneeCalculee (Numero);
end;

function TExpertDon.CreeDonneesReceptionStation : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  Essai.CreeNouvelledonnee (ord (DonRecolteRacineTerre),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;

  Essai.CreeNouvelledonnee (ord (DonRecolteRacineApresDeterrage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteRacineLavee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecoltePoidsCollet),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  Essai.CreeNouvelledonnee (ord (DonRecolteRacineDecolletee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesAudpcNotationMaladies: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  i : Integer;
  sVar : AnsiString;
  tyf : TCustCtnHECTYF50;
  s2 : string;
  st : TStringBuilder;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Audpc';
    Entete[2] := 'Cercosporiose';
    Entete[3] := '';
    LibelleDonnee := 'Audpc Cercosporiose';
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if donnees[i].IdTypeDonnee = ord (DonObsGravite) then
         begin
           if ApproxContains(Donnees[i].LibelleDonnee, 'Notation gravité Cerco') and (Donnees[i].Validation) then
              begin
                tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
                if sVar <> '' then
                   sVar :=sVar+','+crlf;
                sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
                s2 := tyf.NomVariable;
              end;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['AudpcMaladieFoliaire'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Indice';
    Entete[2] := 'Cercosporiose';
    LibelleDonnee := 'Indice Cercosporiose';
    CoefCalc := 1;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
		RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumTmp].IdRecord,true);
    FormuleDonneeCalculee.formule :=
      formules.ItemByName['IndiceMaladieFoliaire'].Strings.Text;

(*
    St :=  TStringBuilder.Create;
    try
      st.AppendLine ('//pascalscript').
        AppendLine('Var').
        AppendLine('  moyenne : double').
        AppendLine('  etr : double').
			  AppendLine('begin').
        AppendLine('  moyenne:=moyva; //moyenne des Audpc max ').
        AppendLine('  etr:=etrva;  //écart-type résiduel des Audpc max ').
        AppendLine('  if (etr=0) then etr:=1; ').
        AppendLine('     (moyenne=0) then moyenne:=0; ').
        AppendLine('  result := (va-moyenne)/etr; ').
			  AppendLine('end;');
  		FormuleDonneeCalculee.formule := st.ToString;
    finally
      st.Free;
    end;
*)
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Audpc';
    Entete[2] := 'Oidium';
    Entete[3] := '';
    LibelleDonnee := 'Audpc Oidium';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if donnees[i].IdTypeDonnee = ord (DonObsGravite) then
         begin
           if ApproxContains(Donnees[i].LibelleDonnee, 'Notation gravité oidium') and (Donnees[i].Validation) then
              begin
                tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
                if sVar <> '' then
                   sVar :=sVar+','+crlf;
                sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
                s2 := tyf.NomVariable;
              end;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['AudpcMaladieFoliaire'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Indice';
    Entete[2] := 'Oidium';
    LibelleDonnee := 'Indice Oidium';
    CoefCalc := 1;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
		RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumTmp].IdRecord,true);
    FormuleDonneeCalculee.formule :=
      formules.ItemByName['IndiceMaladieFoliaire'].Strings.Text;
  end;
  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Audpc';
    Entete[2] := 'Rouille';
    Entete[3] := '';
    LibelleDonnee := 'Audpc Rouille';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if donnees[i].IdTypeDonnee = ord (DonObsGravite) then
         begin
           if ApproxContains(Donnees[i].LibelleDonnee, 'Notation gravité rouille') and (Donnees[i].Validation) then
              begin
                tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
                if sVar <> '' then
                   sVar :=sVar+','+crlf;
                sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
                s2 := tyf.NomVariable;
              end;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['AudpcMaladieFoliaire'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Indice';
    Entete[2] := 'Rouille';
    LibelleDonnee := 'Indice Rouille';
    CoefCalc := 1;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
		RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumTmp].IdRecord,true);
    FormuleDonneeCalculee.formule :=
      formules.ItemByName['IndiceMaladieFoliaire'].Strings.Text;
  end;
  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Audpc';
    Entete[2] := 'Ramulariose';
    Entete[3] := '';
    LibelleDonnee := 'Audpc Ramulariose';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if donnees[i].IdTypeDonnee = ord (DonObsGravite) then
         begin
           if ApproxContains(Donnees[i].LibelleDonnee, 'Notation gravité ramu') and (Donnees[i].Validation) then
              begin
                tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
                if sVar <> '' then
                   sVar :=sVar+','+crlf;
                sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
                s2 := tyf.NomVariable;
              end;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['AudpcMaladieFoliaire'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Indice';
    Entete[2] := 'Ramulariose';
    LibelleDonnee := 'Indice Ramulariose';
    CoefCalc := 1;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
		RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumTmp].IdRecord,true);
    FormuleDonneeCalculee.formule :=
      formules.ItemByName['IndiceMaladieFoliaire'].Strings.Text;
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesNotationMaladiesFreqGravite : boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  NumTmp2   : integer;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  // Gravité cerco  95
  Essai.CreeNouvelledonnee (ord (DonObsGraviteCerco),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteCerco);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
  end;
  NumTmp2 := Numero;
  Essai.CreeNouvelledonnee (ord (DonObsFrequenceCerco),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsFrequenceCerco);  //96
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.Formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcFrequenceDiff0 (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  //gravité Oidium 102 101
  Essai.CreeNouvelledonnee (ord (DonObsGraviteOidium),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteOidium);
    typ.IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    typ.IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  NumTmp2 := Numero;
  Essai.CreeNouvelledonnee (ord (DonObsFrequenceOidium),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsFrequenceOidium);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.Formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcFrequenceDiff0 (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  //Rouille 105 104
  Essai.CreeNouvelledonnee (ord (DonObsGraviteRouille),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteRouille);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  NumTmp2 := Numero;
  Essai.CreeNouvelledonnee (ord (DonObsFrequenceRouille),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsFrequenceRouille);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.Formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcFrequenceDiff0 (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;


  //Ramu 107 106
  Essai.CreeNouvelledonnee (ord (DonObsGraviteRamu),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteRamu);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  NumTmp2 := Numero;
  Essai.CreeNouvelledonnee (ord (DonObsFrequenceRamu),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsFrequenceRamu);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.Formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcFrequenceDiff0 (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  Result := true;
end;

function TExpertDon.CreeDonneesNotationMaladiesGravite : boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  NumTmp2   : integer;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  // Gravité cerco 95
  Essai.CreeNouvelledonnee (ord (DonObsGraviteCerco),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteCerco);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
  end;

  //gravité Oidium 102
  Essai.CreeNouvelledonnee (ord (DonObsGraviteOidium),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteOidium);
    typ.IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    typ.IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  //Rouille 105
  Essai.CreeNouvelledonnee (ord (DonObsGraviteRouille),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteRouille);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  //Ramu 107
  Essai.CreeNouvelledonnee (ord (DonObsGraviteRamu),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdtypeDonnee := ord (DonObsGraviteRamu);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  Result := true;
end;

function TExpertDon.CreeDonneesEspacementPlante: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  NumTmp2   : integer;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  // espacement moyen 110
  Essai.CreeNouvelledonnee (ord(donObsEspacementplante),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := idTypeCalculEspacementMoyen;  // moyenne
  end;
  //cp3 108
  NumTmp2 := Numero;
  Essai.CreeNouvelledonnee (ord(donObsCp3),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcEspacementCP3 (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  //double 109
  Essai.CreeNouvelledonnee (ord(donObsDouble),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
    FormuleDonneeCalculee.formule := '//pascalscript'+
    crlf+
    'begin'+
    crlf+
    '  tcEspacementDouble (detva,detvb);'+
    crlf+
    'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  //population  41 population% ?  plutot 2 : population en pl/da
	Essai.CreeNouvelledonnee (ord(DonLeveePopulation),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    CalculeDonnee := false;
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numtmp2].IdRecord,true);
    FormuleDonneeCalculee.UtiliseDonnee (Donnees[numero].IdRecord,true);
		FormuleDonneeCalculee.formule := '//pascalscript'+
		crlf+
		'begin'+
		crlf+
		'  tcEspacementLevee (detva,detvb);'+
		crlf+
		'end;';
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  Result := true;
end;

function TExpertDon.CreeDonneesMesureBecam: boolean;
var
	NumeroMaster,Numero : integer;
	NumTmp : integer;
	i : integer;

begin
	Result := false;
	{Initialisation de la table de référence des données}
	Typ.CoefCalc := 1;
	{* Mesure Becam Surface foliaire *}
	Essai.CreeNouvelledonnee (ord (DonObsSurface),NumeroMaster,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := NumeroMaster;
	with Essai,Donnees [NumeroMaster] do
	 begin
		 IdTypeDonnee := ord (DonObsSurface) ;
		 IdTypeMesure := IdTypeMesureDetaillee;
		 IdTypeCalculMesure := IdTypeCalculMesureMoyenne;
		 Entete[1] := 'Surface';
		 Entete[2] := 'foliaire';
		 Entete[3] := 'becam';
		 Entete[4] := '';
		 UniteCalcul := 'nombre';
		 IdUniteSaisie := idmm2;
		 IdUniteCalcul := idmm2;
		 LibelleDonnee := 'Surface foliaire becam';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [NumeroMaster] := RepetitionsUtiles [NumTmp];
     OrdreTri := True;
     CalculeStatistique := True;
     CalculDonneeManquante := True;
	 end;

	{* Mesure Becam Surface foliaire Somme *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Surface';
		 Entete[2] := 'foliaire';
		 Entete[3] := 'becam';
		 Entete[4] := 'Somme';
		 UniteCalcul := 'mm²';
		 IdUniteSaisie := idmm2;
		 IdUniteCalcul := idmm2;
		 LibelleDonnee := 'Surface foliaire becam Somme';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
     OrdreTri := True;
     CalculeStatistique := True;
     CalculDonneeManquante := True;

		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroMaster].IdRecord,true);
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[Numero].IdRecord,true);
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 '  tcSomme (detva,detvb);'+
			 crlf+
			 'end;';
	 end;

	{* Mesure Becam Surface foliaire Médiane *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Surface';
		 Entete[2] := 'foliaire';
		 Entete[3] := 'becam';
		 Entete[4] := 'Médiane';
		 UniteCalcul := 'mm²';
		 IdUniteSaisie := idmm2;
		 IdUniteCalcul := idmm2;
		 LibelleDonnee := 'Surface foliaire becam Médiane';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
     OrdreTri := True;
     CalculeStatistique := True;
     CalculDonneeManquante := True;

		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroMaster].IdRecord,true);
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[Numero].IdRecord,true);
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 '  tcMediane (detva,detvb);'+
			 crlf+
			 'end;';
	end;

	{* Mesure Becam Surface foliaire Espace InterQuartile *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Surface';
		 Entete[2] := 'foliaire';
		 Entete[3] := 'becam';
		 Entete[4] := 'Espace Interquartile';
		 UniteCalcul := 'mm²';
		 IdUniteSaisie := idmm2;
		 IdUniteCalcul := idmm2;
		 LibelleDonnee := 'Surface foliaire becam espacement interQuartile';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
     OrdreTri := false;
     CalculeStatistique := True;
     CalculDonneeManquante := True;

		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroMaster].IdRecord,true);
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[Numero].IdRecord,true);
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 '  tcEcartInterquartile (detva,detvb);'+
			 crlf+
			 'end;';
	 end;
	Result := True;
end;


function TExpertDon.CreeDonneesMesureMatiereSeche: boolean;
var
	NumeroPf,NumeroPs,NumeroMS,Numero : integer;
  i : integer;

begin
// poids frais
  Essai.CreeNouvelledonnee (ord (DonRecolteMatiereSeche),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumeroPf := numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Poids barquette';
    Entete[2] := 'frais';
    Entete[3] := '';
    LibelleDonnee := 'Poids barquette frais';
    UniteCalcul := 'g';
		IdUniteSaisie := idG;
		IdUniteCalcul := idG;
    OrdreTri := True;
    CalculeStatistique := True;
    CalculDonneeManquante := True;
  end;

  Essai.CreeNouvelledonnee (ord (DonRecolteMatiereSeche),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumeroPs := numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Poids barquette';
    Entete[2] := 'sec';
    Entete[3] := '';
    LibelleDonnee := 'Poids barquette sec';
    UniteCalcul := 'g';
		IdUniteSaisie := idG;
		IdUniteCalcul := idG;
    OrdreTri := True;
    CalculeStatistique := True;
    CalculDonneeManquante := True;
  end;

  Essai.CreeNouvelledonnee (ord (DonRecolteMatiereSeche),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumeroMS := Numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Matière';
    Entete[2] := 'séche';
    Entete[3] := '';
    LibelleDonnee := 'Matière séche';
    UniteCalcul := '%';
		IdUniteSaisie := idPourcent;
		IdUniteCalcul := idPourcent;
    OrdreTri := True;
    CalculeStatistique := True;
    CalculDonneeManquante := True;
	  FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPf].IdRecord,true);
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPs].IdRecord,true);
		FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
       '  if (vb <> 0) and (vb<> dmvb) and (va<>dmva) then'+
			 crlf+
       '     Result := (va/vb)*100'+
			 crlf+
       '  else'+crlf+
       '    Result := dmvb;'+
			 crlf+
			 'end;';
  end;

  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumeroMS := Numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[1] := 'Richesse';
    Entete[2] := '/';
    Entete[3] := 'MS';
    LibelleDonnee := 'Richesse / MS';
    UniteCalcul := '%';
		IdUniteSaisie := idPourcent;
		IdUniteCalcul := idPourcent;
    OrdreTri := True;
    CalculeStatistique := True;
    CalculDonneeManquante := True;
    CoefCalc := 1;
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonRecolteTechnRichesse)) or
         (donnees[i].IdTypeDonnee = ord (DonRecolteRichesse)) then
         begin
           FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
           Break;
         end;
    end;
		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroMS].IdRecord,true);
		FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
       '  if (vb <> 0) and (vb<> dmvb) and (va<>dmva) then'+
			 crlf+
       '     Result := (va/vb)*100'+
			 crlf+
       '  else'+crlf+
       '    Result := dmvb;'+
			 crlf+
			 'end;';

  end;
end;

function TExpertDon.CreeDonneesAnalyseNematode: boolean;
var
	NumeroPi,NumeroPf,Numero : integer;
	NumTmp : integer;
	i : integer;

begin
	Result := false;
	{Initialisation de la table de référence des données}
	Typ.CoefCalc := 1;
	{* Dénombrement nématodes - kystes PI *}
	Essai.CreeNouvelledonnee (ord (DonObsParasite),NumeroPi,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := NumeroPi;
	with Essai,Donnees [NumeroPi] do
	 begin
		 IdTypeDonnee := ord (DonObsParasite) ;
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Dénombrement';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'kystes';
		 Entete[4] := 'PI';
		 UniteCalcul := '';
		 IdUniteSaisie := 2701360; //nombre/100 g
		 IdUniteCalcul := 2701360; //nombre/100 g
		 LibelleDonnee := 'Dénombrement nématodes - kystes PI';
		 CopyAllNiveauUtilefrom (NumTmp,NumeroPi);
		 RepetitionsUtiles [NumeroPi] := RepetitionsUtiles [NumTmp];
	 end;

	{* Dénombrement nématodes - kystes PF *}
	Essai.CreeNouvelledonnee (ord (DonObsParasite),NumeroPF,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := NumeroPF;
	with Essai,Donnees [NumeroPF] do
	 begin
		 IdTypeDonnee := ord (DonObsParasite);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Dénombrement';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'kystes';
		 Entete[4] := 'PF';
		 UniteCalcul := '';
		 IdUniteSaisie := 2701360; //nombre/100 g
		 IdUniteCalcul := 2701360; //nombre/100 g
		 LibelleDonnee := 'Dénombrement nématodes - kystes PF';
		 CopyAllNiveauUtilefrom (NumTmp,NumeroPF);
		 RepetitionsUtiles [NumeroPF] := RepetitionsUtiles [NumTmp];
	 end;

	{* Rapport Dénombrement nématodes - kystes PI / kystes PF *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Evolution population';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'kystes';
		 Entete[4] := 'PF/PI';
		 UniteCalcul := '%';
		 IdUniteSaisie := IdPourcent; //%
		 IdUniteCalcul := IdPourcent; //%
		 LibelleDonnee := 'Evolution population nématodes - kystes PF / kystes PI';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPI].IdRecord,true);
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPF].IdRecord,true);
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 ' if VA <> DMVA) and (VB<> DMVB) then '+
       crlf+
       '  Result := (VB/VA)*100'+
       crlf+
       ' else' +
       crlf+
       '  Result := DMVA;'+
       crlf+
			 'end;';
	end;

		{* Dénombrement nématodes - oeufs/larve PI *}
	Essai.CreeNouvelledonnee (ord (DonObsParasite),NumeroPi,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := NumeroPi;
	with Essai,Donnees [NumeroPi] do
	 begin
		 IdTypeDonnee := ord (DonObsParasite) ;
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Dénombrement';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'oeufs/larve';
		 Entete[4] := 'PI';
		 UniteCalcul := '';
		 IdUniteSaisie := 2701388; //nombre/g
		 IdUniteCalcul := 2701388; //nombre/g
		 LibelleDonnee := 'Dénombrement nématodes - oeufs/larve PI';
		 CopyAllNiveauUtilefrom (NumTmp,NumeroPi);
		 RepetitionsUtiles [NumeroPi] := RepetitionsUtiles [NumTmp];
	 end;

	{* Dénombrement nématodes - oeufs/larve PF *}
	Essai.CreeNouvelledonnee (ord (DonObsParasite),NumeroPF,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := NumeroPF;
	with Essai,Donnees [NumeroPF] do
	 begin
		 IdTypeDonnee := ord (DonObsParasite);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Dénombrement';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'oeufs/larve';
		 Entete[4] := 'PF';
		 UniteCalcul := '';
		 IdUniteSaisie := 2701388; //nombre/g
		 IdUniteCalcul := 2701388; //nombre/g
		 LibelleDonnee := 'Dénombrement nématodes - oeufs/larve PF';
		 CopyAllNiveauUtilefrom (NumTmp,NumeroPF);
		 RepetitionsUtiles [NumeroPF] := RepetitionsUtiles [NumTmp];
	 end;

	{* Rapport Dénombrement nématodes - kystes PI / kystes PF *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
		 Entete[1] := 'Evolution population';
		 Entete[2] := 'nématodes';
		 Entete[3] := 'kystes';
		 Entete[4] := 'PF/PI';
		 UniteCalcul := '%';
		 IdUniteSaisie := IdPourcent; //%
		 IdUniteCalcul := IdPourcent; //%
		 LibelleDonnee := 'Evolution population nématodes - oeufs/larve PF / oeufs/larve PI';
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPI].IdRecord,true);
		 FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumeroPF].IdRecord,true);
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 ' if VA <> DMVA) and (VB<> DMVB) then '+
       crlf+
       '  Result := (VB/VA)*100'+
       crlf+
       ' else' +
       crlf+
       '  Result := DMVA;'+
       crlf+
			 'end;';
	end;

	Result := True;
end;


function TExpertDon.CreeDonneesMesureSurface (aNom : string) : boolean;
var
	Numero   : integer;
	NumTmp   : integer;
	i : integer;

begin
	Result := false;
	{Initialisation de la table de référence des données}
	Typ.CoefCalc := 1;
  // Photo Previbet
for i := 1 to 3 do
begin
  Essai.CreeNouvelledonnee (ord (DonObsSurface),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonObsSurface);
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    Entete[1] := 'Photo';
    Entete[2] := aNom;
    Entete[3] := '';
    Entete[4] := '';
		UniteCalcul := '%';
		IdUniteSaisie := idPourcent; //%
		IdUniteCalcul := idPourcent; //%
    LibelleDonnee := 'Photo '+aNom;
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
end;
end;

function TExpertDon.CreeDonneesMesuresDrone: boolean;
begin
  Result := CreeDonneesIntegraleSurface ('Drone');
end;

function TExpertDon.CreeDonneesMesuresPrevibet: boolean;
begin
  Result := CreeDonneesIntegraleSurface ('Previbet');
end;

function TExpertDon.CreeDonneesIntegralePrevibet: boolean;
begin
  Result := CreeDonneesIntegraleSurface ('Previbet');
end;

function TExpertDon.CreeDonneesIntegraleDrone: boolean;
begin
  Result := CreeDonneesIntegraleSurface ('Drone');
end;

function TExpertDon.CreeDonneesIntegraleSurface (aNom : string) : boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  i : integer;
  sVar,s2 : AnsiString;
  tyf : TCustCtnHecTyf50;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  // Intégrale Photo
  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonCalculee);
    IdTypeMesure := 0;  // saisie détaillée
    IdTypeCalculMesure := 0;  // moyenne
    Entete[1] := 'Intégrale';
    Entete[2] := 'couverture';
    Entete[3] := 'du sol';
    Entete[4] := aNom;
    UniteCalcul := '';
		IdUniteSaisie := 0;  //%
		IdUniteCalcul := 0;  //%
    LibelleDonnee := 'Intégrale couverture du sol ' +aNom;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonObsSurface)) and
         (donnees[i].GenereVarCalcul) then
//      if donnees[i].IdTypeDonnee = ord (DonObsAspect) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
           if sVar <> '' then
              sVar :=sVar+','+crlf;
           sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
           s2 := tyf.NomVariable;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['photo_previbet'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  //50% de couverture
  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonCalculee);
    IdTypeMesure := 0;  // saisie détaillée
    IdTypeCalculMesure := 0;  // moyenne
    Entete[1] := 'Vitesse';
    Entete[2] := 'couverture';
    Entete[3] := '50% base 0';
    Entete[4] := aNom;
    UniteCalcul := 'DJ base 0';
		IdUniteSaisie := idDegreJour;  //%
		IdUniteCalcul := idDegreJour;  //%
    LibelleDonnee := 'Vitesse de couverture dj base 0 80 %' +aNom;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonObsSurface)) and
         (donnees[i].GenereVarCalcul) then
//      if donnees[i].IdTypeDonnee = ord (DonObsAspect) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
           if sVar <> '' then
              sVar :=sVar+','+crlf;
           sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
           s2 := tyf.NomVariable;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Vitesse_couverture_base_0_80'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

  //80% de couverture
  Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonCalculee);
    IdTypeMesure := 0;  // saisie détaillée
    IdTypeCalculMesure := 0;  // moyenne
    Entete[1] := 'Vitesse';
    Entete[2] := 'couverture';
    Entete[3] := '50% base 0';
    Entete[4] := aNom;
    UniteCalcul := 'DJ base 0';
		IdUniteSaisie := idDegreJour;
		IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Vitesse de couverture dj base 0 50 %' +aNom;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonObsSurface)) and
         (donnees[i].GenereVarCalcul) then
//      if donnees[i].IdTypeDonnee = ord (DonObsAspect) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
           if sVar <> '' then
              sVar :=sVar+','+crlf;
           sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
           s2 := tyf.NomVariable;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Vitesse_couverture_base_0_80'].Strings.Text,'%var%',sVar);
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (FormuleDonneeCalculee.formule,'%jjv%','jj'+s2);
  end;

end;

function TExpertDon.CreeDonneesQualiteLevee: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  i : integer;
  s : AnsiString;
  tyf : TCustCtnHecTyf50;
  sVar : AnsiString;

begin
  Result := false;
  {Initialisation de la table de référence des données}
  Typ.CoefCalc := 1;
  // Qualité levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Qualité';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '';
    UniteCalcul := '%';
    IdUniteSaisie := IdPourcent; //%
    IdUniteCalcul := IdPourcent; //%
    LibelleDonnee := 'Qualite de la levée';
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
           if sVar <> '' then
              sVar := sVar+','+crlf;
           sVar := sVar+'dj(station,jjsemis+1,jj'+tyf.NOMVARIABLE+',base),'+tyf.NOMVARIABLE;
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['qualite_levee'].Strings.Text,'%var%',sVar);
  end;

  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '';
    UniteCalcul := 'jour';
    IdUniteSaisie := idJour;
    IdUniteCalcul := idJour;
    LibelleDonnee := 'Date de la levée en jours';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;

    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['date_levee'].Strings.Text,'%var%',sVar);
  end;

  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '80 %';
    UniteCalcul := 'dj base 0';
    IdUniteSaisie := idDegreJour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Date de la levée dj base 0';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Date_de_la_levee_dj_base_0'].Strings.Text,'%var%',sVar);
  end;

  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Durée';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '10 90 %';
    UniteCalcul := 'dj base 0';
    IdUniteSaisie := idDegreJour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Durée de la levée dj base 0 90% 10%';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Duree_de_la_levee_dj_base_0_90_10'].Strings.Text,'%var%',sVar);
  end;
  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '80 %';
    UniteCalcul := 'dj base 3';
    IdUniteSaisie := idDegreJour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Date de la levée dj base 3 80 %';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Date_de_la_levee_dj_base_3_80'].Strings.Text,'%var%',sVar);
  end;
  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '50 %';
    UniteCalcul := 'dj base 3';
    IdUniteSaisie := idDegreJour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Date de la levée dj base 3 50 %';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
        (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Date_de_la_levee_dj_base_3_50'].Strings.Text,'%var%',sVar);
  end;
  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée';
    Entete[4] := '95 %';
    UniteCalcul := 'dj base 3';
    IdUniteSaisie := idDegreJour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Date de la levée dj base 3 95 %';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
         (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Date_de_la_levee_dj_base_3_95'].Strings.Text,'%var%',sVar);
  end;

  // Date de la levée
  Essai.CreeNouvelledonnee (ord (DonLeveeQualite),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeDonnee := ord (DonLeveeQualite);
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Date';
    Entete[2] := 'de la';
    Entete[3] := 'levée 50%';
    Entete[4] := 'théorique';
    UniteCalcul := 'dj base 3';
    IdUniteSaisie := IdDegrejour;
    IdUniteCalcul := idDegreJour;
    LibelleDonnee := 'Date de la levée dj base 3 50 % théorique';
    OrdreTri:= false;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    for i := 1 to Donnees.CountElement do
    begin
      if (donnees[i].IdTypeDonnee = ord (DonLeveePopulation)) and
         (donnees[i].GenereVarCalcul) then
         begin
           tyf := FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;
    FormuleDonneeCalculee.formule :=
     ReplaceStrStr (formules.ItemByName['Date_de_la_levee_dj_base_3_50_theorique'].Strings.Text,'%var%',sVar);
  end;

  Result := true;
end;

function TExpertDon.CreeDonneesAnalyseBarquettes : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;
  Essai.CreeNouvelledonnee (ord (DonRecolteTechnRichesse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;

  Essai.CreeNouvelledonnee (ord (DonRecolteTechnPotassium),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteTechnSodium),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteTechnAzote),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteTechnGlucose),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesReceptionSucrerie : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteRacineTerre),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;

  Essai.CreeNouvelledonnee (ord (DonRecolteRacine),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;

  Essai.CreeNouvelledonnee (ord (DonRecolteB2),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteN2),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Essai.CreeNouvelledonnee (ord (DonrecolteRichesse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesObservationsConservation: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  TypTmp : TCustCtnHECTYP50;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteTailleEchantillon),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    IdTypeMesure := 0;
    IdTypeCalculMesure := 0;
    Entete[1] := 'Nombre';
    Entete[2] := 'de racines';
    Entete[3] := 'avec';
    Entete[4] := 'pourriture';
    LibelleDonnee := 'Nombre de racines avec pourriture';
    UniteCalcul := '%';
    IdUniteSaisie := idPourcent;
    IdUniteCalcul := IdPourcent;
  end;

	{* Rapport pois des pourritures  *}
	Essai.CreeNouvelledonnee (ord (DonCalculee),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
	NumTmp := Numero;
	with Essai,Donnees [Numero] do
	 begin
		 IdTypeDonnee := ord (DonCalculee);
		 IdTypeMesure := 0;
		 IdTypeCalculMesure := 0;
     Entete[1] := 'Gravité';
     Entete[2] := 'pourriture';
     Entete[3] := 'des';
     Entete[4] := 'racines';
     LibelleDonnee := 'Gravité pourriture des racines (perte)';
     UniteCalcul := '%';
		 IdUniteSaisie := IdPourcent; //%
		 IdUniteCalcul := IdPourcent; //%
		 CopyAllNiveauUtilefrom (NumTmp,Numero);
		 RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
     TypTmp := Donnees.AtIdtypeDonnee (Ord(DonRecoltePoidsCollet));
     if TypTmp <> nil then
        begin
          Numero := TypTmp.IdRecord;
		      FormuleDonneeCalculee.UtiliseDonnee (Numero,true);
        end;
     typTmp := Donnees.AtIdtypeDonnee (Ord(DonRecolteRacineDecolletee));
     if TypTmp <> nil then
        begin
          Numero := TypTmp.IdRecord;
		      FormuleDonneeCalculee.UtiliseDonnee (Numero,true);
        end;
		 FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+crlf+
       ' if ((va+vb) <> 0) and (va<>dmva) and (vb<>dmvb) then'+crlf+
       '    begin'+crlf+
       '      if va*vb>0 then'+crlf+
       '         Result := 100*va/(va+vb)'+crlf+
       '        else'+crlf+
       '         result:=0;'+crlf+
       '    end'+crlf+
       '  else'+crlf+
       '    Result := dmvb;'+crlf+
  		 'end;';
	end;
end;

function TExpertDon.CreeDonneesControleCasse : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteTailleEchantillon),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    LibelleDonnee := LibelleDonnee+' casse';
  end;

  Essai.CreeNouvelledonnee (ord (DonRecolteCatCasse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := '0 à 2 cm';
    LibelleDonnee := LibelleDonnee + ' '+Entete[4];
    CoefCalc := 0;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCasse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := '2 à 4 cm';
    LibelleDonnee := LibelleDonnee + ' '+Entete[4];
    CoefCalc := 0.023;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCasse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := '4 à 6 cm';
    LibelleDonnee := LibelleDonnee + ' '+Entete[4];
    CoefCalc := 0.06;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCasse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := '6 à 8 cm';
    LibelleDonnee := LibelleDonnee + ' '+Entete[4];
    CoefCalc := 0.13;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCasse),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := '+ de 8 cm';
    LibelleDonnee := LibelleDonnee + ' '+Entete[4];
    CoefCalc := 0.23;
  end;

  Result := true;
end;

function TExpertDon.CreeDonneesControleDecolletage : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteTailleEchantillon),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    LibelleDonnee := LibelleDonnee+' décolletage';
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSousDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Pétioles';
    Entete[2] := '+ de 2 cm';
    LibelleDonnee := 'Pétioles + de 2 cm';
    CoefCalc := 0.15;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSousDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Pétioles';
    Entete[2] := '- de 2 cm';
    LibelleDonnee := 'Pétioles - de 2 cm';
    CoefCalc := 0.125;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSousDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Entières';
    Entete[2] := 'sans';
    Entete[3] := 'pétioles';
    LibelleDonnee := 'Entières sans pétioles';
    CoefCalc := 0.075;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSousDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Décolletage';
    Entete[2] := 'faible';
    LibelleDonnee := 'Décolletage faible';
    CoefCalc := 0.05;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSurDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Décolletage';
    Entete[2] := 'normal';
    LibelleDonnee := 'Décolletage normal';
    CoefCalc := 0;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSurDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Décolletage';
    Entete[2] := 'trop fort';
    LibelleDonnee := 'Décolletage trop fort';
    CoefCalc := 0.1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatSurDecollete),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Betteraves';
    Entete[2] := 'éclatées';
    LibelleDonnee := 'Betteraves éclatées';
    CoefCalc := 0.1;
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesCoordonneesParcellairesGPS: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  i : Integer;
  sVar : AnsiString;
  numTaille : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (donobsGPSLatitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  numTaille := Numero;
  with Essai,Donnees [Numero] do
  begin
//    Entete[4] := 'Bas Gauche';
//    LibelleDonnee := LibelleDonnee+' bas Gauche';
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
  end;
  Essai.CreeNouvelledonnee (ord (DonobsGPSLongitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
//    Entete[4] := 'Bas Gauche';
//    LibelleDonnee := LibelleDonnee+' bas Gauche';
    IdTypeMesure := IdTypeMesureDetaillee;  // saisie détaillée
    IdTypeCalculMesure := IdTypeCalculMesureMoyenne;  // moyenne
    CoefCalc := 1;
  end;

(*
  Essai.CreeNouvelledonnee (ord (donobsGPSLatitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  numTaille := Numero;
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Haut Gauche';
    LibelleDonnee := LibelleDonnee+' haut Gauche';
  end;
  Essai.CreeNouvelledonnee (ord (DonobsGPSLongitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Haut Gauche';
    LibelleDonnee := LibelleDonnee+' haut Gauche';
    CoefCalc := 1;
  end;

  Essai.CreeNouvelledonnee (ord (donobsGPSLatitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  numTaille := Numero;
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Haut Droite';
    LibelleDonnee := LibelleDonnee+' haut Droite';
  end;
  Essai.CreeNouvelledonnee (ord (DonobsGPSLongitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Haut Droite';
    LibelleDonnee := LibelleDonnee+' haut Droite';
    CoefCalc := 1;
  end;

  Essai.CreeNouvelledonnee (ord (donobsGPSLatitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  numTaille := Numero;
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Bas Droite';
    LibelleDonnee := LibelleDonnee+' bas Droite';
  end;
  Essai.CreeNouvelledonnee (ord (DonobsGPSLongitude),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[4] := 'Bas Droite';
    LibelleDonnee := LibelleDonnee+' bas Droite';
    CoefCalc := 1;
  end;
*)
end;

function TExpertDon.CreeDonneesNotationFourchage: boolean;
var
  Numero   : integer;
  NumTmp   : integer;
  i : Integer;
  sVar : AnsiString;
  numTaille : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteTailleEchantillon),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  numTaille := Numero;
  with Essai,Donnees [Numero] do
  begin
    Entete[3] := 'Fourchage';
    LibelleDonnee := LibelleDonnee+' fourchage';
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := '0-5 cm';
    LibelleDonnee := 'Notation fourchage 0-5 cm';
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := '5-10 cm';
    LibelleDonnee := 'Notation fourchage 5-10 cm';
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := '10-15 cm';
    LibelleDonnee := 'Notation fourchage 10-15 cm';
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := '15-20 cm';
    LibelleDonnee := 'Notation fourchage 15-20 cm';
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := '> 20 cm';
    LibelleDonnee := 'Notation fourchage > 20 cm';
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteObsFourchage),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[1] := 'Fourchage';
    Entete[2] := 'Pivotées';
    LibelleDonnee := 'Notation fourchage pivotées';
    CoefCalc := 1;
    CopyAllNiveauUtilefrom (NumTmp,Numero);
		RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];

		FormuleDonneeCalculee.UtiliseDonnee (Donnees[NumTaille].IdRecord,true);
    sVar := '';
    for i := 1 to Donnees.CountElement do
    begin
      if donnees[i].IdTypeDonnee = ord (DonRecolteObsFourchage) then
         begin
           FormuleDonneeCalculee.UtiliseDonnee (Donnees[i].IdRecord,true);
         end;
    end;

		FormuleDonneeCalculee.formule := '//pascalscript'+
			 crlf+
			 'begin'+
			 crlf+
			 '  Result := VA-(VB+VC+VD+VE+VF);'+
			 crlf+
			 'end;';
  end;
  Result := true;
end;

function TExpertDon.CreeDonneesControleCalibrage : boolean;
var
  Numero   : integer;
  NumTmp   : integer;

begin
  Result := false;
  Typ.CoefCalc := 1;

  Essai.CreeNouvelledonnee (ord (DonRecolteTailleEchantillon),Numero,TYP,ChkRep.getSelection,MADLogin.IdUtilisateur);
  NumTmp := Numero;
  with Essai,Donnees [Numero] do
  begin
    LibelleDonnee := LibelleDonnee+' calibrage';
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '< 40 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '40 à 50 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '50 à 60 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '60 à 70 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '70 à 80 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '80 à 90 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '90 à 100 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '100 à 110 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '110 à 120 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '120 à 130 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '130 à 140 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '140 à 150 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '150 à 160 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '160 à 170 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '170 à 180 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;
  Essai.CreeNouvelledonnee (ord (DonRecolteCatCalibre),Numero,TYP,ChkRep.getSelection,MadLogin.IdUtilisateur);
  with Essai,Donnees [Numero] do
  begin
    RepetitionsUtiles [Numero] := RepetitionsUtiles [NumTmp];
    CopyAllNiveauUtilefrom (NumTmp,Numero);
    Entete[3] := '> 180 mm';
    Entete[4] := '';
    LibelleDonnee := LibelleDonnee+' '+Entete[3];
    CoefCalc := 1;
  end;

  Result := true;
end;

procedure TExpertDon.Button1Click(Sender: TObject);
begin
  inherited;
  Label9.Caption := ValeurForm (2,12.23);
end;

end.
