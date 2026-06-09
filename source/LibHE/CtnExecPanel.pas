{ 26/03/2012 20:41:43 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 19/03/2004 14:51:25 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in   }
{$INCLUDE Directives.pas}
{   PROJET : Objets Containers
    unité CtnExecPanel.pas
    Mise à jour le 17/08/1998
    Copyright (c) 95,98 Hervé Escriou,  Ver 6.0   }

{$IMPORTEDDATA OFF}

unit CtnExecPanel;

{$R-}

interface

uses Windows, SysUtils, Messages, Classes, Controls, Forms,
     Graphics, Menus,  Buttons, ExtCtrls,ComCtrls, Db,
     DbCtrls,CtnConsts,HeCtn;


type
  TCtnExecButton = class;

  TCtnExecGlyph = (ngEnabled, ngDisabled);
  TCtnNavigateBtn = (nbLoadCurrent, nbLoad, nbStore, nbStoreCurrent,
                  nbDelete);
  TCtnExecButtonSet = set of TCtnNavigateBtn;
  TCtnExecButtonStyle = set of (nsAllowTimer, nsFocusRect);

  ECtnExecClick = procedure (Sender: TObject; Button: TCtnNavigateBtn) of object;

{ TCtnExec }

  TCtnExec = class (TCustomPanel)
  private
    FCtnObject: TCustomCtnObject;
    FVisibleButtons: TCtnExecButtonSet;
    FHints: TStrings;
    ButtonWidth: Integer;
    MinBtnSize: TPoint;
    FOnNavClick: ECtnExecClick;
    FBeforeAction: ECtnExecClick;
    FocusedButton: TCtnNavigateBtn;
    FConfirmDelete: Boolean;
    FFlat: Boolean;
    procedure ClickHandler(Sender: TObject);
    function GetCtnObject: TCustomCtnObject;
    procedure SetCtnObject(Value: TCustomCtnObject);
    procedure InitButtons;
    procedure InitHints;
    procedure BtnMouseDown (Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
    procedure SetVisible(Value: TCtnExecButtonSet);
    procedure AdjustSize (var W: Integer; var H: Integer);
    procedure HintsChanged(Sender: TObject);
    procedure SetHints(Value: TStrings);
    procedure SetFlat(Value: Boolean);
    procedure WMSize(var Message: TWMSize);  message WM_SIZE;
    procedure WMSetFocus(var Message: TWMSetFocus); message WM_SETFOCUS;
    procedure WMKillFocus(var Message: TWMKillFocus); message WM_KILLFOCUS;
    procedure WMGetDlgCode(var Message: TWMGetDlgCode); message WM_GETDLGCODE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
  protected
    Buttons: array[TCtnNavigateBtn] of TCtnExecButton;
    procedure DataChanged;
    procedure EditingChanged;
    procedure ActiveChanged;
    procedure Loaded; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure Notification(AComponent: TComponent;
      Operation: TOperation); override;
    procedure GetChildren(Proc: TGetChildProc; Root: TComponent); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetBounds(ALeft, ATop, AWidth, AHeight: Integer); override;
    procedure BtnClick(Index: TCtnNavigateBtn);
  published
    property CtnObject: TCustomCtnObject read GetCtnObject write SetCtnObject;
    property VisibleButtons: TCtnExecButtonSet read FVisibleButtons write SetVisible
      default [nbLoadCurrent, nbLoad, nbStore, nbDelete];
    property Align;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Flat: Boolean read FFlat write SetFlat default False;
    property Ctl3D;
    property Hints: TStrings read FHints write SetHints;
    property ParentCtl3D;
    property ParentShowHint;
    property PopupMenu;
    property ConfirmDelete: Boolean read FConfirmDelete write FConfirmDelete default True;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property BeforeAction: ECtnExecClick read FBeforeAction write FBeforeAction;
    property OnClick: ECtnExecClick read FOnNavClick write FOnNavClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnResize;
    property OnStartDrag;
  end;

{ TCtnExecButton }

  TCtnExecButton = class(TSpeedButton)
  private
    FIndex: TCtnNavigateBtn;
    FNavStyle: TCtnExecButtonStyle;
    FRepeatTimer: TTimer;
    procedure TimerExpired(Sender: TObject);
  protected
    procedure Paint; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
  public
    destructor Destroy; override;
    property NavStyle: TCtnExecButtonStyle read FNavStyle write FNavStyle;
    property Index : TCtnNavigateBtn read FIndex write FIndex;
  end;

implementation

uses Clipbrd, DBConsts, Dialogs;

{$R CTNEXECPANEL}

{ TCtnExec }

var
  CtnBtnTypeName: array[TCtnNavigateBtn] of PChar = ('LOADCURRENT', 'LOAD', 'STORE'
    ,'STORECURRENT', 'SUPPRESS');
(*
  CtnBtnHintId: array[TCtnNavigateBtn] of Pointer = (@SLoadCurrentObject, @SLoadObject,
     @SStoreObject,@SStoreObject, @SSuppressObject);
*)

constructor TCtnExec.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle - [csAcceptsControls, csSetCaption] + [csOpaque];
  if not NewStyleControls then ControlStyle := ControlStyle + [csFramed];
  FVisibleButtons := [nbLoad, nbStore, nbDelete];
  FHints := TStringList.Create;
  TStringList(FHints).OnChange := HintsChanged;
  InitButtons;
  BevelOuter := bvNone;
  BevelInner := bvNone;
  Width := 241;
  Height := 25;
  ButtonWidth := 0;
  FocusedButton := nbLoadCurrent;
  FConfirmDelete := True;
  FullRepaint := False;
end;

destructor TCtnExec.Destroy;
begin
  FHints.Free;
  inherited Destroy;
end;

procedure TCtnExec.InitButtons;
var
  I: TCtnNavigateBtn;
  Btn: TCtnExecButton;
  X: Integer;
  ResName: string;
begin
  MinBtnSize := Point(20, 18);
  X := 0;
  for I := Low(Buttons) to High(Buttons) do
  begin
    Btn := TCtnExecButton.Create (Self);
    Btn.Flat := Flat;
    Btn.Index := I;
    Btn.Visible := I in FVisibleButtons;
    Btn.Enabled := True;
    Btn.SetBounds (X, 0, MinBtnSize.X, MinBtnSize.Y);
    FmtStr(ResName, 'dbn_%s', [CtnBtnTypeName[I]]);
    Btn.Glyph.LoadFromResourceName(HInstance, ResName);
    Btn.NumGlyphs := 2;
    Btn.Enabled := False;
    Btn.Enabled := True;
    Btn.OnClick := ClickHandler;
    Btn.OnMouseDown := BtnMouseDown;
    Btn.Parent := Self;
    Buttons[I] := Btn;
    X := X + MinBtnSize.X;
  end;
  InitHints;
  Buttons[nbLoad].NavStyle := Buttons[nbLoad].NavStyle + [nsAllowTimer];
  Buttons[nbStore].NavStyle  := Buttons[nbStore].NavStyle + [nsAllowTimer];
end;

procedure TCtnExec.InitHints;
var
  I: Integer;
  J: TCtnNavigateBtn;
begin
(*
  for J := Low(Buttons) to High(Buttons) do
    Buttons[J].Hint := LoadResString(CtnBtnHintId[J]);
*)
  J := Low(Buttons);
  for I := 0 to (FHints.Count - 1) do
  begin
    if FHints.Strings[I] <> '' then Buttons[J].Hint := FHints.Strings[I];
    if J = High(Buttons) then Exit;
    Inc(J);
  end;
end;

procedure TCtnExec.HintsChanged(Sender: TObject);
begin
  InitHints;
end;

procedure TCtnExec.SetFlat(Value: Boolean);
var
  I: TCtnNavigateBtn;
begin
  if FFlat <> Value then
  begin
    FFlat := Value;
    for I := Low(Buttons) to High(Buttons) do
      Buttons[I].Flat := Value;
  end;
end;

procedure TCtnExec.SetHints(Value: TStrings);
begin
  FHints.Assign(Value);
end;

procedure TCtnExec.GetChildren(Proc: TGetChildProc; Root: TComponent);
begin
end;

procedure TCtnExec.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and
    (AComponent = FCtnObject) then CtnObject := nil;
end;

procedure TCtnExec.SetVisible(Value: TCtnExecButtonSet);
var
  I: TCtnNavigateBtn;
  W, H: Integer;
begin
  W := Width;
  H := Height;
  FVisibleButtons := Value;
  for I := Low(Buttons) to High(Buttons) do
    Buttons[I].Visible := I in FVisibleButtons;
  AdjustSize (W, H);
  if (W <> Width) or (H <> Height) then
    inherited SetBounds (Left, Top, W, H);
  Invalidate;
end;

procedure TCtnExec.AdjustSize (var W: Integer; var H: Integer);
var
  Count: Integer;
  MinW: Integer;
  I: TCtnNavigateBtn;
  Space, Temp, Remain: Integer;
  X: Integer;
begin
  if (csLoading in ComponentState) then Exit;
  if Buttons[nbLoadCurrent] = nil then Exit;

  Count := 0;
  for I := Low(Buttons) to High(Buttons) do
  begin
    if Buttons[I].Visible then
    begin
      Inc(Count);
    end;
  end;
  if Count = 0 then Inc(Count);

  MinW := Count * MinBtnSize.X;
  if W < MinW then W := MinW;
  if H < MinBtnSize.Y then H := MinBtnSize.Y;

  ButtonWidth := W div Count;
  Temp := Count * ButtonWidth;
  if Align = alNone then W := Temp;

  X := 0;
  Remain := W - Temp;
  Temp := Count div 2;
  for I := Low(Buttons) to High(Buttons) do
  begin
    if Buttons[I].Visible then
    begin
      Space := 0;
      if Remain <> 0 then
      begin
        Dec(Temp, Remain);
        if Temp < 0 then
        begin
          Inc(Temp, Count);
          Space := 1;
        end;
      end;
      Buttons[I].SetBounds(X, 0, ButtonWidth + Space, Height);
      Inc(X, ButtonWidth + Space);
    end
    else
      Buttons[I].SetBounds (Width + 1, 0, ButtonWidth, Height);
  end;
end;

procedure TCtnExec.SetBounds(ALeft, ATop, AWidth, AHeight: Integer);
var
  W, H: Integer;
begin
  W := AWidth;
  H := AHeight;
  if not HandleAllocated then AdjustSize (W, H);
  inherited SetBounds (ALeft, ATop, W, H);
end;

procedure TCtnExec.WMSize(var Message: TWMSize);
var
  W, H: Integer;
begin
  inherited;
  { check for minimum size }
  W := Width;
  H := Height;
  AdjustSize (W, H);
  if (W <> Width) or (H <> Height) then
    inherited SetBounds(Left, Top, W, H);
  Message.Result := 0;
end;

procedure TCtnExec.ClickHandler(Sender: TObject);
begin
  BtnClick (TCtnExecButton (Sender).Index);
end;

procedure TCtnExec.BtnMouseDown(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  OldFocus: TCtnNavigateBtn;
begin
  OldFocus := FocusedButton;
  FocusedButton := TCtnExecButton (Sender).Index;
  if TabStop and (GetFocus <> Handle) and CanFocus then
  begin
    SetFocus;
    if (GetFocus <> Handle) then
      Exit;
  end
  else if TabStop and (GetFocus = Handle) and (OldFocus <> FocusedButton) then
  begin
    Buttons[OldFocus].Invalidate;
    Buttons[FocusedButton].Invalidate;
  end;
end;

procedure TCtnExec.BtnClick(Index: TCtnNavigateBtn);
begin
  if (CtnObject <> nil) then
  begin
    if not (csDesigning in ComponentState) and Assigned(FBeforeAction) then
      FBeforeAction(Self, Index);
    with CtnObject do
    begin
      case Index of
        nbLoad: Load;
        nbLoadCurrent: LoadCurrent;
        nbStore: Store;
        nbDelete:
          if not FConfirmDelete or
            (MessageDlg(SDeleteRecordQuestion, mtConfirmation,
            mbOKCancel, 0) <> idCancel) then Suppress;
      end;
    end;
  end;
  if not (csDesigning in ComponentState) and Assigned(FOnNavClick) then
    FOnNavClick(Self, Index);
end;

procedure TCtnExec.WMSetFocus(var Message: TWMSetFocus);
begin
  Buttons[FocusedButton].Invalidate;
end;

procedure TCtnExec.WMKillFocus(var Message: TWMKillFocus);
begin
  Buttons[FocusedButton].Invalidate;
end;

procedure TCtnExec.KeyDown(var Key: Word; Shift: TShiftState);
var
  NewFocus: TCtnNavigateBtn;
  OldFocus: TCtnNavigateBtn;
begin
  OldFocus := FocusedButton;
  case Key of
    VK_RIGHT:
      begin
        NewFocus := FocusedButton;
        repeat
          if NewFocus < High(Buttons) then
            NewFocus := Succ(NewFocus);
        until (NewFocus = High(Buttons)) or (Buttons[NewFocus].Visible);
        if NewFocus <> FocusedButton then
        begin
          FocusedButton := NewFocus;
          Buttons[OldFocus].Invalidate;
          Buttons[FocusedButton].Invalidate;
        end;
      end;
    VK_LEFT:
      begin
        NewFocus := FocusedButton;
        repeat
          if NewFocus > Low(Buttons) then
            NewFocus := Pred(NewFocus);
        until (NewFocus = Low(Buttons)) or (Buttons[NewFocus].Visible);
        if NewFocus <> FocusedButton then
        begin
          FocusedButton := NewFocus;
          Buttons[OldFocus].Invalidate;
          Buttons[FocusedButton].Invalidate;
        end;
      end;
    VK_SPACE:
      begin
        if Buttons[FocusedButton].Enabled then
          Buttons[FocusedButton].Click;
      end;
  end;
end;

procedure TCtnExec.WMGetDlgCode(var Message: TWMGetDlgCode);
begin
  Message.Result := DLGC_WANTARROWS;
end;

procedure TCtnExec.DataChanged;
var
  UpEnable, DnEnable: Boolean;
begin
(*
  UpEnable := Enabled and FDataLink.Active and not FDataLink.DataSet.BOF;
  DnEnable := Enabled and FDataLink.Active and not FDataLink.DataSet.EOF;
  Buttons[nbFirst].Enabled := UpEnable;
  Buttons[nbPrior].Enabled := UpEnable;
  Buttons[nbNext].Enabled := DnEnable;
  Buttons[nbLast].Enabled := DnEnable;
  Buttons[nbDelete].Enabled := Enabled and FDataLink.Active and
    FDataLink.DataSet.CanModify and
    not (FDataLink.DataSet.BOF and FDataLink.DataSet.EOF);
*)
end;

procedure TCtnExec.EditingChanged;
var
  CanModify: Boolean;
begin
(*
  CanModify := Enabled and FDataLink.Active and FDataLink.DataSet.CanModify;
  Buttons[nbInsert].Enabled := CanModify;
  Buttons[nbEdit].Enabled := CanModify and not FDataLink.Editing;
  Buttons[nbPost].Enabled := CanModify and FDataLink.Editing;
  Buttons[nbCancel].Enabled := CanModify and FDataLink.Editing;
  Buttons[nbRefresh].Enabled := CanModify;
*)
end;

procedure TCtnExec.ActiveChanged;
var
  I: TCtnNavigateBtn;
  EnabledTmp : boolean;

begin
  EnabledTmp := true;
  if not (Enabled and Assigned (CtnObject)) then
     EnabledTmp := false;
  if Assigned (CtnObject) then
     EnabledTmp := true;
(*
     if not CtnObject.Active then
     EnabledTmp := false;
*)

  if not EnabledTmp then
     for I := Low(Buttons) to High(Buttons) do
      Buttons[I].Enabled := False
  else
    begin
      DataChanged;
      EditingChanged;
    end;
end;

procedure TCtnExec.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  if not (csLoading in ComponentState) then
    ActiveChanged;
end;

procedure TCtnExec.SetCtnObject(Value: TCustomCtnObject);
begin
  if FCtnObject = Value then exit;
  FCtnObject := Value;
(*
  if Assigned (FCtnObject) then
     if not (FCtnObject is TTable) then
        begin
          FVisibleButtons := [nbLoad, nbStore, nbDelete];
        end;
*)
  if not (csLoading in ComponentState) then
    ActiveChanged;
  if Assigned (Value) then Value.FreeNotification(Self);
end;

function TCtnExec.GetCtnObject: TCustomCtnObject;
begin
  Result := FCtnObject;
end;

procedure TCtnExec.Loaded;
var
  W, H: Integer;
begin
  inherited Loaded;
  W := Width;
  H := Height;
  AdjustSize (W, H);
  if (W <> Width) or (H <> Height) then
    inherited SetBounds (Left, Top, W, H);
  InitHints;
  ActiveChanged;
end;

{TCtnExecButton}

destructor TCtnExecButton.Destroy;
begin
  if FRepeatTimer <> nil then
    FRepeatTimer.Free;
  inherited Destroy;
end;

procedure TCtnExecButton.MouseDown(Button: TMouseButton; Shift: TShiftState;
  X, Y: Integer);
begin
  inherited MouseDown (Button, Shift, X, Y);
  if nsAllowTimer in FNavStyle then
  begin
    if FRepeatTimer = nil then
      FRepeatTimer := TTimer.Create(Self);

    FRepeatTimer.OnTimer := TimerExpired;
    FRepeatTimer.Interval := InitRepeatPause;
    FRepeatTimer.Enabled  := True;
  end;
end;

procedure TCtnExecButton.MouseUp(Button: TMouseButton; Shift: TShiftState;
                                  X, Y: Integer);
begin
  inherited MouseUp (Button, Shift, X, Y);
  if FRepeatTimer <> nil then
    FRepeatTimer.Enabled  := False;
end;

procedure TCtnExecButton.TimerExpired(Sender: TObject);
begin
  FRepeatTimer.Interval := RepeatPause;
  if (FState = bsDown) and MouseCapture then
  begin
    try
      Click;
    except
      FRepeatTimer.Enabled := False;
      raise;
    end;
  end;
end;

procedure TCtnExecButton.Paint;
var
  R: TRect;
begin
  inherited Paint;
  if (GetFocus = Parent.Handle) and
     (FIndex = TCtnExec (Parent).FocusedButton) then
  begin
    R := Bounds(0, 0, Width, Height);
    InflateRect(R, -3, -3);
    if FState = bsDown then
      OffsetRect(R, 1, 1);
    DrawFocusRect(Canvas.Handle, R);
  end;
end;



end.
