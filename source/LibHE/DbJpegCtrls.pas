{ 21/05/2003 18:41:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 22/05/2002 14:50:31 (GMT+2:00) > [escriou on DELLXPS450_HE] checked out / }
unit DbJpegCtrls;

interface

uses Windows, SysUtils, Messages, Classes, Controls, Forms,
     Graphics, Menus, StdCtrls, ExtCtrls, Mask, Buttons,
     GraphicEx,JPeg,ComCtrls, Db,DbCtrls;

{ TDBImage }
type
  TPaintEvent = procedure (Sender: TObject; Canvas: TCanvas) of object;

  TDBJPEGImage = class(TCustomControl)
  private
    FDataLink: TFieldDataLink;
    FPicture: TPicture;
    FBorderStyle: TBorderStyle;
    FAutoDisplay: Boolean;
    FStretch: Boolean;
    FCenter: Boolean;
    FPictureLoaded: Boolean;
    FQuickDraw: Boolean;
    FScale : TJPEGScale;
    FScaleFieldName : string;
    FFormat : string;
    FFormatFieldName : string;
    fCompressionQuality : integer;
    fResamplingFilter : GraphicEx.TResamplingFilter;
    FOnPaint: TPaintEvent;
    procedure SetScale (value : TJPEGScale);
    function GetScale : TJPEGScale;
    function GetFormat : string;
    procedure SetOnProgress (value : TProgressEvent);
    function GetOnProgress : TProgressEvent;
    procedure DataChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure PictureChanged(Sender: TObject);
    procedure SetAutoDisplay(Value: Boolean);
    procedure SetBorderStyle(Value: TBorderStyle);
    procedure SetCenter(Value: Boolean);
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetPicture(Value: TPicture);
    procedure SetReadOnly(Value: Boolean);
    procedure SetStretch(Value: Boolean);
    procedure UpdateData(Sender: TObject);
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure CMTextChanged(var Message: TMessage); message CM_TEXTCHANGED;
    procedure WMLButtonDown(var Message: TWMLButtonDown); message WM_LBUTTONDOWN;
    procedure WMLButtonDblClk(var Message: TWMLButtonDblClk); message WM_LBUTTONDBLCLK;
    procedure WMCut(var Message: TMessage); message WM_CUT;
    procedure WMCopy(var Message: TMessage); message WM_COPY;
    procedure WMPaste(var Message: TMessage); message WM_PASTE;
    procedure WMSize(var Message: TMessage); message WM_SIZE;
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    function GetPalette: HPALETTE; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure Notification(AComponent: TComponent;  Operation: TOperation); override;
    procedure Paint; override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    function ExecuteAction(Action: TBasicAction): Boolean; override;
    procedure LoadPicture;
    procedure PasteFromClipboard;
    function UpdateAction(Action: TBasicAction): Boolean; override;
    property Field: TField read GetField;
    property Picture: TPicture read FPicture write SetPicture;
    procedure StretchImage (NewHeight,NewWidth : integer; FillColor : TColor; CompressionQuality : byte; AFilter : GraphicEx.TResamplingFilter);
  published
    property Align;
    property Anchors;
    property AutoDisplay: Boolean read FAutoDisplay write SetAutoDisplay default True;
    property BorderStyle: TBorderStyle read FBorderStyle write SetBorderStyle default bsSingle;
    property Center: Boolean read FCenter write SetCenter default True;
    property Color;
    property Constraints;
    property Ctl3D;
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DragCursor;
    property DragKind;
    property DragMode;
    property Enabled;
    property Font;
    property ParentColor default False;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property QuickDraw: Boolean read FQuickDraw write FQuickDraw default True;
    property ShowHint;
    property Stretch: Boolean read FStretch write SetStretch default False;
    property TabOrder;
    property TabStop default True;
    property Visible;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDock;
    property OnStartDrag;
    property Scale : TJPEGScale read GetScale write SetScale;
    property ScaleFieldName : string read FScaleFieldName write FScaleFieldName;
    property FormatFieldName : string read FFormatFieldName write FFormatFieldName;
    property Format : string read GetFormat write FFormat;
    property OnProgress: TProgressEvent read GetOnProgress write SetOnProgress;
    property OnPaint: TPaintEvent read FOnPaint write FOnPaint;
    property ResamplingFilter : GraphicEx.TResamplingFilter read fResamplingFilter write fResamplingFilter;
    property CompressionQuality : integer read fCompressionQuality write fCompressionQuality;
  end;


