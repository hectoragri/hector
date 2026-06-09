{ 23/09/2005 16:13:04 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 22/08/2005 18:52:22 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/08/2005 18:17:25 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 03/08/2005 17:15:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 10/06/2005 17:45:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 10/06/2005 15:31:10 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 09/06/2005 15:37:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 02/11/2004 09:40:54 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 18/12/2001 15:49:52 (GMT+1:00) > [sysdba on DELLXPS450_HE] checked in   }
unit UDescSpaceForm;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  IniManager, JPSplitr, ComCtrls, CtnListView, ToolWin, DBCtrls, StdCtrls,
  ExtCtrls,Math, HeCtn, ObjetsBlocDefEssai,
  ObjetsEssaiLib,ObjetsStat1Lib,ObjetsStat2Lib, EnhListView, ExtListView,
  sdl_plot3d,
  sdl_numlab,
  sdl_rchart, Buttons, Grids,
  sdl_ntabed,
  sdl_numio, sdl_colsel,
  sdl_sdlbase,
  sdl_vector,
  Menus, JvExExtCtrls, JvNetscapeSplitter;

type
  TDescSpaceDlg = class(TForm)
    Panel1: TPanel;
    Label1: TLabel;
    DBText1: TDBText;
    BarRequetes: TToolBar;
    btnFermer: TToolButton;
    ListeDonnees: TCtnListView;
    IniManager: TIniManager;
    Panel2: TPanel;
    GroupBox1: TGroupBox;
    ScrollBox1: TScrollBox;
    lbDonnee: TLabel;
    Panel3: TPanel;
    Panel4: TPanel;
    Label4: TLabel;
    lblSmooth: TLabel;
    Label6: TLabel;
    GroupBox2: TGroupBox;
    SpeedButton4: TSpeedButton;
    SpeedButton5: TSpeedButton;
    SpeedButton6: TSpeedButton;
    SBGrayScale: TSpeedButton;
    SBStandardColors: TSpeedButton;
    Cshigh: TColSel;
    csmid: TColSel;
    Cslow: TColSel;
    NIOSmooth: TNumIO;
    NIONumNb: TNumIO;
    RGWeighting: TRadioGroup;
    NIOResol: TNumIO;
    RGColorScale: TRadioGroup;
    Panel6: TPanel;
    PC: TPageControl;
    TSData: TTabSheet;
    TEData: TNTabEd;
    TSColorMap: TTabSheet;
    Label8: TLabel;
    RCCPlot: TRChart;
    Panel5: TPanel;
    NLXCoord: TNumLab;
    NLYCoord: TNumLab;
    NLZCoord: TNumLab;
    Label2: TLabel;
    Label3: TLabel;
    Label7: TLabel;
    CBoxShowData: TCheckBox;
    TS3DPlot: TTabSheet;
    Label10: TLabel;
    Plot3D: TPlot3D;
    Panel7: TPanel;
    NLabZ: TNumLab;
    NLabX: TNumLab;
    Label11: TLabel;
    NLabMag: TNumLab;
    SBReset: TSpeedButton;
    NLabZScale: TNumLab;
    ScrBarAngleZ: TScrollBar;
    ScrBarAngleX: TScrollBar;
    CSelGrid: TColSel;
    ScrBarMagnif: TScrollBar;
    CBoxMesh: TCheckBox;
    ScrBarSclZ: TScrollBar;
    Panel8: TPanel;
    RCColCode: TRChart;
    popMenPlot3D: TPopupMenu;
    Rotate1: TMenuItem;
    Pan1: TMenuItem;
    Zoom1: TMenuItem;
    RotateandZoom1: TMenuItem;
    RotXOnly1: TMenuItem;
    RotZOnly1: TMenuItem;
    ColorDialog: TColorDialog;
    TSStatistiques: TTabSheet;
    CBoxAutoCalc: TCheckBox;
    BButExecute: TBitBtn;
    chkBrute: TRadioButton;
    chkAjuste: TRadioButton;
    chkResidus: TRadioButton;
    btnCopier: TToolButton;
    chkEffetSol: TRadioButton;
    TimerAffichage: TTimer;
    JPSplitter1: TJvNetscapeSplitter;
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnFermerClick(Sender: TObject);
    procedure ListeDonneesClick(Sender: TObject);
    procedure chkResidusClick(Sender: TObject);
    procedure XEditChange(Sender: TObject);
    procedure SpeedButton1Click(Sender: TObject);
    procedure SpeedButton2Click(Sender: TObject);
    procedure SpeedButton3Click(Sender: TObject);
    procedure SBGrayScaleClick(Sender: TObject);
    procedure SBStandardColorsClick(Sender: TObject);
    procedure BButExecuteClick(Sender: TObject);
    procedure RCCPlotMouseMoveInChart(Sender: TObject; InChart: Boolean; Shift: TShiftState; rMousePosX, rMousePosY: Double);
    procedure RGWeightingClick(Sender: TObject);
    procedure CBoxShowDataClick(Sender: TObject);
    procedure BButExitClick(Sender: TObject);
    procedure ScrBarAngleXChange(Sender: TObject);
    procedure ScrBarAngleZChange(Sender: TObject);
    procedure ScrBarMagnifChange(Sender: TObject);
    procedure ScrBarSclZChange(Sender: TObject);
    procedure CSelHighChange(Sender: TObject);
    procedure CselMidChange(Sender: TObject);
    procedure CSelLowChange(Sender: TObject);
    procedure SBResetClick(Sender: TObject);
    procedure CSelGridChange(Sender: TObject);
    procedure CBoxMeshClick(Sender: TObject);
    procedure Rotate1Click(Sender: TObject);
    procedure Pan1Click(Sender: TObject);
    procedure Zoom1Click(Sender: TObject);
    procedure RotateandZoom1Click(Sender: TObject);
    procedure RotXOnly1Click(Sender: TObject);
    procedure RotZOnly1Click(Sender: TObject);
    procedure Plot3DMouseAction(Sender: TObject; var CenterX,
      CenterY: Integer; var RotXAngle, RotZAngle, Magnification: Double;
      Shift: TShiftState);
    procedure Plot3DBeforeRenderPolygon(Sender: TObject;
      Canvas: TCanvas; var Handled: Boolean; CellX, CellY: Integer;
      quad: TQuad; var color: TColor);
    procedure Plot3DBeforeDrawScaleLabel(Sender: TObject;
                                         Canvas: TCanvas;
                                         ScaleType: Tp3ScaleKind;
                                         var CurrentTickLabel: string;
                                         ChartX, ChartY: integer);
    procedure FormResize(Sender: TObject);
    procedure NewCalcNeededAfterClick(Sender: TObject);
    procedure TEDataChange(Sender: TObject);
    procedure CBoxEditDataAllowedClick(Sender: TObject);
    procedure Plot3DMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnCopierClick(Sender: TObject);
    procedure TimerAffichageTimer(Sender: TObject);
  private
    Varix    : array[1..3] of integer; { index of selected variables }
    mins, maxs : array[1..3] of double;
    { Déclarations privées }
    ESSAI:TCtnDefEssai;
    IdDonnee : integer;
    FTableauCalcul : TTabStat;
    fTypeDonnee : integer;
    fRes : integer;
    fNumNb : integer;
    fSmooth : double;
    procedure CalculeValeurs;
    procedure ChargeValeurs(Control:TRadioButton);
    function  CalcColorCoding (value: double): TColor;
    procedure DisplayColorCoding;
    procedure DisplayPlots;
    procedure NewCalcNeeded;
    procedure ChargeGraphique;
  public
    { Déclarations publiques }
  end;


