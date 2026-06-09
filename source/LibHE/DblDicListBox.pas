unit DblDicListBox;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, Buttons,
  system.generics.collections,
  DictiosCtrls,DblListBox,IdDictios;

type
  TDualDicListBox = class(TDicListBox)
  private
    { Private declarations }
    FBrother: TDualDicListBox;
    FAcceptBrotherItems, FAcceptOwnItems: Boolean;
    fReadOnly : boolean;
    fItemsList : TList<longint>;
    procedure ClearSelection;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
  protected
    { Protected declarations }
    procedure DraggingOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure DragDropped(Sender, Source: TObject; X, Y: Integer);
    procedure KeyPress(var Key: Char); override;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure SetFocus; override;
  published
    { Published declarations }
    property Brother: TDualDicListBox read FBrother write FBrother;
    property AcceptBrotherItems: Boolean read FAcceptBrotherItems write FAcceptBrotherItems;
    property AcceptOwnItems: Boolean read FAcceptOwnItems write FAcceptOwnItems;
    property ReadOnly : boolean read fReadOnly write fReadonly;
  end;

  TDoubleDicListBox = class(TGroupBox)
  private
    { Private declarations }
    FButtonWidth: Integer;
    FBtnRightOne, FBtnLeftOne, FBtnRightAll, FBtnLeftAll: TSpeedButton;
    FLeftBox, FRightBox: TDualDicListBox;
    FOnleftChange,FOnRightChange : TNotifyEvent;
    FVisibleButtons: TVisibleButtons;
    FMoveOptions: TMoveOptions;
    FBorderStyle : TBorderStyle;
    FDeleteFromLeft : boolean;
    FDeleteFromRight : boolean;
    fReadOnly : boolean;
    fOnLeftClick : TNotifyEvent;
    fOnRightClick : TNotifyEvent;
    procedure SetBorderStyle (value : TBorderStyle);
    procedure SetListBorderStyle (value : TBorderStyle);
    function GetListBorderStyle : TBorderStyle;
    procedure DoLeftChange (Sender : TObject);
    procedure DoRightChange (Sender : TObject);
    procedure Set_RightDictionary (value : dicIdType);
    function Get_RightDictionary : dicIdType;
    procedure Set_LeftDictionary (value : dicIdType);
    function Get_LeftDictionary : dicIdType;
    procedure setReadonly(const Value: boolean);
  protected
    { Protected declarations }
    procedure Resized(Sender: TObject);
    procedure SetButtonWidth(Value: Integer);
    procedure ClickLeft(Sender: TObject);
    procedure ClickRight(Sender: TObject);
    procedure DblClickLeft(Sender: TObject);
    procedure DblClickRight(Sender: TObject);

    procedure SetItemsLeft(Value: TStrings);
    function GetItemsLeft: TStrings;
    procedure SetItemsRight(Value: TStrings);
    function GetItemsRight: TStrings;
    function GetListColor: TColor;
    procedure SetListColor(Value: TColor);
    procedure SetVisibleButtons(Value: TVisibleButtons);
    procedure SetMoveOptions(Value: TMoveOptions);
    procedure Paint; override;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure LeftOneClick(Sender: TObject);
    procedure RightOneClick(Sender: TObject);
    property LeftBox : TDualDicListBox read FLeftBox;
    property RightBox : TDualDicListBox read FRightBox;
    procedure LeftAllClick(Sender: TObject);
    procedure RightAllClick(Sender: TObject);
  published
    { Published declarations }
    property ButtonWidth: Integer read FButtonWidth write SetButtonWidth;
    property ItemsLeft: TStrings read GetItemsLeft write SetItemsLeft;
    property ItemsRight: TStrings read GetItemsRight write SetItemsRight;
    property ListColor: TColor read GetListColor write SetListColor;
    property VisibleButtons: TVisibleButtons read FVisibleButtons write SetVisibleButtons;
    property MoveOptions: TMoveOptions read FMoveOptions write SetMoveOptions;
    property BorderStyle : TBorderStyle read FBorderStyle write SetBorderStyle;
    property ListBorderStyle : TBorderStyle read GetListBorderStyle write SetListBorderStyle;
    property OnLeftChange : TNotifyEvent read FOnLeftChange write FOnLeftChange;
    property OnRightChange : TNotifyEvent read FOnRightChange write FOnRightChange;
    property DeleteFromLeft : boolean read FDeleteFromLeft write FDeleteFromLeft;
    property DeleteFromRight : boolean read FDeleteFromRight write FDeleteFromRight;
    property LeftDictionary : dicIdType read Get_LeftDictionary write Set_LeftDictionary;
    property RightDictionary : dicIdType read Get_RightDictionary write Set_RightDictionary;
    property ReadOnly : boolean read fReadOnly write setReadonly;
    property OnLeftClick : TNotifyEvent read fOnLeftClick write fOnLeftClick;
    property OnRightClick : TNotifyEvent read fOnRightClick write fOnRightClick;
    property onKeyPress;
  end;

