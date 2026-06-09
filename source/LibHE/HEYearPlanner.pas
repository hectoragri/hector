{ 26/03/2018 21:37:52 (GMT+2:00) > [sysdba] checked in   }
{ 28/01/2015 23:43:33 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.63.10)  }
unit HEYearPlanner;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Yearplan,PlannerInfo,CtnHecCal50Lib;

type
  THEYearPlanner = class(TYearPlanner)
  private
    { Déclarations privées }
    InfoCal: TInformationCalendrier;
    FMasterCAL : TMasterCtnHecCal50;
    procedure WMLButtonUp(var Message: TWMLButtonUp); message WM_LBUTTONUP;
    procedure WMRButtonUp(var Message: TWMRButtonUp); message WM_RBUTTONUP;
    procedure WMLButtonDown(var Message: TWMLButtonDown); message WM_LBUTTONDOWN;
    procedure WMLButtonDblClk(var Message: TWMLButtonDblClk); message WM_LBUTTONDBLCLK;
    procedure WMKeyUp(var Message: TWMKeyUp); message WM_KEYUP;
    procedure WMKillFocus(var Message: TWMSetFocus); message WM_KILLFOCUS;
    function IsXYValidDate(X,Y: Integer) : boolean;
  protected
    { Déclarations protégées }
    procedure DoYearClick (sender : TObject);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    function StrCurrentDate : string;
    function StrStartDate : string;
    function StrEndDate : string;
    procedure SetCAL (MasterCAL : TMasterCtnHecCal50);
    procedure RefreshPlanner;
  published
    { Déclarations publiées }
  end;

procedure Register;

implementation

uses CtnSysTools,Dictios,IdDictios,Constantes;

constructor THEYearPlanner.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  OnYearClick := DoYearClick;
end;

function THEYearPlanner.StrCurrentDate : string;
begin
  if CurrentDate.Day * Currentdate.Month <> 0 then
     Result := IntToStr(CurrentDate.Day)+'/'+IntToStr(CurrentDate.Month)+'/'+IntToStr (year)
   else
     Result := DateToStr (now);
end;

function THEYearPlanner.StrStartDate : string;
begin
  if stDay * stMonth <> 0 then
    Result := Cells[stDay,stMonth]+'/'+IntToStr(StMonth)+'/'+IntToStr (year)
  else
    Result := DateToStr (now);
end;

function THEYearPlanner.StrEndDate : string;
begin
  if enDay * enMonth <> 0 then
    Result := Cells[enDay,enMonth]+'/'+IntToStr(enMonth)+'/'+IntToStr (year)
  else
    Result := DateToStr (now);
end;

procedure THEYearPlanner.WMKeyUp(var Message: TWMKeyUp);
begin
  inherited;
  case Message.CharCode of
    VK_RETURN, VK_ESCAPE:
      begin
      end;
  end;
end;

procedure THEYearPlanner.WMLButtonUp(var Message: TWMLButtonUp);
begin
  inherited;
end;

procedure THEYearPlanner.WMLButtonDown(var Message: TWMLButtonDown);
var
  Pt: TPoint;

begin
  inherited;
//  RefreshPlanner;
end;

procedure THEYearPlanner.WMRButtonUp(var Message: TWMRButtonUp);
var
  tempX,tempY : integer;

begin
  inherited;
end;

procedure THEYearPlanner.SetCAL (MasterCAL : TMasterCtnHecCal50);
begin
  FMasterCal := MasterCal;
  try
    if FMasterCal.CountElement <> 0 then
       Year := StrToInt(FormatDateTime ('yyyy',(FMasterCal.ObjectItems[0] as TCustCtnHecCal50).DateDebut));
  except
  end;
  if Year < 1900 then
     Year := StrToInt(FormatDateTime ('yyyy',now));
  RefreshPlanner;
  Invalidate;
end;

procedure THEYearPlanner.DoYearClick (sender : TObject);
begin
  RefreshPlanner;
end;

procedure THEYearPlanner.RefreshPlanner;
var
  mm,dd,yy: word;
  Cal : TCustCtnHecCal50;
  i : integer;
  j : integer;
  Duree : word;
  DateEnCours : TDate;