implementation

{$R *.DFM}

uses
   ClipBrd,
   UMAD,Constantes, UMAP,
   sdl_math2, sdl_filesys, sdl_matrix;


procedure TDescSpaceDlg.FormDestroy(Sender: TObject);
begin
  IniManager.Close;
end;

procedure TDescSpaceDlg.FormShow(Sender: TObject);
var
  i, j : Integer;

begin
  pc.ActivePage := TSColorMap;
  RCCOlCode.SuppressPaint := true;
  RCCPlot.SuppressPaint := true;
  Plot3D.SuppressPaint := true;

  SBStandardColorsClick(Sender);
  IniManager.Open;

  Essai := MAD.Ess;  //assigne BlocDefessai  du MAD
  Essai.Donnees.load; //charge liste des descriptifs des variables TYP
  Essai.ListeTravail.CreeDonneeCalculee(Essai.Donnees,false);
  Essai.ListeTravail.AsListItems (ListeDonnees,false,true);
  Essai.ListeTravail.CreeDescriptionCalcul (essai);
  if not Essai.Allocated then
     Essai.LoadAll;

  Essai.ChargeTableauValeurDonnee;

  NIOResol.Value := Essai.NombreLignes*ESSAI.NombreColonnes*2;
  NIOResol.Value := Essai.NombreLignes*10;
  if NIOResol.Value > 100 then
     NIOResol.Value := 100;

  varix[1] := 1;
  varix[2] := 2;
  varix[3] := 3;
  TEData.ColName[varix[1]] := 'Ligne';
  TEData.ColName[varix[2]] := 'Colonne';
  TEData.ColName[varix[3]] := 'Valeurs';
  NLXCoord.LeftText := TEData.ColName[varix[1]];
  NLYCoord.LeftText := TEData.ColName[varix[2]];
  NLZCoord.LeftText := TEData.ColName[varix[3]];
  TEdata.PopupDMask := 0;
  BButExecute.Enabled := false;
  TEData.NrOfRows := Essai.Description.Lignes*Essai.Description.Colonnes;

  if Essai.ListeTravail.CountElement > 0 then
     ListeDonnees.itemindex := 0;

  ListeDonneesClick(self);
