unit ufrmDrawEnginePropEdit;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, JvPageList, JvNavigationPane, JvExControls, JvComponent, ImgList,
  ExtDlgs, ComCtrls, ToolWin, ExtCtrls, StdCtrls, AdvCombo, Lucombo,
  HistoryCombo, DrawComboBox, SCDrawingSurface, SCDrawingEditor,
  SCDrawingShapes, SCDrawingCommons;

type
  TfrmDrawEnginePropEdit = class(TFrame)
    ImageList1: TImageList;
    OpenPictureDialog1: TOpenPictureDialog;
    ColorDialog: TColorDialog;
    PCProprieteDrawEngine: TPageControl;
    TABProperty: TTabSheet;
    TABLayer: TTabSheet;
    ScrollBox1: TScrollBox;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton2: TToolButton;
    TreeView1: TTreeView;
    GroupBox1: TGroupBox;
    scframeedit1: THistoryComboBox;
    scframeedit2: THistoryComboBox;
    scframeedit3: THistoryComboBox;
    SCSpeedButton2: TButton;
    SCSpeedButton1: TButton;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    SCBrushStyleCombobox1: TFillStyleComboBox;
    SCPopupColors1: TColorComboBoxEx;
    SCPenStyleCombobox1: TLineStyleComboBox;
    SCIntSpinEdit1: TLineWidthComboBox;
    SCPopupColors2: TColorComboBoxEx;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure SCPopupColors1MoreButtonClick(Sender: TObject);
    procedure SCPopupColors1SelectedColorChange(Sender: TObject);
    procedure SCPopupColors2MoreButtonClick(Sender: TObject);
    procedure SCPopupColors2SelectedColorChange(Sender: TObject);
    procedure SCBrushStyleCombobox1SetStyle(Sender: TObject);
    procedure SCPenStyleCombobox1SetStyle(Sender: TObject);
    procedure SCPenModeCombobox1SetMode(Sender: TObject);
    procedure SCIntSpinEdit1Change(Sender: TObject);
    procedure SCSpeedButton1Click(Sender: TObject);
    procedure SCFrameEdit1Exit(Sender: TObject);
    procedure SCFrameEdit2Exit(Sender: TObject);
    procedure SCFrameEdit3Exit(Sender: TObject);
    procedure SCFrameEdit1KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SCFrameEdit2KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure SCFrameEdit3KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure FormDeactivate(Sender: TObject);
    procedure TreeView1Edited(Sender: TObject; Node: TTreeNode; var S: String);
    procedure ToolButton2Click(Sender: TObject);
    procedure ToolButton1Click(Sender: TObject);
    procedure SCSpeedButton2Click(Sender: TObject);
  private
    { Déclarations privées }
    FUpdating: Integer;
    FCAD: TSCDeEditor;
  public
    { Déclarations publiques }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;

    procedure SetCAD(CAD: TSCDeEditor);
    procedure UpdateProps;
    procedure UpdateLayers;
  end;

implementation

{$R *.dfm}
type
  TSCFakeShape = class(TSCDeShapeBase);

constructor TfrmDrawEnginePropEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
//  PropForm := Self;
end;

destructor TfrmDrawEnginePropEdit.Destroy;
begin
//  PropForm := nil;
  inherited Destroy;
end;

procedure TfrmDrawEnginePropEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  Action := caFree;
end;

procedure TfrmDrawEnginePropEdit.UpdateProps;
var
  Pm: TPenMode;
  I, Pw: Integer;
  Ps: TPenStyle;
  Bs: TBrushStyle;
  S: TSCFakeShape;
  Bc, Pc: TColor;
  N, T, C: String;
  PenFound, BrushFound,
  NameFound, CaptionFound,
  TextFound, PictureFound, HasPicture: Boolean;