implementation

uses JpegConv,Clipbrd, DBConsts, Dialogs, Math;


{ TDBJPEGImage }

constructor TDBJPEGImage.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csOpaque, csReplicatable];
  if not NewStyleControls then ControlStyle := ControlStyle + [csFramed];
  Width := 105;
  Height := 105;
  TabStop := True;
  ParentColor := False;
  FPicture := TPicture.Create;
  FPicture.OnChange := PictureChanged;
  FBorderStyle := bsSingle;
  FAutoDisplay := True;
  FCenter := True;
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnUpdateData := UpdateData;
  FQuickDraw := True;
  fCompressionQuality := 100;
    fResamplingFilter := sflanczos3;
end;

destructor TDBJPEGImage.Destroy;
begin
  FPicture.Free;
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

function TDBJPEGImage.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBJPEGImage.SetDataSource(Value: TDataSource);
begin
  if not (FDataLink.DataSourceFixed and (csLoading in ComponentState)) then
    FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBJPEGImage.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBJPEGImage.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBJPEGImage.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBJPEGImage.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBJPEGImage.GetField: TField;
begin
  Result := FDataLink.Field;
end;

function TDBJPEGImage.GetPalette: HPALETTE;
begin
  Result := 0;
  if FPicture.Graphic is TBitmap then
    Result := TBitmap(FPicture.Graphic).Palette;
end;

procedure TDBJPEGImage.SetAutoDisplay(Value: Boolean);
begin
  if FAutoDisplay <> Value then
  begin
    FAutoDisplay := Value;
    if Value then LoadPicture;
  end;
end;

procedure TDBJPEGImage.SetBorderStyle(Value: TBorderStyle);
begin
  if FBorderStyle <> Value then
  begin
    FBorderStyle := Value;
    RecreateWnd;
  end;
end;

procedure TDBJPEGImage.SetCenter(Value: Boolean);
begin
  if FCenter <> Value then
  begin
    FCenter := Value;
    Invalidate;
  end;
end;

procedure TDBJPEGImage.SetPicture(Value: TPicture);
begin
  FPicture.Assign(Value);
end;

procedure TDBJPEGImage.SetStretch(Value: Boolean);
begin
  if FStretch <> Value then
  begin
    FStretch := Value;
    Invalidate;
  end;
end;

procedure TDBJPEGImage.Paint;
var
  Size: TSize;
  R: TRect;
  S: string;
  DrawPict: TPicture;
  Form: TCustomForm;
  Pal: HPalette;

begin
  with Canvas do
  begin
    Brush.Style := bsSolid;
    Brush.Color := Color;
    if FPictureLoaded or (csPaintCopy in ControlState) then
       begin
         DrawPict := TPicture.Create;
         Pal := 0;
         try
           if (csPaintCopy in ControlState) and
              Assigned(FDataLink.Field) and FDataLink.Field.IsBlob then
              begin
                DrawPict.Assign(FDataLink.Field);
                if DrawPict.Graphic is TBitmap then
                   DrawPict.Bitmap.IgnorePalette := QuickDraw;
              end
            else
              begin
                DrawPict.Assign(Picture);
                if Focused and (DrawPict.Graphic <> nil) and (DrawPict.Graphic.Palette <> 0) then
                   begin { Control has focus, so realize the bitmap palette in foreground }
                     Pal := SelectPalette(Handle, DrawPict.Graphic.Palette, False);
                     RealizePalette(Handle);
                   end;
              end;
           if Stretch then
              begin
                if (DrawPict.Graphic = nil) or DrawPict.Graphic.Empty then
                   FillRect(ClientRect)
                 else
                   StretchDraw(ClientRect, DrawPict.Graphic);
              end
             else
               begin
                 SetRect(R, 0, 0, DrawPict.Width, DrawPict.Height);
                 if Center then
                    OffsetRect(R, (ClientWidth - DrawPict.Width) div 2,
                                  (ClientHeight - DrawPict.Height) div 2);
                 StretchDraw(R, DrawPict.Graphic);
                 ExcludeClipRect(Handle, R.Left, R.Top, R.Right, R.Bottom);
                 FillRect(ClientRect);
                 SelectClipRgn(Handle, 0);
               end;
         finally
           if Pal <> 0 then SelectPalette(Handle, Pal, True);
              DrawPict.Free;
         end;
       end
     else
       begin
         Font := Self.Font;
         if FDataLink.Field <> nil then
            S := FDataLink.Field.DisplayLabel
          else
            S := Name;
         S := '(' + S + ')';
         S := 'Pas d''image';
         Size := TextExtent(S);
         R := ClientRect;
         TextRect(R, (R.Right - Size.cx) div 2, (R.Bottom - Size.cy) div 2, S);
       end;
    Form := GetParentForm(Self);
    if (Form <> nil) and (Form.ActiveControl = Self) and
      not (csDesigning in ComponentState) and
      not (csPaintCopy in ControlState) then
      begin
        Brush.Color := clWindowFrame;