end;

procedure TDescSpaceDlg.btnFermerClick(Sender: TObject);
begin
  Close;
end;

procedure TDescSpaceDlg.ListeDonneesClick(Sender: TObject);
var
  i : integer;

begin
//
  IdDonnee := ListeDonnees.itemindex+1;
//  lbDonnee.Caption := Essai.ListeTravail[idDonnee].LibelleDonnee;
  with Essai.ListeTravail[idDonnee] do
  begin
    lbDonnee.Caption := LibelleDonnee;

(*
    if LgParc * SurfaceParcelle(IdM2) <> 0 then
       Panel3d.LsurH := LgParc/(SurfaceParcelle(IdM2)/LgParc)
     else
       Panel3d.LsurH := 1;
*)
  end;
  fTypeDonnee := 0;
  CalculeValeurs;
  ChargeGraphique;
  RCCOlCode.SuppressPaint := false;
  RCCPlot.SuppressPaint := false;
  Plot3D.SuppressPaint := false;
end;

procedure TDescSpaceDlg.ChargeGraphique;
var
  i,col : integer;
  k,l : integer;
  v : double;
  nbd : integer;

begin
  if Essai = nil then exit;
  if ChkEffetSol.Checked then
     begin
       if fTypeDonnee <> 3 then
          ChargeValeurs(ChkEffetsol);
       fTypeDonnee := 3;
       col := 2;
     end
  else
  if ChkResidus.Checked then
     begin
       if fTypeDonnee = 3 then
          ChargeValeurs(chkResidus);
       fTypeDonnee := 2;
       col := 2;
     end
   else
    begin
       if fTypeDonnee = 3 then
          ChargeValeurs(chkAjuste);
      fTypeDonnee := 1;
      col := 1;
    end;

  nbd := 0;
  TEData.Clear;
  TEData.NrOfRows := Essai.Description.Lignes*Essai.Description.Colonnes;
  with fTableauCalcul do
  for I := 1 to FNbLignes do
  begin
    if ParcelleUtile [I] then
       begin
         inc(Nbd);
         k := ValeurColonne [I];
         l := ValeurLigne [I];
         if col = 1 then
            v := ValeurVariable[i]
          else
            v := ValeurResidu[i];
         TEData[1,nbd] := k;
         TEData[2,nbd] := l;
         TEData[3,nbd] := v;
       end;
  end;
  TEData.NrOfRows := Nbd;
  NewCalcNeeded;
end;

procedure TDescSpaceDlg.ChargeValeurs(Control:TRadioButton);
begin
  if Essai.Statistique is TStatDispSpatial then
     begin
       if Control = ChkEffetSol then
          TStatDispSpatial (Essai.Statistique).ChargeEffetSol
        else
          TStatDispSpatial (Essai.Statistique).ChargeResidus;
     end;
end;

procedure TDescSpaceDlg.CalculeValeurs;
var
  oldCursor : TCursor;

begin
  oldCursor := Screen.Cursor;
  Screen.Cursor := crHourGlass;
  try
    FTableauCalcul := nil;
    if IdDonnee <= 0 then exit;
    Essai.DeAlloueStatistique;
    if Essai.VerifieDispositif (IdDonnee) then
       begin
         Essai.AlloueStatistique (nil,IdDonnee);
         Essai.Statistique.SetDonneeEnCours (IdDonnee,Essai.ListeTravail [IdDonnee].CalculeStatistique);

         if Essai.Statistique.CalculeAnalyse then
            with Essai,Description,
                 TStatDispBase (Statistique),ListeFacteurs.Facteur [FacteursReels] do
            begin
              FTableauCalcul := Tableaucalcul;
              FTableauCalcul.ValeurDM := Essai.ListeTravail [IdDonnee].ValeurDonneeManquante;
            end;
       end;
  finally
    Screen.Cursor := oldCursor;
  end;
end;

procedure TDescSpaceDlg.chkResidusClick(Sender: TObject);
begin
  ChargeGraphique;
end;

procedure TDescSpaceDlg.XEditChange(Sender: TObject);
begin
  ChargeGraphique;
end;


(******************************************************************************)
function TDescSpaceDlg.CalcColorCoding (value: double): TColor;
(******************************************************************************)