procedure Register;

implementation

uses
  Clipbrd,
  CtnConsts,
  ControlTools;

const
  crlf = #13#10;

  procedure Register;
begin
  RegisterComponents('Standard', [TDoubleDicListBox]);
end;

constructor TDualDicListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  fItemsList:= TList <longint>.Create;
  DragMode := dmAutomatic;

  OnDragOver := DraggingOver;
  OnDragDrop := DragDropped;

end;

procedure TDualDicListBox.DraggingOver(Sender, Source: TObject; X, Y: Integer;
  State: TDragState; var Accept: Boolean);
begin
  Accept := False;
  if ReadOnly then exit;

  if NOT (Source is TDualDicListBox) then
    Exit;

  if (Source = FBrother) and AcceptBrotherItems then
    Accept := True;

  if (Source = Self) and AcceptOwnItems then
    Accept := True;
end;

destructor TDualDicListBox.Destroy;
begin
  fItemsList.free;
  inherited;
end;

procedure TDualDicListBox.SetFocus;
var
  F : TForm;

begin
  inherited SetFocus;
  F := GetActiveForm (self);

  if Assigned (F) then
     SendMessage (F.Handle,WM_EnterControl,0,longint(Handle));
end;

procedure TDualDicListBox.KeyPress(var Key: Char);
begin
   case (Char(Key)) of
    ^V:PasteFromClipBoard;
    ^X:CutToClipBoard;
     ^C:CopyToClipBoard;
   end;
  if Key <> #13 then
  inherited KeyPress(Key);
end;

procedure TDualDicListBox.ClearSelection;
begin
  SendMessage(Handle, WM_CLEAR, 0, 0);
end;

procedure TDualDicListBox.CopyToClipboard;
var
  i : integer;
  s,st : string;

begin
  SendMessage(Handle, WM_COPY, 0, 0);

(*
  st := '';
  if selCount > 0 then
     begin
       for i := 0 to Items.count -1 do
       begin
         if Selected[i] then
            begin
              S := fItemsList[I].toString;
              st:= st+s+crlf;
            end;
       end;
     end
   else
     begin
       I := ItemIndex;
       if I >= 0 then
          begin
            S := fItemsList[I].toString;
            st:= st+s+crlf;
          end;
     end;
  if st <> '' then
     ClipBoard.AsText := st;
*)
end;

procedure TDualDicListBox.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TDualDicListBox.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TDualDicListBox.DragDropped(Sender, Source: TObject; X, Y: Integer);
var I, AtIndex: Integer;
begin
  if ReadOnly then exit;
  if NOT (Source is TDicListBox) then
    Exit;

  AtIndex := (Sender as TDicListBox).TopIndex + Y div (Sender as TDicListBox).ItemHeight;
  I := (Source as TDicListBox).ItemIndex;
  if I < 0 then
    Exit;

  if AtIndex >= (Sender as TDicListBox).Items.Count then
    (Sender as TDicListBox).Items.Add((Source as TDicListBox).Items[I]) else
    (Sender as TDicListBox).Items.Insert(AtIndex, (Source as TDicListBox).Items[I]);

  (Source as TDicListBox).Items.Delete((Source as TDicListBox).ItemIndex);
