{ 15/12/2016 21:43:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/10/2016 20:59:07 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/10/2016 00:16:36 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 23/10/2016 00:41:47 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/10/2016 23:53:01 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/05/2016 21:53:50 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/05/2016 22:56:56 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 27/04/2016 22:41:19 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 24/04/2016 02:42:34 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2016 23:59:23 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/04/2016 07:17:38 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/04/2016 23:19:13 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.0.49)  }
{ 14/04/2016 22:42:07 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/04/2016 22:29:59 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/03/2016 10:07:18 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 25/08/2015 19:09:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.144)  }
{ 05/09/2013 18:05:02 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.140)  }
{ 05/09/2013 07:54:07 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.140)  }
{ 03/09/2013 18:43:25 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.140)  }
{ 08/06/2013 19:25:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 21:22:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 30/03/2011 19:07:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 11/07/2010 23:31:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/07/2010 23:11:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 26/03/2010 19:51:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/09/2007 18:04:09 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/07/2007 21:52:56 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/07/2007 11:43:37 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 02/07/2007 11:10:30 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 01/07/2007 20:05:15 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 25/04/2007 11:46:17 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/03/2006 17:34:20 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/08/2004 17:12:13 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/07/2004 19:03:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/06/2004 17:37:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 06/06/2003 15:02:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2003 15:23:31 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include Directives.pas}
unit UMADTEO;

interface

uses
  Windows, Messages,
  SysUtils,
  Classes, Graphics,
  Controls, Forms, Dialogs,
  HeCtn, HeCtnSession,CtnHecStm50Lib,
  Db,CtnGrids, VCLTee.Chart,
  BackgroundWorker,
  pFIBDataset,FIBDataSet,
  GISReadWrite, JvCsvData;

