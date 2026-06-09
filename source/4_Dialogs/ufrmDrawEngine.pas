{ 09/05/2006 15:11:40 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
unit ufrmDrawEngine;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, Menus, ExtDlgs, ActnList, ImgList, ComCtrls, ToolWin,
  SCDEControl, SCDrawingSurface, SCDrawingEditor, SCDrawingCommons, 
  SCDrawingShapes,ufrmDrawEnginePropEdit, HeCtn, CtnHecDrawEngineLib;

type
  TfrmDrawEngine = class(TFrame)
    SCCAD: TSCDeEditor;
    StatusBar1: TStatusBar;
    ToolBar1: TToolBar;
    ButtonNew: TToolButton;
    ButtonOpen: TToolButton;
    ButtonSave: TToolButton;
    ToolButton10: TToolButton;
    ButtonUndo: TToolButton;
    ButtonRedo: TToolButton;
    ToolButton7: TToolButton;
    ButtonCut: TToolButton;
    ButtonCopy: TToolButton;
    ButtonPaste: TToolButton;
    ToolButton5: TToolButton;
    ButtonBringToFront: TToolButton;
    ButtonBringForward: TToolButton;
    ButtonSendToBack: TToolButton;
    ButtonSendBackward: TToolButton;
    ToolButton32: TToolButton;
    ButtonGroup: TToolButton;
    ButtonUngroup: TToolButton;
    ToolBar3: TToolBar;
    ButtonSelect: TToolButton;
    ToolButton2: TToolButton;
    ButtonRect: TToolButton;
    ButtonCircle: TToolButton;
    ButtonEllipse: TToolButton;
    ButtonArc: TToolButton;
    ButtonPolygon: TToolButton;
    ButtonBezier: TToolButton;
    ButtonFreeHand: TToolButton;
    ButtonText: TToolButton;
    ButtonLabel: TToolButton;
    ButtonPicture: TToolButton;
    ToolButton1: TToolButton;
    ButtonPan: TToolButton;
    ButtonZoom: TToolButton;
    ButtonZoomOut: TToolButton;
    ToolButton6: TToolButton;
    ButtonPen: TToolButton;
    ButtonRemovePoint: TToolButton;
    ToolButton3: TToolButton;
    ButtonDelete: TToolButton;
    ImageList1: TImageList;
    MainMenu1: TMainMenu;
    File1: TMenuItem;
    MenuNew: TMenuItem;
    MenuOpen: TMenuItem;
    MenuSave: TMenuItem;
    MenuSaveAs: TMenuItem;
    SaveasLibraryItem1: TMenuItem;
    N4: TMenuItem;
    ExporttoBitmap1: TMenuItem;
    ExporttoWMF1: TMenuItem;
    N9: TMenuItem;
    MenuClose1: TMenuItem;
    View1: TMenuItem;
    ZoomIn1: TMenuItem;
    ZoomOut1: TMenuItem;
    Zoom1: TMenuItem;
    Zoom101: TMenuItem;
    Zoom251: TMenuItem;
    Zoom501: TMenuItem;
    Zoom1001: TMenuItem;
    Zoom2001: TMenuItem;
    Zoom4001: TMenuItem;
    Zoom8001: TMenuItem;
    Zoom16001: TMenuItem;
    Zoom32001: TMenuItem;
    Zoom64001: TMenuItem;
    Zoom100001: TMenuItem;
    N8: TMenuItem;
    Properties1: TMenuItem;
    MenuEdit: TMenuItem;
    MenuUndo: TMenuItem;
    MenuRedo: TMenuItem;
    N7: TMenuItem;
    MenuCut: TMenuItem;
    MenuCopy: TMenuItem;
    MenuPaste: TMenuItem;
    MenuDelete: TMenuItem;
    N1: TMenuItem;
    MenuPen: TMenuItem;
    MenuRemovePoint: TMenuItem;
    N10: TMenuItem;
    Clearallguides1: TMenuItem;
    MenuArrange1: TMenuItem;
    Select1: TMenuItem;
    MenuSelectAll: TMenuItem;
    MenuDeselect: TMenuItem;
    N3: TMenuItem;
    MenuBringToFront: TMenuItem;
    MenuBringForward: TMenuItem;
    MenuSendToBack: TMenuItem;
    MenuSendBackward: TMenuItem;
    N5: TMenuItem;
    MenuGroup: TMenuItem;
    MenuUngroup: TMenuItem;
    N13: TMenuItem;
    Pack1: TMenuItem;
    Unpack1: TMenuItem;
    MenuInsert: TMenuItem;
    MenuSelect: TMenuItem;
    N2: TMenuItem;
    MenuPicture: TMenuItem;
    MenuRectangle: TMenuItem;
    MenuCircle: TMenuItem;
    MenuEllipse: TMenuItem;
    MenuArc: TMenuItem;
    MenuPolygon: TMenuItem;
    MenuBezier: TMenuItem;
    MenuFreehand: TMenuItem;
    MenuText: TMenuItem;
    N12: TMenuItem;
    LibraryItem1: TMenuItem;
    Options1: TMenuItem;
    SnaptoGrid1: TMenuItem;
    CanSelect1: TMenuItem;
    Multiselect1: TMenuItem;
    Hottracking1: TMenuItem;
    Mouseactions1: TMenuItem;
    Keyactions1: TMenuItem;
    Showguides1: TMenuItem;
    Showcursorguide1: TMenuItem;
    N11: TMenuItem;
    GridType1: TMenuItem;
    GridLine: TMenuItem;
    GridDot: TMenuItem;
    GridNone: TMenuItem;
    ActionList1: TActionList;
    InsertRect: TAction;
    InsertPolygon: TAction;
    InsertBezier: TAction;
    InsertFreehand: TAction;
    InsertEllipse: TAction;
    InsertCircle: TAction;
    InsertText: TAction;
    InsertArc: TAction;
    ToolSelect: TAction;
    ToolSelectAll: TAction;
    ToolDeselect: TAction;
    ToolPen: TAction;
    EditDelete: TAction;
    EditNewLayer: TAction;
    InsertPicture: TAction;
    ArrangeBringToFront: TAction;
    ArrangeSendToBack: TAction;
    ArrangeBringForward: TAction;
    ArrangeSendBackward: TAction;
    ToolRemovePoint: TAction;
    FileNew: TAction;
    FileOpen: TAction;
    FileSave: TAction;
    FileSaveAs: TAction;
    FileClose: TAction;
    ArrangeGroup: TAction;
    ArrangeUngroup: TAction;
    InsertLabel: TAction;
    EditCut: TAction;
    EditCopy: TAction;
    EditPaste: TAction;
    EditUndo: TAction;
    EditRedo: TAction;
    ToolPan: TAction;
    ViewProperties: TAction;
    ViewZoomIn: TAction;
    ViewZoomOut: TAction;
    ViewZoom10: TAction;
    ViewZoom25: TAction;
    ViewZoom50: TAction;
    ViewZoom100: TAction;
    ViewZoom200: TAction;
    ViewZoom400: TAction;
    ViewZoom800: TAction;
    ViewZoom1600: TAction;
    ViewZoom3200: TAction;
    ViewZoom6400: TAction;
    ViewZoom10000: TAction;
    FileSaveAsLibraryItem: TAction;
    InsertLibraryItem: TAction;
    ArrangePack: TAction;
    ArrangeUnpack: TAction;
    OpenPictureDialog1: TOpenPictureDialog;
    OpenDialog1: TOpenDialog;
    SaveDialog1: TSaveDialog;
    PopupMenu1: TPopupMenu;
    Zoom102: TMenuItem;
    Zoom252: TMenuItem;
    Zoom502: TMenuItem;
    Zoom1002: TMenuItem;
    Zoom2002: TMenuItem;
    Zoom4002: TMenuItem;
    Zoom8002: TMenuItem;
    Zoom16002: TMenuItem;
    Zoom32002: TMenuItem;
    Zoom64002: TMenuItem;
    Zoom100002: TMenuItem;
    SaveDialog2: TSaveDialog;
    SaveDialog3: TSaveDialog;
    OpenDialog2: TOpenDialog;
    procedure InsertPolygonExecute(Sender: TObject);
    procedure InsertBezierExecute(Sender: TObject);
    procedure InsertEllipseExecute(Sender: TObject);
    procedure InsertCircleExecute(Sender: TObject);
    procedure InsertTextExecute(Sender: TObject);
    procedure InsertArcExecute(Sender: TObject);
    procedure InsertRectExecute(Sender: TObject);
    procedure ToolSelectExecute(Sender: TObject);
    procedure ToolSelectAllExecute(Sender: TObject);
    procedure ToolPenExecute(Sender: TObject);
    procedure InsertPictureExecute(Sender: TObject);
    procedure EditDeleteExecute(Sender: TObject);
    procedure SCCADEditStateChange(Sender: TObject);
    procedure SCCADSelectionChange(Sender: TObject);
    procedure EditNewLayerExecute(Sender: TObject);
    procedure InsertFreehandExecute(Sender: TObject);
    procedure ArrangeBringToFrontExecute(Sender: TObject);
    procedure ArrangeSendToBackExecute(Sender: TObject);
    procedure ArrangeBringForwardExecute(Sender: TObject);
    procedure ArrangeSendBackwardExecute(Sender: TObject);
    procedure ToolDeselectExecute(Sender: TObject);
    procedure ToolRemovePointExecute(Sender: TObject);
    procedure FileCloseExecute(Sender: TObject);
    procedure FileSaveExecute(Sender: TObject);
    procedure FileSaveAsExecute(Sender: TObject);
    procedure FileOpenExecute(Sender: TObject);
    procedure ArrangeGroupExecute(Sender: TObject);
    procedure ArrangeUngroupExecute(Sender: TObject);
    procedure FileNewExecute(Sender: TObject);
    procedure SCCADEndNewShape(Sender: TObject; Shape: TSCDeShapeBase);
    procedure InsertLabelExecute(Sender: TObject);
    procedure EditCutExecute(Sender: TObject);
    procedure EditCopyExecute(Sender: TObject);
    procedure EditPasteExecute(Sender: TObject);
    procedure SCCADClipboardChange(Sender: TObject);
    procedure EditUndoExecute(Sender: TObject);
    procedure EditRedoExecute(Sender: TObject);
    procedure SCCADChange(Sender: TObject);
    procedure ToolPanExecute(Sender: TObject);
    procedure ViewZoom10Execute(Sender: TObject);
    procedure ViewZoom25Execute(Sender: TObject);
    procedure ViewZoom50Execute(Sender: TObject);
    procedure ViewZoom100Execute(Sender: TObject);
    procedure ViewZoom200Execute(Sender: TObject);
    procedure ViewZoom400Execute(Sender: TObject);
    procedure ViewZoom800Execute(Sender: TObject);
    procedure ViewZoom1600Execute(Sender: TObject);
    procedure ViewZoom3200Execute(Sender: TObject);
    procedure ViewZoom6400Execute(Sender: TObject);
    procedure ViewZoom10000Execute(Sender: TObject);
    procedure ViewZoomInExecute(Sender: TObject);
    procedure ViewZoomOutExecute(Sender: TObject);
    procedure ViewPropertiesExecute(Sender: TObject);
    procedure SCCADInsertLayer(Sender: TObject; Shape: TSCDeShapeBase);
    procedure SCCADInsertShape(Sender: TObject; Shape: TSCDeShapeBase);
    procedure SCCADRemoveLayer(Sender: TObject; Shape: TSCDeShapeBase);
    procedure SCCADRemoveShape(Sender: TObject; Shape: TSCDeShapeBase);
    procedure GridLineClick(Sender: TObject);
    procedure GridDotClick(Sender: TObject);
    procedure GridNoneClick(Sender: TObject);
    procedure Clearallguides1Click(Sender: TObject);
    procedure SCCADGuideChange(Sender: TObject);
    procedure SnaptoGrid1Click(Sender: TObject);
    procedure CanSelect1Click(Sender: TObject);
    procedure Multiselect1Click(Sender: TObject);
    procedure Hottracking1Click(Sender: TObject);
    procedure Mouseactions1Click(Sender: TObject);
    procedure Keyactions1Click(Sender: TObject);
    procedure Showguides1Click(Sender: TObject);
    procedure Showcursorguide1Click(Sender: TObject);
    procedure ExporttoBitmap1Click(Sender: TObject);
    procedure ExporttoWMF1Click(Sender: TObject);
    procedure FileSaveAsLibraryItemExecute(Sender: TObject);
    procedure InsertLibraryItemExecute(Sender: TObject);
    procedure ArrangePackExecute(Sender: TObject);
    procedure ArrangeUnpackExecute(Sender: TObject);
  private
    FFileName: String;
    fPropEditForm : TfrmDrawEnginePropEdit;
    fIdentObj : string;
    fIdObjLoc : longint;
    procedure UpdateProperties;
    procedure UpdateLayers;
    procedure UpdateGridTypeMenu;
    procedure SetPropEditForm (value : TfrmDrawEnginePropEdit);
    { Déclarations privées }
  public
    { Déclarations publiques }
    constructor Create(AOwner: TComponent); override;
    property PropEditForm : TfrmDrawEnginePropEdit read fPropEditForm write SetPropEditForm;
    procedure StoreToCtnObject (DrawEngineObject: TCtnHecDrawEngine);
    procedure LoadFromCtnObject(DrawEngineObject: TCtnHecDrawEngine);
  end;

implementation


{$R *.dfm}

uses
  jclFileUtils;

const
  ZoomArray: array[0..10] of Integer = (10, 25, 50, 100, 200, 400, 800,
    1600, 3200, 6400, 10000);

procedure TfrmDrawEngine.StoreToCtnObject (DrawEngineObject: TCtnHecDrawEngine);
var
  filename : string;

begin
  filename := FileGetTempName('');
  sccad.SaveToFile(filename);
  try
    if DrawEngineObject <> nil then
       begin
         DrawEngineObject.Data.LoadFromFile(filename);
         DrawEngineObject.Modified := sccad.Modified;
         if DrawEngineObject.DateCreation = 0 then
            DrawEngineObject.DateCreation := Date;
       end;
  finally
    FileDelete(FileName);
  end;
end;

procedure TfrmDrawEngine.LoadFromCtnObject(DrawEngineObject: TCtnHecDrawEngine);
var
  filename : string;

begin
  if DrawEngineObject <> nil then
     begin
       filename := FileGetTempName('');
       DrawEngineObject.Data.SaveToFile(filename);
       try
         sccad.LoadFromFile(filename);
       finally
         FileDelete(FileName);
       end;
     end;
end;

constructor TfrmDrawEngine.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  SCCAD.ActiveLayer := TSCDeLayer.Create(SCCAD);

  SnaptoGrid1.Checked := scdoSnapToGrid in SCCAD.EditOptions;
  CanSelect1.Checked := scdoCanSelect in SCCAD.EditOptions;
  Multiselect1.Checked := scdoMultiSelect in SCCAD.EditOptions;
  Hottracking1.Checked := scdoHottrack in SCCAD.EditOptions;
  Mouseactions1.Checked := scdoMouseActions in SCCAD.EditOptions;
  Keyactions1.Checked := scdoKeyActions in SCCAD.EditOptions;
  Showguides1.Checked := scdoShowGuides in SCCAD.EditOptions;
  Showcursorguide1.Checked := scdoShowCursorGuide in SCCAD.EditOptions;

  UpdateGridTypeMenu;
end;

procedure TfrmDrawEngine.SetPropEditForm (value : TfrmDrawEnginePropEdit);
begin
  fPropEditForm := value;
  if value <> nil then
     value.SetCAD(SCCAD);
end;

procedure TfrmDrawEngine.InsertPolygonExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDePolygon);
end;

