unit udlgBiplot;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls, PageControlEx,
{$ifdef AppliHector}
   sdl_Matrix,RComponents,
   Sdl_Datatable,CtnDataTable,
{$endif}
  SDL_rchart;

type
  TdlgBiplot = class(TADlgForm)
    pc: TPageControlEx;
    TSBiplot2D: TTabSheet;
    TSBiplot3D: TTabSheet;
    Biplot2D: TRChart;
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure DessineBiplot2D(data : TDatatable; NomLigne,NomColonne : TStringList);
  end;

function ShowBiplot (ATitre : string; data : TDatatable; NomLigne,NomColonne : TStringList) : boolean;

implementation

{$R *.dfm}
uses
  ctnsystools;

function ShowBiplot (ATitre : string; data : TDatatable; NomLigne,NomColonne : TStringList) : boolean;
begin
end;

procedure TdlgBiplot.DessineBiplot2D (data : TDatatable; NomLigne,NomColonne : TStringList);
begin
  with Biplot2D do
  begin         // display scores
    ClearGraf;
(*
    Scale1X.Caption := 'PC '+IntToStr(FIRSTPC);
    Scale1Y.Caption := 'PC '+IntToStr(SECONDPC);
    Caption := 'Score/Score Plot - '+RGScaling.Items[RGScaling.Itemindex];
    x := 0;
    for i:=1 to TabEdData.NrOfColumns do
    begin
      s := StdDev.Elem[i];
      if s <> 0.0 then
      x := x + GetEigenResult (FIRSTPC,i) * (TabEdData.Elem [i,1]-Mean.Elem[i])/s;
    end;
    y := 0;
    for i:=1 to TabEdData.NrOfColumns do
    begin
      s := StdDev.Elem[i];
      if s <> 0.0 then
      y := y + GetEigenResult (SECONDPC,i) * (TabEdData.Elem[i,1]-Mean.Elem[i])/s;
    end;
    MoveTo (x,y);
    for obj:=1 to TabEdData.NrOfRows do
    begin
      x := 0;
      for i:=1 to TabEdData.NrOfColumns do
      begin
        s := StdDev.Elem[i];
        if s <> 0.0 then
        x := x + GetEigenResult (FIRSTPC,i) * (TabEdData.Elem[i,obj]-Mean.Elem[i])/s;
      end;
      y := 0;
      for i:=1 to TabEdData.NrOfColumns do
      begin
        s := StdDev.Elem[i];
        if s <> 0.0 then
        y := y + GetEigenResult (SECONDPC,i) * (TabEdData.Elem[i,obj]-Mean.Elem[i])/s;
      end;
      DataColor := MapColors(TabEdData.RowAttrib[obj]);
      MarkAt (x,y,6);
    end;
*)
    AutoRange(1, 3);
    ShowGraf;
  end;
end;

end.