type
  TMADTEO = class(TDataModule)
    BTEO: TpFIBDataSet;
    BTEOIDSTATION: TIntegerField;
    BTEOANNEE: TIntegerField;
    BTEOMOIS: TIntegerField;
    BTEOJOUR: TIntegerField;
    BTEOIDRECORD: TIntegerField;
    BTEOTN: TIntegerField;
    BTEOTX: TIntegerField;
    BTEOTemp: TFloatField;
    BTEOCumulTemp0: TFloatField;
    BTEORT: TIntegerField;
    BTEORJ: TIntegerField;
    BTEORN: TIntegerField;
    BTEODJ: TIntegerField;
    BTEODT: TIntegerField;
    BTEOHMN: TintegerField;
    BTEOHMX: TintegerField;
    BTEOHumi: TFloatField;
    BTEOETP: TIntegerField;
    BTEOINS: TIntegerField;
    BTEOFFM: TFloatField;
    BTEOTSVM: TFloatField;
    BTEOGLOT: TIntegerField;
    SBTEO: TDataSource;
    BSTM: TpFIBDataSet;
    SBSTM: TDataSource;
    STM: TCtnHECSTM50;
    setSTM: TCtnDataSet;
    SSTM: TDataSource;
    BTEODD2: TFloatField;
    BTEOHEURE: TIntegerField;
    BTEOTDM: TIntegerField;
    BTEOTNSOL: TIntegerField;
    BTEODXY: TIntegerField;
    BTEOHXY: TFIBStringField;
    GISReadWrite: TSVOGISReadWrite;
    GISSaveDialog: TSaveDialog;
    data: TJvCsvDataSet;
    procedure BTEOBeforeOpen(DataSet: TDataSet);
    procedure BTEOCalcFields(DataSet: TDataSet);
    procedure BSTMAfterScroll(DataSet: TDataSet);
    procedure STMAfterLoad(Sender: TObject);
  private
    { Déclarations privées }
    OldCol:Integer;
    OldRgn:Integer;
    OldMounth:Integer;
    oldYear:Integer;
    Min,Max,Jr:integer;
    procedure CalculCumuls;
    procedure BackgroundWorkerWork(Worker: TBackgroundWorker);
    procedure BackgroundWorkerWorkComplete(Worker: TBackgroundWorker; Cancelled: Boolean);
    procedure BackgroundWorkerWorkFeedback(Worker: TBackgroundWorker; FeedbackID, FeedbackValue: Integer);
  public
    { Déclarations publiques }
    procedure Prepare;
    function Importer(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    function Importer2(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    function ImporterBSK(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    function ImporterCSV(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    function ImporterNASA(aIdStation : integer; const AUrl : string;Params : TStringList; UserRegistry : boolean; CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
    function ImporterCosumar(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession;AFieldSeparator : char; AsService :boolean) : boolean;
    procedure LectureDonnees (aAnnee,aMois,aStation :integer);
    function Intmult(ACol:integer):Integer;//dixièmes
    function CalculeVariable(AVar:integer):Integer;//dixièmes
    //Id en fonction du N° de colonne grid
    function InternalCountToId(Ic:Integer):integer;
    function IdTOInternalCount(Id:Integer):integer;
    procedure InitGrid (AGrid : TCtnStringGrid);
    procedure FillGrid (AGrid : TCtnStringGrid; force : boolean = false);
    procedure WashGrid (AGrid : TCtnStringGrid);
    procedure IniGraph(aGraph :TChart;aGrid : TCtnStringgrid;  ACol: Integer);
    procedure GridToGraph(AGraph : TChart;aGrid : TCtnStringgrid;  ACol:Integer);
    procedure PrepareQuerySTM (QueryChanged, QueryActive:boolean; aLocalChercheText : string);
    procedure ExportListeStationsSHP(aDataset: TDataset);
    class function ExcuteImport (const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;

  end;

var
  MADTEO: TMADTEO;

const
   NombreParametres = 19; //Jour compris
   Jour : string = 'Jour';
   Heure : string = 'Heure';
   DataManq = 'D.Mqtes';
   DonManq = '-999';
   DonManqInt = -999;

implementation

{$R *.DFM}

uses
	DateUtils,ClipBrd,
  Constantes, InternetTools,
  VCLTee.Series,UTeeChartTools,VCLTee.TeeProcs, VCLTee.TeEngine,
  ConstantesMeteo,CtnHecTeo50Lib,
	IdDictios,Dictios,CtnDBTools,UMessages,CtnConsts,
	//UMADLOGIN,
	JvJCLUtils,
	//UMAD,
  CtnCommunesLib,
  GISShape,Datafields,DynamicArrayUnit,DrawMarkUnit,
	CtnSysTools,ObjetsStatutLib;

const
   GradRT : array[0..1] of Integer=(0,50);
   GradHM : array[0..1] of integer=(0,100);
   GradETP : array[0..1] of Integer=(0,10);
   GradTN : array[0..1] of integer=(-10,40);
   GradCUMULTN : array[0..1] of integer=(0,600);
   GradFFM : array[0..1] of integer=(0,200);
   GradGLOT : array[0..1] of integer=(0,4000);
   GradTSVM : array[0..1] of integer=(-10,40);
   GradINST : array[0..1] of integer=(0,1000);
   GradDD2 : array[0..1] of integer=(0,360);
   GradTDM : array[0..1] of integer=(-10,40);
   GradTNSOL : array[0..1] of integer=(-10,40);
   GradDXY : array[0..1] of integer=(0,360);
   GradHXY : array[0..1] of integer=(0,360);

   stmoy = 'MOY.';
   stCumul = 'CUMUL';

   Titre = 'Graphe Météo';
   Nb_Series = 18; //Nombre Colonnes de paramètres jour exclu
   //libellé Grid (taille des cellules limite l'emploi du libellé direct des dicos);
   DfJour = 'Jour';
   DfHeure = 'Heure';

   //CCerne les columns Query calculées
   CJour = 3;
   CTN = 5;
   CTX = 6;
   Ctemp = 7;
   CCumultemp0 = 8;
   CRT = 9;
   CHMN = 14;
   CHMX = 15;
   Chumi = 16; //chps calculés
   CETP = 17;  //mettre aussi Id
   CINST = 18;
   CFFM = 19;
   CGLOT = 20;
   CTSVM = 21;
   CDD2 = 22;
   CTDM = 23;
   CTNSOL = 24;
   CDXY = 25;
   CHXY = 26;

   //Occup. colonnes StringGrid
   GJour = 0; //libellé ligne : N° jour du mois
   GTN = 1;
   GTX = 2;
   Gtemp = 3;
   GCumultemp0 = 4;
   GRT = 5;
   GHMN = 6;
   GHMX = 7;
   GHumi = 8;
   GETP = 9;
   GFFM = 10;
   GGLOT = 11;
   GTSVM = 12;
   GINST = 13;
   GDD2 = 14;
   GTDM = 15;
   GTNSOL = 16;
   GDXY = 17;
   GHXY = 18;

   {Groupes de data pour faire des moyennes chps calculés }
   IdGroupTemp = 1;
   IdGroupHumi = 2;
   GroupTemp : array [0..3] of Integer=(GTN,GTX,GTemp,GCumulTemp0);
   GroupHumi : array [0..2] of integer=(GHMN,GHMX,GHumi);

   {
    Affichage du StringGrid. Ajouter ici les nlles données du dico
    que on veut voir affichées après les avoir déclarées comme Cstes
    }
   ChSTR : array [0..Nb_Series] of string = (DfJour,StTN,StTX,StTemp,StCumulTemp0,StRT,StHMN,StHMX,StHygro,StETP,
                                            StFFM,StGLOT,StTSVM,StINST ,StDD2,StTDM,stTNSol,stDXY,stHXY);
   ChSG : array [0..Nb_Series] of integer = (Cjour,CTN,CTX,CTemp,CCumulTemp0,CRT,CHMN,CHMX,CHumi,CETP,
                                          CFFM,CGLOT,CTSVM,CINST,cDD2,cTDM,cTNSOL,cDXY,cHXY);
   ChMOY : array [0..Nb_Series] of boolean = (false,true,true,true,true,false,true,true,true,false,
                                              true,false,true,false,true,true,false,true,false);

procedure TMadTEO.GridToGraph(AGraph : TChart; aGrid : TCtnStringgrid; ACol:Integer);
var
  i,j:integer;
  xv,yv:double;
  Fseries : TChartSeries;
  C : array [0..2] of Integer;//Ind colonnes grid


    function AjouteSerie:TChartSeries;
    var
      i:integer;
    begin
      i := agraph.SeriesList.Count + 1;
       case ACol of
         grt,getp :
           begin
             Result := CreateSerie(aGraph, 'MeteoSeries' + inttostr(i),'','TBarSeries','BottomAxis','LeftAxis',clBlue,false);
             if Result is TBarSeries then
                with TBarSeries(Result) do
                begin
                  AutoBarSize := true;
                  CustomBarWidth := 10;
                  BarWidthPercent := 100;
                end;
           end
         else
           begin
             Result := CreateSerie(aGraph, 'MeteoSeries' + inttostr(i),'','TLineSeries','BottomAxis','LeftAxis',clRed,false);
             SetLineLinePenWidth(aGraph, 'MeteoSeries' + inttostr(i),4);
           end;
       end;
(*
      graph[i].SeriesName := 'MeteoSeries' + inttostr(i);
      Result := Graph.Series[i];
*)
    end;

begin
  IniGraph (aGraph,aGrid,ACol);//sert pour mettre l'échelle selon le paramètre
//  Graph.Plotting:=False; //équivalent de "BeginUpdate" de TTreeView
  C[0]:=ACOL;
  C[1]:=0;
  C[2]:=0;
  case ACol of
    GTemp:
      begin
        C[1]:=GTN;
        C[2]:=GTX;
      end;
    GHumi:
      begin
        C[1]:=GHMN;
        C[2]:=GHMX;
      end;
  end;
  j:=0;
  while (C[j]<>0) do
	begin
		Fseries := AjouteSerie;
    with FSeries do
    begin
			Clear;
			if C[j]=GTN then FSeries.Color := clBlue;
			if C[j]=GTX then FSeries.Color := clRed;
			if C[j]=3 then FSeries.Color := clBlack;

      for i := 1 to agrid.rowcount - 2 do
      begin
        if Trim(agrid.cells[0,i]) <> '' then
           xv := StrtoFloat(agrid.cells [0, i]); //Jour
        if ((trim(aGrid.cells[C[j],i]) <> '') and (trim(aGrid.cells[C[j],i])<>DonManq)) then
            begin
              yv := StrtoFloat(agrid.cells[C[j], i]); //
//              add(xv,yv); //Met les points automatiquement
              AddValueSerie(aGraph, fseries.Name, xv, yv);
            end;//if
        end;//for
      end;//With
     inc(j);
     if j=Length(C) then exit;
     
  end;//While
//  Graph.Plotting := true; //Affichage des points sans scintillement
end;

procedure TMadTEO.IniGraph(aGraph :TChart;aGrid : TCtnStringgrid;  ACol: Integer);
begin  //but : Dimensionne les axes, met les titres etc
  AGraph.FreeAllSeries;
  jr:=0;
  Case ACol of
    GTN,GtX,GTemp:
       begin
         Min:=GradTN[0];
         Max:=GradTN[1];
       end;
    GCumulTemp0:
       begin
         Min:=GradCumulTN[0];
         Max:=GradCumulTN[1];
       end;
     GRT:
       BEGIN
         Min:=GradRT[0];
         Max:=GradRT[1];
       end;
     GHMN,GHMX,GHumi:
       BEGIN
         Min:=GradHM[0];
         Max:=GradHM[1];
       end;
     GETP:
       BEGIN
         Min:=GradETP[0];
         Max:=GradETP[1];
       end;
     GFFM:
     Begin
        Min:= GradFFM[0];
         Max:=GradFFM[1];
     End;
     GDD2:
     begin
        Min:= GradDD2[0];
         Max:=GradDD2[1];
     end;
      GGLOT:
       begin
         Min:=GradGLOT[0];
         Max:=GradGLOT[1];
       end;
      GTSVM:
       begin
         Min:=GradTSVM[0];
         Max:=GradTSVM[1];
       end;
      GINST:
       begin
         Min:=GradINST[0];
         Max:=GradINST[1];
       end;
  end;
  Jr:=aGrid.RowCount; //Nb jours
  with aGraph.BottomAxis do
  begin
    Maximum := 31; //fixé à 31 pour comparer les graphes à la même échelle
    Minimum := 0;
    Title.Caption := Jour;
     Axis.Width := 1;
     Grid.Style := psClear;
    // graduation principale
    Ticks.Visible := true;
    Ticks.Width := 1;
    TickLength := 5;

    // secondaires
    MinorTicks.Visible := false;
    MinorTicks.Width := 1;
    MinorTickLength := 2;

    // prolongement graduation principales ds le graph
    TicksInner.Visible := true;
    TicksInner.Width := 1;
    TickInnerLength := 5;

  end;
  with aGraph.LeftAxis do
  begin
    Automatic := false;
    Maximum := Max;
    Minimum := Min;
    Title.Caption := aGrid.Cells[ACol,0];
  end;
  OldCol := ACol;
end;

procedure TMadTEO.WashGrid (AGrid : TCtnStringGrid);
var
  i:integer;

begin
  if aGrid.rowCount<=1 then exit;
     for i:=1 To aGrid.RowCount-1 do
       aGrid.Rows[i].Clear;
     aGrid.RowCount:=1;
end;

procedure TMadTEO.FillGrid (AGrid : TCtnStringGrid; force : boolean = false);
var
  i:integer;
  StrValue : String;


  procedure MetMoyennes;
  var
    i,j:Integer;
    aux:Double;
    value:Double;
    code:integer;

  begin
    with aGrid do
    begin
      if aGrid.RowCount<=1 then exit;
      agrid.RowCount:=agrid.rowCount+1;
      for i:=1 to ColCount-1 do
      begin
(*
        if chMOY [i] then
           grid.Cells[0,RowCount-1] := StMoy
         else
           grid.Cells[0,RowCount-1] := StCumul;
*)
        Aux:=0;
        try
          for j:=1 to RowCount-2 DO
          begin
            Val(Cells[i,j],Value, Code);
            if Code=0 then
               aux:=Aux+Value
              else
                begin //Si données manquantes=>pas de calcul
                  Cells[i,RowCount-1]:= datamanq;
                  Break; //passage à la colonne suivante
                end;
           end;
         except//Si problème =>pas de calcul
            Code:=-1;
            Cells[i,RowCount-1]:=datamanq;
            Break;
         end;
        if Code=0 Then
           begin
             if chMOY [i] then
                Aux:=Aux/(RowCount-2);
             Aux:=Aux*100;
             Aux:= Trunc(Aux);
             Aux:=Aux/100;
             Cells[i,RowCount-1] := FloatToStr(Aux);
           end;
       end;
     end;
  end;


begin
  if Force then oldRgn := 0;
{$ifdef UseFIBFibPlus}
  if (OldRgn = madTEO.BTEO.Params.ByName['STATION'].AsInteger) And
     (OldMounth = MadTEO.Bteo.Params.ByName['Mois'].AsInteger) And
     (OldYear = MadTEO.Bteo.Params.ByName['Annee'].AsInteger) Then exit;
{$endif}
  WashGrid(aGrid);
  aGrid.ColCount := NombreParametres;
  with MadTEO.BTEO,agrid do
  begin
    First;
    while not EOF DO
    begin
      aGrid.RowCount := aGrid.rowCount+1;//met 1 ligne vide
      for i:=0 to  NombreParametres-1 do //pris ds la base
      begin //chp Vide
        if Fields[ChSG[i]].IsNull then
           Cells[i,RowCount-1] := ''
          else //Valeur existe
           begin
             Cells[i,RowCount-1] := FloatTostr(Fields[ChSG[i]].AsInteger/IntMult(i));
             StrValue := Cells[i,RowCount-1];
             if (StrValue='-999') or (StrValue='-99.9') then
               Cells[i,RowCount-1]:='';
           end;
      end;
      Next;
    end; //While
  end; //With Mad.BTEO,grid
  MetMoyennes;
{$ifdef UseFIBFibPlus}
  OldRgn := madTEO.BTEO.Params.ByName['STATION'].AsInteger;
  OldMounth := MadTEO.Bteo.Params.ByName['Mois'].AsInteger;
  OldYear := MadTEO.Bteo.Params.ByName['Annee'].AsInteger;
{$endif}
end;

procedure TMadTEO.InitGrid (AGrid : TCtnStringGrid);
begin
  With AGrid DO
  Begin
   AGrid.colCount := Nombreparametres;
   AGrid.FixedCols:=0;
   AGrid.FixedRows:=0;
//   aGrid.RowCount:=1;
   Cells[0,0]:= jour;
   Cells[GTN,0]:=StTN; //Paramètres par défaut définis ds CONST
   Cells[GTX,0]:=StTX;
   Cells[GRT,0]:=StRT;
   Cells[GHMN,0]:=StHMN;
   Cells[GHMX,0]:=StHMX;
   Cells[GETP,0]:=StETP;
   Cells[GTemp,0]:=StTemp;
   Cells[GCumulTemp0,0]:=StCumulTemp0;
   Cells[GHumi,0]:=StHygro;
   Cells[GFFM,0]:=StFFM;
   Cells[GGLOT,0]:=StGLOT;
   Cells[GTSVM,0]:=StTSVM;
   Cells[GINST,0]:=StINST;
   Cells[GDD2,0]:=StDD2;
  end;
end;

 function TMADTEO.Intmult(ACol:integer):Integer;//dixièmes
 begin
   case ACol of
    GTN,GTX,GTemp,GCumulTemp0,GRT,GETP : Result := 10;//cols comptées en dixièmes...
    else Result := 1;
   end;
 end;

 function TMADTEO.CalculeVariable(AVar:integer):Integer;//dixièmes
 begin
   case AVAr of
    LTN,LTX,LTemp,LCumulTemp0,LCumulTemp3,LRT,LETP : Result := 10;//cols comptées en dixièmes...
    else Result := 1;
   end;
 end;

//Id en fonction du N° de colonne grid
function TMADTEO.InternalCountToId(Ic:Integer):integer;
begin
  case Ic of
    GTN  : Result := Ltn;
    GTX  : result := LTX;
    Grt  : result := Lrt;
    Ghmn : result := Lhmn;
    Ghmx : result := Lhmx;
    getp : result := Letp;
    gtemp : result := LTemp;
    gCumultemp0 : result := LCumulTemp0;
//    gCumultemp3 : result := LCumulTemp3;
    GHumi : Result := LHygro;
    GFFM : Result := LFFM;
    GGLOT : Result := LGLOT;
    GTSVM : Result := LTSVM;
    GINST : Result := LINST;
    GDD2 : Result := LDD2;
   else
    result:=-1;//Cas où la colonne ne doit pas être affichée
  end;
end;


function TMADTEO.IdTOInternalCount(Id:Integer):integer;
begin
  case ID of
    LTN : Result := Gtn;
    LTX : result := GTX;
    lrt : result := grt;
    lhmn : result := ghmn;
    Lhmx : result := ghmx;
    letp : result := getp;
    Ltemp : result := GTemp;
    LCumultemp0 : result := GCumulTemp0;
//    LCumultemp3 : result := GCumulTemp3;
    LHygro : Result := GHumi;
    LFFM : Result := GFFM;
    LGLOT : Result := GGLOT;
    LTSVM : Result := GTSVM;
    LINST : Result := GINST;
    LDD2 : Result := GDD2;
   else
    result:=-1;//Cas où la colonne ne doit pas être affichée
  end;
end;



procedure TMADTEO.Prepare;
begin
  if Assigned (CBSplash) then
     CBSplash ('Préparation de la base météo...');
  CreateQuery (self,BTEO,stAliasHector_Base,nil);
  BTEO.Unidirectional := false;
  BTEO.Transaction.Active := true;

  CreateQuery (self,BSTM,stAliasHector_Base,nil);
  BSTM.Unidirectional := false;
  BSTM.Transaction.Active := true;

  STM.CreateDataset := true;
end;

procedure TMADTEO.PrepareQuerySTM (QueryChanged, QueryActive:boolean; aLocalChercheText : string);
var
  S : string;
  i : integer;
  OldActive : boolean;

begin
  if (not QueryChanged) and (BSTM.Active) then Exit;

	with BSTM (*,MADLogin*) do
  begin
    S := '';
    OldActive := Active;
    Active := false;
    SelectSQL.Clear;
    SelectSQL.Add ('select * from hecstm50 stm ');
    SelectSQL.Add (aLocalChercheText);

    SelectSQL.Add (' order by upper(nom)');
//    InternalPrepare;
    Prepare;
    Active := OldActive;
    Filtered := false;
  end;

end;

procedure TMadTEO.LectureDonnees (aAnnee,aMois,aStation :integer);
begin
  with MadTEO.Bteo do
  begin
    Close;
{$ifdef UseFIBFibplus}
    with Params do
    begin
      ByName['Annee'].asInteger:=aAnnee;
      ByName['Mois'].Asinteger:=aMois;
      ByName['Station'].AsInteger:=aStation;
      ByName['heure'].AsInteger:=0;
    end;
{$endif}
    Open;
    CalculCumuls;
  end;
end;

procedure TMadTeo.CalculCumuls;
var
  T1,T2 : double;

begin
  with MadTEO.BTEO do
  begin
    First;
    T2 := 0;
    while not eof do
    begin  //chps calculés
      T1 := FieldByname('Temp').AsFloat;
      if T1 > 0 then
         T2 := T1+T2;
      FieldByname('CumulTemp0').AsFloat := T2;
      Next;
    end;
  end;
end;


procedure TMADTEO.BTEOBeforeOpen(DataSet: TDataSet);
begin
  if Assigned (CBSplash) then
     CBSplash ('Ouverture de la base météo...');
end;

procedure TMADTEO.BTEOCalcFields(DataSet: TDataSet);
var
  Temp : double;

begin
  with DataSet do
  begin  //chps calculés
//   Temp := (FieldByname(stFldTN).AsFloat+FieldByname(stfldTX).AsFloat)/2;
   Temp := CalculeTemperatureMoyenne (FieldByname(stFldTN).AsFloat,FieldByname(stFldTX).AsFloat);

//   FieldByname('Humi').ASFloat:=(FieldByname(stfldHMN).AsFloat+FieldByname(stfldHMX).AsFloat)/2;
   FieldByname('Humi').ASFloat:= CalculeValeurMoyenne (FieldByname(stfldHMN).AsFloat,FieldByname(stfldHMX).AsFloat);
   FieldByname('Temp').AsFloat:=Temp;
  end;
end;

procedure TMADTEO.BSTMAfterScroll(DataSet: TDataSet);
begin
  STM.ActiveScrollingLoad(Dataset);
end;

procedure TMADTEO.STMAfterLoad(Sender: TObject);
var
  St : Ansistring;
begin
  St := STM.Nom;
  sendMessage(Application.MainForm.Handle,WM_UPDATETREEVIEW,WpUpdateNodeSTM,Longint(St));
  SendMessage (Application.MainForm.Handle,WM_TODETFORM,WpUpdateNodeSTM,0);
end;

function TMADTEO.ImporterCosumar(const AFileName: string; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
var
  i,j : integer;
  donnee : TStringList;
  s,s2 : string;
  ListeDonnee : TstringList;
  jour,mois,annee : integer;
  IdStation : integer;
  TypeDonnee : string;
  TEO : TCtnHecTeo50;
  Fs: TFormatSettings;

  function GetValeurDonnee (value : string; NomDonnee : string; coef : double) : double;
  begin
    fs.DecimalSeparator := '.';
    if (value <> '') and (value<> '/') then
       Result := StrToFloat (value,fs)*coef
     else
       Result := -999;
  end;

function IsValidDate(Y, M, D: Word): Boolean;
begin
  Result := (Y >= 1) and (Y <= 9999) and (M >= 1) and (M <= 12) and
    (D >= 1) and (D <= DaysPerMonth(Y, M));
end;

begin
  Result := false;
  donnee := TStringList.create;
  ListeDonnee := TStringList.create;
  Teo := TCtnHecTeo50.Create(self);
  if AsService then
     TEO.CtnSession := CtnSession;
  Teo.CreateDataset := true;
  try
    donnee.LoadFromFile(AFileName);
    s := ExtractFileName (AFileName);
    s := UpperCase(copy (s,1,pos('.',s)-1));
    idStation :=  0;
    annee := 0;
    TypeDonnee := '';
    ActiveProgressBar;

       for j := 0 to donnee.Count-1 do
       begin
         ProgressBar (Trunc(j/ donnee.Count)*100);
         s := donnee[j];
         if Pos('DOUKKALA',Uppercase(s)) <> 0 then
            IdStation := 1736626
          else
         if Pos('GHARB',UpperCase(s)) <> 0 then
            IdStation :=  1736627
          else
         if Pos('LOUKKOS',UpperCase(s)) <> 0 then
            IdStation := 1736628
          else
         if Pos('MOULOUYA',UpperCase(s)) <> 0 then
            IdStation := 1736629
          else
         if Pos('TADLA',UpperCase(s)) <> 0 then
            IdStation := 1736630
          else
         if Pos('PERIODE:',UpperCase(s)) <> 0 then
            begin
              s2 :=Trim(ReplaceStrStr(Copy(s, Pos('PERIODE:',UpperCase(s))+8,10),#9,''));
               s2 :=Trim(ReplaceStrStr(s2,'.',''));
              if StrisInteger (s2) then
                 Annee := StrToInt(s2)
               else
                 annee := 0;
            end
          else
         if Pos('PRECIPITATION TOTALE QUOTIDIENNE',UpperCase(s)) <> 0 then
            TypeDonnee := 'RT'
          else
         if Pos('TEMPERATURE MAXIMALE QUOTIDIENNE',UpperCase(s)) <> 0 then
            TypeDonnee := 'TX'
          else
         if Pos('TEMPERATURE MINIMALE QUOTIDIENNE',UpperCase(s)) <> 0 then
            TypeDonnee := 'TN'
          else
            begin
               s := ReplaceStrStr(s,AFieldSeparator,';');
               ListeDonnee.Delimiter := ';'; //AFieldSeparator;
               ListeDonnee.DelimitedText := s;
          if (ListeDonnee.Count<> 0) and strisInteger(ListeDonnee[0])  and (IdStation <> 0) and (TypeDonnee <> '') and (annee<>0)then

//          if strisInteger(Trim(ReplaceStrStr(LeftStr(s,2),#9,'')))  and (IdStation <> 0) and (TypeDonnee <> '') and (annee<>0)then
             begin
//               jour := StrToInt(ReplaceStrStr(LeftStr(s,2),#9,''));
               jour := StrToInt(ListeDonnee[0]);
               // Ecriture des données
               Mois := 0;
               for i := 1 to ListeDonnee.Count-1 do
               begin
                 Mois := i;
                 if IsValidDate (annee,mois,jour) then
                     begin

                       TEO.IDSTATION :=  IdStation;
                       TEO.Mois := mois;
                       TEO.JOUR := jour;
                       TEO.ANNEE := Annee;
                       TEO.Load;

                       TEO.IDSTATION :=  IdStation;
                       TEO.Mois := mois;
                       TEO.JOUR := Jour;
                       TEO.ANNEE := Annee;
                       if TypeDonnee='TN'then
                          TEO.TN := trunc(getValeurDonnee (ListeDonnee[mois],'TN',10));
                       if TypeDonnee='TX'then
                          TEO.TX := trunc(GetValeurDonnee(ListeDonnee[mois],'TX',10));
                       if TypeDonnee='RT'then
                          TEO.RT := trunc(GetValeurDonnee(ListeDonnee[mois],'RR',10));
                       if TypeDonnee='ETP'then
                          TEO.ETP := trunc (GetValeurDonnee(ListeDonnee[mois],'ETP',10));
                       if TypeDonnee='HMN'then
                          TEO.HMN := trunc (GetValeurDonnee(ListeDonnee[mois],'UN',1));
                       if TypeDonnee='HMX'then
                          TEO.HMX := trunc (GetValeurDonnee(ListeDonnee[mois],'UX',1));
                       if TypeDonnee='GLOT'then
                          TEO.GLOT := trunc (GetValeurDonnee(ListeDonnee[mois],'RG',1));

                       TEO.Modified := true;
                       TEO.Store;
                     end;
               end
         end;
       end;
     end;
    Result := true;
  finally
    donnee.Free;
    ListeDonnee.Free;
    Teo.Free;
//    LibereMessageTravail;
    DesactiveProgressBar;
  end;
end;

function TMadTEO.ImporterCSV(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
var
  i,j : integer;
  donnee,listjour : TStringList;
  s : string;
  ListeEntete,ListeDonnee : TstringList;
  jour,mois,annee : integer;
  IdStation : integer;
  TEO : TCtnHecTeo50;
  Fs: TFormatSettings;

  function GetValeurDonnee (NomDonnee : string; coef : double) : double;
  var
    k : integer;

  begin
    fs.DecimalSeparator := '.';
    k := ListeEntete.IndexOf(NomDonnee);
    if k <> -1 then
      begin
        if ListeDonnee[k]<> '' then
          Result := StrToFloat (ListeDonnee[k],fs)*coef
        else
          Result := -999;
      end
     else
       Result := -999;
  end;

begin
  Result := false;
  donnee := TStringList.create;
  listjour := TStringList.create;
  ListeEntete := TStringList.create;
  ListeDonnee := TStringList.create;
  Teo := TCtnHecTeo50.Create(self);
  if AsService then
     TEO.CtnSession := CtnSession;
  Teo.CreateDataset := true;
  try
    donnee.LoadFromFile(AFileName);

    Listeentete.Delimiter := AFieldSeparator;
    ListeEntete.DelimitedText := Uppercase( donnee[0]);

    s := ExtractFileName (AFileName);
    s := UpperCase(copy (s,1,pos('.',s)-1));
    idStation :=  Dictionnaires.MatchLibelleToID(idDic[diDicStationMeteo],s,'');

    if idstation <> 0 then
       for j := 1 to donnee.Count-1 do
       begin
         ListeDonnee.Delimiter := AFieldSeparator;
         ListeDonnee.DelimitedText := donnee[j];

         try
           s := ListeDonnee[ListeEntete.IndexOf('JOUR')];

            listjour.Delimiter := '/';
            listjour.DelimitedText := s;
            if listjour.Count<>1 then
             begin
             Jour := StrtoInt(listjour[0]);
             Mois := StrtoInt(listjour[1]);
             Annee:= StrtoInt(listjour[2]);
             end
             else
             begin
              Jour := StrToInt (copy(s,1,2));
              Annee := StrToInt ('20'+RightStr(s,2));
              if Annee>2070 then
                 begin
                  Annee := Annee - 100;
                 end;
              s := copy (s,3,length(s)-4);

              Mois := 1+StringIndex(s, ['JAN','FEV','MAR','AVR','MAI','JUIN','JUIL','AOU','SEP','OCT','NOV','DEC']);
             end;
         except
           Mois := 0;
         end;

         if mois =0 then Continue;

         TEO.IDSTATION :=  IdStation;
         TEO.Mois := mois;
         TEO.JOUR := Jour;
         TEO.ANNEE := Annee;
         TEO.Load;

         TEO.IDSTATION :=  IdStation;
         TEO.Mois := mois;
         TEO.JOUR := Jour;
         TEO.ANNEE := Annee;
         TEO.TN := trunc(getValeurDonnee ('TN',10));
         TEO.TX := trunc(GetValeurDonnee('TX',10));
         TEO.RT := trunc(GetValeurDonnee('RR',10));
         TEO.ETP := trunc (GetValeurDonnee('ETP',10));
         TEO.HMN := trunc (GetValeurDonnee('UN',1));
         TEO.HMX := trunc (GetValeurDonnee('UX',1));
         TEO.GLOT := trunc (GetValeurDonnee('RG',1));

         TEO.Modified := true;
         TEO.Store;
       end;
    Result := true;
  finally
    donnee.Free;
    ListeEntete.free;
    ListeDonnee.Free;
    Teo.Free;
  end;
end;


function TMADTEO.ImporterNASA(aIdStation : integer; const AUrl: string; Params: TStringList; UserRegistry: boolean; CtnSession: TCtnSession; AFieldSeparator: char; AsService: boolean): boolean;
var
  s : string;
  l : TStringStream;
  l1,l2 : TStringList;
  i : integer;
  OldCursor : TCursor;
//@ WEYR WEDAY  SRAD   TMAX   TMIN   RAIN   WIND   TDEW    T2M   RH2M
//  2016    1    3.0    7.1    3.1    -99    4.3    4.0    4.8   94.9
//  2016    2    3.2   10.4    5.3    -99    5.8    5.8    7.1   91.8

begin
  s := '';
  l := TStringStream.Create;
  OldCursor := Screen.Cursor;
  try
    ClipBrd.ClipBoard.AsText := aUrl;
    Screen.Cursor := crHourGlass;
    if GetInetToStream (aUrl,l) then
       s := l.DataString;
  finally
    l.Free;
    Screen.Cursor := OldCursor;
  end;

  if s <> '' then
     begin
       l1 := TStringList.Create;
       l2 := TStringList.Create;
       try
         i := pos ('WEYR',s);
         s := copy (s,i,length(s));
         l1.Text := s;

         l1[0] := 'POSTE '+l1[0];
         l2.delimiter := ' ';
         l2.DelimitedText := l1[0];
         for i := 0 to l2.Count -1 do
         begin
           s := l2[i];
           if not ctnSystools.StringIsInStringList(Params, s) then
              l2[i] := intToStr(i)+'_'+l2[i];
         end;
         l2.delimiter := ';';
         l1[0] := l2.delimitedText;

         for i := 1 to l1.Count-1 do
           l1[i] := IntToStr(aIdStation)+' '+l1[i];

         for i := 1 to l1.Count -1 do
         begin
           l2.delimiter := ' ';
           l2.DelimitedText := l1[i];
           l2.delimiter := ';';
           l1[i] := l2.DelimitedText;
         end;

         s := ctnsystools.CreateTempFile ('.txt');  //filename
         l1.SaveToFile (s);
       finally
         l1.Free;
         l2.Free;
       end;
       if s <> '' then
          begin
            Importer (s,userregistry,ctnSession,aFieldSeparator,asService);
            deleteFile(s);
          end;
     end;

end;

function TMadTEO.Importer(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
var
  S : String;
  DateForm : string;
  DS : char;
  Meteo : TStringList;
  i,j : integer;
  d : TDate;
  Station,Annee,Mois,Jour,Heure : string;
  idxStation,idxDATe,DEC : integer;
  HOR,RR,TN,TX,INST,ETPMON,ETPGRILLE, QQ, FFM,TSVM,GLOT,DD2,TDM,TNSOL,HXY,DXY,HMN,HMX,SRAD,TMAX,TMIN,RAIN,WIND,TDEW,T2M,RH2M : byte;
//  NbMots : byte;
{$ifdef UseFIBFibPlus}
  TableMeteo : TpFIBDataset;
{$endif}
  selectStr : string;
  insertStr1 : string;
  insertstr2 : string;
  updatestr : string;
  fldName : string;
  FieldSeparator : charSet;
  HeadSeparator : charSet;
  Fs: TFormatSettings;

// format des colonnes
// poste;DATE;RT;TX;TN;HMN;HMX;ETPMON
//IdStation;2015/05/21;60;120;110;69;100;45

const
  FieldSeparator1 = [';',' '];
  HeadSeparator1 = [';',' ','"'];
  FieldSeparator2 = [',',' '];
  HeadSeparator2 = [',',' ','"'];

  procedure setAsInteger (aFieldName, aSrcFieldName : string; Coef : double; defaut : integer=-999);
  begin
    if data.FieldByName(aSrcFieldName).AsString <> '' then
       TableMeteo.FieldbyName (aFieldName).Asinteger := Round(data.FieldByName(aSrcFieldName).AsFloat*Coef)
     else
       TableMeteo.FieldbyName (aFieldName).Asinteger := Defaut;
  end;

  procedure setAsFloat (aFieldName, aSrcFieldName : string; Coef : double; defaut : integer=-999);
  begin
    if data.FieldByName(aSrcFieldName).AsString <> '' then
       TableMeteo.FieldbyName (aFieldName).AsFloat := Round(data.FieldByName(aSrcFieldName).AsFloat*Coef)
     else
       TableMeteo.FieldbyName (aFieldName).AsFloat := Defaut;
  end;

begin
  inherited;
  Result := false;
  FieldSeparator := [AFieldSeparator,' ',';'];
  HeadSeparator := [AFieldSeparator,' ','"',';'];
  TableMeteo := nil;
  Meteo := TStringlist.Create;
{$ifdef AppliHector}
    ActiveProgressBarDlg ('Importation des données...');
{$endif}
  try
    Meteo.LoadFromFile (AFileName);
    Meteo.Text := ReplaceStr (Meteo.Text,'51449002','51183001'); // change la station de reims met

    if pos (';',Meteo.Text) <> 0 then
       begin
//       Meteo.Text := ReplaceStr (Meteo.Text,',','.'); // change les décimales

//         fs.create('fr-fr');
         fs := FormatSettings;
         if fs.DecimalSeparator = '.' then
            Meteo.Text := ReplaceStr (Meteo.Text,',','.') // change les décimales
          else
         if fs.DecimalSeparator = ',' then
            Meteo.Text := ReplaceStr (Meteo.Text,'.',','); // change les décimales
       end;
    if Meteo.Count = 0 then exit;
    Meteo.SaveToFile (afilename);
    Data.Separator := aFieldSeparator;
    Data.LoadFromFile (aFileName);
//    Data.OpenWith (meteo);
//    Data.Active := true;

    updatestr := 'update HECTEO50 set IDSTATION = :IDSTATION, ANNEE = :ANNEE, MOIS = :MOIS,'
                 +'JOUR = :JOUR, heure = :heure, IDRECORD = :IDRECORD';

    insertStr1 := 'insert into HECTEO50 (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD';
    InsertStr2 := '(:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD';
    selectstr := 'select IDSTATION, ANNEE, MOIS, JOUR,Heure,idrecord ';


  if Data.FindField(stfldRR) <> nil then
     begin
       RR := 1;
       fldName := stfldRR;
       fldName := stfldRT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldRAIN) <> nil then
     begin
       RAIN := 1;
       fldName := stfldRR;
       fldName := stfldRT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTMIN) <> nil then
     begin
       TMIN := 1;
       fldName := stfldTN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTN) <> nil then
     begin
       TN := 1;
       fldName := stfldTN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTX)<> nil then
     begin
       TX := 1;
       fldName := stfldTX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTMAX)<> nil then
     begin
       TMAX := 1;
       fldName := stfldTX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldINST) <> nil then
     begin
       INST := 1;
       fldName := stfldINST;
       fldName := 'INS'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldETPMON)<> nil then
     begin
       ETPMON := 1;
       fldName := stfldETPMON;
       fldName := 'ETP'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldETPGRILLE)<> nil then
     begin
       ETPGRILLE := 1;
       fldName := stfldETPGRILLE;
       fldName := 'ETP'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldFFM)<> nil then
     begin
       FFM := 1;
       fldName := stfldFFM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTSVM)<> nil then
     begin
       TSVM := 1;
       fldName := stfldTSVM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldGLOT)<> nil then
     begin
       GLOT := 1;
       fldName := stfldGLOT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldSRAD)<> nil then
     begin
       SRAD := 1;
       fldName := stfldGLOT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldDD2)<>nil then
     begin
       DD2 := 1;
       fldName := stfldDD2;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTDM)<>nil then
     begin
       TDM := 1;
       fldName := stfldTDM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldTNSOL)<>nil then
     begin
       TNSOL := 1;
       fldName := stfldTNSOL;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldHXY)<>nil then
     begin
       HXY := 1;
       fldName := stfldHXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if Data.FindField(stfldDXY)<>nil then
     begin
       DXY := 1;
       fldName := stfldDXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if (Data.FindField(stfldHMN)<>nil) or (Data.FindField(stfldUN)<>nil) then
     begin
       HMN := 1;
       fldName := stfldHMN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;
  if (Data.FindField(stfldHMX)<>nil) or (Data.FindField(stfldUX)<>nil) then
     begin
       HMX := 1;
       fldName := stfldHMX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
     end;


  updatestr := updatestr + ' where IDSTATION = :OLD_IDSTATION and  ANNEE = :OLD_ANNEE and'
            +' MOIS = :OLD_MOIS and JOUR = :OLD_JOUR and heure =:old_heure';
  insertstr1 := insertstr1 +')';
  insertstr2 := insertstr2 +')';
  selectstr := selectstr+' from HECTEO50 Where (IDSTATION =:Station) and (ANNEE = :Annee) And (MOIS = :Mois) And (jour = :jour) and heure=:heure';