//      FrameRect(ClientRect);
      end;
  end;
  if Assigned(FOnPaint) then FOnPaint(Self,Canvas);
end;

procedure TDBJPEGImage.PictureChanged(Sender: TObject);
begin
  if FPictureLoaded then FDataLink.Modified;
  FPictureLoaded := True;
  Invalidate;
end;

procedure TDBJPEGImage.SetOnProgress (value : TProgressEvent);
begin
  FPicture.OnProgress := value;
end;

function TDBJPEGImage.GetOnProgress : TProgressEvent;
begin
  Result := FPicture.OnProgress;
end;

procedure TDBJPEGImage.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBJPEGImage.SetScale (value : TJPEGScale);
var
  Temp: Boolean;

begin
//  if FScale = value then exit;
  if Stretch then exit;
  Temp := self.Picture.Graphic is TJPEGImage;
  if Temp then
    with TJPEGImage(self.Picture.Graphic) do
    begin
      Scale := value;
      FScale := value;
      self.Height := Height;
      self.Width := Width;
    end;
end;

function TDBJPEGImage.GetScale : TJPEGScale;
var
  T : TField;

begin
  if Stretch then Result := jsFullSize;
  if ScaleFieldName <> '' then
     begin
       try
         T := fdatalink.Dataset.FieldbyName (ScaleFieldName);
         if Assigned (T) then
            Result := TJPEGScale(T.AsInteger)
          else
            Result := FScale;
       except
         Result := FScale;
       end;
     end
   else
     Result := FScale;
end;

function TDBJPEGImage.GetFormat : string;
var
  T : TField;

begin
  if FFormat = '' then
     FFormat := 'BMP';
  Result := FFormat;
  if not (csDesigning in componentState) then
     begin
       if FormatFieldName <> '' then
          begin
            try
              T := fdatalink.Dataset.FieldbyName (FormatFieldName);
              if Assigned (T) then
                 Result := T.AsString
               else
                 Result := FFormat;
            except
              Result := FFormat;
            end;
          end
        else
          Result := FFormat;
     end;
end;


procedure TDBJPEGImage.StretchImage (NewHeight,NewWidth : integer; FillColor : TColor;CompressionQuality : byte; AFilter : GraphicEx.TResamplingFilter);
var
  InStream,OutStream : TStream;

begin
  if Picture.Graphic = nil then exit;
  InStream := TMemoryStream.Create;
  OutStream := TMemoryStream.Create;
  try
    Picture.Graphic.SaveToStream (InStream);

    InStream.Position := 0;
//    CreateThumbnail(InStream, OutStream,GetFormat,NewWidth, NewHeight,FillColor,CompressionQuality,AFilter);
    OutStream.Position := 0;
    Picture.Graphic.LoadFromStream (OutStream)
  finally
    InStream.Free;
    OutStream.Free;
  end;
end;

procedure TDBJPEGImage.LoadPicture;
var
  bs: TStream;
  NewGraphic: TGraphic;

begin
  if not FPictureLoaded and (not Assigned(FDataLink.Field) or
    FDataLink.Field.IsBlob) then
//    Picture.Assign(FDataLink.Field);
    begin
      if fdatalink.field is TBlobfield then
         begin
           bs := nil;
           try
             bs:= fDatalink.DataSet.CreateBlobStream(tblobfield(fdatalink.field),bmread);
             if Assigned (bs) then
                if bs.Size > 0 then
                begin
                  NewGraphic := CreateGraphicEx (GetFormat);
                  if NewGraphic = nil then
                     Abort;
                  try
                    NewGraphic.LoadFromStream (Bs);
                    Picture.Graphic := NewGraphic;

                    if not Stretch then
                       begin
                         if NewGraphic is TJpegImage then
                            TJpegImage(NewGraphic).Scale := Scale;
                         Height := NewGraphic.Height;
                         Width := NewGraphic.Width;
                       end
                     else
                       begin
                         if (NewGraphic.Height < Height) or (NewGraphic.Width < Width) then
                            begin
                              Height := NewGraphic.Height;
                              Width := NewGraphic.Width;
                              Stretch := false;
                            end
                          else
                            StretchImage (Height,Width,color,fCompressionQuality, fResamplingFilter);
                       end;

                  finally
                    NewGraphic.Free;
                  end;

