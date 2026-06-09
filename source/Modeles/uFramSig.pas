{ 26/02/2016 00:04:30 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/08/2014 21:38:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 04/05/2010 22:37:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 24/08/2005 16:02:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 23/08/2005 17:55:21 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 22/08/2005 18:51:34 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit uFramSig;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Menus, Grids, SVODataGrid, GISShape, GISImage, SVOLegend,
  ComCtrls, ToolWin, ExtCtrls,
//  dfsSplitter,
  CtnHecSigShapesLib,ExtDlgs,HeGenericCtnObject,
  GISReadWrite,DataFields, JvExExtCtrls, JvNetscapeSplitter;

type
  TframeSig = class(TFrame)
    Panel3: TPanel;
    ToolBarGEO: TToolBar;
    ToolButton13: TToolButton;
    btnOpenGIS: TToolButton;
    BtnImporterImage: TToolButton;
    ToolButtonCloseGIS: TToolButton;
    btnDelete: TToolButton;
    ToolButtonSaveGIS: TToolButton;
    ToolButton10: TToolButton;
    ToolButtonGrid: TToolButton;
    btnImprimer: TToolButton;
    ToolButton11: TToolButton;
    ToolButtonDefault: TToolButton;
    ToolButtonShapeInfo: TToolButton;
    btnDraw: TToolButton;
    ToolButtonUndo: TToolButton;
    ToolButtonGrab: TToolButton;
    ToolButtonZoomIn: TToolButton;
    ToolButtonZoomOut: TToolButton;
    ToolButtonFullExtent: TToolButton;
    ToolButtonMeasure: TToolButton;
    ToolButton8: TToolButton;
    ToolButton4: TToolButton;
    ToolButtonFilter: TToolButton;
    ToolButtonStratify: TToolButton;
    ToolButtonUnion: TToolButton;
    GISLegend: TSVOLegend;
    Panel4: TPanel;
    GISImage: TSVOGISImage;
    PanelSVODatagrid: TPanel;
    GISDataGrid: TSVODataGrid;
    PopupMenuGrid: TPopupMenu;
    BlinkShape1: TMenuItem;
    HighlightShape1: TMenuItem;
    UnhighlightShape1: TMenuItem;
    ZoomToSelection1: TMenuItem;
    PopupMenuCanvas: TPopupMenu;
    mnCopytoclipboard: TMenuItem;
    SaveAsMetaFile1: TMenuItem;
    mnCanvasColor: TMenuItem;
    N2: TMenuItem;
    mnInformations: TMenuItem;
    mnProprietes: TMenuItem;
    DrawPopupMenu: TPopupMenu;
    Points1: TMenuItem;
    Polygone1: TMenuItem;
    Rectangle1: TMenuItem;
    Ellipse1: TMenuItem;
    Ligne1: TMenuItem;
    LegendPopupMenu: TPopupMenu;
    mnShapeSupprime: TMenuItem;
    mnShapeProprietes: TMenuItem;
    mndbProprietes: TMenuItem;
    GISSaveDialog: TSaveDialog;
    GISOpenDialog: TOpenDialog;
    OpenPictureDialog: TOpenPictureDialog;
    ColorDialog: TColorDialog;
    GISReadWrite: TSVOGISReadWrite;
    StatusBar: TStatusBar;
    btnImportGoogleMap: TToolButton;
    dfsSplitter: TJvNetscapeSplitter;
    dfsSplitter1: TJvNetscapeSplitter;
    procedure BtnImporterImageClick(Sender: TObject);
    procedure btnImprimerClick(Sender: TObject);
    procedure ToolButtonFullExtentClick(Sender: TObject);
    procedure ToolButtonZoomOutClick(Sender: TObject);
    procedure ToolButtonZoomInClick(Sender: TObject);
    procedure ToolButtonGrabClick(Sender: TObject);
    procedure ToolButtonDefaultClick(Sender: TObject);
    procedure ToolButtonMeasureClick(Sender: TObject);
    procedure Points1Click(Sender: TObject);
    procedure Rectangles1Click(Sender: TObject);
    procedure Polygons1Click(Sender: TObject);
    procedure Lines1Click(Sender: TObject);
    procedure EditShapes1Click(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
    procedure Addshapenode1Click(Sender: TObject);
    procedure Informations1Click(Sender: TObject);
    procedure ToolButtonShapeInfoClick(Sender: TObject);
    procedure btnOpenGISClick(Sender: TObject);
    procedure ToolButtonSaveGISClick(Sender: TObject);
    procedure ToolButtonCloseGISClick(Sender: TObject);
    procedure GISImageAfterShapeAdded(Sender: TObject; AShapeObject: TSVOShapeObject);
    procedure GISImageShapeChange(Sender: TObject);
    procedure GISImageEditShape(Sender: TObject);
    procedure btnDrawClick(Sender: TObject);
    procedure GISImageKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure Ellipses1Click(Sender: TObject);
    procedure ToolButtonUndoClick(Sender: TObject);
    procedure GISImageMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure Copytoclipboard1Click(Sender: TObject);
    procedure CanvasColor1Click(Sender: TObject);
    procedure SaveAsMetaFile1Click(Sender: TObject);
    procedure mnProprietesClick(Sender: TObject);
    procedure GISImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure ToolButtonGridClick(Sender: TObject);
    procedure GISImageShapeID(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
    procedure GISLegendSelectItem(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y, Index: Integer; Data: TSVOGISObject; Item: TlegendItem);
    procedure GISLegendKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure mnInformationsClick(Sender: TObject);
    procedure GISDataGridEditCell(Sender: TObject; ACol, ARow: Integer);
    procedure BlinkShape1Click(Sender: TObject);
    procedure HighlightShape1Click(Sender: TObject);
    procedure UnhighlightShape1Click(Sender: TObject);
    procedure ZoomToSelection1Click(Sender: TObject);
    procedure GISDataGridKeyPress(Sender: TObject; var Key: Char);
    procedure GISImageGeoReferenceImage(Sender: TObject; AnImage: TSVOImageLayer; var CancelImage: Boolean);
    procedure GISImageMouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure GISImagePick(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
    procedure GISImageAddShapeList(Sender: TObject; AShapeList: TSVOShapeList);
    procedure mnShapeProprietesClick(Sender: TObject);
    procedure ShapeSupprimeClick(Sender: TObject);
    procedure mndbProprietesClick(Sender: TObject);
    procedure ToolButtonFilterClick(Sender: TObject);
    procedure GISImageDistance(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
    procedure btnImportGoogleMapClick(Sender: TObject);
  private
    { Déclarations privées }
    fSaveX : integer;
    fSavey : integer;
    fReadOnly : boolean;
    fIdentObj : string;
    fIdObjLoc : longint;
    procedure NewShapeList(AShapeType: TSVOShapeType);
    function  OpenDataFile(const AFile: String; DataType: TSVOShapeFileType): Boolean;
    function LegendWindows(AShapeObject : TSVOShapeObject): Boolean;
    procedure ViewBoxPositionForm(X, Y: Integer; CurrForm : TForm);
    procedure ShowShapeInfo;
    procedure ShowGisDataGrid (Data: TSVOGISObject; Item: TlegendItem);
    procedure SetReadOnly(const Value: boolean);
    procedure ImporterImage(AFileName : string);
  public
    { Déclarations publiques }
    ShapesObject : TMasterCtnHECSigShape;
    ShapeInfo: TGenericCtnObject;
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure ShowGisImage;
    property IdentObj : string read fidentobj write fidentobj;
    property IdObjLoc : longint read fidobjLoc write fidobjLoc;
    property ReadOnly : boolean read fReadOnly write SetReadOnly;
  end;

implementation

uses
  ControlTools,HeCtn,JpegConv,
  ObjetsStatutLib,Db,DrawMarkUnit,
  TextFileParser,GraphicStylesOnly,
  PointTypeOnly, udlgGridUnit,
  udglShapeInfo,uDlgSelectXYFieldsForm,
  SVODbfUnit,udlgCtnObjectAttributes,
  CtnsysTools,InternetTools,ClipBrd,udlgFilterForm;

{$R *.dfm}

constructor TframeSig.Create (AOwner : TComponent);
begin
  inherited Create (aOwner);
end;

destructor TframeSig.Destroy;
begin
  inherited Destroy;
end;  

procedure TframeSig.ShowGisImage;
var
  GisLayer : TSVOImageLayer;
  l : TStringList;

begin
  while GisImage.ImageLayers.Count <> 0 do
  begin
    gisLayer := GisImage.ImageLayer[0];
    gisLayer.Free;
  end;
  GisImage.ClearShapes;
  GISLegend.SelectedPanel.Free;

  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;

  ShapesObject.IdentObj := IdentObj;
  ShapesObject.IdObjLoc := IdobjLoc;
  ShapesObject.Load;
  ShapesObject.IdentObj := IdentObj;
  ShapesObject.IdObjLoc := IdobjLoc;

  if ShapesObject.Carte.Size <> 0 then
     begin
       GisImage.ImageLayers.Clear;
       GisLayer := TSVOImageLayer.Create(GisImage);
       AssignImageToBitmap (ShapesObject.Carte.Memory,GisLayer.Image);
       with GisLayer do
       begin
         l := TStringList.Create;
         try
           l.Text := ShapesObject.WorldInfo.AsString;
           if l.Text = '' then
              begin
                l.Values['PixelWidth'] := '100';
                l.Values['PixelHeight'] := '100';
                l.Values['RotationX'] := '0';
                l.Values['RotationY'] := '0';
                l.Values['LeftPixelCenterX'] := '0';
                l.Values['LeftPixelCenterY'] := '0';
                ShapesObject.WorldInfo.AsString := l.Text;
              end;
           PixelWidth := StrToFloat(l.Values['PixelWidth']);
           PixelHeight := StrToFloat(l.Values['PixelHeight']);
           RotationX := StrToFloat(l.Values['RotationX']);
           RotationY := StrToFloat(l.Values['RotationY']);
           LeftPixelCenterX := StrToFloat(l.Values['LeftPixelCenterX']);
           LeftPixelCenterX:= StrToFloat(l.Values['LeftPixelCenterY']);
         finally
           l.Free;
         end;
         DisplayName := 'Carte';
       end;
       GisImage.AddImageLayer(GisLayer);
     end;


  ShapesObject.loadToGIS(GISReadWrite,ShapeInfo);

  GISLegend.Repaint;
  GisImage.Draw;
  ShowGisDataGrid (GisImage.SelectedShapeList,liOther);
end;

procedure TFrameSig.BtnImporterImageClick(Sender: TObject);
var
  GisLayer : TSVOImageLayer;
//  Obj : TCustCtnHecPar50;
  l : TStringList;

begin
  inherited;
  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;

  if OpenPictureDialog.Execute then
     begin
       ImporterImage (OpenPictureDialog.FileName);
     end;

end;

procedure TFrameSig.ImporterImage(AFileName : string);
var
  GisLayer : TSVOImageLayer;
//  Obj : TCustCtnHecPar50;
  l : TStringList;

begin
  inherited;
     begin
//       Obj := MadExp.PARBaseEXP.ObjectDetails[MadExp.setPARBaseEXP.recno-1] as TCustCtnHecPar50;
       ShapesObject.Carte.LoadFromFile(AFileName);
       ShapesObject.modified := true;
       ShapesObject.DateCreation := now;
//       while SVOGisImage.GisLayerCount <> 0 do
       while GisImage.ImageLayers.Count <> 0 do
       begin
         gisLayer := GisImage.ImageLayer[0];
         gisLayer.Free;
       end;

       GisLayer := TSVOImageLayer.Create(GisImage);
       AssignImageToBitmap (ShapesObject.Carte.Memory,GisLayer.Image);
       with GisLayer do
       begin
         PixelWidth := 100;
         PixelHeight := 100;
(*
       property  Projection  : TSVOTransformProjection read FProjection write SetProjection;
       function  RelativePosition: TPoint;
*)
         l := TStringList.Create;
         try
           l.Values['PixelWidth'] := '100';
           l.Values['PixelHeight'] := '100';
           l.Values['RotationX'] := '0';
           l.Values['RotationY'] := '0';
           l.Values['LeftPixelCenterX'] := '0';
           l.Values['LeftPixelCenterY'] := '0';
           ShapesObject.WorldInfo.AsString := l.Text;
         finally
           l.Free;
         end;
         DisplayName := 'Carte';
       end;
       GisImage.AddImageLayer(GisLayer);
       GisImage.Draw;
       GISLegend.Invalidate;

(*
       if SVOGISImage.ImageLayerCount <> 0 then
          SVOGISImage.ImageLayers.Clear;
       SVOGISImage.LoadImageLayer(Map.OpenPictureDialog.FileName);
*)
     end;

end;

procedure TframeSig.btnImportGoogleMapClick(Sender: TObject);
var
  fn,s : string;
  SaveCursor: TCursor;

begin
  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;
  s := ClipBoard.AsText;
  fn := ChangeFileExt(CreateTempFile,'.png');
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crHourGlass;
    if GetInetFile (s,fn) then
       begin
         ImporterImage (fn);
         deleteFile (fn);
       end;
  finally
    Screen.Cursor := SaveCursor;
  end;
end;


procedure TFrameSig.btnImprimerClick(Sender: TObject);
begin
  inherited;
  GisImage.PrintPreview;
end;

procedure TFrameSig.ToolButtonFullExtentClick(Sender: TObject);
begin
  inherited;
  GISImage.UpdateCanvas;
end;

procedure TFrameSig.ToolButtonZoomOutClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moZoomOut;
end;

procedure TFrameSig.ToolButtonZoomInClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moZoomIn;
end;

procedure TFrameSig.ToolButtonGrabClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moOpenHand;
end;

procedure TFrameSig.ToolButtonDefaultClick(Sender: TObject);
begin
  inherited;
//  SVOGisImage.Mode := moDefault;
  GisImage.Mode := moPick;
end;

procedure TFrameSig.ToolButtonMeasureClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moDistance;
end;

procedure TFrameSig.NewShapeList(AShapeType: TSVOShapeType);
var
  AShapeList : TSVOShapeList;

begin
  if (GisLegend.SelectedShapes <> Nil) and
     (GisImage.Legend.SelectedShapes.ShapeType = AShapeType) and
     (MessageDlg('Ajouter à la couche actuelle : '+GisImage.SelectedShapeList.DisplayName+' ?', mtConfirmation, [mbYes,mbNo], 0) = mrYes) then
    GisImage.SelectedShapeList := GisImage.Legend.SelectedShapes
  else
    begin
      AShapeList := TSVOShapeList.Create;
      AShapeList.Source := 'Nouvelle couche';
      AShapeList.ShapeType := AShapeType;
      AShapeList.CalculateMetrics := True;
      GisImage.AddShapeList(AShapeList); // True adds it to the legend
    end;
end;

procedure TFrameSig.Points1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNewPoint;
  NewShapeList(stPoint);
end;

procedure TFrameSig.Rectangles1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNewRect;
  NewShapeList(stPolygon);
end;

procedure TFrameSig.Polygons1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNewPolygon;
  NewShapeList(stPolygon);
end;

procedure TFrameSig.Ellipses1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNewEllipse;
  NewShapeList(stPolygon);
end;

procedure TFrameSig.Lines1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNewLine;
  NewShapeList(stLine);
end;

procedure TFrameSig.EditShapes1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moPick;
end;

procedure TFrameSig.btnDeleteClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNodeDelete;
end;

procedure TFrameSig.Addshapenode1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moNodeAdd;
end;

procedure TFrameSig.Informations1Click(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moIDShape;
end;

procedure TFrameSig.ToolButtonShapeInfoClick(Sender: TObject);
begin
  inherited;
  GisImage.Mode := moIDShape;
end;

procedure TFrameSig.btnOpenGISClick(Sender: TObject);
var
  ContinueToOpen : Boolean;
  i : Integer;
  NewShapeList : TSVOShapeList;
  
begin
  inherited;
  IF GISOpenDialog.InitialDir = '' THEN
    GISOpenDialog.InitialDir := GetDataPathName;
  ContinueToOpen := True;
  IF GISOpenDialog.Execute THEN
     BEGIN
       IF GISOpenDialog.FilterIndex = 1 THEN
          GISReadWrite.FileType := sftArcView
        ELSE
       IF GISOpenDialog.FilterIndex = 2 THEN
          GISReadWrite.FileType := sftDXF
        ELSE
       IF GISOpenDialog.FilterIndex = 3 THEN
          GISReadWrite.FileType := sftMapInfo
        ELSE
       IF GISOpenDialog.FilterIndex = 4 THEN
          ContinueToOpen := OpenDataFile(GISOpenDialog.Files[0], sftDatabase)
        ELSE
       IF GISOpenDialog.FilterIndex = 5 THEN
          ContinueToOpen := OpenDataFile(GISOpenDialog.Files[0], sftText);

       IF ContinueToOpen THEN
          BEGIN
            FOR i := 0 TO GISOpenDialog.Files.Count - 1 DO
            BEGIN
              NewShapeList := TSVOShapeList.Create;
              GISReadWrite.ShapeList := NewShapeList;
              GISReadWrite.ImportFileName := GISOpenDialog.Files[i];
              GISReadWrite.ReadFile;
              IF GISReadWrite.FileType IN [sftDatabase, sftText] THEN
                 Break; // Only open a sigle database or text file at one time.
            END;
            ToolButtonDefault.Down := True;
            GISImage.Mode := moDefault;
            GISOpenDialog.InitialDir := ExtractFileDir(GISOpenDialog.FileName);
          END;
     END;
end;

function TFrameSig.OpenDataFile(const AFile: String; DataType: TSVOShapeFileType): Boolean;
var
  SVODbfTable : TSVODbf;
  StringParser : TTextFileParser;
begin
  // can also modify to suit your Database source.
  Result := False;
  SelectXYFields := TSelectXYFields.Create(Self);
  TRY
    IF DataType = sftDatabase THEN // can also modify to suit your Database source.
      BEGIN
        SVODbfTable := TSVODbf.Create;  // In unit SVODbfUnit.pas for dBase Files
        SVODbfTable.OpenDbfTable(AFile);
        SelectXYFields.ListBoxX.Items.AddStrings(SVODbfTable.DataFields.FieldNames);
        SelectXYFields.ListBoxY.Items.AddStrings(SVODbfTable.DataFields.FieldNames);
        SVODbfTable.CloseDbfTable;
      END
    ELSE IF DataType = sftText THEN // dofTextFormat THEN
      BEGIN  // Text files
        StringParser := TTextFileParser.Create; // In unit TextFileParser.pas
        StringParser.LoadFromFile(AFile);
        SelectXYFields.ListBoxX.Items.AddStrings(StringParser.FieldNames);
        SelectXYFields.ListBoxY.Items.AddStrings(StringParser.FieldNames);
        StringParser.Free;
      END;
    IF SelectXYFields.ShowModal = mrOK THEN BEGIN
      GISReadWrite.XAxisVariable := SelectXYFields.XAxis;
      GISReadWrite.YAxisVariable := SelectXYFields.YAxis;
      GISReadWrite.FileType := DataType;
      Result := True;
    END;
  FINALLY
    SelectXYFields.Free;
  END;
end;

procedure TFrameSig.ToolButtonSaveGISClick(Sender: TObject);
var
  AShapeList : TSVOShapeList;
  
begin
  inherited;
  // Here we use the SVOLegend to get the selected shapelist to save.
  // There are three methods to reference shapes in the SVOLegend.
  // 1. SelectedShapes returns any TSVOShapeList that is selected or Nil if none
  //    is selected.
  // 2. SelectedImages returns any TSVOImageLayer (i.e. a picture) that is selected
  //    or Nil if none is selected.
  // 3. SelectedPanel returns a TSVOGisObject that is the parent class of
  //    both TSVOShapeList and TSVOImageLayer.  This is useful if you only want
  //    to access TSVOGisObject properties such as "Show", "DisplayName",
  //    "ShapeType", etc. or to call the "Draw" method.
  //
  // Note: You do not add items to the TSVOLegend.  It only displays what is in
  //       its associated TSVOGisImage.
  IF Not Assigned(GisLegend.SelectedShapes) THEN Exit; // No shape selected
  IF GISSaveDialog.Execute THEN
     BEGIN
       AShapeList := GisLegend.SelectedShapes;
       GISReadWrite.FileType := sftArcView;
       GISReadWrite.ShapeList := AShapeList;
       GISReadWrite.ImportFileName := AShapeList.Source;
       GISReadWrite.ExportFileName := GISSaveDialog.FileName;
       Screen.Cursor := crHourGlass;
       TRY
         GISReadWrite.WriteFile;
       FINALLY
         Screen.Cursor := crDefault;
       END;
     END;

end;

procedure TFrameSig.ToolButtonCloseGISClick(Sender: TObject);
begin
  inherited;
  IF Not Assigned(GisLegend.SelectedPanel) THEN Exit;
  GISLegend.SelectedPanel.Free;
  GisLegend.Repaint;
  GISImage.Draw;
end;

procedure TFrameSig.GISImageAfterShapeAdded(Sender: TObject; AShapeObject: TSVOShapeObject);
begin
  inherited;
  aShapeObject.GisOwner.Modified := true;
end;

procedure TFrameSig.GISImageShapeChange(Sender: TObject);
begin
  inherited;
  GisImage.SelectedShapeList.Modified := true;
end;

procedure TFrameSig.GISImageEditShape(Sender: TObject);
begin
  inherited;
  GisImage.SelectedShapeList.Modified := true;
end;

procedure TFrameSig.btnDrawClick(Sender: TObject);
var
  aShapeType : TSVOShapeType;

begin
  inherited;
//   TSVOShapeType = (stNull, stPoint, stMultipoint, stLine, stMatrix, stPolygon, stImage, stLabel, stOther, stGrid);
//   moNewRect, moNewEllipse, moNewLine, moNewPolygon, moNewPoint,
  IF (GisLegend.SelectedShapes <> Nil) then
     begin
       aShapeType := GisImage.Legend.SelectedShapes.ShapeType;
       GisImage.SelectedShapeList := GisImage.Legend.SelectedShapes;
       if aShapeType = stPoint then
          GisImage.Mode := moNewPoint
        else
       if aShapeType = stPolygon then
          GisImage.Mode := moNewPolygon
        else
       if aShapeType = stLine then
          GisImage.Mode := moNewLine;
     end;
(*
         else
       if aShapeType = stLabel then
           SVOGisImage.Mode := moNewLine
*)
end;
procedure TFrameSig.GISImageKeyDown(Sender: TObject; var Key: Word;  Shift: TShiftState);
begin
  inherited;
  if key = vk_delete then
     begin
       if GisImage.SelectedShape <> nil then
          ShowMessage (GisImage.SelectedShape.ShapeTypeName );
     end;
end;
procedure TFrameSig.ToolButtonUndoClick(Sender: TObject);
begin
  inherited;
  GisImage.Undo;
end;

procedure TFrameSig.GISImageMouseUp(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer);
var
  AShapeList : TSvoShapelist;
  AShapeObject : TSVOShapeObject;
  i : integer;

begin
  inherited;
  if (GisImage.Mode = moNodeDelete) and
     (GisImage.SelectedShapes.Count > 0) then
     begin
       AShapeObject := TSVOShapeObject(GisImage.SelectedShapes[GisImage.SelectedShapes.Count - 1]);
       AShapeList := AShapeObject.GisOwner;
       AShapeObject.GraphicStyles.Brush.color := clRed;
       i := AShapeList.IndexOfShape(AShapeObject);
       AShapeList.DeleteAndDestroy(i);
       AShapeList.Modified := true;
       Application.ProcessMessages;
       GisImage.Draw;
     end;
end;

procedure TFrameSig.Copytoclipboard1Click(Sender: TObject);
begin
  inherited;
  GISImage.CopyToClipboard;
end;

procedure TFrameSig.CanvasColor1Click(Sender: TObject);
begin
  inherited;
  ColorDialog.Color := GISImage.Color;
  IF ColorDialog.Execute THEN
     BEGIN
       GISImage.Color := ColorDialog.Color;
       GISImage.UpdateCanvas;
       TMenuItem(Sender).Checked := NOT TMenuItem(Sender).Checked;
     end;
end;

procedure TFrameSig.SaveAsMetaFile1Click(Sender: TObject);
begin
  inherited;
(*
  WITH Map.SavePictureDialog DO
  BEGIN
    IF Execute THEN BEGIN
       CASE FilterIndex OF
          1 : BEGIN
                BitmapFormatForm.LabelHeight.Caption       := IntToStr(SVOGISImage.Height);
                BitmapFormatForm.SpinEditBitmapWidth.Value := SVOGISImage.Width;
                IF BitmapFormatForm.ShowModal = mrOK THEN
                  SVOGISImage.SaveAsBitmap(FileName, Round(BitmapFormatForm.SpinEditBitmapWidth.Value), StrToInt(BitmapFormatForm.LabelHeight.Caption));
              END;
          2 : BEGIN
                JPEGFormatForm.LabelHeight.Caption      := IntToStr(SVOGISImage.Height);
                JPEGFormatForm.SpinEditImageWidth.Value := SVOGISImage1Width;
                IF JPEGFormatForm.ShowModal = mrOK THEN
                  SVOGISImage.SaveAsJPEG(FileName, Round(JPEGFormatForm.SpinEditImageWidth.Value), Round(JPEGFormatForm.SpinEditCompression.Value), TJPEGPerformance(JPEGFormatForm.RadioGroupPerformance.ItemIndex), TJPEGPixelFormat(JPEGFormatForm.RadioGroupPixelFormat.ItemIndex), False, JPEGFormatForm.CheckBoxGrayScale.Checked);
              END;
          3 : SVOGISImage.SaveAsMetafile(FileName);
      END;
    END;
  END;
*)
end;

procedure TFrameSig.mnProprietesClick(Sender: TObject);
begin
  inherited;
  LegendWindows(GisImage.SelectedShape);
  GISImage.Draw;
end;

procedure TFrameSig.GISImageMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  fSaveX := x;
  fSaveY := y;
end;

procedure TFrameSig.ViewBoxPositionForm(X, Y: Integer; CurrForm : TForm);
begin
  with Self do
  begin   {This keeps the popup forms from showing up off screen}
    if ClientToScreen(Point(X + CurrForm.Width, Y)).X > Screen.Width then
       CurrForm.Left := ClientToScreen(Point(X, Y)).X - CurrForm.Width
     else
       CurrForm.Left := ClientToScreen(Point(X,Y)).X;
     if ClientToScreen(Point(X, Y + CurrForm.Height)).Y > Screen.Height then
       CurrForm.Top := ClientToScreen(Point(X, Y)).Y - CurrForm.Height
     else
       CurrForm.Top := ClientToScreen(Point(X,Y)).Y;
   end;
end;

function TFrameSig.LegendWindows(AShapeObject : TSVOShapeObject): Boolean;
var
  AShapeList : TSVOShapeList;
  graForm : TGraphicStylesOnlyForm;
  PointForm : TPointTypeOnlyForm;

begin
  Result := False;
  AShapeList := AShapeObject.GisOwner;
  if AShapeList.ShapeType in LineShapes then  // means the shape is an arc or polygon
     begin
       GraForm := TGraphicStylesOnlyForm.Create(self);
       try
         ViewBoxPositionForm(fSaveX, fSaveY, TForm(GraForm));
         GraForm.GraphicStyles := AShapeObject.GraphicStyles;
         GraForm.ShapeListDisplayName := AShapelist.DisplayName;
         if GraForm.ShowModal = mrOK then
            begin
              AShapeObject.GraphicStyles := GraForm.GraphicStyles;
              AShapelist.DisplayName := GraForm.ShapeListDisplayName;
              AShapeList.Modified := true;
              Invalidate;
              Result := True;
            end;
       finally
         GraForm.Free;
       end;
     end
   else
     begin
       PointForm := TPointTypeOnlyForm.Create(self);
       try
         PointForm.ShapeListDisplayName := AShapelist.DisplayName;
         ViewBoxPositionForm(fSaveX, fSaveY, TForm(PointForm));
         PointForm.GraphicStyles := AShapeObject.GraphicStyles;
         PointForm.ShapeListDisplayName := AShapelist.DisplayName;
         if PointForm.ShowModal = mrOK then
            begin
              AShapeObject.GraphicStyles := PointForm.GraphicStyles;
              AShapelist.DisplayName := PointForm.ShapeListDisplayName;
              AShapeList.Modified := true;
              Invalidate;
              Result := True;
            end;
       finally
         PointForm.Free;
       end;
     end;
end;

procedure TFrameSig.ToolButtonGridClick(Sender: TObject);
begin
  inherited;
  if not Assigned(GISLegend.SelectedShapes) then Exit;
  with TFormGrid.Create(self) do
  try
    GisDataGrid.DataFields := GISLegend.SelectedShapes.DataFields;
    if ShowModal= mrOk then
       if modified then
          GISLegend.SelectedShapes.Modified := Modified;
  finally
    free;
  end;
end;

procedure TFrameSig.GISImageShapeID(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
var
  AShapeList : TSVOShapeList;
  
begin
  inherited;
  if not Assigned(GISLegend.SelectedShapes) then Exit; // No shape selected
  AShapeList := GISLegend.SelectedShapes;
  ShowShapeInfo;
  GISImage.SelectedShape.GraphicStyles.Brush.Color := clred;
  GisImage.SelectedShape.Draw(GisImage.Canvas, GisImage.ScaleParams);
end;

procedure TFrameSig.ShowShapeInfo;
// Start Sub Procedure to add data to the memo

  procedure AddData(ShapeIndex: Integer; AShapeList: TSVOShapeList);
  var
    j : Integer;
    AField : String;
    attr : TAttribute;

  begin
    AShapeList.DataFields.RecordNum := ShapeIndex;
    for j := 0 to AShapeList.DataFields.Count - 1 do
    begin
      AField := AShapeList.DataFields.FieldNames[j];
      try
        attr := ShapeInfo.AttributeByName(afield);
        if attr <> nil then
           Attr.AsVariant :=AShapeList.DataFields.Items[j].Value;
      except
      end;
    end;
  end;

  procedure CopyData(ShapeIndex: Integer; AShapeList: TSVOShapeList);
  var
    j : Integer;
    AField : String;
    attr : TAttribute;

  begin
    AShapeList.DataFields.RecordNum := ShapeIndex;
    for j := 0 to AShapeList.DataFields.Count - 1 do
    begin
      AField := AShapeList.DataFields.FieldNames[j];
      try
        attr := ShapeInfo.AttributeByName(afield);
        if attr <> nil then
           AShapeList.DataFields.Items[j].Value := Attr.AsVariant;
      except
      end;
    end;
  end;

var
  i, ShapeIndex : Integer;
  AShapeList: TSVOShapeList;

begin
  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;
(*
  IF AShapeList.SelectedShapes.Count > 0 THEN
    BEGIN
      FOR i := 0 TO AShapeList.SelectedShapes.count - 1 DO BEGIN
        ShapeIndex := AShapeList.IndexOfShape(AShapeList.SelectedShapes[i]);
        AddData(ShapeIndex, AShapeList);
      END;
    END
  ELSE
    BEGIN
      ShapeIndex := AShapeList.IndexOfShape(GISImage.SelectedShape);
      AddData(ShapeIndex, AShapeList);
    END;
*)

  with TdlgShapeInfo.Create (self) do
  try
    setShapeInfo.CtnObject := Shapeinfo;
    setShapeInfo.Active := true;

    AShapeList := GisImage.SelectedShapeList;

    ShapeInfo.ClearAllContent;
    ShapesObject.BuildGisObject (ShapeInfo,AShapeList);

    ShapeIndex := AShapeList.IndexOfShape(GISImage.SelectedShape);
    AddData(ShapeIndex, AShapeList);

    if ShowModal = mrOk then
       begin
         CopyData(ShapeIndex, AShapeList);
         AShapeList.Modified := true;
         setShapeInfo.Active := false;
       end;
  finally
    free;
  end;
end;

procedure TFrameSig.ShowGisDataGrid (Data: TSVOGISObject; Item: TlegendItem);
var
  o : TCustCtnHecSigShape;
  TableTmp : TDataset;

begin
  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;
  if Data is TSVOShapeList then
     begin
       ShapesObject.BuildGisObject (ShapeInfo,Data as TSVOShapeList);
       GISDatagrid.Visible := true;
       GISDataGrid.DataFields := (Data as TSVOShapeList).DataFields;
     end
   else
     begin
       GISDatagrid.Datafields := nil;
       GISDatagrid.Visible := false;
     end;
end;

procedure TFrameSig.GISLegendSelectItem(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y, Index: Integer;
  Data: TSVOGISObject; Item: TlegendItem);

begin
  inherited;
  ShowGisDataGrid (Data,item);
end;

procedure TFrameSig.GISLegendKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = vk_delete then
     begin
       ShapeSupprimeClick(Sender);
     end;
end;

procedure TFrameSig.ShapeSupprimeClick(Sender: TObject);
begin
  inherited;
  if (ShapesObject = nil) or (ShapeInfo = nil) then exit;
  if Confirme ('Voulez-vous supprimer cette couche '+GisImage.SelectedShapeList.DisplayName+ '?') then
     begin
       ShapesObject.suppressShapeList(GisImage.SelectedShapeList);
       GisImage.RemoveShapeList(GisImage.SelectedShapeList);
     end;
end;

procedure TFrameSig.mnInformationsClick(Sender: TObject);
begin
  inherited;
  ShowShapeInfo;
end;

procedure TFrameSig.GISDataGridEditCell(Sender: TObject; ACol, ARow: Integer);
begin
  inherited;
  if GISLegend.SelectedShapes <> nil then
     GISLegend.SelectedShapes.Modified := true;
end;

procedure TFrameSig.BlinkShape1Click(Sender: TObject);
const
  BlinkCount = 3;
  BlinkRate = 200; // milliseconds between blinks
  BlinkThenPersist = False;

var
  ShapeIndex : Integer;
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;

begin
  inherited;
  CurrentRecord := GisDataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    ShapeIndex := AShapeList.IndexOfShape(AShape);
    AShapeList.BlinkShape(ShapeIndex, BlinkCount, BlinkRate, BlinkThenPersist);
  END;
end;

procedure TFrameSig.HighlightShape1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := GisDataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    AShapeList.PickShapeObject(AShape);
    IF Assigned(AShapeList.ImageCanvas) THEN
      AShapeList.ImageCanvas.Draw;
  END;
end;

procedure TFrameSig.UnhighlightShape1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := GisDataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    AShapeList.UnPickShapeObject(AShape);
    IF Assigned(AShapeList.ImageCanvas) THEN
      AShapeList.ImageCanvas.Draw;
  END;

end;

procedure TFrameSig.ZoomToSelection1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := GisDataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    IF AShapeList.ImageCanvas IS TSVOGisImage THEN
    BEGIN
      TSVOGisImage(AShapeList.ImageCanvas).ZoomTo(AShape.BoundaryBox);
      AShapeList.ImageCanvas.Draw;
    END;
  END;
end;

procedure TFrameSig.GISDataGridKeyPress(Sender: TObject; var Key: Char);
begin
  inherited;
  case (Char(Key)) of
    ^V : GisDatagrid.PasteCells;
    ^X : GisDatagrid.CutCells;
    ^C : GisDatagrid.CopyCells;
    ^A : GisDatagrid.CopyCells;
    ^Z : GisDatagrid.UndoCells;
  end;
  inherited KeyPress(Key);
end;

procedure TFrameSig.GISImageGeoReferenceImage(Sender: TObject;
  AnImage: TSVOImageLayer; var CancelImage: Boolean);
begin
  inherited;
//

end;

procedure TFrameSig.GISImageMouseMove(Sender: TObject; Shift: TShiftState; X,
  Y: Integer);
begin
  inherited;
  if csLButtonDown in ControlState then
    begin
      case GisImage.Mode of
        moDefault, moCross, moZoomIn, moIDShape :
          if GISLegend.SelectedShapes <> nil then
             GISLegend.SelectedShapes.Modified := true;

      end;
    end;
//  StatusBar.SimpleText := 'X : ' + FloatToStrF(GISImage.MouseXYPoint.X, ffFixed, 15, 5) + '  Y : ' + FloatToStrF(GISImage.MouseXYPoint.Y, ffFixed, 15, 5);
  StatusBar.Panels[0].Text := ' X : ' + FloatToStrF(GISImage.MouseXYPoint.X, ffFixed, 15, 5);
  StatusBar.Panels[1].Text := ' Y : ' + FloatToStrF(GISImage.MouseXYPoint.Y, ffFixed, 15, 5);
//  StatusBar.Panels[2].text := ' Distance : ' + FloatToStrF(GISImage.MouseXYPoint.Y, ffFixed, 15, 5);
end;

procedure TFrameSig.GISImagePick(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
begin
  inherited;
  if GISLegend.SelectedShapes <> nil then
     GISLegend.SelectedShapes.Modified := true;
end;

procedure TFrameSig.GISImageAddShapeList(Sender: TObject; AShapeList: TSVOShapeList);
begin
  inherited;
  AShapeList.Modified := true;
end;

procedure TFrameSig.mnShapeProprietesClick(Sender: TObject);
begin
  inherited;
//
end;


procedure TFrameSig.mndbProprietesClick(Sender: TObject);
begin
  inherited;
  with TdlgCtnObjectAttributes.Create(self) do
  try
    ChampSup.CtnObject := ShapeInfo;
    if showModal = mrOk then
       begin
       end;
  finally
    Free;
  end;
end;

procedure TframeSig.SetReadOnly(const Value: boolean);
begin
  fReadOnly := Value;
  EnableControls ([btnOpenGis,btnImporterImage,ToolButtonCloseGis,btnDelete,toolButtonGrid,toolButtonDefault,
                   btnDraw], not Value);
  ReadOnlyControls ([GISLegend,GISDatagrid], Value);
  EnableMenuItems ([mnCanvasColor,mnProprietes,mnShapeSupprime],not Value);
  GisImage.Mode := moDefault;
end;

procedure TframeSig.ToolButtonFilterClick(Sender: TObject);
var
  FormFilter : TFormFilter;

begin
  IF GISLegend.SelectedShapes = Nil THEN
    ShowMessage('Vous devez d''abord choisir une couche')
  ELSE
    begin
      FormFilter := TFormFilter.Create(Self);
      try
        FormFilter.ShapeList := GisLegend.SelectedShapes;
        FormFilter.ShowModal;
        GisImage.Draw;
      finally
        FormFilter.Free;
      end;
    end;
end;

procedure TframeSig.GISImageDistance(Sender: TObject; Button: TMouseButton;
  Shift: TShiftState; X, Y: Integer; var Handled: Boolean);
begin
(*
  fDebutDistanceX := X;
  fDebutDistanceY := Y;
*)
end;

end.