var
  BlueLow  : integer;
  BlueHigh : integer;
  RedLow   : integer;
  RedHigh  : integer;
  GreenLow : integer;
  GreenHigh: integer;

begin
  if value < RCColCode.Scale1X.RangeLow then
     value := RCColCode.Scale1X.RangeLow;
  if value > RCColCode.Scale1X.RangeHigh then
     value := RCColCode.Scale1X.RangeHigh;
  value := (value-RCColCode.Scale1X.RangeLow)/(RCColCode.Scale1X.RangeHigh-RCColCode.Scale1X.RangeLow);
  if value < 0.5 then
     begin
       blueLow := (CSLOW.SelCOlor shr 16) and $FF;
       blueHigh := (CSMid.SelCOlor shr 16) and $FF;
       GreenLow := (CSLOW.SelCOlor shr 8) and $FF;
       GreenHigh := (CSMid.SelCOlor shr 8) and $FF;
       RedLow := CSLOW.SelColor and $000000FF;
       RedHigh := CSMid.SelColor and $000000FF;
     end
   else
    begin
      value := value-0.5;
      blueLow := (CSMid.SelCOlor shr 16) and $FF;
      blueHigh := (CSHigh.SelCOlor shr 16) and $FF;
      GreenLow := (CSMid.SelCOlor shr 8) and $FF;
      GreenHigh := (CSHigh.SelCOlor shr 8) and $FF;
      RedLow := CSMid.SelCOlor and $FF;
      RedHigh := CSHigh.SelCOlor and $FF;
    end;
  CalcColorCoding := rgb (round(RedLow+2*value*(RedHigh-RedLow)),
                        round(GreenLow+2*value*(GreenHigh-GreenLow)),
                        round(BlueLow+2*value*(BlueHigh-BlueLow)));
end;


(******************************************************************************)
procedure TDescSpaceDlg.DisplayColorCoding;
(******************************************************************************)
const
  resolution = 500;

var
  step     : double;
  col      : TColor;
  BlueLow  : integer;
  BlueHigh : integer;
  RedLow   : integer;
  RedHigh  : integer;
  GreenLow : integer;
  GreenHigh: integer;
  i        : integer;

begin
  RCColCode.ClearGraf;
  RcColCode.Scale1X.LabelType := ftNum;
  RcColCode.Caption := 'Codage des couleurs';
  RcColCode.Scale1X.Caption := TEData.ColName[varix[3]];
  RCColCode.LineWidth := 3;
  Step := (RCColCode.Scale1X.RangeHigh - RcColCode.Scale1X.RangeLow)/resolution;
  blueLow := (CSLOW.SelCOlor shr 16) and $FF;
  blueHigh := (CSMid.SelCOlor shr 16) and $FF;
  GreenLow := (CSLOW.SelCOlor shr 8) and $FF;
  GreenHigh := (CSMid.SelCOlor shr 8) and $FF;
  RedLow := CSLOW.SelColor and $000000FF;
  RedHigh := CSMid.SelColor and $000000FF;
  for i:=1 to (Resolution div 2) do
  begin
    col := round(redLow+2.0*(i-1)*(redHigh-redLow)/Resolution) +
         256*round(GreenLow+2*(i-1)*(greenHigh-greenLow)/Resolution) +
         65536*round(BlueLow+2*(i-1)*(blueHigh-blueLow)/Resolution);
    RCColCode.DataColor := col;
    RCColCode.Line (RCColCode.Scale1X.RangeLow+(i-1)*Step,0,RCColCode.Scale1X.RangeLow+(i-1)*Step,1);
  end;
  blueLow := (CSMid.SelCOlor shr 16) and $FF;
  blueHigh := (CSHigh.SelCOlor shr 16) and $FF;
  GreenLow := (CSMid.SelCOlor shr 8) and $FF;
  GreenHigh := (CSHigh.SelCOlor shr 8) and $FF;
  RedLow := CSMid.SelCOlor and $FF;
  RedHigh := CSHigh.SelCOlor and $FF;
  for i:=1 to Resolution div 2 do
  begin
    col := round(redLow+2.0*(i-1)*(redHigh-redLow)/Resolution) +
         256*round(GreenLow+2*(i-1)*(greenHigh-greenLow)/Resolution) +
         65536*round(BlueLow+2*(i-1)*(blueHigh-blueLow)/Resolution);
    RCColCode.DataColor := col;
    RCColCode.Line (RCColCode.Scale1X.RangeLow+(i-1+Resolution div 2)*Step,0,
                  RCColCode.Scale1X.RangeLow+(i-1+Resolution div 2)*Step,1);
  end;
  RCColCode.ShowGraf;
end;



(******************************************************************************)
procedure TDescSpaceDlg.DisplayPlots;
(******************************************************************************)