(*
                  jp := TJpegImage.Create;
                  try
                    Jp.LoadFromStream (Bs);
                    Picture.Graphic := JP;
                    JP.Scale := Scale;
                    Height := jp.Height;
                    Width := jp.Width;
                  finally
                    jp.Free;
                  end;
*)
                end;
           finally
             bs.free;
           end;
         end;
    end;
  FPictureLoaded := True;
end;

procedure TDBJPEGImage.DataChange(Sender: TObject);
begin
  Picture.Graphic := nil;
  FPictureLoaded := False;
  if FAutoDisplay then LoadPicture;
end;

procedure TDBJPEGImage.UpdateData(Sender: TObject);
begin
  if Picture.Graphic is TBitmap then
     FDataLink.Field.Assign(Picture.Graphic)
   else
     FDataLink.Field.Clear;
end;

procedure TDBJPEGImage.CopyToClipboard;
begin
  if Picture.Graphic <> nil then Clipboard.Assign(Picture);
end;

procedure TDBJPEGImage.CutToClipboard;
begin
  if Picture.Graphic <> nil then
    if FDataLink.Edit then
    begin
      CopyToClipboard;
      Picture.Graphic := nil;
    end;
end;

procedure TDBJPEGImage.PasteFromClipboard;
begin
  if Clipboard.HasFormat(CF_BITMAP) and FDataLink.Edit then
    Picture.Bitmap.Assign(Clipboard);
end;

procedure TDBJPEGImage.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  with Params do
  begin
    if FBorderStyle = bsSingle then
      if NewStyleControls and Ctl3D then
        ExStyle := ExStyle or WS_EX_CLIENTEDGE
      else
        Style := Style or WS_BORDER;
    WindowClass.style := WindowClass.style and not (CS_HREDRAW or CS_VREDRAW);
  end;
end;

procedure TDBJPEGImage.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  case Key of
    VK_INSERT:
      if ssShift in Shift then PasteFromClipBoard else
        if ssCtrl in Shift then CopyToClipBoard;
    VK_DELETE:
      if ssShift in Shift then CutToClipBoard;
  end;
end;

procedure TDBJPEGImage.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  case Key of
    ^X: CutToClipBoard;
    ^C: CopyToClipBoard;
    ^V: PasteFromClipBoard;
    #13: LoadPicture;
    #27: FDataLink.Reset;
  end;
end;

procedure TDBJPEGImage.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBJPEGImage.CMEnter(var Message: TCMEnter);
begin
  Invalidate; { Draw the focus marker }
  inherited;
end;

procedure TDBJPEGImage.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    SetFocus;
    raise;
  end;
  Invalidate; { Erase the focus marker }
  inherited;
end;

procedure TDBJPEGImage.CMTextChanged(var Message: TMessage);
begin
  inherited;
  if not FPictureLoaded then Invalidate;
end;

procedure TDBJPEGImage.WMLButtonDown(var Message: TWMLButtonDown);
begin
  if TabStop and CanFocus then SetFocus;
  inherited;
end;

procedure TDBJPEGImage.WMLButtonDblClk(var Message: TWMLButtonDblClk);
begin
  LoadPicture;
  inherited;
end;

procedure TDBJPEGImage.WMCut(var Message: TMessage);
begin
  CutToClipboard;
end;

procedure TDBJPEGImage.WMCopy(var Message: TMessage);
begin
  CopyToClipboard;
end;

procedure TDBJPEGImage.WMPaste(var Message: TMessage);
begin
  PasteFromClipboard;
end;

procedure TDBJPEGImage.WMSize(var Message: TMessage);
begin
  inherited;
  Invalidate;
end;

function TDBJPEGImage.ExecuteAction(Action: TBasicAction): Boolean;
begin
  Result := inherited ExecuteAction(Action) or (FDataLink <> nil) and
    FDataLink.ExecuteAction(Action);
end;

function TDBJPEGImage.UpdateAction(Action: TBasicAction): Boolean;
begin
  Result := inherited UpdateAction(Action) or (FDataLink <> nil) and
    FDataLink.UpdateAction(Action);
end;


end.