//  if idxStation <> 0 then
     begin
{$ifdef UseFIBFibPlus}
       TableMeteo := CreateQuery (self,TableMeteo,stAliasHector_Base,CtnSession,UserRegistry);
       with TpFIBDataset (TableMeteo) do
       begin
         Transaction.Active := true;
         SelectSQL.Text := selectstr;
         InsertSQL.Text := insertstr1+' values '+insertstr2;
         UpdateSQL.Text := updatestr;
         Unidirectional := false;
         CachedUpdates := true;
{$ifdef UseFIB}
         with Params do
         begin
           AddName ('station',0);
           AddName ('annee',1);
           AddName ('mois',2);
           AddName ('jour',3);
           AddName ('Heure',4);
         end;
{$endif}
         Prepare;
       end;
{$endif}

       with TableMeteo do
       try
         while not Data.Eof do
         begin
{$ifdef AppliHector}
          ProgressBarDlg(100*data.recno/Data.RecordCount);
{$endif}
           Station := Data.FieldByName('POSTE').AsString;
           if data.FindField('DATE') <> nil then
              begin
                Annee := copy (Data.FieldByName('DATE').AsString,1,4);
                Mois := copy (Data.FieldByName('DATE').AsString,5,2);
                Jour := copy (Data.FieldByName('DATE').AsString,7,2);
                Heure := copy (Data.FieldByName('DATE').AsString,9,2);
              end
            else
           if data.FindField('WEYR') <> nil then
              begin
                Annee := Data.FieldByName('WEYR').AsString;
                d := StrTodate ('01/01/'+Annee)-1;
                jour := Data.FieldByName('WEDAY').AsString;
                d := incDay (d,strToInt(jour));
                Mois := IntToStr(MonthOf(d));
                jour := IntToStr(DayOf(d));
                Heure := '';
              end;
           if Heure = '' then
              Heure := '0';
{$ifdef UseFIBFibPlus}
           Close;
           with TpFIBDataset (TableMeteo).Params do
           begin
             ByName ['Station'].AsString := Station;
             ByName ['Annee'].AsString := Annee;
             ByName ['Mois'].AsString := Mois;
             ByName ['Jour'].AsString := Jour;
             ByName ['Heure'].AsString := Heure;
           end;
           Open;

           if RecordCount <> 0 then
              begin
                Edit;
                MessageTravail ('Trouvé '+S);
              end
            else
              begin
                MessageTravail ('Créé '+S);

                Insert;
                try
                  FieldByName ('IdRecord').AsInteger:= _CreateAutoIncIdRecord (false,'HECTEO50',stAliasHector_base,UserRegistry);
                except
                end;
                FieldByName ('IdStation').AsString:= Station;
                FieldbyName ('Annee').AsString := Annee;
                FieldbyName ('Mois').AsString := Mois;
                FieldbyName ('Jour').AsString := Jour;
                FieldbyName ('Heure').AsString := Heure;
              end;
{$endif}
           try  //07/07 : saute directement à la fin
             try
               if RR = 1 then
                  setAsInteger (stfldRT,stfldRR,10);
             except
             end;
             try
               if RAIN = 1 then
                  setAsInteger (stfldRT,stfldRAIN,10);
             except
             end;
             try
               if TN = 1 then
                  setAsInteger (stfldTN,stfldTN,10);
             except
             end;
             try
               if TMIN = 1 then
                  setAsInteger (stfldTN,stfldTMIN,10);
             except
             end;
             try
               if TX = 1 then
                  setAsInteger (stfldTX,stfldTX,10);
             except
             end;
             try
               if TMAX = 1 then
                  setAsInteger (stfldTX,stfldTMAX,10);
             except
             end;
             try
               if INST = 1 then
                  setAsInteger ('INS','INS',1);
             except
             end;
             try
               if (ETPMON = 1 ) or (ETPGRILLE = 1)then
                  begin
                    if Data.FindField(stfldETPMON)<> nil then
                       setAsInteger ('ETP',stfldETPMON,10)
                      else
                    if Data.FindField(stfldETPGRILLE)<> nil then
                       setAsInteger ('ETP',stfldETPGRILLE,10);
                  end;
             except
             end;
             try
               if FFM = 1 then
                  setAsFloat (stfldFFM,stfldFFM,1);
             except
             end;
             try
               if TSVM = 1 then
                  setAsFloat (stfldTSVM,stfldTSVM,1);
             except
             end;
             try
               if GLOT = 1 then
                  setAsInteger (stfldGLOT,stfldGLOT,1);
             except
             end;
             try
               if SRAD = 1 then
                  setAsInteger (stfldGLOT,stfldSRAD,100);
             except
             end;
             try
               if DD2 = 1 then
                  setAsInteger (stfldDD2,stfldDD2,1);
             except
             end;
             try
               if TDM = 1 then
                  setAsInteger (stfldTDM,stfldTDM,1);
             except
             end;
             try
               if TNSOL = 1 then
                  setAsInteger (stfldTNSOL,stfldTNSOL,1);
             except
             end;
             try
               if DXY = 1 then
                  setAsInteger (stfldDXY,stfldDXY,1);
             except
             end;
             try
               if HXY = 1 then
                  setAsInteger (stfldHXY,stfldHXY,1);
             except
             end;
             try
               if HMN = 1 then
                  begin
                    if Data.FindField (stfldHMN) <> nil then
                       setAsInteger (stfldHMN,stfldHMN,1)
                     else
                    if Data.FindField (stfldUN) <> nil then
                       setAsInteger (stfldHMN,stfldUN,1);
                  end;
             except
             end;
             try
               if HMX = 1 then
                  begin
                    if Data.FindField (stfldHMX) <> nil then
                       setAsInteger (stfldHMX,stfldHMX,1)
                     else
                    if Data.FindField (stfldUX) <> nil then
                       setAsInteger (stfldHMX,stfldUX,1);
                  end;
             except
             end;

             Post;
           except
             Post;
           end;
{$ifdef UseFIBFibPlus}
           try
             try
               TableMeteo.ApplyUpdates;
             except;
               TpFIBDataset (TableMeteo).Transaction.RollBack;
               TpFIBDataset (TableMeteo).Transaction.Active;
               Abort;
             end;
             TpFIBDataset (TableMeteo).Transaction.CommitRetaining;
             except
             end;
{$endif}

           Data.Next;
         end;
       except
         Cancel;
       end;
{$ifdef AppliHector}
       ProgressBarDlg(100);
{$endif}
       Result := true;
     end;
  finally
{$ifdef AppliHector}
    DesactiveProgressBarDlg;
{$endif}
    Meteo.Free;
    if tableMeteo <> nil then
       begin
         TableMeteo.Active := false;
         TableMeteo.Free;
       end;
  end;
  MessageTravail ('Transfert terminé');