const
  RimPercent = 0.02;

var
  dx         : double;
  i, j       : integer;
  z          : double;
  diffx      : double;
  diffy      : double;
  success    : boolean;
  TargetVec  : TVector;
  InVec      : TVector;
  AuxMat     : TMatrix;
  MaxAct     : double;
  q1, q2, q3 : double;
  dbar       : double;
  Means      : TVector;
  StdDevs    : TVector;


begin
  fRes := round(NIOResol.Value);
  fNumNb := round(NIONumNb.Value);
  fSmooth := NIOSmooth.Value;
  Screen.Cursor := crHourGlass;
  Application.ProcessMessages;
  InVec := TVector.Create (nil);
  InVec.Resize(2);
  RCCplot.ClearGraf;
  TEData.Data.NumericData.MinMax (varix[1],1,varix[1],TEData.NrOfRows,
                                      mins[1], maxs[1]);
  TEData.Data.NumericData.MinMax (varix[2],1,varix[2],TEData.NrOfRows,
                                      mins[2], maxs[2]);
  TEData.Data.NumericData.MinMax (varix[3],1,varix[3],TEData.NrOfRows,
                                      mins[3], maxs[3]);
  TEData.Data.NumericData.Quartiles (varix[3],1,varix[3],TEData.NrOfRows,
                                        Q1, Q2, Q3);
  for i:=1 to 3 do
    if Mins[i] = Maxs[i] then
        begin
          Mins[i] := Mins[i] - 0.1;
          Maxs[i] := Maxs[i] + 0.1;
        end;

  RCCplot.Scale1X.RangeLow := mins[1]-(Maxs[1]-Mins[1])*RimPercent;
  RCCplot.Scale1X.RangeHigh := Maxs[1]+(Maxs[1]-Mins[1])*RimPercent;

  RCCplot.Scale1Y.RangeLow := mins[2]-(Maxs[2]-Mins[2])*RimPercent;
  RCCplot.Scale1Y.RangeHigh := Maxs[2]+(Maxs[2]-Mins[2])*RimPercent;

  case RGColorScale.ItemIndex of
    0 : begin
      RCColCode.Scale1X.RangeLow := mins[3];
      RCColCode.Scale1X.RangeHigh := Maxs[3];
      end;
    1 : begin
      RCColCode.Scale1X.RangeLow := Q2-abs(Q3-Q1);
      RCColCode.Scale1X.RangeHigh := Q2+abs(Q3-Q1);
      end;
  end;
  diffx := (RCCplot.Scale1X.RangeHigh-RCCplot.Scale1X.RangeLow)/fres;
  diffy := (RCCplot.Scale1Y.RangeHigh-RCCplot.Scale1Y.RangeLow)/fres;

  AuxMat := TMatrix.Create (nil);
  AuxMat.Resize (2, TEData.Data.NrOfRows);
  AuxMat.CopyFrom (TEData.Data.NumericData, VarIx[1], 1, VarIx[1], TEData.Data.NrOfRows, 1, 1);
  AuxMat.CopyFrom (TEData.Data.NumericData, VarIx[2], 1, VarIx[2], TEData.Data.NrOfRows, 2, 1);

  Means := TVector.Create (nil);
  Means.Resize(2);
  StdDevs := TVector.Create (nil);
  StdDevs.Resize(2);
  AuxMat.StandardizeColumns (Means, StdDevs);
  if StdDevs[1] = 0 then
     StdDevs[1] := 1.0;
  if StdDevs[2] = 0 then
     StdDevs[2] := 1.0;
  TargetVec := TVector.Create (nil);
  TargetVec.Resize(TEData.Data.NrOfRows);
  TEData.Data.NumericData.CopyColToVec (TargetVec, varix[3], 1, TEData.Data.NrOfRows);

  RcColCode.DataColor := clBlue;
  RcColCode.FillColor := clBlue;
  RcColCode.ClearGraf;
  RcColCode.Scale1X.LabelType := ftNoFigs;
  RcColCode.Caption := '... interpolation des valeurs 3D';
  dx := (RcColCode.Scale1X.RangeHigh-RcColCode.Scale1X.RangeLow)/fres;
  RcCPlot.Classdefault := 0;

  Plot3D.SuppressPaint := true;
  Plot3D.ColorLow := CalcColorCoding (Mins[3]);
  Plot3D.ColorMid := CalcColorCoding ((RCColCode.Scale1X.RangeLow+RCColCode.Scale1X.RangeHigh)/2);
  Plot3D.ColorHigh := CalcColorCoding (Maxs[3]);

  Plot3D.Gridmat.Resize (fres, fres); // setup size of Plot3D grid
  for i:=1 to fres do
  begin
    RcColCode.Rectangle (RcColCode.Scale1X.RangeLow+(i-1)*dx,0,RcColCode.Scale1X.RangeLow+i*dx,1);
    RCColCode.ShowGraf;
    Application.ProcessMessages;
    for j:=1 to fres do
    begin
      InVec.Elem[1] := RCCplot.Scale1X.RangeLow + i*(RCCplot.Scale1X.RangeHigh-RCCplot.Scale1X.RangeLow)/fres;
      InVec[1] := (InVec[1]-Means[1])/StdDevs[1];
      InVec.Elem[2] := RCCplot.Scale1Y.RangeLow + j*(RCCplot.Scale1Y.RangeHigh-RCCplot.Scale1Y.RangeLow)/fres;
      InVec[2] := (InVec[2]-Means[2])/StdDevs[2];
      EstimateByKNN (AuxMat,                       // TrnMat: TMatrix;
                   TargetVec,
                   round(NIONumNb.Value),        // kn: integer;
                   TKnnWMode(RGWeighting.ItemIndex), // WeightingMode: TKnnWMode;
                   NIOSmooth.Value,
                   Invec,
                   z,                            // EstTarget: double;
                   dbar);                        // var EstMeanDist: double);
      RCCplot.DataColor := CalcColorCoding (z);
      RCCplot.FillColor := RCCplot.DataColor;
                       // trick to store height in RCPlot tag data (asingle and alongint are physically the same)
      RCCPlot.DataTag := round(1000*z);
                       // plot grid element of contour plot
      RCCPlot.Rectangle (RCCplot.Scale1X.RangeLow+i/fres*(RCCplot.Scale1X.RangeHigh-RCCplot.Scale1X.RangeLow)-DiffX,
                       RCCplot.Scale1Y.RangeLow+j/fres*(RCCplot.Scale1Y.RangeHigh-RCCplot.Scale1Y.RangeLow)-DiffY,
                       RCCplot.Scale1X.RangeLow+i/fres*(RCCplot.Scale1X.RangeHigh-RCCplot.Scale1X.RangeLow)+DiffX,
                       RCCplot.Scale1Y.RangeLow+j/fres*(RCCplot.Scale1Y.RangeHigh-RCCplot.Scale1Y.RangeLow)+DiffY);
      Plot3D.GridMat.Elem[fres-i+1,j] := z;         // load 3D plot grid element (unscaled in meters)
    end;
  end;

  Plot3D.SetRange (Maxs[1], Mins[1], Mins[2], Maxs[2], Mins[3], Maxs[3]);
  ScrBarSclZChange (nil);
  Plot3D.ColorScaleLow := Mins[3];
  Plot3D.ColorScaleHigh := Maxs[3];
  Plot3D.SuppressPaint := false;

  RcCPlot.RemoveItemsByClass (99);  // remove any previous sensor data points
  if CBoxShowData.Checked then
     begin
       RcCPlot.Classdefault := 99;     // display sensor data
       RcCPlot.DataColor := clBlack;
       for i:=1 to TEData.Data.NrOfRows do
         RCCPlot.MarkAt (TEData.Data[varix[1],i],TEData.Data[varix[2],i],7);
     end;
  RCCplot.Scale1X.Caption := TEData.ColName[varix[1]];
  RCCplot.Scale1X.Caption := TEData.ColName[varix[2]];
  RCCPlot.SHowGraf;
  Means.Free;
  StdDevs.Free;
  AUxMat.Free;
  TargetVec.Free;
  Screen.Cursor := crDefault;