procedure TfrmDrawEngine.InsertBezierExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDePolyBezier);
end;

procedure TfrmDrawEngine.InsertEllipseExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeEllipse);
end;

procedure TfrmDrawEngine.InsertCircleExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeCircle);
end;

procedure TfrmDrawEngine.InsertTextExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeText);
end;

procedure TfrmDrawEngine.InsertArcExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeArc);
end;

procedure TfrmDrawEngine.InsertRectExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeRectangle);
end;

procedure TfrmDrawEngine.ToolSelectExecute(Sender: TObject);
begin
  SCCAD.SetSelecting;
end;

procedure TfrmDrawEngine.ToolSelectAllExecute(Sender: TObject);
begin
  SCCAD.SelectAll;
end;

procedure TfrmDrawEngine.ToolPenExecute(Sender: TObject);
begin
  SCCAD.BeginPointAdd;
end;

procedure TfrmDrawEngine.InsertPictureExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDePicture);
end;

procedure TfrmDrawEngine.EditDeleteExecute(Sender: TObject);
begin
  SCCAD.DeleteSelection;
end;

procedure TfrmDrawEngine.SCCADEditStateChange(Sender: TObject);
var
  InSelect, InCreation: Boolean;
begin
  InSelect := SCCAD.EditState in [scesNone, scesRectSelect,
    scesMoving, scesSizing, scesRotating, scesNewGuide, scesToolEdit];

  InCreation := SCCAD.EditState = scesCreateNew;

  ToolSelect.Checked := InSelect;
  ToolPen.Checked := SCCAD.EditState = scesAddPoint;
  ToolRemovePoint.Checked := SCCAD.EditState = scesRemovePoint;
  ToolPan.Checked := SCCAD.EditState = scesZoomRect;

  InsertRect.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeRectangle);
  InsertPolygon.Checked := InCreation and (SCCAD.NewShapeClass = TSCDePolygon);
  InsertBezier.Checked := InCreation and (SCCAD.NewShapeClass = TSCDePolyBezier);
  InsertCircle.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeCircle);
  InsertEllipse.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeEllipse);
  InsertText.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeText);
  InsertArc.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeArc);
  InsertFreehand.Checked := InCreation and (SCCAD.NewShapeClass = TSCDeFreeline);
  InsertPicture.Checked := InCreation and (SCCAD.NewShapeClass = TSCDePicture);