end;

constructor TDoubleDicListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);

  FButtonWidth := 22;
  Height := 180;
  FDeleteFromLeft := true;
  FDeleteFromRight := true;
  FBtnRightOne := TSpeedButton.Create(Self);
  FBtnRightOne.Parent := Self;
  with FBtnRightOne do
    begin
      Caption := '>';
      Width := ButtonWidth;
      Height := ButtonWidth;
      Flat := True;
      Enabled := False;
      OnClick := RightOneClick;
    end;

  FBtnLeftOne := TSpeedButton.Create(Self);
  FBtnLeftOne.Parent := Self;
  with FBtnLeftOne do
    begin
      Parent := Self;
      Caption := '<';
      Width := ButtonWidth;
      Height := ButtonWidth;
      Flat := True;
      Enabled := False;
      OnClick := LeftOneClick;
    end;

  FBtnRightAll := TSpeedButton.Create(Self);
  FBtnRightAll.Parent := Self;
  with FBtnRightAll do
    begin
      Caption := '>>';
      Width := ButtonWidth;
      Height := ButtonWidth;
      Flat := True;
      OnClick := RightAllClick;
    end;

  FBtnLeftAll := TSpeedButton.Create(Self);
  FBtnLeftAll.Parent := Self;
  with FBtnLeftAll do
    begin
      Caption := '<<';
      Width := ButtonWidth;
      Height := ButtonWidth;
      Flat := True;
      OnClick := LeftAllClick;
    end;

  FRightBox := TDualDicListBox.Create(Self);
  FRightBox.Parent := Self;
  with FRightBox do
    begin
      Align := alRight;
      AcceptBrotherItems := True;
      OnClick := ClickRight;
      OnDblClick := DblClickRight;
//      onChange := DoRightOnChange;
    end;

  FLeftBox := TDualDicListBox.Create(Self);
  FLeftBox.Parent := Self;
  with FLeftBox do
    begin
      Align := alLeft;
      AcceptBrotherItems := True;
      OnClick := ClickLeft;
      OnDblClick := DblClickLeft;
      Brother := FRightBox;
//      onChange := DoLeftOnChange;
    end;

  FRightBox.Brother := FLeftBox;

  FVisibleButtons := [vbLeft, vbRight, vbLeftAll, vbRightAll];
  FMoveOptions := [moDblClick, moDragDrop, moWithButton]; 
  OnResize := Resized;
end;

destructor TDoubleDicListBox.Destroy;
begin
  FBtnRightOne.Free;
  FBtnRightAll.Free;
  FBtnLeftOne.Free;
  FBtnLeftAll.Free;

  inherited;
end;

procedure TDoubleDicListBox.DoLeftChange (Sender : TObject);
begin
  if Assigned (FOnLeftChange) then
     FOnleftChange (sender);
end;

procedure TDoubleDicListBox.DoRightChange (Sender : TObject);
begin
  if Assigned (FOnRightChange) then
     FOnRightChange (sender);
end;

procedure TDoubleDicListBox.SetItemsLeft(Value: TStrings);
begin
  FLeftBox.Items.Assign(Value);
end;

function TDoubleDicListBox.GetItemsLeft: TStrings;
begin
  Result := FLeftBox.Items;
end;

procedure TDoubleDicListBox.SetItemsRight(Value: TStrings);
begin
  FRightBox.Items.Assign(Value);
end;

function TDoubleDicListBox.GetItemsRight: TStrings;
begin
  Result := FRightBox.Items;
end;

function TDoubleDicListBox.GetListColor: TColor;
begin
  Result := FRightBox.Color;
end;

procedure TDoubleDicListBox.SetListColor(Value: TColor);
begin
  FRightBox.Color := Value;
  FLeftBox.Color := Value;
end;

