{ 08/01/2017 01:33:12 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.104)  }
{ 07/01/2017 00:32:20 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.104)  }
{ 20/08/2015 18:37:22 (GMT+2:00) > [escriou2] checked in   }
{ 19/08/2015 11:38:37 (GMT+2:00) > [escriou2] checked in   }
{ 15/08/2015 16:04:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 12/01/2011 23:33:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 29/09/2003 19:02:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 22/09/2003 14:13:43 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 29/08/2003 17:44:40 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/08/2003 14:27:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2003 11:50:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnImageEnMView;

interface

uses
  Windows,Messages,DB,DbCtrls,SysUtils, Classes, Controls, Graphics,
  ImageEnIO,dbimageenvect,ieview, IEMView,ievect;

type
  TArrayOfLongint = array of longint;
  
type
  TCtnImageDatalink = class (TFieldDataLink)
  private
    procedure Navigator(Key : word; RowCount,ColCount : integer);
  end;

  TCtnImageEnDBVect = class (TImageEnDBVect)
  published
    property OnContextPopup;
  end;

  TCtnImageEnVect = class (TImageEnVect)
  published
    property OnContextPopup;
  end;

  TCtnImageEnMView = class(TImageEnMView)
  private
    { Déclarations privées }
    fdragging : boolean;
    FDataLink: TCtnImageDataLink;
    FRowCount : integer;
    FMinRowCount : integer;
    FMinColCount : integer;
    FImageEn : TImageEnIO;
    fx,fy : integer;
    fLabelField : string;
    procedure WMSize(var Msg: TWMSize); message WM_SIZE;
    function LoadImage (Index : integer) : TBitMap;
    function GetDataField: string;
    function GetLabelField: string;
    procedure SetLabelField(const Value: string);
    function GetDataSource: TDataSource;
    function GetField: TField;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    function GetDefaultRowHeight : integer;
    procedure SetDefaultRowHeight (value : integer);
    function GetDefaultColWidth : integer;
    procedure SetDefaultColWidth (value : integer);
    function GetColCount : integer;
    procedure SetColCount (value : integer);
    function GetRowCount : integer;
    procedure SetRowCount (value : integer);
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    function InternalDragging : boolean;
//    procedure CopyToClipboard (DossierSource : integer; const TypeCopy : string);
  protected
    { Déclarations protégées }
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseMove(Shift: TShiftState; X, Y: Integer); dynamic;
    procedure DragCanceled; dynamic;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure SetFocus; override;
    procedure LoadImages;
    procedure Refresh (force : boolean= false);
    procedure RefreshSelectedImage;
    procedure RefreshImage(Recno,indexImage : integer);
    procedure ReSizeImage (NewWidth,NewHeight : integer);
    procedure MovetoNext;
    procedure MoveToPrior;
    procedure MoveToPhotoEnCours;
    function GetPhotoEnCours : integer;
    procedure SetPhotoEnCours (value : integer);
    procedure GetSelectedPhotos (var Select: TArrayOfLongint);
    function GetSelectedPhotosStr : Ansistring;
    procedure Navigator(Key : word);
    procedure SetImageCount (value : integer);
    function AddImage : integer;
    function DeleteSelectedImage : boolean;
    procedure UnselectAll;
    procedure CopyToClipboard (DossierSource : integer; IdRecordSelectedArray : TarrayOfLongint; const TypeCopy : Ansistring);
    function GetRecNoFromPosition (posx,posy : integer) : integer;
  published
    { Déclarations publiées }
    property Datasource : TDatasource read GetDatasource write SetDatasource;
    property DataField: string read GetDataField write SetDataField;
    property LabelField: string read GetLabelField write SetLabelField;
    property MinRowCount : integer read FMinRowCount write FMinRowCount;
    property MinColCount : integer read FMinColCount write FMinColCount;
    property DefaultColWidth : integer read GetDefaultColWidth write SetDefaultColWidth;
    property DefaultRowHeight : integer read GetDefaultRowHeight write SetDefaultRowHeight;
    property RowCount : integer read GetRowCount write SetRowCount;
    property ColCount : integer read GetColCount write SetColCount;
    property OnContextPopup;
  end;

  TDBPlancheImageNavigator = class (TDBNavigator)
  private
    FMoveByStep : integer;
    FPlanchePhoto : TCtnImageEnMView;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure BtnClick(Index: TNavigateBtn); override;
  published
    property MoveByStep : integer read FMoveByStep write FMoveByStep;
    property PlanchePhoto : TCtnImageEnMView read FPlanchePhoto write FPlanchePhoto;
  end;

// Replacement for the buggy DragDetect API function.
function DragDetectPlusPlus(Handle: THandle; p: TPoint): boolean;

procedure Register;

var
  CF_CtnImageMView: Word;

implementation

uses
  ControlTools,MMSystem,ClipBrd,UMessages,
  CtnConsts,CtnSysTools,Forms,DragDrop;

const
   WM_WaitDataset=WM_USER+560;

procedure TCtnImageDatalink.Navigator(Key : word; RowCount,ColCount : integer);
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

constructor TCtnImageEnMView.Create (AOWner : TComponent);
begin
  inherited Create (AOwner);

  FDataLink := TCtnImageDataLink.Create;
  FDataLink.Control := Self;
  FDatalink.BufferCount := (ImageCacheSize)+2;
  self.ReSizeImage(width,Height);
  FImageEn := TImageEnIO.Create(self);
end;

destructor TCtnImageEnMView.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FImageEn.Free;
  inherited Destroy;
end;

procedure TCtnImageEnMView.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

function TCtnImageEnMView.GetField: TField;
begin
  Result := FDataLink.Field;
end;

function TCtnImageEnMView.GetLabelField: string;
begin
  Result := fLabelField;
end;

function TCtnImageEnMView.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TCtnImageEnMView.SetDataSource(Value: TDataSource);
begin
  if not (FDataLink.DataSourceFixed and (csLoading in ComponentState)) then
    FDataLink.DataSource := Value;

  if Value <> nil then Value.FreeNotification(Self);
end;

function TCtnImageEnMView.GetDefaultRowHeight : integer;
begin
  Result := ThumbHeight;
end;

procedure TCtnImageEnMView.SetDefaultRowHeight (value : integer);
begin
  ThumbHeight := value;
end;

function TCtnImageEnMView.GetDefaultColWidth : integer;
begin
  Result := ThumbWidth;
end;

procedure TCtnImageEnMView.SetDefaultColWidth (value : integer);
begin
  ThumbWidth := value;
end;

function TCtnImageEnMView.GetColCount : integer;
begin
  Result := GridWidth;
end;

procedure TCtnImageEnMView.SetColCount (value : integer);
begin
  GridWidth := value;
end;

function TCtnImageEnMView.GetRowCount : integer;
begin
  Result := FRowCount;
end;

procedure TCtnImageEnMView.SetRowCount (value : integer);
begin
  FRowCount := value;
end;

function TCtnImageEnMView.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TCtnImageEnMView.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

procedure TCtnImageEnMView.Refresh(force : boolean= false);
var
  oldEnabled : boolean;

begin
  oldEnabled := Enabled;
  try
    if Force then
       Enabled := true;
    if Assigned(OnImageDraw) then
       Repaint
      else
        LoadImages;
  finally
    Enabled := oldEnabled;
  end;  
end;

procedure TCtnImageEnMView.RefreshSelectedImage;
begin
  RefreshImage(self.GetPhotoEnCours,selectedImage);
end;

procedure TCtnImageEnMView.RefreshImage(Recno,indexImage : integer);
var
  sortie : boolean;
  Dataset : TDataset;
  field : TField;
  BitMap : TBitMap;
  OldRecno : integer;

begin
  Sortie := false;
  if (csDesigning in ComponentState) then
     sortie := true;

  if Assigned (FDatalink) then
     begin
       Dataset := FDatalink.DataSet;
       if Assigned (Dataset) then
          begin
            if (Dataset.State in [dsInsert]) then
               sortie := true;
          end
        else
          sortie := true;
       field := FDatalink.Field;
       if field = nil then
          sortie := true;
     end
   else
     sortie := true;

  if Sortie then
     begin
       self.DeleteImage(IndexImage);
       exit;
     end;

  self.LockPaint;
  try
    Dataset.DisableControls;
    OldRecno := Dataset.Recno;
    Dataset.RecNo := Recno;
    BitMap := LoadImage(IndexImage);
    if bitMap <> nil then
       try
         SetImageEx(IndexImage,BitMap);
       finally
         BitMap.Free;
       end
     else
       deleteImage(indexImage);

    if fLabelField <> '' then
       if (dataset.FindField (fLabelField) <> nil) and (ImageTopText[indexImage]<>nil) then
          ImageTopText[indexImage].Caption := dataset.FieldByName(flabelField).AsString;
  finally
    Dataset.Recno := OldRecno;
    Dataset.EnableControls;
    self.UnLockPaint;
    self.UpdateImage(indeximage);
    Screen.Cursor := crDefault;
  end;
end;

function TCtnImageEnMView.AddImage : integer;
begin
  SetImageCount (ImageCount+1);
  Result := ImageCount-1;
end;

function TCtnImageEnMView.DeleteSelectedImage : boolean;
begin
  DeleteImage (SelectedImage);
end;

procedure TCtnImageEnMView.SetImageCount (value : integer);
var
  i,ic : integer;

begin
  ic := ImageCount;
  if IC < value then
     begin
       while ImageCount < Value do
         InsertImageEx (ic);
     end
   else
  if IC > Value then
     begin
       while ImageCount > value do
         deleteImage (0);
(*
       for i := IC downto Value+1 do
         deleteImage (i);
*)
     end;
end;

procedure TCtnImageEnMView.SetLabelField(const Value: string);
begin
  fLabelField := value;
end;

procedure TCtnImageEnMView.LoadImages;
var
  NbImages : integer;
  i,j : integer;
  BitMap : TBitMap;
  sortie : boolean;
  Dataset : TDataset;
  field : TField;
  OldRecno : integer;
  msg : TMessage;

begin
  Sortie := false;
  if (csDesigning in ComponentState) or (not Enabled) then
     sortie := true;

  if Assigned (FDatalink) then
     begin
       Dataset := FDatalink.DataSet;
       if Assigned (Dataset) then
          begin
            if (Dataset.State in [dsInsert]) then
               sortie := true;
          end
        else
          sortie := true;
       field := FDatalink.Field;
       if field = nil then
          sortie := true;
     end
   else
     sortie := true;

  if Sortie then
     begin
       while self.ImageCount <> 0 do
         self.DeleteImage(0);
       exit;
     end;

  NbImages := FRowCount*GridWidth;
  self.LockPaint;
  try
    Dataset.DisableControls;
    OldRecno := Dataset.Recno;

    ImageCacheSize := NbImages;
    for i := 0 to NbImages -1 do
    begin
      if i <> NbImages-1 then
         Dataset.Next;
    end;

    if Dataset.Eof and (Dataset.RecordCount > 0) then
       Dataset.First;
    Dataset.Recno := OldRecno;

    if NbImages > Dataset.RecordCount-OldRecno+1 then
       NbImages := Dataset.RecordCount-OldRecno+1;

    if Dataset.RecordCount = 0 then
       begin
         while self.ImageCount <> 0 do
           self.DeleteImage(0);
         exit;
       end;

    Msg.Msg := wm_waitDataset;
    repeat
      Dataset.Dispatch(Msg);
      Application.ProcessMessages;
    until Msg.Result = 1;

    Dataset.Recno := OldRecno;

    if Dataset.RecordCount = 0 then
       begin
         while self.ImageCount <> 0 do
           self.DeleteImage(0);
       end
     else
       begin
         if NbImages < self.ImageCount then
            for i := 0 to self.ImageCount-NbImages-1 do
              self.DeleteImage(0)
            else
              for i := self.ImageCount+1 to NbImages do
                InsertImageEx (i);
//                AppendImage;

         for i := 0 to NbImages -1 do
         begin
           BitMap := LoadImage(i);
           if bitMap <> nil then
              try
                SetImageEx(i,BitMap);
              finally
                BitMap.Free;
              end
            else
              deleteImage(i);

           if fLabelField <> '' then
              if (dataset.FindField (fLabelField) <> nil) and (ImageTopText[i]<>nil) then
                 ImageTopText[i].Caption := dataset.FieldByName(flabelField).Asstring;

           if i <> NbImages-1 then
              Dataset.Next;

         end;
       end;
  finally
    Dataset.Recno := OldRecno;
    Dataset.EnableControls;
    self.UnLockPaint;
    self.UnselectAll;
    Screen.Cursor := crDefault;
  end;
end;

function TCtnImageEnMView.LoadImage (Index : integer) : TBitMap;
var
  bs: TStream;
  Dataset : TDataset;
  j,i : integer;
  field : TField;

begin
  Result := nil;
  Dataset := FDatalink.DataSet;
  field := FDatalink.Field;
  if Dataset.Eof  or (Dataset.RecordCount = 0) then exit;
  try
    bs:= DataSet.CreateBlobStream(tblobfield(Field),bmread);
    if Assigned (bs) then
       begin
         if bs.Size > 0 then
            begin
              try
                Result := TBitMap.Create;
                FImageEn.AttachedBitmap := Result;
                FImageEn.LoadFromStream (Bs);
//                Result.Width := FImageEn.Params.Width;
//                Result.Height := FImageEn.Params.Height;
//                Result.Assign(FImageEn.BitMap);
              finally
//                FImageEn.Clear;
                FImageEn.AttachedBitmap := nil;
                Bs.Free;
              end;
            end;
       end;
  finally
  end;
end;

function TCtnImageEnMView.GetRecNoFromPosition (posx,posy : integer) : integer;
var
  t : tpoint;

begin
  t.X := posx;
  t.Y := posy;
  t := self.ScreenToClient(t);
//  GetCurrentPositionEx ()
  Result := ImageAtPos(t.x,t.y)+1;
end;

procedure TCtnImageEnMView.ReSizeImage (NewWidth,NewHeight : integer);
var
  newcolcount,OldCol,OldRow : integer;
  NewRowCount : integer;

begin
  OldCol := gridWidth;
  OldRow := FRowCount;
  NewColCount := NewWidth div (thumbWidth+VertBorder);
  if NewColCount > FMinColCount then
     begin
       gridWidth := NewColCount;
     end
   else
     begin
       gridWidth := MinColCount;
     end;

  NewRowCount := NewHeight div (thumbHeight+HorizBorder);
  if NewRowCount > FMinRowCount then
     begin
       FRowCount := NewRowCount;
     end
   else
     begin
       FRowCount := FMinRowCount;
     end;

  if (gridWidth <> OldCol) or (FRowCount <> OldRow) then
     LoadImages;
end;

procedure TCtnImageEnMView.WMSize(var Msg: TWMSize);
begin
  ResizeImage(msg.Width,msg.Height);
  inherited;
end;

procedure TCtnImageEnMView.SetPhotoEnCours (value : integer);
begin
  if EnableMultiSelect then
     begin
       Deselect;
       MultiSelecting:=True;
       SelectedImage:=value;
       MultiSelecting:=False;
     end
   else
     SelectedImage := value;
end;

function TCtnImageEnMView.GetSelectedPhotosStr : Ansistring;
var
  i : integer;

begin
  Result := '';
	for i:=0 to MultiSelectedImagesCount-1 do
		Result := Result+IntToStr(MultiSelectedImages[i])+';';
end;

procedure TCtnImageEnMView.unselectAll;
var
  i : integer;

begin
(*
	for i:=0 to MultiSelectedImagesCount-1 do
		unSelectImage(i);
  SelectedImage := -1;
*)
  self.Deselect;
end;

procedure TCtnImageEnMView.GetSelectedPhotos (var select : TArrayOfLongint);
var
  i : integer;

begin
  setLength (select,MultiSelectedImagesCount);
	for i := 0 to MultiSelectedImagesCount-1 do
		select[i] := MultiSelectedImages[i];
end;

function TCtnImageEnMView.GetPhotoEnCours : integer;
var
  Dataset : TDataset;
  i : integer;

begin
  Result := 0;
  if not Assigned (FDatalink) then exit;
  Dataset := FDatalink.DataSet;
  if not Assigned (Dataset) then exit;
  i := SelectedImage;
  Result := Dataset.Recno+i;
end;

procedure TCtnImageEnMView.MovetoNext;
begin
  SelectedImage := selectedImage+1;
  CenterSelected;
end;

procedure TCtnImageEnMView.MoveToPrior;
begin
  SelectedImage := selectedImage-1;
  CenterSelected;
end;

procedure TCtnImageEnMView.MoveToPhotoEnCours;
var
  Dataset : TDataset;

begin
  if not Assigned (Datasource) then exit;
  Dataset := Datasource.DataSet;
  if not Assigned (Dataset) then exit;
  Dataset.Recno := GetPhotoEnCours;
  CenterSelected;
end;

procedure TCtnImageEnMView.Navigator(Key : word);
begin
  if (DataSource <> nil) and (DataSource.State <> dsInactive) then
     begin
       FDatalink.Navigator (Key,FRowCount,GridWidth);
       self.Refresh;
     end;
end;

procedure TCtnImageEnMView.SetFocus;
var
  F : TForm;

begin
  inherited SetFocus;
  F := GetActiveForm (self);
  if Assigned (F) then
     SendMessage (F.Handle,WM_EnterControl,0,longint(Handle));
end;

procedure TCtnImageEnMView.CopyToClipboard (DossierSource : integer; IdRecordSelectedArray : TarrayOfLongint; const TypeCopy : Ansistring);
var
//  SelectedArray : TArrayOfLongint;
  i : integer;
  l : TStringList;

begin
//  GetSelectedPhotos (SelectedArray);
// tableau de idrecord dossier ou album
  l := TStringList.Create;
  try
    l.Values[stApplication] := 'imageen';
    l.Values[stContent] := 'vignettes';
    l.Values[sttype] := TypeCopy;
    l.Values['source'] := IntToStr(DossierSource);
    l.Values[stselectioncount] := IntToStr(High(IdRecordSelectedArray)+1);
    for i := 0 to high(IdRecordSelectedArray) do
    begin
      l.Values[intTostr(i)] := intToStr(IdRecordselectedArray[i]);
    end;

    ClipBoard.AsText := l.CommaText;
  finally
    l.Free;
  end;
end;

procedure TCtnImageEnMView.WMCut(var Message: TWMCut);
begin
//  CopyToClipBoard (TMessage(Message).LParam,stcut);
  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpCutPlanche,0);