end;

procedure TfrmDrawEngine.SCCADSelectionChange(Sender: TObject);
begin
  ToolDeselect.Enabled := SCCAD.SelectionCount > 0;
  ToolPen.Enabled := SCCAD.SelectionCount > 0;
  ToolRemovePoint.Enabled := SCCAD.SelectionCount > 0;

  EditCut.Enabled := SCCAD.SelectionCount > 0;
  EditCopy.Enabled := SCCAD.SelectionCount > 0;
  EditDelete.Enabled := SCCAD.SelectionCount > 0;

  ArrangeBringToFront.Enabled := SCCAD.SelectionCount > 0;
  ArrangeSendToBack.Enabled := SCCAD.SelectionCount > 0;
  ArrangeBringForward.Enabled := SCCAD.SelectionCount > 0;
  ArrangeSendBackward.Enabled := SCCAD.SelectionCount > 0;

  ArrangeGroup.Enabled := SCCAD.SelectionCount > 0;
  ArrangeUngroup.Enabled := SCCAD.SelectionCount > 0;

  ArrangePack.Enabled := SCCAD.SelectionCount > 0;
  ArrangeUnpack.Enabled := SCCAD.SelectionCount > 0;

  FileSaveAsLibraryItem.Enabled := (SCCAD.SelectionCount = 1)
    and (SCCAD.Selections[0] is TSCDePackage);

  UpdateProperties;
