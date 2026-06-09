{ 29/09/2014 08:42:05 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
unit udlgAMMI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls,
  Wizard,Menus,
  sdl_Matrix,
   Sdl_Datatable,CtnDataTable,
  ExtCtrls, SDL_NumLab, SDL_Rot3D;

type
  TdlgAMMI = class(TADlgForm)
    Rot3D1: TRot3D;
    PanelCommandes: TPanel;
    SBAngX: TScrollBar;
    SBAngY: TScrollBar;
    SBAngZ: TScrollBar;
    NLabAlpha: TNumLab;
    NLabBeta: TNumLab;
    NLabGamma: TNumLab;
    procedure Rot3D1MouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure Rot3D1MouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure Rot3D1MouseUp(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SBAngXChange(Sender: TObject);
    procedure PanelCommandesClick(Sender: TObject);
    procedure SBAngZChange(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure Rot3D1MouseWheelDown(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure Rot3D1MouseWheelUp(Sender: TObject; Shift: TShiftState;
      MousePos: TPoint; var Handled: Boolean);
    procedure SBAngYChange(Sender: TObject);
  private
    { Déclarations privées }
    vax, vay        : double;
    dvax, dvay      : double;
    MousePosX,
    MousePosY       : integer;
    LastItemFound   : longint;
    LastFoundColor  : TColor;
    fdfComp,
    fdfGen,
    fdfEnv : TCtnDataTable;
    procedure Rot3D1DataRendered(Sender: TObject; Canvas: TCanvas);
  public
    { Déclarations publiques }
  end;

function ShowAMMI (ATitre : string; dfComp,dfGen,dfEnv : TCtnDataTable) : boolean;

implementation

uses
  SDL_SDLBase;

{$R *.dfm}

function ShowAMMI (ATitre : string; dfComp,dfGen,dfEnv : TCtnDataTable) : boolean;
begin
{$ifdef AppliHector}
  with TDlgAmmi.Create(Application.MainForm) do
  try
    fdfComp := dfComp;
    fdfGen := dfGen;
    fdfEnv := dfEnv;
    Rot3D1.OnDataRendered := Rot3D1DataRendered;
    ShowModal;
  finally
    Free;
  end;
{$endif}
end;

procedure TdlgAMMI.Rot3D1MouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ItemP : longint;
  ItPar : Tr3ChartItem;
  dist  : double;

begin
if (Rot3D1.MouseAction = maNone) and (ssLeft in Shift) then
  begin
  with Rot3D1 do
    begin
    ItemP := FindNearestItemScreen (X, Y, tkEveryThing, dist);
    if ItemP <> -1 then
      begin
      LastItemFound := ItemP;                  { mark found item red }
      Itpar := GetItemParams (Itemp);
      LastFoundColor := ItPar.Color;
      ItPar.Color := clRed;
      SetItemParams (ItemP, ItPar);
      MakeVisible;
(*
      FrmInfo.Left := Form1.Left+X+30;{ display coords of found item }
      FrmInfo.Top := Form1.Top+Y+30;
      FrmInfo.NLXCoord.Value := ItPar.x;
      FrmInfo.NLYCoord.Value := ItPar.y;
      FrmInfo.NLZCoord.Value := ItPar.z;
      FrmInfo.Show;
*)
      end;
    end;
  end;
end;

procedure TdlgAMMI.Rot3D1MouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  MousePosX := X;
  MousePosY := Y;
  if ssLeft in Shift then
     begin
       vax := Rot3D1.ViewAngleX;
       vay := Rot3D1.ViewAngley;
     end;

end;

procedure TdlgAMMI.Rot3D1MouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  ItPar : Tr3ChartItem;

begin
if LastItemFound <> -1 then
  begin
  Itpar := Rot3D1.GetItemParams (LastItemFound);
  ItPar.Color := LastFoundColor;
  Rot3D1.SetItemParams (LastItemFound, ItPar);
  Rot3D1.MakeVisible;
//  FrmInfo.Hide;
  end;
end;

procedure TdlgAMMI.SBAngXChange(Sender: TObject);
begin
  inherited;
  Rot3D1.ViewAngleX := SBAngX.Position;
  NLabAlpha.Value := SBAngX.Position;
end;

procedure TdlgAMMI.PanelCommandesClick(Sender: TObject);
begin
  inherited;
  Rot3D1.ViewAngleY := SBAngY.Position;
  NLabBeta.Value := SBAngY.Position;
end;

procedure TdlgAMMI.SBAngZChange(Sender: TObject);
begin
  inherited;
  Rot3D1.ViewAngleZ := SBAngZ.Position;
  NLabGamma.Value := SBAngZ.Position;
end;

procedure TdlgAMMI.FormShow(Sender: TObject);
var
  i : integer;
  rx, ry, rz : double;

begin
  inherited;
  Rot3D1.CentX := Rot3d1.Width div 2;
  Rot3D1.CentY := (Rot3d1.Height) div 2;
  Rot3D1.IsoMetric := true;
  // Gen
  Rot3D1.ColorData := clGreen;
  for i:=1 to fdfGen.NrOfRows do
  begin
    rx := fdfGen.Elem [1,i];
    ry := fdfGen.Elem [2,i];
    rz := fdfGen.Elem [3,i];
    Rot3D1.MarkAt (	rx	,	ry	,	rz	,	9	);
  end;

  Rot3D1.ColorData := clRed;
  for i:=1 to fdfEnv.NrOfRows do
  begin
    rx := fdfEnv.Elem [1,i];
    ry := fdfEnv.Elem [2,i];
    rz := fdfEnv.Elem [3,i];
    rot3D1.Line (0,0,0,rx,ry,rz);
    Rot3D1.MarkAt (	rx	,	ry	,	rz	,	64+i	);
  end;

  Rot3D1.MakeVisible;
  LastItemFound := -1;
end;

procedure TdlgAMMI.Rot3D1DataRendered(Sender: TObject; Canvas: TCanvas);
var
  i : integer;

begin
(*
  Canvas.Brush.Style := bsClear;
  Canvas.Font.Color := clRed;
  Canvas.TextOut(Rot3D1.CentX, Rot3D1.CentY, 'HALLO');
        if i+dfEnv.NrOfRows <= 30 then
           begin
             lbl := TextLabels[i+dfEnv.NrOfRows];
             lbl.Transparent := true;
             lbl.Mode := tlSimple;//tlShadow;
             lbl.PosX := x;
             lbl.PosY := y;
             lbl.AttachToData := tlamBoth;
             lbl.Caption := dfGen.rowName[i];
             lbl.layer := ActiveLayer;
//             lbl.Alignment := taRightJustify;
             lbl.Font.Color := clBlue;
             lbl.Font.style := [];
             lbl.Font.Size := 7;
             lbl.Font.Name := 'Small fonts';
//             lbl.Font.Size := 8;
//             lbl.Font.Name := 'system';
             lbl.visible := true;
           end;
*)
end;

procedure TdlgAMMI.Rot3D1MouseWheelDown(Sender: TObject;
  Shift: TShiftState; MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
// Zoom

end;

procedure TdlgAMMI.Rot3D1MouseWheelUp(Sender: TObject; Shift: TShiftState;
  MousePos: TPoint; var Handled: Boolean);
begin
  inherited;
  //Zoom

end;

procedure TdlgAMMI.SBAngYChange(Sender: TObject);
begin
  inherited;
  Rot3D1.ViewAngleY := SBAngY.Position;
  NLabBeta.Value := SBAngY.Position;
end;

end.