end;


(******************************************************************************)
procedure TDescSpaceDlg.SpeedButton1Click(Sender: TObject);
(******************************************************************************)

begin
  if ColorDialog.Execute then
     begin
       CSHigh.SelColor := ColorDialog.Color;
       NewCalcNeeded;
     end;
end;

(******************************************************************************)
procedure TDescSpaceDlg.SpeedButton2Click(Sender: TObject);
(******************************************************************************)

begin
  if ColorDialog.Execute then
     begin
       CSMid.SelColor := ColorDialog.Color;
       NewCalcNeeded;
     end;
end;

(******************************************************************************)
procedure TDescSpaceDlg.SpeedButton3Click(Sender: TObject);
(******************************************************************************)

begin
  if ColorDialog.Execute then
     begin
       CSLow.SelColor := ColorDialog.Color;
       NewCalcNeeded;
     end;
end;

(******************************************************************************)
procedure TDescSpaceDlg.SBStandardColorsClick(Sender: TObject);
(******************************************************************************)

begin
  CSLow.SelColor := $FF8080;
  CSMid.SelColor := $80FF80;
  CSHigh.SelColor := $8080FF;
  NewCalcNeeded;
end;


(******************************************************************************)
procedure TDescSpaceDlg.SBGrayScaleClick(Sender: TObject);
(******************************************************************************)