end;

procedure TfrmDrawEngine.EditNewLayerExecute(Sender: TObject);
begin
  SCCAD.ActiveLayer := TSCDeLayer.Create(SCCAD);
end;

procedure TfrmDrawEngine.InsertFreehandExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeFreeLine);
end;

procedure TfrmDrawEngine.ArrangeBringToFrontExecute(Sender: TObject);
begin
  SCCAD.BringToFront;
end;

procedure TfrmDrawEngine.ArrangeSendToBackExecute(Sender: TObject);
begin
  SCCAD.SendToBack;
end;

procedure TfrmDrawEngine.ArrangeBringForwardExecute(Sender: TObject);
begin
  SCCAD.BringForward;
end;

procedure TfrmDrawEngine.ArrangeSendBackwardExecute(Sender: TObject);
begin
  SCCAD.SendBackward;
end;

procedure TfrmDrawEngine.ToolDeselectExecute(Sender: TObject);
begin
  SCCAD.ClearSelection;
end;

procedure TfrmDrawEngine.ToolRemovePointExecute(Sender: TObject);
begin
  SCCAD.BeginPointRemove;
end;

procedure TfrmDrawEngine.FileCloseExecute(Sender: TObject);
begin
//  Close;
end;

procedure TfrmDrawEngine.FileSaveExecute(Sender: TObject);
begin
  if (FFileName <> '') and DirectoryExists(ExtractFilePath(FFileName)) then
    SCCAD.SaveToFile(FFileName)
  else
    FileSaveAsExecute(FileSaveAs);
