unit UMainSEMOIR;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls, ExtCtrls, Grids, DBGrids, DBCtrls, ToolWin,
  dbgridsVert,umap, Buttons, JPSplitr, StdCtrls,
  Spin, Ctngrids, Db, DBTables,TeeProcs, TeEngine,
  UExpertEssaiSemoir,Dictios,IDDictios,
  UCapsule,UCapsGraph,UsaisieHist, Series, HeCtn, CtnHecOir50Lib,
  dbGridPlus,wptoolsinterface,Constantes,wpdefs,Uediteur;

type


  //vecteur très spécialisé et indissociable de l'application
  TITBVector=Class(TCapsVector)
               Private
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
                   Function  GetCl(i:Integer):Integer;
                   Function  GetPcl(i:Integer):Double;
                   Function  GetEffTot:Integer;
                   Procedure StoreDistrib;
                   procedure LoadDistrib;
                   Procedure RemplitClasses;
                   Function  GetNcentr(i:Integer):Integer;
                   function  GetCP3: Double;
                   Function  GetManques : Integer;
                   function  GetNbIntervalles: Integer;
                   Function  GetEffsupA(Dist:integer):integer;
                   Function  GetLongueurComptee:Double;
                   Function  getNT:Integer;
                   Function  GetLI:Double;
                   function  getPctCumul(LastCl:Integer):Double; //En %
                   Function  GetSPM:Double;  //Calcule
                   Function  GetSpMax:Double;//esp.Maxi OBSERVE
                   Property  NbClReport:Integer Read FRepNbCl Write FRepNbCl;//Nb de classes (inutile de modifier en principe)
               Public
                   Procedure DoAll;
                   Procedure DoCalculate;
                   Procedure GetStatsSpAsStringList(Strl:TstringList);Override;
                   Property  CL[i:Integer]:integer read getCl;//=>Effectif classe i
                   property  PCl[i:Integer]:Double Read getPcl;
                   property  Nt:Integer read getNT; //nb Total betteraves
                   Property  EffTot:integer Read getefftot;
                   Property  NCentr[i:Integer]:Integer Read GetNCentr; //effectif classe i recalée
                   Procedure GetITBResultsAsStringList(Strl:TStringList;WriteHist:Boolean);
                   Procedure GetITBresultsAsWPT(Editeur:TComponent;writehist:boolean);
             end;

  TMainFormSEMOIR = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    SaveDialog2: TSaveDialog;
    Panel2: TPanel;
    ToolBar1: TToolBar;
    OK: TToolButton;
    NO: TToolButton;
    Modify: TToolButton;
    ToolButton12: TToolButton;
    PageControl2: TPageControl;
    TabSheet4: TTabSheet;
    Panel7: TPanel;
    Navy: TDBNavigator;
    GrCaract: TDBControlGrid;
    TabSheet5: TTabSheet;
    Splitter1: TSplitter;
    ToolBar2: TToolBar;
    SaveBtn: TToolButton;
    LoadBtn: TToolButton;
    ImportBtn: TToolButton;
    ExportBtn: TToolButton;
    ToolButton2: TToolButton;
    DelCol: TToolButton;
    ToolButton6: TToolButton;
    Panel3: TPanel;
    Label1: TLabel;
    gr: TCtnStringGrid;
    Panel4: TPanel;
    Panel5: TPanel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    SpeedButton1: TSpeedButton;
    SpinEdit1: TSpinEdit;
    SpinEdit2: TSpinEdit;
    SpinEdit3: TSpinEdit;
    PageControl3: TPageControl;
    TabSheet2: TTabSheet;
    ToolBar3: TToolBar;
    ToolButton4: TToolButton;
    ToolButton1: TToolButton;
    ToolButton8: TToolButton;
    ToolButton3: TToolButton;
    ToolButton10: TToolButton;
    ToolButton11: TToolButton;
    ToolButton14: TToolButton;
    Memo1: TMemo;
    TabSheet6: TTabSheet;
    ToolBar7: TToolBar;
    ToolButton13: TToolButton;
    LOIR: TCtnObjectList;
    MOIR: TMasterCtnHECOIR50;
    OIR: TCtnHECOIR50;
    SetOIR: TCtnDataSet;
    SOIR: TDataSource;
    procedure LoadBtnClick(Sender: TObject);
    procedure SaveBtnClick(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure PlusClick(Sender: TObject);
    procedure ToolButton12Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure OKClick(Sender: TObject);
    procedure ModifyClick(Sender: TObject);
    procedure NOClick(Sender: TObject);
    procedure PageControl2Change(Sender: TObject);
    procedure ToolButton7Click(Sender: TObject);
    procedure ToolButton5Click(Sender: TObject);
    procedure ToolButton2Click(Sender: TObject);
    procedure DelColClick(Sender: TObject);
    procedure ToolButton8Click(Sender: TObject);
    procedure ToolButton3Click(Sender: TObject);
    procedure ToolButton4Click(Sender: TObject);
    procedure ToolButton10Click(Sender: TObject);
    procedure ToolButton11Click(Sender: TObject);
    procedure ToolButton18Click(Sender: TObject);
    procedure ToolButton9Click(Sender: TObject);
    procedure NavyBeforeAction(Sender: TObject;Button: TNavigateBtn);
    procedure grKeyDown(Sender: TObject; var Key: Word;Shift: TShiftState);
    procedure grKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure ImportBtnClick(Sender: TObject);
    procedure ExportBtnClick(Sender: TObject);
    procedure ToolButton6Click(Sender: TObject);
    procedure ToolButton13Click(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure ToolButton14Click(Sender: TObject);
  private
    { Déclarations privées }
    FTableau:TCaps2D;
    //fenêtres auxilliaires
    Num:Integer;
    ExpertEssaiSemoir: TExpertEssaiSemoir;
    SaisieHist: TSaisieHist;
    editeur : Tediteur;
    Procedure LibellesVisibles(Arg:BOOLEAN);
    Procedure SetLectureSeule(Value:Boolean);
    Procedure SimpleResultsOf(V:TcapsVector);
    Procedure WashGrid;
    Procedure WMDO(Var Msg:TMessage);Message WM_DO;
    function GetDisponibiliteDonnees:BOOLEAN;
    Procedure LOADFROMDATABASE;
    Procedure STOREGRIDTODATABASE;
 public
    { Déclarations publiques }

  end;


implementation

{$R *.DFM}


CONST

  C_DEFAULTMINVALUE=0;
  C_DEFAULTMAXVALUE:Integer=100;
  C_DEFAULTNBCLASSES:Integer =100;
  C_DEFAULTNBCLREPORT=60;
  C_EFFGROUPMOYMOB:Integer=3;//Moy. mobiles 3 par 3
  C_DEFAULTROWCOUNT=30;
  C_DEFAULTDISTSEMIS:Integer=15;
  SPMAX=50;//Espacement maximum observé

  ST_VALIDER='Les données de la grille écraseront irréversiblement celles de la base. Continuer?';
  ST_SUPPRESSRECORD='Effacement irréversible de l''enregistrement sélectionné. Continuer?';
  ST_SORTIE='Quitter cette application?';

Function Question(Const St:String):BOOLEAN;
Begin
   Result:=false;
   If messageDlg(st,MtConfirmation,[MbYes,MbNo],0)<>MrYes then exit;
   Result:=True;
End;


procedure TMainFormSEMOIR.LoadBtnClick(Sender: TObject);
begin
    If OpenDialog1.execute Then
    Begin
       If trim(OpenDialog1.FileName)='' then EXIT;
       FTableau.ReadFromFile(OpenDialog1.FileName);
       FTableau.WriteToGrid(gr);
    End;
    If (Gr.colcount-Gr.FixedCols)<>OIR.NbRepetitions
    then
    begin //Met a jour le nb de répets
       OIR.NbRepetitions:=Gr.colcount-Gr.FixedCols;
       OIR.Store;
    end;
end;

procedure TMainFormSEMOIR.SaveBtnClick(Sender: TObject);
begin
   If SaveDialog1.execute Then
   Begin
      If trim(SaveDialog1.FileName)='' then EXIT;
      FTableau.readFromGrid(Gr);
      FTableau.WriteToFile(SaveDialog1.FileName);
   End;
end;

procedure TMainFormSEMOIR.FormDestroy(Sender: TObject);
begin
   If assigned(Ftableau) then FTableau.Free;
end;



procedure TMainFormSEMOIR.PlusClick(Sender: TObject);
begin
  If not assigned(expertEssaiSemoir) then
  expertEssaiSemoir:=TexpertEssaiSemoir.create(self);
  expertEssaiSemoir.showModal;
  expertEssaiSemoir.free;
  expertEssaiSemoir:=nil;
  setLectureSeule(TRUE);
end;

procedure TMainFormSEMOIR.ToolButton12Click(Sender: TObject);
begin
   panel1.visible:=Not (panel1.visible);
end;

procedure TMainFormSEMOIR.SimpleResultsOf(V: TcapsVector);
Var
   st:TStringlist;
   i:integer;
begin
   if not assigned(v) then exit;
   St:=TstringList.Create;
   V.SetIntervalleClassement(SpinEdit2.Value,SpinEdit3.value);
   V.NbClasses:=SpinEdit1.Value;
   V.SkipAffichClasses:=True;//On saute l'affichage des classes simples
   V.GetStatsSpAsStringList(St);
   Memo1.lines.Add('    ');
   Memo1.Lines.Add('*******************************************');
   Memo1.lines.Add(Format('ESSAI : %s ',[OIR.IdentObj]));
   Memo1.Lines.Add('*******************************************');
     For i:=0 To St.Count-1 do
     Memo1.Lines.Add(St.strings[i]);
     st.clear;
     st.Free;
end;

procedure TMainFormSEMOIR.ToolButton1Click(Sender: TObject);
Var
  Actor:TitbVector;
  i:integer;
  Strl:TstringList;
begin
   IF Not assigned(FTableau) then exit;
   If not Self.GetDisponibiliteDonnees then
   Begin
       LOADFROMDATABASE;
       LibellesVisibles(TRUE);
        If not self.GetDisponibiliteDonnees then
        Begin
          showMessage('Grille vide : Absence des données à traiter.');
          exit;
        end;
   end;
   
   Strl:=TstringList.Create;
   actor:=TitbVector.Create(VIDE);
   actor.AttachMatrixCol(Ftableau,Gr.Col-Gr.FixedCols);
   Actor.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   SimpleResultsOf(Actor);
   actor.RemplitClasses;
   actor.FClasses.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   //bâti sur les CLASSES
   actor.FClasses.GetITBResultsAsStringList(Strl,True);
   Memo1.Lines.AddStrings(Strl);
   Actor.Detach;
   Actor.Free;
   Strl.free;
end;

procedure TMainFormSEMOIR.SpeedButton1Click(Sender: TObject);
var
 v:integer;
begin
    V:=GR.Col-Gr.FixedCols;
    SpinEdit1.Value:=C_DEFAULTNBCLASSES;
    SpinEdit2.Value:=C_DEFAULTMINVALUE;
    SpinEdit3.Value:=C_DEFAULTMAXVALUE;
end;

procedure TMainFormSEMOIR.SetLectureSeule(Value: Boolean);
begin //Value=true : pas de modifs
   Panel1.Enabled:=Not Value;
   Plus.Enabled:=NOT Value;
   Moins.Enabled:=Not Value;
   NO.Enabled:=Value;
   OK.Enabled:=Value;
   Navy.Enabled:=Not value;
   ExportBtn.enabled:=Value;
   GrCaract.readOnly:=Not Value;
   //detGrCarac.ReadOnly:=Not Value;
   Modify.Enabled:=Not Value;
end;

procedure TMainFormSEMOIR.OKClick(Sender: TObject);
begin
   If not question('Les données de la grille vont être stockées dans la base.'+#10+
   ' Si des données s''y trouvent déjà, elles seront écrasées. Continuer?') then exit;
   STOREGRIDTODATABASE;
   LibellesVisibles(True);
   SetLectureSeule(false);
end;

procedure TMainFormSEMOIR.ModifyClick(Sender: TObject);
begin
   LOADFROMDATABASE;
   LibellesVisibles(TRUE);
   setLectureSeule(TRUE);
end;

procedure TMainFormSEMOIR.NOClick(Sender: TObject);
begin
  SetLectureSeule(false);
end;

procedure TMainFormSEMOIR.PageControl2Change(Sender: TObject);
begin
   Case PageControl2.ActivePage.PageIndex OF
   0:Begin
         panel1.visible:=True;
         OIR.EnableControls;
     end;
   1:Begin
        OIR.DisableControls;
        panel1.visible:=false;
    end;
   End;//case of
    MOIR.STORE;
    SetLectureSeule(false);
    If OIR.NbRepetitions=0 then exit;
    Gr.colcount:=gr.FixedCols+OIR.NbRepetitions;
    Gr.RowCount:=gr.fixedrows+C_DEFAULTROWCOUNT;
    Gr.FixedCols:=1;
    washGrid;
   //LoadFromDataBase;
end;

procedure TMainFormSEMOIR.WMDO(var Msg: TMessage);
Var
  ColDeb,ColFin:Integer;
  Actor:TCapsVector;
  helper:TCapsVector;//Opérations destructrices
  i,j:integer;
  De:TcapsDessinateur;
  Ch:TspecialCHART;
begin

   (* Choix du nb de colonnes impliquées *)
   IF MsG.Lparam=LpUne then
   Begin
     colDeb:=Gr.Col-gr.FixedCols;
     ColFin:=Gr.Col-Gr.FixedCols; //Prend la Colonne sélectionnée sur Gr
   End else
   begin
     ColDeb:=0;
     ColFin:=FTableau.ColCount-1;
   end;
   (* Le vecteur n'instancie pas son tableau interne *)
   Actor:=TCapsVector.Create(Vide);
   Case Msg.Wparam OF
   WpChangeEnDiff  : For i:=ColDeb To Colfin Do
                     Begin
                        Ftableau.Sort(i,True,True);
                        Actor.AttachMatrixCol(FTableau,i);
                        Actor.TransformeEnDiff;
                     end;
   WpChangeEnMoyMob : Begin
                      Helper:=TCapsVector.Create(VIDE);
                      For i:=ColDeb To Colfin Do
                        Begin
                           Actor.AttachMatrixCol(Ftableau,i);
                           Actor.GetMoyMobiles(Helper,C_EFFGROUPMOYMOB);
                           Helper.InSertAt(0,1);
                           Helper.InsertAt(Helper.Dim,1);
                           Actor.Detach;
                           for j:=0 TO FTableau.RowCount-1 Do
                           Ftableau.cells[i,j]:=Helper.V[j];
                        end;
                         Helper.Free;
                         Helper:=Nil;
                      end;
   WpChangeEnDCR : For i:=ColDeb To Colfin Do
                   Begin
                      Actor.AttachMatrixCol(Ftableau,i);
                      Actor.TransformeEnVCR;
                   end;
   WpTriCroiss  :  For i:=ColDeb To Colfin Do
                   Begin
                      Actor.AttachMatrixCol(Ftableau,i);
                      Actor.Sort(True);
                   end;
   WpTriDeCroiss  :  For i:=ColDeb To Colfin Do
                     Begin
                        Actor.AttachMatrixCol(Ftableau,i);
                        Actor.Sort(False);
                     end;

   (* Partie ccernant l'affichage Mémo *)
   WpDoMemo       :  For i:=ColDeb To Colfin Do
                     Begin
                        Actor.AttachMatrixCol(Ftableau,i);
                        SimpleResultsOf(Actor);
                     end;

   (*  Affichage XYgraph  *)
    WpDoXY        :  Begin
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
                     End;

    WpChargeMOIR   : Begin
                        MOIR.IdentOBJ:=String(Msg.Lparam);
                        MOIR.load;
                     end;

    WpStoreMOIR     : Begin
                         MOIR.IdentOBJ:=String(Msg.Lparam);
                         MOIR.STORE;
                     end;

    WpDochart      : begin
                        Ch:=TspecialCHART.create(Chart);
                        IF Msg.Lparam=LpTout then
                        FTableau.CopyToCapsVector(Actor) Else
                        Actor.AttachMatrixCol(FTableau,ColDeb);
                        actor.SetIntervalleClassement(0,C_DEFAULTNBCLREPORT);
                        Actor.NbClasses:=C_DEFAULTNBCLREPORT;
                        Ch.DrawClasses(Actor);
                        Ch.Free;
                        Ch:=Nil;
                     end;
        end;//case of
    Actor.Detach;
    Actor.Free;
    actor:=NIL;
    Ftableau.WriteToGrid(Gr);//affiche la transform
end;



procedure TMainFormSEMOIR.ToolButton7Click(Sender: TObject);
begin
   Graphe.clearall;
end;

procedure TMainFormSEMOIR.ToolButton5Click(Sender: TObject);
begin
  If MessageDlg('Sortir de l''application?',MtConfirmation,[MbYes,MbNo],0)=mryes then
  Application.terminate;
end;

procedure TMainFormSEMOIR.ToolButton2Click(Sender: TObject);
begin
   SendMessage(gr.handle,WM_PASTE,0,0);
   Ftableau.Readfromgrid(Gr);
end;

procedure TMainFormSEMOIR.LibellesVisibles(Arg: BOOLEAN);
var
  i,j:integer;
begin
  If arg then
  Begin
    Gr.Cells[0,0]:='NUM';
    For i:=1 to Gr.ColCount-1 DO
    Gr.Cells[i,0]:='Rép.'+IntTostr(i);
     For i:=1 to Gr.RowCount-1 DO
     Gr.Cells[0,i]:='Trt.'+IntTostr(i);
  end
  else
  begin
     For i:=0 to Gr.ColCount-1 DO
     Gr.Cells[i,0]:='';
     For i:=0 to Gr.RowCount-1 DO
     Gr.Cells[0,i]:='';
  end;
end;

procedure TMainFormSEMOIR.DelColClick(Sender: TObject);
begin
   ShowMessage('La colonne pointée va être effacée en mémoire vive.'+#10+
   'La base reste inchangée : faire "charger" pour remettre le tableau initial.');
   Ftableau.deleteColsAt((Gr.col-Gr.fixedcols),1);
   Ftableau.writeTogrid(Gr);
end;

procedure TMainFormSEMOIR.ToolButton8Click(Sender: TObject);
var
  actor:TITBVector;
  dm,i,j:Integer;
  strl:TStringList;
begin

   If not self.GetDisponibiliteDonnees then
   Begin
        LOADFROMDATABASE; //charge données de la base
        LibellesVisibles(TRUE);
        If not self.GetDisponibiliteDonnees then
        Begin
          showMessage('Grille vide : Absence des données à traiter.');
          exit;
        end;
   End;

   If (spinEdit1.Value*SpinEdit3.Value<=0) then
   Begin
      SpinEdit1.Value:=C_DEFAULTNBCLASSES;
      SpinEdit3.Value:=C_DEFAULTNBCLASSES;
   end;
   strl:=TStringList.Create;
   Dm:=(Ftableau.ColCount-1)*(Ftableau.RowCount-1);
   Actor:=TITBVector.create(Dm);
   Ftableau.CopyToCapsVector(Actor);
   Actor.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   SimpleResultsOf(Actor);
   actor.RemplitClasses;
   actor.FClasses.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   //bâti sur les CLASSES
   actor.FClasses.GetITBResultsAsStringList(Strl,True);
   Memo1.Lines.AddStrings(Strl);  //Affichage Instantané
   Actor.Free;
   Actor:=Nil;
   strl.free;
   Strl:=nil;

end;

{  Vecteur spécialisé ITB Mécanisation }
{ TITBVector }



procedure TITBVector.GetStatsSpAsStringList(Strl: TstringList);
begin
  Inherited GetStatsSpAsStringList(Strl);
end;



procedure TMainFormSEMOIR.ToolButton3Click(Sender: TObject);
var
  actor:TITBVector;
  dm,i,j:Integer;
begin
   If Not Self.GetDisponibiliteDonnees then exit;
   If not Question('Stocker les données CLASSEES dans la base des résultats HECTOR?') then exit;
   //Copie les data selecteds ds actor
   Actor:=TITBVector.create(1);
     Ftableau.CopyToCapsVector(Actor);
   Actor.SetIntervalleClassement(SpinEdit2.Value,SpinEdit3.value);
   Actor.NbClasses:=SpinEdit1.Value;
   Actor.RemplitClasses;// =>Remplit le vect. auxilliaire FClasses du ITBvector
   TRY
   Actor.StoreDistrib;
   Actor.Free;
   Actor:=Nil;
   ShoWMessage('Données classées enregistrées dans la base.');
   EXCEPT
    ShowMessage('Echec : Histogramme non stocké dans la base.');
   End;
end;

procedure TITBVector.RemplitClasses;
begin
  If not Assigned (FClasses) then FClasses:=TITBVector.Create(1);
  Self.GetHistogramme(Self.FClasses);
  FClasses.NbClasses:=self.NbClasses;
end;

procedure TITBVector.Storedistrib;
var
  i:Integer;
  Strl:TStringList;
  aux:TCustCtnHecoir50;
begin
   if nbClasses<=0 then exit;
   if Not i in [0..NbClasses] then Exit;
   If not Assigned (FClasses) then
   Begin
       FClasses:=TITBVector.Create(1);
       Self.GetHistogramme(Self.FClasses);
   End;
   If self.FClasses.dim<10 then
   begin
     showMessage('Erreur : données incomplètes.');
     exit;
   End;
    Strl:=TStringlist.Create;
    aux:=(MainFormSemoir.MOIR.ObjectItems[MAinformSemoir.SetOIR.RecNO-1] as TCustCtnHecoir50);
    FClasses.WriteToStringList(Strl);
    Aux.HISTOGRAMME.lines:=Strl;
    Aux.DistSemis:=FClasses.GetSPM;
    MainFormsemoir.MOIR.ObjectItems[MainFormsemoir.SetOIR.RecNO-1].Modified:=TRUE;
    MainFormSemoir.MOIR.STORE;
    aux:=Nil;
    strl.Free;
end;


procedure TITBVector.LoadDistrib;
begin
    FeffTot:=-1;

    If not Assigned (FClasses) then
    FClasses:=TITBVector.Create(1);
  //  FClasses.ReadFromBlobField(OIR,CS_DATAS);
end;

procedure TMainFormSEMOIR.ToolButton4Click(Sender: TObject);
begin
  Memo1.Clear;
end;

procedure TMainFormSEMOIR.WashGrid;
var
 i,j:integer;
begin
    Ftableau.Readfromgrid(Gr);
    For i:=0 TO Gr.ColCount-1 DO
    For j:=0 TO Gr.RowCount-1 DO
    Gr.Cells[i,j]:='';
end;

function TITBVector.GetCl(i: Integer): Integer;
begin
   result:=0;
   if nbClasses<=0 then exit;
   if Not i in [0..NbClasses] then Exit;
   If not Assigned (FClasses) then
   Begin
      Result:=trunc(V[i]);
      exit;
   End;
   Result:=TRUNC(FClasses.V[i]);
end;

procedure TMainFormSEMOIR.ToolButton10Click(Sender: TObject);
var
  actv:TItbVector;
  i:integer;
  Strl:TstringList;
begin
   Strl:=OIR.HISTOGRAMME.Lines;//lit dans l'objet
   Actv:=TItbVector.create(Vide);
   Actv.ReadFromStringList(Strl); //Transfère ds le vecteur
   If actv.Dim<1 Then //si dim=0 on a un vecteur vide
   Begin
      ShowMessage('Action impossible : Pas de Donées classées enregistrées actuellement...');
      Actv.Free;
      Actv:=Nil;
      Strl:=Nil;
      EXIT;
   End;
   ActV.SetIntervalleClassement(0,actv.dim+1); //On classe tous les cm de toutes façons
   actv.NbClasses:=Actv.Dim;
   actv.GetITBResultsAsStringList(Strl,TRUE);//Met les résultats ds une liste
   Memo1.Lines.AddStrings(Strl);
   Actv.Free;
   Actv:=Nil;
   Strl:=Nil;
end;



function TITBVector.GetEffTot: Integer;
var
 i,aux:integer;
begin
   aux:=0;
   If not Assigned (FClasses) Then
   Begin
     for i:=0 TO Dim DO aux:=Aux+i*Cl[i];
     result:=aux;
   End
     Else Result:=Round(Somme);
end;

function TITBVector.GetPcl(i:integer): Double;
begin
    Result:=0;
    If effTot<=0 then exit;
    result:=100*Cl[i]/EffTot;
end;

//dst=Dist semis théor. SPM=esp moy pl. norm. placée Function TITBVector.getSPM:Double;
Function  TITBVector.GetSPM:Double;
var
 i:integer;
 cli:integer;
begin
  F_Ds:=15;
  F_SPM:=0;
  Repeat
      F_Dxf:=0;
      F_Freq:=0;
      F_Cartyp:=0;
      F_D2XF:=0;
      IF F_SPM>0 Then F_DS:=F_SPM ELSE F_DS:=15;
      For i:=(trunc(F_DS/2)+1) TO trunc(F_DS*3/2) do  //Douteux For i:=(trunc(F_DS/2)+1) TO trunc(F_DS*3/2)
      begin
          Cli:=Cl[i];//effectif de la i+1 eme classe...
          F_Freq:=F_Freq+Cli;
          F_dxf:=F_dxf+(i*Cli);
          F_d2xf:=F_D2Xf+i*i*Cli;
      end;
      IF F_Freq<>0 then
      F_Spm:=F_dxf/F_freq;
  Until (TRUNC(F_SPM*100)=TRUNC(F_ds*100));
  IF F_Freq<>0 then
  F_Cartyp:=SQRT(1/F_Freq*(F_D2XF-SQR(F_DXF)/F_FReq));
  result:=F_Spm;
end;

//Fonctions nécessitant d'abord un appel a GetSPM pour mise à jour paramètres
//pour avoir les N[i]=Nb de pltes ds les classes centrées sur val. espact.
function TITBVector.GetSpMax: Double;
var
  i:integer;
begin
  IF assigned(FClasses) then
  Result:=self.Maxi //+Grosse valeur d'espacement databrutes
  else
    For i:=0 TO dim DO
     IF V[i]<>0 Then result:=i;
     F_SPMax:=result;

end;


//faire avant un appel à GetSPM pour mettre les params à jour
function TITBVector.GetNcentr(i: Integer): Integer;
var
  j,m,p:integer;
  k:integer;
  aux:integer;
begin
    Result:=0;
    If F_SPM=0 then
    Begin
      showmessage('Erreur : Espacement moyen nul.');
      exit;
    End;
    Aux:=0;
    k:=trunc((F_SPMAX-0.5*F_SPM)/F_SPM);

    If i=0 then
    Begin
       For j:=0 To Trunc(F_SPM/2) DO aux:=Aux+Cl[j];
       Result:=Aux;
       exit;
    end;
      
    If (i=k+1) then
    Begin
      aux:=0;
      m:=Trunc(F_Spm*(2*i-1)/2+1);    //i:=Trunc(F_SPM*(2*(Trunc(SPMAX/SPM))-1)/2+1); 
      p:=trunc(F_SPMAX);
      For j:=m to p do aux:=aux+Cl[j];
      result:=aux;
      exit;
    End;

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
   If F_sPm=0 then
   begin
       showmessage('Erreur : Espacement moyen nul.');
       exit;
   end;
   F_SPMAX:=GetSPMAX;
   m:=Trunc(F_SPmax/F_SPM);
   aux:=0;
   For i:=0 to m do aux:=Aux+NCentr[i];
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
  Begin
     Showmessage('Erreur : Effectif total à Zéro.');
     halt;
  END;
  For i:=0 to LastCl DO aux:=aux+Cl[i];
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
  For i:=m to p do
  IF Cl[i]<>0 then
  Aux:=Aux+(i*Cl[i]-trunc((F_SPM+0.5)*3.5));
  result:=AUX;
end;

function TITBVector.GetCP3: Double;
var
  i,j,m,p:integer;
  aux:double;
begin
    result:=0;
    If F_SPM=0 then exit;
    m:=1;
    p:=Round(GetSpMax/F_SPM);
    aux:=0.0;
    For i:=m to p do
    Begin   //Douteux et pas vérifié
       j:=Trunc(i*F_SPM+0.5)-1;
       Aux:=Aux+(Cl[j]+Cl[j+1]+Cl[j+2]);
    end;
    result:=100*AUX/GetNT;
end;

function TITBVector.GetLongueurComptee: Double;
var
  aux:double;
  i:integer;
begin
  If not (assigned(FClasses)) then
  Begin
     aux:=0;
     For i:=0 TO dim DO
     Aux:=Aux+i*V[i];
     Result:=Aux;
  End
     else Result:=Somme;
end;

function TITBVector.GetEffsupA(Dist: integer): integer;
var
  i:Integer;
  aux:integer;
begin
  aux:=0;
   For i:=Dist to NbClasses DO aux:=Aux+Cl[i];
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
   For i:=0 TO k DO
   aux:=Aux+(i-1)*NCentr[i];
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
   For i:=0 TO k DO
   aux:=Aux+(i)*NCentr[i];
   result:=aux;
end;

procedure TMainFormSEMOIR.ToolButton11Click(Sender: TObject);
var
  vc:TItbVector;
  Strl:TStringList;
begin
  SaisieHist:=TSaisieHist.Create(Self);
  SaisieHist.Auxilliaire:=TCapsVector.create(vide);
  Strl:=OIR.HISTOGRAMME.Lines;
  SaisieHist.OirPtr:=OIR;
  SaisieHist.auxilliaire.ReadFromStringList(strl) ;
  strl:=Nil;
  SaisieHist.ShowModal;
  If SaisieHist.ModalResult=MrOK then
  Begin
    Vc:=TITBVector.Create(Vide);
    VC.CopyContentfrom(SaisieHist.Auxilliaire);
    VC.NbClasses:=VC.Dim;
    VC.setIntervalleClassement(0,VC.Dim+1);
    strl:=TstringList.Create;
    VC.WriteToStringList(Strl);
    OIR.Histogramme.Lines:=STrl;
    OIR.STORE;
    if assigned(Vc) then Vc.Free;
    VC:=Nil;
  end;
   if assigned (Strl) then strl.Free;
  Strl:=nil;
  SaisieHist.Free;
  SaisieHist:=NIL;
end;



function TMainFormSEMOIR.GetDisponibiliteDonnees: BOOLEAN;
var
  i,j:integer;
  err:integer;
  d,S:double;
begin
   S:=0;
   Result:=False;
   For i:=Gr.FixedCols To Gr.ColCount-Gr.FixedCols-1 DO
     For j:=Gr.fiXedRows To gr.RowCount-Gr.FixedRows-1 DO
     Begin
       Val(Gr.Cells[i,j],d,Err);
       If err<>0 then Exit;
       S:=s+d;
     end;
     If s=0 then Exit;
     result:=true;
end;


procedure TMainFormSEMOIR.ToolButton18Click(Sender: TObject);
begin
  chart.FreeAllSeries;
end;

procedure TMainFormSEMOIR.ToolButton9Click(Sender: TObject);
begin
   Chart.Print;
end;

procedure TMainFormSEMOIR.NavyBeforeAction(Sender: TObject;
  Button: TNavigateBtn);
begin
    case Button of
    
     Nbdelete : begin
                    try
                  TDBNavigator(sender).Datasource.Dataset.Delete;
                    except
                    end;
                    abort;
                end;
     NbInsert :
      begin
        try
          TDBNavigator(sender).Datasource.Dataset.Append;
          OIR.DateSemis:=NOW;
          OIR.DateComptage:=NOW;
        except
           Abort;
        end;
     end;
  end;
end;

procedure TMainFormSEMOIR.LOADFROMDATABASE;
var
  Aux:TCustCtnHecoir50 ;
begin
  TRY
   aux:=(MOIR.ObjectItems[SetOIR.RecNO-1] as TCustCtnHecoir50);
   FTableau.ReadFromStringList(aux.DONNEES.Lines);
   Ftableau.WriteToGrid(Gr);
  Except
    ShowMessage('Pas de données brutes actuellement.');
  End;
   aux:=nil;
end;

procedure TMainFormSEMOIR.STOREGRIDTODATABASE;
var
  Aux:TCustCtnHecoir50 ;
  Strl:TstringList;
begin
    Strl:=TStringlist.Create;
    aux:=(MOIR.ObjectItems[SetOIR.RecNO-1] as TCustCtnHecoir50);
    FTableau.WriteToStringList(Strl);
    Aux.Donnees.Assign(Strl);
    MOIR.ObjectItems[SetOIR.RecNO-1].Modified:=TRUE;
    MOIR.STORE;
    aux:=Nil;
    strl.Free;
end;

procedure TMainFormSEMOIR.grKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var
    a,b:integer;
begin
 
end;

procedure TMainFormSEMOIR.grKeyUp(Sender: TObject; var Key: Word;
  Shift: TShiftState);
  var
    a,b:double;
begin
  Application.ProcessMessages;
  IF Key in [38..40] Then
  begin
      TRY
       a:=strTofloat(Gr.Cells[Gr.col,Gr.Row-1]);
       b:=strTofloat(Gr.Cells[Gr.col,Gr.Row-2]);
       If a-b<0 then Beep;
      except
      end;
  end;
end;

//***********************************************************************
//                    Affichage et rapport résultats
//***********************************************************************
procedure TITBVector.GetITBResultsAsStringList(Strl:TStringList;WriteHist:Boolean);
var
  i,j,ntt:integer;
  mxTxtLg:integer;
  diff:integer;
  lglist:Integer;
  Mb:TCtnHecOIR50;
  NPI:Integer;
  NDB:Integer;
  NI:Integer;
  NMQ:Integer;

  Function Getst(n:integer):string;
  const
   s='*';
  var
   r:string;
   i,at:integer;
   pct:Double;
  begin
     r:='';
     Pct:=(Cl[n]/F_NT*100);
     at:=Round(Pct);
     //r:=r+MyFloatTostr(pct)+'% : ';
     if Pct>0 then
     BEGIN
        If Pct<1 Then r:=r+s
        else for i:=0 TO 2*at Do r:=r+s;
     End;
     result:=r;
  end;

begin

    If not assigned(Strl) then exit;
    Mb:=MainFormSemoir.OIR;
    Strl.Clear;
    Strl.Add('Fiche : ');
    Strl.add('ESSAI : '+Mb.IdentObj);
    Strl.Add('Type Semoir        : ');
    IF mb.IDSemoir<>0 THEN
    strl.Add('Semoir             : '+Dictionnaires.IdToLibelle(Iddic[DiDicOutilsSemis],mb.IDSemoir));
    Strl.Add('Option semoir      : '+mb.OptionSemoir);
    Strl.Add('Vitesse            : '+FloatTostr(mb.Vitesse));
    Strl.Add('Semence            : '+mb.Semence);
    Strl.Add('Disatance Semis    : '+FloatTOSTR(mb.DistSemis));
    strl.Add('Date De Semis      : '+FormatDateTime('dd/mm/yy',mb.DateSemis));
    strl.Add('Date De Comtage    : '+FormatDateTime('dd/mm/yy',mb.DateComptage));

     Strl.Add(' ');
     lgList:=Strl.Count; //Nb de lignes existantes
     F_SPM:=GetSPM;
     F_SPMAX:=GetSpMax;
     ntt:=GetNt;
     F_NT:=Ntt;
    IF WriteHist THEN
    Begin
        strl.Add(' HISTOGRAMME DES FREQUENCES D''ESPACEMENTS');
        Strl.Add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
        Strl.Add(' ');
        lgList:=Strl.Count; //Nb de lignes existantes
       IF Self.NbClReport<=0 Then self.NbClReport:=C_DEFAULTNBCLREPORT;
       For i:=0 TO NbClReport DO
       begin
          strl.add(IntTostr(i))
       end;

       mxTxtLg:=-1;
       For i:=0 TO NbClReport-1 DO
       begin
           If Length(strl.Strings[i+lglist])>=mxTxtLg then mxTxtLg:=Length(strl.Strings[i+lglist]);
       end;
       For i:=0 TO NbClReport-1 DO
       begin//Ajuste la taille
           Diff:=MxtxtLg-Length(strl.Strings[i+lglist]);
           IF diff>0 Then
           For j:=0 To Diff do strl.Strings[i+lglist]:=strl.Strings[i+lglist]+' ';
       end;
        For i:=0 TO NbClReport-1 DO
       begin
       //pct de classe
           strl.Strings[i+lglist]:=strl.Strings[i+lglist]+' : '+IntTostr(Cl[i]);
       end;
       //
       mxTxtLg:=-1;
       For i:=0 TO NbClReport-1 DO
       begin
           If Length(strl.Strings[i+lglist])>=mxTxtLg then mxTxtLg:=Length(strl.Strings[i+lglist]);
       end;
        For i:=0 TO NbClReport-1 DO
       begin//Ajuste la taille
           Diff:=MxtxtLg-Length(strl.Strings[i+lglist]);
           IF diff>0 Then
           For j:=0 To Diff do strl.Strings[i+lglist]:=strl.Strings[i+lglist]+' ';
       end;
       For i:=0 TO NbClReport-1 DO
       begin
       //pct de classe
           strl.Strings[i+lglist]:=strl.Strings[i+lglist]+' : '+MyFloatToStr(Cl[i]/F_NT*100)+'%';
       end;
        mxTxtLg:=-1;
       For i:=0 TO NbClReport-1 DO
       begin
           If Length(strl.Strings[i+lglist])>mxTxtLg then mxTxtLg:=Length(strl.Strings[i+lglist]);
       end;
        For i:=0 TO NbClReport-1 DO
       begin//Ajuste la taille
           Diff:=MxtxtLg-Length(strl.Strings[i+lglist]);
           IF diff<>0 Then
           For j:=0 To Diff do strl.Strings[i+lglist]:=strl.Strings[i+lglist]+' ';
       end;
       For i:=0 TO NbClReport-1 DO
       begin//Ajuste la taille
       //centre de classe
           strl.Strings[i+lglist]:=strl.Strings[i+lglist]+': '+GetSt(i);
       end;
         Strl.Add(' ');
       //  strl.Add('Pas : '+MyfloatTostr(pas));
   End;
   //Résultats calculs complexes ITB Service Mécanisation

   Strl.add('Résultats ITB-Standard.');
   Strl.add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
   Strl.add(' Espacement >50 : '+IntToStr(GetEffsupA(50))+'  '+myFloatToStr(100*GetEffsupA(50)/NTT)+'%');
   strl.Add(' Espacement >1m : '+IntToStr(GetEffsupA(100))+'  '+myFloatToStr(100*GetEffsupA(100)/NTT)+'%');
   strl.Add(' Doubles Contigüs       : '+IntTostr(Cl[0])+ ' Soit '+MyFloatToStr(Cl[0]/ntt*100)+'%');
   strl.Add(' Plantes de 0 à 3 Cm    : '+MyFloatToStr(getPctCumul(3))+'%');
   strl.Add(' Plantes de 0 à 6 Cm    : '+MyFloatToStr(getPctCumul(6))+'%');
   Strl.Add(' Longueur Comptee       : '+MyFloatToStr(GetLongueurComptee));
   strl.Add(' Population Sur 10 m    : '+MyFloatToStr(1000*NTT/GetLonGueurComptee));
   strl.Add(' Germination théorique  : '+MyFloatTostr(100*NCentr[1]/Ntt)+'%');
   Strl.Add(' Nombre de Doubles      : '+MyFloatTostr(NCentr[0]));
   strl.Add(' Coeficient de Précision: '+MyFloatTostr(GetCp3));
   strl.Add(' ');
   strl.Add(' N(0) : '+MyFloatToStr(NCentr[0]));
   strl.Add(' N(1) : '+MyFloatToStr(NCentr[1]));
   strl.Add(' N(2) : '+MyFloatToStr(NCentr[2]));
   strl.Add(' N(3) : '+MyFloatToStr(NCentr[3]));
   strl.Add(' N(4) : '+MyFloatToStr(NCentr[4]));
   strl.Add(' N(5) : '+MyFloatToStr(NCentr[5]));
   strl.Add(' ');
   Strl.Add('Résultats d''après la norme NFU-24-311');
   Strl.Add('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
   Strl.Add(' Nombre total de plantes      : '+MyFloatTostr(Ntt));
   NDB:=Ncentr[0];
   Strl.Add(' Nombre de doubles NFU        : '+MyFloatTostr(NDB));
   NPI:=Ntt-2*Ncentr[0];
   Strl.Add(' Nombre de plantes Isolées    : '+MyFloatToStr(NPI));
   NMQ:=GetManques;
   Strl.Add(' Nombre de manques            : '+MyFloatTostr(NMQ));
   NI:=GetNbIntervalles;
   Strl.Add(' Nombre d''intervalles        : '+MyFloatTostr(NI));
   strl.Add(' Espact pltes norm plac       : '+MyFloatTostr(F_SPM));
   Strl.add(' Espact maximal observé       : '+MyFloatTostr(F_SPMAX));
   IF NI<>0 THEN
   Begin
     Strl.Add(' Indice de Levée            : '+MyFloatTostr(NPI/NI*100));
     strl.Add(' Indice de Doubles          : '+MyFloatTostr(Trunc(NDB)/NI*1000));
     Strl.Add(' Indice de Manques          : '+MyfloatTostr(NMQ/NI*100));
   end Else Exit;
   strl.Add('  Ecart-Type Calculé           : '+MYFloatToStr(F_Cartyp));
   Strl.Add('  Coefficient de variation     : '+MyFloatTostr(100*F_Cartyp/F_SPM));
   Strl.Add('  LI    : '+MyFloatTostr(GetLI));
   Strl.Add('  LI%   : '+MyFloatTostr(GetLI/GetLongueurComptee*100));
   Strl.Add(' -FIN- Fait le : '+FormatDateTime('dd/mm/yyyy',Now));
end;

procedure TITBVector.GetITBresultsAsWPT(Editeur: TComponent;writehist:boolean);
var
  i,j,ntt   : integer;
  mxTxtLg   : integer;
  diff      : integer;
  lglist    : Integer;
  Mb        : TCtnHecOIR50;
  NPI       : Integer;
  NDB       : Integer;
  NI        : Integer;
  NMQ       : Integer;
  TableAff  : TAfficheur;
  HLigne    : String;
  //
  Tabulation : TTabCollection;


  Function Getst(n:integer):string;
  const
   s='*';
  var
   r:string;
   i,at:integer;
   pct:Double;
  begin
     r:='';
     Pct:=(Cl[n]/F_NT*100);
     at:=Round(Pct);
     //r:=r+MyFloatTostr(pct)+'% : ';
     if Pct>0 then
     BEGIN
        If Pct<1 Then r:=r+s
        else for i:=0 TO 2*at Do r:=r+s;
     End;
     result:=r;
  end;

begin

    TableAff := TAfficheur.Create(Application.MainForm); //Provis
    If not assigned(TableAff) then exit;
    Tabulation := TTabCollection.create;
    TableAff.ecritBordure(80);
     with Tabulation do
    begin
      InsertTab (4,TkLeft);
    //  InsertTab (9,TkLeft);
     // InsertTab (13,TkLeft);
     // InsertTab (14.5,TkLeft);
    end;

    // TableAff.ClearTabulation;
    {***}
    Mb:=MainFormSemoir.OIR;
    with TableAFF DO
    Begin
          {Part I : description }
          EcritTabulation (Tabulation);
          Ecrit('Fiche '+TAB+': ');
          Ecrit('ESSAI '+TAB+': '+Mb.IdentObj);
          IF mb.IDSemoir<>0 THEN
          Ecrit('Semoir'+TAB+': '+Dictionnaires.IdToLibelle(Iddic[DiDicOutilsSemis],mb.IDSemoir));
          Ecrit('Option semoir'+TAB+': '+mb.OptionSemoir);
          Ecrit('Vitesse'+TAB+': '+FloatTostr(mb.Vitesse));
          Ecrit('Semence'+TAB+': '+mb.Semence);
          Ecrit('Disatance Semis'+TAB+': '+FloatTOSTR(mb.DistSemis));
          Ecrit('Date De Semis'+TAB+': '+FormatDateTime('dd/mm/yy',mb.DateSemis));
          Ecrit('Date De Comtage'+TAB+': '+FormatDateTime('dd/mm/yy',mb.DateComptage));
          Ecrit(' ');
           F_SPM:=GetSPM;
           F_SPMAX:=GetSpMax;
           ntt:=GetNt;
           F_NT:=Ntt;

          { Part II : Histogramme des fréquences d'espacement }
          
          IF WriteHist THEN
          Begin
              Ecrit(' HISTOGRAMME DES FREQUENCES D''ESPACEMENTS');
              Ecrit('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
              sautLigne;

              IF Self.NbClReport<=0 Then self.NbClReport:=C_DEFAULTNBCLREPORT;
              HLigne:='';
              {*peut aussi se mettre au début "part II" *}
              TableAff.ClearTabulation;
              ClearTabulation;
               with Tabulation do
               begin
                   InsertTab (1,TkLeft);
                   InsertTab (2,TkLeft);
                   InsertTab (3.5,TkLeft);
                  // InsertTab (14.5,TkLeft);
               end;
               EcritTabulation(tabulation);
              {**}

              For i:=0 TO NbClReport-1 DO
              begin //N° TAB : Eff TAB : %Cl TAB : =======
                 HLigne:=IntTostr(i)+TAB;
                 HLigne:=HLigne+' : '+IntTostr(Cl[i])+TAB;
                 Hligne:=Hligne+' : '+MyFloatToStr(Cl[i]/F_NT*100)+'%'+TAB;
                 Hligne:=Hligne+' ¦ '+GetSt(i);
                 Ecrit(HLigne);
             end;
             Ecrit(' ');
         End;

         { édition calculs ITB Service Mécanisation }

         Ecrit('Résultats  des  calculs');
         Ecrit('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
         Ecrit(' Espacement >50'+TAB+' : '+IntToStr(GetEffsupA(50))+'  '+myFloatToStr(100*GetEffsupA(50)/NTT)+'%');
         Ecrit(' Espacement >1m'+TAB+' : '+IntToStr(GetEffsupA(100))+'  '+myFloatToStr(100*GetEffsupA(100)/NTT)+'%');
         Ecrit(' Doubles contigüs'+TAB+' : '+IntTostr(Cl[0])+ ' Soit '+MyFloatToStr(Cl[0]/ntt*100)+'%');
         Ecrit(' Plantes de 0 à 3 cm'+TAB+' : '+MyFloatToStr(getPctCumul(3))+'%');
         Ecrit(' Plantes de 0 à 6 cm'+TAB+' : '+MyFloatToStr(getPctCumul(6))+'%');
         Ecrit(' Longueur comptée'+TAB+' : '+MyFloatToStr(GetLongueurComptee));
         Ecrit(' Population sur 10 m'+TAB+' : '+MyFloatToStr(1000*NTT/GetLonGueurComptee));
         Ecrit(' Germination théorique'+TAB+' : '+MyFloatTostr(100*NCentr[1]/Ntt)+'%');
         Ecrit(' Nombre de doubles'+TAB+' : '+MyFloatTostr(NCentr[0]));
         Ecrit(' Coeficient de Précision'+TAB+' : '+MyFloatTostr(GetCp3));
         SautLigne;
         Ecrit(' N(0)'+TAB+' : '+MyFloatToStr(NCentr[0]));
         Ecrit(' N(1)'+TAB+' : '+MyFloatToStr(NCentr[1]));
         Ecrit(' N(2)'+TAB+' : '+MyFloatToStr(NCentr[2]));
         Ecrit(' N(3)'+TAB+' : '+MyFloatToStr(NCentr[3]));
         Ecrit(' N(4)'+TAB+' : '+MyFloatToStr(NCentr[4]));
         Ecrit(' N(5)'+TAB+' : '+MyFloatToStr(NCentr[5]));
         SautLigne;
         Ecrit('Résultats d''après la norme NFU-24-311');
         Ecrit('¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨¨');
         Ecrit(' Nombre total de plantes'+TAB+' : '+MyFloatTostr(Ntt));
         NDB:=Ncentr[0];
         Ecrit(' Nombre de doubles NFU'+TAB+' : '+MyFloatTostr(NDB));
         NPI:=Ntt-2*Ncentr[0];
         Ecrit(' Nombre de plantes isolées'+TAB+' : '+MyFloatToStr(NPI));
         NMQ:=GetManques;
         Ecrit(' Nombre de manques'+TAB+' : '+MyFloatTostr(NMQ));
         NI:=GetNbIntervalles;
         Ecrit(' Nombre d''intervalles'+TAB+' : '+MyFloatTostr(NI));
         Ecrit(' Espact pltes nlt placées'+TAB+' : '+MyFloatTostr(F_SPM));
         Ecrit(' Espact maximal observé'+TAB+' : '+MyFloatTostr(F_SPMAX));
         IF NI<>0 THEN
         Begin
           Ecrit(' Indice de levée'+TAB+' : '+MyFloatTostr(NPI/NI*100));
           Ecrit(' Indice de doubles'+TAB+' : '+MyFloatTostr(Trunc(NDB)/NI*1000));
           Ecrit(' Indice de manques'+TAB+' : '+MyfloatTostr(NMQ/NI*100));
         end Else Exit;
         Ecrit('  Ecart-type calculé'+TAB+' : '+MYFloatToStr(F_Cartyp));
         Ecrit('  Coefficient de variation'+TAB+' : '+MyFloatTostr(100*F_Cartyp/F_SPM));
         Ecrit('  LI'+TAB+' : '+MyFloatTostr(GetLI));
         Ecrit('  LI%'+TAB+' : '+MyFloatTostr(GetLI/GetLongueurComptee*100));
         Ecrit(' - FIN - Fait le : '+FormatDateTime('dd/mm/yyyy',Now));
 End;//With Tableaff Do
   { Affiche le Rapport }
        If TableAff.Nombreligne <>0 Then
        TableAff.Visualise(Editeur);
        If assigned(tabulation) then
        tabulation.Free;
        tabulation:=Nil;
 end;

procedure TMainFormSEMOIR.ImportBtnClick(Sender: TObject);
begin
   SendMessage(gr.handle,WM_CUT,0,0);
end;

procedure TMainFormSEMOIR.ExportBtnClick(Sender: TObject);
begin
   SendMessage(gr.handle,WM_COPY,0,0);
end;


procedure TMainFormSEMOIR.ToolButton6Click(Sender: TObject);
begin
  LOADFROMDATABASE;
  LibellesVisibles(TRUE);
end;

procedure TMainFormSEMOIR.ToolButton13Click(Sender: TObject);
var
  actor:TITBVector;
  dm,i,j:Integer;
begin

   If not self.GetDisponibiliteDonnees then
   Begin
        showMessage('Grille vide : Il faut charger vos données pour pouvoir les traiter.');
        exit;
   End;
    if not assigned (editeur) then
   Begin
     Editeur:=TEditeur.create(self);
     Editeur.parent:=tabSheet6;
     Editeur.align:=alClient;
     Editeur.BorderStyle:=BsNone;
     editeur.ToolButton1.Visible:=false;
     Editeur.BarreTitre.Caption:='Espacement semis essai : '+OIR.IDENTOBJ;
     Editeur.show;
   end;
   If (spinEdit1.Value*SpinEdit3.Value<=0) then
   Begin
      SpinEdit1.Value:=C_DEFAULTNBCLASSES;
      SpinEdit3.Value:=C_DEFAULTNBCLASSES;
   end;
   Dm:=(Ftableau.ColCount-1)*(Ftableau.RowCount-1);
   Actor:=TITBVector.create(Dm);
   Ftableau.CopyToCapsVector(Actor);
   Actor.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   SimpleResultsOf(Actor);
   actor.RemplitClasses;
   actor.FClasses.SetIntervalleClassement(Spinedit2.Value,SpinEdit3.value);
   //bâti sur les CLASSES
   actor.FClasses.GetITBResultsAsWPT(Editeur.WPRichText,True);
   Actor.Free;
   Actor:=Nil;
end;


procedure TMainFormSEMOIR.FormShow(Sender: TObject);
begin
   If not assigned(FTableau) then Ftableau:=TCaps2D.Create(VIDE,VIDE);
    setLectureSeule(FALSE);
end;

procedure TMainFormSEMOIR.ToolButton14Click(Sender: TObject);
begin
  If PageControl3.parent=Panel4 Then
  PageControl3.parent:=self Else
  PageControl3.Parent:=Panel4;
end;


//Pour actualiser les paramètres  de forme "F_quelquechose"
procedure TITBVector.DoCalculate;
var
  i,j,ntt   : integer;
  diff      : integer;
  lglist    : Integer;
  Mb        : TCtnHecOIR50;
  NPI       : Integer;
  NDB       : Integer;
  NI        : Integer;
  NMQ       : Integer;

 begin
      Mb:=MainFormSemoir.OIR;
      F_SPM:=GetSPM; //Nb de plantes normalement placées
      F_SPMAX:=GetSpMax; //Espacement maximal Observé
      F_NT:=Ntt;
      F_CONTIGUS:=Cl[0]/F_nt*100;
      F_LONGUEURCOMPTEE:=GetLongueurComptee;
      F_PopsurDixMetres:=1000*F_Nt/F_LongueurComptee;
      F_Germination:=100*NCentr[1]/F_Nt;
      F_doubles:=NCentr[0];
      F_CoeffPrecision:=GetCP3;
      F_NbPlIsolees:=F_Nt-2*Ncentr[0];
      F_NbManques:=GetManques;
      F_Nbintervalles:=GetNbIntervalles;
      IF F_NbIntervalles<>0 THEN
       Begin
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
   If Maxi<=0 then exit;
   If Dim<=1 then exit;
   SetIntervalleClassement(0,Maxi);
   NbClasses:=round(maxi);
   RemplitClasses;
   FClasses.SetIntervalleClassement(0,Maxi);
   //bâti sur les CLASSES
   self.FClasses.DoCalculate;//met à jour
end;

end.