begin
  Inc(FUpdating);
  try
    Bs := FCAD.DefaultBrush.Style;
    Bc := FCAD.DefaultBrush.Color;

    Ps := FCAD.DefaultPen.Style;
    Pm := FCAD.DefaultPen.Mode;
    Pc := FCAD.DefaultPen.Color;
    Pw := FCAD.DefaultPen.Width;

    T := '';
    N := '';
    C := '';

    PenFound := False;
    BrushFound := False;
    CaptionFound := False;
    NameFound := False;
    TextFound := False;
    PictureFound := False;
    HasPicture := False;

    for I := 0 to FCAD.SelectionCount-1 do
    begin
      S := TSCFakeShape(FCAD.Selections[I]);

      if (scssUsesPicture in S.ShapeStyle) then
      begin
        PictureFound := True;
        HasPicture := HasPicture or ((S.Picture.Graphic <> nil) and
          not S.Picture.Graphic.Empty);
      end;

      if scssUsesBrush in S.ShapeStyle then
      begin
        if not BrushFound then
        begin
          BrushFound := True;

          Bs := S.Brush.Style;
          Bc := S.Brush.Color;
        end else
        begin
          if Bs <> S.Brush.Style then Bs := bsSolid;
          if Bc <> S.Brush.Color then Bc := clNone;
        end;
      end;

      if scssUsesPen in S.ShapeStyle then
      begin
        if not PenFound then
        begin
          PenFound := True;

          Ps := S.Pen.Style;
          Pm := S.Pen.Mode;
          Pc := S.Pen.Color;
          Pw := S.Pen.Width;
        end else
        begin
          if Ps <> S.Pen.Style then Ps := psSolid;
          if Pm <> S.Pen.Mode then Pm := pmCopy;
          if Pc <> S.Pen.Color then Pc := clNone;
          if Pw <> S.Pen.Width then Pw := 0;
        end;
      end;

      if scssUsesCaption in S.ShapeStyle then
      begin
        if not CaptionFound then
        begin
          CaptionFound := True;
          C := S.Caption;
        end else
        if C <> S.Caption then
          C := '';
      end;

      if not TextFound then
      begin
        TextFound := True;
        T := S.Text;
      end else
      if T <> S.Text then
        T := '';

      if not NameFound then
      begin
        NameFound := True;
        N := S.Name;
      end else
      if N <> S.Name then
        N := '';
    end;

    SCFrameEdit1.Text := N;
    SCFrameEdit2.Text := T;
    SCFrameEdit3.Text := C;

    SCBrushStyleCombobox1.FillStyle := Bs;
    SCPopupColors1.ColorValue := Bc;

    SCPenStyleCombobox1.LineStyle := Ps;
//    SCPenModeCombobox1.SelectedMode := Pm;
    SCPopupColors2.ColorValue := Pc;
    SCIntSpinEdit1.LineWidth := Pw;

    SCSpeedButton1.Enabled := PictureFound;
    SCSpeedButton2.Enabled := HasPicture;
  finally
    Dec(FUpdating);
  end;
end;

procedure TfrmDrawEnginePropEdit.SCPopupColors1MoreButtonClick(Sender: TObject);
begin
  ColorDialog.Color := SCPopupColors1.ColorValue;
  if ColorDialog.Execute then
    SCPopupColors1.ColorValue := ColorDialog.Color;
end;

procedure TfrmDrawEnginePropEdit.SCPopupColors1SelectedColorChange(Sender: TObject);
var
  Bc: TColor;
  I: Integer;
  S: TSCFakeShape;
begin
  Bc := SCPopupColors1.ColorValue;
  SCBrushStyleCombobox1.Color := Bc;
  if fcad = nil then exit;
  
  if FUpdating = 0 then
  begin
    if FCAD.SelectionCount = 0 then
      FCAD.DefaultBrush.Color := Bc
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesBrush in S.ShapeStyle then
            S.Brush.Color := Bc;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCPopupColors2MoreButtonClick(Sender: TObject);