end;

procedure TfrmDrawEngine.FileSaveAsExecute(Sender: TObject);
var
  FileName: String;
begin
  SaveDialog1.FileName := FFileName;

  if SaveDialog1.Execute then
  begin
    FileName := SaveDialog1.FileName;
    if ExtractFileExt(FileName) = '' then FileName := FileName + '.sde';

    SCCAD.SaveToFile(FileName);

    FFileName := FileName;
    Caption := 'Mini CAD - [' + FFileName + ']';
  end;
end;

procedure TfrmDrawEngine.FileOpenExecute(Sender: TObject);
var
  FileName: String;
begin
  if OpenDialog1.Execute then
  begin
    FileName := OpenDialog1.FileName;

    SCCAD.LoadFromFile(FileName);
    FFileName := FileName;

    Caption := 'Mini CAD - [' + FFileName + ']';
  end;
end;

procedure TfrmDrawEngine.ArrangeGroupExecute(Sender: TObject);
begin
  SCCAD.GroupSelection;
end;

procedure TfrmDrawEngine.ArrangeUngroupExecute(Sender: TObject);
begin
  SCCAD.UngroupSelection;
end;

procedure TfrmDrawEngine.FileNewExecute(Sender: TObject);
begin
  SCCAD.Clear;
  FFileName := '';
  Caption := 'Mini CAD - [New]';
