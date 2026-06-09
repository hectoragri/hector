s{ 22/04/2016 00:08:14 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
unit UTeeChartTools;

interface

uses
    vcltee.Chart, vcltee.TeCanvas, vcltee.TeEngine,
    vcltee.Series, vcltee.TeeTools, vcltee.Teeprocs,vcltee.TeeShape,
  Graphics, SysUtils,classes,controls;

  procedure InitBilanHydriqueStyle(aChart : TChart);
  procedure InitBilanHydriqueStyleSimple(aChart : TChart);
  procedure SetTitle(aChart : TChart;const Value : string);

  //Set color axis
  Procedure SetColorBottomAxis(aChart: Tchart; Value : TColor);
  procedure SetColorLeftAxis(aChart : TChart;Value : tcolor);
  procedure SetColorRightAxis(aChart : TChart; Value : tcolor);
  Procedure SetColorAxis(aChartAxis : tChartAxis; Value : TColor);

  // Set custom axis
  Procedure SetCustomAxisAsLeftAxis(aChart : Tchart; aCustomAxis : TChartAxis);
  Procedure SetCustomAxisAsRightAxis(aChart : Tchart; aCustomAxis : TChartAxis);

  // Set Min Max
  Procedure SetAxisMinMax(aChartAxis : tChartAxis; aValueFormat, aMin, aMax : String);

  procedure SetFootComment(aChart: Tchart; const Comment: String);
  // Create serie
//  procedure CreateSerie(aChart: Tchart; );

  function CreateSerie(aChart : TChart; const NomSerie,chLegende,NomType,chHoriz,chVert: string; const aColor : TColor; const  XFormatDateTime: Boolean) : TChartSeries;

  function GetSerieFromName(aChart : TChart; const aName: string): TChartSeries;
//  function GetCustomAxisFromName(aChart : TChart; const aName: string): TChartAxis;
  Procedure AddValueSerie(aChart : TChart; const NomSerie: String; CoordonneeX, CoordonneeY :Double);
  Procedure SetLineSerieDotStyle(aChart : TChart; const NomSerie: String);
  Procedure HideSerie(aChart : TChart; const NomSerie: String);
  Procedure ShowSerie(aChart : TChart; const NomSerie: String);

  Procedure SetVertAxisSerieCustomAxes(aChart : TChart; aCustomAxis : TChartAxis; const NomSerie: String);
  Procedure SetHoriAxisSerieCustomAxes(aChart : TChart; aCustomAxis : TChartAxis; const NomSerie: String);

  Procedure SetLineLinePenWidth(aChart : TChart; const NomSerie: String; aPenSize : integer);
  Procedure ShowLegend(aChart : TChart; const NomSerie: String);
  Procedure HideLegend(aChart : TChart; const NomSerie: String);
  Procedure SetAreaSeriesGradient(aChart : TChart; const NomSerie: String;const aStartColor, aEndColor : tcolor);
  Procedure SetAreaSeriesBorder(aChart : TChart; const NomSerie: String;AVisible : boolean);
  // comment
  procedure AddComment(aChart : TChart; const Comment: String);
  procedure AddComments(aChart : TChart; Comments: TStringList);
  procedure ClearComment(aChart : TChart);
  procedure AddItbLogo(aChart : TChart);

implementation

uses
  vcltee.TeeEditPro,
  ctnconsts, registry,
  windows;

procedure InitBilanHydriqueStyle(aChart : TChart);
var
  TeeTool : TChartImageTool;
  Reg : TRegistry;
  ch : String;

begin
 //gradient fond image
  with aChart.Gradient do
  begin
    Visible := true;
    StartColor := $00A2F9B3;
    EndColor := $00CCFFEE;
    Direction := gdTopBottom; //gdTopBottom, gdBottomTop, gdLeftRight, gdRightLeft
  end;
{
  // Insertion du logo ITB - image de fond

    Reg := TRegistry.Create;
    try
      Reg.RootKey := HKEY_LOCAl_MACHINE;
      Reg.OpenKey(stKeyHectorLib, True);
      try
        ch := Reg.ReadString(stCheminImageFond);
      except
        ch := '';
      end;
    finally
      Reg.Free;
    end;

  if (ch <> '') then
    aChart.BackImage.LoadFromFile(ch);
  achart.BackImageMode := pbmTile;
  aChart.BackImageTransp := True;
}

  with aChart do
  begin
    View3D := False; //graphique à plat
    Legend.Visible := True; // pas de boite de legendes des series
  end;
  // Titre principal
  with aChart.Title do
  begin
    Frame.Visible := true;
    Frame.Width := 2;
    Frame.Color := clBlack;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Transparent := False;
    Color := $00A2F9B3;
    Font.Height := 15;
    Font.Name := 'verdana';
    Font.Color := clBlack;
    Font.Style := [fsBold];
    ShapeStyle := fosRectangle;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

  //  Sous titre
  with aChart.SubTitle do
  begin
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clGreen;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Transparent := False;
    Color := clWhite;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

//Legende
  with aChart.Legend do
  begin
    Alignment := laBottom; // en bas du graph
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clGreen;
    Color := clWhite;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

  //commentaire en bas du graphique
  with aChart.SubFoot do
  begin
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clGreen;
    AdjustFrame := false;  //rectangle fixe qui occupe toute la largeur du chart
    Alignment := taCenter;
    Font.Color := clGreen;
    Font.Height := 14;
    Color := clWhite;
    Visible := False;
    Transparent := False;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
    Text.Clear;
    Text.Add ('Commentaires : ');
  end;

  with aChart.Foot do
  begin
    Frame.Visible := True;
    Frame.Width := 1;
    Frame.Color := clGreen;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Alignment := taCenter;
    Font.Color := clBlack;
    Font.Height := 14;
    Visible := True;
    Transparent := False;  // Fond
    //Bevel := bvSpace;
    //BevelWidth := 5;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
    Text.Clear;
    Text.Add('Institut Technique de la Betterave - '+ FormatDateTime('dd mmmm yyyy', Now)+ ' - Tous droits réservés.');
    Color := $00CCFFEE;
  end;

//  Axes
  with achart.LeftAxis do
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
    Axis.Width := 1;
  end;
  (*
  with achart.customAxes[0] do
  begin
    // Test
    Title.Angle := 90;
    Automatic := False;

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
    Axis.Width := 1;
  end;

  with achart.customAxes[1] do
  begin
    // Test
    Title.Angle := 90;
    Automatic := False;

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
    Axis.Width := 1;
  end;

  with achart.customAxes[2] do
  begin
    // Test
    Title.Angle := 90;
    Automatic := False;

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
    Axis.Width := 1;
  end;

  with achart.customAxes[3] do
  begin
    // Test
    Title.Angle := 90;
    Automatic := False;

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
    Axis.Width := 1;
  end;
*)

  With achart.RightAxis do
  begin
     Axis.Width := 1;
  end;

  With achart.BottomAxis do
  begin
     Axis.Width := 1;
     Grid.Style := psClear;
  end;

//axes
  {  with aChart do
  begin
    LeftAxis.Minimum := -999;
    LeftAxis.Maximum := -999;
    BottomAxis.Minimum := -999;
    BottomAxis.Maximum := -999;
    RightAxis.Minimum := -999;
    RightAxis.Maximum := -999;
  end;
  }

end;

procedure InitBilanHydriqueStyleSimple(aChart : TChart);
var
  TeeTool : TChartImageTool;
  Reg : TRegistry;
  ch : String;
begin
// Initialisation Bilan Hydrique avec couleurs simplifiées
// Pour os = win 98 / win 95 / me ...

 //gradient fond image
  with aChart.Gradient do
  begin
    Visible := true;
    StartColor := clWhite;
    EndColor := clWhite;
    Direction := gdTopBottom; //gdTopBottom, gdBottomTop, gdLeftRight, gdRightLeft
  end;

  with aChart do
  begin
    View3D := False; //graphique à plat
    Legend.Visible := True; // pas de boite de legendes des series
  end;
  // Titre principal
  with aChart.Title do
  begin
    Frame.Visible := true;
    Frame.Width := 2;
    Frame.Color := clBlack;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Transparent := False;
    Color := clGray;
    Font.Height := 15;
    Font.Name := 'verdana';
    Font.Color := clBlack;
    Font.Style := [fsBold];
    ShapeStyle := fosRectangle;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

  //  Sous titre
  with aChart.SubTitle do
  begin
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clGreen;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Transparent := False;
    Color := clWhite;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

//Legende
  with aChart.Legend do
  begin
    Alignment := laBottom; // en bas du graph
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clGreen;
    Color := clWhite;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
  end;

  //commentaire en bas du graphique
  with aChart.SubFoot do
  begin
    Frame.Visible := true;
    Frame.Width := 1;
    Frame.Color := clBlack;
    AdjustFrame := false;  //rectangle fixe qui occupe toute la largeur du chart
    Alignment := taCenter;
    Font.Color := clGreen;
    Font.Height := 14;
    Color := clWhite;
    Visible := False;
    Transparent := False;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
    Text.Clear;
    Text.Add ('Commentaires : ');
  end;

  with aChart.Foot do
  begin
    Frame.Visible := True;
    Frame.Width := 1;
    Frame.Color := clGreen;
    AdjustFrame := False;  //rectangle fixe qui occupe toute la largeur du chart
    Alignment := taCenter;
    Font.Color := clBlack;
    Font.Height := 14;
    Visible := True;
    Transparent := False;  // Fond
    //Bevel := bvSpace;
    //BevelWidth := 5;
    ShadowSize := 0;
    ShadowColor := cl3DDkShadow;
    Text.Clear;
    Text.Add('Institut Technique de la Betterave - '+ FormatDateTime('dd mmmm yyyy', Now)+ ' - Tous droits réservés.');
    Color := clWhite;
  end;

//  Axes
  with achart.LeftAxis do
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
    Axis.Width := 1;
  end;

  With achart.RightAxis do
  begin
     Axis.Width := 1;
  end;

  With achart.BottomAxis do
  begin
     Axis.Width := 1;
     Grid.Style := psClear;
  end;

end;


procedure SetColorBottomAxis(aChart: TChart; Value : TColor);
begin
  with aChart.BottomAxis do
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
procedure SetColorLeftAxis(aChart : TChart;Value : tcolor);
begin
  //FColorAxe1 := Value;
  with aChart.LeftAxis do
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
procedure SetColorRightAxis(aChart : TChart; Value : tcolor);
begin
  //FColorAxe3 := Value;
  with aChart.RightAxis do
  begin
    Axis.Width := 1;
    Automatic := false;
    //Maximum := 50;
    Axis.Color := value;
    Ticks.Color := value;
    MinorTicks.Color := value;
    TicksInner.Color := value;
    LabelsFont.Color := value;
    Title.Font.Color := value;
  end;
end;

Procedure SetColorAxis(aChartAxis : tChartAxis; Value : TColor);
begin
  with aChartAxis do
    begin
      //Axis.Width := 1;
      Axis.Color := value;
      Ticks.Color := value;
      MinorTicks.Color := value;
      TicksInner.Color := value;
      LabelsFont.Color := value;
      Title.Font.Color := value;
    end;
end;

Procedure SetCustomAxisAsLeftAxis(aChart : Tchart; aCustomAxis : TChartAxis);
begin
  aChart.LeftAxis := aCustomAxis;
end;

Procedure SetCustomAxisAsRightAxis(aChart : Tchart; aCustomAxis : TChartAxis);
begin
  aChart.RightAxis := aCustomAxis;
end;

procedure SetTitle(aChart : TChart;const Value : string);
begin
  with aChart.Title do
  begin
    Text.Clear;
    Text.add(Value);
  end;
end;

procedure SetFootComment(aChart: Tchart; const Comment: String);
begin
  with aChart.Foot do
  begin
    if Text.Text = '' then
      Text.Add ('Commentaires : ');
    Text.Insert (0,Comment);
    Visible := true;
  end;
end;

Procedure SetAxisMinMax(aChartAxis : tChartAxis; aValueFormat, aMin, aMax : String);
var
 Min, Max, Flip: Double;

begin
  if (aValueFormat='dd/mm') then
    begin
      aChartAxis.DateTimeFormat := aValueFormat;
      Min := StrToDate(aMin);
      Max := StrToDate(aMax);
    end
  else
    begin
      aChartAxis.AxisValuesformat := aValueFormat;
      Min := StrToFloat(aMin);
      Max := StrToFloat(aMax);
    end;

  If (Min > Max) then
    begin
      Flip := Min;
      Min := Max;
      Max := Flip;
    end;

  With aChartAxis do
    begin      Automatic  := False;
      Minimum := 0;
      Maximum := 0;
      AutomaticMaximum  := False;
      AutomaticMinimum  := False;
      Maximum := Max;
      Minimum := Min;
    end;
end;

function CreateSerie(aChart : TChart; const NomSerie, chLegende, NomType, chHoriz, chVert : String; const aColor : TColor; const  XFormatDateTime: Boolean) : TChartSeries;
var
  Serie : TChartSeries;
  ClassTmp : TChartSeriesClass;
  I :Integer;

begin
  Result := nil;
  Serie := GetSerieFromName (aChart, NomSerie);
  if not Assigned (Serie) then
    begin
      ClassTmp := TChartSeriesClass(GetClass(NomType));
      if ClassTmp <> nil then
        Serie := ClassTmp.Create (aChart) as TChartSeries
      else
        Serie := TLineSeries.Create(aChart);

      Serie.Name := NomSerie;
      Serie.Parentchart := aChart;

      // Default series style
      if Serie is TBarSeries then
        begin
          (Serie as TBarSeries).CustomBarWidth := 1;
          (Serie as TBarSeries).BarPen.Visible := False;
        end
      else
      if (Serie is TAreaSeries) then
        begin
          (Serie as TAreaSeries).AreaLinesPen.Color := Serie.SeriesColor;
          (Serie as TAreaSeries).AreaLinesPen.Visible := False;
          (Serie as TAreaSeries).LinePen.Color := Serie.SeriesColor;
          (Serie as TAreaSeries).LinePen.Visible := False;
        end
      else
      if (Serie is TChartShape) then
         begin
           (Serie as TChartShape).Marks.Arrow.Visible := True;
           (Serie as TChartShape).Marks.Callout.Brush.Color := aColor;
           (Serie as TChartShape).Marks.Callout.Arrow.Visible := True;
           (Serie as TChartShape).Marks.Visible := False;
           (Serie as TChartShape).SeriesColor := aColor;
           (Serie as TChartShape).Brush.Color:= acolor;
           (Serie as TChartShape).Style := chasRectangle;
           (Serie as TChartShape).XValues.Name := 'X';
           (Serie as TChartShape).XValues.Order := loAscending;
           (Serie as TChartShape).YValues.Name := 'Y';
           (Serie as TChartShape).YValues.Order := loNone;
         end
      else
      if (Serie is TPointSeries) then
        begin
          with (Serie as TPointSeries).Pointer do
            begin
              Style := psDownTriangle; //psTriangle;
              HorizSize := 5;
              VertSize := 5;
            end;
        end;

      // si pas de légende définie, pas d'affichage de la légende
      if (chLegende <> '') then
        Serie.Title := chLegende
      else
        Serie.ShowInLegend := False;

      // Horizontal axis
      if (AnsiCompareText(chHoriz,'BottomAxis') = 0) then
        Serie.HorizAxis := aBottomAxis
      else
        if (AnsiCompareText(chHoriz,'TopAxis') = 0) then
          Serie.HorizAxis := aBottomAxis
          // CustAxisBottom1
          else
            if (AnsiCompareText(chHoriz,'CustAxisBottom1') = 0) then
             SetHoriAxisSerieCustomAxes(aChart,aChart.CustomAxes[4],NomSerie)
        else
          // Default
          Serie.HorizAxis := aBottomAxis;

      // Vertical Axis
      if (AnsiCompareText(chVert,'LeftAxis') = 0) then
        Serie.VertAxis := aLeftAxis
      else
        if (AnsiCompareText(chVert,'RightAxis') = 0) then
          Serie.VertAxis := aRightAxis
        else
          // Axes Custom ajoutés
          if (AnsiCompareText(chVert,'CustomAxisLeft1') = 0) then
             SetVertAxisSerieCustomAxes(aChart,aChart.CustomAxes[0],NomSerie)
          else
             // Axes Custom ajoutés
             if (AnsiCompareText(chVert,'CustomAxisLeft2') = 0) then
               SetVertAxisSerieCustomAxes(aChart,aChart.CustomAxes[1],NomSerie)
             else
               // Axes Custom ajoutés
               if (AnsiCompareText(chVert,'CustomAxisRight1') = 0) then
                  SetVertAxisSerieCustomAxes(aChart,aChart.CustomAxes[2],NomSerie)
               else
                  // Axes Custom ajoutés
                  if (AnsiCompareText(chVert,'CustomAxisRight2') = 0) then
                    SetVertAxisSerieCustomAxes(aChart,aChart.CustomAxes[3],NomSerie)
               else
                 //default
                 Serie.VertAxis := aRightAxis;

      Serie.Marks.Visible := False;
      Serie.SeriesColor := aColor;
      // X values sous forme de datetime
      if (XFormatDateTime) then
        Serie.XValues.DateTime := True
      else
        Serie.XValues.DateTime := False;
    end
  else
    // Recréation de la série alors quelle existe déjà
    // Effacement des données
    Serie.Clear;
  Result := Serie;  
end;

Procedure AddValueSerie(aChart : TChart; const NomSerie: String;  CoordonneeX, CoordonneeY : Double);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.AddXY(CoordonneeX, CoordonneeY);
end;

Procedure SetLineSerieDotStyle(aChart : TChart; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.Pen.Style := psDot;
end;

Procedure HideSerie(aChart : TChart; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.visible := False;
end;

Procedure ShowSerie(aChart : TChart; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.Visible := True;
end;


Procedure SetVertAxisSerieCustomAxes(aChart : TChart; aCustomAxis : TChartAxis; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
    begin
       // sr.LeftAxis := nil;
       // Sr.VertAxis := nil;
       sr.CustomVertAxis := aCustomAxis;
    end;
end;

Procedure SetHoriAxisSerieCustomAxes(aChart : TChart; aCustomAxis : TChartAxis; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
    begin
       // sr.LeftAxis := nil;
       // Sr.VertAxis := nil;
       sr.CustomVertAxis := aCustomAxis;
    end;
end;

Procedure SetLineLinePenWidth(aChart : TChart; const NomSerie: String; aPenSize : integer);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     if Sr is TLineSeries then
        begin
          (Sr as TLineSeries).LinePen.Width := aPenSize;
        end;
end;

Procedure ShowLegend(aChart : TChart; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.ShowInLegend := True;
end;

Procedure HideLegend(aChart : TChart; const NomSerie: String);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     sr.ShowInLegend := False;
end;

Procedure SetAreaSeriesBorder(aChart : TChart; const NomSerie: String;AVisible : boolean);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     if Sr is TAreaSeries then
//        With (Sr as TAreaSeries) do
          begin
//            tAreaSeries(sr). options.Border.Visible := AVisible;
          end;
end;

Procedure SetAreaSeriesGradient(aChart : TChart; const NomSerie: String;const aStartColor, aEndColor : tcolor);
var
  Sr : TChartSeries;
begin
  Sr := GetSerieFromName (aChart, NomSerie);
  if Assigned(sr) then
     if Sr is TAreaSeries then
        With (Sr as TAreaSeries).Gradient do
          begin
            StartColor := aStartColor;
            EndColor := aEndColor;
            Direction := gdTopBottom; //gdTopBottom, gdBottomTop, gdLeftRight, gdRightLeft
            visible := true;
          end;
end;

procedure AddComments(aChart : TChart; Comments: TStringList);
var
  i : integer;

begin
  for i:= 0 to Comments.Count-1 do
  begin
    AddComment(aChart,comments.Strings[i]);
  end;
end;

procedure AddComment(aChart : TChart; const Comment: String);
begin
  with aChart.SubFoot do
  begin
       Text.Insert (0,Comment);
       Visible := true;
  end;
end;

procedure ClearComment(aChart : TChart);
begin
  aChart.Foot.Text.Text := '';
end;

procedure AddItbLogo(aChart : TChart);
var
 aSerie : TChartSeries;
begin

//  aChart.BackImage := '';
// Insetion du logo Itb dans le chart ...
// aSerie := TChartShape.Create(aChart);

end;

function GetSerieFromName(aChart : TChart; const aName: string): TChartSeries;
var
  Sr : TChartSeries;
  I : integer;
  
begin
  Result := nil;
  if (achart.SeriesList.Count > 0) then
     begin
       for I := 0 to achart.SeriesList.Count-1 do
       begin
         Sr := achart.SeriesList.Items[I];
         if AnsiCompareText(Sr.Name, aName) = 0 then
            begin
              Result := Sr;
              Break;
            end;
       end;
     end;
end;

(*
function GetCustomAxisFromName(aChart : TChart; const aName: string) : TChartAxis;
// A revoir ???// pas prop name à Tchartaxis// les customs axes sont ils dans cette collection ???// Chart1.CustomAxes.Items[0].Free;var  Ca : TChartAxis;
  I  : Integer;
begin
  Result := nil;
  (*
  if (aChart.CustomAxes.count > 0) then
     begin
       for I := 0 to aChart.CustomAxes.Count-1 do
       begin
         Ca := aChart.CustomAxes.Items[I];
         if ( AnsiCompareText(Ca.title.caption, aName) = 0 ) then
            begin
              Result := Ca;
              Break;
            end;
       end;
     end;
  if (aChart.AxesList.count > 0) then
     begin
       for I := 0 to aChart.AxesList.Count-1 do
       begin
         Ca := aChart.AxesList[I];
         if ( AnsiCompareText(Ca.title.caption, aName) = 0 ) then
            begin
              Result := Ca;
              Break;
            end;
       end;
     end;

end;
*)

begin
end.