begin
  CSLow.SelColor := clBlack;
  CSMid.SelColor := clSilver;
  CSHigh.SelColor := clWhite;
  NewCalcNeeded;
end;

(******************************************************************************)
procedure TDescSpaceDlg.BButExecuteClick(Sender: TObject);
(******************************************************************************)

begin
  NLXCoord.LeftText := TEData.ColName[varix[1]];
  NLYCoord.LeftText := TEData.ColName[varix[2]];
  NLZCoord.LeftText := TEData.ColName[varix[3]];
  DisplayPlots;
  DisplayColorCoding;
  if PC.ActivePage = TSData then
     PC.ActivePage := TSColorMap;
  Plot3D.Visible := true;
  RCCPlot.Visible := true;
  BButExecute.Enabled := false;
  FormResize(Sender);
end;

(******************************************************************************)
procedure TDescSpaceDlg.RCCPlotMouseMoveInChart(Sender: TObject;
  InChart: Boolean; Shift: TShiftState; rMousePosX, rMousePosY: Double);
(******************************************************************************)

var
  pdc      : longint;
  dist     : double;
  dcan     : TrcChartItem;

begin
  NLXCoord.value := rMousePosX;
  NLYCoord.value := rMousePosY;
  pdc := RCCPlot.FindNearestItemScreen (RMousePosX, rMousePosY, tkRect, 255, Dist);
  if pdc >= 0 then
     begin
       dcan := RCCplot.GetItemParams (pdc);
       NLZCoord.value := dcan.tag/1000;
     end;
end;


(******************************************************************************)
procedure TDescSpaceDlg.RGWeightingClick(Sender: TObject);
(******************************************************************************)

begin
  if RGWeighting.ItemIndex = 0 then
     begin
       LblSmooth.Enabled :=true;
       NIOSmooth.Enabled :=true;
     end
   else
     begin
       LblSmooth.Enabled :=false;
       NIOSmooth.Enabled :=false;
     end;
  NewCalcNeeded;
end;

(******************************************************************************)
procedure TDescSpaceDlg.NewCalcNeeded;
(******************************************************************************)

begin
  if CBoxAutoCalc.Checked then
     begin
//       BButExecuteClick (nil);
       TimerAffichage.Enabled := true;
     end
   else
     begin
       Plot3D.Visible := false;
       RCCPlot.Visible := false;
       BButExecute.Enabled := true;
     end;
end;

procedure TDescSpaceDlg.TimerAffichageTimer(Sender: TObject);
begin
  TimerAffichage.Enabled := false;
  BButExecuteClick (nil);
end;


(******************************************************************************)
procedure TDescSpaceDlg.CBoxShowDataClick(Sender: TObject);
(******************************************************************************)

var
  i : integer;

begin
  RcCPlot.RemoveItemsByClass (99);
  if CBoxShowData.Checked then
     begin
       RcCPlot.Classdefault := 99;
       RcCPlot.DataColor := clBlack;
       for i:=1 to TEData.Data.NrOfRows do
         RCCPlot.MarkAt (TEData.Data[varix[1],i],TEData.Data[varix[2],i],7);
       end;
  RCCPlot.SHowGraf;
end;


(**************************************************************************)
procedure TDescSpaceDlg.BButExitClick(Sender: TObject);
(**************************************************************************)

begin
  close;
end;

(******************************************************************************)
procedure TDescSpaceDlg.ScrBarAngleXChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ViewAngleX := ScrBarAngleX.Position;
  NLabX.Value := ScrBarAngleX.Position;
end;

(******************************************************************************)
procedure TDescSpaceDlg.ScrBarAngleZChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ViewAngleZ := ScrBarAngleZ.Position;
  NLabZ.Value := ScrBarAngleZ.Position;
end;

(******************************************************************************)
procedure TDescSpaceDlg.ScrBarMagnifChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3d.Magnification := ScrBarMagnif.position/100;
  NLabMag.Value := ScrBarMagnif.position/100;
end;


(******************************************************************************)
procedure TDescSpaceDlg.CSelHighChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ColorHigh := CSHigh.SelColor;
end;

(******************************************************************************)
procedure TDescSpaceDlg.CSelLowChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ColorLow := CSLow.SelColor;
end;


(******************************************************************************)
procedure TDescSpaceDlg.CselMidChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ColorMid := CSMid.SelColor;
end;


(******************************************************************************)
procedure TDescSpaceDlg.CSelGridChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.ColorMesh := CSelGrid.SelColor;
end;