end;

procedure TfrmDrawEngine.SCCADEndNewShape(Sender: TObject;
  Shape: TSCDeShapeBase);
var
  S: String;
begin
  if Shape <> nil then
  begin
    if Shape is TSCDePicture then
    begin
      if not OpenPictureDialog1.Execute then
        Shape.Free
      else
        TSCDePicture(Shape).Picture.LoadFromFile(OpenPictureDialog1.FileName);
    end else
    if Shape is TSCDeText then
    begin
      S := '';
      if not InputQuery('Text', 'Enter text value', S) then
        S := '';

      S := Trim(S);
      if S = '' then
      begin
        Shape.Free;
        Exit;
      end;

      TSCDeText(Shape).Caption := S;
    end else
    if Shape is TSCDeLabel then
    begin
      S := '';
      if not InputQuery('Label', 'Enter label value', S) then
        S := '';

      S := Trim(S);
      if S = '' then
      begin
        Shape.Free;
        Exit;
      end;

      TSCDeLabel(Shape).Caption := S;
    end;
  end;
end;

procedure TfrmDrawEngine.InsertLabelExecute(Sender: TObject);
begin
  SCCAD.SetNewShapeClass(TSCDeLabel);
end;

procedure TfrmDrawEngine.EditCutExecute(Sender: TObject);
begin
  SCCAD.CutToClipboard;
end;

procedure TfrmDrawEngine.EditCopyExecute(Sender: TObject);
begin
  SCCAD.CopyToClipboard;
end;

procedure TfrmDrawEngine.EditPasteExecute(Sender: TObject);
begin
  SCCAD.PasteFromClipboard;
end;

procedure TfrmDrawEngine.SCCADClipboardChange(Sender: TObject);
begin
  EditPaste.Enabled := SCCAD.HasClipboardData;
end;

procedure TfrmDrawEngine.EditUndoExecute(Sender: TObject);
begin
  SCCAD.Undo;
  UpdateProperties;
end;

procedure TfrmDrawEngine.EditRedoExecute(Sender: TObject);
begin
  SCCAD.Redo;
  UpdateProperties;
end;

procedure TfrmDrawEngine.SCCADChange(Sender: TObject);
begin
  EditUndo.Enabled := SCCAD.CanUndo;
  EditRedo.Enabled := SCCAD.CanRedo;
end;

procedure TfrmDrawEngine.ToolPanExecute(Sender: TObject);
begin
  SCCAD.SetPanView;
end;

procedure TfrmDrawEngine.ViewZoom10Execute(Sender: TObject);
begin
  SCCAD.Zoom := 10;
end;

procedure TfrmDrawEngine.ViewZoom25Execute(Sender: TObject);
begin
  SCCAD.Zoom := 25;
end;

procedure TfrmDrawEngine.ViewZoom50Execute(Sender: TObject);
begin
  SCCAD.Zoom := 50;
end;

procedure TfrmDrawEngine.ViewZoom100Execute(Sender: TObject);
begin
  SCCAD.Zoom := 100;
end;

procedure TfrmDrawEngine.ViewZoom200Execute(Sender: TObject);
begin
  SCCAD.Zoom := 200;
end;

procedure TfrmDrawEngine.ViewZoom400Execute(Sender: TObject);
begin
  SCCAD.Zoom := 400;
end;

procedure TfrmDrawEngine.ViewZoom800Execute(Sender: TObject);
begin
  SCCAD.Zoom := 800;
end;

procedure TfrmDrawEngine.ViewZoom1600Execute(Sender: TObject);
begin
  SCCAD.Zoom := 1600;
end;

procedure TfrmDrawEngine.ViewZoom3200Execute(Sender: TObject);
begin
  SCCAD.Zoom := 3200;
end;

procedure TfrmDrawEngine.ViewZoom6400Execute(Sender: TObject);
begin
  SCCAD.Zoom := 6400;
end;

procedure TfrmDrawEngine.ViewZoom10000Execute(Sender: TObject);
begin
  SCCAD.Zoom := 10000;
end;

procedure TfrmDrawEngine.ViewZoomInExecute(Sender: TObject);
var
  Z, I, Min: Integer;
begin
  Z := SCCAD.Zoom;
  
  if Z < 10 then Z := 10
  else if Z > 10000 then Z := 10000;

  Min := 0;
  for I := 0 to 10 do
  begin
    if (Z >= Min) and (Z < ZoomArray[I]) then
    begin
      Z := ZoomArray[I];
      Break;
    end;

    Min := ZoomArray[I];
  end;

  SCCAD.Zoom := Z;