procedure TDoubleDicListBox.SetVisibleButtons(Value: TVisibleButtons);
begin
  if Value = VisibleButtons then
    Exit;

  FVisibleButtons := Value;
  Resized(Self);
  Invalidate;
end;

procedure TDoubleDicListBox.SetMoveOptions(Value: TMoveOptions);
begin
  FMoveOptions := Value;

  if moDragDrop in MoveOptions then
    begin
      FLeftBox.DragMode := dmAutomatic;
      FRightBox.DragMode := dmAutomatic;
    end else
    begin
      FLeftBox.DragMode := dmManual;
      FRightBox.DragMode := dmManual;
    end;
end;

procedure TDoubleDicListBox.setReadonly(const Value: boolean);
begin
  fReadOnly := Value;
  FBtnRightOne.Enabled := not value;
  FBtnLeftOne.Enabled := not value;
  FBtnRightAll.Enabled := not value;
  FBtnLeftAll.Enabled := not value;
  FLeftBox.ReadOnly := value;
  FRightBox.ReadOnly := value;
end;

procedure TDoubleDicListBox.SetButtonWidth(Value: Integer);
begin
  FButtonWidth := Value;
  Resized(Self);
end;

procedure TDoubleDicListBox.Resized(Sender: TObject);
var ListBoxWidth, SpaceWidth: Integer;
begin
  SpaceWidth := 10;
  ListBoxWidth := (ClientWidth - ButtonWidth - SpaceWidth * 2) div 2;

  FLeftBox.Width := ListBoxWidth;
  FRightBox.Width := ListBoxWidth;

  with FBtnRightOne do
    begin
      Left := ListBoxWidth + SpaceWidth;
      Top := SpaceWidth * 3;
      Width := ButtonWidth;
      Height := ButtonWidth;
      Visible := vbRight in VisibleButtons;
    end;

  with FBtnLeftOne do
    begin
      Left := ListBoxWidth + SpaceWidth;
      Top := FBtnRightOne.Top + FBtnRightOne.Height + SpaceWidth;
      Width := ButtonWidth;
      Height := ButtonWidth;
      Visible := vbLeft in VisibleButtons;
    end;

  with FBtnRightAll do
    begin
      Left := ListBoxWidth + SpaceWidth;
      Top := FBtnLeftOne.Top + FBtnLeftOne.Height + SpaceWidth * 2;
      Width := ButtonWidth;
      Height := ButtonWidth;
      Visible := vbRightAll in VisibleButtons;
    end;

  with FBtnLeftAll do
    begin
      Left := ListBoxWidth + SpaceWidth;
      Top := FBtnRightAll.Top + FBtnRightAll.Height + SpaceWidth;
      Width := ButtonWidth;
      Height := ButtonWidth;
      Visible := vbLeftAll in VisibleButtons;
    end;
end;

procedure TDoubleDicListBox.ClickLeft(Sender: TObject);
var I: Integer;
begin
  I := FLeftBox.ItemIndex;
  if Assigned (fOnLeftClick) then
     fOnLeftClick (sender);
  if ReadOnly then exit;
  FBtnRightOne.Enabled := I >= 0;
end;

procedure TDoubleDicListBox.ClickRight(Sender: TObject);
var I: Integer;
begin
  I := FRightBox.ItemIndex;
  if Assigned (fOnRightClick) then
     fOnRightClick (sender);
  if ReadOnly then exit;
  FBtnLeftOne.Enabled := I >= 0;
end;

procedure TDoubleDicListBox.DblClickLeft(Sender: TObject);
begin
  if NOT (moDblClick in MoveOptions) then
    Exit;

  RightOneClick(NIL);
end;

procedure TDoubleDicListBox.DblClickRight(Sender: TObject);
begin
  if NOT (moDblClick in MoveOptions) then
    Exit;

  LeftOneClick(NIL);
end;

procedure TDoubleDicListBox.LeftOneClick(Sender: TObject);
var I: Integer;
  S: String;