end;

procedure TCtnImageEnMView.WMCopy(var Message: TWMCopy);
begin
//  CopyToClipBoard (TMessage(Message).LParam,stcopy);
  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpCopyPlanche,0);
end;

procedure TCtnImageEnMView.WMPaste(var Message: TWMPaste);                        
begin
  SendMessage (Application.MainForm.handle,WM_TODETFORM,WpPastePlanche,0);
end;

procedure TCtnImageEnMView.MouseMove(Shift: TShiftState; X, Y: Integer);
begin
  fx := x;
  fy := y;
  inherited;
end;

function TCtnImageEnMView.InternalDragging : boolean;
begin
  if fdragging then
     begin
       Result := true;
       fdragging := false
     end
   else
     Result := dragging;
end;

procedure TCtnImageEnMView.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if InternalDragging and (Button=mbLeft) then exit;
  if not (ssalt in Shift) then
     SendMessage (Application.MainForm.handle,WM_TOMAINFORM,WpaltKeyUp,0);
  inherited;
end;

// Replacement for the buggy DragDetect API function.
function DragDetectPlusPlus(Handle: THandle; p: TPoint): boolean;
var
  DragRect: TRect;
  Msg: TMsg;
  StartTime: DWORD;
  OldCapture: HWND;

begin
  Result := False;
  if (not ClientToScreen(Handle, p)) then
    exit;
  // Calculate the drag rect. If the mouse leaves this rect while the
  // mouse button is pressed, a drag is detected.
  DragRect.TopLeft := p;
  DragRect.BottomRight := p;
  InflateRect(DragRect, GetSystemMetrics(SM_CXDRAG), GetSystemMetrics(SM_CYDRAG));
  StartTime := TimeGetTime;
  // Capture the mouse so that we will receive mouse messages even after the
  // mouse leaves the control rect.
  OldCapture := SetCapture(Handle);
  try
    // Abort if we failed to capture the mouse.
    if (GetCapture <> Handle) then
      exit;
    while (not Result) do
    begin
      // Detect if all mouse buttons are up (might mean that we missed a
      // MW_?BUTTONUP message).
      if (GetAsyncKeyState(VK_LBUTTON) AND $8000 = 0) and
        (GetAsyncKeyState(VK_RBUTTON) AND $8000 = 0) then
        break;

      if (PeekMessage(Msg, Handle, 0,0, PM_REMOVE)) then
         begin
           case (Msg.message) of
             WM_MOUSEMOVE:
               // Mouse were moved. Check if we are still within the drag rect...
               Result := (not PtInRect(DragRect, Msg.pt)) and
                 // ... and that the minimum time has elapsed.
                 // Note that we ignore time warp (wrap around) and that Msg.Time
                 // might be smaller than StartTime.
              (Msg.time >= StartTime + DWORD(200));