end;

procedure TfrmDrawEngine.ViewZoomOutExecute(Sender: TObject);
var
  Z, I, Max: Integer;
begin
  Z := SCCAD.Zoom;
  
  if Z < 10 then Z := 10
  else if Z > 10000 then Z := 10000;

  Max := 10000;
  for I := 10 downto 0 do
  begin
    if (Z <= Max) and (Z > ZoomArray[I]) then
    begin
      Z := ZoomArray[I];
      Break;
    end;

    Max := ZoomArray[I];
  end;

  SCCAD.Zoom := Z;
end;

procedure TfrmDrawEngine.ViewPropertiesExecute(Sender: TObject);
begin
(*
  if PropForm = nil then
  begin
    Application.CreateForm(TPropForm, PropForm);
    PropForm.SetCAD(SCCAD);

    UpdateProperties;
    UpdateLayers;
  end;

  PropForm.Show;
  PropForm.BringToFront;
*)
end;

procedure TfrmDrawEngine.UpdateProperties;
begin
  if PropEditForm <> nil then PropEditForm.UpdateProps;
end;

procedure TfrmDrawEngine.SCCADInsertLayer(Sender: TObject; Shape: TSCDeShapeBase);
begin
  UpdateLayers;
end;

procedure TfrmDrawEngine.UpdateLayers;
begin
  if PropEditForm <> nil then PropEditForm.UpdateLayers;
end;

procedure TfrmDrawEngine.SCCADInsertShape(Sender: TObject;
  Shape: TSCDeShapeBase);
begin
  UpdateLayers;
end;

procedure TfrmDrawEngine.SCCADRemoveLayer(Sender: TObject;
  Shape: TSCDeShapeBase);
begin
  UpdateLayers;
end;

procedure TfrmDrawEngine.SCCADRemoveShape(Sender: TObject;
  Shape: TSCDeShapeBase);
begin
  UpdateLayers;
end;

procedure TfrmDrawEngine.GridLineClick(Sender: TObject);
begin
  SCCAD.Grid.GridType := scgtLine;
  UpdateGridTypeMenu;
end;

procedure TfrmDrawEngine.GridDotClick(Sender: TObject);
begin
  SCCAD.Grid.GridType := scgtDot;
  UpdateGridTypeMenu;
end;

procedure TfrmDrawEngine.GridNoneClick(Sender: TObject);
begin
  SCCAD.Grid.GridType := scgtNone;
  UpdateGridTypeMenu;
end;

procedure TfrmDrawEngine.Clearallguides1Click(Sender: TObject);
begin
  SCCAD.Guides.Clear;
end;

procedure TfrmDrawEngine.SCCADGuideChange(Sender: TObject);
begin
  Clearallguides1.Enabled := SCCAD.Guides.Count > 0;
end;

procedure TfrmDrawEngine.SnaptoGrid1Click(Sender: TObject);
begin
  SnaptoGrid1.Checked := not SnaptoGrid1.Checked;
  if SnaptoGrid1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoSnapToGrid]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoSnapToGrid];
end;

procedure TfrmDrawEngine.CanSelect1Click(Sender: TObject);
begin
  CanSelect1.Checked := not CanSelect1.Checked;
  if CanSelect1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoCanSelect]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoCanSelect];
end;

procedure TfrmDrawEngine.Multiselect1Click(Sender: TObject);
begin
  Multiselect1.Checked := not Multiselect1.Checked;
  if Multiselect1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoMultiSelect]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoMultiSelect];
end;

procedure TfrmDrawEngine.Hottracking1Click(Sender: TObject);
begin
  Hottracking1.Checked := not Hottracking1.Checked;
  if Hottracking1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoHottrack]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoHottrack];
end;

procedure TfrmDrawEngine.Mouseactions1Click(Sender: TObject);
begin
  Mouseactions1.Checked := not Mouseactions1.Checked;
  if Mouseactions1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoMouseActions]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoMouseActions];
end;

procedure TfrmDrawEngine.Keyactions1Click(Sender: TObject);
begin
  Keyactions1.Checked := not Keyactions1.Checked;
  if Keyactions1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoKeyActions]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoKeyActions];
end;

procedure TfrmDrawEngine.Showguides1Click(Sender: TObject);
begin
  Showguides1.Checked := not Showguides1.Checked;
  if Showguides1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoShowGuides]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoShowGuides];
end;