begin
  ColorDialog.Color := SCPopupColors2.ColorValue;
  if ColorDialog.Execute then
    SCPopupColors2.ColorValue := ColorDialog.Color;
end;

procedure TfrmDrawEnginePropEdit.SCPopupColors2SelectedColorChange(Sender: TObject);
var
  Pc: TColor;
  I: Integer;
  S: TSCFakeShape;
begin
  Pc := SCPopupColors2.ColorValue;
  SCPenStyleCombobox1.Color := Pc;
  if fcad = nil then exit;

  if FUpdating = 0 then
  begin
    if FCAD.SelectionCount = 0 then
      FCAD.DefaultPen.Color := Pc
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesPen in S.ShapeStyle then
            S.Pen.Color := Pc;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SetCAD(CAD: TSCDeEditor);
begin
  FCAD := CAD;
end;

procedure TfrmDrawEnginePropEdit.SCBrushStyleCombobox1SetStyle(Sender: TObject);
var
  I: Integer;
  S: TSCFakeShape;
  Bs: TBrushStyle;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    Bs := SCBrushStyleCombobox1.FillStyle;

    if FCAD.SelectionCount = 0 then
      FCAD.DefaultBrush.Style := Bs
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesBrush in S.ShapeStyle then
            S.Brush.Style := Bs;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCPenStyleCombobox1SetStyle(Sender: TObject);
var
  I: Integer;
  Ps: TPenStyle;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    Ps := SCPenStyleCombobox1.LineStyle;

    if FCAD.SelectionCount = 0 then
      FCAD.DefaultPen.Style := Ps
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesPen in S.ShapeStyle then
            S.Pen.Style := Ps;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCPenModeCombobox1SetMode(Sender: TObject);
var
  I: Integer;
  Pm: TPenMode;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    Pm := pmCopy;//SCPenModeCombobox1.SelectedMode;

    if FCAD.SelectionCount = 0 then
      FCAD.DefaultPen.Mode := Pm
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesPen in S.ShapeStyle then
            S.Pen.Mode := Pm;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCIntSpinEdit1Change(Sender: TObject);
var
  I, W: Integer;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    W := SCIntSpinEdit1.LineWidth;

    if FCAD.SelectionCount = 0 then
      FCAD.DefaultPen.Width := W
    else begin
      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesPen in S.ShapeStyle then
            S.Pen.Width := W;
        end;
      finally
        FCAD.EndUpdate;
      end;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCSpeedButton1Click(Sender: TObject);
var
  I: Integer;
  P: TPicture;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if (FUpdating = 0) and (FCAD.SelectionCount > 0) and OpenPictureDialog1.Execute then
  begin
    P := TPicture.Create;
    try
      P.LoadFromFile(OpenPictureDialog1.FileName);

      FCAD.BeginUpdate;
      try
        for I := FCAD.SelectionCount-1 downto 0 do
        begin
          S := TSCFakeShape(FCAD.Selections[I]);
          if scssUsesPicture in S.ShapeStyle then
            S.Picture.Assign(P);
        end;
      finally
        FCAD.EndUpdate;
      end;
    finally
      P.Free;
      UpdateProps;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit1Exit(Sender: TObject);
var
  I: Integer;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    FCAD.BeginUpdate;
    try
      for I := FCAD.SelectionCount-1 downto 0 do
      begin
        S := TSCFakeShape(FCAD.Selections[I]);
        S.Name := SCFrameEdit1.Text;
      end;
    finally
      FCAD.EndUpdate;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit2Exit(Sender: TObject);
var
  I: Integer;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    FCAD.BeginUpdate;
    try
      for I := FCAD.SelectionCount-1 downto 0 do
      begin
        S := TSCFakeShape(FCAD.Selections[I]);
        S.Text := SCFrameEdit2.Text;
      end;
    finally
      FCAD.EndUpdate;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit3Exit(Sender: TObject);