begin
  if ReadOnly then exit;
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;

  I := FRightBox.ItemIndex;
  if I >= 0 then
    begin
      S := FRightBox.Items[I];
      if FDeleteFromRight then
         FRightBox.Items.Delete(I);
      DoRightChange (sender);
      if FDeleteFromLeft then
         FLeftBox.Items.Add(S);
      DoLeftChange (sender);
    end;

  ClickRight(Self);
end;

procedure TDoubleDicListBox.RightOneClick(Sender: TObject);
var I: Integer;
  S: String;
begin
  if ReadOnly then exit;
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;

  I := FLeftBox.ItemIndex;
  if I >= 0 then
    begin
      S := FLeftBox.Items[I];
      if FDeleteFromLeft then
         FLeftBox.Items.Delete(I);
      DoLeftChange (sender);
      if FDeleteFromRight then
         FRightBox.Items.Add(S);
      DoRightChange (sender);
    end;

  ClickLeft(Self);
end;

procedure TDoubleDicListBox.LeftAllClick(Sender: TObject);
begin
  if ReadOnly then exit;
  if FDeleteFromLeft then
     FLeftBox.Items.AddStrings(FRightBox.Items);
  DoLeftChange (sender);
  if FDeleteFromRight then
     FRightBox.Items.Clear;
  DoRightChange (sender);
end;

procedure TDoubleDicListBox.RightAllClick(Sender: TObject);
begin
  if ReadOnly then exit;
  if FDeleteFromRight then
     FRightBox.Items.AddStrings(FLeftBox.Items);
  DoRightChange (sender);
  if FDeleteFromLeft then
     FLeftBox.Items.Clear;
  DoLeftChange (sender);
end;

procedure TDoubleDicListBox.Paint;
var
  H: Integer;
  R: TRect;
  Flags: Longint;
begin
  with Canvas do
  begin
    Font := Self.Font;
    H := TextHeight('0');
    R := Rect(0, H div 2 - 1, Width, Height);

    if FBorderStyle <> bsNone then
       begin
    if Ctl3D then
    begin
      Inc(R.Left);
      Inc(R.Top);
      Brush.Color := clBtnHighlight;
      FrameRect(R);
      OffsetRect(R, -1, -1);
      Brush.Color := clBtnShadow;
    end else
      Brush.Color := clWindowFrame;
    FrameRect(R);
    end;

    if Text <> '' then
    begin
      if not UseRightToLeftAlignment then
        R := Rect(8, 0, 0, H)
      else
        R := Rect(R.Right - Canvas.TextWidth(Text) - 8, 0, 0, H);
      Flags := DrawTextBiDiModeFlags(DT_SINGLELINE);
      DrawText(Handle, PChar(Text), Length(Text), R, Flags or DT_CALCRECT);
      Brush.Color := Color;
      DrawText(Handle, PChar(Text), Length(Text), R, Flags);
    end;
  end;
end;
procedure TDoubleDicListBox.SetBorderStyle (value : TBorderStyle);
begin
  if value = FBorderStyle then exit;
  FBorderStyle := value;
  Invalidate;
end;
procedure TDoubleDicListBox.SetListBorderStyle (value : TBorderStyle);
begin
  if value = FRightBox.BorderStyle then exit;
  FRightBox.BorderStyle := value;
  FLeftBox.BorderStyle := value;
  Invalidate;
end;
function TDoubleDicListBox.GetListBorderStyle : TBorderStyle;
begin
  Result := FRightBox.BorderStyle;
end;

function TDoubleDicListBox.Get_LeftDictionary: dicIdType;
begin
  Result := FLeftBox.Dictionary;
end;

function TDoubleDicListBox.Get_RightDictionary: dicIdType;
begin
  Result := FRightBox.Dictionary;
end;

procedure TDoubleDicListBox.Set_LeftDictionary(value: dicIdType);
begin
  FLeftBox.Dictionary := value;
end;

procedure TDoubleDicListBox.Set_RightDictionary(value: dicIdType);
begin
  FRightBox.Dictionary := value;
end;

end.


