unit imageenprocEx;

interface

uses
  Classes,hyIeDefs,hyieUtils,imageEnProc,iepreviewsEx, iefft;

type
  tImageEnProcEx = class (TImageEnProc)
  private
    fPreviews: TfPreviewsEx;
    mask: TIEMask;
    x1, y1, x2, y2: integer;
    fonOkClickOld : TNotifyEvent;
  protected
    function MakeConsistentBitmapA(allowedFormats: TIEPixelFormatSet): boolean;
  public
    procedure tbOkClick(Sender: TObject);
    procedure tbCancelClick(Sender: TObject);
    procedure tbResetButtonClick(Sender: TObject);
    procedure tbResultToSourceButtonClick(Sender: TObject);
    function DoPreviews(pe: TPreviewEffects = [peAll]; IsResizeable:boolean=true; FormWidth:integer=-1; FormHeight:integer=-1; FormLeft:integer=-1; FormTop:integer=-1): boolean;
  end;


implementation

uses
  ImageEnView,Forms,Controls;

function TImageEnProcEx.DoPreviews(pe: TPreviewEffects = [peAll]; IsResizeable:boolean=true; FormWidth:integer=-1; FormHeight:integer=-1; FormLeft:integer=-1; FormTop:integer=-1): boolean;
var
  fPolyS: PPointArray;
  fPolySCount: integer;

begin
  result := false;
  if assigned(AttachedImageEn) then
    AttachedImageEn.GetCanvas.Lock;
  try
    if not MakeConsistentBitmapA([]) then
      exit;
    if (AttachedIEBitmap.Width < 2) and (AttachedIEBitmap.Height < 2) then
      exit;
    GetReSel(x1, y1, x2, y2, fPolyS, fPolySCount, mask);
    fPreviews := TfPreviewsEx.Create(Application.Mainform);

    with fPreviews do
    begin
      imageEn1.left := 9;
      imageEn1.width := 236;
      imageen2.left := 290;
      imageEn2.width := 236;
      ResultToSourceButton.Left := 263;
    end;

    fOnOkClickold := fPreviews.OkButton.OnClick;
    if IsResizeable then
    begin
      fPreviews.BorderIcons:=[];
      fPreviews.BorderStyle:=bsnone;
    end
    else
    begin
      fPreviews.BorderIcons:=[];
      fPreviews.BorderStyle:=bsDialog;
    end;
    fPreviews.ImageEn1.Background := Background;
    fPreviews.ImageEn2.Background := Background;
    if FormWidth>0 then
      fPreviews.Width := FormWidth
    else
      fPreviews.Width := trunc(536*(fPreviews.PixelsPerInch/96));
    if FormHeight>0 then
      fPreviews.Height:= FormHeight
    else
      fPreviews.Height := trunc(421*(fPreviews.PixelsPerInch/96));
    if (FormLeft>=0) or (FormTop>=0) then
    begin
      fPreviews.Left:=FormLeft;
      fPreviews.Top:=FormTop;
      fPreviews.Position:=poDesigned;
    end
    else
      fPreviews.Position:=poScreenCenter;

    fPreviews.DefaultLockPreview := prppDefaultLockPreview in PreviewsParams;
    fPreviews.ShowReset := prppShowResetButton in PreviewsParams;
    fPreviews.HardReset := prppHardReset in PreviewsParams;
    fPreviews.SetLanguage(MsgLanguage);
    fPreviews.Font.assign(PreviewFont);
    fPreviews.Progress.fOnProgress := fOnProgress;
    fPreviews.Progress.Sender := self;
    fPreviews.ImageEn1.LegacyBitmap:=false;
    fPreviews.OpenDialog1.InitialDir := FiltersInitialDir;
    fPreviews.SaveDialog1.InitialDir := FiltersInitialDir;


    with fPreviews do
    begin
      ImageEn1.IEBitmap.Allocate( (x2 - x1), (y2 - y1), AttachedIEBitmap.PixelFormat );
      AttachedIEBitmap.CopyRectTo(ImageEn1.IEBitmap, x1, y1, 0, 0, (x2 - x1), (y2 - y1));
      TImageEnProcEx(ImageEn1.Proc).MakeConsistentBitmapA([ie24RGB]);
      if AttachedIEBitmap.HasAlphaChannel then begin
        AttachedIEBitmap.AlphaChannel.CopyRectTo(ImageEn1.IEBitmap.AlphaChannel, x1, y1, 0, 0, (x2 - x1), (y2 - y1));
        ImageEn1.IEBitmap.AlphaChannel.full:=AttachedIEBitmap.AlphaChannel.Full;
      end;
      ImageEn1.Update;
      Update;
    end;

    fPreviews.pe := pe;
    fPreviews.InitialPage := nil;
    fPreviews.fIPDialogParams:=IPDialogParams;
    fPreviews.OpList:=PreviewsLog;

    fPreviews.FormActivate(Self);

    with fPreviews do
    begin
      chkLockPreview.visible := false;
      OkButton.Visible := false;
      CancelButton.Visible := false;
      ResetButton.Visible := false;
      OkButton.OnClick := tbOkClick;
      CancelButton.OnClick := tbCancelClick;
      DefaultLockPreview := true;
      chkLockPreview.checked := true;
      SpeedButton1Click(fPreviews);
    end;


    if assigned(OnPreview) then
      OnPreview(self, fPreviews);

    fpreviews.show;

  except
    if assigned(AttachedImageEn) then
      AttachedImageEn.GetCanvas.UnLock;
  end;