end;

function TMadTEO.Importer2(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
var
  S : String;
  DateForm : string;
  DS : char;
  Meteo : TStringList;
  i,j : integer;
  Station,Annee,Mois,Jour,Heure : string;
  idxStation,idxDATe,DEC,HOR,RR,TN,TX,INST,ETPMON,ETPGRILLE, QQ, FFM,TSVM,GLOT,DD2,TDM,TNSOL,HXY,DXY,HMN,HMX : byte;
  NbMots : byte;
{$ifdef UseFIBFibPlus}
  TableMeteo : TpFIBDataset;
{$endif}
  selectStr : string;
  insertStr1 : string;
  insertstr2 : string;
  updatestr : string;
  fldName : string;
  FieldSeparator : charSet;
  HeadSeparator : charSet;

const
  FieldSeparator1 = [';',' '];
  HeadSeparator1 = [';',' ','"'];
  FieldSeparator2 = [',',' '];
  HeadSeparator2 = [',',' ','"'];

begin
  inherited;
  Result := false;
  FieldSeparator := [AFieldSeparator,' ',';'];
  HeadSeparator := [AFieldSeparator,' ','"',';'];
  TableMeteo := nil;
  Meteo := TStringlist.Create;
{$ifdef AppliHector}
    ActiveProgressBarDlg ('Importation des données...');
{$endif}
  try
    Meteo.LoadFromFile (AFileName);
    Meteo.Text := ReplaceStr (Meteo.Text,'51449002','51183001'); // change la station de reims met
    if pos (';',Meteo.Text) <> 0 then
       Meteo.Text := ReplaceStr (Meteo.Text,',','.'); // change les décimales

    if Meteo.Count = 0 then exit;

    Data.OpenWith (meteo);
    updatestr := 'update HECTEO50 set IDSTATION = :IDSTATION, ANNEE = :ANNEE, MOIS = :MOIS,'
                 +'JOUR = :JOUR, heure = :heure, IDRECORD = :IDRECORD';

    insertStr1 := 'insert into HECTEO50 (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD';
    InsertStr2 := '(:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD';
    selectstr := 'select IDSTATION, ANNEE, MOIS, JOUR,Heure,idrecord ';

  S := Meteo.Strings [0];
  if ExtractWordSp (1,S,HeadSeparator) = 'POSTE' then
     idxStation := 1
   else
     idxStation := 0;
  if ExtractWordSp (2,S,HeadSeparator) = 'DAT' then
     idxDATe := 1
   else
     idxDATe := 0;
  if idxDate = 0 then
     if ExtractWordSp (2,S,HeadSeparator) = 'DATE' then
        idxDATe := 1
      else
        idxDATe := 0;

  if ExtractWordSp (2,S,HeadSeparator) = 'DEC' then
     DEC := 1
   else
     DEC := 0;

  NbMots := WordCountSp (S,FieldSeparator);
  RR := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldRR then
     begin
       RR := j;
       fldName := stfldRR;
       fldName := stfldRT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  TN := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldTN then
     begin
       TN := j;
       fldName := stfldTN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  TX := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldTX then
     begin
       TX := j;
       fldName := stfldTX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  INST := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldINST then
     begin
       INST := j;
       fldName := stfldINST;
       fldName := 'INS'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  ETPMON := 0;
  for j := 1 to NbMots do
  if (ExtractWordSp (j,S,HeadSeparator) = stfldETPMON) then
     begin
       ETPMON := j;
       fldName := stfldETPMON;
       fldName := 'ETP'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  ETPGRILLE := 0;
  for j := 1 to NbMots do
  if (ExtractWordSp (j,S,HeadSeparator) = stfldETPGRILLE) then
     begin
       ETPMON := j;
       fldName := stfldETPGRILLE;
       fldName := 'ETP'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  FFM := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldFFM then
     begin
       FFM := j;
       fldName := stfldFFM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  TSVM := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldTSVM then
     begin
       TSVM := j;
       fldName := stfldTSVM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  GLOT := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldGLOT then
     begin
       GLOT := j;
       fldName := stfldGLOT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  DD2 := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldDD2 then
     begin
       DD2 := j;
       fldName := stfldDD2;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  TDM := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldTDM then
     begin
       TDM := j;
       fldName := stfldTDM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  TNSOL := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldTNSOL then
     begin
       TNSOL := j;
       fldName := stfldTNSOL;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  HXY := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldHXY then
     begin
       HXY := j;
       fldName := stfldHXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  DXY := 0;
  for j := 1 to NbMots do
  if ExtractWordSp (j,S,HeadSeparator) = stfldDXY then
     begin
       DXY := j;
       fldName := stfldDXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  HMN := 0;
  for j := 1 to NbMots do
  if ((ExtractWordSp (j,S,HeadSeparator) = stfldHMN) or (ExtractWordSp (j,S,HeadSeparator) = stfldUN)) then
     begin
       HMN := j;
       fldName := stfldHMN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;
  HMX := 0;
  for j := 1 to NbMots do
  if ((ExtractWordSp (j,S,HeadSeparator) = stfldHMX) or (ExtractWordSp (j,S,HeadSeparator) = stfldUX)) then
     begin
       HMX := j;
       fldName := stfldHMX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       Break;
     end;

(*
update HECTEO50
set
  IDSTATION = :IDSTATION,
  ANNEE = :ANNEE,
  MOIS = :MOIS,
  JOUR = :JOUR,
  heure = :heure,
  IDRECORD = :IDRECORD,
  TN = :TN,
  TX = :TX,
  RT = :RT,
  RJ = :RJ,
  RN = :RN,
  DJ = :DJ,
  DT = :DT,
  HMN = :HMN,
  HMX = :HMX,
  ETP = :ETP,
  INS = :INS,
  FFM = :FFM,
  TSVM = :TSVM,
  GLOT = :GLOT,
  DD2 = :DD2,
  TDM = :TDM,
  TNSOL = :TNSOL,
  DXY = :DXY,
  HXY = :HXY
*)

  updatestr := updatestr + ' where IDSTATION = :OLD_IDSTATION and  ANNEE = :OLD_ANNEE and'
            +' MOIS = :OLD_MOIS and JOUR = :OLD_JOUR and heure =:old_heure';
  insertstr1 := insertstr1 +')';
  insertstr2 := insertstr2 +')';
  selectstr := selectstr+' from HECTEO50 Where (IDSTATION =:Station) and (ANNEE = :Annee) And (MOIS = :Mois) And (jour = :jour) and heure=:heure';

(*
  insert into HECTEO50
  (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD, TN, TX, RT, RJ, RN, DJ, DT,
   HMN, HMX, ETP, INS, FFM, TSVM, GLOT,DD2,TDM,TNSOL,DXY,HXY)
values
  (:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD, :TN, :TX, :RT, :RJ, :RN,
   :DJ, :DT, :HMN, :HMX, :ETP, :INS, :FFM, :TSVM, :GLOT,:DD2,:TDM,:TNSOL,:DXY,:HXY)
*)



  if idxStation <> 0 then
     begin
{$ifdef UseFIBFibPlus}
       TableMeteo := CreateQuery (self,TableMeteo,stAliasHector_Base,CtnSession,UserRegistry);
       with TpFIBDataset (TableMeteo) do
       begin
         Transaction.Active := true;
//         SelectSQL.Add('select * from HECTEO50 Where (IDSTATION =:Station) and (ANNEE = :Annee) And (MOIS = :Mois) And (jour = :jour) and heure=:heure');
//         InsertSQL := MADTEO.BTEO.InsertSQL;
//         UpdateSQL := MADTEO.BTEO.UpdateSQL;
         SelectSQL.Text := selectstr;
         InsertSQL.Text := insertstr1+' values '+insertstr2;
         UpdateSQL.Text := updatestr;
         Unidirectional := false;
         CachedUpdates := true;
{$ifdef UseFIB}
         with Params do
         begin
           AddName ('station',0);
           AddName ('annee',1);
           AddName ('mois',2);
           AddName ('jour',3);
           AddName ('Heure',4);
         end;
{$endif}
         Prepare;
       end;
{$endif}

       with TableMeteo do
       try
         for i := 1 to Meteo.Count-1 do
         begin
{$ifdef AppliHector}
          ProgressBarDlg(100*i/Meteo.Count);
{$endif}
           S := Meteo.Strings [i];
           Station := ExtractWordSp (idxStation,S,HeadSeparator);
           Annee := copy (ExtractWordSp (idxDate,S,FieldSeparator),1,4);
           Mois := copy (ExtractWordSp (idxDate,S,FieldSeparator),5,2);
           Jour := copy (ExtractWordSp (idxDate,S,FieldSeparator),7,2);
           Heure := copy (ExtractWordSp (idxDate,S,FieldSeparator),9,2);
           if Heure = '' then
              Heure := '0';
{$ifdef UseFIBFibPlus}
           Close;
           with TpFIBDataset (TableMeteo).Params do
           begin
             ByName ['Station'].AsString := Station;
             ByName ['Annee'].AsString := Annee;
             ByName ['Mois'].AsString := Mois;
             ByName ['Jour'].AsString := Jour;
             ByName ['Heure'].AsString := Heure;
           end;
           Open;

           if RecordCount <> 0 then
              begin
                Edit;
                MessageTravail ('Trouvé '+S);
              end
            else
              begin
                MessageTravail ('Créé '+S);

                Insert;
                try
                  FieldByName ('IdRecord').AsInteger:= _CreateAutoIncIdRecord (false,'HECTEO50',stAliasHector_base,UserRegistry);
                except
                end;
                FieldByName ('IdStation').AsString:= Station;
                FieldbyName ('Annee').AsString := Annee;
                FieldbyName ('Mois').AsString := Mois;
                FieldbyName ('Jour').AsString := Jour;
                FieldbyName ('Heure').AsString := Heure;
              end;
{$endif}
           try  //07/07 : saute directement à la fin
             try
               if RR <> 0 then
                  FieldbyName (stfldRT).Asinteger := Round (_Str2Real (ExtractWordSp2 (RR,S,FieldSeparator))*10);
             except
             end;
             try
               if TN <> 0 then
                  FieldbyName (stfldTN).AsInteger:=Round (_Str2Real (ExtractWordSp2 (TN,S,FieldSeparator))*10);
             except
             end;
             try
               if TX <> 0 then
                  FieldbyName (stfldTX).AsInteger:=Round (_Str2Real (ExtractWordSp2 (TX,S,FieldSeparator))*10);
             except
             end;
             try
               if INST <> 0then
                  FieldbyName ('INS').Asinteger:= _Str2Int (ExtractWordSp2 (INST,S,FieldSeparator));
             except
             end;
             try
               if (ETPMON <> 0) or (ETPGRILLE <> 0)then
                  FieldbyName ('ETP').Asinteger:= Round (_Str2Real (ExtractWordSp2 (ETPMON,S,FieldSeparator))*10);
             except
             end;
             try
               if FFM <> 0then
                  FieldbyName (stfldFFM).AsFloat:= _Str2Real (ExtractWordSp2 (FFM,S,FieldSeparator));
             except
             end;
             try
               if TSVM <> 0then
                  FieldbyName (stfldTSVM).AsFloat:= _Str2Real (ExtractWordSp2 (TSVM,S,FieldSeparator));
             except
             end;
             try
               if GLOT <> 0then
                  FieldbyName (stfldGLOT).AsInteger:= Round(_Str2Real (ExtractWordSp2 (GLOT,S,FieldSeparator)));
             except
             end;
             try
               if DD2 <> 0then
                  FieldbyName (stfldDD2).AsInteger:= Round(_Str2Real (ExtractWordSp2 (DD2,S,FieldSeparator)));
             except
             end;
             try
               if TDM <> 0then
                  FieldbyName (stfldTDM).AsInteger:= Round(_Str2Real (ExtractWordSp2 (TDM,S,FieldSeparator)));
             except
             end;
             try
               if TNSOL <> 0then
                  FieldbyName (stfldTNSOL).AsInteger:= Round(_Str2Real (ExtractWordSp2 (TNSOL,S,FieldSeparator)));
             except
             end;
             try
               if DXY <> 0then
                  FieldbyName (stfldDXY).AsInteger:= _Str2Int (ExtractWordSp2 (DXY,S,FieldSeparator));
             except
             end;
             try
               if HXY <> 0then
                  FieldbyName (stfldHXY).AsString:= ExtractWordSp2 (HXY,S,FieldSeparator);
             except
             end;
             try
               if HMN <> 0then
                  FieldbyName (stfldHMN).AsInteger:= Round(StrToFloat(ExtractWordSp2 (HMN,S,FieldSeparator)));
             except
             end;
             try
               if HMX <> 0then
                  FieldbyName (stfldHMX).AsString:= ExtractWordSp2 (HMX,S,FieldSeparator);
             except
             end;

             Post;
           except
             Post;
           end;
{$ifdef UseFIBFibPlus}
           try
             try
               TableMeteo.ApplyUpdates;
             except;
               TpFIBDataset (TableMeteo).Transaction.RollBack;
               TpFIBDataset (TableMeteo).Transaction.Active;
               Abort;
             end;
             TpFIBDataset (TableMeteo).Transaction.CommitRetaining;
             except
             end;
{$endif}


         end;
       except
         Cancel;
       end;
{$ifdef AppliHector}
       ProgressBarDlg(100);
{$endif}
       Result := true;
     end;
  finally
{$ifdef AppliHector}
    DesactiveProgressBarDlg;
{$endif}
    Meteo.Free;
    if tableMeteo <> nil then
       begin
         TableMeteo.Active := false;
         TableMeteo.Free;
       end;
  end;
  MessageTravail ('Transfert terminé');
end;

function TMadTEO.ImporterBSK(const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
var
  S : String;
  DateForm : string;
  DateDon : TDate;
  DS : char;
  Meteo : TStringList;
  i,j : integer;
  Station,Annee,Mois,Jour,Heure : string;
  wAnnee,wMois,wJour,wHeure : word;
  POSTE,DAT,DEC,HOR,RR,TN,TX,INST,ETPMON, QQ, FFM,TSVM,GLOT,DD2,TDM,TNSOL,HXY,DXY,hmn,hmx : byte;
  HH,UD4, UD6, UD8, UD9, U , T : byte;
  NbMots : byte;
{$ifdef UseFIBFibPlus}
  TableMeteo : TpFIBDataset;
{$endif}
  selectStr : string;
  insertStr1 : string;
  insertstr2 : string;
  updatestr : string;
  fldName : string;
  FieldSeparator : charSet;
  HeadSeparator : charSet;

const
  FieldSeparator1 = [';',' '];
  HeadSeparator1 = [';',' ','"'];
  FieldSeparator2 = [',',' '];
  HeadSeparator2 = [',',' ','"'];
(*
01/01/2000,-1,TX,9.8
01/01/2000,-1,TN,5.7
01/01/2000,-1,ITX,14.0
01/01/2000,-1,ITN,4.4
01/01/2000,-1,TM,7.4
01/01/2000,-1,UX,100.0
01/01/2000,-1,UN,95.0
01/01/2000,-1,IUX,23.9
01/01/2000,-1,IUN,14.6
01/01/2000,-1,UM,99.5
01/01/2000,-1,UD4,0.0
01/01/2000,-1,UD8,0.0
01/01/2000,-1,UD9,24.0
01/01/2000,-1,RR,1.0
01/01/2000,-1,RRX,5.0
01/01/2000,-1,IRRX,10.4
01/01/2000,-1,HH,24.0
01/01/2000,-1,RG,156
01/01/2000,-1,VT,33
01/01/2000,-1,VX,2.0
01/01/2000,-1,IVX,15.2
01/01/2000,-1,VN,0
01/01/2000,-1,VNE,0
01/01/2000,-1,VE,0
01/01/2000,-1,VSE,0
01/01/2000,-1,ETP,0.22
*)

function PrepareVariable (dataStr : string) : string;
begin
  Result := '';


  RR := 0;
  TN := 0;
  TX := 0;
  INST := 0;
  ETPMON := 0;
  FFM := 0;
  TSVM := 0;
  GLOT := 0;
  DD2 := 0;
  TDM := 0;
  TNSOL := 0;
  HXY := 0;
  DXY := 0;
  HMN := 0;
  HMX := 0;
  HH := 0;
  UD4 := 0;
  UD6 := 0;
  UD8 := 0;
  UD9 := 0;
  U := 0;
  T := 0;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldRR then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       RR := 4;
       fldName := stfldRR;
       fldName := stfldRT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldTN then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       TN := 4;
       fldName := stfldTN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldTX then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       TX := 4;
       fldName := stfldTX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if (ExtractWordSp (3,dataStr,HeadSeparator) = stfldINST) or
     (ExtractWordSp (3,dataStr,HeadSeparator) = stfldDI) then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       INST := 4;
       fldName := stfldINST;
       fldName := 'INS'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if (ExtractWordSp (3,dataStr,HeadSeparator) = stfldETPMON) or
     (ExtractWordSp (3,dataStr,HeadSeparator) = stfldETP) then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       ETPMON := 4;
       fldName := stfldETPMON;
       fldName := 'ETP'; // !!!
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldFFM then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       FFM := 4;
       fldName := stfldFFM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldTSVM then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       TSVM := 4;
       fldName := stfldTSVM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if (ExtractWordSp (3,dataStr,HeadSeparator) = stfldGLOT) or
     (ExtractWordSp (3,dataStr,HeadSeparator) = stfldRG) then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       GLOT := 4;
       fldName := stfldGLOT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldDD2 then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       DD2 := 4;
       fldName := stfldDD2;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldTDM then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       TDM := 4;
       fldName := stfldTDM;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldTNSOL then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       TNSOL := 4;
       fldName := stfldTNSOL;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldHXY then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       HXY := 4;
       fldName := stfldHXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldDXY then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       DXY := 4;
       fldName := stfldDXY;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if (ExtractWordSp (3,dataStr,HeadSeparator) = stfldHMN) or
  (ExtractWordSp (3,dataStr,HeadSeparator) = stfldUN) then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       HMN := 4;
       fldName := stfldHMN;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if (ExtractWordSp (3,dataStr,HeadSeparator) = stfldUX) or
      (ExtractWordSp (3,dataStr,HeadSeparator) = stfldHMX) then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       HMX := 4;
       fldName := stfldHMX;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldHH then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       HH := 4;
       fldName := stfldHH;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldUD4 then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       UD4 := 4;
       fldName := stfldUD4;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldUD6 then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       UD6 := 4;
       fldName := stfldUD6;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldUD8 then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       UD8 := 4;
       fldName := stfldUD8;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldUD9 then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       UD9 := 4;
       fldName := stfldUD9;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldU then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       U := 4;
       fldName := stfldU;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
  if ExtractWordSp (3,dataStr,HeadSeparator) = stfldT then
     begin
       Result := ExtractWordSp (3,dataStr,HeadSeparator);
       T := 4;
       fldName := stfldT;
       selectstr := selectstr+','+fldname;
       updatestr := updatestr+','+fldname+'=:'+fldname;
       insertstr1 := insertstr1+','+fldname;
       insertstr2 := insertstr2+',:'+fldname;
       exit;
     end;
end;


begin
  inherited;
  Result := false;
  FieldSeparator := [AFieldSeparator,' '];
  HeadSeparator := [AFieldSeparator,' ','"'];
  TableMeteo := nil;
  Meteo := TStringlist.Create;
  try
    Meteo.LoadFromFile (AFileName);
    if Meteo.Count = 0 then exit;


(*
update HECTEO50
set
  IDSTATION = :IDSTATION,
  ANNEE = :ANNEE,
  MOIS = :MOIS,
  JOUR = :JOUR,
  heure = :heure,
  IDRECORD = :IDRECORD,
  TN = :TN,
  TX = :TX,
  RT = :RT,
  RJ = :RJ,
  RN = :RN,
  DJ = :DJ,
  DT = :DT,
  HMN = :HMN,
  HMX = :HMX,
  ETP = :ETP,
  INS = :INS,
  FFM = :FFM,
  TSVM = :TSVM,
  GLOT = :GLOT,
  DD2 = :DD2,
  TDM = :TDM,
  TNSOL = :TNSOL,
  DXY = :DXY,
  HXY = :HXY
*)
    updatestr := 'update HECTEO50 set IDSTATION = :IDSTATION, ANNEE = :ANNEE, MOIS = :MOIS,'
                 +'JOUR = :JOUR, heure = :heure, IDRECORD = :IDRECORD';

    insertStr1 := 'insert into HECTEO50 (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD';
    InsertStr2 := '(:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD';
    selectstr := 'select IDSTATION, ANNEE, MOIS, JOUR,Heure,idrecord ';


(*
  insert into HECTEO50
  (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD, TN, TX, RT, RJ, RN, DJ, DT,
   HMN, HMX, ETP, INS, FFM, TSVM, GLOT,DD2,TDM,TNSOL,DXY,HXY)
values
  (:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD, :TN, :TX, :RT, :RJ, :RN,
   :DJ, :DT, :HMN, :HMX, :ETP, :INS, :FFM, :TSVM, :GLOT,:DD2,:TDM,:TNSOL,:DXY,:HXY)
*)


  Poste := STM.IDSTATION;
//  if POSTE <> 0 then
     begin
{$ifdef UseFIBFibPlus}
       TableMeteo := CreateQuery (self,TableMeteo,stAliasHector_Base,CtnSession,UserRegistry);
{$endif}

       with TableMeteo do
       try
         for i := 1 to Meteo.Count-1 do
         begin
           S := Meteo.Strings [i];

// Teste de la variable lue
    updatestr := 'update HECTEO50 set IDSTATION = :IDSTATION, ANNEE = :ANNEE, MOIS = :MOIS,'
                 +'JOUR = :JOUR, heure = :heure, IDRECORD = :IDRECORD';
    updatestr := 'update HECTEO50 set idrecord=:idrecord ';

    insertStr1 := 'insert into HECTEO50 (IDSTATION, ANNEE, MOIS, JOUR,Heure, IDRECORD';
    InsertStr2 := '(:IDSTATION, :ANNEE, :MOIS, :JOUR, :Heure,:IDRECORD';
    selectstr := 'select IDSTATION, ANNEE, MOIS, JOUR,Heure,idrecord ';
           if PrepareVariable (s) = '' then continue;

// Prepare le SQL

  updatestr := updatestr + ' where IDSTATION = :IDSTATION and  ANNEE = :ANNEE and'
            +' MOIS = :MOIS and JOUR = :JOUR and heure =:heure';
  insertstr1 := insertstr1 +')';
  insertstr2 := insertstr2 +')';
  selectstr := selectstr+' from HECTEO50 Where (IDSTATION =:Station) and (ANNEE = :Annee) And (MOIS = :Mois) And (jour = :jour) and heure=:heure';
       with TFIBDataset (TableMeteo) do
       begin
         Transaction.Active := true;
//         SelectSQL.Add('select * from HECTEO50 Where (IDSTATION =:Station) and (ANNEE = :Annee) And (MOIS = :Mois) And (jour = :jour) and heure=:heure');
//         InsertSQL := MADTEO.BTEO.InsertSQL;
//         UpdateSQL := MADTEO.BTEO.UpdateSQL;
         SelectSQL.Text := selectstr;
         InsertSQL.Text := insertstr1+' values '+insertstr2;
         UpdateSQL.Text := updatestr;
         Unidirectional := false;
         CachedUpdates := true;
{$ifdef UseFIB}
         with Params do
         begin
           AddName ('station',0);
           AddName ('annee',1);
           AddName ('mois',2);
           AddName ('jour',3);
           AddName ('Heure',4);
         end;
{$endif}
         Prepare;
       end;

           
           Station := ExtractFileName(AFileName);
           Station := ChangeFileExt(Station, '');
           DateDon := StrToDate(ExtractWordSp (1,S,FieldSeparator));
           DecodeDate(datedon,wAnnee,wmois,wjour);
           Annee := IntToStr(wannee);
           Mois := IntToStr(wmois);
           Jour := IntToStr(wjour);
           wHeure := StrToInt(ExtractWordSp (2,S,FieldSeparator))+1;
           Heure := IntToStr(wHeure);
           if Heure = '' then
              Heure := '0';
{$ifdef UseFIBFibPlus}
           Close;
           with TFIBDataset (TableMeteo).Params do
           begin
             ByName ['Station'].AsString := Station;
             ByName ['Annee'].AsString := Annee;
             ByName ['Mois'].AsString := Mois;
             ByName ['Jour'].AsString := Jour;
             ByName ['Heure'].AsString := Heure;
           end;
           Open;

           if RecordCount <> 0 then
              begin
                Edit;
                MessageTravail ('Trouvé '+S);
              end
            else
              begin
                MessageTravail ('Créé '+S);

                Insert;
                try
                  FieldByName ('IdRecord').AsInteger:= _CreateAutoIncIdRecord (false,'HECTEO50',stAliasHector_base,UserRegistry);
                except
                end;
                FieldByName ('IdStation').AsString:= Station;
                FieldbyName ('Annee').AsString := Annee;
                FieldbyName ('Mois').AsString := Mois;
                FieldbyName ('Jour').AsString := Jour;
                FieldbyName ('Heure').AsString := Heure;
              end;
{$endif}
           try  //07/07 : saute directement à la fin
             try
               if RR <> 0 then
                  FieldbyName (stfldRT).Asinteger := Round (_Str2Real (ExtractWordSp2 (RR,S,FieldSeparator))*10);
             except
             end;
             try
               if TN <> 0 then
                  FieldbyName (stfldTN).AsInteger:=Round (_Str2Real (ExtractWordSp2 (TN,S,FieldSeparator))*10);
             except
             end;
             try
               if TX <> 0 then
                  FieldbyName (stfldTX).AsInteger:=Round (_Str2Real (ExtractWordSp2 (TX,S,FieldSeparator))*10);
             except
             end;
             try
               if INST <> 0then
                  FieldbyName ('INS').Asinteger:= _Str2Int (ExtractWordSp2 (INST,S,FieldSeparator));
             except
             end;
             try
               if ETPMON <> 0then
                  FieldbyName ('ETP').Asinteger:= Round (_Str2Real (ExtractWordSp2 (ETPMON,S,FieldSeparator))*10);
             except
             end;
             try
               if FFM <> 0then
                  FieldbyName (stfldFFM).AsFloat:= _Str2Real (ExtractWordSp2 (FFM,S,FieldSeparator));
             except
             end;
             try
               if TSVM <> 0then
                  FieldbyName (stfldTSVM).AsFloat:= _Str2Real (ExtractWordSp2 (TSVM,S,FieldSeparator));
             except
             end;
             try
               if GLOT <> 0then
                  FieldbyName (stfldGLOT).AsInteger:= Round(_Str2Real (ExtractWordSp2 (GLOT,S,FieldSeparator)));
             except
             end;
             try
               if DD2 <> 0then
                  FieldbyName (stfldDD2).AsInteger:= Round(_Str2Real (ExtractWordSp2 (DD2,S,FieldSeparator)));
             except
             end;
             try
               if TDM <> 0then
                  FieldbyName (stfldTDM).AsInteger:= Round(_Str2Real (ExtractWordSp2 (TDM,S,FieldSeparator)));
             except
             end;
             try
               if TNSOL <> 0then
                  FieldbyName (stfldTNSOL).AsInteger:= Round(_Str2Real (ExtractWordSp2 (TNSOL,S,FieldSeparator)));
             except
             end;
             try
               if DXY <> 0then
                  FieldbyName (stfldDXY).AsInteger:= _Str2Int (ExtractWordSp2 (DXY,S,FieldSeparator));
             except
             end;
             try
               if HXY <> 0then
                  FieldbyName (stfldHXY).AsString:= ExtractWordSp2 (HXY,S,FieldSeparator);
             except
             end;
             try
               if HMN <> 0then
                  FieldbyName (stfldHMN).Asinteger := trunc (_Str2Real (ExtractWordSp2 (HMN,S,FieldSeparator)));
//                  FieldbyName (stfldHMN).AsString:= ExtractWordSp2 (HMN,S,FieldSeparator);
             except
             end;
             try
               if HMX <> 0then
                  FieldbyName (stfldHMX).Asinteger := trunc (_Str2Real (ExtractWordSp2 (HMX,S,FieldSeparator)));
//                  FieldbyName (stfldHMX).AsString:= ExtractWordSp2 (HMX,S,FieldSeparator);
             except
             end;
             try
               if HH <> 0then
                  FieldbyName (stfldHH).Asinteger := trunc (_Str2Real (ExtractWordSp2 (HH,S,FieldSeparator)));
//                  FieldbyName (stfldHMX).AsString:= ExtractWordSp2 (HMX,S,FieldSeparator);
             except
             end;
             try
               if U <> 0then
                  FieldbyName (stfldU).Asinteger := trunc (_Str2Real (ExtractWordSp2 (U,S,FieldSeparator)));
//                  FieldbyName (stfldHMX).AsString:= ExtractWordSp2 (HMX,S,FieldSeparator);
             except
             end;
             try
               if T <> 0then
                  FieldbyName (stfldT).Asinteger := trunc (_Str2Real (ExtractWordSp2 (T,S,FieldSeparator)));
//                  FieldbyName (stfldHMX).AsString:= ExtractWordSp2 (HMX,S,FieldSeparator);
             except
             end;
             try
               if UD4 <> 0then
//                  FieldbyName (stfldud4).Asinteger := _str2Real (ExtractWordSp2 (ud4,S,FieldSeparator));
                  FieldbyName (stfldud4).AsString:= ExtractWordSp2 (ud4,S,FieldSeparator);
             except
             end;
             try
               if UD6 <> 0then
//                  FieldbyName (stfldud4).Asinteger := _str2Real (ExtractWordSp2 (ud4,S,FieldSeparator));
                  FieldbyName (stfldUD6).AsString:= ExtractWordSp2 (ud6,S,FieldSeparator);
             except
             end;
             try
               if UD8 <> 0then
//                  FieldbyName (stfldud4).Asinteger := _str2Real (ExtractWordSp2 (ud4,S,FieldSeparator));
                  FieldbyName (stfldUD8).AsString:= ExtractWordSp2 (UD8,S,FieldSeparator);
             except
             end;
             try
               if UD9 <> 0then
//                  FieldbyName (stfldud4).Asinteger := _str2Real (ExtractWordSp2 (ud4,S,FieldSeparator));
                  FieldbyName (stfldUD9).AsString:= ExtractWordSp2 (UD9,S,FieldSeparator);
             except
             end;

             Post;
           except
             Post;
           end;
{$ifdef UseFIBFibPlus}
           try
             try
               TableMeteo.ApplyUpdates;
             except;
               TFIBDataset (TableMeteo).Transaction.RollBack;
               TFIBDataset (TableMeteo).Transaction.Active;
               Abort;
             end;
             TFIBDataset (TableMeteo).Transaction.Commit;
             except
             end;
{$endif}

           TableMeteo.Close;
         end;
       except
         Cancel;
       end;
       Result := true;
     end;
  finally
    Meteo.Free;
    if tableMeteo <> nil then
       begin
         TableMeteo.Active := false;
         TableMeteo.Free;
       end;
  end;
  MessageTravail ('Transfert terminé');
end;


class function TMADTEO.ExcuteImport (const AFileName : string; UserRegistry : boolean;CtnSession : TCtnSession; AFieldSeparator : char; AsService :boolean) : boolean;
var
  TEO : TMAdTEO;

begin
  TEO := TMAdTEO.Create(nil);
  try
    TEO.Prepare;
    Result := TEO.Importer (aFileName,UserRegistry,CtnSession,AFieldSeparator,asService);
  finally
    TEO.Free;
  end;
end;

procedure TMADTEO.ExportListeStationsSHP(aDataset: TDataset);
var
  AShapeList : TSVOShapeList;
  commune : TCtnCommunes;
  sh : TSVOPointShape;
  fl : TSVODataField;
  p : TDoublePoint;
  oldActive : boolean;
  oldRecno : integer;

begin
  inherited;
  oldActive := aDataset.Active;

  Commune := TCtnCommunes.CreateWithDataset(self);
  AShapeList := TSVOShapeList.Create;
  try
    with AShapeList do
    begin
       Source := 'Nouvelle couche';
       ShapeType := stPoint; // stLabel
       CalculateMetrics := false;
       with GraphicStyles do
       begin
         Mark := ptCircle;
         MarkSize := 12;
         MarkFill := true;
         Pen.Color := clGreen;
         Brush.Color := Pen.Color;
       end;
    end;

    with AShapeList.DataFields do
    begin
      fl := AddField;
      fl.FieldName := 'idstation';
      fl.Caption := 'idstation';
      fl.FieldType := ctString;
      fl.Size := 8;

      fl := AddField;
      fl.FieldName := 'commune';
      fl.Caption := 'commune';
      fl.FieldType := ctString;
      fl.Size := 100;

      fl := AddField;
      fl.FieldName := 'nom';
      fl.Caption := 'nom';
      fl.FieldType := ctString;
      fl.Size := 100;

      fl := AddField;
      fl.FieldName := 'codeinsee';
      fl.Caption := 'codesinsee';
      fl.FieldType := ctString;
      fl.Size := 5;

      fl := AddField;
      fl.FieldName := 'type_sta';
      fl.Caption := 'type_sta';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'gestion';
      fl.Caption := 'gestion';
      fl.FieldType := ctString;
      fl.Size := 60;

      fl := AddField;
      fl.FieldName := 'proprio';
      fl.Caption := 'proprio';
      fl.FieldType := ctString;
      fl.Size := 60;
    end;


    oldRecno := aDataset.Recno;
    aDataset.DisableControls;
    with aDataset do
    while not Eof do
    begin
      if FieldByName('codeinsee') <> nil then
         if FieldByName('codeinsee').AsInteger <> 0 then
            begin
              Commune.CodeInsee := FieldByName('codeinsee').AsInteger;
              Commune.Load;
            end;

      if (commune.Codeinsee = 0) and (FieldByName('commune') <> nil) then
         begin
           Commune.Nom := FieldByName('commune').AsString;
           Commune.Locate ('nom');
         end;

      sh := AShapeList.NewShape as TSVOPointShape;
      if FieldByName('latitude').AsFloat <> 0  then
         p.y := FieldByName('latitude').AsFloat
       else
         p.y := commune.Latitude;
      if FieldByName('longitude').AsFloat <> 0  then
         p.x := FieldByName('longitude').AsFloat
       else
         p.x := Commune.Longitude;

      sh.DataPoint := p;

      if FieldByName('commune') <> nil then
         sh.FieldByName('commune').AsString := FieldByName('commune').AsString;
      if FieldByName('idstation') <> nil then
         sh.FieldByName('idstation').AsString := FieldByName('idstation').AsString;
      if FieldByName('nom') <> nil then
         sh.FieldByName('nom').AsString := FieldByName('nom').AsString;
(*
      if FieldByName('description') <> nil then
         sh.FieldByName('descript').AsString := FieldByName('description').AsString;
*)

      if FieldByName('idtype') <> nil then
         sh.FieldByName('type_sta').Asstring := Dictionnaires.IdToLibelle (Stm,'idType', FieldByName('idtype').AsInteger,'');
      if FieldByName('Idgestionnaire') <> nil then
         sh.FieldByName('gestion').Asstring := Dictionnaires.IdToLibelle (stm,'Idgestionnaire', FieldByName('Idgestionnaire').AsInteger,'');
      if FieldByName('Proprietaire') <> nil then
         sh.FieldByName('proprio').Asstring := FieldByName('Proprietaire').AsString;
      if FieldByName('variables_disponibles') <> nil then
         sh.FieldByName('var').AsString := FieldByName('variables_disponibles').AsString;

      Commune.codeinsee := 0;
      Next;
    end;


  IF GISSaveDialog.Execute THEN
     BEGIN
       GISReadWrite.FileType := sftArcView;
       GISReadWrite.ShapeList := AShapeList;
       GISReadWrite.ImportFileName := AShapeList.Source;
       GISReadWrite.ExportFileName := GISSaveDialog.FileName;
       Screen.Cursor := crHourGlass;
       TRY
         GISReadWrite.WriteFile;
       FINALLY
         Screen.Cursor := crDefault;
       END;
     END;

  finally
    Commune.Free;
    aDataset.Recno := oldRecno;
    aDataset.EnableControls;
    if not oldActive then
       aDataset.Close;
    AShapeList.Free;
  end;
end;



procedure TMadTEO.BackgroundWorkerWorkComplete(Worker: TBackgroundWorker; Cancelled: Boolean);
var
  s : string;

begin
  if Cancelled then
    S := 'Cancelled'
  else
    S := 'Terminated';
end;

procedure TMadTEO.BackgroundWorkerWork(Worker: TBackgroundWorker);
begin
  // if user has requested a cancellation
  if Worker.CancellationPending then
     begin
      // accept the cancellation
       Worker.AcceptCancellation;
      // and stop
       exit;
     end;
   // traitement du Thread

end;

procedure TMadTEO.BackgroundWorkerWorkFeedback(Worker: TBackgroundWorker; FeedbackID, FeedbackValue: Integer);
begin
end;

(*
procedure TMadTEO.btnBrowseClick(Sender: TObject);
var
  Directory: String;
begin
    // if worker thread is still processing the old directrory
    if BackgroundWorker.IsWorking then
    begin
      // inform user we are cancelling the last operation
      StatusBar.SimpleText := 'Cancelling...';
      // cancel the operation
      BackgroundWorker.Cancel;
      // and wait for worker to stop
      BackgroundWorker.WaitFor;
    end;
   BackgroundWorker.Execute;
end;
*)

end.