var
  I: Integer;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if FUpdating = 0 then
  begin
    FCAD.BeginUpdate;
    try
      for I := FCAD.SelectionCount-1 downto 0 do
      begin
        S := TSCFakeShape(FCAD.Selections[I]);
        if scssUsesCaption in S.ShapeStyle then
          S.Caption := SCFrameEdit3.Text;
      end;
    finally
      FCAD.EndUpdate;
    end;
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit1KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    SCFrameEdit1Exit(nil);
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit2KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    SCFrameEdit2Exit(nil);
  end;
end;

procedure TfrmDrawEnginePropEdit.SCFrameEdit3KeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    Key := 0;
    SCFrameEdit3Exit(nil);
  end;
end;

procedure TfrmDrawEnginePropEdit.FormDeactivate(Sender: TObject);
begin
(*
  if ActiveControl = SCFrameEdit1 then
    SCFrameEdit1Exit(nil)
  else
  if ActiveControl = SCFrameEdit2 then
    SCFrameEdit2Exit(nil)
  else
  if ActiveControl = SCFrameEdit3 then
    SCFrameEdit3Exit(nil);
*)
end;

procedure TfrmDrawEnginePropEdit.UpdateLayers;

  procedure AddNode(Parent: TTreeNode; C: TSCDeContainer);
  var
    S: String;
    I: Integer;
    Node: TTreeNode;
  begin
    for I := 0 to C.ItemCount-1 do
    begin
      S := C.Items[I].Name;
      if S = '' then
      begin
        S := C.Items[I].ClassName + IntToStr(I);
        if S[1] = 'T' then Delete(S, 1, 1);
      end;

      Node := TreeView1.Items.AddChild(Parent, S);
      Node.Data := C.Items[I];

      if C.Items[I] is TSCDeContainer then
        AddNode(Node, TSCDeContainer(C.Items[I]));

      Parent.Expand(False);
    end;
  end;

var
  S: String;
  I: Integer;
  Node: TTreeNode;
begin
  if fcad = nil then exit;
  TreeView1.Items.BeginUpdate;
  try
    TreeView1.Items.Clear;
    
    for I := 0 to FCAD.LayerCount-1 do
    begin
      S := FCAD.Layers[I].Name;
      if S = '' then S := 'Layer ' + IntToStr(I);

      Node := TreeView1.Items.Add(nil, S);
      Node.Data := FCAD.Layers[I];
      
      AddNode(Node, FCAD.Layers[I]);
    end;
  finally
    TreeView1.Items.EndUpdate;
  end;
end;

procedure TfrmDrawEnginePropEdit.TreeView1Edited(Sender: TObject; Node: TTreeNode;
  var S: String);
begin
  if Node.Data <> nil then
    TSCFakeShape(Node.Data).Name := S;
end;

procedure TfrmDrawEnginePropEdit.ToolButton2Click(Sender: TObject);
begin
  if (TreeView1.Selected <> nil) and
    (TreeView1.Selected.Data <> nil) then
    TObject(TreeView1.Selected.Data).Free;
end;

procedure TfrmDrawEnginePropEdit.ToolButton1Click(Sender: TObject);
begin
  FCAD.ActiveLayer := TSCDeLayer.Create(FCAD);
end;

procedure TfrmDrawEnginePropEdit.SCSpeedButton2Click(Sender: TObject);
var
  I: Integer;
  S: TSCFakeShape;
begin
  if fcad = nil then exit;
  if (FUpdating = 0) and (FCAD.SelectionCount > 0) then
  begin
    FCAD.BeginUpdate;
    try
      for I := FCAD.SelectionCount-1 downto 0 do
      begin
        S := TSCFakeShape(FCAD.Selections[I]);
        if scssUsesPicture in S.ShapeStyle then
          S.Picture.Assign(nil);
      end;
    finally
      FCAD.EndUpdate;
      UpdateProps;
    end;
  end;
end;

  
end.
