{ 07/03/2012 20:28:24 (GMT+1:00) > [escriou2] checked in   }
unit UdetIPR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ToolWin, ExtCtrls, Db, HeCtn, Grids,UMESSAGES,
  dbgridsVert, dbGridVertPlus, DBGrids, dbGridPlus,
  DBTables, Ctngrids, CtnHeceti50Lib, StdCtrls, CheckLst, DBCtrls,
  HistoryCombo, DictiosCtrls, Buttons, CtnHecNiv50Lib, CtnHecFac50Lib,
  CtnHecCar50Lib, CtnHecIoc50Lib, CtnHecOrd50Lib, CtnHecDis50Lib, Wizard,
  Spin,UMAP, ObjetsBlocDefEssai, ImgList, CtnCheckListBox, AdvCombo, Lucombo,
  dblucomb, JvExDBGrids, JvDBGrid;

type

  TAspect=(Maxi,Mini,FacNiv);

  TDetIPR = class(TForm)
    Panel1: TPanel;
    BarRequetes: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    SetCAR: TCtnDataSet;
    SCAR: TDataSource;
    SetFAC: TCtnDataSet;
    SETI: TDataSource;
    SetETI: TCtnDataSet;
    ETI: TCtnHECETI50;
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
    Wizard1: TWizard;
    Indic: TLabel;
    ESS: TCtnDefEssai;
    fact: TPageControl;
    TsFAC: TTabSheet;
    TsNIV: TTabSheet;
    TsDIS: TTabSheet;
    TsREP: TTabSheet;
    Panel2: TPanel;
    Splitter1: TSplitter;
    TVPRO: TTreeView;
    Label8: TLabel;
    GrCAR: TDBControlGridVert;
    Panel3: TPanel;
    Label12: TLabel;
    Panel4: TPanel;
    Label13: TLabel;
    Label11: TLabel;
    pcdispositif: TTabControl;
    TsETI: TTabSheet;
    Panel16: TPanel;
    NumParc: TLabel;
    ToolBar4: TToolBar;
    ToolButton16: TToolButton;
    ToolButton17: TToolButton;
    ToolButton18: TToolButton;
    ToolButton19: TToolButton;
    ToolButton20: TToolButton;
    ToolButton21: TToolButton;
    GrFAC: TDBControlGridVert;
    GrNIV: TDBControlGrid;
    Label2: TLabel;
    Label3: TLabel;
    grrep: TCtnCheckListBox;
    GrETI: TDBControlGridVert;
    RadioGroup1: TRadioGroup;
    DBHistoryComboBox1: TDBHistoryComboBox;
    Panel18: TPanel;
    ToolBar6: TToolBar;
    PermuteBtn: TToolButton;
    tirageBtn: TToolButton;
    ToolButton4: TToolButton;
    AutorisePermutation: TCheckBox;
    ToolBar1: TToolBar;
    SkNiv: TToolButton;
    Gr_1: TCtnStringGrid;

    procedure FormResize(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure ToolButton19Click(Sender: TObject);
    procedure ToolButton20Click(Sender: TObject);
    procedure ToolButton21Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TVPROClick(Sender: TObject);
    procedure AutorisePermutationClick(Sender: TObject);
    procedure PermuteBtnClick(Sender: TObject);
    procedure tirageBtnClick(Sender: TObject);
    procedure SkNivClick(Sender: TObject);
    procedure GrCARRowExit(Sender: TObject);
    procedure GrFACRowExit(Sender: TObject);
    procedure pcdispositifChanging(Sender: TObject;
      var AllowChange: Boolean);
    procedure pcdispositifChange(Sender: TObject);
    procedure Gr_1SelectCell(Sender: TObject; ACol, ARow: Integer;
      var CanSelect: Boolean);
    procedure Gr_1Exit(Sender: TObject);
    procedure Gr_1Copy(Sender: TObject);
    procedure Gr_1Cut(Sender: TObject);
    procedure Gr_1DblClick(Sender: TObject);
  private
    FnbFact:Integer;
    FIdmaster:String;
    Oldnbfacts:Integer;
    OldCAR:TCustCtnHecCAR50;
    OldFAC:TCustCtnHecFAC50;
    Procedure WmtodetForm(Var msg:Tmessage);Message WM_TODETFORM;
    Procedure WmSettaille(Var msg:Tmessage);Message WM_SETTAILLE;
    function Confirme(st:string):Boolean;
     //Eltsdyn
     Procedure AjouteElementsDynamiques;
     Procedure OteElementsDynamiques;
     Procedure AjouteNoeudsDynamiques(NbFac:integer);
     Procedure OteNoeudsDynamiques(NbFac:integer);
     Procedure AjoutepagesDynamiques(NbFac:Integer);
     Procedure OtepagesDynamiques(Nbfac:Integer);
     Procedure PermetPermutation(V:Boolean);
     //Stringgrid
     Procedure GetparcellesUtiles;
     Procedure SetParcellesUtiles;
     Procedure TailleGrilles;
    //Ctnobjt
    Procedure BrancheBlocDefessai;
    Procedure ChargeBlocDefEssai(Identifiant:STRING);
    Procedure ActualiseNiveaux;
    Procedure ActualiseCAR;
    Procedure SetIdMaster(Value:string);
   Public
    Property IdMaster :string read FidMaster Write SetIdMaster;

  end;


implementation

{$R *.DFM}
USES CtnSysTools,UmaD,uCreeNiv;
//Utils
 function TDetipr.confirme(St: string): Boolean;
begin
   If MessageDlg(st,MtConfirmation,[MbYes,MbNO],0)<>MrYes
   then result:=false else result:=true;
end;

procedure TDetIPR.PermetPermutation(V: BOOLEAN);
begin
    AutorisePermutation.checked:=V;
    PermuteBtn.Enabled:=V;
    TirageBtn.enabled:=V;
end;

   //**************************************************************
  //****                    WM_MESSAGES   }
  //**************************************************************
    PROCEDURE TDetIPR.WmTodetForm(Var msg:TMessage);
    BEGIN
       CASE Msg.Wparam OF
      0:BEGIN
           IdMaster:=string(msg.Lparam); {SetMasterTable}
           msg.result:=0;
        END;
      1:Begin
          IF String(Msg.Lparam)<>IdMaster then EXIT;
          ChargeBlocdefEssai('');
          msg.result:=0;
        end;
      2:Begin
           Ess.ClearContent;
           Ess.ClearContentAll;
        end;
      3:Begin  //On charge par le code sansréf au MAD
           ChargeBlocDefEssai(String(Msg.LParam));
           msg.result:=0;
        end;
      END;
      msg.result:=0;
    END;

   PROCEDURE TDetIPR.WmSetTaille(Var Msg:TMessage);
   VAR
     Rect:^TRect;
   Begin
      Rect:=Pointer(Msg.Lparam);
      BoundsRect:=Rect^;
      Dispose(Rect);
      Rect:=NIL;
      Msg.result:=0;
   End;

//Btns

procedure TDetIPR.ToolButton19Click(Sender: TObject);
begin
  Sendmessage(GR_1.handle,WM_CUT,0,0);
end;

procedure TDetIPR.ToolButton20Click(Sender: TObject);
begin
  SendMessage(GR_1.Handle,WM_COPY,0,0);
end;

procedure TDetIPR.ToolButton21Click(Sender: TObject);
begin
   SendMessage(GR_1.Handle,WM_PASTE,0,0);
end;


procedure TDetIPR.FormResize(Sender: TObject);
begin
  Panel2.Width:=ROUND(Width/3);
end;

procedure TDetIPR.NOClick(Sender: TObject);
begin
  close;
end;

 // ******************************************************************
 //                Elements dynamiques TreeView etc.
 //*******************************************************************

  {Elements du TreeView et des pages du tabsheet "dispositif"}
PROCEDURE TDetIPR.AjouteElementsDynamiques;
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

PROCEDURE TDetIPR.OteElementsDynamiques;
BEGIN
   OtenoeudsDynamiques(OldnbFacts);
   OtePagesDynamiques(Oldnbfacts);
   OldnbFacts:=0;
END;
{Gestion dynamique du TabControl"PcDispositif"}
 PROCEDURE TDetIPR.AjoutePagesDynamiques(NbFac:Integer);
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
    End;
   END;
   TailleGrilles;
 END;

 PROCEDURE TDetIPR.OtePagesDynamiques(NbFac:Integer);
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
PROCEDURE TDetIPR.OteNoeudsDynamiques(NbFac:integer);
VAR
  i:integer;
BEGIN
   IF (nbFac<1) THEN EXIT;
   WITH TvPro.items DO
   BEGIN
      FOr i:=1 TO NbFac DO Delete(TVPro.items[1]);
   END;
END;


PROCEDURE TDetIPR.AjouteNoeudsDynamiques(NbFac:Integer);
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

 //********CtnStringGrid

   {Provisoire :Lignes-colonnes des Stringgrids}
 PROCEDURE TdetIPR.taillegrilles;
 BEGIN
     GR_1.colCount:=ess.NombreColonnes;
     Gr_1.RowCount:=ess.Nombrelignes;
 END;

 //********************************************************************
 //                    Interface Stringgrid
 //********************************************************************
    
procedure TDetIPR.GetParcellesUtiles;
 VAR      //Met les valeurs de la base ds la stringgrid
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
        IF ((ESS.NombreColonnes<=0) OR (ess.NombreLignes<=0)) THEN EXIT;
        TRY
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
          IF ess.ParcellesUtiles[J+1,i+1]=TRUE THEN
          Cells[i,RowCount-1-j]:=PosStr ELSE Cells[i,RowCount-1-j]:=NegStr;
         END;
         EXCEPT
          Showmessage('err');
         END;
        END
    ELSE
    BEGIN
      LaveGrille;
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1  DO
         BEGIN
           Cells[i,RowCount-1-j]:=IntTostr(ESS.Niveaufacteur[k-1,j+1,i+1]);
         END;
    END;
    END;{case of}
 END;

 Procedure TDetIPR.SetParcellesUtiles; {remplit ds la base}
   VAR
   i,j,k:Integer;
 BEGIN //met les chiffres dans l'objet à partir du stringGrid
    Screen.cursor:=CrHourGlass;
    k:=Pcdispositif.TabIndex;
    WITH Gr_1 DO
    CASE K OF
    0:BEGIN
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
         BEGIN
          IF Cells[i,RowCount-1-j]=NegStr THEN ESS.ParcellesUtiles[j+1,i+1]:=FALSE
          ELSE ESS.ParcellesUtiles[j+1,i+1]:=TRUE;
         END;
      END;
    ELSE
       BEGIN
        FOR i:=0 TO ColCount-1 DO
         FOR j:=0 TO RowCount-1 DO
          BEGIN
           ESS.NiveauFacteur[k-1,j+1,i+1]:=StrToInt(Cells[i,RowCount-1-j]);
         END;
       END;
    END;
     Screen.cursor:=CrDefault;
 END;


 //********************************************************************
 //                            Objets ctn
 //*******************************************************************

 Procedure TDetIPR.ChargeBlocdefEssai(Identifiant:String);
Var
  st:string;

  Procedure litCode(code:string);
  Begin
    If Code[7]='$' then idmaster:='TOC' ELSE
    If Code[8]='#' then IdMaster:='BIB' else
    IF Code[8]='$' Then Idmaster:='IPR' else
    If Code[8]='@' Then idMaster:='REG' Else idMaster:='';
  End;

BEGIN
   IF (Identifiant='') and (Idmaster<>'') THEN
   BEGIN
      If Idmaster='TOC' then
      St:=Mad.TOC.IdentObj Else
      if Idmaster='BIB' then
      St:=Mad.BIB.IdentObj;
      If IdMaster='IPR' Then
      st:=Mad.Ipr.IdentObj;
   end
   ELSE
      Begin
        St:=Identifiant;
        LitCode(Identifiant);
        if Idmaster='' then EXIT;
      End;

   Indic.caption:=Concat(Indic.caption,st);
   if length(st)<>8 then
   Begin
      MessageDlg('Code incorrect ou endommagé',MtWarning,[mbOk],0); //Code erroné
      Exit;
   End;
   ess.clearContent;
   Ess.clearContentAll;
   ESS.IdentObj:=st;
   Ess.Load;
   IF ESS.LoadAll=TRUE THEN
   begin
      SetFac.active:=FALSE;
      ESS.FactEncours:=1;
      SetFac.CtnObject:=NIL;
      Ess.Description.InitListeFacteur;
      SetFac.CtnObject:=Ess.description.Facteurs[1];
      label12.Caption:=Ess.NomFacteur(1);
      SetFac.Active:=TRUE;
      IF ess.NombreNiveauxFacteur(1)<>0 Then
      With ESS.Description.Facteurs[1] DO
          BEGIN
              If CountElement=0 Then CompleteListeNiveau;
              SetNiV.CtnObject:=NIL;
              SetNIV.CtnObject:=Ess.description.Facteurs[1].ListeNiveaux;
              setNiv.Active:=TRUE;
              Label13.Caption:=' Facteur '+IntTostr(1);
          end;
            SetFAC.Refresh;
            setNiv.refresh;
            AjouteElementsDynamiques;
            TvPro.FullExpand;
            label12.caption:=Ess.NomFacteur(1);
         end;
    
   OldCar.CopyContentFrom(Ess.Description); //pour modif parametresEssai
   BrancheBlocDefEssai;
END;



 //appelée par grFAC.CloseUP
procedure TDetIPR.ActualiseNiveaux;
Var
  Kfact:Byte;
begin
      //1017
  With ess.Description.facteurs[Ess.FactEnCours] do
  begin
     If NombreNiveau<>OldFac.nombreNiveau then
     Begin
         if OldFac.nombreNiveau>NombreNiveau Then
         if confirme( 'ATTENTION : Destruction possible de niveaux! Continuer?')=false
        then  begin
                NombreNiveau:=OldFac.NombreNiveau;
                Exit; {retour au départ+sortie}
              end;
        {Modifie}
        If OldFac.nombreNiveau>NombreNiveau Then
           ListeNiveaux.SupprimeNiveau(OldFac.nombreNiveau-NombreNiveau)
           Else
           ListeNiveaux.ajouteniveau(NombreNiveau-OldFac.nombreNiveau);
         {génère 1 fact.interaction}
         IF (Ess.description.FacteursControles>1) then
          begin
            Ess.Description.NombreNiveauxFacteur[3]:=Ess.nombreReelNiveauxFacteurs;
          end;
      End;
    end;

    OldFAC.CopyContentFrom(Ess.Description.facteurs[Ess.FactEnCours]);
    // Quand on change de facteur, OldFac s'initialise...

    if Ess.nombreNiveauXFacteur(Ess.FactEnCours)<>0 then
     With ess.description Do
     Begin
        If countElement=0 then
        Begin
           Facteurs[Ess.factEnCours].CompleteListeNiveau;
        End;
        //saisie du tableau
        If ess.cloture=False Then
        Begin
           //Initialise les noms des niveaux de facteurs d'interaction
         //  ess.description.t
           If ess.Description.TypeFacteur[Ess.factEnCours]<>1 Then
           Begin
              If Ess.NombreReelNiveauxFacteurs<>0 Then
                For Kfact:=1 To Ess.NombreFacteursReels Do
                Begin
                   If (Ess.Description.TypeFacteur[Kfact]=1)
                   And (Ess.NombreNiveauxFacteur(Kfact)<>0) Then
                   Begin
                      If Confirme('Modifier des noms des niveaux '+valeurForm(0,Kfact))=True
                      then
                        ESS.InitNomNiveauFacteur(Kfact);
                        ess.InitTemNiveauFacteur(Kfact);
                        Ess.InitUtilNiveauFacteur(KFact);
                   End;
                   ESS.SauveImplantationNiveau;{??SauveDescription???}
                   ess.store;
                End;
             End;
         end;
     End;
end;


procedure TDetIPR.ActualiseCAR;
var
   fc:byte;
begin
    ESS.modified:=True;
    //1°Cas des facteurs
    //639
    If (Ess.nombrefacteursControles<>OldCar.FacteursControles) AND
    (Ess.TableauEssai<>Nil) Then
    begin
      if (ESS.nombrefacteurscontroles<OldCar.FacteursControles) then
        if confirme( 'ATTENTION : Destruction possible de données. Continuer?')=false
        then begin
                Ess.Description.FacteursControles:=OldCar.FacteursControles;
                Exit;{ne modifie pas=>sortir}
             end;
         //Modifie
     with ess.description do
     begin
       fc:=facteursControles;
       CASE Fc OF
        0:FacteursReels:=0;
        1:begin
             facteursReels:=Fc;
             InitListeFacteur;
             TypeFacteur[1]:=0;
          end;
        2:Begin
              facteursreels:=fc+1;
              InitListeFacteur;
              TypeFacteur[1]:=0;
              TypeFacteur[2]:=0;
              TypeFacteur[3]:=1;
          end;
        3:Begin
             FacteursReels:=Fc+3;
             InitListeFacteur;
          End;
       End; //fin case..Of
     Ess.TableauEssai.ChangeNbElemFacteur(Ess.Description.FacteursReels);
   end; //Fin With ess.description
  end; //fin du cas des facteurs
    //676
    {Dispositif en création}
    ESS.Alloue; //"If not Fallocated" se fait en interne.

   // 2° Cas des lignes et cols
   WITH ESS.Description DO
   Begin
        if ((OldCAR.Lignes<>Lignes) or (OldCar.colonnes<>Colonnes)) AND
        (Ess.TableauEssai<>NIL) then
        begin
          IF (OldCAR.lignes>Lignes) or (OldCAR.Colonnes>Colonnes) Then
          if confirme( 'ATTENTION : Destruction possible de données. Continuer?')=false
          then Begin
                  Lignes:=OldCar.lignes;
                  Colonnes:=OldCar.colonnes; //retour au départ
                  Exit;{ne modifie pas=>Sortie}
               end;
           {Modifie=>suite}
           IF OldCAR.Lignes>Lignes then
           ESS.TableauEssai.SupprimeLigne(OldCar.Lignes-lignes)
           else ESS.TableauEssai.AjouteLigne(lignes-OldCar.Lignes);
           IF OldCar.Colonnes>Colonnes Then
           Ess.TableauEssai.SupprimeColonne(OldCar.Colonnes-colonnes)
           else Ess.TableauEssai.AjouteColonne(colonnes-OldCar.Colonnes);
       end;
     end;//fin WITH
       {élements treeview onglets usw}
    ess.Alloue;
    FnbFact:=Ess.description.FacteursReels;
    IF ess.dispositifExiste(false)=True THEN
    AjouteElementsDynamiques;  //treeView etc
    OldCar.CopyContentFrom(Ess.Description);
end;


procedure TDetIPR.FormCreate(Sender: TObject);
begin
  SetCAR.CtnObject:=ESS.Description;
  SetFac.CtnObject:=ESS.Description.listeFACteurs;
  SetNiv.CtnObject:=ESS.Description.ListeFacteurs.ListeNiveaux;
  setCar.active:=TRUE;
  SetFAC.Active:=TRUE;
  SetNiv.Active:=TRUE;
  OldCAR:=TCustCtnHecCAR50.Create(Self);
  OldFAC:=TCustCtnHecFAC50.Create(Self);
end;

procedure TDetIPR.BrancheBlocDefessai;
begin
   SetFac.active:=FALSE;
   ESS.FactEncours:=1;
   SetFac.CtnObject:=NIL;
          Ess.Description.InitListeFacteur;
          SetFac.CtnObject:=Ess.description.Facteurs[1];
          label12.Caption:=Ess.NomFacteur(1);
          SetFac.Active:=TRUE;
          IF ess.NombreNiveauxFacteur(1)<>0 Then
          With ESS.Description.Facteurs[1] DO
          BEGIN
              If CountElement=0 Then CompleteListeNiveau;
              SetNiV.CtnObject:=NIL;
              SetNIV.CtnObject:=Ess.description.Facteurs[1].ListeNiveaux;
              setNiv.Active:=TRUE;
              Label13.Caption:=' Facteur '+IntTostr(1);
          end;
       //   SetFAC.Refresh;

          AjouteElementsDynamiques;
         TvPro.FullExpand;
         label12.caption:=Ess.NomFacteur(1);
end;

procedure TDetIpr.TVPROClick(Sender: TObject);
  VAR
    i,nv:Integer;
    F:TctnHECFAC50;
    S : TStringList;
begin
   WITH TVPro DO
   BEGIN
   IF Selected.AbsoluteIndex=0 THEN EXIT;
   IF selected.Text='Vérification' THEN
   BEGIN
       TRY
       IF ESS.VerifieDispositif(0)=True Then
       MessageDlg('Dispositif correct',MtInformation,[MbOK],0) else
       MessageDlg('ATTENTION : Dispositif incorrect',Mtwarning,[MbOK],0)
       finally
       End;
   END;
   IF Selected.Text='Retour Table' THEN
   BEGIN
      // SetPetitFormat;  {Override position DETAIL et page1}
      Close;
      exit;
   END;
   // SetGrandFormat; {Mode Plein écran}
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
        grRep.RefreshSelection (ESS.ListeSelRepetition [0]);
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
        i:=ROUND(Selected.AbsoluteIndex/2);
        SetNiv.active:=false;
        ESS.FactEncours:=I;
        //lig 1070
        IF ess.NombreNiveauxFacteur(i)<>0 Then
          With ESS.Description.Facteurs[i] DO
          BEGIN
              If CountElement=0 Then CompleteListeNiveau;
              SetNiV.CtnObject:=NIL;
              SetNIV.CtnObject:=Ess.description.Facteurs[i].ListeNiveaux;
              setNiv.Active:=TRUE;
              Fact.activePage:=Fact.Pages[1];
              Label13.Caption:=' Facteur '+IntTostr(i);
          end;
        END
        ELSE
        BEGIN
          Fact.activePage:=Fact.pages[0];
          i:=ROUND((Selected.AbsoluteIndex+1)/2);
          IF ((i>3) or (i<=0)) THEN EXIT;
          SetFac.active:=FALSE;
          ESS.FactEncours:=I;
          SetFac.CtnObject:=NIL;
          SetFac.CtnObject:=Ess.description.Facteurs[i];
          label12.Caption:=Ess.NomFacteur(i);
          SetFac.Active:=TRUE;
          setFac.refresh;
        END;
      END;
   END;

procedure TDetIPR.SetIdMaster(Value: string);
begin
   FidMaster:=Value;
   IF IdMaster='BIB' Then
   Begin
      Indic.Caption:=' Dispositif Essai :';
   End else
    IF IdMaster='TOC' Then
   Begin
       Indic.Caption:=' Dispositif Protocole :';
   End else
    IF IdMaster='IPR' Then
   Begin
     Indic.Caption:=' Implantation prévue :';
   End else
    IF IdMaster='REG' Then
   Begin
      Indic.Caption:=' Regroupements :';
   End;
end;

procedure TDetIPR.AutorisePermutationClick(Sender: TObject);
begin
   PermetPermutation(AutorisePermutation.checked);
end;

procedure TDetIPR.PermuteBtnClick(Sender: TObject);
begin
    IF Confirme('Permutation du dispositif?')=False then
   begin
      AutorisePermutation.checked:=False;
      PermuteBtn.Enabled:=False;
      TirageBtn.enabled:=False;
      EXIT;
   end;
   IF Ess.dispositifExiste(false)=False then exit;
   TRY
     ESS.AllocationElementDispositif(Ess.factEnCours);
     Ess.Description.DispositionNiveauFacteur.modified:=TRUE;
     ess.STORE;
     setNiv.refresh;
     setFAC.refresh;
   FINALLY
     AutorisePermutation.checked:=False;
     PermuteBtn.Enabled:=False;
     TirageBtn.enabled:=False;
   END;
 //  Ne marche pas;
end;

procedure TDetIPR.tirageBtnClick(Sender: TObject);
Var
 st:String;
begin
   IF ess.DispositifExiste(false)=False then exit;
   St:=' Tirage du dispositif?';
   If confirme(st)=False then
    begin
      PermetPermutation(FALSE);
      EXIT;
   end;
   TRY
     ESS.TirageElementDispositif(Ess.factEnCours);
     Ess.Description.DispositionNiveauFacteur.modified:=True;
     ESS.Store;{?}
     setNiv.refresh;
     setFAC.refresh;
   Finally
        PermetPermutation(False);
   End;

end;

procedure TDetIPR.SkNivClick(Sender: TObject);
Var
   CreeNiv:TCreeNiv;
   nniv:TcustCtnHecNIV50;
   l:tctnobjectlist;
 begin
    creeNiv:=TcreeNiv.create(self);
    CreeNiv.align:=alNone;
    CreeNiv.BorderStyle:=BsNone;
    CreeNiv.BoundsRect:=Fact.BoundsRect;
    CreeNiv.Top:=Fact.ClientOrigin.Y;
    CreeNiv.Left:=Fact.ClientOrigin.X;
    If Sender is TToolButton then
    If (sender as ttoolButton).Name='SkNiv' Then
       Begin
          CreeNiv.Niv.CopyContentFrom(ess.description.facteurs[ESS.FactEnCours].listeNiveaux);
          CreeNiv.indic.Caption:=' Modifier Niveau ' ;
          CreeNiv.showModal;
          
         if creeNiv.modalResult=MrOK THEN
         ess.description.facteurs[ESS.FactEnCours].Niveaux[SetNiv.RecNo+1].CopyContentFrom(CreeNiv.Niv);
       end
       Else
       begin
       nniv:=ESS.Description.ListeFacteurs.Ctnlist.createAndAddCtnObject as TCustCtnHecNIV50;
       end;
     creeNiv.free;
     creeNiv:=NIL;
end;

procedure TDetIPR.GrCARRowExit(Sender: TObject);
begin
    ActualiseCAR; {1307}
    AjouteelementsDynamiques;
end;

procedure TDetIPR.GrFACRowExit(Sender: TObject);
var
 st:string;
begin
  st:=OldFac.nom;
  ActualiseNiveaux;
  If st<>OldFac.nom then
  AjouteElementsDynamiques;  //treeView etc
end;

procedure TDetIPR.pcdispositifChanging(Sender: TObject;
  var AllowChange: Boolean);
begin
      IF (ESS.NombreLignes=0) OR (ESS.NombreColonnes=0) THEN EXIT;
      If Gr_1.tag=1 Then SetParcellesUtiles;
      Gr_1.tag:=0;
end;

procedure TDetIPR.pcdispositifChange(Sender: TObject);
begin
     IF (ESS.NombreLignes=0) OR (ESS.NombreColonnes=0) THEN EXIT;
     GetparcellesUtiles;
end;

procedure TDetIPR.Gr_1SelectCell(Sender: TObject; ACol, ARow: Integer;
  var CanSelect: Boolean);
  Var
   cl:String;
   i:Integer;
   nl:integer;
begin
  nl:=Ess.NombreLignes;
  {pas fini}
  IF ESS.ParcellesUtiles[nl-ARow,ACol+1]<>TRUE then
  BEGIN
     NumParc.caption:=' Parcelle invalidée non prise en compte';
     EXIT;
  END;
  If Acol+1<10 THEN Cl:='0'+IntTostr(ACol+1) ELSE Cl:=IntTostr(Acol+1);
  //Cl:=IntTostr(ess.NiveauFacteur[0,nl-Arow,ACol+1])+Cl;
  Cl:=IntToStr(nl-ARow)+Cl;
  Cl:=Concat(' Parcelle ',Cl);
  FOR i:=1 TO ESS.NombreFacteursReels DO
  Cl:=Cl+'  :Fact.'+IntTostr(i)+' Niv.'+IntTostr(ESS.NiveauFacteur[i,nl-ARow,Acol+1]);
  NumParc.Caption:=Cl;
 end;


procedure TDetIPR.Gr_1Exit(Sender: TObject);
begin
  If Gr_1.tag=1 Then SetParcellesUtiles;
   Gr_1.tag:=0;
end;

procedure TDetIPR.Gr_1Copy(Sender: TObject);
begin
  Gr_1.tag:=1;//signe de modification
end;

procedure TDetIPR.Gr_1Cut(Sender: TObject);
begin
  Gr_1.tag:=1;//signe de modification
end;

procedure TDetIPR.Gr_1DblClick(Sender: TObject);
var
  arow,acol:integer;
begin
    IF pcDispositif.tabIndex<>0 THEN EXIT;
    Arow:=Gr_1.selection.Top;
    Acol:=Gr_1.Selection.left;
    If gr_1.Cells[Acol,Arow]=gr_1.Negstr then Gr_1.cells[Acol,aRow]:=Gr_1.posStr
    Else Gr_1.Cells[ACol,ARow]:=Gr_1.NegStr;
    Gr_1.Tag:=1;
end;

end.
