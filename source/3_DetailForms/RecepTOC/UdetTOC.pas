unit UdetTOC;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, Db, HeCtn, Grids,UMESSAGES,
  dbgridsVert, dbGridVertPlus, DBGrids, dbGridPlus,CtnHecIoc50Lib,
  ImgList, ObjetsBlocDefEssai, CtnHeceti50Lib, Buttons, DictiosCtrls,
  StdCtrls, DBCtrls, HistoryCombo, Ctngrids,
  Wizard,DBOutils,Dictios,IdDictios,UMessagesDialogs,
  CtnHecNiv50Lib, CtnHecFac50Lib,
  CtnHecCar50Lib,  CtnHecOrd50Lib, CtnHecDis50Lib,
  UMAP,UEditeur, CtnHecToc50Lib, CtnDbCtrls, CtnListView, CtnHecIpr50Lib,
  IniManager,UAForm, Menus, RXDBCtrl, JPSplitr;

type
  TAspect=(Maxi,Mini,FacNiv);
  TDetTOC = class(TAForm)
    Panel1: TPanel;
    BarRequetes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    PageControl1: TPageControl;
    TSDispositif: TTabSheet;
    TSInformations: TTabSheet;
    TSImplantations: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    SetCAR: TCtnDataSet;
    SCAR: TDataSource;
    Panel5: TPanel;
    TVPRO: TTreeView;
    Splitter1: TSplitter;
    PanelDispositif: TPanel;
    Splitter2: TSplitter;
    Fact: TPageControl;
    TSFactDispositif: TTabSheet;
    TSFactChoixRepetition: TTabSheet;
    TSFactFacteurs: TTabSheet;
    SetFAC: TCtnDataSet;
    Panel6: TPanel;
    LocalisationSouhaitee: TDicComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Panel7: TPanel;
    GrIPR: TDBControlGrid;
    Panel8: TPanel;
    ToolBar5: TToolBar;
    Plus: TToolButton;
    Moins: TToolButton;
    TSIdentification: TTabSheet;
    TSFactNiveaux: TTabSheet;
    Panel10: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    GrFAC: TDBControlGridVert;
    PcDispositif: TTabControl;
    GrilleDispositif: TCtnStringGrid;
    Panel11: TPanel;
    Label8: TLabel;
    SFAC: TDataSource;
    SetNIV: TCtnDataSet;
    Sniv: TDataSource;
    SetFACIdentObj: TStringField;
    SetFACIdObj: TWordField;
    SetFACIdRecord: TIntegerField;
    SetFACIdTypeFacteur: TIntegerField;
    SetFACTypeStat: TWordField;
    SetFACNom: TStringField;
    SetFACNbNiveau: TWordField;
    SetFACNbTemoin: TWordField;
    SetNIVIdentObj: TStringField;
    SetNIVIdObjFacteur: TWordField;
    SetNIVIdObjNiveau: TWordField;
    SetNIVIdRecord: TIntegerField;
    SetNIVCorresNiveau: TWordField;
    SetNIVTemoin: TBooleanField;
    SetNIVNom: TStringField;
    SetNIVUtile: TBooleanField;
    SetNIVUtileDon1: TIntegerField;
    SetNIVUtileDon2: TIntegerField;
    SetNIVUtileDon3: TIntegerField;
    SetNIVCodeNFacteur: TStringField;
    SetNIVRegroupe: TBooleanField;
    SetNIVIdTypeNiveau: TIntegerField;
    GrTOC: TDBControlGridVert;
    Wizard1: TWizard;
    Indic: TLabel;
    Wizard2: TWizard;
    Label7: TLabel;
    Wizard3: TWizard;
    LabelMaster: TLabel;
    Panel13: TPanel;
    Wizard4: TWizard;
    ToolBar1: TToolBar;
    SkNiv: TToolButton;
    Label13: TLabel;
    Panel16: TPanel;
    ToolBar4: TToolBar;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    NumParc: TLabel;
    Label15: TLabel;
    DBText2: TDBText;
    DBText3: TDBText;
    PanelMilieu: TPanel;
    SpeedButton2: TSpeedButton;
    SpeedButton1: TSpeedButton;
    GrCAR: TDBControlGridVert;
    GrNIV: TDBControlGrid;
    MIOC: TMasterCtnHECIOC50;
    IOC: TCtnHECIOC50;
    ListeIOC: TCtnObjectList;
    Panel17: TPanel;
    Panel18: TPanel;
    Panel14: TPanel;
    Label12: TLabel;
    PanelIPR: TPanel;
    Panel19: TPanel;
    Wizard5: TWizard;
    AutorisePermutation: TCheckBox;
    ToolBar6: TToolBar;
    CreationBtn: TToolButton;
    ToolButton2: TToolButton;
    ChxRep: TCtnListView;
    Skriv: TToolButton;
    VoirTexteProtocole: TToolButton;
    IniManager: TIniManager;
    IniManagerIPR: TIniManager;
    SetCARNbLigsEssai: TWordField;
    SetCARNbColsEssai: TWordField;
    SetCARNbRepEssai: TWordField;
    SetCARNbFactsControle: TWordField;
    SetCARIdDispositif: TIntegerField;
    CreationDispMenu: TPopupMenu;
    Tiragealatoire1: TMenuItem;
    Planif: TMenuItem;
    Permutationcirculaire1: TMenuItem;
    Contrainte: TMenuItem;
    JPSplitter1: TJPSplitter;
    JPSplitter2: TJPSplitter;
    Provisoire: TDBControlGridVert;
    Panel9: TPanel;
    DISDEFINE: TLabel;
    TOCDEFINE: TLabel;
    JPSplitter3: TJPSplitter;
    ListeInfosDisponibles: TDicListBox;
    ListeInfosSouhaitees: TListBox;

    procedure Panel2Resize(Sender: TObject);
    procedure ToolButton23Click(Sender: TObject);
    procedure ToolButton24Click(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure TVPROClick(Sender: TObject);
    procedure PlusClick(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure GrTOCRowExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure ToolButton19Click(Sender: TObject);
    procedure ToolButton20Click(Sender: TObject);
    procedure ToolButton21Click(Sender: TObject);
    procedure GrilleDispositifSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure PageControl1Change(Sender: TObject);
    procedure SkNivClick(Sender: TObject);
    procedure GrilleDispositifDblClick(Sender: TObject);
    procedure GrilleDispositifKeyPress(Sender: TObject; var Key: Char);
    procedure GrilleDispositifCopy(Sender: TObject);
    procedure GrilleDispositifCut(Sender: TObject);
    procedure GrilleDispositifExit(Sender: TObject);
    procedure PcDispositifChanging(Sender: TObject; var AllowChange: Boolean);
    procedure PcDispositifChange(Sender: TObject);
    procedure AutorisePermutationClick(Sender: TObject);
    procedure tirageBtnClick(Sender: TObject);
    procedure PermuteBtnClick(Sender: TObject);
    procedure AutorisePermutationExit(Sender: TObject);
    procedure GrIPRCellClick(Column: TColumn);
    procedure FormDestroy(Sender: TObject);
    procedure PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
    procedure GrCARRowExit(Sender: TObject);
    procedure GrCARDblClick(Sender: TObject);
    procedure GrFACRowExit(Sender: TObject);
    procedure GrFACCloseUp(Sender: TObject; FieldName: String);
    procedure GrCARCloseUp(Sender: TObject; FieldName: String);
    procedure GrNIVExit(Sender: TObject);
    procedure TVPROCollapsing(Sender: TObject; Node: TTreeNode; var AllowCollapse: Boolean);

    procedure Gr_1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure GrilleDispositifEnter(Sender: TObject);

    procedure ChxRepExit(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure VoirTexteProtocoleClick(Sender: TObject);
    procedure GrIPRKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GrCARKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure GrilleDispositifMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure GrTOCCloseUp(Sender: TObject; FieldName: String);
    procedure PlanifClick(Sender: TObject);
  private
    { Déclarations privées}
    FDispositifActive:Boolean;

    DetIPR : TDetTOC;//Fenêtre imlantations prévues si nécessaire
    Essai : TCtnDefEssai;//Pointeur sur LocalBlocDef ou MAD.ESS

    FIdProtocole:longint;
    FReadOnly:BOOLEAN;
    FnbFact:Integer;
    Fmaster : string;    {BIB,TOC,IPR,REG...}
    FAspect:Taspect;   {Maxi,Mini,FacNiv}
    FFormat:Integer;   {9:grand format,4:PetitFormat}
    Oldnbfacts:Integer;
    OldActivePage:Integer;
    OldCAR : TCustCtnHecCAR50;
    OldFAC : TCustCtnHecFAC50; //Ancienne val d'un facteur
    function Confirme(St:string):Boolean; //question O/N
    procedure DebutTreeView;
    //Objet BlocDef interface
    procedure ActualiseListeNiveaux;
    procedure ActualiseListeRepetition;//Copie de l'objet vers le contrôle
    procedure InitFacteurInteraction;
    procedure ActualiseCAR;//Chgt nbfact ligs cols
    procedure Demarrage;
     //
    procedure GetParcelles;//remplit le StringGrid
    procedure SetParcelles;//Remplit l'obj. depuis stringgrid
    procedure GetInfoSouhaitee;//remplit liste des infos souhaiteées
    {Aspect de la fenetre}
    procedure PermetPermutation(V : boolean);
    procedure SetIdMaster (Value : string);
    procedure setAspect (Value:TAspect);
    function VerifieChamps : boolean;
     {Pb de composants inclus.}
    procedure AjoutePagesDynamiques(NbFac:Integer);
    procedure OtepagesDynamiques(NbFac:Integer);
    procedure OteNoeudsDynamiques(NbFac:Integer);
    procedure AjouteNoeudsDynamiques(NbFac:integer);
    procedure AjouteElementsDynamiques;
    procedure OteElementsDynamiques;
    procedure RenommeElementsDynamiques; // Change noms fact ds treeview etc
    procedure MetNiveaux(Fct:integer);
    procedure TailleGrilles; {Provisoire}
    { Nbre de facteurs pour elts. dyn.}
    function GetNbFact:Integer;
    procedure SetNbfact(Value:Integer);
    {Taille et position de la fenêtre: Browse ou plein écran}
    procedure SetGrandFormat;
    procedure SetPetitFormat;
    procedure ChargeBlocdefEssai (Cde : string);
    //fenetreIPR
    procedure PoseChild;
    //Comportement pour la saisie etc
    procedure setLectureSeule(Value:Boolean);
    { Messages}
    procedure WmsetlectureSeule (var Msg:TMessage); message WM_SETLECTURESEULE;
    procedure WmTodetForm (var msg:TMessage); message WM_TODETFORM;
    procedure VideBlocDefEssai;
    procedure WmInitSaisieDispositif(Var Msg:TMessage); Message WM_INITSAISIEDISPOSITIF;
    procedure WmValide(var Msg :Tmessage); Message WM_VALIDE; //Simule un cilick
   // sur bouton 'OK' si Wparam=1 ou Sur annul si Wparam=0
    procedure ShowExpertRapport;
  public
    property LectureSeule:Boolean read FreadOnly Write SetLectureSeule;
    property Idmaster : string Read FMaster Write SetIdMaster; {table Maitre}
    property Aspect:TAspect Read Faspect Write SetAspect;
    property NbFact:Integer read GeTNbFact write SetNbFact;
  end;


implementation

{$R *.DFM}

uses
  CtnSysTools,UmaD,uCreeNiv,UExpertETI,UexpertIPR,UExpertRap,CtnHecBib50Lib;

const //pour le TreeView
  SvPresentation = 'PARAMETRES';
  SvDispositif = 'Dispositif';
  SvChoixRepetitions = 'Choix des répétitions';
  SvVerification = 'Vérification';
  SvEtiquettes = 'Etiquettes';
  SvListeNiveaux = 'Liste des Niveaux';
  SvRapportProtocole = 'Edition Protocole';
  SvRetourtable = 'Retour Base essai';


procedure TDetTOC.FormCreate(Sender: TObject);
begin
  inherited;
//  PageControl1.ActivePage := TSFactFacteurs;
  OldCAR := TCustCtnHecCAR50.Create (self);
  OldFAC := TCustCtnHecFAC50.Create (self);
end;

procedure TDetTOC.FormDestroy(Sender: TObject);
begin //N.B. BlocdefEssai attribué ds "AssignMaster" (property Idmaster)
  inherited;
  IniManager.Close;
  if Assigned (DetIpr) then
     DetIpr.IniManagerIPR.Close;

  SetCar.CtnObject := nil;
  SetFac.CtnObject := nil;
  SetNiv.CtnObject := nil;

  OldCAR.Free;
  OldCAR := nil;
  OldFAC.Free;
  OldFAC := nil;

  DbText3.DataSource := nil;
  DbText2.DataSource := nil;
  GrTOC.DataSource := nil;

  MIOC.CtnMasterSource := nil;
  MIOC.CtnMasterFields := '';
  if IdMaster <> 'IPR' then
     Essai := nil; //Déréférence le  pointeur sur MAD.ESS
end;

procedure TDetTOC.FormShow (Sender: TObject);
begin  //Master affecté avant, entre "Create" et "Show"
  inherited;
  IniManager.Open;
  DebutTreeView;
  DBText2.Left := Indic.left+Indic.Width;
  if not (Essai.DispositifExiste(False)) and
    (PageControl1.ActivePage = TSIdentification) then
    begin
      PageControl1.ActivePage := TSFactFacteurs;
      PageControl1Change (Pagecontrol1);
      TSDispositif.TabVisible := false;
    end;

  OldActivePage := 0;
  IF not Assigned (SetCar.CtnObject) then
     SetCAR.CtnObject:=Essai.Description;
  IF not Assigned (SetFac.CtnObject) then
     SetFac.CtnObject := Essai.Description.ListeFacteurs;
  IF not Assigned (SetNiv.CtnObject) then
     SetNiv.CtnObject := Essai.Description.ListeFacteurs.ListeNiveaux;
  setCar.Active := true;
  SetFAC.Active := true;
  SetNiv.Active := true;

  IF IdMaster = 'IPR' THEN
     begin
       with TSImplantations do
       begin
         Visible := false;
         TabVisible := false;
         Enabled := false;
       end;
       with TSInformations do
       begin
         Visible := false;
         TabVisible := false;
         Enabled := false;
       end;

       exit; //ReadOnly géré par l'appelant
     end
   else
  IF IdMaster = 'BIB' THEN
     with TSImplantations do
     begin
       Visible := false;
       TabVisible := False;
       Enabled := false;
     end;

  LectureSeule := true;
  Indic.Left := BarRequetes.Left+BarRequetes.Width+3;
  DBText2.Left := Indic.Left+indic.width+3;
end;

 {Aspect de la fenêtre}
procedure TDetTOC.SetAspect(Value:TAspect);
var
  i,j:integer;

begin
  if FAspect = Value then exit;
  Faspect:=Value;
  if FMaster = 'BIB' then j := 2 else j := 1;
  case FAspect of
   Maxi:
     begin
      //  GrTOC.Visible:=True;
       Provisoire.Visible := True;
       for i := 0 to PageControl1.PageCount-j do
         PageControl1.pages[i].TabVisible := true;
      end;
   Mini:
     begin
       for i:=0 to PageControl1.PageCount-1 do
        PageControl1.pages[i].TabVisible := false;
      {pas de protocole=>Dbtext vide}
       Provisoire.Visible := false;
       PageControl1.ActivePage := TSIdentification;{Identification}
       TSIdentification.Refresh;
      end;
  end;
end;

{Elements du TreeView et des pages du tabsheet "dispositif"}
procedure TDetTOC.AjouteElementsDynamiques;
var
 nf:Integer;

begin
  if not (Assigned(Essai)) then exit;
  Nf := Essai.NombreFacteursReels;
  if Nf < 1 then exit; {nf=nbre de facteurs}
  if OldNbFacts = nf then
     begin
       RenommeElementsDynamiques;
       Exit;
     end;

  OteNoeudsDynamiques (Oldnbfacts);
  OtePagesDynamiques (OldNbfacts);
  AjoutenoeudsDynamiques (nf);
  AjoutePagesDynamiques (Nf);
  Oldnbfacts := Nf;
  if (Nf <> 0) and (PageControl1.ActivePage = tsDispositif) then
     begin
       TvPro.FullExpand;
       Tvpro.Selected := Tvpro.Items[1];
       Fact.ActivePage := TSFactFacteurs;
       TvProClick (Tvpro);
     end;
end;

procedure TDetTOC.OteElementsDynamiques;
begin
  OtenoeudsDynamiques (OldnbFacts);
  OtePagesDynamiques (Oldnbfacts);
  OldnbFacts := 0;
end;

{Dit ds quelle table se trouve identObj}
procedure TDetTOC.SetIdMaster (Value : string);
begin
//  if FMaster = Value then exit;
  FMaster := Value;
  if FMaster = 'BIB' then
     begin
      //précautions
       TOCDefine.Visible := true;
       Essai := MAD.Ess;//Doit être déjà chargé
       GrTOC.DataSource := Mad.SBib;
        //Infos souhaitées
       MIOC.CtnMasterSource := MAD.BIB;
       MIOC.CtnMasterFields := 'IdProtocole';
       DBText2.DataSource := Mad.SBIB;
       GrIpr.Datasource := nil;
       DbText3.Datasource := nil;
       if Assigned (detIPR) then
          detIpr.free;
       DetIpr := nil;
       LabelMaster.Caption := loadResstring(@SidentImpl);
       Indic.Caption := ' ESSAI ';
       // accès implantations (pas de sens sur BIB)
       //conformation LOCKED READONLY Tabsheet INFORMATIONS SOUHAITEES
       LocalisationSouhaitee.Enabled := false;
       panel6.Visible := False;
       PanelMilieu.Visible := False;
       ListeInfosDisponibles.visible := False;
       Panel19.Visible := true;
       ListeInfosSouhaitees.Color := ClSilver;
       ListeInfosSouhaitees.Cursor := CrNo;
       // Crée un objet pour voir Protocole correspondaant
     end
  else
  if Fmaster = 'TOC' Then
     begin
       TOCDefine.Visible := false;
       Essai := MAD.Ess;
       GrToc.DataSource := Mad.STOC;
       MIOC.CtnMasterSource := MAD.TOC;
       MIOC.CtnMasterFields := 'IdRecord';
       GrIpr.Datasource := Mad.SIPR;
       DbText3.Datasource := Mad.SIPR;
       DBText2.DataSource := Mad.STOC;

       if not Mad.Param.isAdministrateur then
          begin //Conformation LOCKED READONLY Tabsheet INFORMATIONS SOUHAITEES
            SKNiv.Visible := false;
            LocalisationSouhaitee.Enabled := false;
            panel6.Visible := false;
            PanelMilieu.Visible := false;
            ListeInfosDisponibles.visible := false;
            Panel19.Visible := true;
            ListeInfosSouhaitees.Color := ClSilver;
            ListeInfosSouhaitees.Cursor := CrNo;
          end;
     end
  else
  if FMaster = 'IPR' then
     begin
       TOCDefine.Visible := false;
       Essai := TCtnDefEssai.Create (self); //BlocDef LOCAL ds ce cas
       Essai.IdentObj := MAD.IPR.IdentObj;
       Essai.LoadAll;
       LabelMaster.Caption := LoadResstring(@SIdentImpl);
       Indic.Caption := LoadResstring(@SImplantation);
       DBText2.DataSource := Mad.SIPR;
       LocalisationSouhaitee.Enabled := false;
       panel1.Visible := false;
       ListeInfosDisponibles.visible := false;
       GrTOC.DataSource := Mad.SIPR;
     end;
end;

{Provisoire :Lignes-colonnes des Stringgrids}
procedure TdetTOC.Taillegrilles;
begin
  with GrilleDispositif do
  begin
    ColCount := Essai.NombreColonnes;
    RowCount := Essai.Nombrelignes;
  end;
end;

{Gestion dynamique du TabControl"PcDispositif"}
procedure TDetTOC.AjoutePagesDynamiques (NbFac:Integer);
var
  i:Integer;
  st:String;

begin
  if Essai.NombreFacteursReels < 1 then exit;
  with Pcdispositif do
  begin
    for i:=1 to Essai.NombreFacteursReels do
    begin
      st := Essai.NomFacteur(i);
      PcDispositif.Tabs.Add(St);
      if st = '' then
         PcDispositif.tabs[Pcdispositif.Tabs.count-1] := LoadResstring(@SDefNameFac)+intTostr(i)
       else
         PcDispositif.Tabs[Pcdispositif.Tabs.count-1] := st;
    end;
  end;
  TailleGrilles;
end;

procedure TDetTOC.OtePagesDynamiques(NbFac:Integer);
var
   i:Integer;

begin
  if nbfac < 1 then exit;
  with PcDispositif do
    for i:=Tabs.Count downto 3 do
      Tabs.delete(i-1);
end;


{ Gestion dynamique du TreeView}
procedure TDetTOC.OteNoeudsDynamiques(NbFac:integer);
var
  i:integer;

begin
  if (nbFac<1) then exit;
  with TvPro.Items do
    for i:=1 to NbFac do Delete(TVPro.items[1]);
end;

procedure TDetTOC.AjouteNoeudsDynamiques(NbFac:Integer);
var
  i:Integer;
  St:string;
  Nod1,nod2:TTreeNode;

begin
  if (nbFac < 1) then exit;
  with TVpro.Items do
  begin
    for i:=NbFac downto 1 do
    begin
      St:=Essai.NomFacteur(i);
      if st='' then
         begin
           St:='FACTEUR_'+IntToStr(i); {nom par défaut}
           Essai.Description.NomFacteur[i]:=st;
          end;
      Nod1:=AddChildFirst(TVPRo.Items[0],st);
      Nod1.selectedIndex:=1;
      Nod2:=Addchild(Nod1,SvListeNiveaux);
      Nod2.selectedIndex:=1;
    end;
  end;
end;

{Gestion pilotage avec le TreeView}
procedure TDetTOC.Panel2Resize(Sender: TObject);
begin
  ListeInfosDisponibles.Width:=ROUND(Panel2.width/2);
  Label4.Left:=ListeInfosDisponibles.left;
end;

procedure TDetTOC.ToolButton23Click(Sender: TObject);
var
  i,Idinformation,Idlocalisation:Integer;
  element : string;
  NewObj:TCustCtnHecIOC50;

begin
  if LocalisationSouhaitee.text='' then
     begin
       ShowMessage(LoadResString(@SLOCpasPret));
       exit;
     end;
   if ListeInfosDisponibles.Items.Count = 0 then exit;
   ListeInfosSouhaitees.Tag:=1;
   for i := 0 to ListeInfosDisponibles.Items.count-1 do
   if ListeInfosDisponibles.selected[i] then
      begin
        Element:=Concat(LocalisationSouhaitee.text,'===>',ListeInfosDisponibles.Items[i]);
        Idlocalisation:=localisationsouhaitee.ItemId;
        IdInformation :=Dictionnaires.LibelleToID (idDic[diDicTypeInformation],ListeInfosDisponibles.Items[i]);
        if ListeInfosSouhaitees.Items.IndexOf (element) = -1 then
           begin
             ListeInfosSouhaitees.Items.ADD(element);
             Newobj:=(ListeIOC.CreateAndAddCtnobject as TcustCtnHecIOC50);
             NewObj.Idprotocole:=Mad.Toc.IdRecord;
             NewObj.IdInformation:=Idinformation;
             NewObj.IdLocalisation:=IdLocalisation;
           end;
      end;
end;

procedure TDetTOC.ToolButton24Click(Sender: TObject);
var
 i,j:Integer;

begin
  if ListeInfosSouhaitees.Items.Count = 0 then exit;
  ListeInfosSouhaitees.Tag:=1;
  j:=ListeInfosSouhaitees.Items.count-1;
  for i:=j downto 0 do
   if ListeInfosSouhaitees.selected[i] then
      begin
         ListeInfosSouhaitees.Items.delete(i);
         MIOC.Suppress(ListeIOC.ObjectItems[i]);
      end;
end;

//********************************************************
//                   Boutons de validation
//********************************************************

procedure TDetTOC.WmValide (var Msg: Tmessage);
begin   //fait exactement comme un click de souris
  if LectureSeule then Exit; //boutons non validables
  Case Msg.wParam of
    WpCancel : NoClick(No);
    WpValidate : OkClick(OK);
  end;
end;

procedure TDetTOC.NOClick(Sender: TObject);
begin
  if Sender is TToolButton then
     IF (sender as TtoolButton).Name= 'NO' then
        if MessageDLG(LoadRessTring(@SBoutonNo),MtConfirmation,[MbYes,MbNo],0) <> MrYes then
           exit;

  if Mad.ESS.OneModified then
  if IdMaster = 'BIB' then
     Mad.BBibAfterScroll(Mad.BBIB);

  if IdMaster = 'TOC' then
     if Mad.TOC.OneModified then
        Mad.BTocAfterScroll (MAD.Btoc);

  if Assigned (DetIPR) then
     if IdMaster = 'TOC' then
        detIPR.ChargeBlocDefEssai(''); //clignottement

  if IdMaster <> 'IPR' then
     sendmessage (Application.mainForm.handle,WM_DECOLLE,WpLectureSeule,0);
end;

procedure TDetTOC.OKClick(Sender: TObject);

  procedure ListBoxToCtnListIOC; //remplit l'objet IOC depuis controle
  var
    NIOC:TCustCtnHecIOC50;
    i:Integer;
    S1,S2,S3:String;
   begin
     if ListeInfosSouhaitees.Items.count = 0 then exit;//vide
     for i := 0 to ListeInfosSouhaitees.Items.count-1 do
     begin
        S1:=ListeInfosSouhaitees.Items[i];
        S2:=Copy(S1,1,Pos('=',S1)-1);
        S3:=Copy(S1,Pos('>',S1)+1,30);
        NIOC:=ListeIOC.CreateAndAddCtnObject As TCustCtnHecIOC50; //crée un Ctn vide
        Nioc.IdProtocole:=MAD.TOC.IdRecord;
        NIOC.IdInformation:=Dictionnaires.LibelleToId(Iddic[diDicTypeInformation],S3);
        NIOC.IdLocalisation:=DiCtionnaires.LibelleToId(IdDic[DiDicLocalisationMesure],S2);
     end;
  end;

begin
  Perform(WM_NEXTDLGCTL, 0, 0);
   //récupère les rep.choisies et les met dans l'objet "Ess" (TCtnDefEssai)
  if Essai.DispositifExiste (False) then
     begin
       // Récupération du dispositif
       if FDispositifActive then
          SetParcelles;
       FDispositifActive := false;

       if setFac.Modified then
          Essai.Description.facteurs[setFac.Recno].Modified := true;
      if not LectureSeule then Essai.StoreALL;
     end;

  //récupère les infos souhaitées
  if ListeInfosSouhaitees.Tag<>0 then
     begin //si On a changé la liste desfos souhaitées
     //  ListBoxToCtnListIOC; déjà fait
       if not LectureSeule then MIOC.Store; //sauve ces infos?
       ListeInfosSouhaitees.Tag:=0;
    End;
  if IdMaster = 'IPR' then Exit; // modifier IPR existant : interdit
  if Idmaster = 'BIB' then
     begin
       if not LectureSeule then
          begin
            if MAD.Bib.Modified then
               begin
                 MAD.BIB.TransferToDataset (MAD.BBib);
               end;
            Mad.Store (Mad.Bib);
          end;
     end
  else
   if IdMaster = 'TOC' Then
      begin
        if not LectureSeule then
        MAD.TOC.Store; //Sauve le protocole si changé ds la fiche
        //MAD.TOC.refresh;// Ceci sauve aussi les chts IPR par maître-détail
       // MAD.Btoc.refresh;//TTable pour le Browse
      end;

  //Sauve les éventuelles modifs dans le dispositif de ipr
  if Assigned(DetIPR) then
     begin
       if not LectureSeule then
       begin
         DetIPR.OKclick (Sender);
         DetIPR.NoClick (nil);
       end;
     end;
  Sendmessage (Application.mainForm.handle,WM_DECOLLE,WpLectureSeule,0);
end;

procedure TDetTOC.SetGrandFormat;
begin
  if idMaster = 'IPR' then
     begin
       SendMessage(Application.mainForm.Handle,WM_TODETFORM,WpFormatFenetreIPR,0);
       exit;
    end;
  if FFormat = 9 then exit;
  SendMessage (Application.mainForm.Handle,WM_SETARRANGEMENT,0,9);
  PanelDispositif.Visible := true; {2e détail visible Fen_31211}
  PanelDispositif.Width := ROUND (2*Width/3);
  Panel5.Align := AlClient;
  FFormat:=9;
end;

procedure TDetTOC.SetPetitFormat;
begin
  if IdMaster='IPR' then
     begin
       SendMessage(Application.MainForm.Handle,WM_TODETFORM,4,1);
       exit;
     end;

  if ((Aspect = FACNIV) or (FFormat=4)) then exit;   {Déjà fait}

  SendMessage (Application.MainForm.handle,WM_SETARRANGEMENT,0,4);
  PageControl1.ActivePage := TSIdentification;
  FFormat:=4;
end;


procedure TDetTOC.ShowExpertRapport;
var
  Rap:TExpertRAP;
  Editeur : TEditeur;

begin
  Rap := TExpertRAP.Create(Self);
  with Rap do
  begin
    EssaiTmp := Essai;
    EssaiTmp.SelectionInformation := MAD.Loc;
    if IdMaster = 'BIB' then
       begin
         EssaiTmp.FicheImplantation := MAD.BIB;
         EdiImplantationEssai.Visible := true;
         EdiAdresseExperimentateurs.Visible := false;
       end
     else
       begin
         EdiImplantationEssai.Visible := false;
         EdiAdresseExperimentateurs.Visible := false;
       end;
    if (IdMaster = 'TOC') or
       (IdMaster = 'IPR') then
       EssaiTmp.Protocole := MAD.TOC;
    Caption := 'Rapport Essai '+Essai.IdentObj;
    EdiEtiquettesVisite.Visible := false;
    EdiInformations.Visible := false;
    EdiMesuresEtObservations.Visible := false;
    EdiPlanDeVisite.Visible := false;
    if showModal = mrOk then
       begin
         Editeur := TEditeur (SendMessage (Application.MainForm.Handle,wm_SHOWEditeur,0,longint (Caption)));
         EssaiTmp.EditeRapportSynthese (Editeur.WPRichText,TYTexte);
         EssaiTmp.InformationRapport.ClearContent;
         EssaiTmp.FicheImplantation := nil;
       end;
    EssaiTmp.FicheImplantation := nil;
    EssaiTmp.Protocole := nil;
    EssaiTmp.SelectionInformation := nil;
  end;
  Rap.Free;
end;


procedure TDetTOC.TVPROClick(Sender: TObject);
var                       //sender is TTreeView
  i:Integer;
  S : TStringList;
  ExpertEti :TexpertETI;
  Editeur : TEditeur;

begin
  with TVPro do
  begin
    if Selected.AbsoluteIndex = 0 then
       begin
         Tvpro.Fullexpand;
         Exit;
       end;

    if Selected.Text = SvRetourTable then
       begin
         if IdMaster='IPR' then
            PageControl1.ActivePage := TSIdentification;
         SetPetitFormat;  {position DETAIL et page1}
         TvPro.Selected := TvPro.Items[1];
         Fact.ActivePage := TSFactFacteurs;
         OldActivePage:=0;
         exit;
       end;

    //************** ICI EDITION RAPPORT **********
    if Selected.Text = SvRapportProtocole then
       begin
         ShowExpertRapport;
         Exit;//pas d'action sur cette fenêtre
       end;

    SetGrandFormat; {Mode Plein écran}
    if selected.text = SvDispositif then
       begin
         Fact.Activepage := Fact.Pages [2];
         TailleGrilles;
         if ((Essai.NombreColonnes <> 0) and (Essai.NombreLignes<>0)) then
            GetParcelles; //remplit le stringrid
         FDispositifActive := true;
         //ajouté
       end
     else
    if Selected.Text = SvChoixRepetitions then
       begin  //centralisé sur chargement essai
         Fact.Activepage := Fact.Pages[3];
       end
     else
    if Selected.Text = SvVerification then
       begin
         try
           if Essai.VerifieDispositif(0) then
              MessageDlg (LoadResstring(@SDispCorrect),MtInformation,[MbOK],0);
             //Si pas correct=>Messages faits par l'objet
         finally
         end;
       end
      else
    if Selected.text = SvEtiquettes then
       begin
         if not LectureSeule then //Oblig. traiter les modifs en attente avant.
            begin  //Message envoyable par ipr
              //On valide d'office si on est encore en mode modification
              SendMessage (Application.MainForm.Handle,WM_VALIDE,WpValidate,0)
            end;
         ExpertEti := TExpertEti.Create (Self);
         Essai.CreateEtiquettes;
         ExpertEti.Caption := ExpertEti.Caption + ' pour '+Essai.IdentObj;
         ExpertEti.Essai := Self.Essai;  //BlocDefEssai de l'APPELANT (detToc,detIPR)

         if ExpertEti.ShowModal = mrOk then
            begin
              Editeur := TEditeur (SendMessage (Application.MainForm.Handle,wm_SHOWEditeur,0,longint (ExpertEti.Caption)));
              Essai.PrepareEtiquettes(Editeur.WPRichText);
            end;

         ExpertEti.Free;
         Essai.DestroyEtiquettes;
       end
     else
    if Selected.Text = SvListeNiveaux then
       begin
         i:=Round (Selected.AbsoluteIndex/2);
         Essai.FactEncours := I;
         OldFAC.CopyContentFrom (Essai.Description.facteurs[Essai.FactEnCours]);
         // Quand on change de facteur, OldFac s'initialise de toute façon
         Label12.Caption := '  '+Essai.NomFacteur(Essai.FactEnCours);
         SetFac.RecNo := i;
         OldFAC.CopyContentFrom (Essai.Description.facteurs[Essai.FactEnCours]);
         //lig 1070
         if Essai.NombreNiveauxFacteur(i) <> 0 then
            with Essai.Description.Facteurs[i] do
            begin
              Fact.ActivePage:=Fact.Pages[1];
              if CountElement=0 then
                 CompleteListeNiveau;
              SetNiV.CtnObject := nil;
              SetNIV.CtnObject := Essai.Description.Facteurs[i].ListeNiveaux;
              setNiv.Active := true;
//              SetNiv.refresh;
//              grniv.Refresh;
            end
          else
            begin //cas où il n'y a pas de niveaux
              TVPro.Selected := Tvpro.Items[Tvpro.selected.AbsoluteIndex-1];
              TvproClick (TvPro);
              EXIT;
            end;
       end
     else  //NOEUDS DYNAMIQUES
       {Facteurs}
       begin
         Fact.ActivePage:=Fact.pages[0];
         i:=ROUND((Selected.AbsoluteIndex+1)/2);
         if ((i>3) or (i<=0)) then exit;
         Essai.FactEncours := I;
         OldFAC.CopyContentFrom (Essai.Description.facteurs[Essai.FactEnCours]);
         // Quand on change de facteur, OldFac s'initialise...
         label12.Caption:='  '+Essai.NomFacteur(Essai.FactEnCours);
         SetFac.RecNo := i;
       end;
  end;
  Label13.Caption:=' Fac.'+intToStr(Essai.factEncours)+' : '+Essai.NomFacteur(Essai.FactEnCours);
end;

procedure TDetTOC.PlusClick(Sender: TObject);
Var
  expertIPR:TexpertIPR;
  st:string;

begin  {Main montre l'expert IPR}
  (*SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,5); //STORE+refresh *)
  if Assigned(DetIPR) then
     begin
       ExpertIPR := TExpertIPR.create(Self);
       ExpertIPR.ShowModal; //fait le STORE
       if mad.LIPR.Count > 0 then
          begin
            Mad.SetIPR.Last;
            St:=(Mad.LIPR.ObjectItems[Mad.LIPR.count-1] as TCustCtnHecIPR50).IdentObj;
          end;
       DetIPR.ChargeBlocDefEssai(St); //charge le dernier élément ipr en principe
   End;
  GrTOC.tag:=1;
  Gripr.tag:=1;
end;

procedure TDetTOC.MoinsClick(Sender: TObject);
begin
  if not Assigned(DetIPR) then exit; //Fenetre IPR pas prête
  if Not LectureSeule then exit;//on DOIT avoir validé le protocole!!
  if MAD.LIPR.Count<=0 then exit; //Pas d'implantation prévue : Ipr est vide
  if MessageDlg(LoadResString(@SeffacerImplantation),mtConfirmation, [mbYes, mbNo],0)=mrYes then
     begin
      //1°-Supprime IPR courant
       MAD.TOC.Suppress(Mad.TOC.ObjectItems[Mad.SetIPR.RecNo-1]); //Supprime dans l'objet
       MAD.TOC.Store;
       MAD.IPR.Refresh; //IPR est un CtnHecIPR50
       if MAD.LIPR.Count <> 0 then  //Si il y a des IPR ds la liste
          DetIPR.ChargeBlocdefEssai('')//recharge le blocdef sur ipr courant après suppress
        else
          detIPR.TSDispositif.TabVisible:=False;//Pas d'IPR donc pas de dispositif à voir
    end;
end;

function TDetTOC.VerifieChamps:boolean;
begin
  Result:=True;
  with MAD.TOC DO
  begin
    if Annee = '' then result := False
      else
    if Codeprotocole = '' then result := False
      else
    if Rubrique='' then result := false
      else
    if TypeEssai = '' Then Result := false;
  end;
end;

procedure TDetTOC.GrTOCRowExit(Sender: TObject);
begin
  if IdMaster<>'TOC' then exit;
  if not MAD.Toc.Modified then exit;
  if LectureSeule then exit;
  if VerifieChamps then
     begin
       MAD.TOC.IdentObj := Copy (MAD.TOC.Annee,3,2)+MAD.Toc.Codeprotocole+'$$#';
       GrTOC.Tag:=1; //indice de modif sur toc
       Aspect:=Maxi;
     end;
end;

procedure TDetTOC.BitBtn1Click(Sender: TObject);
begin {montre ExpertBIB chargé ??}
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,1,2);
end;

function TDetTOC.GetNbFact:Integer;
var
 nb:integer;

begin
  Result:=0;
  Nb := Essai.Description.FacteursControles;
  if nb < 0 then
     begin
       Essai.Description.facteursControles:=0;
       Essai.Description.facteursreels:=0;
       EXIT;
     end
   else
  if nb>3 then
     begin
       Essai.Description.facteurscontroles:=0;
       Essai.Description.facteursreels:=0;
       EXIT;
     end;
  Essai.Description.facteursControles:=Nb;
  Nb:=ROUND(exp(nb*Ln(2)))-1;
  Essai.Description.facteursReels:=nb;
  Result:=Nb;       {nb de facts réels}
end;

procedure TDetToc.SetNbfact(Value:Integer); {Entree:fact ctrlés}
begin
  Essai.Description.FacteursControles:=Value;
  Fnbfact:=GetNbFact;
  AjouteElementsDynamiques;
end;

procedure TDetTOC.Demarrage;
begin
   //Primitivement dans OnShow
  TSDispositif.tabVisible := False;
  Fact.ActivePage := TSFactFacteurs;
end;

 //********************************************************************
 //                            WM_MESSAGES
 //********************************************************************
PROCEDURE TDetTOC.WmTodetForm (var msg:TMessage);
var
  St:string;

  function litCode (code : string) : string;
  begin
    if Code[7]='$' then Result:='TOC' ELSE
    if Code[8]='#' then result:='BIB' else
    iF Code[8]='$' Then Result:='IPR' else
    if Code[8]='@' Then Result:='REG' Else Result:='';
  End;

begin
if not Assigned (Essai) then exit;
  case Msg.Wparam of
    WpCLOTURE :
      Begin
        Skriv.ImageIndex := 2;
        exit;
      End;
    WpNOCLOTURE :
      Begin
        Skriv.ImageIndex:=14;
        exit;
      End;
    WpValidate:
      Begin
        If OK.Enabled then
           OKclick(OK);
      End;
    WpCancel:
      Begin
        if no.Enabled then
           NoClick(NO);
      End;
    WpAssigneTable:
      BEGIN
        IdMaster := string (msg.Lparam); {SetMasterTable}
        Msg.Result := 0;
        Demarrage;
      END;
    WpChargeBlocDefEssai:
      if Msg.LParam <> 0 then
         begin
        //réoriente les messages destinés à detIPR si il existe et est visible
           if ((string(Msg.Lparam) = 'IPR') and Assigned (detIpr) and
              (PageControl1.ActivePage = TSImplantations)) then
              begin
                SendMessage (DetIpr.Handle,WM_TODETFORM,Msg.Wparam,Msg.Lparam);
                exit;
              end;
           if string (Msg.Lparam) <> IdMaster then exit;
           ChargeBlocdefEssai (''); //Pas de code=>Charge l'obj en cours
           Msg.Result := 0;
         end;
    WpVideBlocDefEssai:
      begin  //Message de vidage
       //réoriente les messages destinés à detIPR si il existe et est visible
        if Msg.LParam <> 0 then
           if ((string(Msg.Lparam) = 'IPR') and Assigned(detIpr) and
              (PageControl1.ActivePage = TSImplantations)) then
              begin
                if Assigned(DetIPr) then detIPR.Essai.ClearContentAll;
                exit;
              end;
        if Assigned (Essai) then
           Essai.ClearContentAll;
       end;
    WpChargeBlocdefAvecCode:
      begin
        if Msg.LParam <> 0 then
           if ((string(Msg.Lparam)='IPR') and
              (Assigned(detIpr)) and (Idmaster='TOC')And
              (PageControl1.ActivePage = TSimplantations)) then
              begin
                SendMessage (DetIpr.Handle,WM_TODETFORM,Msg.Wparam,Msg.Lparam);
                exit;
              end;
        if Msg.LParam <> 0 then
           Idmaster := LitCode (String (Msg.Lparam));
        ChargeBlocDefessai ('');
      end;
    WpFormatFenetreIPR:
      begin //affichage format IPR
        if not Assigned (DetIpr) then exit;
        case Msg.Lparam of
         0 :
           begin  //Big Format
             GrIPR.Visible := false;
             Plus.visible := false;
             Moins.Visible := false;
             ToolBar5.Refresh;
           end;
         1:
           begin  //Small format
             GrIpr.Visible := true;
             if MAD.Param.IsAdministrateur then
                begin
                  Plus.visible:=True;
                  Moins.Visible:=True;
                end;
             ToolBar5.refresh;  //Pb affichage
           end;
        end;
      end;
    WpDetruitDispositif:
      begin //Messages de destruction
        Essai.Suppress;
        Essai.Description.Refresh;
        TSDispositif.TabVisible:=False;
      end;
    WpActualiseCAR:
      begin
        ActualiseCAR;
        OldCar.CopyContentFrom(Essai.description);
      end;
  end;
  msg.result:=0;
end;

procedure TDetTOC.ToolButton19Click(Sender: TObject);
var
 i,j:Integer;

begin
  if PcDispositif.TabIndex = 4 then exit;
  Sendmessage(GRilleDispositif.handle,WM_CUT,0,0);
  For i:=0 TO GRilleDispositif.RowCount-1 DO
    for j:=0 to GRilleDispositif.colcount-1 do
      IF Trim(GRilleDispositif.Cells[j,i])='' then
         GRilleDispositif.cells[j,i]:='0';
end;

procedure TDetTOC.ToolButton20Click(Sender: TObject);
begin
  SendMessage(GrilleDispositif.Handle,WM_COPY,0,0);
end;

procedure TDetTOC.ToolButton21Click(Sender: TObject);
begin
  if PcDispositif.TabIndex = 4 then exit;
  SendMessage (GrilleDispositif.Handle,WM_PASTE,0,0);
  GrilleDispositif.tag:=1;
end;

procedure TDetTOC.GrilleDispositifSelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
var
  cl:String;
  i:Integer;
  nl:integer;

begin
  nl := Essai.NombreLignes;
  {pas fini}
  if not Essai.ParcellesUtiles[nl-ARow,ACol+1] then
     begin
       NumParc.caption:=LoadResString(@SInvalidParcelle);
       exit;
     end;
  if Acol+1<10 then
     Cl:='0'+IntTostr(ACol+1)
   else
     Cl:=IntTostr(Acol+1);

  Cl:=IntToStr(nl-ARow)+Cl;
  Cl:=Concat(' Parcelle ',Cl);
  Cl := Cl + ' Rép '+IntToStr (Essai.NiveauFacteur[0,nl-ARow,Acol+1]);
  for i := 1 to Essai.NombreFacteursReels do
    Cl:=Cl+'  Fact.'+IntTostr(i)+' Niv.'+IntTostr(Essai.NiveauFacteur[i,nl-ARow,Acol+1]);
  NumParc.Caption:=Cl;
end;

procedure TDetTOC.PageControl1Change(Sender: TObject);
Var
  CodeIpr : string;

begin
  case PageControl1.ActivePage.PageIndex of
   0: begin // TSIdentification
        SetPetitFormat;
        FFormat:=4;
        Fact.ActivePage:=Fact.Pages[0];
        try
          if Essai.DispositifExiste(False) then
             begin
               if Essai.FactEnCours > 0 then
                  if Assigned (Essai.Description.facteurs[Essai.FactEnCours]) then
                     Essai.Description.facteurs[Essai.FactEnCours].Modified := setFac.Modified;
             end;
        except
        end;
        setFac.Active := false;
      end;

    1:begin //TSDispositif
        if not Essai.DispositifExiste(False) then exit;
        PCDispositif.TabIndex := 0;
        setFac.Active := true;
        SendMessage (Self.Handle,WM_INITSAISIEDISPOSITIF,0,0);
      end; //Fin du Cas 1

   2:begin // TSInformations
       if ((IdMaster='BIB') or (not Mad.Param.IsAdministrateur)) then
          begin
            if FFormat <> 4 then
               begin
                 SendMessage (Application.MainForm.handle,WM_SETARRANGEMENT,0,4);
                 FFormat:=4;
               end;
          end
        else
          begin
            SetGrandFormat;
            FFormat:=9;
          end;
       OldActivePage := PageControl1.ActivePage.PageIndex;
       ListeInfosSouhaitees.Align:=alClient;
      // Getinfosouhaitee;  //Copie de l'objet vers le contôle TlistBox
     //  ListeInfossouhaitees.refresh; {Centralisé sur chargeBlocDefessai}
       if IdMaster <> 'TOC' then exit;
     end;

// Implantation prévue
   3:begin // TSImplantions
       SetGrandFormat;
       FFormat:=9;
       if not Assigned (DetIpr) then
          begin
            PoseChild;//Si existe pas, Met une 2e fenetre TOC basée sur IPR
          end;
          //Cas où detIPR existe déjà
       if (mad.LIPR.Count<>0) then
           begin
             MAD.SetIPR.First;
             CodeIPR := (MAD.LIPR.ObjectItems[0] as TCustCtnHecIPR50).identObj;
             DetIPR.ChargeBlocDefessai(CodeIpr); //si vide=>charge code courant
           end
         else
           begin
             detIPR.Essai.ClearContentAll;
             DetIPR.TSDispositif.TabVisible := false;
           end;
      end;
   end; //Fin du CASE OF
  Panel5.Visible := true;
  Panel5.Align := AlClient;
  panel5.Refresh;
  OldActivePage := PageControl1.ActivePage.PageIndex;
end;

procedure TDetToc.ActualiseListeRepetition;//Copie de l'objet vers le contrôle
begin
  Essai.RepetitionAsListItems (ChxRep);
  ChxRep.RefreshSelection (Essai.ListeSelRepetition [0]);
end;

procedure TDetTOC.ChargeBlocdefEssai (Cde : string);
var
  st : string;

begin
  if not Assigned (Essai) then exit;
  if trim (cde)= '' then
     begin  //Si vide=>Recherche automatique du code courant
       if Idmaster = 'TOC' then
          St := Mad.TOC.IdentObj
        else
       if Idmaster = 'BIB' then
          St := Mad.BIB.IdentObj
        else
       if IdMaster = 'IPR' then
          st := Mad.IPR.IdentObj;
     end
   else
     St := Cde;

  if ((IdMaster = 'BIB') or (not MAD.Param.IsAdministrateur)) then
     begin
       if PageControl1.Activepage = TSDispositif then
          begin
//            PageControl1.ActivePage:=TSIdentification;
//            PageControl1Change(PageControl1);
          end;
     end
   else
    if (((IdMaster='IPR') or (Idmaster = 'TOC')) and
       (PageControl1.Activepage = TSDispositif)) then
       begin
//         PageControl1.ActivePage:=TSIdentification;
//         PageControl1Change(PageControl1);
       end;

  //Affichage bouton d'appel Editeur de protocoles
  if IdMaster='IPR' then
     FIdProtocole := MAD.Ipr.IdProtocole
   else
  if IdMaster='TOC' then
     FIdProtocole := Mad.TOC.IdRecord
   else
  if IdMaster = 'BIB' then
     begin
       FIdProtocole := Mad.BIB.IdProtocole;
       if FIdProtocole <> 0 then
          TocDefine.Caption := LoadResString(@STOCDefine)//Libellé indiq. TOC défini
        else
          TocDefine.Caption := LoadResstring(@STOCIndefine);
     end;

  if FIdprotocole <> 0 then
     VoirtexteProtocole.Enabled := true
    Else
     voirTexteProtocole.Enabled := false;

    //Initialise de toutes façons le TabControl du dispositif

  Fact.ActivePage := TSFactFacteurs;
  Tvpro.Selected := Tvpro.Items[1];

   //Vide l'objet
  if (IdMaster = 'IPR') and (mad.LIPR.count=0) then
     begin
   //Pas d''implantation prévue
       SetCAR.refresh;
       Provisoire.Refresh;
       OldCar.CopyContentFrom (Essai.Description);
       exit;
     end;

   //Charge l'objet ESS de la fiche
  Essai.IdentObj := St;
  Essai.LoadAll;
  OldFac.ClearContent;

  if setFac.Active then
     setFac.refresh;
  if setNiv.Active then
     setNiv.refresh;
  if setCar.Active then
     setcar.refresh;

  //Contrôle Informations souhaitées
  GetInfosouhaitee; //SetGet
  ListeInfosSouhaitees.Refresh;
  //Contrôle Répétitions choisies
  ActualiseListeRepetition; {Sous-procedure}

   //Mise à jour Fenêtre
  if (Essai.DispositifExiste(False)=False) or (Essai.Description.facteurs[1] = nil) then
     begin
       PcDispositif.Enabled := false;
       OteElementsDynamiques;
       TSDispositif.TabVisible := false;
       DisDefine.Caption := LoadResstring(@SDispIndefine);
     end
   else
     begin
       PcDispositif.enabled:=True;
       TSDispositif.TabVisible:=True;
       AjouteElementsDynamiques;
       DisDefine.Caption:=LoadResString(@SDispDefine)
     end;

  Provisoire.Refresh; //Grille 1er TabSheet (en ReadOnly)

  //Objets témoins de changements
  OldCar.CopyContentFrom(Essai.Description); //pour modif parametresEssai
  if Essai.Description.facteursreels <> 0 then
     begin
       oldFac.ClearContent;
       OldFAC.copyContentFrom(Essai.Description.facteurs[1]);
     end;
end;


procedure TDetTOC.SkNivClick(Sender: TObject);
var
  CreeNiv :TCreeNiv;
  nniv :TCustCtnHecNIV50;
  l :tctnobjectlist;

begin
  CreeNiv := TCreeNiv.Create(self);
  try
    creeNiv.borderStyle:=BsNone;
    CreeNiv.Align:=alNone;
    CreeNiv.BoundsRect:=Panel10.BoundsRect;
    CreeNiv.Top:=Panel10.ClientOrigin.Y;
    CreeNiv.Left:=Panel10.ClientOrigin.X;
    if Sender is TToolButton then
       if (sender as ttoolButton).Name='SkNiv' Then
          begin
            CreeNiv.Niv.CopyContentFrom(Essai.description.facteurs[Essai.FactEnCours].listeNiveaux);
            CreeNiv.indic.Caption:=LoadResstring(@SModifNiv) ;
            CreeNiv.BoundsRect:=Panel10.BoundsRect;
            CreeNiv.Top:=Panel10.ClientOrigin.Y;
            CreeNiv.Left:=Panel10.ClientOrigin.X;
            CreeNiv.Showmodal;
            if creeNiv.modalResult=MrOK then
               begin
                 Essai.Description.facteurs[Essai.FactEnCours].Niveaux[SetNiv.RecNo].CopyContentFrom(CreeNiv.Niv);
                 GrNiv.tag := 1;
               end;
          end
        else
          begin
            nniv := Essai.Description.ListeFacteurs.Ctnlist.CreateAndAddCtnObject as TCustCtnHecNIV50;
            //ne marche pas
            ShowMessage(inttostr(Essai.NombreNiveauxFacteur(Essai.FactEnCours)));
          end;
  finally
    CreeNiv.free;
  end;
end;

procedure TDetTOC.GrilleDispositifDblClick(Sender: TObject);
var
  arow,acol:integer;

begin
  if LectureSeule then exit;
  if pcDispositif.TabIndex <> 0 then exit;
  with GrilleDispositif do
  begin
    Arow := selection.Top;
    Acol:= Selection.left;
    if Cells[Acol,Arow]= Negstr then
       cells[Acol,aRow]:= posStr
     else
       Cells[ACol,ARow]:= NegStr;
    Tag:=1;
  end;
  FDispositifActive:=True;
end;

procedure TDetTOC.GrilleDispositifKeyPress(Sender: TObject; var Key: Char);
begin
  if LectureSeule then Key:=Chr(0);
  if PcDispositif.TabIndex=5 then Key:=Chr(0); //fact.D'intéraction
  if PcDispositif.TabIndex=0 then
     Key:=Chr(0);//Valid
     (*
   ELSE
     IF NOT ((Key In ['0'..'9']) Or (Key=Chr(8))) Then
     Key:=Chr(0);
     If Key<>Chr(0) Then
     *)
     GrilleDispositif.Tag:=1;// si tag=1 on a fait des modifs
end;

procedure TDetTOC.GrilleDispositifCopy(Sender: TObject);
begin
  GrilleDispositif.tag:=1;//signe de modification
  FDispositifActive:=True;
end;

procedure TDetTOC.GrilleDispositifCut(Sender: TObject);
var
 i,j:Integer;
begin
  with GrilleDispositif do
  begin
    tag:=1;
    for i:=0 to RowCount-1 do
      for j:=0 to colcount-1 do
        if Trim(Cells[j,i])='' then
           cells[j,i]:='0';
  end;
  FDispositifActive:=True;
end;

procedure TDetTOC.GrilleDispositifExit(Sender: TObject);
var
   i,j:Integer;
begin
  if LectureSeule then exit;
  with GrilleDispositif do
  begin
    For i:=0 TO RowCount-1 DO
      for j:=0 to colcount-1 do
        IF Trim(Cells[i,j])='' then
           cells[i,j]:='0';
  end;
  SetParcelles;
end;

procedure TDetTOC.PcDispositifChanging(Sender: TObject; var AllowChange: Boolean);
begin
  if (Essai.NombreLignes = 0) or (Essai.NombreColonnes = 0) then exit;
  SetParcelles;
end;

procedure TDetTOC.PcDispositifChange(Sender: TObject);
begin
  if (Essai.NombreLignes = 0) or (Essai.NombreColonnes = 0) then exit;
  Getparcelles;
end;

function TDetTOC.Confirme(St: string): Boolean;
begin
 If MessageDlg (st,MtConfirmation,[MbYes,MbNO],0) <> MrYes then
    result := false
  else
    result := true;
end;

procedure TDetTOC.PermetPermutation(V: BOOLEAN);
begin
  AutorisePermutation.checked:=V;
  CreationBtn.Enabled:=V;
end;

procedure TDetTOC.AutorisePermutationClick(Sender: TObject);
begin
  IF (Essai.Description.NombreNiveauxFacteur[Essai.factEnCours]=0) Then
     Begin
       If AutorisePermutation.checked then
          showMessage(LoadResstring(@SNiveauxPasPrets));
       Autorisepermutation.checked:=False;
       Abort;
     End
   Else
     If (Essai.factEnCours>=3) then
        If AutorisePermutation.checked= True Then
           begin
             showMessage(LoadResstring(@SReadOnlyfactInter));
             Autorisepermutation.checked:=False;
             Abort;
           End;
  PermetPermutation(AutorisePermutation.checked);
end;

procedure TDetTOC.tirageBtnClick(Sender: TObject);
Var
 st:String;

begin
  IF Essai.FactEnCours = 3 then EXIT;
  IF not Essai.DispositifExiste(false) then exit;
  St := LoadResstring(@SPermuteBtn);
  If not Confirme(st) then
     begin
       PermetPermutation(FALSE);
       EXIT;
     end;
  TRY
    Essai.TirageElementDispositif (Essai.FactEnCours);
    Essai.Description.DispositionNiveauFacteur.Modified:=True;
    {Ajuste le facteur d'intéraction}
    IF Essai.nombrefacteursReels>=2 then
       Essai.InitdispNiveauFacteur(3);
  Finally
    PermetPermutation(False);
  End;
end;

procedure TDetTOC.PlanifClick(Sender: TObject);
Var
 st:String;
 Contrainte : boolean;

begin
  inherited;
  if Essai.FactEnCours = 3 then EXIT;
  if not Essai.DispositifExiste(false) then exit;
  St := LoadResstring(@SPermuteBtn);
  if not Confirme(st) then
     begin
       PermetPermutation(FALSE);
       exit;
     end;
  try
    if Sender is TMenuItem then
       with TMenuItem (Sender) do
       begin
         if AnsiCompareText (Name,'Planif') = 0 then
            Contrainte := false
          else
         if AnsiCompareText (Name,'Contrainte') = 0 then
            Contrainte := true;
       end;
    Essai.TiragePlanifElementDispositif (Essai.FactEnCours,Contrainte);
    Essai.Description.DispositionNiveauFacteur.Modified:=True;
    {Ajuste le facteur d'intéraction}
    IF Essai.NombreFacteursReels >= 2 then
       Essai.InitdispNiveauFacteur (3);
  finally
    PermetPermutation(False);
  end;

end;

procedure TDetTOC.PermuteBtnClick(Sender: TObject);
Var
 st:string;

begin
  if PcDispositif.tabIndex = 4 then exit;
  St := LoadResString(@SPermuteBtn);
  if not Confirme(st) then
     begin
       AutorisePermutation.checked:=False;
       CreationBtn.Enabled:=False;
       EXIT;
     end;
  if not Essai.DispositifExiste(false) then exit;
  try
    Essai.AllocationElementDispositif(Essai.factEnCours);
    Essai.PermutationCirculaireElementDispositif(Essai.FactEnCours);
    Essai.Description.DispositionNiveauFacteur.Modified:=TRUE;
    if Essai.NombreFacteursReels >= 2 then
       Essai.InitdispNiveauFacteur (3);
   finally
     AutorisePermutation.checked := False;
     CreationBtn.Enabled := False;
   end;
end;

procedure TDetTOC.AutorisePermutationExit(Sender: TObject);
begin
  PermetPermutation(false);
end;

procedure TDetTOC.GrIPRCellClick(Column: TColumn);
begin //Wparam=3 : message de chargement fenêtre-enfant
  if not Assigned (DetIPR) then exit;  //fenetre Ipr pas prête
  if DetIPR.Essai.DispositifExiste (false) then
     begin
       if not LectureSeule Then
          MAD.TOC.Store;  //Sauve les éléments éventuellt. modifiés (Modif par la grille)
       if DetIPR.Essai.Modified then
          DetIPR.OkClick (Detipr.OK);
     end;
  if MAD.IPR.IdentObj <> detIPR.Essai.IdentObj then
     detIPR.ChargeBlocDefEssai (MAD.IPR.IdentObj); //si vide=>charge code courant
end;

procedure TDetTOC.GrIPRKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  GrIPRCellClick (nil);
end;

procedure TDetTOC.PoseChild;
begin
  if PanelIPR.ControlCount = 0 then
     begin
       DetIPR := TDetTOC.Create (self);
       DetIpr.Parent := PanelIpr;
       Update;
       DetIPR.IdMaster := 'IPR';
       DetIpr.Align := AlClient;
       DetIPR.OK.enabled := OK.Enabled;
       DetIpr.BorderStyle := BsNone;
       DetIpr.BoundsRect := PanelIPR.BoundsRect;
       DetIpr.Top := PanelIPR.ClientOrigin.Y;
       DetIpr.Left := PanelIPR.ClientOrigin.X;
       DetIPr.IniManagerIpr.Open;
       detIpr.Show;
       DetIpr.LectureSeule := LectureSeule; //property
     end;

   if ((MAD.LIPR.count) <> 0) and (MAD.TOC.CodeProtocole = Mad.IPR.codeProtocole) then
      begin
        MAD.SetIpr.First;
       //detIPR.ChargeBlocDefessai('');
     end
   else
     begin
       MAD.IPR.ClearContentAll;
       MAD.setIPR.refresh;
       DetIPR.VideBlocDefEssai;
     end;
end;

procedure TDetTOC.PageControl1Changing(Sender: TObject; var AllowChange: Boolean);
begin
 //On regarde si quelque chose a été modifié avant de Sortir de la page dispositif
 if not LectureSeule then
 If ((IdMaster='TOC') Or (IdMaster='IPR')) then
 IF ((PageControl1.Activepage = TSImplantations) or //Possible que si IdMaster='TOC'
    (PageControl1.Activepage = TSDispositif)) and //Possible ds les deux cas 'IPR' et 'TOC'
    (mad.TOC.OneModified Or Essai.OneModified) then
    begin
      if MessageDlg(LoadResString(@SVoirTexte),MtConfirmation,[MbOK,MbCancel],0)=MrOK then
      //ICI CA NE MARCHE PAS Messages
         SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpValidate,0) //NE pas enlever
        else
         SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpCancel,0); //Cette façon de faire
      exit; //Simule un Click sur les btns ou sur ceux de la fiche maitre
  end; //Ds le cas ou on est sur DetIPR, dont les Btns sont CACHES
  OldActivePage := PageControl1.ActivePage.PageIndex;
end;


procedure TDetTOC.GrCARRowExit(Sender: TObject);
begin
  if GrCAR.readOnly then exit;
  ActualiseCAR {1307}
end;

procedure TDetTOC.setLectureSeule(Value: Boolean);
begin
  IniManager.SetReadOnly (value);
  //FILTRAGE ACCES. Fenetre bloquée en ReadOnly sauf pour ITB Paris
  if ((not mad.param.IsAdministrateur) and (IdMaster <> 'BIB')) then
     begin //régions
       SKNiv.Visible := false;
       Value := true; //reste en ReadOnly de toutes façons
       Skriv.Visible := false;
       Plus.Visible := False;
       Moins.Visible := False;
       OK.Visible := False;
       NO.Visible := False;
     end
   else //Administrateur
     begin
       skriv.Enabled:=Value; //permet demander à modifier
//       Plus.enabled:= value;//Permet demander expertIPR
//       Moins.enabled:= value;//permet demander à retirer
       OK.Enabled:= not value;
       NO.Enabled := not value;
       SkNiv.enabled := not value;
     end;

  FReadonLy := Value;
  GrTOC.ReadOnly := Value;
  GrCar.ReadOnly := Value;
  GrFac.ReadOnly := Value;
  GrNIV.ReadOnly := Value;
  GrilleDispositif.ReadOnly := Value;
  GrIPR.ReadOnly := Value;
  ToolButton19.Enabled := not value;
  ToolButton21.Enabled := not value;

  ChxRep.Parent.Enabled := not value; //3 btns Copier-Coller
  if IdMaster = 'TOC' then
     begin
       ListeInfosSouhaitees.Enabled := not value;
       ListeInfosDisponibles.Enabled := not value;
       SpeedButton1.Enabled := not value;
       SpeedButton2.Enabled := not value;
     end;
  AutorisePermutation.Enabled := not value;
  // Cas ou fenêtre IPR déjà mise
  if PanelIPR.controlcount = 0 then exit;
  if not Assigned(DetIPr) then Exit;
  DetIPR.LectureSeule := FReadOnly;
end;

 //************************************************************************
 //                          CtnStrinGrid
 //************************************************************************

procedure TDetTOC.GetParcelles;
var      //Met les valeurs de la base ds la stringgrid
 i,j,k:Integer;

   procedure VideGrille;
   var
     i:Integer;

   begin
     with GrilleDispositif do
       for i:=0 to RowCount-1 do
         Rows[i].Clear;
   end;

begin
  k := PcDispositif.TabIndex; //tab 1=index ZERO
  with GrilleDispositif do
  case k of
    0:
      begin
        VideGrille;
        if ((Essai.NombreColonnes<=0) OR (Essai.NombreLignes<=0)) then exit;
        try
          for i := 0 to ColCount-1 do
            for j:=0 to RowCount-1 do
            begin
              if Essai.ParcellesUtiles[J+1,i+1] then
                 Cells[i,RowCount-1-j] := PosStr
               else
                 Cells[i,RowCount-1-j]:=NegStr;
            end;
         except
          Showmessage('erreur');
         end;
      end
    else
      begin
        VideGrille;
        for i := 0 to ColCount-1 do
         for j:=0 to RowCount-1 do
         begin
           Cells[i,RowCount-1-j]:=IntTostr(Essai.Niveaufacteur[k-1,j+1,i+1]);
         end;
      end;
  end;{case of}
end;

procedure TDetTOC.SetParcelles; {remplit ds la base}
var
 i,j,k:Integer;
 ValModif : boolean;
 v1,v2 : boolean;
 u1,u2 : integer;

begin //met les chiffres dans l'objet à partir du stringGrid
  k:=Pcdispositif.TabIndex;
  with GrilleDispositif do
    case K of
    0:begin
        ValModif := Essai.Description.DispositionParcelleUtile.Modified;
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
           V1 := Essai.ParcellesUtiles[j+1,i+1];
           V2 := (Cells[i,RowCount-1-j]<> NegStr);
           if ValModif then
              Essai.ParcellesUtiles[j+1,i+1] := V2
            else
              if V1 <> V2 then
                 begin
                   Essai.ParcellesUtiles[j+1,i+1] := V2;
                   Essai.Description.DispositionParcelleUtile.Modified := true;
                   ValModif := true;
                 end;
         END;
      END;
    ELSE
      BEGIN
        ValModif := Essai.Description.DispositionNiveauFacteur.Modified;
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
          BEGIN
            U1 := Essai.NiveauFacteur[k-1,j+1,i+1];
            U2 := StrToInt(Cells[i,RowCount-1-j]);
           if ValModif then
              Essai.NiveauFacteur[k-1,j+1,i+1] := U2
            else
              if U1 <> U2 then
                 begin
                   Essai.NiveauFacteur[k-1,j+1,i+1] := U2;
                   Essai.Description.DispositionNiveauFacteur.Modified := true;
                   ValModif := true;
                 end;
         END;
       END;
    END;
  IF Essai.NombreFacteursReels>2 Then
     Essai.InitDispNiveauFacteur(3);//ajouté
END;

//*************************************************************************
//                 MODIFICATIONS PARAMETRES ET REPERCUSSIONS
//*************************************************************************

procedure TDetTOC.ActualiseCAR;
var
   fc:byte;

begin
  If (Essai.NombrefacteursControles <> OldCar.FacteursControles) AND
    (Essai.TableauEssai <> Nil) AND (Essai.IdentObj = OldCar.identObj) Then
    begin
      if (Essai.NombreFacteursControles < OldCar.FacteursControles) then
        if not Confirme(LoadResString(@SPerteDonnees)) then
           begin
             Essai.Description.FacteursControles := OldCar.FacteursControles;
             Exit;{ne modifie pas=>sortir}
           end;
         //Modifie

      with Essai.Description do
      begin
        if OldCAR.FacteursControles > FacteursControles then
           begin
           end;

        fc := FacteursControles;
        CASE Fc OF
          0: FacteursReels:=0;
          1: begin
               FacteursReels:=Fc;
               InitListeFacteur;
               TypeFacteur[1]:=0;
               IF Essai.description.NomFacteur[1]='' then
                  Essai.description.nomFacteur[1]:=LoadResstring(@SDefNameFact1);
          end;
        2:Begin
            Facteursreels:=Fc+1;
            InitListeFacteur;
            TypeFacteur[1]:=0;
            TypeFacteur[2]:=0;
            TypeFacteur[3]:=1;
            IF Essai.Description.NomFacteur[1]='' then
               Essai.Description.nomFacteur[1]:=LoadResstring(@SDefNameFact1);
            IF Essai.Description.NomFacteur[2]='' then
               Essai.Description.NomFacteur[2]:=LoadResstring(@SDefNameFact2);
            Essai.InitNomNiveauFacteur(3); {ajouté=>met le nom interaction}
          end;
        3:Begin
            FacteursReels:=Fc+3;
            InitListeFacteur;
          End;
       End; //fin case..Of
     Essai.TableauEssai.ChangeNbElemFacteur(Essai.Description.FacteursReels);
    end; //Fin With ess.description
  end; //fin du cas des facteurs
   //676

  {Dispositif en création}
  Essai.Alloue; //"If not Fallocated" se fait en interne.
  // 2° Cas des lignes et cols
  with Essai.Description do
  begin
    if ((OldCAR.Lignes <> Lignes) or (OldCar.colonnes<>Colonnes)) and
       (Essai.TableauEssai <> nil) then
        begin
          if (OldCAR.lignes > Lignes) or (OldCAR.Colonnes > Colonnes) then
          if not Confirme (LoadResstring(@SPerteDonnees)) then
             begin
               Lignes := OldCar.Lignes;
               Colonnes := OldCar.Colonnes; //retour au départ
               Exit;{ne modifie pas=>Sortie}
             end;
           {Modifie=>suite}
           //1er temps Bouge l'objet
          if OldCAR.Lignes <> Lignes then
             Essai.TableauEssai.NbrL := Lignes;
          if OldCAR.Colonnes <> Colonnes then
             Essai.TableauEssai.NbrC := Colonnes;
(*
          IF OldCAR.Lignes > Lignes then
             Essai.TableauEssai.SupprimeLigne(OldCar.Lignes-lignes)
           else
             Essai.TableauEssai.AjouteLigne(lignes-OldCar.Lignes);
          IF OldCar.Colonnes>Colonnes Then
              Essai.TableauEssai.SupprimeColonne(OldCar.Colonnes-colonnes)
           else
              Essai.TableauEssai.AjouteColonne(colonnes-OldCar.Colonnes);
*)
           //2e temps Bouge la grille si elle est visible
          if Fact.ActivePage.pageIndex = 2 then
             begin
               TailleGrilles;
               if ((Essai.NombreColonnes<>0) and (Essai.NombreLignes<>0)) then
                  GetParcelles; //remplit le stringrid
             end;
        end;
    if OldCAR.Repetitions <> Repetitions then
       begin
         ActualiseListeRepetition;
       end;
  end;//fin WITH
  Essai.Alloue;
  FnbFact := GetNbFact;
  if Essai.DispositifExiste(false) then
     AjouteElementsDynamiques;  //treeView actualisé*)
  OldCar.CopyContentFrom (Essai.Description);
end;


  //appelée par grFACRowExit
procedure TDetTOC.ActualiseListeNiveaux;
Var
  Kfact:Byte;
  i:integer;
begin
  //1017
  ActualiseCAR;
  Essai.Alloue;

  With Essai.Description.facteurs [Essai.FactEnCours] do
  begin
    IF Essai.IdentObj<>OldFac.identObj Then
       BEGIN
         OldFac.clearContent;
         OldFac.CopyContentFrom(Essai.Description.facteurs[Essai.FactEnCours]);
       End;

    If NombreNiveau <> OldFac.nombreNiveau then
       Begin
         if OldFac.NombreNiveau > NombreNiveau Then
         if confirme(LoadResstring(@SPerteNiveaux))=false then
            begin
              NombreNiveau := OldFac.NombreNiveau;
              Exit; {retour au départ+sortie}
            end;
         {Modifie}
         CompleteListeNiveau;

         {génère 1 fact.interaction}
         IF (Essai.Description.FacteursControles>1) then
            begin
              Essai.Description.NombreNiveauxFacteur[3] := Essai.NombreReelNiveauxFacteurs;
            end;
       End;
  end;
  OldFAC.CopyContentFrom(Essai.Description.facteurs[Essai.FactEnCours]);
  // Quand on change de facteur, OldFac s'initialise...
  if Essai.NombreNiveauxFacteur(Essai.FactEnCours)<>0 then
     With Essai.Description Do
     Begin
       If countElement=0 then
          Begin
            Facteurs[Essai.factEnCours].CompleteListeNiveau;
          End;
        //saisie du tableau
       // If ess.cloture=False Then
        Begin
           //Initialise les noms des niveaux de facteurs d'interaction
          If Essai.Description.TypeFacteur[Essai.factEnCours]<>1 Then
             Begin
               If Essai.NombreReelNiveauxFacteurs<>0 Then
                For Kfact:=1 To Essai.NombreFacteursReels Do
                Begin
                   If (Essai.Description.TypeFacteur[Kfact]=1)
                   And (Essai.NombreNiveauxFacteur(Kfact)<>0) Then
                   Begin
                     If Confirme(LoadResstring(@SChangeNameNiv)+valeurForm(0,Kfact))=True
                      then
                      Begin
                        Essai.InitNomNiveauFacteur(Kfact);
                        Essai.InitTemNiveauFacteur(Kfact);
                        Essai.InitUtilNiveauFacteur(KFact);
                      end;
                   End;
                   //ESS.SauveImplantationNiveau;{??SauveDescription???}
                  //ess.store;
                End;
             End;
         end;
     End;
end;



//*************************************************************************
//*                     LISTBOX et CHECKLISTBOX
//*************************************************************************

procedure TDetToc.GetInfoSouhaitee; //écrit dans le contrôle
var
  ls:TstringList;

begin
  ListeInfosSouhaitees.Clear;
  MIOC.LOAD;
  Ls := TstringList.Create;
  try
    MIOC.AsStringList(Ls);
    ListeInfosSouhaitees.Items:=Ls;
  finally
    Ls.Free;
  end;
end;

procedure TDetTOC.GrCARDblClick(Sender: TObject);
begin
  if LectureSeule = True then Abort;
end;

procedure TDetTOC.RenommeElementsDynamiques;
var
  i:Integer;

begin
  with Essai.Description do
  for i:=1 to Essai.NombreFacteursReels do
  begin
    if Trim (NomFacteur[i]) = '' Then
       NomFacteur[i] := LoadResstring(@SdefNamefac)+IntToStr(i);
    TVPro.Items[i*2-1].Text := NomFacteur[i];
    PCdispositif.Tabs[i+1] := NomFacteur[i];
  end;
end;

procedure TDetToc.InitFacteurInteraction;
begin
  with Essai do
    IF NombreFacteursReels>=2 then
       Begin
         InitNomNiveauFacteur(3); //interaction à jour ds l'objet
         InitTemNiveauFacteur(3);
         initUtilNiveauFacteur(3);
         InitDispNiveauFacteur(3);//ajouté
       end;
end;

procedure TDetTOC.GrFACRowExit(Sender: TObject);
begin
  if GrFac.readOnly then Exit;
  if OldFac.nom <> Essai.Description.NomFacteur[Essai.factEnCours] then
     begin
       InitFacteurInteraction;
       RenommeElementsDynamiques;  //treeview et onglets à jour
     end;
  if (OldFac.Nombreniveau <> Essai.Description.Facteurs[Essai.factEnCours].NombreNiveau) then
     ActualiseListeNiveaux;
end;

procedure TDetTOC.GrFACCloseUp(Sender: TObject; FieldName: String);
begin
  OldFac.ClearContent;
  OldFac.CopyContentFrom (Essai.Description.Facteurs[Essai.FactEnCours]);
  OldFac.IdentObj := Essai.IdentObj;
end;

procedure TDetTOC.GrCARCloseUp(Sender: TObject; FieldName: String);
begin
  OldCar.ClearContent;
  OldCar.CopyContentFrom (Essai.Description);
end;

procedure TDetTOC.MetNiveaux (Fct:integer);
begin
  if Essai.NombreNiveauxFacteur (Fct)<>0 then
     with Essai.description.Facteurs [Fct] do
       if CountElement = 0 then
          CompleteListeNiveau;
end;

procedure TDetTOC.GrNIVExit(Sender: TObject);
begin
  IF Essai.nombreFacteursReels >= 2 THEN
     Essai.InitNomNiveauFacteur(3);
  if Essai.Description.Facteurs [Essai.factEnCours].NombreNiveau <> grNIV.Datasource.Dataset.RecordCount then
     begin
       Essai.Description.Facteurs[Essai.factEnCours].NombreNiveau := grNIV.Datasource.Dataset.RecordCount;
     end;
end;

procedure TDetTOC.TVPROCollapsing(Sender: TObject; Node: TTreeNode; var AllowCollapse: Boolean);
begin
  AllowCollapse := false;
end;

procedure TDetTOC.Gr_1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if PcDispositif.TabIndex = 5 THEN
     key:=0;
end;

procedure TDetTOC.VideBlocDefEssai;
begin
  Essai.ClearContentAll;
  MIOC.ClearContentAll;
end;

procedure TDetTOC.GrilleDispositifEnter(Sender: TObject);
Var
  k:Integer;

begin
  k := PcDispositif.TabIndex;
  GrilleDispositif.MinValue:=0;
  GrilleDispositif.decimals:=0;
  if k = 1 then
     GrilleDispositif.MaxValue := Essai.Description.Repetitions
   Else
     GrilleDispositif.MaxValue := Essai.Description.NombreNiveauxFacteur[k-1];
end;

procedure TDetTOC.WmInitSaisieDispositif(VAR Msg:TMessage);
begin
  If not Essai.DispositifExiste(False) Then EXIT;
  TvPro.Selected:=TvPro.Items[1];
  TvProClick(TvPro);
end;

procedure TDetTOC.ChxRepExit (Sender: TObject);
begin
  if not Essai.DispositifExiste(False) then exit;
  Essai.ListeSelRepetition [0] := ChxRep.GetSelection;
end;

procedure TDetTOC.SkrivClick(Sender: TObject);
begin
  if Skriv.ImageIndex=2 then
     begin
       MessageDlg(LoadResString(@SEssaiCloture),MtWarning,[MbOK],0);
       exit;//Ne fait rien
     end
   else
    SendMessage(Application.MainForm.Handle,WM_DECOLLE,WpreadWrite,0);
  LectureSeule := FALSE;
end;

procedure TDetTOC.VoirTexteProtocoleClick(Sender: TObject);
var
  Identobj :String;
  IdProtocole : longint;
  LocalToc : TCtnHecToc50;

begin
  if not lectureseule Then //Oblig. enregistrer les modifs avant de montrer l'éditeur
     begin
       if MessageDlg(LoadResstring(@SVoirTexte),mtConfirmation,[mbYes,MbCancel],0)=mrYes then
          OKClick(OK)
        else
          NoClick(sender);
     end;

  if IDMaster= 'TOC' Then
     begin
       IdentObj := Essai.IdentObj;
       IdProtocole := MAD.TOC.IdRecord;
     end
   else
     begin
       IdProtocole := MAD.BIB.IdProtocole;
       LocalTOC := TCtnHecToc50.CreateWithDataset (self);
       LocalTOC.IdRecord := IdProtocole;
       LocalTOC.load;
       IdentObj:=LocalTOC.IdentObj;
       LocalToc.Free;
     end;

  SendMessage(Application.MainForm.handle,WM_SHOWRECEPFORM,Longint(IdentObj),IdProtocole);
  //demande affichage fenêtre éditeur sur toute la fenêtre parente
end;

procedure TDetTOC.GrCARKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
const
  RowMovementKeys = [VK_TAB,VK_F2,VK_RETURN,VK_UP, VK_DOWN];

begin
  If GrCAR.readOnly then exit;
  if Key in RowMovementKeys then
     ActualiseCar;
end;

procedure TDetTOC.GrilleDispositifMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
begin
  FDispositifActive:=True;
end;

//Met les constantes dans le Treeview lors de la création fenêtre
procedure TDetTOC.DebutTreeView;
var
  Noeud:TTreeNode;
begin
  with Tvpro.Items Do
  begin
    Noeud:=Add(Nil,SvPresentation);
    AddChild(Noeud,Svdispositif);
    AddChild(Noeud,SvChoixrepetitions);
    AddChild(Noeud,SvVerification);
    AddChild(Noeud,SvRapportProtocole);
    AddChild(Noeud,SvEtiquettes);
    AddChild(Noeud,SvRetourTable);
   end;
end;

procedure TDetTOC.WmsetlectureSeule(var Msg: TMessage);
begin
  if Msg.Wparam = WpLectureSeule then
     SetLectureSeule (True)
   else
     SetLectureSeule (false);
  Msg.result:=0;
end;

procedure TDetTOC.GrTOCCloseUp(Sender: TObject; FieldName: String);
var
 rec:integer;

begin
  inherited;
  if (Sender is TDBLookUpComboBoxExper) then //Champ IdentObjEx
     begin
       MAD.EXP.IdentObj := TDBLookUpComboBoxExper(Sender).KeyValue;
       MAD.EXP.LoadWithOutMasterSource; //Reloade l'objet
       MAD.BIB.IdentObjParc := MAD.BIB.IdentObj;
       MAD.BIB.Parcelle := 'Essai '+copy (MAD.Bib.IdentObj,3,5);
       MAD.BIB.Modified := true;
     end
   else
  if (sender is TDBCtnLookupParcelle) then
      with sender as TDBCtnLookupParcelle do
      begin
        if trim (MAD.BIB.IdentObjEx)='' Then
           begin
             exit; //sécu
           end ;
        rec := ListSource.dataSet.RecNo-1; //Attention! RecNo Commence à 1
        if rec < 0 then exit;//vide
        MAD.BIB.Parcelle := ListSource.dataSet.FieldByname('nom').AsString;
        MAD.BIB.IdentObjParc := ListSource.dataSet.FieldByname('IdentObjPar').asString;
      end;
end;

end.