procedure TfrmDrawEngine.Showcursorguide1Click(Sender: TObject);
begin
  Showcursorguide1.Checked := not Showcursorguide1.Checked;
  if Showcursorguide1.Checked then
    SCCAD.EditOptions := SCCAD.EditOptions + [scdoShowCursorGuide]
  else
    SCCAD.EditOptions := SCCAD.EditOptions - [scdoShowCursorGuide];
end;


procedure TfrmDrawEngine.UpdateGridTypeMenu;
begin
  GridLine.Checked := SCCAD.Grid.GridType = scgtLine;
  GridDot.Checked := SCCAD.Grid.GridType = scgtDot;
  GridNone.Checked := SCCAD.Grid.GridType = scgtNone;
end;

procedure TfrmDrawEngine.ExporttoBitmap1Click(Sender: TObject);
var
  R: TRect;
  I: Integer;
  Bmp: TBitmap;
begin
  SaveDialog2.DefaultExt := 'bmp';
  SaveDialog2.Filter := 'Bitmap File (*.bmp)|*.bmp';

  if SaveDialog2.Execute then
  begin
    Bmp := TBitmap.Create;
    try
      R := Rect(0, 0, SCCAD.Layer.Width, SCCAD.Layer.Height);
      Bmp.Width := R.Right - R.Left;
      Bmp.Height := R.Bottom - R.Top;

      with Bmp.Canvas do
      begin
        Brush.Color := clWhite;
        Brush.Style := bsSolid;

        FillRect(R);
      end;

      for I := 0 to SCCAD.LayerCount-1 do
        SCCAD.Layers[I].Paint(Bmp.Canvas, 0, 0, 1);

      Bmp.SaveToFile(SaveDialog2.FileName);
    finally
      Bmp.Free;
    end;
  end;
end;

procedure TfrmDrawEngine.ExporttoWMF1Click(Sender: TObject);
var
  R: TRect;
  I: Integer;
  WMF: TMetaFile;
  WMFC: TMetafileCanvas;
begin
  SaveDialog2.DefaultExt := 'wmf';
  SaveDialog2.Filter := 'Windows Meta File (*.wmf)|*.wmf';

  if SaveDialog2.Execute then
  begin
    WMF := TMetaFile.Create;
    try
      R := Rect(0, 0, SCCAD.Layer.Width, SCCAD.Layer.Height);

      WMF.Enhanced := false;

      WMF.Width := R.Right - R.Left;
      WMF.Height := R.Bottom - R.Top;

      WMFC := TMetafileCanvas.Create(WMF, 0);
      try
        with WMFC do
        begin
          Brush.Color := clWhite;
          Brush.Style := bsSolid;

          FillRect(R);
        end;

        for I := 0 to SCCAD.LayerCount-1 do
          SCCAD.Layers[I].Paint(WMFC, 0, 0, 1);
      finally
        WMFC.Free;
      end;

      WMF.SaveToFile(SaveDialog2.FileName);
    finally
      WMF.Free;
    end;
  end;
end;

procedure TfrmDrawEngine.FileSaveAsLibraryItemExecute(Sender: TObject);
var
  P: TSCDePackage;
begin
  if (SCCAD.SelectionCount = 1) and (SCCAD.Selections[0] is TSCDePackage) and
    SaveDialog3.Execute then
  begin
    P := TSCDePackage(SCCAD.Selections[0]);
    P.SaveToFile(SaveDialog3.FileName);
  end;
end;

procedure TfrmDrawEngine.InsertLibraryItemExecute(Sender: TObject);
var
  B: TDoubleRect;
  L: TSCDeLayer;
  P: TSCDePackage;
begin
  SCCAD.SetSelecting;
  
  if OpenDialog2.Execute and FileExists(OpenDialog2.FileName) then
  begin
    SCCAD.BeginUpdate;
    try
      P := TSCDePackage.Create(SCCAD, nil);
      try
        P.LoadFromFile(OpenDialog2.FileName);

        B := P.GetBounds;
        P.MoveBy(-B.Left, -B.Top);

        L := SCCAD.HandleActiveLayer;
        L.Add(P);

        SCCAD.ClearSelection;
        SCCAD.AddSelection(P);
      except
        P.Free;
      end;
    finally
      SCCAD.EndUpdate;
    end;
  end;
end;

procedure TfrmDrawEngine.ArrangePackExecute(Sender: TObject);
begin
  SCCAD.PackSelection;
end;

procedure TfrmDrawEngine.ArrangeUnpackExecute(Sender: TObject);
begin
  SCCAD.UnpackSelection;
end;

end.
