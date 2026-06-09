unit udlgGridUnit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, UADLGFORM, Menus, Grids, SVODataGrid, IniManager, ImgList,
  ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls,Datafields;

type
  TformGrid = class(TADlgForm)
    SVODataGrid: TSVODataGrid;
    PopupMenu: TPopupMenu;
    BlinkShape1: TMenuItem;
    HighlightShape1: TMenuItem;
    UnhighlightShape1: TMenuItem;
    ZoomToSelection1: TMenuItem;
    btnImporter: TToolButton;
    btnCouper: TToolButton;
    btnCopier: TToolButton;
    btnColler: TToolButton;
    btnExporter: TToolButton;
    btnClear: TToolButton;
    procedure BlinkShape1Click(Sender: TObject);
    procedure HighlightShape1Click(Sender: TObject);
    procedure UnhighlightShape1Click(Sender: TObject);
    procedure ZoomToSelection1Click(Sender: TObject);
    procedure btnCopierClick(Sender: TObject);
    procedure btnCollerClick(Sender: TObject);
    procedure btnExporterClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure SVODataGridRecordModified(Sender: TObject; OldDataRecord,
      NewDataRecord: TSVODataRecord);
    procedure SVODataGridEditCell(Sender: TObject; ACol, ARow: Integer);
  private
    { Déclarations privées }
    fModified : boolean;
  public
    { Déclarations publiques }
//    AGisImage : TSVOGisImage;
    property Modified : boolean read fmodified;
  end;


implementation

{$R *.dfm}

uses
  GisImage,GisShape;

procedure TformGrid.BlinkShape1Click(Sender: TObject);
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
  CurrentRecord := SVODataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    ShapeIndex := AShapeList.IndexOfShape(AShape);
    AShapeList.BlinkShape(ShapeIndex, BlinkCount, BlinkRate, BlinkThenPersist);
  END;
end;

procedure TformGrid.HighlightShape1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := SVODataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    AShapeList.PickShapeObject(AShape);
    IF Assigned(AShapeList.ImageCanvas) THEN
      AShapeList.ImageCanvas.Draw;
  END;
end;

procedure TformGrid.UnhighlightShape1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := SVODataGrid.CurrentRecord;
  IF Assigned(CurrentRecord.Shape) THEN
  BEGIN
    AShape := (CurrentRecord.Shape AS TSVOShapeObject);
    AShapeList := AShape.GisOwner As TSVOShapeList;
    AShapeList.UnPickShapeObject(AShape);
    IF Assigned(AShapeList.ImageCanvas) THEN
      AShapeList.ImageCanvas.Draw;
  END;

end;

procedure TformGrid.ZoomToSelection1Click(Sender: TObject);
var
  CurrentRecord : TSVODataRecord; // in DataFields.pas unit
  AShape : TSVOShapeObject;
  AShapeList : TSVOShapeList;
begin
  inherited;
  CurrentRecord := SVODataGrid.CurrentRecord;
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

procedure TformGrid.btnCopierClick(Sender: TObject);
begin
  inherited;
  SVODataGrid.CopyCells;
end;

procedure TformGrid.btnCollerClick(Sender: TObject);
begin
  inherited;
  SVODataGrid.PasteCells;
  fModified := true;
end;

procedure TformGrid.btnExporterClick(Sender: TObject);
begin
  inherited;
  SVODataGrid.SaveAsTextFile('');
end;

procedure TformGrid.btnClearClick(Sender: TObject);
begin
  inherited;
  SVODataGrid.ClearDataGrid;
end;

procedure TformGrid.SVODataGridRecordModified(Sender: TObject;
  OldDataRecord, NewDataRecord: TSVODataRecord);
begin
  inherited;
  fModified := true;
end;

procedure TformGrid.SVODataGridEditCell(Sender: TObject; ACol,
  ARow: Integer);
begin
  inherited;
  fModified := true;
end;

end.
