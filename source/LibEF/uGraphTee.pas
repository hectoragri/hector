{ 13/11/2011 17:07:23 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 20/07/2005 18:54:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/07/2005 17:53:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 18/07/2005 15:54:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/07/2005 14:07:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 05/07/2005 12:44:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/07/2005 20:18:38 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/07/2005 18:25:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 04/07/2005 16:25:42 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 27/06/2005 16:59:49 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 24/06/2005 19:12:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
unit uGraphTee;

interface

uses
  SysUtils, Classes,Graphics,
{$ifdef VER185}
  Chart, Series,Teeprocs, teEngine;
{$else}
  vcltee.Chart, vcltee.Series,vcltee.Teeprocs, vcltee.teEngine;
{$endif}
type
  TXYDouble = record
    X : double;
    Y : double;
  end;

  (* Classe composant *)
type
  TTeeGraph = class
  private
    { Déclarations privées }
    //internes
    FGraphKey : Ansistring;
    FDateCreation : TDateTime;
    FChart : TChart;
    fDecimalSeparator : char;
    fDateFormat : string;

    //internes avec set/get
    FMinValAxe1, FMaxValAxe1, FGraduationBigAxe1, FGraduationSmallAxe1,
    FMinValAxe2, FMaxValAxe2, FGraduationBigAxe2, FGraduationSmallAxe2,
    FMinValAxe3, FMaxValAxe3, FGraduationBigAxe3, FGraduationSmallAxe3 : integer;
    FTitle, FSubTitle : string;

    procedure SetWidth(Value : integer);
    function GetWidth : integer;
    procedure SetHeight(Value : integer);
    function GetHeight : integer;

    procedure SetMinValAxe1(Value : double);
    procedure SetMinValAxe2(Value : double);
    procedure SetMinValAxe3(Value : double);
    function  GetMinValAxe1 : double;
    function  GetMinValAxe2 : double;
    function  GetMinValAxe3 : double;
    procedure SetMaxValAxe1(Value : double);
    procedure SetMaxValAxe2(Value : double);
    procedure SetMaxValAxe3(Value : double);
    function  GetMaxValAxe1 : double;
    function  GetMaxValAxe2 : double;
    function  GetMaxValAxe3 : double;

    procedure SetGraduationBigAxe1(Value : integer);
    procedure SetGraduationBigAxe2(Value : integer);
    procedure SetGraduationBigAxe3(Value : integer);
    Function  GetGraduationBigAxe1 :integer;
    Function  GetGraduationBigAxe2 :integer;
    Function  GetGraduationBigAxe3 :integer;
    procedure SetGraduationSmallAxe1(Value : integer);
    procedure SetGraduationSmallAxe2(Value : integer);
    procedure SetGraduationSmallAxe3(Value : integer);
    Function  GetGraduationSmallAxe1 :integer;
    Function  GetGraduationSmallAxe2 :integer;
    Function  GetGraduationSmallAxe3 :integer;

    Procedure SetTitle (const Value : string);
    Function  GetTitle : string;
    Procedure SetSubTitle (const Value : string);
    Function  GetSubTitle : string;

    Procedure SetColorLeftAxis (Value : Tcolor);
    Function  GetColorLeftAxis : Tcolor;
    Procedure SetColorBottomAxis (Value : Tcolor);
    Function  GetColorBottomAxis : Tcolor;
    Procedure SetColorRightAxis (Value : Tcolor);
    Function  GetColorRightAxis : Tcolor;
//---
    procedure Init;
    procedure CreateGraphKey;

    function  GetSerieFromName(const AName: string): TChartSeries;
    function  GetSerieFromTitle(const ATitle: string): TChartSeries;
    Function  GetAxeFromName(const AName: string): TChartAxis;

    // ne marche pas
    Procedure SetTypeSerie(const NomSerie,NomType: String);

  protected
    { Déclarations protégées }

  public
    { Déclarations publiques }
    constructor Create;
    destructor Destroy; override;
    Property Chart: TChart read FChart;
    Procedure ResetChart;
    procedure LoadFromXML (const XmlData : string);
    Property Width: integer read GetWidth write SetWidth;
    Property Height: integer read GetHeight write SetHeight;

    Property ColorLeftAxis: Tcolor read GetColorLeftAxis write SetColorLeftAxis;
    Property ColorBottomAxis: Tcolor read GetColorBottomAxis write SetColorBottomAxis;
    Property ColorRightAxis: Tcolor read GetColorRightAxis write SetColorRightAxis;
    //ajout
    Property MinvalAxe1 : double read GetMinValAxe1 write SetMinvalAxe1;
    Property MinvalAxe2 : double read GetMinValAxe2 write SetMinvalAxe2;
    Property MinvalAxe3 : double read GetMinValAxe3 write SetMinvalAxe3;

    Property MaxvalAxe1 : double read GetMaxValAxe1 write SetMaxvalAxe1;
    Property MaxvalAxe2 : double read GetMaxValAxe2 write SetMaxvalAxe2;
    Property MaxvalAxe3 : double read GetMaxValAxe3 write SetMaxvalAxe3;

    Property GraduationBigAxe1 : integer read GetGraduationBigAxe1 write SetGraduationBigAxe1;
    Property GraduationBigAxe2 : integer read GetGraduationBigAxe2 write SetGraduationBigAxe2;
    Property GraduationBigAxe3 : integer read GetGraduationBigAxe3 write SetGraduationBigAxe3;

    Property GraduationSmallAxe1 : integer read GetGraduationSmallAxe1 write SetGraduationSmallAxe1;
    Property GraduationSmallAxe2 : integer read GetGraduationSmallAxe2 write SetGraduationSmallAxe2;
    Property GraduationSmallAxe3 : integer read GetGraduationSmallAxe3 write SetGraduationSmallAxe3;

    Property Title : string read GetTitle write SetTitle;
    Property SubTitle : string read GetSubTitle write SetSubTitle;

    //gestion liste de graphs
    property GraphKey : Ansistring read FGraphKey;
    property DateCreation : TDateTime read FDateCreation;

    procedure Axe1Legend(const Text: String);
    procedure Axe3Legend(const Text: String);
    procedure Axe2Legend(const Text: String);

    procedure CreateSerie(const NomSerie,chLegende,NomType,chHoriz,chVert: String);
    Procedure AddValueSerie(const NomSerie: String; point : TXYDouble);
    Procedure DeleteValueSerieX(const NomSerie: String; point : TXYDouble);
    Procedure SetSerieTemps(const NomSerie,chFormat: String);
    Procedure SetSerieColor(const NomSerie,color: String);
    Procedure SetSerieStyle(const NomSerie,chStyle: String);
    Procedure HideSerie(const NomSerie: String);
    Procedure ShowSerie(const NomSerie: String);
    Procedure SetAxeTitre(const NomAxe,chTitre: String);
    Procedure SetAxeColor(const NomAxe,chColor: String);
    procedure SetAxeFormat(const NomAxe,chaineFormat: String);
    Procedure SetAxeMax(const NomAxe: String;dbMaxi:double);
    Procedure SetAxeMin(const NomAxe: String;dbMini:double);
    Procedure SetFootComment(const Comment: String);
  published
    { Déclarations publiées }
  end;

implementation

uses
  Windows,TeeURL, TeeLisB, TeeComma,
  TeCanvas, TeeSelectorTool, TeeTools,
  TeeStore, CtnConsts,
  CtnPropTools,
  Registry,XmlTools,
{$ifdef VER180}
  xdomCore,
{$else}
{$ifdef ver185}
  xdom_3_1,
{$else}
  dkadomCore,
{$endif}
{$endif}
  ctnSysTools;

constructor TTeeGraph.Create;
begin
  inherited Create;
  FChart := TChart.Create(nil);
  FDateCreation := now;
//  Init;
  CreateGraphKey;
  fDecimalSeparator := formatSettings.decimalSeparator;
  fDateFormat := formatSettings.ShortDateFormat;
end;

destructor TTeeGraph.Destroy;
begin
  FChart.Free;
  inherited Destroy;
end;

procedure TTeeGraph.Init;
begin
 //gradient fond image
  with Fchart.Gradient do
  begin
    Visible := true;
    StartColor := $00A2F9B3;
    EndColor := $00CCFFEE;
    Direction := gdTopBottom; //gdTopBottom, gdBottomTop, gdLeftRight, gdRightLeft
  end;

  //image de fond
  //Fchart.BackImage.LoadFromFile('c:/Doc/deg_vj.gif');
  //Fchart.BackImageMode := pbmStretch;     //etirée

  FChart.View3D := false; //graphique à plat
  FChart.Legend.Visible := true; // pas de boite de legendes des series

  with FChart.Title do
  begin
    Frame.Visible := true;
    Frame.Width := 2;
    Frame.Color := clWhite;
    AdjustFrame := false;  //rectangle fixe qui occupe toute la largeur du chart
    Transparent := false;
    Color := clWhite;
  end;

  with Fchart.LeftAxis do
  begin
    Title.Angle := 90;
    Automatic := false;

    // graduation principale
    Ticks.Visible := true;
    Ticks.Width := 1;
    TickLength := 5;

    // secondaires
    MinorTicks.Visible := true;
    MinorTicks.Width := 1;
    MinorTickLength := 2;

    // prolongement graduation principales ds le graph
    TicksInner.Visible := true;
    TicksInner.Width := 1;
    TickInnerLength := 5;

    //grille
    Grid.Style := psClear;
  end;

  Fchart.BottomAxis.Grid.Style := psClear;

//Legende
  with Fchart.Legend do
  begin
    Alignment := laBottom; // en bas du graph
    Frame.Color := clWhite;
  end;

//axes
  with Fchart do
  begin
    LeftAxis.Minimum := -999;
    LeftAxis.Maximum := -999;
    BottomAxis.Minimum := -999;
    BottomAxis.Maximum := -999;
    RightAxis.Minimum := -999;
    RightAxis.Maximum := -999;
  end;

  //commentaire en bas du graphique
  with FChart.Foot do
  begin
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clWhite;
    AdjustFrame := false;  //rectangle fixe qui occupe toute la largeur du chart
    Alignment := taCenter;
    Text.Clear;
    Font.Color := clBlack;
    Color := clWhite;
    Font.Height := 14;
    Text.Add ('Commentaires : ');
    Visible := false;
    Transparent := false;
  end;
end;

procedure TTeeGraph.ResetChart;
var
  tmpEmpty : TChart;

begin { empty the current chart }
  { remove all "Series" }
  fChart.FreeAllSeries;
  fChart.Tools.Clear;

  { Create an empty chart }
  tmpEmpty:=TChart.Create(nil);
  try
    tmpEmpty.Title.Text.Add('');
    tmpEmpty.AllowZoom:=False;
    tmpEmpty.AllowPanning:=pmNone;

    { Assign empty to current }
    fChart.Assign(tmpEmpty);
  finally
    tmpEmpty.Free;
  end;
end;

procedure TTeeGraph.CreateSerie(const NomSerie,chLegende,NomType,chHoriz,chVert: string);
var
  serie : TChartSeries;
  ClassTmp : TChartSeriesClass;

begin
  serie := GetSerieFromName (NomSerie);
  if not Assigned (Serie) then
     begin
       ClassTmp := TChartSeriesClass(GetClass(NomType));
       if ClassTmp <> nil then
          Serie := ClassTmp.Create (FChart) as TChartSeries
        else
          Serie := TLineSeries.Create(FChart);

    Serie.Name := NomSerie;
    Serie.Parentchart := FChart;

    if Serie is TBarSeries then
      (serie as TBarSeries).CustomBarWidth := 1;

    // si pas de légende définie, pas d'affichage de la légende
    if (chLegende<>'') then
       serie.Title := chLegende
      else
        serie.ShowInLegend := False;

    if (AnsiCompareText(chHoriz,'BottomAxis')=0) then
       serie.HorizAxis := aBottomAxis
      else
    if (AnsiCompareText(chHoriz,'TopAxis')=0) then
       serie.HorizAxis := aBottomAxis
      else serie.HorizAxis := aBottomAxis; //default
    if (AnsiCompareText(chVert,'LeftAxis')=0) then
       serie.VertAxis := aLeftAxis
      else
    if (AnsiCompareText(chVert,'RightAxis')=0) then
       serie.VertAxis := aRightAxis
      else
       serie.VertAxis := aRightAxis; //default
    serie.Marks.Visible := False;
  end;
end;

Procedure TTeeGraph.AddValueSerie(const NomSerie: String; point : TXYDouble);
var
  Sr : TChartSeries;

begin
  Sr := GetSerieFromName (NomSerie);
  if Assigned(sr) then
     sr.AddXY(point.x, point.y);
end;

function TTeeGraph.GetSerieFromName(const aName: string): TChartSeries;
var
  Sr : TChartSeries;
  i : integer;

begin
  Result := nil;
  if (Fchart.SeriesList.Count > 0) then
     begin
       for i := 0 to Fchart.SeriesList.Count-1 do
       begin
         Sr := Fchart.SeriesList.Items[i];
         if AnsiCompareText(Sr.Name, aName) = 0 then
            begin
              Result := Sr;
              Break;
            end;
       end;
     end;
end;

function TTeeGraph.GetSerieFromTitle(const aTitle: string): TChartSeries;
var
  Sr : TChartSeries;
  i : integer;

begin
  Result := nil;
  if (Fchart.SeriesList.Count > 0) then
     begin
       for i := 0 to Fchart.SeriesList.Count-1 do
       begin
         Sr := Fchart.SeriesList.Items[i];
         if AnsiCompareText(Sr.Title, aTitle) = 0 then
            begin
              Result := Sr;
              Break;
            end;
       end;
     end;
end;

function  TTeeGraph.GetAxeFromName(const AName: string): TChartAxis;
begin
  Result := nil;
  if AnsiCompareText('LeftAxis', aName) = 0 then
    Result := Fchart.LeftAxis
  else
   if AnsiCompareText('RightAxis', aName) = 0 then
     Result := Fchart.RightAxis
   else
    if AnsiCompareText('TopAxis', aName) = 0 then
    Result := Fchart.TopAxis
    else
     if AnsiCompareText('BottomAxis', aName) = 0 then
    Result := Fchart.BottomAxis
     //else
     // if AnsiCompareText('DepthAxis', aName) = 0 then
    //Result := Fchart.DepthAxis
end;


Procedure TTeeGraph.deleteValueSerieX(const NomSerie: String; point : TXYDouble);
var
  I : integer;
  Sr : TChartSeries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (sr<>nil) then
     begin
       for i:= 0 to sr.Count-1 do
        if (sr.XValue[i] = point.x) then
           begin
             sr.Delete(I);
             break;
           end
     end;
end;

Procedure TTeeGraph.SetTypeSerie(const NomSerie,NomType: String);
var
  tmp : TChartSeries;

begin
  tmp:= GetSerieFromName(NomSerie);
  if AnsiCompareText(NomType, 'TLineSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TLineSeries))
    else
  if AnsiCompareText(NomType, 'TBarSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TBarSeries))
    else
  if AnsiCompareText(NomType, 'TAreaSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TAreaSeries))
    else
  if AnsiCompareText(NomType, 'TPointSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TPointSeries))
    else
  if AnsiCompareText(NomType, 'THorizBarSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(THorizBarSeries))
    else
  if AnsiCompareText(NomType, 'TPieSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TPieSeries))
    else
  if AnsiCompareText(NomType, 'TFastLineSeries') = 0 then
     ChangeSeriesType(tmp,TChartSeriesClass(TFastLineSeries))
    else
     ChangeSeriesType(tmp,TChartSeriesClass(TLineSeries))
end;

procedure TTeeGraph.SetSerieTemps(const NomSerie,chFormat: String);
var
  sr : tchartseries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (sr<>nil) then sr.XValues.DateTime := true;
  Fchart.BottomAxis.DateTimeFormat := chFormat;
end;

procedure TTeeGraph.SetSerieColor(const NomSerie,Color: string);
var
  sr : tchartseries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (sr <> nil) then
     sr.SeriesColor := StringToColorEX(Color);

  //parametrage des couleurs conditionnel
  if (sr is TBarSeries) then
     (sr as Tbarseries).BarPen.Color := sr.SeriesColor;
  if (sr is TAreaSeries) then
     with (sr as TAreaSeries) do
     begin
       AreaLinesPen.Color := sr.SeriesColor;
       AreaLinesPen.Visible := false;
       LinePen.Color := sr.SeriesColor;
       LinePen.Visible := false;
     end;

  //Tpointseries
  if (sr is TPointSeries) then
     begin
     with (sr as TPointSeries).Pointer do
     begin
       Style := psDownTriangle; //psTriangle;
       HorizSize := 8;
       VertSize := 8;
     end;
     //(sr as TPointSeries).Pointer.InflateMargins := true;
    end;

  //parametrage des couleurs conditionnel
  if (sr is TAreaSeries) then
     (sr as TAreaSeries).AreaLinesPen.Color := sr.SeriesColor;
end;

Procedure TTeeGraph.SetSerieStyle(const NomSerie,chStyle: String);
var
  sr : tchartseries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (Sr <> nil) then
     begin
       //parametrage des couleurs conditionnel
       if (sr is TLineSeries) then
          (sr as TLineseries).LinePen.Width := 1;
     //psSolid, psDash, psDot, psDashDot, psDashDotDot, psClear, psInsideFrame
       if AnsiCompareText(chStyle,'psDot')=0 then
          (sr as TLineseries).LinePen.Style := psDot;
       if AnsiCompareText(chStyle,'psDash')=0 then
          (sr as TLineseries).LinePen.Style := psDash;
       if AnsiCompareText(chStyle,'psDashDot')=0 then
          (sr as TLineseries).LinePen.Style := psDashDot;
       if AnsiCompareText(chStyle,'psDashDotDot')=0 then
          (sr as TLineseries).LinePen.Style := psDashDotDot;
  end;
end;

procedure TTeeGraph.HideSerie(const NomSerie: String);
var
  sr : TChartSeries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (sr <> nil) then
     begin
       sr.Marks.Visible := False;
       sr.Active := false;
     end
end;

Procedure TTeeGraph.ShowSerie(const NomSerie: String);
var
  sr : TChartSeries;

begin
  Sr := GetSerieFromName(NomSerie);
  if (sr <> nil) then
  begin
    sr.Marks.Visible := True;
    sr.Active := True;
  end
end;

Procedure TTeeGraph.SetAxeTitre(const NomAxe,chTitre: String);
var
  axe : TChartAxis;
begin
  axe := GetAxeFromName(NomAxe);
  if (axe <> nil) then
  begin
    axe.Title.Caption := chTitre;
  end
end;

procedure TTeeGraph.SetAxeColor(const NomAxe,chColor: String);
var
  axe : TChartAxis;
  aColor : TColor;

begin
  axe := GetAxeFromName(NomAxe);
  aColor := StringToColorEX(chColor);
  if (axe <> nil) then
     with Axe do
     begin
       Axis.Width := 1;
       Automatic := true;
       Axis.Color := aColor;
       Ticks.Color := aColor;
       MinorTicks.Color := aColor;
       TicksInner.Color := aColor;
       LabelsFont.Color := aColor;
       Title.Font.Color := aColor;
     end;
end;

procedure TTeeGraph.SetAxeFormat(const NomAxe,chaineFormat: string);
var
  axe : TChartAxis;

begin
  Axe := GetAxeFromName (NomAxe);
  if ((axe <> nil) and (ChaineFormat <> '0')) then
     begin
       Axe.DateTimeFormat := ChaineFormat;
     end
end;

Procedure TTeeGraph.SetAxeMin(const NomAxe: string;dbMini:double);
var
  Axe : TChartAxis;

begin
  Axe := GetAxeFromName(NomAxe);
  if (Axe <> nil) then
     try
       Axe.Automatic := false;
       Axe.Minimum := dbMini;
     except
     end;
end;

procedure TTeeGraph.SetAxeMax(const NomAxe: string;dbMaxi:double);
var
  Axe : TChartAxis;

begin
  Axe := GetAxeFromName(NomAxe);
  if (Axe <> nil) then
    try
     Axe.Automatic := false;
     Axe.Maximum := dbMaxi;
    except
    end;
end;

procedure TTeeGraph.SetWidth(Value : integer);
begin
  if (Value <=0) then
    begin
      Fchart.Width := 250;
    end
  else
    begin
      Fchart.Width := Value;
    end
end;

function TTeeGraph.GetWidth : integer;
begin
  Result := Fchart.Width;
end;

procedure TTeeGraph.SetHeight(Value : integer);
var
  point : TXYDouble;

begin
  if (Value <= 0) then
    begin
      Fchart.Height := 250;
    end
  else
    begin
      Fchart.Height := Value;
    end;
end;

function TTeeGraph.GetHeight : integer;
begin
  Result := Fchart.Height;
end;

//---

procedure TTeeGraph.SetMinValAxe1(Value : double);
begin
  with Fchart.leftAxis do
  begin
    Automatic := false;
    if (value <= Maximum) then
       Minimum := Value
     else
       begin
         Maximum := value;
         Minimum := value;
       end;
  end;
end;

function TTeeGraph.GetMinValAxe1 : double;
begin
  Result := Fchart.leftAxis.Minimum;
end;

procedure TTeeGraph.SetMinValAxe2(Value : double);
begin
  with Fchart.BottomAxis do
  begin
    Automatic := false;
    if (value <= Maximum) then
       Minimum := Value
     else
       begin
         Maximum := value;  // on corrige le maxi
         Minimum := value;
       end;
  end;
end;

function TTeeGraph.GetMinValAxe2 : double;
begin
  Result  := Fchart.BottomAxis.Minimum;
end;

procedure TTeeGraph.SetMinValAxe3(Value : double);
begin
  with Fchart.RightAxis do
  begin
    Automatic := false;
    if (value <= Maximum) then
       Minimum := Value
     else
       begin
         Maximum := value;
         Minimum := value;
       end;
  end;
end;

function TTeeGraph.GetMinValAxe3 : double;
begin
  Result := Fchart.RightAxis.Minimum;
end;

procedure TTeeGraph.SetMaxValAxe1(Value : double);
begin
  with Fchart.leftAxis do
  begin
    Automatic := false;
    if (value >= Minimum) then
       Maximum := Value
     else
       begin
         Maximum := value;
         Minimum := value;
       end;
  end;
end;

function TTeeGraph.GetMaxValAxe1 : double;
begin
  Result := Fchart.leftAxis.Maximum;
end;

procedure TTeeGraph.SetMaxValAxe2(Value : double);
begin
  with Fchart.BottomAxis do
  begin
    Automatic := false;
    if (value >= Minimum) then
       Maximum := Value
     else
       begin
         Minimum := value;
         Maximum := value;
       end;
  end;
end;

function TTeeGraph.GetMaxValAxe2 : double;
begin
  Result := Fchart.BottomAxis.Maximum;
end;

procedure TTeeGraph.SetMaxValAxe3(Value : double);
begin
  with Fchart.RightAxis do
  begin
    Automatic := false;
    if (value >= Minimum) then
       Maximum := Value
      else
        begin
          Minimum := value;
          Maximum := value;
        end;
  end;
end;

function TTeeGraph.GetMaxValAxe3 : double;
begin
  Result := Fchart.RightAxis.Maximum;
end;

procedure TTeeGraph.SetGraduationBigAxe1(Value : integer);
begin
  FGraduationBigAxe1 := Value;
end;

function TTeeGraph.GetGraduationBigAxe1 : integer;
begin
  Result := FGraduationBigAxe1;
end;

procedure TTeeGraph.SetGraduationBigAxe2(Value : integer);
begin
  FGraduationBigAxe2 := Value;
end;

function TTeeGraph.GetGraduationBigAxe2 : integer;
begin
  Result := FGraduationBigAxe2;
end;

procedure TTeeGraph.SetGraduationBigAxe3(Value : integer);
begin
  FGraduationBigAxe3 := Value;
end;

function TTeeGraph.GetGraduationBigAxe3 : integer;
begin
  Result := FGraduationBigAxe3;
end;

procedure TTeeGraph.SetGraduationSmallAxe1(Value : integer);
begin
  FGraduationSmallAxe1 := Value;
end;

function TTeeGraph.GetGraduationSmallAxe1 : integer;
begin
  Result := FGraduationSmallAxe1;
end;

procedure TTeeGraph.SetGraduationSmallAxe2(Value : integer);
begin
  FGraduationSmallAxe2 := Value;
end;

function TTeeGraph.GetGraduationSmallAxe2 : integer;
begin
  Result := FGraduationSmallAxe2;
end;

procedure TTeeGraph.SetGraduationSmallAxe3(Value : integer);
begin
  FGraduationSmallAxe3 := Value;
end;

function TTeeGraph.GetGraduationSmallAxe3 : integer;
begin
  Result := FGraduationSmallAxe3;
end;

//----

procedure TTeeGraph.SetTitle(const Value : string);
begin
  with Fchart.Title do
  begin
    Text.Clear;
    Font.Color := clBlack;
    Color := clWhite;
    Font.Height := 14;
    Text.add(AnsiUpperCase(Value));
  end;
end;

function TTeeGraph.GetTitle : string;
begin
  Result := FTitle;
end;

procedure TTeeGraph.SetSubTitle(const Value : string);
begin
  Fchart.Title.Text.add(Value);
end;

function TTeeGraph.GetSubTitle : string;
begin
  Result := FSubTitle;
end;

procedure TTeeGraph.SetColorLeftAxis(Value : tcolor);
begin
  //FColorAxe1 := Value;
  with Fchart.LeftAxis do
  begin
    Axis.Width := 1;
    Automatic := true;
    Axis.Color := value;
    Ticks.Color := value;
    MinorTicks.Color := value;
    TicksInner.Color := value;
    LabelsFont.Color := value;
    Title.Font.Color := value;
  end;
end;

function TTeeGraph.GetColorLeftAxis : tcolor;
begin
  Result := Fchart.LeftAxis.Axis.Color;
end;

procedure TTeeGraph.SetColorBottomAxis(Value : tcolor);
begin
//  FColorAxe2 := Value;
  with Fchart.BottomAxis do
  begin
    Axis.Width := 1;
    Automatic := true;
    Axis.Color := value;
    Ticks.Color := value;
    MinorTicks.Color := value;
    TicksInner.Color := value;
    LabelsFont.Color := value;
    Title.Font.Color := value;
  end;
end;

function TTeeGraph.GetColorBottomAxis : tcolor;
begin
  Result := Fchart.BottomAxis.Axis.Color;
end;

procedure TTeeGraph.SetColorRightAxis(Value : tcolor);
begin
  //FColorAxe3 := Value;
  with Fchart.RightAxis do
  begin
    Axis.Width := 1;
    Automatic := false;
    Maximum := 50;
    Axis.Color := value;
    Ticks.Color := value;
    MinorTicks.Color := value;
    TicksInner.Color := value;
    LabelsFont.Color := value;
    Title.Font.Color := value;
  end;
end;

function TTeeGraph.GetColorRightAxis : tcolor;
begin
  Result := Fchart.RightAxis.Axis.Color;
end;

procedure TTeeGraph.Axe1Legend(const Text: String);
begin
  Fchart.LeftAxis.Title.Caption := Text;
end;

procedure TTeeGraph.Axe3Legend(const Text: String);
begin
  Fchart.RightAxis.Title.Caption := Text;
end;

procedure TTeeGraph.CreateGraphKey;
begin
  FGraphKey := CtnSystools.CreateUniqueID;
end;

procedure TTeeGraph.Axe2Legend(const Text: String);
begin
  Fchart.BottomAxis.Title.Caption := Text;
end;

procedure TTeeGraph.SetFootComment(const Comment: String);
begin
  with Fchart.Foot do
  begin
    if Text.Text= '' then
       Text.Add ('Commentaires : ');
    Text.Insert (0,Comment);
    Visible := true;
  end;
end;


procedure TTeeGraph.LoadFromXML (const XmlData : string);
var
  cTmp : TChart;
  XMLparser : TxmlToDomParser;
  XMLdocument : TDomDocument;
  aListe : TDomNodelist;
  aListePoint : TDomNodelist;
  anode : TDomNode;
  ch : string;
  i,j : integer;
  Reg : TRegistry;
  serieTmp : TChartSeries;
  index,x,y,z : double;
  Stream : TStringStream;
  typex : string;
  f : TFormatSettings;


begin
  XMLparser := TxmlToDomParser.Create(nil);
  try
    XMLparser.DOMImpl := TDomImplementation.Create(XMLParser);
{$ifdef VER180}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xmldata,'','',1000,nil, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$else}
{$ifdef ver185}
    XMLdocument := XMLparser.ParseString(xmlversion + xmlData,'','',nil) as TDomDocument;
{$else}
    XMLDocument := XMLParser.Parse (TXmlInputSource.create(xmlVersion + xmldata,'','',1000, true, 0, 0, 0, 0, 1)); //ParseStream(SOAPQuery,'','',nil) as TdomDocument;
{$endif}
{$endif}
    Ch := XmlTagToString (XMLdocument, stfilename);

    cTmp := fChart;
    Reg := TRegistry.Create;
    try
      Reg.RootKey := HKEY_LOCAl_MACHINE;
      Reg.OpenKey(stKeyHectorLib, True);
      ch := Reg.ReadString(stteechartpath)+'\'+ch;
    finally
      Reg.Free;
    end;
    LoadChartFromFile(TCustomChart(Ctmp),ch);
    Ch := XmlTagToString (XMLdocument, 'datastream');
    if ch <> '' then
       begin
         Stream := TStringStream.Create(CtnSysTools.DecompressString(false,true,ch,false));
         try
           Stream.Position := 0;
           LoadChartFromStream(TCustomChart(cTmp),Stream);
           exit;
         finally
           Stream.Free;
         end;
       end;

    ch := XmlTagToString (XMLdocument, stDecimalSeparator);
    if ch <> '' then
       fDecimalSeparator := ch[1];
    ch := XmlTagToString (XMLdocument, stDateFormat);
    if ch <> '' then
       fDateFormat := ch;

    Ch := XmlTagToString (XMLdocument, 'title');
    fChart.Title.Text.Text := ch;
    Ch := XmlTagToString (XMLdocument, 'subtitle');
    fChart.subTitle.Text.Text := ch;
    fChart.Width := XmlTagToInteger (XMLdocument, stWidth);
    fChart.Height := XmlTagToInteger (XMLdocument, stHeight);

    aListe := GetListeFromTagName (XMLdocument,'chart');
    for i := 0 to aListe.length -1 do
    begin
      aNode :=  aliste.item(I);
      ch := NodeToAttributeValue(aNode,'value');
      SetPropsValue (fchart, anode.nodeName,NodeToAttributeValue(aNode,'value'));
    end;

    aListe := GetListeFromTagName (XMLdocument,'serie');
    for i := 0 to aListe.length -1 do
    begin
      aNode :=  aliste.item(I);
      ch := NodeToAttributeValue(aNode,'title');
//      serieTmp :=  GetSerieFromName(ch);
      serieTmp :=  GetSerieFromTitle(ch);
      if serieTmp <> nil then
         begin
           serieTmp.Clear;
           serieTmp.Active := NodeToBooleanAttributeValue(aNode,stvisible);
           if not SerieTmp.Active then continue;
           aListePoint := GetListeFromTagName (aNode as TDomElement,'point');
           for j := 0 to AlistePoint.length -1 do
           begin
             aNode :=  alistePoint.item(j);
             typex := NodeToAttributeValue(aNode,'typex');
             if AnsiCompareText(typex,'date') = 0 then
                begin
                  ch := NodeToAttributeValue(aNode,'x');
                  f.ShortDateFormat := fDateFormat;
                  f.LongDateFormat := fDateFormat;
                  f.DateSeparator := DateSlash;
                  try
                    x := StrToDate(ch,f);
                  except
                  end;
                end
              else
                 x := NodeToFloatAttributeValue(aNode,'x',fDecimalSeparator,0.0);
             y := NodeToFloatAttributeValue(aNode,'y',fDecimalSeparator,0.0);
             z := NodeToFloatAttributeValue(aNode,'z',fDecimalSeparator,0.0);
             index := NodeToFloatAttributeValue(aNode,'index',fDecimalSeparator,0);
             serieTmp.AddXY(x, y);
           end;

         end;
    end;

  finally
    XMLParser.Free;
  end;
end;

initialization
  RegisterTeeStandardSeries;
end.