// Modifié HE laise les messages continuer
//             WM_RBUTTONUP,
//             WM_LBUTTONUP,
             WM_CANCELMODE:
               // Mouse button were released, escape were pressed or some other
               // operation cancelled our mouse capture.
               break;
             WM_QUIT:
               // Application is shutting down. Get out of here fast.
               exit;
           else
             begin
               TranslateMessage(Msg);
               DispatchMessage(Msg);
             end;
           end;

         end
       else
         Sleep(0);

    end;
  finally
    ReleaseCapture;
    // Restore previous capture.
//    if (OldCapture <> 0) then
//      SetCapture(OldCapture);
  end;
end;

procedure TCtnImageEnMView.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
//  inherited;
  if DragMode = dmAutomatic then exit;
      Application.ProcessMessages;

      if (GetAsyncKeyState(VK_LBUTTON) AND $8000 = 0) and
        (GetAsyncKeyState(VK_RBUTTON) AND $8000 = 0) then
        exit;

  if {DragDropEnabled and} not Dragging and (Button=mbLeft) then
    begin
(*
      if DragDetectPlus(Handle, Self.ClientToScreen(Point(X, Y))) then
*)
      if DragDetectPlusPlus (Handle, Self.ClientToScreen(Point(X, Y))) then
         begin
           fDragging := true;
           BeginDrag (true,10);
           if self.MultiSelectedImagesCount > 1 then
              DragCursor := crMultiDrag
            else
              DragCursor := crDrag;
         end
       else
         begin
           EndDrag(false);
           inherited;
         end;
      Application.ProcessMessages;
    end
  else
    inherited;
end;

procedure TCtnImageEnMView.DragCanceled;
begin
  inherited;
  fDragging := false;
end;

constructor TDBPlancheImageNavigator.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  VisibleButtons := [nbFirst, nbPrior, nbNext, nbLast];
  FMoveByStep := 16;
end;

procedure TDBPlancheImageNavigator.BtnClick(Index: TNavigateBtn);
begin
  if FPlanchePhoto <> nil then
     case index of
       nbPrior : FPlanchePhoto.Navigator (VK_Prior);
       nbNext : FPlanchePhoto.Navigator (VK_Next);
       nbFirst : FPlanchePhoto.Navigator (VK_Home);
       nbLast : FPlanchePhoto.Navigator (VK_End);
     end;
end;

procedure TDBPlancheImageNavigator.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and
    (AComponent = FPlanchePhoto) then FPlanchePhoto := nil;
end;


procedure Register;
begin
  RegisterComponents('ContrôleHE', [TCtnImageEnMView,TDBPlancheImageNavigator,TCtnImageEnDBVect,TCtnImageEnVect]);
end;

initialization
  { The following strings should not be localized }
  CF_CtnImageMView:= RegisterClipboardFormat('Delphi CtnImageMView')
end.


