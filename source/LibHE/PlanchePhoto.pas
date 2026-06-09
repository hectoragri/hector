{ 13/11/2011 16:46:20 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 20/06/2010 11:46:56 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/05/2003 13:52:50 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit PlanchePhoto;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,Grids,DbCtrls,ExtCtrls;

type
  TDBPlanchePhoto = class;
  TPhotoDatalink = class (TFieldDataLink)
  private
    FGrid: TDBPlanchePhoto;
  protected
    procedure ActiveChanged; override;
{$ifdef ver185}
    procedure DataEvent(Event: TDataEvent; Info: Integer); override;
{$else}
    procedure DataEvent(Event: TDataEvent; Info: nativeInt); override;
{$endif}
    procedure EditingChanged; override;
    procedure FocusControl(Field: TFieldRef); override;
    procedure LayoutChanged; override;
    procedure RecordChanged(Field: TField); override;
    procedure UpdateData; override;

    procedure DataSetChanged; override;
    procedure DataSetScrolled(Distance: Integer); override;
    procedure Navigator(Key : word; RowCount,ColCount : integer);
  public
    constructor Create(AGrid: TDBPlanchePhoto);
  end;

  TBookmarkList = class
  private
{$ifdef ver185}
    FList: TStringList;
    FCache: TBookmarkStr;
{$else}
    FList: array of TBookmark;
    FCache: TBookmark;
{$endif}
    FCacheIndex: Integer;
    FCacheFind: Boolean;
    FLinkActive: Boolean;
    FGrid: TDBPlanchePhoto;
    function GetCount: Integer;
    function GetCurrentRowSelected: Boolean;
{$ifdef ver185}
    function GetItem(Index: Integer): TBookmarkStr;
    function GetAllItems: TBookmarkStr;
{$else}
    procedure InsertItem(Index: Integer; Item: TBookmark);
    procedure DeleteItem(Index: Integer);
    function GetItem(Index: Integer): TBookmark;
    function GetAllItems: TBookmark;
{$endif}
    function GetItemRecno(Index: Integer): longint;
    procedure SetCurrentRowSelected(Value: Boolean);
    procedure StringsChanged(Sender: TObject);
  protected
{$ifdef ver185}
    function CurrentRow: TBookmarkStr;
    function Compare(const Item1, Item2: TBookmarkStr): Integer;
{$else}
    function CurrentRow: TBookmark;
    function Compare(const Item1, Item2: TBookmark): Integer;
{$endif}
    procedure LinkActive(Value: Boolean);
  public
    constructor Create(AGrid: TDBPlanchePhoto);
    destructor Destroy; override;
    procedure Clear;           // free all bookmarks
    procedure Delete;          // delete all selected rows from dataset
{$ifdef ver185}
    function  Find(const Item: TBookmarkStr; var Index: Integer): Boolean;
    function  IndexOf(const Item: TBookmarkStr): Integer;
{$else}
    function  Find(const Item: TBookmark; var Index: Integer): Boolean;
    function  IndexOf(const Item: TBookmark): Integer;
{$endif}
    function  Refresh: Boolean;// drop orphaned bookmarks; True = orphans found
    property Count: Integer read GetCount;
    property CurrentRowSelected: Boolean read GetCurrentRowSelected write SetCurrentRowSelected;
{$ifdef ver185}
    property Items[Index: Integer]: TBookmarkStr read GetItem; default;
{$else}
    property Items[Index: Integer]: TBookmark read GetItem; default;
{$endif}
{$ifdef ver185}
    property AllItems: TBookmarkStr read GetAllItems;
{$else}
    property AllItems: TBookmark read GetAllItems;
{$endif}
    property ItemsRecno[Index: Integer]: longint read GetItemRecno;
  end;

  TDBPlanchePhoto = class(TDrawGrid)
  private
    { Déclarations privées }
    FAutoSize : boolean;
    FBookmarks: TBookmarkList;
    FSelecting: Boolean;
    FMinColCount : integer;
    FMinRowCount : integer;
    FDataLink: TPhotoDataLink;
    FDragDropEnabled: Boolean;                    // is the drag-drop functionality enabled ?
    FDragDropInsert: Boolean;                     // does this DragDropListBox allow insert ?
    FDragDropDelete: Boolean;                     // does this DragDropListBox allow dlete  ?
    FOnRowCountChanged : TNotifyEvent;
    FOnColCountChanged : TNotifyEvent;
    procedure EditingChanged(Sender: TObject);
    procedure DataChange(Sender: TObject);
    procedure ActiveChange(Sender: TObject);
    procedure UpdateData(Sender: TObject);

    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure WMSize(var Msg: TWMSize); message WM_SIZE;
    procedure WMMouseMove (var Msg : TWMMouseMove); message WM_MOUSEMOVE;
    procedure WMLBUTTONUP (var Msg : TWMLBUTTONUP); message WM_LBUTTONUP;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure DoColCountChanged;
    procedure DoRowCountChanged;
  protected
    { Déclarations protégées }
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
    function GetRect (Index : integer; var ARect : Trect) : TRect;
//    procedure DragOver(Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean); override;
    procedure KeyPress(var Key: Char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure LinkActive(Value: Boolean);
  public
    { Déclarations publiques }
    constructor Create (AOWner : TComponent); override;
    destructor Destroy; override;
    procedure ReSizeImage(NewWidth,NewHeight : integer);
    property Field: TField read GetField;
    function UpdateAction(Action: TBasicAction): Boolean; override;
    function ExecuteAction(Action: TBasicAction): Boolean; override;
    function GetPhotoEnCours : integer;
    procedure SetPhotoEnCours (value : integer);
{$ifdef ver185}
    function GetBookMark : string;
{$else}
    function GetBookMark : TBytes;
{$endif}
    procedure MovetoNext;
    procedure MoveToPrior;
    procedure MoveToPhotoEnCours;
//    procedure DragDrop(Source: TObject; X, Y: Integer); override;
    procedure Navigator(Key : word);
    property SelectedRows: TBookmarkList read FBookmarks;
  published
    { Déclarations publiées }
    property AutoSize : boolean read FAutoSize write FAutoSize;
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DragDropDelete:  Boolean read FDragDropDelete  write FDragDropDelete  default False;
    property DragDropEnabled: Boolean read FDragDropEnabled write FDragDropEnabled default False;
    property DragDropInsert:  Boolean read FDragDropInsert  write FDragDropInsert  default False;
    property OnRowCountChanged : TNotifyEvent read FOnRowCountChanged write FOnRowCountChanged;
    property OnColCountChanged : TNotifyEvent read FOnColCountChanged write FOnColCountChanged;
  end;


  TDBPlanchePhotoNavigator = class (TDBNavigator)
  private
    FMoveByStep : integer;
    FPlanchePhoto : TDBPlanchePhoto;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BtnClick(Index: TNavigateBtn); override;
  published
    property MoveByStep : integer read FMoveByStep write FMoveByStep;
    property PlanchePhoto : TDBPlanchePhoto read FPlanchePhoto write FPlanchePhoto;
  end;

procedure Register;

implementation

uses
  DragDrop,ClipBrd,JPeg;

{ TBookmarkList }

constructor TBookmarkList.Create(AGrid: TDBPlanchePhoto);
begin
  inherited Create;
{$ifdef ver185}
  FList := TStringList.Create;
  FList.OnChange := StringsChanged;
{$else}
  SetLength(FList, 0);
{$endif}
  FGrid := AGrid;
end;

destructor TBookmarkList.Destroy;
begin
  Clear;
{$ifdef ver185}
  FList.Free;
{$else}
  SetLength(FList, 0);
{$endif}
  inherited Destroy;
end;

procedure TBookmarkList.Clear;
var
  needRefresh : boolean;
begin
{$ifdef ver185}
  if FList.Count = 0 then Exit;
  NeedRefresh := (FList.Count > 1);
  FList.Clear;
{$else}
  if Length(FList) = 0 then Exit;
  SetLength(FList, 0);
{$endif}
  if NeedRefresh then
     FGrid.Invalidate;
end;

{$ifdef ver185}
function TBookmarkList.CurrentRow: TBookmarkStr;
begin
  if not FLinkActive then
     begin
       Result := '';
       exit;
     end;
//  Result := FGrid.FDatalink.Datasource.Dataset.Bookmark;
  Result := FGrid.GetBookMark;
end;

function TBookmarkList.Compare(const Item1, Item2: TBookmarkStr): Integer;
begin
  with FGrid.FDatalink.Datasource.Dataset do
    Result := CompareBookmarks(TBookmark(Item1), TBookmark(Item2));
end;
{$else}
function TBookmarkList.CurrentRow: TBookmark;
begin
  if not FLinkActive then
     begin
       exit;
     end;
  Result := FGrid.GetBookmark;
end;
function TBookmarkList.Compare(const Item1, Item2: TBookmark): Integer;
begin
  with FGrid.FDatalink.Datasource.Dataset do
    Result := CompareBookmarks(TBookmark(Item1), TBookmark(Item2));
end;
{$endif}



function TBookmarkList.GetCurrentRowSelected: Boolean;
var
  Index: Integer;
begin
{$ifdef ver185}
  Result := Find(CurrentRow, Index);
{$else}
  Result := Find(CurrentRow, Index);
{$endif}
end;

{$ifdef ver185}
function TBookmarkList.Find(const Item: TBookmarkStr; var Index: Integer): Boolean;
{$else}
function TBookmarkList.Find(const Item: TBookmark; var Index: Integer): Boolean;
{$endif}
var
  L, H, I, C: Integer;
begin
  if (Item = FCache) and (FCacheIndex >= 0) then
  begin
    Index := FCacheIndex;
    Result := FCacheFind;
    Exit;
  end;
  Result := False;
  L := 0;
{$ifdef ver185}
  H := FList.Count - 1;
{$else}
  H := Length(FList) - 1;
{$endif}
  while L <= H do
  begin
    I := (L + H) shr 1;
{$ifdef ver185}
    C := Compare(FList[I], Item);
{$else}
{$endif}
    if C < 0 then L := I + 1 else
    begin
      H := I - 1;
      if C = 0 then
      begin
        Result := True;
        L := I;
      end;
    end;
  end;
  Index := L;
  FCache := Item;
  FCacheIndex := Index;
  FCacheFind := Result;
end;

function TBookmarkList.GetCount: Integer;
begin
{$ifdef ver185}
  Result := FList.Count;
{$else}
  Result := length(flist);
{$endif}
end;

function TBookmarkList.GetItemRecno(Index: Integer): longint;
begin
{$ifdef ver185}
  Result := StrToInt(FList[Index]);
{$else}
  Result := StrToInt(String(FList[Index]));
{$endif}
end;

{$ifdef ver185}
function TBookmarkList.GetItem(Index: Integer): TBookmarkStr;
begin
  Result := FList[Index];
end;

function TBookmarkList.GetAllItems: TBookmarkStr;
begin
  Result := FList.Text;
end;
function TBookmarkList.IndexOf(const Item: TBookmarkStr): Integer;
begin
  if not Find(Item, Result) then
    Result := -1;
end;
{$else}
function TBookmarkList.GetItem(Index: Integer): TBookmark;
begin
  Result := FList[Index];
end;

function TBookmarkList.GetAllItems: TBookmark;
begin
//  Result := FList.Text;
end;

function TBookmarkList.IndexOf(const Item: TBookmark): Integer;
begin
  if not Find(Item, Result) then
    Result := -1;
end;
{$endif}


procedure TBookmarkList.LinkActive(Value: Boolean);
begin
  Clear;
  FLinkActive := Value;
end;

procedure TBookmarkList.Delete;
var
  I: Integer;
begin
  with FGrid.FDatalink.Datasource.Dataset do
  begin
    DisableControls;
    try
{$ifdef ver185}
      for I := FList.Count-1 downto 0 do
      begin
        Bookmark := FList[I];
        Delete;
        FList.Delete(I);
      end;
{$else}
      for I := Length(FList)-1 downto 0 do
      begin
        Bookmark := FList[I];
        Delete;
        DeleteItem(I);
      end;
{$endif}
    finally
      EnableControls;
    end;
  end;
end;

function TBookmarkList.Refresh: Boolean;
var
  I: Integer;
begin
  Result := False;
  with FGrid.FDataLink.Datasource.Dataset do
  try
    CheckBrowseMode;
{$ifdef ver185}
    for I := FList.Count - 1 downto 0 do
      if not BookmarkValid(TBookmark(FList[I])) then
      begin
        Result := True;
        FList.Delete(I);
      end;
{$else}
    for I := Length(FList) - 1 downto 0 do
      if not BookmarkValid(TBookmark(FList[I])) then
      begin
        Result := True;
        DeleteItem(I);
      end;
{$endif}
  finally
    UpdateCursorPos;
    if Result then FGrid.Invalidate;
  end;
end;

{$ifdef ver185}
{$else}
procedure TBookmarkList.DeleteItem(Index: Integer);
var
  Temp: Pointer;
begin
  if (Index < 0) or (Index >= Count) then
    exit;
  Temp := FList[Index];
  // The Move below will overwrite this slot, so we need to finalize it first
  FList[Index] := nil;
  if Index < Count-1 then
  begin
    System.Move(FList[Index + 1], FList[Index],
      (Count - Index - 1) * SizeOf(Pointer));
    // Make sure we don't finalize the item that was in the last position.
    PPointer(@FList[Count-1])^ := nil;
  end;
  SetLength(FList, Count-1);
  StringsChanged(Temp);
end;

procedure TBookmarkList.InsertItem(Index: Integer; Item: TBookmark);
begin
  if (Index < 0) or (Index > Count) then
     exit;
  SetLength(FList, Count + 1);
  if Index < Count - 1 then
  begin
    Move(FList[Index], FList[Index + 1],
      (Count - Index - 1) * SizeOf(Pointer));
    // The slot we opened up with the Move above has a dangling pointer we don't want finalized
    PPointer(@FList[Index])^ := nil;
  end;
  FList[Index] := Item;
  StringsChanged(TObject(Item));
end;
{$endif}

procedure TBookmarkList.SetCurrentRowSelected(Value: Boolean);
var
  Index: Integer;
  Current: TBookmarkStr;
begin
{$ifdef ver185}
  Current := CurrentRow;
  if (Length(Current) = 0) or (Find(Current, Index) = Value) then Exit;
  if Value then
    FList.Insert(Index, Current)
  else
    FList.Delete(Index);
  FGrid.InvalidateCell(FGrid.Col, FGrid.Row);
{$else}
{$endif}
end;

procedure TBookmarkList.StringsChanged(Sender: TObject);
begin
{$ifdef ver185}
  FCache := '';
{$else}
  FCache := nil;
{$endif}
  FCacheIndex := -1;
end;

constructor TPhotoDataLink.Create(AGrid: TDBPlanchePhoto);
begin
  inherited Create;
  FGrid := AGrid;
  VisualControl := True;
  ReadOnly := false;
end;

procedure TPhotoDataLink.ActiveChanged;
begin
  inherited ActiveChanged;
  FGrid.LinkActive(Active);
end;

procedure TPhotoDataLink.EditingChanged;
begin
  Inherited;
end;

procedure TPhotoDataLink.FocusControl(Field: TFieldRef);
begin
  inherited;
end;

procedure TPhotoDataLink.RecordChanged(Field: TField);
begin
  inherited;
end;

procedure TPhotoDataLink.LayoutChanged;
begin
  inherited;
end;

procedure TPhotoDataLink.UpdateData;
begin
  inherited;
end;

{$ifdef ver185}
procedure TPhotoDataLink.DataEvent(Event: TDataEvent; Info: Integer);
{$else}
procedure TPhotoDataLink.DataEvent(Event: TDataEvent; Info: nativeInt);
{$endif}
begin
  inherited;
end;


procedure TPhotoDataLink.DataSetChanged;
begin
// Intercepte l'événement
//  inherited;
end;

procedure TPhotoDataLink.DataSetScrolled(Distance: Integer);
begin
  inherited;
  RecordChanged(nil);
end;

procedure TPhotoDatalink.Navigator(Key : word; RowCount,ColCount : integer);
var
  OldRecno : longint;

begin
  if Dataset <> nil then
     with DataSet do
     begin
       case Key of
         VK_Prior:
            if Recno <> 1 then
               begin
                 DisableControls;
                 try
                   MoveBy (-RowCount*ColCount);
                 finally
                   EnableControls;
                 end;
               end;
         VK_Next:
            begin
              DisableControls;
              try
                MoveBy (RowCount*ColCount);
              finally
                EnableControls;
              end;
            end;
         VK_HOME :
            begin
              if Recno <> 1 then
                 DisableControls;
                 try
                   MoveBy (-Recno);
                 finally
                   EnableControls;
                 end;
            end;
         VK_END:
            begin
              DisableControls;
              try
                OldRecno := Recno;
                Last;
                if RecordCount -(RowCount*ColCount)+1 <> OldRecno then
                  begin
                    MoveBy (-RowCount*ColCount+1);
                  end
                else
                  Recno := OldRecno;
              finally
                EnableControls;
              end;
            end;
       end;
     end;
end;

constructor TDBPlanchePhotoNavigator.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast];
  FMoveByStep := 16;
end;

procedure TDBPlanchePhotoNavigator.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and
    (AComponent = FPlanchePhoto) then FPlanchePhoto := nil;
end;

procedure TDBPlanchePhotoNavigator.BtnClick(Index: TNavigateBtn);
begin
  if FPlanchePhoto <> nil then
     case index of
       nbPrior : FPlanchePhoto.Navigator (VK_Prior);
       nbNext : FPlanchePhoto.Navigator (VK_Next);
       nbFirst : FPlanchePhoto.Navigator (VK_Home);
       nbLast : FPlanchePhoto.Navigator (VK_End);
     end;
(*
  if (DataSource <> nil) and (DataSource.State <> dsInactive) then
  begin
    with DataSource.DataSet do
    begin
      case Index of
        nbPrior:
            if Recno <> 1 then
               MoveBy (-MoveByStep);
        nbNext:
            MoveBy (MoveByStep);
        nbFirst:
          begin
            if Recno <> 1 then
               MoveBy (-Recno);
//            First;
          end;
        nbLast:
          begin
            Last;
            MoveBy (RecNo-MoveByStep);
          end;
      end;
    end;
  end;
*)
end;


constructor TDBPlanchePhoto.Create (AOWner : TComponent);
begin
  inherited Create (AOwner);
  FAutoSize := true;
  ColCount := 4;
  RowCount := 5;
  FixedCols := 0;
  FixedCols := 0;
  GridLineWidth := 6;
  Options := Options -[goRangeSelect,goDrawFocusSelected];
  DefaultRowHeight := 90;
  DefaultColWidth := 90;
  FMinColCount := -1;
  FMinRowCount := -1;
  Cursor := crHandPoint;

  FDataLink := TPhotoDataLink.Create (self);
  FDataLink.Control := Self;
  FDatalink.BufferCount := (ColCount * RowCount)+2;

  FDataLink.OnActiveChange := ActiveChange;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChanged;
  FDataLink.OnUpdateData := UpdateData;

  FBookmarks := TBookmarkList.Create(Self);
end;

destructor TDBPlanchePhoto.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FBookmarks.Free;
  FBookmarks := nil;
  inherited Destroy;
end;

function TDBPlanchePhoto.GetRect (Index : integer; var ARect : TRect) : TRect;
var
  ACol,ARow : integer;

begin
  Result := ARect;
  if Index > ColCount*RowCount then exit;
  ARow := Index div ColCount;
  ACol := Index mod ColCount;
  ARect.Left := (((GridLineWidth div 2)+DefaultColWidth)*ACol)+(GridLineWidth div 2);
  ARect.Right := (((GridLineWidth div 2)+DefaultColWidth)*(ACol+1))-(GridLineWidth div 2);
  ARect.Top := (((GridLineWidth div 2)+DefaultRowHeight)*ARow)+(GridLineWidth div 2);
  ARect.Bottom := (((GridLineWidth div 2)+DefaultRowHeight)*(ARow+1))-(GridLineWidth div 2);
end;

procedure TDBPlanchePhoto.WMMouseMove (var Msg : TWMMouseMove);
var
  Coord : TGridCoord;

begin
  inherited;
  Coord := MouseCoord(Msg.XPos, Msg.YPos);

  Hint := IntToStr (Coord.X)+' '+IntToStr(Coord.Y);
end;

function TDBPlanchePhoto.ExecuteAction(Action: TBasicAction): Boolean;
begin
  Result := inherited ExecuteAction(Action) or (FDataLink <> nil) and
    FDataLink.ExecuteAction(Action);
end;

function TDBPlanchePhoto.UpdateAction(Action: TBasicAction): Boolean;
begin
  Result := inherited UpdateAction(Action) or (FDataLink <> nil) and
    FDataLink.UpdateAction(Action);
end;

procedure TDBPlanchePhoto.LinkActive(Value: Boolean);
begin
  FBookmarks.LinkActive(Value);
end;

procedure TDBPlanchePhoto.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBPlanchePhoto.DataChange(Sender: TObject);
begin
  Paint;
end;

procedure TDBPlanchePhoto.EditingChanged(Sender: TObject);
begin
end;

procedure TDBPlanchePhoto.ActiveChange(Sender: TObject);
begin
//Paint;
end;

procedure TDBPlanchePhoto.UpdateData(Sender: TObject);
begin
end;

procedure TDBPlanchePhoto.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

function TDBPlanchePhoto.GetField: TField;
begin
  Result := FDataLink.Field;
end;

function TDBPlanchePhoto.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBPlanchePhoto.SetDataSource(Value: TDataSource);
begin
  if not (FDataLink.DataSourceFixed and (csLoading in ComponentState)) then
    FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBPlanchePhoto.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBPlanchePhoto.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

procedure TDBPlanchePhoto.DoColCountChanged;
begin
  if Assigned (FOnColCountChanged) then
     FOnColCountChanged (self);
end;

procedure TDBPlanchePhoto.DoRowCountChanged;
begin
  if Assigned (FOnRowCountChanged) then
     FOnRowCountChanged (self);
end;

procedure TDBPlanchePhoto.ReSizeImage (NewWidth,NewHeight : integer);
var
  NewColCount : integer;
  NewRowCount : integer;

begin
  if not AutoSize then exit;
  if FMinColCount = -1 then
     FMinColCount := ColCount;
  if FMinRowCount = -1 then
     FMinRowCount := RowCount;

//  if Width <> Msg.Width then
     begin
       NewColCount := NewWidth div (DefaultColWidth+GridLineWidth);
       if (NewColCount >= FMinColCount) and (NewColCount <> ColCount) then
          begin
            ColCount := NewColCount;
            DoColCountChanged;
          end;
     end;

//  if Height <> Msg.Height then
     begin
       NewRowCount := NewHeight div (DefaultRowHeight+GridLineWidth);
       if (NewRowCount >= FMinRowCount) and (NewRowCount <> RowCount) then
          begin
            RowCount := NewRowCount;
            DoRowCountChanged;
          end;
     end;
end;

procedure TDBPlanchePhoto.WMSize(var Msg: TWMSize);
begin
  ResizeImage(msg.Width,msg.Height);
  inherited;
end;

{$ifdef ver185}
function TDBPlanchePhoto.GetBookMark : string;
begin
  Result := IntToStr(GetPhotoEnCours);
end;
{$else}
function TDBPlanchePhoto.GetBookMark : TBytes;
begin
  Result := TBytes(IntToStr(GetPhotoEnCours));
end;
{$endif}

procedure TDBPlanchePhoto.SetPhotoEnCours (value : integer);
begin
  Row := value div (ColCount);
  Col := value - trunc(Row*ColCount)
end;

function TDBPlanchePhoto.GetPhotoEnCours : integer;
var
  Dataset : TDataset;
  i : integer;

begin
  Result := 0;
  if not Assigned (FDatalink) then exit;
  Dataset := FDatalink.DataSet;
  if not Assigned (Dataset) then exit;
  i := (ColCount)*Row +Col;
  Result := Dataset.Recno+i;
end;

procedure TDBPlanchePhoto.MovetoNext;
begin
  if col < ColCount-1 then
     Col := Col+1
  else
    begin
      if Row < RowCount-1 then
         begin
           Row := Row+1;;
          Col := 0;
         end;    
    end;
end;

procedure TDBPlanchePhoto.MoveToPrior;
begin
  if col < ColCount-1 then
     Col := Col+1
  else
    begin
      if Row < RowCount-1 then
         begin
           Row := Row+1;;
          Col := 0;
         end;    
    end;
end;

procedure TDBPlanchePhoto.MoveToPhotoEnCours;
var
  Dataset : TDataset;

begin
  if not Assigned (FDatalink) then exit;
  Dataset := FDatalink.DataSet;
  if not Assigned (Dataset) then exit;
  Dataset.Recno := GetPhotoEnCours;
end;

procedure TDBPlanchePhoto.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var
  jp: TJpegImage;
  bs: TStream;
  Dataset : TDataset;
  j,i : integer;
  ColorTmp : TColor;
  Rect : Trect;
  Ratio : double;
  AHeight, AHeightOffset: Integer;
  AWidth, AWidthOffset: Integer;

  function RowIsMultiSelected: Boolean;
  var
    Index: Integer;
  begin
    Result := FDatalink.Active and
{$ifdef ver185}
      (FBookMarks.FList.Count > 1) and
      FBookmarks.Find(FDatalink.Datasource.Dataset.Bookmark, Index);
{$else}
      (Length(FBookMarks.FList) > 1) and
      FBookmarks.Find(FDatalink.Datasource.Dataset.Bookmark, Index);
{$endif}
  end;

begin
  if (csDesigning in ComponentState) or (not Enabled) then
     begin
       inherited;
       ColorTmp := Canvas.Brush.Color;
       if gdSelected in AState then
          Canvas.Brush.Color := Brush.Color;
       Canvas.FillRect( ARect);
       Canvas.Brush.Color := ColorTmp;
       exit;
     end;

  if not Assigned (FDatalink) then exit;
  Dataset := FDatalink.DataSet;
  if not Assigned (Dataset) then exit;
  if not Assigned (Field) then exit;
  if (Dataset.State in [dsInsert]) or (Dataset.ControlsDisabled) then exit;
  inherited;

  if (not Dataset.Active) then
     begin
       ColorTmp := Canvas.Brush.Color;
       if gdSelected in AState then
          Canvas.Brush.Color := Brush.Color;
       Canvas.FillRect( ARect);
       Canvas.Brush.Color := ColorTmp;
       exit;
     end;

  i := (ColCount)*ARow +ACol;
  Dataset.DisableControls;
  j := Dataset.MoveBy(i);
  try
    if (i <> j) or (Dataset.RecordCount = 0) then
       begin
         ColorTmp := Canvas.Brush.Color;
         if gdSelected in AState then
            Canvas.Brush.Color := Brush.Color;
         Canvas.FillRect( ARect);
         Canvas.Brush.Color := ColorTmp;
         exit;
       end;

    bs:= DataSet.CreateBlobStream(tblobfield(Field),bmread);
    if Assigned (bs) then
       begin
         if bs.Size > 0 then
            begin
              jp := TJpegImage.Create;
              try
                Jp.LoadFromStream (Bs);
                Ratio := Jp.Width/Jp.Height;
                Width := ARect.Right-ARect.Left+1;
                Height := ARect.Bottom-ARect.Top+1;
                if Ratio >1 then
                   begin
                     AHeight := Round(Width/Ratio);
                     AHeightOffset := (Height-AHeight) div 2;
                     AWidth := Width;
                     AWidthOffset := 0;
                   end
                 else
                   begin
                     AWidth := Round(Height*Ratio);
                     AWidthOffset := (Width-AWidth) div 2;
                     AHeight := Height;
                     AHeightOffset:=0;
                   end;

                Rect.Left := ARect.Left+AWidthOffset;
                Rect.Top := ARect.Top+AHeightOffset;
                Rect.Right := ARect.Right-(AWidthOffset*2);
                Rect.Bottom := ARect.Bottom-(AHeightOffset*2);

                Canvas.Brush.Color := self.Color;
                Canvas.FillRect(ARect);

                Canvas.StretchDraw( Rect, Jp);
                if RowIsMultiSelected then
                   begin
                     Canvas.Brush.Color := clBlack;
                     Canvas.FrameRect(ARect);
                   end;
              finally
                Jp.Free;
                Bs.Free;
              end;
            end
          else
            begin
              ColorTmp := Canvas.Brush.Color;
              if gdSelected in AState then
                 Canvas.Brush.Color := Brush.Color;
              Canvas.FillRect( ARect);
              Canvas.Brush.Color := ColorTmp;
            end;
       end
     else
       begin
         ColorTmp := Canvas.Brush.Color;
         if gdSelected in AState then
            Canvas.Brush.Color := Brush.Color;
         Canvas.FillRect( ARect);
         Canvas.Brush.Color := ColorTmp;
       end;
  finally
    Dataset.MoveBy(-j);
    Dataset.EnableControls;
  end;
end;
(*
procedure TDBPlanchePhoto.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  Cell: TGridCoord;
  OldCol,OldRow: Integer;

begin
//  if not AcquireFocus then Exit;

  if FDatalink.Active then
     with FBookmarks do
     begin
       FSelecting := False;
       if ssCtrl in Shift then
          CurrentRowSelected := not CurrentRowSelected
        else
          begin
            Clear;
            CurrentRowSelected := True;
          end;
     end;
end;
*)
procedure TDBPlanchePhoto.WMLBUTTONUP (var Msg : TWMLBUTTONUP);
begin
  inherited;
end;

procedure TDBPlanchePhoto.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  if FDatalink.Active then
     with FBookmarks do
     begin
       FSelecting := False;
       if ssCtrl in Shift then
          CurrentRowSelected := not CurrentRowSelected
        else
          begin
            Clear;
            CurrentRowSelected := True;
          end;
     end;

  if DragDropEnabled and not Dragging and (Button=mbLeft) then
    // there must be some selection to drag
//    if (not MultiSelect and (ItemAtPos(Point(X, Y), True)<>-1)) or (MultiSelect and (SelCount>0)) then
      // use DragDetect to avoid the side effect of unnecessary BeginDrag, immediate=False doesn't work. :(
      if DragDetectPlus(Handle, Self.ClientToScreen(Point(X, Y))) then
      begin
        BeginDrag (False);
      end;
end;

procedure TDBPlanchePhoto.WMCopy(var Message: TWMCopy);
begin
{$ifdef ver185}
  ClipBoard.AsText := FBookMarks.AllItems;
{$else}
{$endif}
end;

procedure TDBPlanchePhoto.WMCut(var Message: TWMCut);
begin
end;

procedure TDBPlanchePhoto.WMPaste(var Message: TWMPaste);
var
  st:String;

begin
  try
   st := ClipBoard.AsText;
   ShowMessage (st);
  except
  end;
end;

procedure TDBPlanchePhoto.CopyToClipboard;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
end;

procedure TDBPlanchePhoto.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TDBPlanchePhoto.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TDBPlanchePhoto.Navigator(Key : word);
begin
  if (DataSource <> nil) and (DataSource.State <> dsInactive) then
     begin
       FDatalink.Navigator (Key,RowCount,ColCount);
       self.Refresh;
     end;

end;

procedure TDBPlanchePhoto.KeyPress(var Key: Char);
begin
   case (Char(Key)) of
    ^V:PasteFromClipBoard;
    ^X:CutToClipBoard;
     ^C:CopyToClipBoard;
   end;
  inherited KeyPress(Key);
end;

procedure TDBPlanchePhoto.KeyDown(var Key: Word; Shift: TShiftState);

  procedure ClearSelection;
  begin
    FBookmarks.Clear;
    FSelecting := False;
  end;

(*
  procedure DoSelection(Select: Boolean; Direction: Integer);
  var
    AddAfter: Boolean;
  begin
    AddAfter := False;
    BeginUpdate;
    try
      if (dgMultiSelect in Options) and FDatalink.Active then
        if Select and (ssShift in Shift) then
        begin
          if not FSelecting then
          begin
            FSelectionAnchor := FBookmarks.CurrentRow;
            FBookmarks.CurrentRowSelected := True;
            FSelecting := True;
            AddAfter := True;
          end
          else
          with FBookmarks do
          begin
            AddAfter := Compare(CurrentRow, FSelectionAnchor) <> -Direction;
            if not AddAfter then
              CurrentRowSelected := False;
          end
        end
        else
          ClearSelection;
      FDatalink.MoveBy(Direction);
      if AddAfter then FBookmarks.CurrentRowSelected := True;
    finally
      EndUpdate;
    end;
  end;
*)

begin
  case Key of
     VK_HOME,
     VK_END,
     VK_PRIOR,
     VK_NEXT :
       begin
         ClearSelection;
         Navigator (Key);
       end;
     VK_DELETE: ;
     VK_ESCAPE:
        ClearSelection;
  end;
  inherited KeyDown (Key,Shift)
end;

(*
procedure TDBPlanchePhoto.DragDrop(Source: TObject; X, Y: Integer);
var
  NewItemIndex: Integer;

begin
  inherited;  // perform the user-defined OnDragDrop event handler
{
  if (Source is TDragControlObject) then Source := THackDragListBoxObject(Source).Control;
  if not ((Source is TDragDropListBox) and DragDropEnabled and TDragDropListBox(Source).DragDropEnabled) then exit;
  FTimer.Enabled := False;    // turn off automatically scrolling
  // caculate ItemIndex of the insert position
  if FScroll = sdDown then FNewItemIndex := FNewItemIndex-(ItemHeight div 2); // at the scroll down position, ItemAtPos=-1
  NewItemIndex := ItemAtPos(Point(0, FNewItemIndex), False);
  if FScroll = sdDown then Inc(NewItemIndex);  // at the scroll down position, ItemIndex has to be adjusted
  // perform the insert operation
  try
    InsertItems(TDragDropListBox(Source), NewItemIndex);
  finally
    FNewItemIndex := Low(Integer);
  end;
}
end;
*)

(*
procedure TDBPlanchePhoto.DragOver(Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
var
  ItemIndexY: Integer;
begin
  inherited;
{
  // Trigger user-defined OnDragOver, the following is a modified inherited call
  if (Source is TDragControlObject) then Source := THackDragListBoxObject(Source).Control;
  Accept := (Source is TDragDropListBox);
  if Assigned(OnDragOver) then
    OnDragOver(Self, Source, X, Y, State, Accept);
  // Processing DragOver behavior of TDragDropListBox
  if not ((Source is TDragDropListBox) and DragDropEnabled and TDragDropListBox(Source).DragDropEnabled)then exit;
  if Accept then
  begin
    SourceBox := TDragDropListBox(Source);
    if not SourceBox.DragDropEnabled then exit;
    case State of
    dsDragMove:
      begin
        // set direction of automatically scrolling
        if (Y <= ItemHeight/2) then
          FScroll := sdUp
        else if (Y >= ClientHeight-ItemHeight/2) then
          FScroll := sdDown
        else
          FScroll := sdNone;
        FTimer.Enabled := (DragDropInsert) and (FScroll<>sdNone); // enable automatically scrolling
        ItemIndexY := Min(Round(Y/ItemHeight)*ItemHeight, Items.Count*ItemHeight+1); // calculate new position
        if ItemIndexY <> FNewItemIndex then // if new position changed
        begin
          SourceBox.DragControlObject.HideDragImage;
          DrawLine;                     // clear old line
          FNewItemIndex := ItemIndexY;  // new insert position
          DrawLine;                     // draw new line
          SourceBox.DragControlObject.ShowDragImage;
        end;
     end;
    dsDragLeave:
      begin
        FDragSource := nil;
        FTimer.Enabled := False;            // turn off automatically scrolling
        SourceBox.DragControlObject.HideDragImage;
        DrawLine;                           // clear the new position line
        SourceBox.DragControlObject.ShowDragImage;
      end;
    dsDragEnter:
      begin
        FDragSource := SourceBox;
        FNewItemIndex := Low(Integer);      // initial status
      end;
    end;
  end;
}
end;
*)

procedure Register;
begin
  RegisterComponents('ContrôleHE', [TDBPlanchePhotoNavigator,TDBPlanchePhoto]);
end;

end.