end;

function tImageEnProcEx.MakeConsistentBitmapA(allowedFormats: TIEPixelFormatSet): boolean;
begin
  result := MakeConsistentBitmap(allowedFormats);
end;

procedure tImageEnProcEx.tbCancelClick(Sender: TObject);
begin
//  fPreviews.close;

    if assigned(AttachedImageEn) then
      AttachedImageEn.GetCanvas.UnLock;
    DoFinishWork;
end;

procedure tImageEnProcEx.tbOkClick(Sender: TObject);
begin
  fOnOkClickOld(self);

  // update lock preview
  if fPreviews.DefaultLockPreview then
     PreviewsParams:= PreviewsParams + [prppDefaultLockPreview]
    else
     PreviewsParams:= PreviewsParams - [prppDefaultLockPreview];

   if AutoUndo then
      SaveUndoCaptioned(fPreviews.UndoCaption, ieuImage);

   MakeConsistentBitmap([ie24RGB]);

   // apply results
   with fPreviews do
      begin
        if assigned(mask) and (not mask.IsEmpty) and ((x1 > 0) or (y1 > 0) or (x2 <= AttachedIEBitmap.width) or (y2 <= AttachedIEBitmap.Height)) then
        begin
          // polygonal selection
          mask.CopyIEBitmap(AttachedIEBitmap, ImageEn1.IEBitmap, false, true, false);
        end
        else
        begin
          // change size if needed
          AttachedIEBitmap.Width := ImageEn1.IEBitmap.Width;
          AttachedIEBitmap.Height := ImageEn1.IEBitmap.Height;
          imageen1.IEBitmap.CopyRectTo(AttachedIEBitmap, 0, 0, x1, y1, imageen1.IEBitmap.Width, imageen1.IEBitmap.Height);
          if imageen1.IEBitmap.HasAlphaChannel then
            imageen1.IEBitmap.AlphaChannel.CopyRectTo(AttachedIEBitmap.AlphaChannel, 0, 0, x1, y1, imageen1.IEBitmap.Width, imageen1.IEBitmap.Height);
        end;
      end;
      update;

//    fPreviews.Release;

    if assigned(AttachedImageEn) then
      AttachedImageEn.GetCanvas.UnLock;
    DoFinishWork;
end;

procedure tImageEnProcEx.tbResetButtonClick(Sender: TObject);
begin
  fPreviews.ResetButtonClick(Sender);
end;

procedure tImageEnProcEx.tbResultToSourceButtonClick(Sender: TObject);
begin
  fPreviews.ResultToSourceButtonClick(Sender);
end;

end.
