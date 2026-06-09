unit UdetIPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, Db, HeCtn, Grids,UMESSAGES,
  dbgridsVert, dbGridVertPlus, DBGrids, dbGridPlus,
  DBTables, Ctngrids, CtnHeceti50Lib, StdCtrls, CheckLst, DBCtrls,
  HistoryCombo, DictiosCtrls, Buttons, CtnHecNiv50Lib, CtnHecFac50Lib,
  CtnHecCar50Lib, CtnHecIoc50Lib, CtnHecOrd50Lib, CtnHecDis50Lib, Wizard,
  Spin,UMAP, ObjetsBlocDefEssai, ImgList, CtnCheckListBox;

type

  TAspect=(Maxi,Mini,FacNiv);

  TDetTOC = class(TForm)
    Panel1: TPanel;
    BarRequetes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    Panel2: TPanel;
    Panel3: TPanel;
    Panel4: TPanel;
    SetCAR: TCtnDataSet;
    SCAR: TDataSource;
    Panel5: TPanel;
    TVPRO: TTreeView;
    Splitter1: TSplitter;
    QuatreBoutons: TPanel;
    Splitter2: TSplitter;
    Fact: TPageControl;
    Dispositif: TTabSheet;
    ChoixRepet: TTabSheet;
    Facteurs: TTabSheet;
    Etiquettes: TTabSheet;
    SetFAC: TCtnDataSet;
    SETI: TDataSource;
    SetETI: TCtnDataSet;
    RadioGroup1: TRadioGroup;
    DBHistoryComboBox1: TDBHistoryComboBox;
    Label1: TLabel;
    ListeInfosSouhaitees: TListBox;
    Panel6: TPanel;
    LocalisationSouhaitee: TDicComboBox;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    ListeInfosDisponibles: TDicListBox;
    Panel7: TPanel;
    GrIPR: TDBControlGrid;
    Panel8: TPanel;
    ToolBar5: TToolBar;
    Plus: TToolButton;
    Moins: TToolButton;
    Restruct: TToolButton;
    TabSheet4: TTabSheet;
    TabSheet5: TTabSheet;
    Panel9: TPanel;
    GrETI: TDBControlGridVert;
    ETI: TCtnHECETI50;
    Panel10: TPanel;
    Label5: TLabel;
    Label6: TLabel;
    GrNIV: TDBControlGrid;
    Sonde: TDataSource;
    GrFAC: TDBControlGridVert;
    PcDispositif: TTabControl;
    Gr_1: TCtnStringGrid;
    Panel11: TPanel;
    GrCAR: TDBControlGridVert;
    Label8: TLabel;
    SFAC: TDataSource;
    SetNIV: TCtnDataSet;
    Sniv: TDataSource;
    CtnHECIOC501: TCtnHECIOC50;
    SetFACIdentObj: TStringField;
    SetFACIdObj: TWordField;
    SetFACIdRecord: TIntegerField;
    SetFACIdTypeFacteur: TIntegerField;
    SetFACTypeStat: TWordField;
    SetFACNom: TStringField;
    SetFACNbNiveau: TWordField;
    SetFACNbTemoin: TWordField;
    SetFACAfficheCodeNFacteur: TBooleanField;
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
    Panel12: TPanel;
    BitBtn1: TBitBtn;
    Label9: TLabel;
    GrTOC: TDBControlGridVert;
    Wizard1: TWizard;
    Indic: TLabel;
    Wizard2: TWizard;
    Label7: TLabel;
    Wizard3: TWizard;
    LabelMaster: TLabel;
    Panel13: TPanel;
    Wizard4: TWizard;
    Label11: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    Panel14: TPanel;
    Wizard5: TWizard;
    Label12: TLabel;
    Label13: TLabel;
    Panel15: TPanel;
    ToolBar3: TToolBar;
    NO_ETI: TToolButton;
    OK_ETI: TToolButton;
    Print_ETI: TToolButton;
    Label14: TLabel;
    Panel16: TPanel;
    ToolBar4: TToolBar;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    NumParc: TLabel;
    Label15: TLabel;
    DBText1: TDBText;
    DBText2: TDBText;
    DBText3: TDBText;
    e1: TLabel;
    DBControlGridVert1: TDBControlGridVert;
    PanelMilieu: TPanel;
    Splitter3: TSplitter;
    SpeedButton2: TSpeedButton;
    SpeedButton1: TSpeedButton;
    ESS: TCtnDefEssai;
    Provisoire: TDBControlGridVert;
    ImageList1: TImageList;
    grrep: TCtnCheckListBox;
  
    procedure Panel2Resize(Sender: TObject);
    procedure ToolButton23Click(Sender: TObject);
    procedure ToolButton24Click(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure SondeDataChange(Sender: TObject; Field: TField);
    procedure FormShow(Sender: TObject);
    procedure RestructClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure TVPROClick(Sender: TObject);
    procedure PlusClick(Sender: TObject);
    procedure MoinsClick(Sender: TObject);
    procedure GrTOCRowExit(Sender: TObject);
    procedure BitBtn1Click(Sender: TObject);
    procedure GrCARRowExit(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton17Click(Sender: TObject);
    procedure ToolButton16Click(Sender: TObject);
    procedure PcDispositifChange(Sender: TObject);
    procedure ToolButton19Click(Sender: TObject);
    procedure ToolButton20Click(Sender: TObject);
    procedure ToolButton21Click(Sender: TObject);
    procedure Gr_1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure PageControl1Change(Sender: TObject);
  private
    { Déclarations privées}
    FnbFact:Integer;
    FIdProprio:STRING; { type 98123AL#;98123$$#;98123AL$;98123AL@}
    Fmaster:string;    {BIB,TOC,IPR,REG...}
    FAspect:Taspect;   {Maxi,Mini,FacNiv}
    FFormat:Integer;   {9:grand format,4:PetitFormat}
    Oldnbfacts:Integer;
    OldActivePage:Integer;

    Procedure GetParcellesUtiles;
    Procedure SetParcellesUtiles;

    {Aspect de la fenetre}
    PROCEDURE SetProprio(Value:STRING);
    PROCEDURE AssigneMaster(Value:String);
    PROCEDURE setAspect(Value:TAspect);
    PROCEDURE ProtocoleExiste(Vrai:BOOLEAN);
    PROCEDURE Execute(Code:String); {Reconnaît un code donné}
    Procedure OngletsFactVisibles(v:BOOLEAN); {True:Montre les onglets}
    Function VerifieChamps:BOOLEAN;
     {Pb de composants inclus.}
    PROCEDURE AjoutePagesDynamiques(NbFac:Integer);
    Procedure OtepagesDynamiques(NbFac:Integer);
    PROCEDURE OteNoeudsDynamiques(NbFac:Integer);
    PROCEDURE AjouteNoeudsDynamiques(NbFac:integer);
    PROCEDURE AjouteElementsDynamiques;
    PROCEDURE OteElementsDynamiques;
    Procedure TailleGrilles; {Provisoire}
    { Nbre de facteurs pour elts. dyn.}
    FUNCTION GetNbFact:Integer;
    Procedure SetNbfact(Value:Integer);
    {Taille et position de la fenêtre: Browse ou plein écran}
    PROCEDURE SetGrandFormat;
    Procedure SetPetitFormat;
    { Messages}
    PROCEDURE WmSetTaille(Var Msg:TMessage);Message WM_SETTAILLE;
    PROCEDURE WmTodetForm(Var msg:TMessage);Message WM_TODETFORM;
   public
    PROPERTY Idmaster:STRING Read FMaster Write AssigneMaster; {table Maitre}
    PROPERTY IdProprio:STRING Read FidProprio Write SetProprio;{Code à considérer}
    PROPERTY Aspect:TAspect Read Faspect Write SetAspect;
    PROPERTY NbFact:Integer read GeTNbFact write SetNbFact;

  end;


implementation

{$R *.DFM}
USES CtnSysTools,UmaD;

 {Aspect de la fenêtre}
PROCEDURE TDetTOC.SetAspect(Value:TAspect);
VAR
  i,j:integer;
BEGIN
  IF FAspect=Value THEN EXIT;
  Faspect:=Value;
  IF FMaster='BIB' THEN j:=2 else j:=1;
  CASE FAspect OF
   Maxi:BEGIN
        //  GrTOC.Visible:=True;
          Provisoire.Visible:=True;
          FOR i:=0 TO PageControl1.PageCount-j DO
          PageControl1.pages[i].TabVisible:=TRUE;
          Dbtext2.dataSource:=NIL;
          dbtext2.refresh;
          DBtext2.DataSource:=mad.STOC;
        END;
   Mini:Begin
           FOR i:=0 TO PageControl1.PageCount-1 DO
           PageControl1.pages[i].TabVisible:=FALSE;
           {pas de protocole=>Dbtext vide}
           DBtext2.DataSource:=NIL;
           Dbtext2.refresh;
         //  GrTOC.visible:=False;
           Provisoire.visible:=FALSE;
           PageControl1.ActivePage:=tabSheet4;{Identification}
           Tabsheet4.Refresh;
        END;
   FacNiv:Begin
            Tabsheet2.Free;
            Tabsheet3.Free;
            Tabsheet4.Free;
            Tabsheet2:=NIL;
            Tabsheet3:=NIL;
            Tabsheet4:=NIL;
            Tabsheet1.tabVisible:=False;
            PageControl1.ActivePage:=Tabsheet1;
            panel5.Visible:=TRUE;
            QuatreBoutons.visible:=TRUE;
            TvPro.Items[0].text:='Paramètres Implantation';
            DBtext2.DataSource:=mad.SIPR;
            DBtext2.refresh;
           
         END;
   END;
  // Visible:=TRUE;
End;



{Elements du TreeView et des pages du tabsheet "dispositif"}
PROCEDURE TDetTOC.AjouteElementsDynamiques;
VAR
 nf:Integer;
begin
  Nf:=Ess.NombreFacteursReels;
  IF Nf<1 THEN EXIT; {nf=nbre de facteurs}
    OteNoeudsDynamiques(Oldnbfacts);
    OtePagesDynamiques(OldNbfacts);
    AjoutenoeudsDynamiques(nf);
    ajoutePagesDynamiques(Nf);
    Oldnbfacts:=Nf;
end;

PROCEDURE TDetTOC.OteElementsDynamiques;
BEGIN
   OtenoeudsDynamiques(OldnbFacts);
   OtePagesDynamiques(Oldnbfacts);
   OldnbFacts:=0;
END;

{Systématique:sert à masquer les onglets du 2e PageCtrl}
PROCEDURE TDetTOC.OngletsFactVisibles(V:BOOLEAN);
VAR
  i:integer;
BEGIN
   FOR i:=0 TO Fact.PageCount-1 DO Fact.pages[i].TabVisible:=V;
END;



{dit ds quelle table se trouve identObj}
PROCEDURE TDetTOC.AssigneMaster(Value:String);
BEGIN
  Fmaster:=Value;
  IF Fmaster='BIB' THEN
  BEGIN
   Sonde.dataSet:=Mad.SetBIB;
   labelMaster.caption:='Identification Implantation';
   e1.visible:=TRUE; {label spécifiant "ESSAI"}
   Tabsheet3.Visible:=FALSE;
   Tabsheet3.TabVisible:=False;
   Tabsheet3.Enabled:=FALSE;
   LocalisationSouhaitee.Enabled:=FALSE;
   ListeInfosSouhaitees.Enabled:=FALSE;
   PanelMilieu.Visible:=False;
   ListeInfosDisponibles.visible:=False;
   End
  ELSE
  e1.visible:=False;
  IF FMaster='TOC' THEN Sonde.dataSet:=Mad.SetTOC ELSE
  IF FMaster='IPR' THEN Sonde.daTaset:=Mad.SetIPR
  ELSE
  IF Fmaster='REG' THEN Sonde.DataSet:=Mad.BREG;
ENd;

{Reconnaît les codes et assigne un maître en conséquence}
PROCEDURE TdetToc.Execute(Code:STRING);
BEGIN
  IF (Length(Code)<>8) THEN EXIT; {pas fini}
  IF copy(code,6,225)='$$#' THEN IdMaster:='TOC' ELSE
  IF Code[8]='#' THEN Idmaster:='TOC' ELSE
  IF Code[8]='$' THEN IdMaster:='IPR' ELSE
  IF Code[8]='@' THEN Idmaster:='REG';
END;
  {Si FAUX, les onglets du 1er PageControl disparaîssent}
PROCEDURE TdetToc.ProtocoleExiste(Vrai:BOOLEAN);
BEGIN
   IF Vrai=TRUE THEN Aspect:=Maxi ELSE Aspect:=Mini;
END;
 {A MODIFIER AVEC CtnBlockDefEssai}
{Localise IdentObj de BIB ou TOC dans la liste identObj de CAR.}
PROCEDURE TDetTOC.setProprio(Value:string);
BEGIN
  Gr_1.Checks:=ImpNone;
  FIdProprio:=Value; {value=1 code de TOC BIB IPR ou REG}
  Ess.ClearContent; {ne mache pas}
  IF ((idmaster='BIB') AND (MAD.BIB.IdProtocole=0)) THEN
  ProtocoleExiste(FALSE) Else
  BEGIN
     ProtocoleExiste(TRUE);
     Ess.identObj:=FIdProprio;
     Ess.load; {Ne marche pas. LoadCurrent=>KeyViolation}
     GR_1.colCount:=ess.NombreColonnes;
     Gr_1.RowCount:=ess.Nombrelignes;
  END;
END;

{Provisoire :Lignes-colonnes des Stringgrids}
 PROCEDURE TdetTOC.taillegrilles;
 VAR
  i:Integer;
 BEGIN
   FOR i:=0 TO componentcount-1 DO
   IF (Components[i] IS TCtnStringGrid) THEN
   BEGIN     {provisoire}
      (Components[i] As TctnStringgrid).Checks:=ImpNone;
      (Components[i] AS TCtnstringgrid).Rowcount:=Ess.NombreLignes;
      (Components[i] AS TCtNstringgrid).colCount:=Ess.NombreColonnes;
   END;
 END;

{Gestion dynamique du TabControl"PcDispositif"}
 PROCEDURE TDetTOC.AjoutePagesDynamiques(NbFac:Integer);
 VAR
 i:Integer;
 st:String;
 BEGIN
   IF ESS.NombreFacteursReels<1 THEN EXIT;
   WITH Pcdispositif DO
   BEGIN
   FOR i:=1 TO Ess.NombreFacteursReels DO
   BEGIN
       st:=Ess.NomFacteur(i);
       PcDispositif.Tabs.Add(St);
       IF st='' THEN PcDispositif.tabs[Pcdispositif.Tabs.count-1]:='Facteur_'+intTostr(i) ELSE
       PcDispositif.Tabs[Pcdispositif.Tabs.count-1]:=st;
       {Pas fini:Ici code remplissant la grille etc}
    End;
     //
   END;
   TailleGrilles;
 END;

 PROCEDURE TDetTOC.OtePagesDynamiques(NbFac:Integer);
 Var
   i:Integer;
 BEGIN
    If nbfac<1 THEN EXIT;
    WITH PcDispositif DO
    BEGIN
       For i:=Tabs.Count DownTO 3 DO
       BEGIN
         Tabs.delete(i-1);
       END;
    END;
 END;


{ Gestion dynamique du TreeView}
PROCEDURE TDetTOC.OteNoeudsDynamiques(NbFac:integer);
VAR
  i:integer;
BEGIN
   IF (nbFac<1) THEN EXIT;
   WITH TvPro.items DO
   BEGIN
      FOr i:=1 TO NbFac DO Delete(TVPro.items[1]);
   END;
END;


PROCEDURE TDetTOC.AjouteNoeudsDynamiques(NbFac:Integer);
VAR
  i:Integer;
  St:STRING;
  Nod1,nod2:TTreeNode;
BEGIN
  IF (nbFac<1) THEN EXIT;
  WITH TVpro.Items DO
  BEGIN
     FOR i:=NbFac DownTo 1 DO
     BEGIN
        St:=Ess.NomFacteur(i);
        IF st='' THEN St:='FACTEUR_'+IntToStr(i); {nom par défaut}
        Nod1:=AddChildFirst(TVPRo.Items[0],st);
        Nod1.selectedIndex:=1;
        Nod2:=Addchild(Nod1,'Liste des Niveaux');
        Nod2.selectedIndex:=1;
     END;
  END;
END;



{Gestion pilotage avec le TreeView}
procedure TDetTOC.Panel2Resize(Sender: TObject);
begin
  ListeInfosDisponibles.Width:=ROUND(Panel2.width/2);
  Label4.Left:=ListeInfosDisponibles.left;
end;

procedure TDetTOC.ToolButton23Click(Sender: TObject);
VAR
  i:Integer;
  element:STRING;
begin
   IF LocalisationSouhaitee.text='' THEN
   BEGIN
      ShowMessage('Champ "Localisation souhaitée" non renseigné.');
      EXIT;
   END;
   If ListeInfosDisponibles.Items.Count=0 THEN EXIT;
   FOR i:=0 TO ListeInfosDisponibles.Items.count-1 DO
   IF ListeInfosDisponibles.selected[i]=TRUE THEN
   BEGIN
      element:=Concat(LocalisationSouhaitee.text,'===>',ListeInfosDisponibles.Items[i]);
      IF ListeInfosSouhaitees.Items.IndexOf(element)=-1 THEN
      ListeInfosSouhaitees.Items.ADD(element);
   END;
end;

procedure TDetTOC.ToolButton24Click(Sender: TObject);
VAR
 i:Integer;
begin
   If ListeInfosSouhaitees.Items.Count=0 THEN EXIT;
   FOR i:=ListeInfosSouhaitees.Items.count-1 DownTO 0 DO
   IF ListeInfosSouhaitees.selected[i]=TRUE THEN
   ListeInfosSouhaitees.Items.delete(i);
end;

procedure TDetTOC.NOClick(Sender: TObject);
begin
   ShowMessage('Annullation effectuée.');
   Close;
end;

procedure TDetTOC.OKClick(Sender: TObject);
begin
  {Pas fini: Storage de BlokDefEssai}
   ShowMessage('Changements enregistrés.');
   Close;
end;

procedure TDetTOC.SondeDataChange(Sender: TObject; Field: TField);
Var
  st:STRING;
begin
   
   iF (visible=FALSE) THEN EXIT;
   St:=Sonde.dataset.FieldByName('IdentObj').ASSTRING;
   IF (IdMaster='TOC') and (st='') THEN
   BEGIN
      {Provisoire : pour corriger TOC au cas où identObj='' }
      St:=Copy(mad.toc.Annee,3,2)+mad.Toc.codeProtocole+'$$#';
      mad.Btoc.edit;
      mad.BTOC.FieldByName('IdentObj').AsString:=st;
      Mad.Btoc.Post;
   END;
   IF St='' THEN EXIT;{anomalie}
   IdProprio:=st; {idproprio est une property=>SetProprio : Importance présentation}
   IF Fmaster='BIB' THEN E1.Caption:='Essai : '+Mad.Bib.identOBj ELSE
   e1.Caption:='';
   Ess.ClearContentAll;
   ESS.Identifie(St,Mad.BIB); //BIB sert aux rapports sur essais
   ESS.IdentObj:=St;
   Ess.load;
   ess.ChargeDescription;
end;


procedure TDetTOC.FormShow(Sender: TObject);

Procedure Demarrage;
VAR
 St:String;
BEGIN

   St:=sonde.DataSet.FieldByName('IdentObj').AsString;
   Ess.IdentObj:=st;
   Ess.LOAD;
 
   ESS.ChargeDescription;

   {ESS.ClearContentAll;
   ESS.Identifie(St,MAD.BIB);
   ess.IdentObj:=St;
   ESS.ChargeParametres;
   ESS.ChargeDescription; }
  IF FMaster='BIB' THEN Mad.BIB.LOAD ELSE
  IF FMaster='TOC' THEN MAD.TOC.LOAD ELSE
  IF FMaster='IPR' THEN BEGIN MAD.TOC.LOAD; MAD.IPR.LOAD;END;
  Sonde.DataSet.refresh;

END;

begin
  OngletsFactVisibles(FALSE);
  Fact.ActivePage:=facteurs;
//  if idmaster='IPR' THEN SetPetitFormat;
//  IF aspect=FacNiv THEN
//  BEGIN
   // TVPro.selected:=Tvpro.Items[0];
   // TvProClick(sender);
 //  setpetitFormat;
 // END;

  demarrage;
  IF (Parent is Tpanel) THEN EXIT;
  OK.Enabled:=TRUE;
  NO.Enabled:=TRUE; {Devient vrai si modale}
  GrCAR.readOnly:=False;
  Gr_1.readOnly:=False;
  GrREP.Enabled:=False;
  GrETI.readOnly:=False;
  IF Aspect=FacNiv THEN EXIT;
  GrTOC.readOnly:=False;
  GrIPR.ReadOnly:=FALSE;

end;

procedure TDetTOC.RestructClick(Sender: TObject);
VAR
  DetToc_2:TDetTOC;
begin
  IF MAD.L2.Count=0 THEN
  BEGIN
     Showmessage('Aucune implantation prévue pour l''instant.');
     EXIT;
  END;

  DetToc_2:=TdetTOC.Create(nil);
  detTOc_2.IdMaster:='IPR'; 

 // DetToc_2.Tabsheet4.tabVisible:=False;
 // DetToc_2.TabSheet3.Tabvisible:=False;
 // DetToc_2.PageControl1.ActivePage:=Tabsheet1;
  detToc_2.panel5.visible:=true;

  IF DetToc_2.FMaster='IPR' THEN
   BEGIN
    MAD.TOC.LOAD;
    MAD.IPR.LOAD;
   END;
 
  DetToc_2.AjouteElementsDynamiques;
  DetToc_2.Indic.Caption:=' Implantation prévue';
  DetToc_2.Sonde.dataset:=MAd.SetIPR;
  DetTOC_2.DBText2.refresh;
  CASE self.OK.enabled OF
  TRUE:BEGIN
  DetToc_2.align:=AlNone;
  detToc_2.BoundsRECT:=Self.BoundsRect; {Occupe tout l'espace et est modifiable}
  detTOC_2.Top:=self.Top;
  DetTOC_2.Left:=self.left;
  DetToc_2.ShowModal;
  DetToc_2.Free;
  detToc_2:=NIL;
  END;
  FALSE:BEGIN
           DetToc_2.parent:=Self;
           detToc_2.Align:=ALClient;
           DetToc_2.Update;
           DetToc_2.Show; {Pb à ce niveau...}
        END;
  END;
 
end;

procedure TDetTOC.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  IF (parent is TdetToc) THEN Action:=CaFree
  ELSE
  BEGIN
  OK.Enabled:=FALSE;
  NO.Enabled:=FALSE; {Devient vrai si modale}
  GrCAR.readOnly:=TRUE;
  Gr_1.readOnly:=TRUE;
  GrREP.Enabled:=TRUE;
  GrETI.readOnly:=TRUE;
  IF Aspect=FacNiv THEN EXIT;
  GrTOC.readOnly:=TRUE;
  GrIPR.ReadOnly:=TRUE;
 
  IF ((Aspect=Maxi) Or (aspect=Mini)) THEN
   BEGIN
      SetPetitFormat;
      EXIT;
   END;
  END;
end;


PROCEDURE TDetTOC.SetGrandFormat;
 BEGIN
    IF FFormat=9 THEN EXIT;
    SendMessage(application.mainForm.Handle,WM_SETARRANGEMENT,0,9);
    SendMessage(Application.mainForm.Handle,WM_GETTAILLE,0,LonGint(Pointer(Self.Handle))); {demande nlles coord}
    QuatreBoutons.visible:=TRUE; {2e détail visible Fen_31211}
    QuatreBoutons.Width:=ROUND(2*Width/3);
    Panel5.align:=AlClient;
    FFormat:=9;
 END;

 Procedure TDetTOC.SetPetitFormat;
 BEGIN
    IF ((aspect=FACNIV) OR (FFormat=4)) THEN EXIT;   {Déjà fait}
    SendMessage(Application.MainForm.handle,WM_SETARRANGEMENT,0,4);
    SendMessage(Application.mainForm.Handle,WM_GETTAILLE,0,Longint(Pointer(Handle)));
    PageControl1.ActivePage:=PageControl1.Pages[0];
    FFormat:=4;
 END;



procedure TDetTOC.TVPROClick(Sender: TObject);
  VAR
    i:Integer;
    F:TctnHECFAC50;
    S : TStringList;
    Sel : PMultiSelRec;

begin
   WITH TVPro DO
   BEGIN
   IF Selected.AbsoluteIndex=0 THEN
   BEGIN
      {On peut mettre qqchse ici}
      EXIT;
   END;
   IF selected.Text='Vérification' THEN
   BEGIN
    EXIT; {Pas fini :Mettre ici accès Code effectuant la vérif}
   // IF (ESS.VerifieDispositif=TRUE) THEN ShowMessage('HECTOR a vérifié que le dispositif est bien valide.')
   // ELSE
   //   ShowMessage('Le dispositif n''est pas valide');
      {Pas fini:Code de correction}
   // END;
   END;
   IF Selected.Text='Retour Table' THEN
   SetPetitFormat  {position DETAIL et page1}
   ELSE
   SetGrandFormat; {Mode Plein écran}
        IF selected.text='Dispositif' THEN
        BEGIN
        Fact.activepage:=Fact.pages[2];
        TailleGrilles;
        IF ((ESS.NombreColonnes<>0) AND (ess.NombreLignes<>0)) THEN
        GetParcellesUtiles;
        End
        ELSE
        IF selected.text='Choix des répétitions' THEN
        Begin
        S := TStringList.Create;
        ESS.ConstruitListeRepetition (S);
        grRep.Items := S;
        S.Free;
        Sel := ESS.GetListeSelRepetition (0);
        grRep.RefreshSelection (Sel);
        FreeMultiSel (Sel);
        Fact.activepage:=Fact.pages[3];
(*
    Sel := grRep.GetSelection;
    Ess.SetListeSelRepetition (0,Sel);
    FreeMultiSel (sel);
*)



        end ELSE
        IF Selected.text='Etiquettes' THEN
        fact.Activepage:=fact.pages[4] ELSE
        IF selected.text='Liste des Niveaux' THEN
        BEGIN
        Fact.activePage:=Fact.Pages[1];
        i:=ROUND(Selected.AbsoluteIndex/2);
        SetNiv.active:=false;
        ESS.FactEncours:=I;
        SetNiV.CtnObject:=NIL;
        SetNIV.CtnObject:=Ess.description.Facteurs[i].ListeNiveaux;
        setNiv.Active:=TRUE;
        END
        ELSE
        BEGIN
          Fact.activePage:=Fact.pages[0];
          i:=ROUND((Selected.AbsoluteIndex+1)/2);
          setFac.active:=FALSE;
          ESS.FactEncours:=I;
          SetFac.CtnObject:=NIL;
          SetFac.CtnObject:=Ess.description.Facteurs[i];
          SetFac.Active:=TRUE;
          setFac.refresh;
        END;
      END;
   END;

procedure TDetTOC.PlusClick(Sender: TObject);
begin  {Main montre l'expert IPR}
   SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,5);
end;

procedure TDetTOC.MoinsClick(Sender: TObject);
begin
   IF MessageDlg('Supprimer l''implantation pointée dans la liste?',mtConfirmation, [mbYes, mbNo], 0)<>mrYes
    THEN
    BEGIN
      {pas fini: code de suppression d'élément}
    END;
end;

Function TDetTOC.VerifieChamps:boolean;
Begin
  Result:=True;
  With MAD.TOC DO
  BEGIN
    IF Annee='' Then result:=False ELSE
    IF Codeprotocole='' THEN result:=False ELSE
    IF Rubrique='' then result:=false ELSe
    IF typeEssai='' Then Result:=FALSE;
  END;
End;

procedure TDetTOC.GrTOCRowExit(Sender: TObject);
begin
   IF MAD.Toc.modified=FALSE THEN EXIT;
   IF GrTOC.ReadOnly=TRUE THEN EXIT;
   IF (VerifieChamps=TRUE) THEN
   BEGIN
     MAD.TOC.IdentOBj:=Copy(MAD.TOC.annee,3,2)+MAD.Toc.Codeprotocole+'$$#';
     MAD.Toc.STORE;
     Mad.toc.modified:=FALSE;
     Aspect:=Maxi;
   END;
end;

procedure TDetTOC.BitBtn1Click(Sender: TObject);
begin {montre ExpertBIB chargé ??}
   SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,1,2);
end;

  FUNCTION TDetTOC.GetNbFact:Integer;
  Var
   nb:integer;
  BEGIN
     Result:=0;
     Nb:=ESS.Description.FacteursControles;
     IF nb<0 THEN
      BEGIN
         ShowMessage('Erreur : Saisie du nombre de facteurs.');
         ESS.Description.facteursControles:=0;
         Ess.Description.facteursreels:=0;
         EXIT;
      END;
     If nb>3 THEN
     BEGIN
       ShowMessage('Action impossible : Trop de facteurs.');
       ESS.Description.facteurscontroles:=0;
       ESS.Description.facteursreels:=0;
       EXIT;
     END;
     Ess.Description.facteursControles:=Nb;
     Nb:=ROUND(exp(nb*Ln(2)))-1;
     Ess.Description.facteursReels:=nb;
     Result:=Nb;       {nb de facts réels}
  END;

  Procedure TDetToc.SetNbfact(Value:Integer); {Entree:fact ctrlés}
  BEGIN
     Ess.Description.FacteursControles:=Value;
     Fnbfact:=GetNbFact;
     AjouteElementsDynamiques;
  END;

procedure TDetTOC.GrCARRowExit(Sender: TObject);
begin
  IF GrCar.ReadOnly=TRUE THEN EXIT;
  FnbFact:=GetNbFact;
  IF Fnbfact>=1 THEN
  AjouteElementsDynamiques;

end;

procedure TDetTOC.FormCreate(Sender: TObject);
begin
  PageControl1.activePage:=PageControl1.pages[0];
  FFormat:=4;{?}
  SetCAR.CtnObject:=ESS.Description;
  SetFac.CtnObject:=ESS.Description.listeFACteurs;
  SetNiv.CtnObject:=ESS.Description.ListeFacteurs.ListeNiveaux;
  setCar.active:=TRUE;
  SetFAC.Active:=TRUE;
  SetNiv.Active:=TRUE;
  OldActivePage:=0;
end;

  {  WM_MESSAGES   }

    PROCEDURE TDetTOC.WmTodetForm(Var msg:TMessage);
    BEGIN
      IdMaster:=string(msg.Lparam); {SetMasterTable}
      msg.result:=0;
    END;


   PROCEDURE TDetTOC.WmSetTaille(Var Msg:TMessage);
   VAR
     Rect:^TRect;
   Begin
      Rect:=Pointer(Msg.Lparam);
      BoundsRect:=Rect^;
      Dispose(Rect);
      Rect:=NIL;
      Msg.result:=0;
   End;


procedure TDetTOC.GetParcellesUtiles;
 VAR
   i,j,k:Integer;
   Procedure LaveGrille;
   VAR
     i:Integer;
   BEGIN
       For i:=0 TO Gr_1.RowCount-1 DO Gr_1.Rows[i].Clear;
   END;

 BEGIN
    k:=PcDispositif.TabIndex;
    WITH Gr_1 DO
    CASE k OF
    0:BEGIN
        LaveGrille;
        IF ((ESS.NombreColonnes=0) OR (ess.NombreLignes=0)) THEN EXIT;
        TRY
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
          IF ess.ParcellesUtiles[J+1,i+1]=TRUE THEN
          Cells[i,j]:=PosStr ELSE Cells[i,j]:=NegStr;
         END;
         EXCEPT Showmessage('err');
         END;
         Checks:=ImpAll;
      END
    ELSE
    BEGIN
        Checks:=ImpNone;
        LaveGrille;
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
           Cells[i,j]:=IntTostr(ESS.Niveaufacteur(k-1,j+1,i+1));
         END;
    END;
    END;{case of}
 END;

 Procedure TDetTOC.SetParcellesUtiles; {remplit ds la base}
   VAR
   i,j,k:Integer;
 BEGIN
    k:=Pcdispositif.TabIndex;
    WITH Gr_1 DO
    CASE K OF
    0:BEGIN
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
          IF Cells[i,j]=NegStr THEN ESS.ParcellesUtiles[j+1,i+1]:=FALSE
          ELSE ESS.ParcellesUtiles[j+1,i+1]:=TRUE;
         END;
      END;
    ELSE
       BEGIN
       FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
           ESS.RempliNiveauFacteur(StrToInt(Cells[i,j]),k-1,j+1,i+1);
         END;
       END;
    END;


 END;


procedure TDetTOC.ToolButton17Click(Sender: TObject);
begin
  if MessageDlg('Annuler les changements?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes THEN GetParcellesUtiles;
end;

procedure TDetTOC.ToolButton16Click(Sender: TObject);
begin
  if MessageDlg('Sauver les changements?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes THEN SetParcellesUtiles;
end;

procedure TDetTOC.PcDispositifChange(Sender: TObject);
begin
    IF (ESS.NombreLignes=0) OR (ESS.NombreColonnes=0) THEN EXIT;
    GetparcellesUtiles;
   
end;

procedure TDetTOC.ToolButton19Click(Sender: TObject);
begin
  Sendmessage(GR_1.handle,WM_CUT,0,0);
end;

procedure TDetTOC.ToolButton20Click(Sender: TObject);
begin
  SendMessage(GR_1.Handle,WM_COPY,0,0);
end;

procedure TDetTOC.ToolButton21Click(Sender: TObject);
begin
   SendMessage(GR_1.Handle,WM_PASTE,0,0);
   IF PCDispositif.TabIndex=0 THEN
   BEGIN
    GR_1.checks:=ImpNone;
    Gr_1.Checks:=ImpAll;
   END;

end;

procedure TDetTOC.Gr_1SelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
  Var
   cl:String;
   i:Integer;
begin
  IF Ess.niveauFacteur(0,ARow+1,ACol+1)=0 THEN
  BEGIN
   NumParc.caption:=' Parcelle invalidée non prise en compte';
   EXIT;
  END;
  If Acol+1<10 THEN Cl:='0'+IntTostr(ACol+1) ELSE Cl:=IntTostr(Acol+1);
  Cl:=IntTostr(ess.NiveauFacteur(0,Arow+1,ACol+1))+Cl;
  Cl:=Concat(' Parcelle ',Cl);
  FOR i:=1 TO ESS.NombreFacteursReels DO
  Cl:=Cl+'  :Fact.'+IntTostr(i)+' Niv.'+IntTostr(ESS.NiveauFacteur(i,Arow+1,Acol+1));
  NumParc.Caption:=Cl;
end;

procedure TDetTOC.PageControl1Change(Sender: TObject);
begin
      IF PageControl1.ActivePage.PageIndex=0 THEN
     Begin
     SetPetitFormat;
     Fact.ActivePage:=Fact.Pages[0];
     end
    ELSE
    BEGIN
       IF (OldActivePage=0) THEN
       BEGIN
          TRY {? Erreur de lecture de flux...}
          ESS.ChargeDescription;
          EXCEPT Ess.ChargeDescription;
          END;
          SetFAC.Refresh;
          setNiv.refresh;
          IF PageControl1.ActivePage.PageIndex=1 THEN AjouteElementsDynamiques;
       END;
    SetGrandFormat;
    END;
    Panel5.Visible:=TRUE;
    Panel5.Align:=alClient;
    panel5.refresh;
    OldActivePage:=PageControl1.ActivePage.PageIndex;
end;

end.