(******************************************************************************)
procedure TDescSpaceDlg.CBoxMeshClick(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MeshVisible := CBoxMesh.Checked;
  CSelGrid.Enabled := CboxMesh.Checked;
end;


(******************************************************************************)
procedure TDescSpaceDlg.Rotate1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maRotate;
end;

(******************************************************************************)
procedure TDescSpaceDlg.Pan1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maPan;
end;

(******************************************************************************)
procedure TDescSpaceDlg.Zoom1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maZoom;
end;

(******************************************************************************)
procedure TDescSpaceDlg.RotateandZoom1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maRotAndZoom;
end;

(******************************************************************************)
procedure TDescSpaceDlg.RotXOnly1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maRotXOnly;
end;

(******************************************************************************)
procedure TDescSpaceDlg.RotZOnly1Click(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.MouseAction := maRotZOnly;
end;


(******************************************************************************)
procedure TDescSpaceDlg.Plot3DMouseAction(Sender: TObject; var CenterX,
  CenterY: Integer; var RotXAngle, RotZAngle, Magnification: Double;
  Shift: TShiftState);
(******************************************************************************)

begin
  NLabX.Value := RotXAngle;
  NLabZ.Value := RotZAngle;
  NLabMag.Value := Magnification;
end;


(******************************************************************************)
procedure TDescSpaceDlg.ScrBarSclZChange(Sender: TObject);
(******************************************************************************)

begin
  NLabZScale.Value := ScrBarSclZ.Position/100;
  Plot3D.Setrange (Plot3D.RangeXLow, Plot3D.RangeXHigh,
                  Plot3D.RangeYLow, Plot3D.RangeYHigh,
                  (Maxs[3]+Mins[3])/2 - (Maxs[3]-Mins[3])/2/ScrBarSclZ.Position*100,
                  (Maxs[3]+Mins[3])/2 + (Maxs[3]-Mins[3])/2/ScrBarSclZ.Position*100);
end;


(******************************************************************************)
procedure TDescSpaceDlg.SBResetClick(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.SuppressPaint := true;
  ScrBarAngleZ.Position := 160;
  ScrBarAngleX.Position := 75;
  ScrBarMagnif.Position := 100;
  ScrBarSclZ.Position := 40;
  Plot3D.SuppressPaint := false;
end;



(******************************************************************************)
procedure TDescSpaceDlg.Plot3DBeforeRenderPolygon(Sender: TObject;
  Canvas: TCanvas; var Handled: Boolean; CellX, CellY: Integer;
  quad: TQuad; var color: TColor);
(******************************************************************************)

begin
  color := CalcColorCoding(Plot3D.GridMat.Elem[CellX,CellY]);
end;



(******************************************************************************)
procedure TDescSpaceDlg.Plot3DBeforeDrawScaleLabel(Sender: TObject;
  Canvas: TCanvas; ScaleType: TP3ScaleKind;
  var CurrentTickLabel: String; ChartX, ChartY: Integer);
(******************************************************************************)

begin
  case ScaleType of
    p3skX : CurrentTickLabel := CurrentTickLabel + ' m';
    p3skY : CurrentTickLabel := CurrentTickLabel + ' m';
    p3skZ : CurrentTickLabel := CurrentTickLabel + ' m';
  end;
end;


(******************************************************************************)
procedure TDescSpaceDlg.FormResize(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.CentX := Plot3D.Width div 2-20;
  Plot3D.CentY := Plot3D.Height div 2;
end;

(******************************************************************************)
procedure TDescSpaceDlg.NewCalcNeededAfterClick(Sender: TObject);
(******************************************************************************)

begin
  if (fres <> NIOResol.value) or
     (fnumNb<>NIONumNb.Value) or
     (fSmooth<>NIOSmooth.Value) then
     NewCalcNeeded;
end;

(******************************************************************************)
procedure TDescSpaceDlg.TEDataChange(Sender: TObject);
(******************************************************************************)

begin
  Plot3D.Visible := false;
  RCCPlot.Visible := false;
  BButExecute.Enabled := true;
end;

procedure TDescSpaceDlg.CBoxEditDataAllowedClick(Sender: TObject);
begin
end;

(******************************************************************************)
procedure TDescSpaceDlg.Plot3DMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
(******************************************************************************)

begin
  ScrBarAngleZ.Position := round(NLabZ.Value);
  ScrBarAngleX.Position := round(NLabX.Value);
  ScrBarMagnif.Position := round(100*NLabMag.Value);
end;


procedure TDescSpaceDlg.btnCopierClick(Sender: TObject);
begin
//
  if PC.ActivePage = TSColorMap then
     begin
       RCCPlot.CopyToClipboard(false);
     end
    else
  if PC.ActivePage = TS3DPlot then
     begin
       Plot3D.CopyToClipboard(true);
     end;
end;


end.