begin
  CalculateData;
  if FMasterCal= nil then Exit;
  if FMasterCal.CountElement <> 0 then
     begin
       Cal := FMasterCal.ObjectItems [0] as TCustCtnHecCal50;
       DateEnCours := Cal.DateDebut;
       if DateEnCours <> 0 then
          begin
            DecodeDate(DateEnCours, yy, mm, dd);
            Year := yy;
          end;
      end;

  for i := 0 to FMasterCal.CountElement -1 do
  begin
    Cal := FMasterCal.ObjectItems [i] as TCustCtnHecCal50;
    Duree := trunc (Cal.DateFin-Cal.DateDebut);
    if Duree < 0 then
       Duree := 1;
    DateEnCours := Cal.DateDebut;
    for j := 1 to Duree+1 do
    begin
      DecodeDate(DateEnCours, yy, mm, dd);
      if yy = Year then
         begin
            CellData[mm, dd].CellColor := Cal.Couleur;
            CellData[mm, dd].CustomColor := True;
            CellData[mm, dd].CellHint := Dictionnaires.IdToLibelle (iddic[diDicTypeOperation],cLangage,0,Cal.IDTYPEOPERATION,'');
         end;
      DateEnCours := IncDate(DateEnCours, 1, 0,0);
    end;
  end;
//  Invalidate;
end;

procedure THEYearPlanner.WMKillFocus(var Message: TWMSetFocus);
begin
(*
  if Assigned (InfoCal) then
     InfoCal.Hide;
*)
  inherited;
end;

procedure THEYearPlanner.WMLButtonDblClk(var Message: TWMLButtonDblClk);
var
  Temp: TPoint;
  cX,cY: integer;

begin
  inherited;
exit;
  if not IsXYValidDate (Message.XPos,Message.YPos) then
     exit;
  Temp := ClientToScreen(Point(Message.XPos,Message.YPos));
  if not Assigned (InfoCal) then
     InfoCal := TInformationCalendrier.Create (self);
  with InfoCal do
  begin
    Caption := 'Infos du '+ StrCurrentDate;
  end;
    InfoCal.Top := Temp.Y-InfoCal.Height;
    InfoCal.Left := Temp.X-InfoCal.Width+20;
    InfoCal.BalloonPosition := bsAuto;
    InfoCal.ControlLeft := 0;
    InfoCal.ControlTop := 0;
    InfoCal.ControlWidth := Screen.Width;
    if InfoCal.Top < 0 then
       begin
         InfoCal.ControlLeft := Temp.X-10;
         InfoCal.ControlTop := Temp.Y-25;
         InfoCal.ControlWidth := 20;
         InfoCal.BalloonPosition := bsleft;
         InfoCal.Top := Temp.Y-40;
         InfoCal.Left := Temp.X-InfoCal.Width-20;
       end;

    InfoCal.Show;
end;

function THEYearPlanner.IsXYValidDate(X,Y: Integer) : boolean;
var
  tempX,tempY : integer;

begin
  Result := false;
  XYToCell(X,Y,TempX,TempY);
  if (Cells[TempX,TempY] <> '') and (TempX > 0) and (TempY > 0) then
     Result := true;
end;

//HE
(*
function THEYearPlanner.IsXYValidDate(X,Y: Integer) : boolean;
var
  tempX,tempY : integer;

begin
  Result := false;
  XYToCell(X,Y,TempX,TempY);
  if (Cells[TempX,TempY] <> '') and (TempX > 0) and (TempY > 0) then
     Result := true;
end;

procedure TYearPlanner.XYToCell(X,Y: Integer;var CellX,CellY: Integer);
begin
  { Work out the column }
  if X < Widths[0] then CellX := 0 else
  begin
    CellX := ((X - Widths[0]) div Widths[1]) + 1;
    if CellX > 37 then CellX := 37;
  end;
  { Work out the row }
  if Y < Heights[0] then CellY := 0 else
  begin
    CellY := ((Y - Heights[0]) div Heights[1]) + 1;
    if CellY > 12 then CellY := 12;
  end;
end;
//HE
*)

procedure Register;
begin
  RegisterComponents('ContrôleHE', [THEYearPlanner]);
end;

end.
