{ 18/10/2005 18:22:01 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 03/05/2005 21:16:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 03/05/2005 17:32:30 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 29/04/2005 18:08:46 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit udlgStrucInter;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard, ExtCtrls,
  sdl_dendrogram,
  sdl_colsel,
  sdl_Matrix,
  sdl_rchart, Menus;

type
  TdlgStrucInter = class(TADlgForm)
    Panel1: TPanel;
    Dendro: TDendrogram;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label8: TLabel;
    RGOrientation: TRadioGroup;
    CSelScale: TColSel;
    CSelDendro: TColSel;
    CSelDendroBG: TColSel;
    CSelScaleBG: TColSel;
    RGDistMode: TRadioGroup;
    RGClustMeth: TRadioGroup;
    SBarAlpha: TScrollBar;
    Label5: TLabel;
    SBarHigh: TScrollBar;
    LblScaleWidth: TLabel;
    SBarHorzScaleWid: TScrollBar;
    Label6: TLabel;
    SBarMargin: TScrollBar;
    btnInverser: TButton;
    btnCopy: TToolButton;
    PopMenDendro: TPopupMenu;
    Zoom111: TMenuItem;
    Pan1: TMenuItem;
    ZoomWindow1: TMenuItem;
    ZoombyMouseDrag1: TMenuItem;
    DragCrosshair1: TMenuItem;
    btnColler: TToolButton;
    StatusBar1: TStatusBar;
    procedure RGOrientationClick(Sender: TObject);
    procedure RGDistModeClick(Sender: TObject);
    procedure RGClustMethClick(Sender: TObject);
    procedure SBarAlphaChange(Sender: TObject);
    procedure CSelDendroBGChange(Sender: TObject);
    procedure CSelScaleBGChange(Sender: TObject);
    procedure CSelDendroChange(Sender: TObject);
    procedure CSelScaleChange(Sender: TObject);
    procedure SBarHighChange(Sender: TObject);
    procedure SBarHorzScaleWidChange(Sender: TObject);
    procedure SBarMarginChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnInverserClick(Sender: TObject);
    procedure DendroBeforeShowObjLabel(Sender: TObject; Obj: Integer;
      var Text: String);
    procedure btnCopyClick(Sender: TObject);
    procedure DragCrosshair1Click(Sender: TObject);
    procedure Pan1Click(Sender: TObject);
    procedure ZoomWindow1Click(Sender: TObject);
    procedure ZoombyMouseDrag1Click(Sender: TObject);
    procedure NOClick(Sender: TObject);
  private
    FullDist : double;
    matInversed : boolean;
    procedure LoadData;
  public
    { Déclarations publiques }
    Data : TMatrix;
    Vlignes : TStringList;
    VColonnes : TStringList;

  end;

function ShowDendrogram (ATitre : string; mat : TMatrix; NomLigne,NomColonne : TStringList) : boolean;

implementation

{$R *.dfm}

uses
  sdl_sdlBase, sdl_math2;

function ShowDendrogram (ATitre : string; mat : TMatrix; NomLigne,NomColonne : TStringList) : boolean;
begin
  with TdlgStrucInter.Create(Application.MainForm) do
  try
    Indic.Caption := Indic.Caption +' - '+ATitre;
    Data := Mat;
    vLignes := NomLigne;
    vColonnes := NomColonne;
    result := (ShowModal<>mrCancel);
  finally
    Free;
  end;
end;

(*
function TdlgStrucInter.GetNRows : longint;
begin
  Result := fNrows;
end;

function TdlgStrucInter.GetNCols : longint;
begin
  Result := fNCols;
end;
*)

procedure TdlgStrucInter.RGOrientationClick(Sender: TObject);
begin
  inherited;
  Dendro.Orientation := TDirection(RGOrientation.ItemIndex);
  if (Dendro.Orientation = dirLeftWard) or (Dendro.Orientation = dirRightWard) then
     begin
       SBarHorzScaleWid.Position := Dendro.ScaleWidth;
       LblScaleWidth.Caption := 'Hauteur de l''échelle';
     end
  else
     begin
       SBarHorzScaleWid.Position := Dendro.ScaleHeight;
       LblScaleWidth.Caption := 'Largeur de l''échelle';
     end;
end;

procedure TdlgStrucInter.RGDistModeClick(Sender: TObject);
begin
  inherited;
  Dendro.DistMeasure := TDistMode(RGDistMode.ItemIndex);
  Dendro.AutoRange;
  FullDist := Dendro.DistHigh;
  SBarHigh.Position := 100;
//  ProgressBar1.Position := 0;
end;

procedure TdlgStrucInter.RGClustMethClick(Sender: TObject);
begin
  inherited;
  Dendro.ClusterMethod := TClusterMethod(RGClustMeth.ItemIndex);
  Dendro.AutoRange;
  FullDist := Dendro.DistHigh;
  SBarHigh.Position := 100;
  sBarAlpha.Enabled := (TClusterMethod(RGClustMeth.ItemIndex)=cmFlexLink);
end;

procedure TdlgStrucInter.SBarAlphaChange(Sender: TObject);
begin
  inherited;
  Dendro.SuppressPaint := true;
  Dendro.FlexAlpha := SBarAlpha.Position/100;
  Dendro.AutoRange;
  FullDist := Dendro.DistHigh;
  SBarHigh.Position := 100;
  Dendro.SuppressPaint := false;
end;

procedure TdlgStrucInter.CSelDendroBGChange(Sender: TObject);
begin
  inherited;
  Dendro.ColorDendrogram := CSelDendro.SelColor;
end;

procedure TdlgStrucInter.CSelScaleBGChange(Sender: TObject);
begin
  inherited;
  Dendro.ColorDendrogramBackGnd := CSelDendroBG.SelColor;
end;

procedure TdlgStrucInter.CSelDendroChange(Sender: TObject);
begin
  inherited;
  Dendro.ColorScale := CSelScale.SelColor;
end;

procedure TdlgStrucInter.CSelScaleChange(Sender: TObject);
begin
  inherited;
  Dendro.ColorScaleBackGnd := CSelScaleBG.SelColor;
end;

procedure TdlgStrucInter.SBarHighChange(Sender: TObject);
begin
  inherited;
 Dendro.SetRange (0, Data.NrOfRows, 0, SBarHigh.Position/100*FullDist);

end;

procedure TdlgStrucInter.SBarHorzScaleWidChange(Sender: TObject);
begin
  inherited;
  if (Dendro.Orientation = dirLeftWard) or (Dendro.Orientation = dirRightWard) then
     Dendro.ScaleWidth := SBarHorzScaleWid.Position
  else
     Dendro.ScaleHeight := SBarHorzScaleWid.Position;
end;

procedure TdlgStrucInter.SBarMarginChange(Sender: TObject);
begin
  inherited;
  Dendro.Margin := SBarMargin.Position;
end;

procedure TdlgStrucInter.FormShow(Sender: TObject);
var
  i,j : longint;

begin
  inherited;
  Dendro.SuppressClustAnal := true;
  LoadData;
(*
  Dendro.Data.Resize(NCols,NRows);
  for j:=1 to NRows do
  begin
    for i:=1 to NCols do
      Dendro.Data[i,j] := data[i,j];
  end;
*)
  Dendro.SuppressClustAnal := false;
  RGDistModeClick(Sender);
  RGClustMethClick(Sender);
  RGOrientationClick(Sender);
  SBarMarginChange(sender);
end;

procedure TdlgStrucInter.LoadData;
var
  i,j : longint;

begin
  if matInversed then
     begin
      // Structuration des colonnes
      RGOrientation.ItemIndex := 1;
      RGOrientationClick(Self);
       Dendro.Data.Resize(Data.NrOfColumns,Data.NrOfRows);
       for j:=1 to Data.NrOfRows do
       begin
         for i:=1 to Data.NrOfColumns do
           Dendro.Data[i,j] := data[i,j];
       end;
     end
   else
    begin
      // Structuration des lignes
      RGOrientation.ItemIndex := 3;
      RGOrientationClick(Self);
      Dendro.Data.Resize(data.NrOfRows,Data.NrOfColumns);
      for j:=1 to Data.NrOfColumns do
      begin
        for i:=1 to Data.NrOfRows do
          Dendro.Data[i,j] := data[j,i];
      end;
    end;
end;

procedure TdlgStrucInter.btnInverserClick(Sender: TObject);
var
  i,j : longint;

begin
  inherited;
  Dendro.SuppressClustAnal := true;
  matInversed := not matInversed;
  LoadData;
(*
  Dendro.Data.Resize(NRows,NCols);
  for j:=1 to Ncols do
  begin
    for i:=1 to NRows do
      Dendro.Data[i,j] := data[j,i];
  end;
*)
  Dendro.SuppressClustAnal := false;
  Dendro.AutoRange;
  FullDist := Dendro.DistHigh;
  SBarHigh.Position := 100;
end;

procedure TdlgStrucInter.DendroBeforeShowObjLabel(Sender: TObject;  Obj: Integer; var Text: String);
begin
  inherited;
//
  if obj = 0 then exit;
  if not matInversed then
     begin
       if obj > vLignes.Count then exit;
       text := vLignes[obj-1];
     end
   else
     begin
       if obj > vColonnes.Count then exit;
       text := vColonnes[obj-1];
     end;

end;

procedure TdlgStrucInter.btnCopyClick(Sender: TObject);
begin
  inherited;
  Dendro.CopyToClipboard(true);
end;

procedure TdlgStrucInter.DragCrosshair1Click(Sender: TObject);
begin
  inherited;
  Dendro.MouseAction := maDragCrossH;
end;

procedure TdlgStrucInter.Pan1Click(Sender: TObject);
begin
  inherited;
  Dendro.MouseAction := maPan;
end;

procedure TdlgStrucInter.ZoomWindow1Click(Sender: TObject);
begin
  inherited;
  Dendro.MouseAction := maZoomWind;
end;

procedure TdlgStrucInter.ZoombyMouseDrag1Click(Sender: TObject);
begin
  inherited;
  Dendro.MouseAction := maZoomDrag;
end;

procedure TdlgStrucInter.NOClick(Sender: TObject);
begin
  modalResult := mrCancel;
//  inherited;

end;

end.

