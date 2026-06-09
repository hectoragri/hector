{ 02/06/2005 18:18:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 13/05/2005 14:06:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 31/01/2005 11:42:51 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 17/05/2004 12:05:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UrecepOIR;

interface

uses
  IniManager, Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, ToolWin,
  dbgridsVert,umap, Buttons, JPSplitr, StdCtrls,
  Spin, Ctngrids, Db, TeeProcs, TeEngine,
  Dictios,IDDictios,UMessages,
  UCapsule,UCapsGraph,
  UsaisieHist, Series, HeCtn, CtnHecOir50Lib,
  dbGridPlus,wptoolsinterface,
  Constantes,
{$ifdef useWptools}
  wprtedefs,
{$endif}
  Uediteur, Menus, ParcellePanel, PageControlEx;

type
  TRecepOIR = class(TForm)
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    Panel4: TPanel;
    PageControl3: TPageControlEx;
    TabsheetMemo: TTabSheet;
    ToolBar3: TToolBar;
    ToolButton5: TToolButton;
    ToolButton14: TToolButton;
    ToolButton7: TToolButton;
    ToolButton8: TToolButton;
    ToolButton9: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ToolBar2: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    ToolButton13: TToolButton;
    ToolButton3: TToolButton;
    ToolButton12: TToolButton;
    loadbrutbtn: TToolButton;
    ImportBtn: TToolButton;
    ExportBtn: TToolButton;
    ToolButton4: TToolButton;
    DelCol: TToolButton;
    VoirTexte: TToolButton;
    Panel3: TPanel;
    Label1: TLabel;
    gr: TCtnStringGrid;
    PopGrille: TPopupMenu;
    C1: TMenuItem;
    Trierlesdonnesdemanirecroissante1: TMenuItem;
    Trierlesdonnesdemaniredcroissante1: TMenuItem;
    N1: TMenuItem;
    Eliminerlacolonnepointe1: TMenuItem;
    Rechargerlesdonnesdelabasedanslagrille1: TMenuItem;
    N2: TMenuItem;
    Chargerdepuisunfichiertexte1: TMenuItem;
    Sauverdansunfichiertexte1: TMenuItem;
    popmemo: TPopupMenu;
    Voirunrapportbrefsurlacolonnepointe1: TMenuItem;
    Voirunrapportbrefsurlesdonnesditesdanslagrille1: TMenuItem;
    EditiondunrapportHECTORdanslafentreprincipale1: TMenuItem;
    N3: TMenuItem;
    Chargerlesdonnesclassesdepuislabase1: TMenuItem;
    Sauverlesdonnesclassesdanslabase1: TMenuItem;
    Saisirmodifierouimporterdesdonnesdjclasses1: TMenuItem;
    Gri: TCtnStringGrid;
    IniManager1: TIniManager;
    JPSplitter2: TJPSplitter;
    JPSplitter1: TJPSplitter;
    OIRTmp: TCtnHECOIR50;
    Memo: TRichEdit;
    ToolButton6: TToolButton;
    ransformerformat1: TMenuItem;
    ToolButton15: TToolButton;
    procedure FormDestroy(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure DelColClick(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton10Click(Sender: TObject);
    procedure ToolButton11Click(Sender: TObject);
    procedure grKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ExportBtnClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ToolButton14Click(Sender: TObject);
    procedure SkrivClick(Sender: TObject);
    procedure VoirTexteClick(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure loadbrutbtnClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure ImportBtnClick(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure ToolButton12Click(Sender: TObject);
    procedure ToolButton9Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure C1Click(Sender: TObject);
    procedure Trierlesdonnesdemanirecroissante1Click(Sender: TObject);
    procedure Trierlesdonnesdemaniredcroissante1Click(Sender: TObject);
    procedure Eliminerlacolonnepointe1Click(Sender: TObject);
    procedure Rechargerlesdonnesdelabasedanslagrille1Click(Sender: TObject);
    procedure Chargerdepuisunfichiertexte1Click(Sender: TObject);
    procedure Sauverdansunfichiertexte1Click(Sender: TObject);
    procedure Saisirmodifierouimporterdesdonnesdjclasses1Click(Sender: TObject);
    procedure EditiondunrapportHECTORdanslafentreprincipale1Click(
      Sender: TObject);
    procedure Chargerlesdonnesclassesdepuislabase1Click(Sender: TObject);
    procedure Voirunrapportbrefsurlacolonnepointe1Click(Sender: TObject);
    procedure Voirunrapportbrefsurlesdonnesditesdanslagrille1Click(Sender: TObject);
    procedure Sauverlesdonnesclassesdanslabase1Click(Sender: TObject);
    procedure ToolButton15Click(Sender: TObject);
  private
    { Déclarations privées }
   // RecepOir : TRecepOIR;  (*Ne pas effacer S.V.P
    FTableau : TCaps2D;
    FormatCourant : Integer;
    Num : Integer;
    OldPlantes : integer;
    procedure LibellesVisibles(Arg:BOOLEAN);
    procedure CalculSimpleResultsOf (V:TcapsVector);
    procedure AfficheSimpleResultsOf (V:TcapsVector);
    procedure AfficheSimpleResultsOfWP (TableAff : TAfficheur; V:TcapsVector);
    Procedure WashGrid;
    Procedure CheckGrid;
    Procedure WMDO (Var Msg:TMessage); Message WM_DO;
    function  GetDisponibiliteDonnees : boolean;
    Procedure LoadFromDatabase;
    Procedure StoreGridToDatabase;
    procedure ChargeDataFromText;
    procedure saveDatatotext;
    procedure CutColumn;
    procedure showHistoFen;
    procedure ShowWptoolseditor;
    procedure sauveDonneesClassees;
    procedure ChargeDonneesClassees;
    procedure LineSmallreport;
    procedure GeneralSmallReport;
    procedure Afficheparcellepanel;

 public
    { Déclarations publiques }
 end;

  //vecteur très spécialisé et indissociable de l'application
 TITBVector = class(TCapsVector)
 private
   recepOIRPtr : TRecepOIR;
   F_ds:Double;
   F_freq:double;
   F_Dxf:double;
   F_D2Xf:Double;
   F_DST:Double;
   F_Spm:Double;
   F_SPMax:Double;
   F_Cartyp:Double;
   F_NT:integer;
   F_CONTIGUS:Double;
   F_LONGUEURCOMPTEE:Double;
   F_PopsurDixMetres:Double;
   F_Germination:Double;
   F_doubles:Double;
   F_CoeffPrecision:Double;
   F_NbPlIsolees:Double;
   F_NbManques:Integer;
   F_Nbintervalles:Integer;
   F_IndiceLevee:Double;
   F_IndiceDoubles:Double;
   F_IndiceManques:Double;
   F_Coeffvariation:Double;
   F_LI:Double;
   F_LiPct:Double;
   //
   FClasses:TItbVector;
   FeffTot:integer;
   FrepNbCl:integer; //Nb de classes à afficher
   function  GetCl(i:Integer):Integer;
   function  GetPcl(i:Integer):Double;
   function  GetEffTot:Integer;
   procedure StoreDistrib;
   procedure LoadDistrib;
   Procedure RemplitClasses;
   Function  GetNcentr(i:Integer):Integer;
   function  GetCP3: Double;
   Function  GetManques : Integer;
   function  GetNbIntervalles: Integer;
   function  GetEffaDistSupA(Dist:integer):integer;
   function  GetLongueurComptee:Double;
   function  getNT:Integer;
   function  GetLI:Double;
   function  getPctCumul(LastCl:Integer):Double; //En %
   function  GetSPM:Double;  //Calcule
   function  GetSpMax:Double;//esp.Maxi OBSERVE
   property  NbClReport:Integer Read FRepNbCl Write FRepNbCl;//Nb de classes (inutile de modifier en principe)
 public
   procedure DoAll;
   procedure DoCalculate;
   procedure FillGridWithHitogramData(Gr:TstringGrid);
   Procedure GetStatsSpAsStringList(Strl:TstringList);Override;
   Property  CL[i:Integer]:integer read getCl;//=>Effectif classe i
   property  PCl[i:Integer]:Double Read getPcl;
   property  Nt:Integer read getNT; //nb Total betteraves
   Property  EffTot:integer Read getefftot;
   Property  NCentr[i:Integer]:Integer Read GetNCentr; //effectif classe i recalée
   Procedure GetITBResultsAsStringList(AMemo : TRichEdit;WriteHist:Boolean);
   Procedure GetITBresultsAsWPT (Editeur:TComponent; writehist:boolean);
   destructor destroy; override;
   constructor Create(Owner:TObject;Dim:Integer);
 end;



implementation

uses
  CtnSysTools,UMAD;

{$R *.DFM}

const
  C_DEFAULTMINVALUE = 0;
  C_DEFAULTMAXVALUE:Integer=100;
  C_DEFAULTNBCLASSES:Integer =100;
  C_DEFAULTNBCLREPORT=60;
  C_EFFGROUPMOYMOB:Integer=3;//Moy. mobiles 3 par 3
  C_DEFAULTROWCOUNT = 30;
  C_DEFAULTDISTSEMIS:Integer=15;
  SPMAX = 50;//Espacement maximum observé

  ST_VALIDER='Les données de la grille écraseront irréversiblement celles de la base. Continuer?';
  ST_SUPPRESSRECORD='Effacement irréversible de l''enregistrement sélectionné. Continuer?';
  ST_SORTIE='Quitter cette application?';

function Question (const St:String) : boolean;
begin
   Result:=false;
   If messageDlg(st,MtConfirmation,[MbYes,MbNo],0)<>MrYes then exit;
   Result:=True;
end;

procedure TRecepOIR.FormCreate(Sender: TObject);
begin
  FTableau := TCaps2D.Create(VIDE,VIDE);
end;

procedure TRecepOIR.FormShow(Sender: TObject);
var
 i:integer;

begin
  inherited;
  Inimanager1.Open;
  OldPlantes := -99;
  if OIRTmp.Donnees.Lines.count > 2 then
     begin
       LoadFromDataBase;
       for i := 1 to gr.colCount-1 do
        LibellesVisibles (true);
     end
   else
     begin
       Gr.ClearGrid;
       Gr.colcount :=  Gr.FixedCols + OIRTmp.NbRepetitions;
       Gr.RowCount := Gr.FixedRows + OIRTmp.NBPlantes;
       LibellesVisibles (true);
     end;
end;

procedure TRecepOIR.FormDestroy(Sender: TObject);
begin
  if Assigned (Ftableau) then
     FTableau.Free;
end;

procedure TRecepOIR.CalculSimpleResultsOf (V: TcapsVector);
begin
  if not Assigned(v) then exit;
  try
    V.SetIntervalleClassement (C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
    V.NbClasses := C_DEFAULTMAXVALUE;
    V.SkipAffichClasses := true;//On saute l'affichage des classes simples
  finally
  end;
end;

procedure TRecepOIR.AfficheSimpleResultsOf (V: TcapsVector);
var
 st : TStringlist;

begin
  if not Assigned(v) then exit;
  St := TStringList.Create;
  try
    V.SkipAffichClasses := true;//On saute l'affichage des classes simples
    V.GetStatsSpAsStringList (St);
    Memo.lines.Add('    ');
    Memo.Lines.Add('*******************************************');
    Memo.lines.Add(Format('ESSAI : %s ',[OIRTmp.IdentObj]));
    Memo.Lines.Add('*******************************************');
    Memo.Lines.AddStrings(St);
  finally
    st.Free;
  end;
end;

procedure TRecepOIR.AfficheSimpleResultsOfWP (TableAff : TAfficheur; V: TcapsVector);
var
 st : TStringlist;
{$ifdef UseWpTools}
 Tabulation : TTabCollection;
{$endif}
 i : integer;

begin
  if not Assigned(v) then exit;
  St := TStringList.Create;
  try
    V.SkipAffichClasses := true;//On saute l'affichage des classes simples
    V.GetStatsSpAsStringList (St);
    with TableAFF do
    begin
{$ifdef UseWpTools}
      Tabulation := TTabCollection.Create;
      with Tabulation do
      begin
        InsertTab (6,TkLeft);
      end;
      ClearTabulation;
      EcritTabulation (tabulation);
      SautLigne;
      Ecrit('*******************************************');
      Ecrit(Format('ESSAI : %s ',[OIRTmp.IdentObj]));
      Ecrit('*******************************************');
      for i := 0 to St.Count-1 do
        Ecrit(St[i]);
{$endif}
    end;
  finally
    st.Free;
  end;
end;

procedure TRecepOIR.OKClick(Sender: TObject);
begin
  if Question('Les données de la grille vont être stockées dans la base.'+#10+
   ' Si des données s''y trouvent déjà, elles seront écrasées. Continuer?') then
     StoreGridToDatabase;
   LibellesVisibles(True);
   inherited;
end;





procedure TRecepOIR.CheckGrid;
var
 i,j:integer;
 S : string;
 MaxLig : integer;
 R : real;

begin
  MaxLig := Gr.RowCount;
  for i := Gr.FixedCols to Gr.ColCount-1 DO
   for j := Gr.FixedRows to Gr.RowCount-1 DO
   begin
     S := Gr.Cells[i,j];
     R := _Str2Real (S);
     if (S = '') or (R = -999) or (R = 0) then
        begin
          if J < MaxLig then
             MaxLig := j;
          Break;
        end;
   end;

  if Gr.RowCount <> MaxLig-1+Gr.FixedRows then
     begin
       Gr.RowCount := MaxLig-1+Gr.FixedRows;
       if OldPlantes <> -99 then
          OldPlantes := OIRTmp.NBPlantes;
       OIRTmp.NBPlantes := Gr.RowCount - Gr.FixedRows;
       FTableau.readFromGrid (Gr);
     end;
end;

procedure TRecepOIR.WMDO(var Msg: TMessage);
Var
  ColDeb,ColFin:Integer;
  Actor:TCapsVector;
  helper:TCapsVector;//Opérations destructrices
  i,j:integer;
  De:TcapsDessinateur;
  Ch:TspecialCHART;

begin
  (* Choix du nb de colonnes impliquées *)
  if MsG.Lparam = LpUne then
     begin
       colDeb := Gr.Col-gr.FixedCols;
       ColFin := Gr.Col-Gr.FixedCols; //Prend la Colonne sélectionnée sur Gr
     end
   else
     begin
       ColDeb := 0;
       ColFin := FTableau.ColCount-1;
     end;
  FTableau.ReadFromGrid(Gr);
   (* Le vecteur n'instancie pas son tableau interne *)
  Actor := TCapsVector.Create(Vide);

  Case Msg.Wparam OF
   WpChangeEnDiff  :
     begin
       CheckGrid;
       for i:=ColDeb to Colfin do
       begin
         FTableau.Sort (i,True,True);
         Actor.AttachMatrixCol (FTableau,i);
         Actor.TransformeEnDiff;
       end;
     end;
   WpChangeEnMoyMob :
     begin
       Helper := TCapsVector.Create (VIDE);
       for i := ColDeb to Colfin do
       begin
         Actor.AttachMatrixCol(Ftableau,i);
         Actor.GetMoyMobiles(Helper,C_EFFGROUPMOYMOB);
         Helper.InSertAt(0,1);
         Helper.InsertAt(Helper.Dim,1);
         Actor.Detach;
         for j:=0 to FTableau.RowCount-1 Do
           Ftableau.Cells [i,j]:= Helper.V[j];
       end;
       Helper.Free;
       Helper:=Nil;
     end;
   WpChangeEnDCR :
     For i:=ColDeb To Colfin Do
     begin
       Actor.AttachMatrixCol(Ftableau,i);
       Actor.TransformeEnVCR;
     end;
   WpTriCroiss  :
     for i:=ColDeb To Colfin Do
     begin
       Actor.AttachMatrixCol(Ftableau,i);
       Actor.Sort(True);
     end;
   WpTriDeCroiss  :
     for i:=ColDeb to Colfin do
     begin
       Actor.AttachMatrixCol(Ftableau,i);
       Actor.Sort(False);
     end;

   (* Partie ccernant l'affichage Mémo *)
   WpDoMemo       :
     for i:=ColDeb to Colfin do
     begin
       Actor.AttachMatrixCol(Ftableau,i);
       CalculSimpleResultsOf(Actor);
     end;

   (*  Affichage XYgraph  *)
    WpDoXY        :
      begin
                       (* Désactivé
                        De:=TcapsDessinateur.Create;
                        De.graphe:=Graphe;
                        De.BeginDraw;
                      For i:=ColDeb To Colfin Do
                      Begin
                        Actor.AttachMatrixCol(Ftableau,i);
                        De.DoTraceVect(Actor,i,False);
                     end;
                       De.EndDraw;
                       De.Free;
                       de:=nil;
                       *)
      End;



    WpDochart      :
      begin
                        {
                        Pour faire marcher un TChart. Désactivé actuellement
                        Ch:=TspecialCHART.create(Chart);
                        IF Msg.Lparam=LpTout then
                        FTableau.CopyToCapsVector(Actor) Else
                        Actor.AttachMatrixCol(FTableau,ColDeb);
                        actor.SetIntervalleClassement(0,C_DEFAULTNBCLREPORT);
                        Actor.NbClasses:=C_DEFAULTNBCLREPORT;
                        Ch.DrawClasses(Actor);
                        Ch.Free;
                        Ch:=Nil;
                        }
      end;
  end;//case of
  Actor.Detach;
  Actor.Free;
  FTableau.WriteToGrid(Gr,1);//affiche la transform
end;

procedure TRecepOIR.LibellesVisibles (Arg: boolean);
var
  i,j:integer;

begin
  if arg then
     begin
       Gr.Cells[0,0]:='';
       for i:=1 to Gr.ColCount-1 do
         Gr.Cells[i,0] := 'Col.'+intToStr(i);
       for i:=1 to Gr.RowCount-1 do
         Gr.Cells[0,i] := 'Plante '+IntTostr(i);
     end
  else
    begin
      For i:=0 to Gr.ColCount-1 DO
       Gr.Cells[i,0]:='';
      For i:=0 to Gr.RowCount-1 DO
       Gr.Cells[0,i]:='';
  end;
end;

procedure TRecepOIR.DelColClick(Sender: TObject);
begin
  CutColumn;
end;

procedure TrecepOIR.CutColumn;
begin
  ShowMessage('La colonne pointée va être effacée en mémoire vive.'+#10+
   'La base reste inchangée : faire "charger" pour remettre le tableau initial.');
  FTableau.deleteColsAt((Gr.col-Gr.fixedcols),1);
  FTableau.writeTogrid(Gr,1);
end;

procedure TRecepOIR.ToolButton8Click(Sender: TObject);
begin
  GeneralSmallreport;
end;


{  Vecteur spécialisé ITB Mécanisation }
{ TITBVector }
procedure TITBVector.GetStatsSpAsStringList(Strl: TstringList);
begin
  Inherited GetStatsSpAsStringList(Strl);
end;

procedure TRecepOIR.ToolButton9Click(Sender: TObject);
begin
  SauveDonneesClassees;
end;

procedure TrecepOIR.sauveDonneesClassees;
var
  actor:TITBVector;
  dm,i,j:Integer;

begin
  if not Self.GetDisponibiliteDonnees then exit;
  if not Question('Stocker les données CLASSEES dans la base des résultats HECTOR?') then exit;
   //Copie les data selecteds ds actor
   Actor:=TITBVector.create(self,vide);
   Actor.RecepOIRPTR := Self;
     Ftableau.CopyToCapsVector(Actor);
   Actor.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
   Actor.NbClasses:=C_DEFAULTNBCLASSES;
   Actor.RemplitClasses;// =>Remplit le vect. auxilliaire FClasses du ITBvector
   try
     Actor.StoreDistrib;
     Actor.Free;
     ShoWMessage('Données classées enregistrées dans la base.');
   except
    ShowMessage('Echec : Histogramme non stocké dans la base.');
   end;
end;


procedure TITBVector.RemplitClasses;
begin
  if not Assigned (FClasses) then
     FClasses:=TITBVector.Create(Self,VIDE);
  Self.GetHistogramme(Self.FClasses);
  FClasses.NbClasses:=self.NbClasses;
end;

procedure TITBVector.StoreDistrib;
var
  i:Integer;
  Strl:TStringList;
  aux:TCustCtnHecoir50;

begin
  if nbClasses<=0 then exit;
  if not i in [0..NbClasses] then Exit;
  if not Assigned (FClasses) then
     begin
       FClasses:=TITBVector.Create(Self,Vide);
       Self.GetHistogramme(Self.FClasses);
     end;
  if self.FClasses.dim<10 then
     begin
       showMessage('Erreur : données incomplètes.');
       exit;
     end;
  Strl:=TStringlist.Create;
  try
    Aux := (RecepOIRPTR.OIRTmp);
    FClasses.WriteToStringList(Strl);
    Aux.HISTOGRAMME.lines := Strl;
    Aux.DistSemis := FClasses.GetSPM;
    RecepOIRPTR.OIRTmp.Modified := true;
    RecepOIRPTR.OIRTmp.Store;
  finally
    strl.Free;
  end;
end;


procedure TITBVector.LoadDistrib;
begin
  FeffTot:=-1;
  if not Assigned (FClasses) then
     FClasses := TITBVector.Create(Self,VIDE);
   //  FClasses.ReadFromBlobField(OIR,CS_DATAS);
end;

procedure TRecepOIR.ToolButton4Click(Sender: TObject);
begin
  SendMessage(gr.handle,WM_PASTE,0,0);
  FTableau.ReadFromGrid(Gr);
end;

procedure TRecepOIR.WashGrid;
var
 i,j:integer;
begin
  FTableau.Readfromgrid(Gr);
  for i:=0 TO Gr.ColCount-1 DO
   for j:=0 TO Gr.RowCount-1 DO
    Gr.Cells[i,j]:='';
end;

function TITBVector.GetCl(i: Integer): Integer;
begin
  result:=0;
 if nbClasses<=0 then exit;
 if Not i in [0..NbClasses] then Exit;
 if not Assigned (FClasses) then
    begin
      Result:=trunc(V[i]);
      exit;
    end;
  Result := Trunc (FClasses.V[i]);
end;

procedure TRecepOIR.ToolButton10Click(Sender: TObject);
begin
  ChargeDonneesClassees;
end;

procedure TRecepOIR.ChargeDonneesClassees;
var
  actv : TItbVector;
  i : integer;
  Strl : TStringList;

begin
  Strl := OIRTmp.HISTOGRAMME.Lines;//lit dans l'objet
  Actv := TitbVector.Create(self,VIDE);
  try
    Actv.RecepOIRPTR := self;
    Actv.ReadFromStringList(Strl); //Transfère ds le vecteur
    if Actv.Dim < 1 then //si dim=0 on a un vecteur vide
       begin
         ShowMessage('Action impossible : Pas de Données classées enregistrées actuellement...');
         exit;
       end;
    ActV.SetIntervalleClassement (0,Actv.dim+1); //On classe tous les cm de toutes façons
    Actv.NbClasses := Actv.Dim;
    Actv.GetITBResultsAsStringList (Memo,true);//Met les résultats ds une liste
    Actv.FillGridWithHitogramData(Gri);
  finally
    Actv.Free;
  end;
end;

function TITBVector.GetEffTot: Integer;
var
 i,aux:integer;

begin
  Aux := 0;
  if not Assigned (FClasses) then
     begin
       for i := 0 to Dim do aux:=Aux+i*Cl[i];
       result := aux;
     end
    else
     Result:=Round(Somme);
end;

function TITBVector.GetPcl(i:integer): Double;
begin
  Result := 0;
  if effTot <= 0 then exit;
  result:=100*Cl[i]/EffTot;
end;

//dst=Dist semis théor. SPM=esp moy pl. norm. placée Function TITBVector.getSPM:Double;
function  TITBVector.GetSPM:Double;
var
 i:integer;
 cli:integer;

begin
  F_Ds:=15;
  F_SPM:=0;
  repeat
    F_Dxf:=0;
    F_Freq:=0;
    F_Cartyp:=0;
    F_D2XF:=0;
    if F_SPM > 0 then
       F_DS := F_SPM
     else
       F_DS := 15;
    for i:=(trunc(F_DS/2)+1) to trunc(F_DS*3/2) do  //Douteux For i:=(trunc(F_DS/2)+1) TO trunc(F_DS*3/2)
    begin
      Cli:=Cl[i];//effectif de la i+1 eme classe...
      F_Freq:=F_Freq+Cli;
      F_dxf:=F_dxf+(i*Cli);
      F_d2xf:=F_D2Xf+i*i*Cli;
    end;
    if F_Freq<>0 then
       F_Spm:=F_dxf/F_freq;
  until (TRUNC(F_SPM*100)=TRUNC(F_ds*100))or (F_SPM = 0);
  if F_Freq<>0 then
     F_Cartyp:=SQRT(1/F_Freq*(F_D2XF-SQR(F_DXF)/F_FReq));
  result := F_Spm;
end;

//Fonctions nécessitant d'abord un appel a GetSPM pour mise à jour paramètres
//pour avoir les N[i]=Nb de pltes ds les classes centrées sur val. espact.
function TITBVector.GetSpMax: Double;
var
  i:integer;
begin
  if Assigned (FClasses) then
     Result := self.Maxi //+Grosse valeur d'espacement databrutes
   else
     for i := 0 to dim do
      if V[i] <> 0 then result:=i;
  F_SPMax := result;
end;


//faire avant un appel à GetSPM pour mettre les params à jour
function TITBVector.GetNcentr(i: Integer): Integer;
var
  j,m,p:integer;
  k:integer;
  aux:integer;

begin
  Result := 0;
  if F_SPM = 0 then
     begin
       showmessage('Erreur : Espacement moyen nul.');
       exit;
     end;
  Aux:=0;
  k:=trunc((F_SPMAX-0.5*F_SPM)/F_SPM);
  if i=0 then
     begin
       for j := 0 to Trunc(F_SPM/2) do aux:=Aux+Cl[j];
       Result:=Aux;
       exit;
     end;

  if (i=k+1) then
     begin
       aux:=0;
       m:=Trunc(F_Spm*(2*i-1)/2+1);    //i:=Trunc(F_SPM*(2*(Trunc(SPMAX/SPM))-1)/2+1);
       p:=trunc(F_SPMAX);
       for j:=m to p do aux:=aux+Cl[j];
       result:=aux;
       exit;
     end;

    //If k<1 then exit;
    aux:=0;
    m:=Trunc(F_Spm*(2*i-1)/2+1);
    p:=trunc(F_Spm*(2*i+1)/2);
    For j:=m TO p do aux:=aux+cl[j];
    Result:=Aux;
end;

function TITBVector.getNT: Integer;
var   //eff cumulé freq centrées
  i:Integer;
  m:Integer;
  aux:integer;

begin
  F_SPM:=GetSPM; //Met à jour les variables
  if F_sPm=0 then
     begin
       showmessage('Erreur : Espacement moyen nul.');
       exit;
     end;
  F_SPMAX:=GetSPMAX;
  m:=Trunc(F_SPmax/F_SPM);
  aux:=0;
  for i:=0 to m do aux:=Aux+NCentr[i];
  result:=Aux+1;
end;

function TITBVector.getPctCumul(LastCl: Integer): Double;
var
  Ntot:Integer;
  i,Aux:integer;

begin
  NTot:=GetNT;
  aux:=0;
  result:=0;
  if NTot=0 then
     begin
       Showmessage('Erreur : Effectif total à Zéro.');
       exit;
     end;
  for i:=0 to LastCl do aux:=aux+Cl[i];
  Result:=100*aux/Ntot;
end;

function TITBVector.GetLI: Double;
var
  i,m,p:integer;
  aux:double;

begin
  result:=0;
  m:=Trunc(F_SPM*3.5);
  p:=250;
  aux:=0.0;
  for i:=m to p do
    if Cl[i]<>0 then
       Aux:=Aux+(i*Cl[i]-trunc((F_SPM+0.5)*3.5));
  result:=AUX;
end;

function TITBVector.GetCP3: Double;
var
  i,j,m,p:integer;
  aux:double;
begin
  result:=0;
  if F_SPM=0 then exit;
  m:=1;
  p:=Round(GetSpMax/F_SPM);
  aux:=0.0;
  for i:=m to p do
  begin   //Douteux et pas vérifié
    j := Trunc(i*F_SPM+0.5)-1;
    Aux := Aux+(Cl[j]+Cl[j+1]+Cl[j+2]);
  end;
  result := 100*AUX/GetNT;
end;

function TITBVector.GetLongueurComptee: Double;
var
  aux:double;
  i:integer;

begin
  if not (Assigned(FClasses)) then
     begin
       aux:=0;
       for i:=0 to dim do
        Aux:=Aux+i*V[i];
       Result:=Aux;
     end
   else
     Result := Somme;
end;

function TITBVector.GetEffaDistSupA(Dist: integer): integer;
var
  i:Integer;
  aux:integer;

begin
  aux:=0;
  for i:=Dist to NbClasses do Aux := Aux+Cl[i];
  result:=Aux;
end;

function TITBVector.GetManques: Integer;
var
  aux:integer;
  i,k:integer;

begin
  Aux:=0;
  k:=Trunc(F_SpMax/F_SPM);
  Result:=0;
  for i:=0 to k do
   Aux:=Aux+(i-1)*NCentr[i];
  result:=aux;
end;

function TITBVector.GetNbIntervalles: Integer;
var
  aux:integer;
  i,k:integer;
begin
  Aux:=0;
  k:=Trunc(F_SpMax/F_SPM);
  Result:=0;
  for i:=0 to k do
   aux:=Aux+(i)*NCentr[i];
  result:=aux;
end;

procedure TRecepOIR.ToolButton11Click(Sender: TObject);
begin
  ShowHistoFen;
end;

procedure TrecepOIR.showHistoFen;
var
  vc:TItbVector;
  Strl:TStringList;
  SaisieHist: TSaisieHist;

begin
  SaisieHist := TSaisieHist.Create(Self);
  SaisieHist.Auxilliaire := TCapsVector.create(vide);
  Strl := OIRTmp.HISTOGRAMME.Lines;

  SaisieHist.Auxilliaire.ReadFromStringList(strl) ;
  strl := nil;
  SaisieHist.ShowModal;
  if SaisieHist.ModalResult = MrOK then
     begin
       Vc := TITBVector.Create(self,VIDE);
       VC.CopyContentfrom(SaisieHist.Auxilliaire);
       VC.NbClasses:=VC.Dim;
       VC.setIntervalleClassement(0,VC.Dim+1);
       strl := TstringList.Create;
       VC.WriteToStringList(Strl);
       OIRTmp.Histogramme.Lines:=STrl;
       OIRTmp.Store;
       Vc.Free;
     end;
  if Assigned (Strl) then strl.Free;
  SaisieHist.Free;
end;

function TRecepOIR.GetDisponibiliteDonnees: boolean;
var
  i,j : integer;
  err : integer;
  d,S : double;

begin
  S := 0;
  Result := false;
//  for i := Gr.FixedCols to Gr.ColCount-Gr.FixedCols-1 do
//   for j := Gr.fixedRows to gr.RowCount-Gr.FixedRows-1 do
  for i := Gr.FixedCols to Gr.ColCount-1 do
   for j := Gr.fixedRows to gr.RowCount-1 do
   begin
     try
       d := _Str2Real (Trim(Gr.Cells[i,j]));
     except
       exit;
     end;
     S := s + d;
   end;
  if s = 0 then exit;
  result := true;
end;

procedure TRecepOIR.LoadFromDatabase;
var
  Aux : TCustCtnHecoir50 ;

begin
  try
    FTableau.ReadFromStringList (OIRTmp.Donnees.Lines);
    if OldPlantes <> -99 then
       OIRTmp.NBPlantes := OldPlantes;
    Gr.RowCount := 1 + OIRTmp.NBPlantes;
    Gr.FixedCols := 1;
    Gr.FixedRows := 1;
    FTableau.WriteToGrid (Gr,1);
    Gr.RowCount := 1 + OIRTmp.NBPlantes;
  except
    ShowMessage('Pas de données brutes actuellement.');
  end;
end;

procedure TRecepOIR.StoreGridToDatabase;
var
  Strl:TstringList;

begin
  Strl := TStringlist.Create;
  try
    FTableau.ReadFromGrid(Gr);
    FTableau.WriteToStringList(Strl);
    OIRTmp.Donnees.Assign(Strl);
    OIRTmp.Modified := true;
    OIRTmp.Store;
  finally
    strl.Free;
  end;
end;

procedure TRecepOIR.grKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
var
  a,b:double;

begin
  if Key in [38..40] Then
     begin
      try
        A := _str2Real(Gr.Cells[Gr.col,Gr.Row-1]);
        b := _str2Real(Gr.Cells[Gr.col,Gr.Row-2]);
        if a - b < 0 then Beep;
      except
      end;
  end;
end;

//***********************************************************************
//                    Affichage et rapport résultats
//***********************************************************************
procedure TITBVector.GetITBResultsAsStringList (AMemo : TRichEdit; WriteHist:Boolean);
var
  i,j,ntt : integer;
  mxTxtLg : integer;
  lglist : Integer;
  Mb : TCustCtnHecOIR50;
  NPI : Integer;
  NDB : Integer;
  NI : Integer;
  NMQ : Integer;
  OldFontName : TFontName;

  function Getst (n:integer) : string;
  const
   s='*';

  var
   r:string;
   i,at:integer;
   pct:Double;

  begin
    r := '';
    Pct := (Cl[n]/F_NT*100);
    at := Round(Pct);
     //r:=r+FloatToStrDec(pct)+'% : ';
    if Pct > 0 then
       begin
         if Pct < 1 then
            r := r + s
          else
            for i := 0 to 2*at do r := r + s;
       end;
    result := r;
  end;

begin
  if not Assigned(AMemo) then exit;
  Mb := RecepOIRPTR.OIRTmp;
  AMemo.Lines.BeginUpdate;
  with AMemo.Lines do
  begin
    AMemo.Paragraph.Tab [0] := 1550;
    Add(' ');
    Add('Fiche : ');
    add('ESSAI'+TAB+Mb.IdentObj);
    Add('Type Semoir ');
    if mb.IDSemoir<>0 then
       Add('Semoir '+tab+mb.AttributeByName ('IDSemoir').AsDictioItem);
    Add('Option semoir '+TAB+mb.OptionSemoir);
    Add('Vitesse '+tab+ValeurForm (1,mb.Vitesse));
    Add('Semence '+TAB+mb.Semence);
    Add('Distance Semis '+TAB+Valeurform (1,mb.DistSemis));
    Add('Date De Semis '+TAB+FormatDateTime('dd/mm/yyyy',mb.DateSemis));
    Add('Date De Comtage '+TAB+FormatDateTime('dd/mm/yyyy',mb.DateComptage));

    Add(' ');
    lgList := Count; //Nb de lignes existantes
    F_SPM := GetSPM;
    F_SPMAX := GetSpMax;
    ntt := GetNt;
    F_NT:=Ntt;
    if WriteHist then
       begin
         Add(' HISTOGRAMME DES FREQUENCES D''ESPACEMENTS');
         Add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
         Add(' ');
         lgList := Count; //Nb de lignes existantes
         if Self.NbClReport <= 0 then
            self.NbClReport := C_DEFAULTNBCLREPORT;
         OldFontName := AMemo.SelAttributes.Name;
         AMemo.SelAttributes.Name := 'terminal';
         for i:=0 to NbClReport do
         begin
           add (IntTostr(i))
         end;

         mxTxtLg:=-1;
         for i:=0 to NbClReport-1 do
         begin
           if Length(Strings[i+lglist])>=mxTxtLg then
              mxTxtLg := Length(Strings[i+lglist]);
         end;
         for i:=0 to NbClReport-1 do
         begin//Ajuste la taille
           Strings [i+lglist] := PadRightStr(Strings[i+lglist],MxtxtLg)
             +' : '+IntTostr(Cl[i]);
         end;
         mxTxtLg:=-1;
         for i:=0 to NbClReport-1 do
         begin
           if Length(Strings[i+lglist]) >= mxTxtLg then
              mxTxtLg := Length(Strings[i+lglist]);
         end;
         for i:=0 to NbClReport-1 do
         begin//Ajuste la taille
           Strings [i+lglist] := PadRightStr(Strings[i+lglist],MxtxtLg)
             + ' : '
             +  ValeurForm (1,Cl[i]/F_NT*100)+'%';
         end;
         mxTxtLg:=-1;
         for i:=0 to NbClReport-1 do
         begin
           if Length(Strings[i+lglist]) > mxTxtLg then
              mxTxtLg := Length(Strings[i+lglist]);
         end;
         for i:=0 to NbClReport-1 do
         begin//Ajuste la taille
           Strings [i+lglist] := PadRightStr(Strings[i+lglist],MxtxtLg)
             +': '+GetSt(i)
         end;
         Add(' ');
         //  strl.Add('Pas : '+FloatToStrDec(pas));
         AMemo.SelAttributes.Name := OldFontName;
       end;
    //Résultats calculs complexes ITB Service Mécanisation

    add('Résultats ITB-Standard.');
    add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
    add(' Espacement > 50'+TAB+IntToStr(GetEffaDistSupA(50))+'  '+ValeurForm(1,100*GetEffaDistSupA(50)/NTT)+' %');
    Add(' Espacement > 1m'+TAB+IntToStr(GetEffaDistSupA(100))+'  '+ValeurForm(1,100*GetEffaDistSupA(100)/NTT)+' %');
    Add(' Doubles Contigüs'+TAB+IntTostr(Cl[0])+ ' Soit '+ValeurForm(1,Cl[0]/ntt*100)+' %');
    Add(' Plantes de 0 à 3 Cm'+TAB+ValeurForm(1,getPctCumul(3))+' %');
    Add(' Plantes de 0 à 6 Cm'+TAB+Valeurform (1,getPctCumul(6))+' %');
    Add(' Longueur Comptee'+TAB+Valeurform(1,GetLongueurComptee));
    Add(' Population Sur 10 m'+TAB+ValeurForm(1,1000*NTT/GetLonGueurComptee));
    Add(' Germination théorique'+TAB+ValeurForm(2,100*NCentr[1]/Ntt)+' %');
    Add(' Nombre de Doubles'+TAB+ValeurForm(0,NCentr[0]));
    Add(' Coeficient de Précision'+TAB+ValeurForm(2,GetCp3));
    Add(' ');
    Add(' N(0)'+TAB+ValeurForm(0,NCentr[0]));
    Add(' N(1)'+TAB+ValeurForm(0,NCentr[1]));
    Add(' N(2)'+TAB+ValeurForm(0,NCentr[2]));
    Add(' N(3)'+TAB+ValeurForm(0,NCentr[3]));
    Add(' N(4)'+TAB+ValeurForm(0,NCentr[4]));
    Add(' N(5)'+TAB+ValeurForm(0,NCentr[5]));
    Add(' ');
    Add('Résultats d''après la norme NFU-24-311');
    Add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
    Add(' Nombre total de plantes'+TAB+ValeurForm (0,Ntt));
    NDB := Ncentr[0];
    Add(' Nombre de doubles NFU'+TAB+ValeurForm(0,NDB));
    NPI := Ntt-2*Ncentr[0];
    Add(' Nombre de plantes Isolées'+TAB+ValeurForm(0,NPI));
    NMQ := GetManques;
    Add(' Nombre de manques'+TAB+ValeurForm(0,NMQ));
    NI := GetNbIntervalles;
    Add(' Nombre d''intervalles'+TAB+ValeurForm(0,NI));
    Add(' Espacement plantes normalement placées'+TAB+ValeurForm(1,F_SPM));
    add(' Espacement maximal observé'+TAB+ValeurForm(1,F_SPMAX));
    if NI<>0 then
       begin
         Add(' Indice de Levée'+TAB+ValeurForm(1,NPI/NI*100));
         Add(' Indice de Doubles'+TAB+ValeurForm(1,Trunc(NDB)/NI*1000));
         Add(' Indice de Manques'+TAB+ValeurForm(1,NMQ/NI*100));
       end
     else
       exit;
    Add(' Ecart-Type Calculé'+TAB+ValeurForm(2,F_Cartyp));
    Add(' Coefficient de variation'+TAB+ValeurForm(2,100*F_Cartyp/F_SPM));
    Add(' LI'+TAB+ValeurForm(2,GetLI));
    Add(' LI%'+TAB+ValeurForm (2,(GetLI/GetLongueurComptee)*100));
    Add(' -FIN- Fait le : '+FormatDateTime('dd/mm/yyyy',Now));
  end;
  AMemo.Lines.EndUpdate;
end;

procedure TITBVector.GetITBresultsAsWPT (Editeur: TComponent; writehist:boolean);
var
  i,j,ntt   : integer;
  mxTxtLg   : integer;
  diff      : integer;
  lglist    : Integer;
  Mb        : TCustCtnHecOIR50;
  NPI       : Integer;
  NDB       : Integer;
  NI        : Integer;
  NMQ       : Integer;
  TableAff  : TAfficheur;
  HLigne    : String;
  //
  Tabulation : TTabCollection;


  function Getst(n:integer):string;
  const
   s='*';
  var
   r:string;
   i,at:integer;
   pct:Double;
  begin
     r:='';
     Pct := (Cl[n]/F_NT*100);
     at := Round(Pct);
     //r:=r+FloatToStrDec(pct)+'% : ';
     if Pct>0 then
        begin
          if Pct<1 then
             r:=r+s
            else
             for i:=0 to 2*at do r:=r+s;
        end;
     result:=r;
  end;

begin
  TableAff := TAfficheur.Create (recepOIRPtr); //Provis
  if not Assigned(TableAff) then exit;
  with TableAFF do
  begin
    RecepOIRPTR.AfficheSimpleResultsOfWP (TableAff,self);

    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    ClearTabulation;
    EcritTabulation (tabulation);
    {***}
    Mb := RecepOIRPTR.OIRTmp;
    {Part I : description }
    Ecrit('Fiche '+TAB+': ');
    Ecrit('ESSAI '+TAB+': '+Mb.IdentObj);
    if mb.IDSemoir<>0 then
       Ecrit('Semoir'+TAB+': '+mb.AttributeByName ('idsemoir').AsDictioItem);
    Ecrit('Option semoir'+TAB+': '+mb.OptionSemoir);
    Ecrit('Vitesse'+TAB+': '+ValeurForm(2,mb.Vitesse));
    Ecrit('Semence'+TAB+': '+mb.Semence);
    Ecrit('Distance Semis'+TAB+': '+ValeurForm (2,mb.DistSemis));
    Ecrit('Date De Semis'+TAB+': '+FormatDateTime('dd/mm/yy',mb.DateSemis));
    Ecrit('Date De Comtage'+TAB+': '+FormatDateTime('dd/mm/yy',mb.DateComptage));
    SautLigne;
    F_SPM := GetSPM;
    F_SPMAX := GetSpMax;
    ntt := GetNt;
    F_NT := Ntt;

    { Part II : Histogramme des fréquences d'espacement }
    if WriteHist then
       begin
         Ecrit(' HISTOGRAMME DES FREQUENCES D''ESPACEMENTS');

         SautLigne;
         if Self.NbClReport<=0 then
            self.NbClReport:=C_DEFAULTNBCLREPORT;
         HLigne:='';
         {*peut aussi se mettre au début "part II" *}
         ClearTabulation;

         Tabulation := TTabCollection.Create;
         with Tabulation do
         begin
           InsertTab (1,TkLeft);
           InsertTab (2,TkLeft);
           InsertTab (3.5,TkLeft);
         // InsertTab (14.5,TkLeft);
         end;
         EcritTabulation(tabulation);
              {**}

         for i := 0 to NbClReport-1 do
         begin //N° TAB : Eff TAB : %Cl TAB : =======
           HLigne:=IntTostr(i)+TAB;
           HLigne:=HLigne+'  '+IntTostr(Cl[i])+TAB;
           Hligne:=Hligne+'  '+ValeurForm (1,Cl[i]/F_NT*100)+'%'+TAB;
           Hligne:=Hligne+' ¦ '+GetSt(i);
           Ecrit(HLigne);
         end;
         Ecrit(' ');
       end;

    ClearTabulation;
    Tabulation := TTabCollection.Create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    EcritTabulation(tabulation);

    { édition calculs ITB Service Mécanisation }
    Ecrit('Résultats  des  calculs');
    SautLigne;
    Ecrit(' Espacement >50 cm'+TAB+IntToStr(GetEffaDistSupA(50))+' soit '+ValeurForm(1,100*GetEffaDistSupA(50)/NTT)+'%');
    Ecrit(' Espacement >1m'+TAB+IntToStr(GetEffaDistSupA(100))+' soit '+ValeurForm(1,100*GetEffaDistSupA(100)/NTT)+'%');
    Ecrit(' Doubles contigüs'+TAB+IntTostr(Cl[0])+ ' soit '+ValeurForm(1,Cl[0]/ntt*100)+'%');
    Ecrit(' Plantes de 0 à 3 cm'+TAB+ValeurForm(1,getPctCumul(3))+'%');
    Ecrit(' Plantes de 0 à 6 cm'+TAB+ValeurForm(1,getPctCumul(6))+'%');
    Ecrit(' Longueur comptée (cm)'+TAB+ValeurForm(1,GetLongueurComptee));
    Ecrit(' Population sur 10 m'+TAB+ValeurForm(2,1000*NTT/GetLonGueurComptee));
    Ecrit(' Germination théorique'+TAB+ValeurForm (2,(100*NCentr[1]/Ntt))+'%');
    Ecrit(' Nombre de doubles'+TAB+ValeurForm(0,NCentr[0]));
    Ecrit(' Coeficient de Précision'+TAB+' : '+ValeurForm(3,GetCp3));
    SautLigne;
    Ecrit(' N(0)'+TAB+ValeurForm(0,NCentr[0]));
    Ecrit(' N(1)'+TAB+ValeurForm(0,NCentr[1]));
    Ecrit(' N(2)'+TAB+ValeurForm(0,NCentr[2]));
    Ecrit(' N(3)'+TAB+ValeurForm(0,NCentr[3]));
    Ecrit(' N(4)'+TAB+ValeurForm(0,NCentr[4]));
    Ecrit(' N(5)'+TAB+ValeurForm(0,NCentr[5]));
    SautLigne;
    Ecrit('Résultats d''après la norme NFU-24-311');
    Ecrit('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
    Ecrit(' Nombre total de plantes'+TAB+ValeurForm(0,Ntt));
    NDB:=Ncentr[0];
    Ecrit(' Nombre de doubles NFU'+TAB+ValeurForm(0,NDB));
    NPI:=Ntt-2*Ncentr[0];
    Ecrit(' Nombre de plantes isolées'+TAB+ValeurForm(0,NPI));
    NMQ:=GetManques;
    Ecrit(' Nombre de manques'+TAB+ValeurForm(0,NMQ));
    NI:=GetNbIntervalles;
    Ecrit(' Nombre d''intervalles'+TAB+ValeurForm(0,NI));
    Ecrit(' Espacement plantes normalement placées'+TAB+ValeurForm(1,F_SPM));
    Ecrit(' Espacement maximal observé'+TAB+ValeurForm(1,F_SPMAX));
    if NI <> 0 then
       begin
         Ecrit(' Indice de levée'+TAB+ValeurForm(2,NPI/NI*100));
         Ecrit(' Indice de doubles'+TAB+ValeurForm(2,Trunc(NDB)/NI*1000));
         Ecrit(' Indice de manques'+TAB+ValeurForm(2,NMQ/NI*100));
       end
     else
       exit;
     Ecrit(' Ecart-type calculé'+TAB+ValeurForm(2,F_Cartyp));
     Ecrit(' Coefficient de variation'+TAB+ValeurForm(2,100*F_Cartyp/F_SPM));
     Ecrit(' LI'+TAB+ValeurForm(2,GetLI));
     Ecrit(' LI%'+TAB+ValeurForm(2,GetLI/GetLongueurComptee*100));
     Ecrit(' - FIN - Fait le : '+FormatDateTime('dd/mm/yyyy',Now));
     ClearTabulation;
  end;//With Tableaff Do

   { Affiche le Rapport }
 if TableAff.Nombreligne <> 0 Then
    TableAff.Visualise(Editeur);
end;

procedure TRecepOIR.ExportBtnClick(Sender: TObject);
begin
  SendMessage(gr.handle,WM_COPY,0,0);
  FTableau.Readfromgrid (Gr);
end;


procedure TRecepOIR.ToolButton14Click(Sender: TObject);
begin
  if PageControl3.parent=Panel4 Then
     PageControl3.parent := Application.mainform
   else
     PageControl3.Parent:=Panel4;
end;


procedure TRecepOIR.ToolButton15Click(Sender: TObject);
begin
 FTableau.Transformerformat;
 FTableau.WriteToGrid (gr,1);
end;

//Pour actualiser les paramètres  de forme "F_quelquechose"
procedure TITBVector.DoCalculate;
var
  i,j,ntt   : integer;
  diff      : integer;
  lglist    : Integer;
  Mb        : TCustCtnHecOIR50;
  NPI       : Integer;
  NDB       : Integer;
  NI        : Integer;
  NMQ       : Integer;

begin
  Mb := RecepOIRPTR.OIRTmp;
  F_SPM := GetSPM; //Nb de plantes normalement placées
  F_SPMAX := GetSpMax; //Espacement maximal Observé
  F_NT := Ntt;
  F_CONTIGUS := Cl[0]/F_nt*100;
  F_LONGUEURCOMPTEE := GetLongueurComptee;
  F_PopsurDixMetres:=1000*F_Nt/F_LongueurComptee;
  F_Germination:=100*NCentr[1]/F_Nt;
  F_doubles:=NCentr[0];
  F_CoeffPrecision:=GetCP3;
  F_NbPlIsolees:=F_Nt-2*Ncentr[0];
  F_NbManques:=GetManques;
  F_Nbintervalles:=GetNbIntervalles;
  if F_NbIntervalles <> 0 then
     begin
       F_IndiceLevee:=(F_NbPlIsolees/F_NbIntervalles*100);
       F_IndiceDoubles:=(Trunc(F_Doubles)/F_NbIntervalles*1000);
       F_IndiceManques:=F_NbManques/F_NbIntervalles*100;
     end;
  F_Coeffvariation:=100*F_Cartyp/F_SPM;
  F_LI:=GetLI;
  F_LiPct:=GetLI/GetLongueurComptee*100;
end;

procedure TITBVector.DoAll;
begin
  if Maxi<=0 then exit;
  if Dim<=1 then exit;
  SetIntervalleClassement(0,Maxi);
  NbClasses:=round(maxi);
  RemplitClasses;
  FClasses.SetIntervalleClassement(0,Maxi);
  //bâti sur les CLASSES
  self.FClasses.DoCalculate;//met à jour
end;

destructor TITBVector.destroy;
begin
  RecepOIRPTR := Nil;
  inherited destroy;
end;

procedure TRecepOIR.SkrivClick(Sender: TObject);
begin
  inherited;
  LoadFromDatabase;
  LibellesVisibles (true);
end;

procedure TRecepOIR.VoirTexteClick(Sender: TObject);
begin
  ShowWpToolsEditor;
end;

procedure TrecepOIR.ShowWptoolsEditor;
var
  Actor:TITBVector;
  dm,i,j:Integer;
  Editeur:TEditeur;
  st : string;

begin
  inherited;
  if not self.GetDisponibiliteDonnees then
     begin
       showMessage('Grille imcomplète : Il faut charger vos données pour pouvoir les traiter.');
       exit;
     end;
  st := 'Espacement Semis '+ OIRTmp.IdentObj;
  Editeur := TEditeur (SendMessage(Application.MainForm.Handle,WM_SHOWEDITEUR,0,Longint(st)));
  Dm := (Ftableau.ColCount-1)*(Ftableau.RowCount-1);
  Actor := TITBVector.Create(Self,Dm);
  Try
    Actor.RecepOIRPTR := self;
    FTableau.CopyToCapsVector (Actor);
    Actor.SetIntervalleClassement (C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
    CalculSimpleResultsOf (Actor);
    Actor.RemplitClasses;
    Actor.FClasses.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
    Actor.FClasses.RecepOIRPtr := self;
    //bâti sur les CLASSES
    Actor.FClasses.GetITBResultsAsWPT (Editeur.WPRichText,True);

  finally
    Actor.Free;
  end;
end;

procedure TRecepOIR.ToolButton5Click(Sender: TObject);
var
 i,j:integer;
begin
  inherited;
  memo.Clear;
  for i:=0 to Gri.ColCount-1 do
   for j:=0 to Gri.RowCount-1 do
    Gri.Cells[i,j] := '';
end;

constructor TITBVector.Create(Owner: TObject; Dim: Integer);
begin
  inherited create(dim);
  if (Owner is TRecepOIR) then
     RecepOIRPtr := (Owner as TRecepOIR);
  if (Owner is TITBVector) then
     RecepOIRPtr := (Owner as TItbVector).RecepOIRPtr;
end;

procedure TRecepOIR.loadbrutbtnClick(Sender: TObject);
begin
  inherited;
  LoadFromDataBase;
end;

procedure TRecepOIR.NOClick(Sender: TObject);
begin
  inherited;
  SendMessage(application.mainForm.handle,WM_TODETFORM,WpdetruitRecepOIR,0);
end;

procedure TRecepOIR.ToolButton7Click(Sender: TObject);
begin
  linesmallreport;
end;

procedure TRecepOIR.GeneralSmallReport;
var
  actor:TITBVector;
  dm,i,j:Integer;

begin
  if not self.GetDisponibiliteDonnees then
     begin
       LoadFromDatabase; //charge données de la base
       LibellesVisibles (true);
       if not self.GetDisponibiliteDonnees then
          begin
            showMessage('Grille incomplète : Absence des données à traiter.');
            exit;
          end;
     end;

  Dm := (Ftableau.ColCount-1)*(Ftableau.RowCount-1);
  Actor := TITBVector.create(self,Dm);
  try
    Actor.RecepOIRPTR := Self;
    Ftableau.CopyToCapsVector(Actor);
    Actor.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
    CalculSimpleResultsOf(Actor);
    AfficheSimpleResultsOf(Actor);
    Actor.RemplitClasses;
    Actor.FClasses.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
    //bâti sur les CLASSES
    Actor.Fclasses.RecepOIRPTR := Actor.RecepOIRPTR;
    Actor.FClasses.GetITBResultsAsStringList (Memo,True);
    Actor.FillGridWithHitogramData (Gri);
  finally
    Actor.Free;
  end;
end;

procedure TRecepOIR.LineSmallreport;
var
  Actor:TitbVector;
  i:integer;

begin
  if not Assigned (FTableau) then exit;
  if not Self.GetDisponibiliteDonnees then
     begin
       LoadFromDatabase;
       LibellesVisibles (true);
       if not self.GetDisponibiliteDonnees then
          begin
            showMessage('Grille incomplète : Absence des données à traiter.');
            exit;
          end;
     end;

   Actor := TITBVector.Create (self,VIDE);
   try
     Actor.RecepOIRPTR := self;
     Actor.AttachMatrixCol(Ftableau,Gr.Col-Gr.FixedCols);
     Actor.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
     CalculSimpleResultsOf(Actor);
     AfficheSimpleResultsOf(Actor);
     Actor.RemplitClasses;
     Actor.FClasses.SetIntervalleClassement(C_DEFAULTMINVALUE,C_DEFAULTMAXVALUE);
     Actor.Fclasses.RecepOIRPTR := Actor.RecepOIRPTR;
     //bâti sur les CLASSES
     Actor.FClasses.GetITBResultsAsStringList(Memo,True);
     Actor.FillGridWithHitogramData(Gri);
     Actor.Detach;
   finally
     Actor.Free;
   end;
end;

procedure TRecepOIR.ImportBtnClick(Sender: TObject);
begin
  SendMessage (Gr.Handle,WM_CUT,0,0);
  FTableau.ReadFromGrid (Gr);
end;

procedure TRecepOIR.ToolButton2Click(Sender: TObject);
begin
  SendMessage(Application.MainForm.HAndle,WM_TODETFORM,wpDetruitRecepOIR,0);
end;

procedure TRecepOIR.ToolButton1Click(Sender: TObject);
begin
  if not question('Les données de la grille vont être stockées dans la base.'+#10+
   ' Si des données s''y trouvent déjà, elles seront écrasées. Continuer?') then exit;
  StoreGridToDatabase;
  LibellesVisibles (true);
  SendMessage (Application.MainForm.HAndle,WM_TODETFORM,wpDetruitRecepOIR,0);
end;


procedure TRecepOIR.ToolButton12Click(Sender: TObject);
begin
  SaveDataToText;
end;

procedure TRecepOIR.ToolButton3Click(Sender: TObject);
begin
  ChargeDataFromText;
end;

procedure TrecepOIR.SaveDataToText;
Begin
  if SaveDialog1.Execute then
     begin
       if trim (SaveDialog1.FileName)='' then exit;
       FTableau.readFromGrid (Gr);
       FTableau.WriteToFile (SaveDialog1.FileName);
     end;
end;

procedure TrecepOIR.ChargeDataFromText;
begin
  if OpenDialog1.Execute Then
     begin
       if trim (OpenDialog1.FileName)='' then exit;
       //FTableau.ReadFromFile (OpenDialog1.FileName); //Désactivé
       FTableau.ReadFromTextFile (OpenDialog1.FileName,chr(VK_TAB)); //Désactivé
       FTableau.WriteToGrid (gr,1);
     end;
  if (Gr.colcount-Gr.FixedCols) <> OIRTmp.NbRepetitions then
     begin //Met a jour le nb de répets
       OIRTmp.NbRepetitions := Gr.colcount-Gr.FixedCols;
       OIRTmp.Store;
    end;
end;

procedure TRecepOIR.C1Click(Sender: TObject);
begin
  Sendmessage(Self.handle,WM_DO,WpChangeEnDiff,0);
end;

procedure TRecepOIR.TrierLesDonnesDemanireCroissante1Click(Sender: TObject);
begin
  Sendmessage(Self.handle,WM_DO,WptriCroiss,0);
end;

procedure TRecepOIR.Trierlesdonnesdemaniredcroissante1Click(Sender: TObject);
begin
  Sendmessage(Self.handle,WM_DO,WpTriDeCroiss,0);
end;

procedure TRecepOIR.Eliminerlacolonnepointe1Click(Sender: TObject);
begin
  DelColClick(sender);
end;

procedure TRecepOIR.Rechargerlesdonnesdelabasedanslagrille1Click(Sender: TObject);
begin
  LoadFromdataBase;
end;

procedure TRecepOIR.ChargerDepuisUnFichierTexte1Click(Sender: TObject);
begin
  ChargeDataFromText;
end;

procedure TRecepOIR.Sauverdansunfichiertexte1Click(Sender: TObject);
begin
  SaveDataTotext;
end;

procedure TRecepOIR.Saisirmodifierouimporterdesdonnesdjclasses1Click(
  Sender: TObject);
begin
  showHistofen;
end;

procedure TRecepOIR.EditiondunrapportHECTORdanslafentreprincipale1Click(
  Sender: TObject);
begin
   ShowWpToolsEditor;
end;

procedure TRecepOIR.Chargerlesdonnesclassesdepuislabase1Click(
  Sender: TObject);
begin
   ChargeDonneesClassees;
end;

procedure TRecepOIR.Voirunrapportbrefsurlacolonnepointe1Click(
  Sender: TObject);
begin
   LineSmallReport;
end;

procedure TRecepOIR.Voirunrapportbrefsurlesdonnesditesdanslagrille1Click(
  Sender: TObject);
begin
   GeneralSmallReport;
end;

procedure TRecepOIR.Sauverlesdonnesclassesdanslabase1Click(
  Sender: TObject);
begin
  SauveDonneesClassees;
end;

procedure TITBVector.FillGridWithHitogramData(Gr: TstringGrid);
var
  i,j,ntt:integer;

begin
  if self.dim < 2 then exit;
  ntt:=getNt;
  if Assigned (Fclasses) then
     gr.RowCount := Fclasses.dim
   else
     gr.RowCount := dim;
  Gr.ColCount := 3;
  with gr do
  begin
    Cells[0,0]:='d (cm)';
    Cells[1,0]:='Freq';
    Cells[2,0]:='Pct';
    for i:=1 to rowCount-1 do
    begin
      cells[0,i]:=intTostr(i);
      Cells[1,i]:=ValeurForm(1,Cl[i]);
      cells[2,i]:=ValeurForm(1,Cl[i]/ntt*100);
    end;
  end;
end;

procedure TrecepOIR.Afficheparcellepanel;
begin

end;


end.
