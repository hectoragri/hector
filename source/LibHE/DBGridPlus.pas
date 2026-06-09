{ 03/05/2018 18:01:24 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 19:44:42 (GMT+2:00) > [herve.escriou] checked in   }
{.$include DbGridControlPlus.pas}
{.$include DbGridPlusIEMOVE.pas}
{$INCLUDE Directives.pas}
unit dbGridPlus;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DbGrids,DB, StdCtrls, Mask, ExtCtrls, DBCtrls,JvDBDateTimePicker,
  DbDateTime,
  JvDBControls,
  JvBaseEdits,
  jvDbGrid,
  JvToolEdit,
//  JvDBSpinEdit,
  JvDBColorButton,DBCtnFilenameEdit;

type
  TNotifyEditEvent =  procedure (Sender: TObject; FieldName: string) of object;
  TSelection = record
    StartPos, EndPos: Integer;
  end;
  TCalcCellColorsEvent =
     procedure (Sender: TObject; Field: TField; State: TGridDrawState;
		Highlight: boolean; AFont: TFont; ABrush: TBrush) of object;
  TNotifyBeforePastEvent =  procedure (Sender: TObject; var aDoPast : boolean) of object;

{$ifdef nojvcl}
  TDBControlGrid = class(TDBGrid)
{$else}
  TDBControlGrid = class(TJvDBGrid)
{$endif}
  private
    FDBControlOldValue : string;
    FIEditorsCreate : boolean;
    FAutoCreateControls : boolean;
    FOnCloseup : TNotifyEditEvent;
    FdgEditing : boolean;
    FFixedCols: integer;
    FColorLow, FColorHigh, FColorIns : TColor;
    FTwoColorGrid : Boolean;
    OldColor : TColor;
    RecNOld,RecNCur : LongInt;
    FirstColor : Boolean;
    FOnCalcCellColors: TCalcCellColorsEvent;
    FColorLeaveLabel: TColor; //Color when cursor is off label
    FColorEnterLabel: TColor;  //Color when curosr is over label
    FUseHistoryCombobox : boolean;
    fEnterMoveKey : boolean;
    fOnBeforePast : TNotifyBeforePastEvent;
{$ifdef nojvcl}
    FClearSelection: Boolean;
    FMultiSelect: Boolean;
    FSelectColumnsDialogStrings: TJvSelectDialogColumnStrings;
{$endif}
    procedure SetColorLeaveLabel(aVal: TColor);
    procedure CBNCloseUp(var Message: TMessage); message CBN_CLOSEUP;
    procedure SetTwoColor(Value : Boolean);
    procedure SetColorH(Value : TColor);
    procedure SetColorL(Value : TColor);
    procedure SetColorI(Value : TColor);
    procedure InplaceEditorsCreate;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure CMExit(var Message: TMessage); message CM_EXIT;
    procedure CMControlListChange(var Message: TCMControlListChange); message CM_CONTROLLISTCHANGE;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
    procedure WMHScroll(var Message: TWMHScroll); message WM_HSCROLL;
    procedure SetAutoCreateControls (value : boolean);
    procedure DoClearSelection;
    function GetCells(ACol, ARow: Integer): string;
    procedure SetCells(ACol, ARow: Integer; const Value: string);
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure DoCalcCellColors(Field: TField; State: TGridDrawState; highlight: boolean; AFont: TFont; ABrush: TBrush); virtual;
    procedure RestoreOldValue;
    procedure StoreOldValue;
    procedure setColumnReadOnly(aColumnName : string; value :boolean);
    procedure setColumnVisible(aColumnName : string; value :boolean);
{$ifdef nojvcl}
    procedure SetMultiSelect(Value: Boolean);
    procedure SetSelectColumnsDialogStrings(const Value: TJvSelectDialogColumnStrings);
{$endif}
    function getControls : TJvDBGridControls;
    procedure SetControls (value : TJvDBGridControls);
  protected
    FInitialiseDone : Boolean;
    IEList : TList;
    CurrentIE : TWinControl;
    InCanEditShow : Boolean;
    IENoFocus : Boolean;
    procedure SetReadOnly(Value: Boolean); virtual;
    function GetReadOnly: Boolean;
    procedure InvalidateRect(ARect: TGridRect);
    function  SelectedFieldName(AField : TField) : string;
    function  InplaceEditByField(AField : TField) : TWInControl;
    function  InplaceEditByFieldName(AFieldName : string) : TWInControl;
    function  GetInplaceEditor(AField : TField) : TWinControl;
    procedure UpdateDataLinks(Control: TControl; Inserting: Boolean);
    function  GridCanFocus : Boolean;
    procedure Loaded; override;
    procedure UpdateLinkInplaceEdit;
    procedure IEHide;
    function  IEHandle(Sender : TObject): HWnd;
    function  IEFocused(Sender : TObject): Boolean;
    procedure IEDeselect(Sender : TObject);
    procedure IESelectAll(Sender : TObject);
    function  IEGetSelection(Sender : TObject): TSelection;
    function  IEGetTextLen(Sender : TObject) : LongInt;
    procedure IEKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState); virtual;
    procedure IEKeyPress(Sender : TObject; var Key: Char); virtual;
    procedure IEExit(Sender : TObject);
    procedure IEMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    function  InternalMoveIE : Boolean;
    function  CanEditShow: Boolean; override;
    function  CanEditModify: Boolean; override;
    procedure ColExit; override;
    procedure LayoutChanged; override;
    procedure Scroll(Distance: Integer); override;
    procedure TopLeftChanged; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    function  AcquireFocus: Boolean;
    procedure KeyPress(var Key: Char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure LinkInplaceEdit(AControl: TControl);
    procedure DrawColumnCell(const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState); override;
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
    Function CellColor(ACol, ARow: integer): TColor; virtual;
    procedure DoOnColExit(sender : TObject; const fieldName : string);
    procedure DoOnColEnter(sender : TObject; const fieldName : string);
    procedure DoFillIdUnit(sender : TObject; const fieldName : string);
    procedure LinkActive(Value: Boolean); override;
    procedure DoBeforePast (var aDoPast : boolean);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    Procedure RefreshInplaceEditors;
    procedure InplaceEditorsDestroy;
    procedure Post;
    function State : TDataSetState;
    property Cells[ACol, ARow: Integer]: string read GetCells write SetCells;
    procedure CMMouseEnter(var Msg: TMessage); message CM_MOUSEENTER; //Detect Mouse
    procedure CMMouseLeave(var Msg: TMessage); message CM_MOUSELEAVE; //Detect Mouse
    procedure SetFocus; override;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    function _GetDisplayValue(Column: TColumn) : string;
    property InitialiseDone : boolean read fInitialiseDone write fInitialiseDone;
    procedure EndEdit;
    property ColumnReadOnly [aColumnName : string]: Boolean write setColumnReadOnly;
    property ColumnVisible [aColumnName : string] : boolean write setColumnVisible;
    procedure SelectAll;
    procedure UnselectAll;
    procedure BeginUpdate;
    procedure endUpdate;
  published
    property AutoCreateControls : boolean read FAutoCreateControls write SetAutoCreateControls;
    property UseHistoryCombobox : boolean read FUseHistoryCombobox write FUseHistoryCombobox;
    property ColorL : TColor read FColorLow write SetColorL;
    property ColorH : TColor read FColorHigh write SetColorH;
    property ColorI : TColor read FColorIns write SetColorI;
    property TwoColor : Boolean read FTwoColorGrid write SetTwoColor;
    property ColorLeave: TColor read FColorLeaveLabel write SetColorLeaveLabel;
    property ColorEnter: TColor read FColorEnterLabel write FColorEnterLabel;
    property OnCalcCellColors: TCalcCellColorsEvent read FOnCalcCellColors write FOnCalcCellColors;
    property OnCloseUp : TNotifyEditEvent read FOnCloseup write FOnCloseUp;
    property EnterMovekey : boolean read fEnterMoveKey write fEnterMoveKey;
    property OnBeforePast: TNotifyBeforePastEvent read FOnBeforePast write FOnBeforePast;
    property OnResize;
{$ifdef nojvcl}
    property ClearSelection: Boolean read FClearSelection write FClearSelection default True;
    property MultiSelect: Boolean read FMultiSelect write SetMultiSelect default False;
    property SelectColumnsDialogStrings: TJvSelectDialogColumnStrings
      read FSelectColumnsDialogStrings write SetSelectColumnsDialogStrings;
    { EditControls: list of controls used to edit data }
//    property EditControls: TJvDBGridControls read getControls write SetControls;
{$endif}
  end;


implementation

uses
  Variants,TypInfo,ClipBrd,ComCtrls,Hectn,IDDictios,CtnConsts,Dictios,
  Constantes,DictiosCtrls,
  CtnDBCtrls,ControlTools,
  CtnSystools,
  SynEdit, SynDBEdit, SynHighlighterHtml, SynEditHighlighter, SynHighlighterXML,
  CtnDbRadioGroup,HistoryCombo,DrawComboBox,
  UdlgChoixDictio,
  Vcl.Imaging.jpeg;

var
  DrawBitmap: TBitmap;

type
  TPublicWinControl = class(TWinControl)
  public
    property OnKeyDown;
    property OnKeyPress;
    property OnExit;
    property OnMouseDown;
  end;

  TPublicComboBox = class(TCustomComboBox)
  public
    property EditHandle;
  end;


{-----------------------------------------------------------------------}
{------- Utilitaires ---------------------------------------------------}
{-----------------------------------------------------------------------}
function Min(A, B : Integer) : Integer;
// Renvoie la plus petite de deux valeurs entières.
begin
  Result := B;
  if A < B then
    Result := A;
end;

function Max(A, B : Integer) : Integer;
// Renvoie la plus grande de deux valeurs entières.
begin
  Result := B;
  if A > B then
    Result := A;
end;

procedure WriteText(ACanvas: TCanvas; ARect: TRect; DX, DY: Integer;
  const Text: string; Alignment: TAlignment; ARightToLeft: Boolean);
const
  AlignFlags : array [TAlignment] of Integer =
    ( DT_LEFT or DT_WORDBREAK or DT_EXPANDTABS or DT_NOPREFIX,
      DT_RIGHT or DT_WORDBREAK or DT_EXPANDTABS or DT_NOPREFIX,
      DT_CENTER or DT_WORDBREAK or DT_EXPANDTABS or DT_NOPREFIX );
  RTL: array [Boolean] of Integer = (0, DT_RTLREADING);
var
  B, R: TRect;
  Hold, Left: Integer;
  I: TColorRef;
begin
  I := ColorToRGB(ACanvas.Brush.Color);
  if GetNearestColor(ACanvas.Handle, I) = I then
  begin                       { Use ExtTextOut for solid colors }
    { In BiDi, because we changed the window origin, the text that does not
      change alignment, actually gets its alignment changed. }
    if (ACanvas.CanvasOrientation = coRightToLeft) and (not ARightToLeft) then
      ChangeBiDiModeAlignment(Alignment);
    case Alignment of
      taLeftJustify:
        Left := ARect.Left + DX;
      taRightJustify:
        Left := ARect.Right - ACanvas.TextWidth(Text) - 3;
    else { taCenter }
      Left := ARect.Left + (ARect.Right - ARect.Left) shr 1
        - (ACanvas.TextWidth(Text) shr 1);
    end;
    ACanvas.TextRect(ARect, Left, ARect.Top + DY, Text);
  end
  else begin                  { Use FillRect and Drawtext for dithered colors }
    DrawBitmap.Canvas.Lock;
    try
      with DrawBitmap, ARect do { Use offscreen bitmap to eliminate flicker and }
      begin                     { brush origin tics in painting / scrolling.    }
        Width := Max(Width, Right - Left);
        Height := Max(Height, Bottom - Top);
        R := Rect(DX, DY, Right - Left - 1, Bottom - Top - 1);
        B := Rect(0, 0, Right - Left, Bottom - Top);
      end;
      with DrawBitmap.Canvas do
      begin
        Font := ACanvas.Font;
        Font.Color := ACanvas.Font.Color;
        Brush := ACanvas.Brush;
        Brush.Style := bsSolid;
        FillRect(B);
        SetBkMode(Handle, TRANSPARENT);
        if (ACanvas.CanvasOrientation = coRightToLeft) then
          ChangeBiDiModeAlignment(Alignment);
        DrawText(Handle, PChar(Text), Length(Text), R,
          AlignFlags[Alignment] or RTL[ARightToLeft]);
      end;
      if (ACanvas.CanvasOrientation = coRightToLeft) then  
      begin
        Hold := ARect.Left;
        ARect.Left := ARect.Right;
        ARect.Right := Hold;
      end;
      ACanvas.CopyRect(ARect, DrawBitmap.Canvas, B);
    finally
      DrawBitmap.Canvas.Unlock;
    end;
  end;
end;

{-----------------------------------------------------------------------}
{------- TDBControlGrid ----------------------------------------------}
{-----------------------------------------------------------------------}
constructor TDBControlGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDgEditing := dgEditing in Options;
//  Options := Options +[dgRowSelect]-[dgMultiSelect];

  { Accepter de dropper des composants en conception sur la grille }
  AutoCreateControls := true;
  DefaultDrawing := false;

  ClearSelection := false;
  MultiSelect := true;

  { Liste des DBcontrols de la grille }
  IEList := TList.Create;
  FColorLow:= clWindow;
  FColorIns:= clWindow;
  FColorHigh := clBtnFace;
  FTwoColorGrid := False;
  Cursor := crHandPoint; //Set default cursor to pointing hand
  FUseHistoryCombobox := true;
  fEnterMoveKey := true;
{$ifndef ver185}
  DrawingStyle := gdsGradient;
{$endif}
{$ifdef nojvcl}
  FSelectColumnsDialogStrings := TJvSelectDialogColumnStrings.Create;
{$endif}
end;


destructor TDBControlGrid.Destroy;
begin
  try
    IEList.Free;
  except
  end;
{$ifdef nojvcl}
  FSelectColumnsDialogStrings.Free;
{$endif}
  inherited Destroy;
end;

function TDBControlGrid.getControls : TJvDBGridControls;
begin
  Result :=nil;
end;

procedure TDBControlGrid.SetControls (value : TJvDBGridControls);
begin
end;

{$ifdef nojvcl}
procedure TDBControlGrid.SetSelectColumnsDialogStrings(const Value: TJvSelectDialogColumnStrings);
begin
  // do nothing
end;
{$endif}

procedure TDBControlGrid.setColumnReadOnly(aColumnName : string; value :boolean);
var
  i : integer;
  ACol : TColumn;

begin
  BeginUpdate;
  try
    for i := 0 to Columns.Count -1 do
    begin
      ACol := Columns.Items[i];
      if acol <> nil then
         if SameText (ACol.FieldName,AColumnName) then
            begin
              if acol.Field <> nil then
                 acol.Field.ReadOnly := value;
              aCol.ReadOnly := value;
              Break;
            end;
    end;
  finally
    endUpdate;
  end;
end;

procedure TDBControlGrid.setColumnVisible(aColumnName : string; value :boolean);
var
  i : integer;
  ACol : TColumn;

begin
  BeginUpdate;
  try
    for i := 0 to Columns.Count -1 do
    begin
      ACol := Columns.Items[i];
      if acol <> nil then
         if SameText (ACol.FieldName,AColumnName) then
            begin
              if acol.Field <> nil then
                 acol.Field.Visible := value;
              aCol.Visible := value;
              Break;
            end;
    end;
  finally
    endUpdate;
  end;
end;

{$ifdef nojvcl}
procedure TDBControlGrid.SetMultiSelect(Value: Boolean);
begin
  if FMultiSelect <> Value then
  begin
    FMultiSelect := Value;
    if not Value then
      SelectedRows.Clear;
  end;
end;
{$endif}

procedure TDBControlGrid.SelectAll;
var
  LBookmark: TBookmark;
begin
  if MultiSelect and DataLink.Active then
  begin
    with DataLink.DataSet do
    begin
      if Bof and Eof then
        Exit;
      DisableControls;
      try
        LBookmark := GetBookmark;
        try
          First;
          while not Eof do
          begin
            SelectedRows.CurrentRowSelected := True;
            Next;
          end;
        finally
          try
            GotoBookmark(LBookmark);
          except
          end;
          FreeBookmark(LBookmark);
        end;
      finally
        EnableControls;
      end;
    end;
  end;
end;

procedure TDBControlGrid.UnselectAll;
begin
  if MultiSelect then
  begin
    SelectedRows.Clear;
  end;
end;

procedure TDBControlGrid.BeginUpdate;
begin
  BeginLayout;
end;

procedure TDBControlGrid.EndUpdate;
begin
  EndLayout;
end;

procedure TDBControlGrid.UpdateDataLinks(Control: TControl; Inserting: Boolean);
var
  aDataLink: TDataLink;

begin
  // Les DataControls doivent implémenter une réponse au message CM_GETDATALINK
  aDataLink := TDataLink(Control.Perform(CM_GETDATALINK, 0, 0));
  if aDataLink <> nil then
     begin
       aDataLink.DataSourceFixed := False;
       aDataLink.DataSource := DataSource;
       aDataLink.DataSourceFixed := True;
     end;
end;

procedure TDBControlGrid.CMControlListChange(var Message: TCMControlListChange);
begin
  inherited;

  if (csDesigning in ComponentState) and FInitialiseDone then
  begin
    with Message do
      if Inserting then
      begin
        UpdateDataLinks(Control,inserting);
        // On peut aussi faire de la façon suivante :
//      SetDataSourceProperty (Control, DataSource);
        // Il y a peut-être plus de chances qu'un DBControl appelle sa propriété 'DataSource'
        // plutôt qu'il réponde au message CM_GETDATALINK (apparu en Delphi 2)
      end;
  end;
end;

procedure TDBControlGrid.Loaded;
// Après le chargement des propriétés persistantes
begin
  inherited Loaded;
//  DefaultRowHeight := DefaultRowHeight+3;
  FInitialiseDone := True;
end;

procedure TDBControlGrid.LayoutChanged;
begin
  inherited LayoutChanged;
  if CurrentIE <> nil then
    InternalMoveIE;
  if AutoCreateControls then exit;
  if (Parent <> nil) and
     (Parent.ComponentState = []) then
    UpdateLinkInplaceEdit;
end;

procedure TDBControlGrid.UpdateLinkInplaceEdit;
var
  i : Integer;
  c : TControl;

begin
  if (csDesigning in ComponentState) then Exit;
  if ControlCount = 0 then exit;
  i := 0;
  repeat
    c := Controls[i];
    if GetDataFieldProperty(C) <> '' then
       begin
         LinkInplaceEdit(C);
         C.Visible := false;
         C.Parent := Application.MainForm;
       end
     else
       inc(i);
  until ((ControlCount = 0) or (i>=ControlCount));

  { Parcourir la liste des controles de la grille
   (cad les controles dont la grille est le parent),
   et ajouter les DBControls adequats dans la liste. }
(*
  for i := ControlCount -1 downto 0 do
    { Rechercher le nom du champ du DBcontrol. S'il est non vide,
      on considère que le DBcontrol est à prendre en compte.
      On pourrait faire aussi :
      -  Test du DataSource par le message CM_GETDATALINK }
    if GetDataFieldProperty(Controls[i]) <> '' then
       begin
         LinkInplaceEdit (TWinControl(Controls[i]));
      // On initialise le controle à non visible
         Controls[i].Visible := false;
      { On le change de parent :
        - il ne sera pas repris en compte par un UpdateLinkInplaceEdit ultérieur
        - si on le laisse avec la grille comme parent, la mise à jour des données
          ne se fait pas correctement entre le DBcontrol et la grille. }
         Controls[i].Parent := Parent;
       end;
*)
end;

procedure TDBControlGrid.LinkInplaceEdit(AControl: TControl);
begin
  { Ajouter le DBControl dans la liste }
  IEList.Add(AControl);
  { Hooker les évènements OnKeyDown, OnKeyPress et OnExit du DBControl.
    Pas de précautions car ces évènements n'ont pas de raison d'être instanciés
    pour un InplaceEditeur (Il faut le faire au niveau de la grille).}

  TPublicWinControl(AControl).OnKeyDown := IEKeyDown;
  TPublicWinControl(AControl).OnKeyPress := IEKeyPress;
  TPublicWinControl(AControl).OnExit := IEExit;
  TPublicWinControl(AControl).OnMouseDown := IEMouseDown;
end;

function TDBControlGrid.SelectedFieldName (AField : TField) : string;

  function GetFirstField(const AFields : string) : string;
  var iPos : Integer;
  begin
    iPos := Pos(';', AFields);
    if iPos > 0 then
      Result := Copy(AFields, 1, iPos-1)
    else
      Result := AFields;
  end;

begin
  Result := '' ;

  { Rechercher le champ qui doit être géré par le DB éditeur}
  if AField <> nil then
    { Si le champ est un LookUp, on cherche sur son champ Clé }
    if AField.FieldKind = fkLookup then
      Result := GetFirstField(AField.KeyFields)
    else
      Result := AField.FieldName;
end;

function TDBControlGrid.GetInplaceEditor(AField : TField) : TWinControl;
begin
  { Rechercher le DBControl qui doit gérer l'édition du champ AField.
    Ne le rend que si le controle est Enabled. }
  InplaceEditorsCreate;
  Result := InplaceEditByField(AField);
  if (Result <> nil) and not (Result.Enabled) then
     Result := nil;
end;

procedure TDBControlGrid.IEHide;
begin
  { Cacher l'inplace editeur }
  if InCanEditShow then Exit;

  if CurrentIE <> nil then
  // Il ne peut être que visible
     begin
       InCanEditShow := True;
       try
         if not (dgAlwaysShowEditor in Options) then
            HideEditor;
         { Remettre le WindowProc d'origine }
//HE 2003         SetWindowLong(IEHandle(CurrentIE), GWL_WNDPROC, LongInt(IEPrevProc));
         CurrentIE.Visible := False;
         if GridCanFocus then
            SetFocus;

         if CurrentIE is TDBHistoryCombobox then
            TDBHistoryCombobox (CurrentIE).DoExit;
       finally
         CurrentIE := nil;
         InCanEditShow := False;
       end;
     end;
end;

procedure TDBControlGrid.ColExit;
begin
  { Cacher l'éditeur en sortie de colonne }
  IEHide;
  inherited ColExit;
end;

procedure TDBControlGrid.Scroll(Distance: Integer);
begin
  { Cacher l'éditeur en sortie de ligne }
  if HandleAllocated then
    IEHide;

  inherited Scroll(Distance);
end;

procedure TDBControlGrid.TopLeftChanged;
// La cellule Haut/Gauche a changé
begin
  inherited TopLeftChanged;

  // Si un DB éditeur, le repositionner
  if EditorMode then
    InternalMoveIE;
end;

function TDBControlGrid.CanEditModify: Boolean;
begin
  { Rend True si la colonne est éditable }
  Result := False;
  if not ReadOnly and Datalink.Active and not Datalink.Readonly then
    with Columns[SelectedIndex] do
      if (not ReadOnly) and Assigned(Field) and Field.CanModify
        and (not Field.IsBlob or Assigned(Field.OnSetText) or (GetInplaceEditor(SelectedField)<> nil) ) then
      begin
        Datalink.Edit;
        Result := Datalink.Editing;
        if Result then Datalink.Modified;
      end;
end;

function TDBControlGrid.GridCanFocus : Boolean;
// L'éditeur peut-il recevoir le focus ?
var
  LF : TForm;

begin
  Result := CanFocus;
  if Result then
  begin
    LF := TForm(GetParentForm(Self));
    Result := (LF <> nil) and (LF.Visible) and (LF.Enabled);
  end;
end;

procedure TDBControlGrid.EndEdit;
begin
  IEHide;
end;
procedure TDBControlGrid.Post;
begin
  if Datasource = nil then exit;
  if Datasource.Dataset = nil then exit;
  if Datasource.Dataset.State in [dsEdit,dsInsert] then
     Datasource.Dataset.Post;
end;

function TDBControlGrid.State : TDataSetState;
begin
  Result := dsInactive;
  if Datasource = nil then exit;
  if Datasource.Dataset = nil then exit;
  Result := Datasource.Dataset.State;
end;

function TDBControlGrid.InternalMoveIE : Boolean;
// Affiche l'éditeur associé au champ courant et rend True.
// Rend False si la colonne n'est pas gérée par un DBControl.
{$include DbGridPlusIEMOVE.pas}
// Affiche l'éditeur associé au champ courant et rend True.
// Rend False si la colonne n'est pas gérée par un DBControl.


function TDBControlGrid.CanEditShow: Boolean;
begin
  { Appelée avant tout affichage de l'inplace éditeur pour savoir si la colonne
    peut afficher un éditeur.
    Si on gére l'affichage de l'éditeur par un DBControl alors on va rendre False
    pour que l'affichage standard d'InplaceEditor ne se fasse pas. }
  Result := False;
  if (csDesigning in ComponentState) or
     InCanEditShow or
     (not FInitialiseDone) then Exit;

  Result := inherited CanEditShow;

  if Result then
    Result := not InternalMoveIE;
end;

function TDBControlGrid.IEHandle(Sender : TObject) : HWnd;
// Récupere le Handle du DBControl
begin
  if Sender is TCustomComboBox then
    Result := TPublicComboBox(Sender).EditHandle
  else
  if Sender is TWinControl then
    Result := TWinControl(Sender).Handle
  else
    Result := 0;
end;

function  TDBControlGrid.IEFocused(Sender : TObject): Boolean;
// Indique si le DBControl a le focus
begin
  if Sender is TCustomComboBox then
    Result := (IEHandle(Sender) <> 0) and (GetFocus = IEHandle(Sender))
  else
  if Sender is TWinControl then
    Result := TWinControl(Sender).Focused
  else
    Result := False;
end;

procedure TDBControlGrid.IEExit (Sender : TObject);
// WMSetFocus et WMKillFocus posent problème quand le focus provient/va vers un DBControl :
// Sortie du DB éditeur, on le cache si nécessaire
begin
  if Sender is TWinControl then
    if not (dgAlwaysShowEditor in Options) and
       not (Screen.ActiveControl = Self) then
    begin
      InvalidateRect(Selection);
      DoOnColExit (Sender, GetDataFieldProperty(Sender));
      HideEditor;
      CurrentIE := nil;
      TWinControl(Sender).Visible := False;
      DoExit;
    end;
end;

procedure TDBControlGrid.SetReadOnly(Value: Boolean);
begin
  inherited ReadOnly := value;
  if Value then
     IEExit (CurrentIE);
end;

function TDBControlGrid.GetReadOnly: Boolean;
begin
  Result := inherited ReadOnly;
end;

procedure TDBControlGrid.IESelectAll(Sender : TObject);
// Select All dans le DBcontrol
begin
  if Sender is TCustomEdit then
     TCustomEdit(Sender).SelectAll
  else
  if Sender is TCustomMaskEdit then
     TCustomMaskEdit(Sender).SelectAll
  else
  if Sender is TDBHistoryComboBox then
     begin
//       TDBHistoryComboBox(Sender).SelectAll
       TDBHistoryComboBox(Sender).SelStart := 0;
       TDBHistoryComboBox(Sender).SelLength := Longint($FFFFFFFF);
       TDBHistoryComboBox(Sender).SelText := TDBHistoryComboBox(Sender).Text;
     end
   else
  if Sender is TCustomComboBox then
     TCustomComboBox(Sender).SelectAll;
end;

procedure TDBControlGrid.IEDeselect(Sender : TObject);
// DeSelect dans le DBcontrol
begin
  if (Sender is TWinControl) then
    SendMessage(TWinControl(Sender).Handle, EM_SETSEL, $7FFFFFFF, Longint($FFFFFFFF));
end;

function TDBControlGrid.IEGetTextLen(Sender : TObject) : LongInt;
// Longueur du texte dans le DBcontrol
begin
  Result := 0;
  if (Sender is TWinControl) then
    Result := SendMessage(TWinControl(Sender).Handle, WM_GETTEXTLENGTH, 0, 0);
end;

function TDBControlGrid.IEGetSelection(Sender : TObject): TSelection;
// Texte sélectionné dans le DBcontrol
begin
  Result.StartPos := 0;
  Result.EndPos := 0;
  if (Sender is TCustomEdit) then
    SendMessage(TCustomEdit(Sender).Handle, EM_GETSEL, Longint(@Result.StartPos), Longint(@Result.EndPos))
  else
    Result.EndPos := IEGetTextLen(Sender);
end;

procedure TDBControlGrid.IEKeyPress(Sender : TObject; var Key: Char);
{ Comportement du KeyPress du DBControl : Passer les touches appropriées à la grille.}
var
  Selection: TSelection;

begin
  if not (Sender is TWinControl) then Exit;
  try
    if Sender is TDBDicComboBox then
       begin
         if TDBDicComboBox (Sender).Field.Datatype = ftInteger then
            begin
              TDBDicComboBox (Sender).Field.ValidChars := [#0..#255];
              Key := UpCase (Key);

            end;
       end;
  except
  end;

  if (Key in [#32..#255]) and not CanEditAcceptKey(Key) then
     begin
       Key := #0;
       MessageBeep(0);
     end;

  case Key of
    #9, #27: Key := #0;
    #13:
    begin
      Selection := IEGetSelection(Sender);
      if (Selection.StartPos = 0) and (Selection.EndPos = IEGetTextLen(Sender)) then
        IEDeselect(Sender)
      else
        IESelectAll(Sender);
      Key := #0;
    end;
  end;
end;

procedure TDBControlGrid.IEMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  s,s2 : string;
  i,j : integer;

begin
  if (Sender is TDBHistoryComboBox)  then
     begin
       i := TDBHistoryComboBox(sender).SelStart;
       j := TDBHistoryComboBox(sender).SelLength;
       s := TDBHistoryComboBox(sender).SelText;

     end;
end;

procedure TDBControlGrid.IEKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState);
// Comportement du KeyDown du DBControl : Passer les touches appropriées
// à la grille.
var
  s,s2 : string;
  i,j : integer;

  procedure SendToParent;
  begin
    IEHide;
    KeyDown(Key, Shift);
    Key := 0;
  end;
  function ForwardMovement: Boolean;
  begin
    Result := dgAlwaysShowEditor in Options;
  end;

  function RightSide: Boolean;
  begin
    with IEGetSelection(Sender) do
      Result := ((StartPos = 0) or (EndPos = StartPos)) and
        (EndPos = IEGetTextLen(Sender));
  end;
  function LeftSide: Boolean;
  begin
    with IEGetSelection(Sender) do
      Result := (StartPos = 0) and ((EndPos = 0) or (EndPos = IEGetTextLen(Sender)));
  end;
  function Ctrl: Boolean;
  begin
    Result := ssCtrl in Shift;
  end;
  procedure ParentEvent;
  var GridKeyDown: TKeyEvent;
  begin
    GridKeyDown := OnKeyDown;
    if Assigned(GridKeyDown) then
       GridKeyDown(Self, Key, Shift);
  end;

begin
  if not (Sender is TWinControl) then Exit;

  case Key of
    VK_UP, VK_DOWN, VK_PRIOR, VK_NEXT: SendToParent;
    VK_ESCAPE:
      begin
        RestoreOldValue;
        IEHide;
        Key := 0;
      end;
    VK_INSERT:
      if Shift = [] then SendToParent
      else if (Shift = [ssShift]) and not CanEditModify then Key := 0;
    VK_LEFT:  if ForwardMovement and (Ctrl or LeftSide)  then SendToParent;
    VK_RIGHT: if ForwardMovement and (Ctrl or RightSide) then SendToParent;
    VK_HOME:  if ForwardMovement and (Ctrl or LeftSide)  then SendToParent;
    VK_END:   if ForwardMovement and (Ctrl or RightSide) then SendToParent;
    VK_F2:
      begin
        ParentEvent;
        IEDeselect(Sender);
        IEHide;
        if Datasource.Dataset.State = dsEdit then
;//           Datasource.Dataset.Post;
        Key := 0;
//          Exit;
      end;
    VK_TAB: if not (ssAlt in Shift) then
      SendToParent;
    VK_RETURN: if not (ssAlt in Shift) then
      begin
        if sender is TDBDicCombobox then
           doFillIdUnit(sender,TDBDicCombobox(sender).Field.FieldName);
        ParentEvent;
        IEDeselect(Sender);
        IEHide;
(*
        if sender is TDBDicCombobox then
          TDBDicCombobox(sender).FillIdUnite;
*)

        if Datasource.Dataset.State = dsEdit then
;//           Datasource.Dataset.Post;
        Key := 0;
      end;
    else
        if (Ctrl) and ((Key = ord('d')) or (Key = ord('D'))) then
          begin
           if Sender is TDBHistoryComboBox then
              begin
                i := TDBHistoryComboBox(sender).SelStart;
                j := TDBHistoryComboBox(sender).SelLength;
                s := TDBHistoryComboBox(sender).SelText;
                s := SelectionDictionnaire (TDBHistoryComboBox(sender),'','',diDicDictionnaireApplication,nil,',');
                if s <> '' then
                   begin
                     if j <> 0 then
                        begin
                          S2 := TDBHistoryComboBox(Sender).Text;
                          delete (s2,i+1,j);
                          Insert (S,S2,i+1);
                          TDBHistoryComboBox(Sender).Field.AsString := S2;
                        end
                      else
                        begin
                          S2 := TDBHistoryComboBox(Sender).Text;
                          Insert (S,S2,i+1);
                          TDBHistoryComboBox(Sender).Field.AsString := S2;
                        end;
                     TDBHistoryComboBox(sender).SelStart := i+length (s);
                   end;
              end;
           end
         else
       if (Ctrl) and ((Key = ord('f')) or (Key = ord('F'))) then
          begin
           if Sender is TDBHistoryComboBox then
              begin
                i := TDBHistoryComboBox(sender).SelStart;
                j := TDBHistoryComboBox(sender).SelLength;
                s := TDBHistoryComboBox(sender).SelText;
                s := SelectionDictionnaire (TDBHistoryComboBox(sender),'','',diDicDictionnaireApplication,nil,',');
                if s <> '' then
                   begin
                     if j <> 0 then
                        begin
                          S2 := TDBHistoryComboBox(Sender).Text;
                          delete (s2,i+1,j);
                          Insert (S,S2,i+1);
                          TDBHistoryComboBox(Sender).Field.AsString := S2;
                        end
                      else
                        begin
                          S2 := TDBHistoryComboBox(Sender).Text;
                          Insert (S,S2,i+1);
                          TDBHistoryComboBox(Sender).Field.AsString := S2;
                        end;
                     TDBHistoryComboBox(sender).SelStart := i+length (s);
                   end;
              end
            else
            if (Sender is TDBDicComboBox)  then
               begin
                 TDBDicComboBox(sender).Edit;
                 s := TDBDicComboBox(sender).ChercheItemLibelle;
                 if s <> '' then
                    TDBDicComboBox(sender).Text := s;
               end;
          end
        else
          if (Sender is TDBHistoryComboBox)  then
             begin
               // si selection
(*
               i := TDBHistoryComboBox(sender).SelStart;
               j := TDBHistoryComboBox(sender).SelLength;
               s := TDBHistoryComboBox(sender).SelText;
               if j <> 0 then
                  PostMessage(TDBHistoryComboBox(sender).Handle, WM_Clear, Key, 0);
*)
//               PostMessage(TDBHistoryComboBox(sender).Handle, WM_KEYDOWN, Key, 0);

             end;
  end;

  if (Key = VK_DELETE) and not CanEditModify then Key := 0;

  if Key <> 0 then
     begin
       ParentEvent;
     end;
end;

procedure TDBControlGrid.LinkActive(Value: Boolean);
begin
  if AutoCreateControls then
     InplaceEditorsDestroy;
  inherited LinkActive (value);
end;

procedure TDBControlGrid.InvalidateRect(ARect: TGridRect);
// Invalidate d'une sélection de cellules
var
  InvalidRect: TRect;

begin
  if not HandleAllocated then Exit;
  InvalidRect := BoxRect(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  Windows.InvalidateRect(Handle, @InvalidRect, False);
end;

function TDBControlGrid.AcquireFocus: Boolean;
// La function TCustomDBGrid.AcquireFocus n'étant pas correcte si on se trouve dans un DBControl,
// on la réimplémente à ce niveau,
// Comme elle n'est pas virtuelle, on la shunte au niveau inférieur en positionnant
// la variable FAcquireFocus (voir les appels dans MouseDown et WMVScroll).
begin
  Result := True;
  if FAcquireFocus and CanFocus and not (csDesigning in ComponentState) then
  begin
    // Empecher le DBControl de prendre le focus pendant ce temps
    InCanEditShow := True;
    try
      SetFocus;
      Result := Focused or
                ((InplaceEditor <> nil) and InplaceEditor.Focused);
    finally
      InCanEditShow := False;
    end;
  end;
end;

procedure TDBControlGrid.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
// Mouse down :
// Shunter AcquireFocus.
// Au niveau de TCustomGrid, mouse down cherche à obtenir le focus pour la grille.
// Il faut la lui laisser, on utilise IENoFocus qui indique au
// DBControl de temporairement ne pas prendre le focus.
var
  LAcquireFocus : Boolean;
  OldRow,oldCol : integer;
  Cell: TGridCoord;

begin
  if not AcquireFocus then Exit;
  OldRow := Row;
  OldCol := Col;
  Cell := MouseCoord(X, Y);
//  Col := Cell.X;
  if (Button = mbLeft) and
     ((
      (Cell.X = OldCol)and
      (Cell.Y = OldRow)) or
     (dgAlwaysShowEditor in Options)) then
     begin
       if FDgEditing then
//          Options := Options-[dgRowSelect]+[dgEditing];
          Options := Options+[dgEditing];
       LAcquireFocus := FAcquireFocus;
       try
         FAcquireFocus := False;
         IENoFocus := True;
         inherited MouseDown(Button, Shift, X, Y);
       finally
         FAcquireFocus := LAcquireFocus;
         IENoFocus := False;
       end;
//       ShowEditor;         { put grid in edit mode }
       CanEditShow;
       IESelectAll (CurrentIE);
     end
   else
     begin
//       Options := Options-[dgEditing]+[dgRowSelect];
       Options := Options-[dgEditing];
       InvalidateEditor;  { draw editor, if needed }
       LAcquireFocus := FAcquireFocus;
       try
         FAcquireFocus := False;
         IENoFocus := True;
         inherited MouseDown(Button, Shift, X, Y);
       finally
         FAcquireFocus := LAcquireFocus;
         IENoFocus := False;
       end;
     end;
end;

procedure TDBControlGrid.WMVScroll(var Message: TWMVScroll);
// WMVScroll :
// Shunter AcquireFocus
var
  LAcquireFocus : Boolean;
begin
  if HandleAllocated then
    IEHide;
  if not AcquireFocus then Exit;
  LAcquireFocus := FAcquireFocus;
  try
    FAcquireFocus := False;
    inherited;
  finally
    FAcquireFocus := LAcquireFocus;
  end;
end;

procedure TDBControlGrid.WMHScroll(var Message: TWMHScroll);
// WMHScroll :
// Shunter AcquireFocus
var
  LAcquireFocus : Boolean;
begin
  if HandleAllocated then
    IEHide;

  if not AcquireFocus then Exit;
  LAcquireFocus := FAcquireFocus;
  try
    FAcquireFocus := False;
    inherited;
  finally
    FAcquireFocus := LAcquireFocus;
  end;
end;


procedure TDBControlGrid.CMExit(var Message: TMessage);
begin
  // Si on va vers un éditeur de la grille, il ne faut pas effectuer le CancelOnExit
  if Screen.ActiveControl <> CurrentIE then
     begin
       IEHide;
       inherited;
     end;  
end;

procedure TDBControlGrid.WMSize(var Message: TWMSize);
// La grille change de taille, il faut repositionner le DBControl.
begin
  if EditorMode then
  begin
    HideEditor;
    IEHide;

    inherited;

    ShowEditor;
    InternalMoveIE;
  end
  else
    inherited;
end;

function TDBControlGrid._GetDisplayValue(Column: TColumn) : string;
var
  DisplayValue : string;
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;
  CtnM : TCustomCtnObject;
  Attr : TAttribute;
  InfoCtn : TFieldInfo;

begin
  DisplayValue := '';
  if not (csDesigning in ComponentState) then
     begin
       InplaceEditorsCreate;
       IE := InplaceEditByField (Column.Field);
       if IE is TDBDicComboBox then
          with IE as TDBDicComboBox do
          begin
            if StoreID then
               begin
//                 if DisplayValue <> '' then
                    begin
                      if Assigned (MasterDicBox) then
                         begin
                           DisplayValue := _GetTextFromID (Column.Field.AsInteger);
                           //Rafraichir le sous dictionnaire

                           if DisplayValue = libelleInconnu then
                              begin
                                IEPrev := MasterDicBox;
                                if Assigned (IEPrev) then
                                   begin
                                     IDMasterDic := 0;
                                     if IEPrev is TDBDicComboBox then
                                        begin
                                          try
                                            if StoreID then
                                               begin
                                               try
                                                 IDLibelle := TDBDicComboBox(IEPrev).Field.AsInteger;
                                                 IDMasterDic := GetIDSousDicFromID (IDLibelle);
                                               except
                                                 IDLibelle := 0;
                                                 IDMasterDic := 0;
                                               end;
                                               end
                                             else
                                               begin
                                               try
                                                 Libelle := TDBDicComboBox(IEPrev).Field.AsString;
                                                 IDMasterDic := GetIDSousDicFromLibelle (Libelle);
                                               except
                                                 Libelle := '';
                                                 IDMasterDic := 0;
                                               end;
                                               end;
                                          except
                                          end;
                                        end;
                                     IDDictionary := IDMasterDic;
                                   end;
                                try
                                  IDLibelle := Column.Field.AsInteger;
                                  DisplayValue := _GetTextFromID (IDLibelle);
//                                  Text := DisplayValue;
                                except
                                  DisplayValue := '##ERR';
                                end;
                              end;
                         end
                       else
                         try
                           IDLibelle := Column.Field.AsInteger;
                           DisplayValue := GetTextFromID (IDLibelle);
//                           Text := DisplayValue;
                         except
                           DisplayValue := '##ERR';
                         end;
                    end;
               end;
          end
        else
          DisplayValue := Column.Field.DisplayText;
     end;
  Result := DisplayValue;
end;


procedure TDBControlGrid.DrawColumnCell(const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  DisplayValue : string;
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;
  DoWriteText : boolean;
  DrawPict: TPicture;
  JpPict: TJPegImage;
  bs: TStream;
  CtnM : TCustomCtnObject;
  Attr : TAttribute;
  InfoCtn : TFieldInfo;
  Drawcolor : TColor;
  ARect: TRect;
  aField: TField;
  oldDic : integer;

const
  ColorWidth = 22;

begin
  aField := Column.Field;
  DisplayValue := '';
  DoWriteText := true;

  if Assigned(aField) then
     begin
       case aField.DataType of
         ftGraphic,ftblob:
           begin
             CtnM := GetCtnObjectFromDatasource (Datasource);
             if Assigned (CtnM) then
                begin
                  Attr := CtnM.GetCtnDatasetAttributesField (aField);
                  if Assigned (Attr) then
                     begin
                       InfoCtn := Attr.Owner.FieldInfoByName (aField.FieldName);
                       if InfoCtn.RealType = fldRJPEG then
                          begin
                            if Assigned(aField) and aField.IsBlob then
                               begin
                                 bs:= Datalink.DataSet.CreateBlobStream(tblobfield(aField),bmread);
                                 if Assigned (bs) then
                                 if bs.Size > 0 then
                                    begin
                                      try
                                        jppict := TJpegImage.Create;
                                        try
                                          Jppict.LoadFromStream (Bs);
                                          Canvas.StretchDraw( Rect, JpPict);
                                        finally
                                          JpPict.Free;
                                          Bs.Free;
                                        end;
                                      except
                                      end;
                                    end
                                  else
                                    begin
                                      Canvas.FillRect ( Rect);
                                      DisplayValue := aField.DisplayText;
                                    end;
                               end;
                          end;
                     end;
                end;
             exit;
           end;
(*
         ftGraphic:
           begin
             DrawPict := TPicture.Create;
             Try
              if Assigned(Column.Field) and Column.Field.IsBlob then
                 begin
                   DrawPict.Assign(Column.Field);
                 end;
              Canvas.StretchDraw( Rect, DrawPict.Graphic {(HiddenBitmap as TGraphic)});
             finally
               DrawPict.Free;
             end;
             exit;
           end;
*)
         ftInteger:
           begin
             CtnM := GetCtnObjectFromDatasource (Datasource);
             if Assigned (CtnM) then
                begin
                  Attr := CtnM.GetCtnDatasetAttributesField (aField);
                  if Assigned (Attr) then
                  begin
                  InfoCtn := Attr.Owner.FieldInfoByName (aField.FieldName);
                  if InfoCtn.RealType = fldRcolor then
                     begin
                       DrawColor := TColor(aField.AsInteger);
                       ARect := Rect;
                       Inc(ARect.Top, 2);
                       Inc(ARect.Left, 4);
                       Dec(ARect.Bottom, 2);
                       Canvas.FillRect(Rect);
                       IE := InplaceEditByField (aField);
(*
                       if IE is TJvDBColorButton then
                          begin
                            if TDBColorComboBoxEx(IE).ShowStyle = ssOnlyColor then  // Mostrar sólo color
                               Dec(ARect.Right, 4)
                             else                              // Mostrar color y texto
                               begin
                                 ARect.Right := ARect.Left + ColorWidth;
                                 Canvas.TextOut(ARect.Right + 8, ARect.Top, TDBColorComboBoxEx(IE).Items[TDBColorComboBoxEx(IE).IndexOfColor (DrawColor)]);
                               end;
*)
                            with Canvas do
                            begin
                              Brush.Color := DrawColor;
                              with ARect do
                                Rectangle(Left, Top, Right, Bottom);
                            end;
//                        end;
                     end
                   else
                     DisplayValue := aField.DisplayText;
                   end;
                end
              else
                DisplayValue := aField.DisplayText;
           end;
         ftDate,ftDateTime :
           begin
             if Column.Field.AsDateTime = 0.0 then
                DisplayValue := ''
              else
                DisplayValue := aField.DisplayText;
           end;
         ftMemo :
           begin
             DisplayValue := aField.AsString;
           end;
         else
           DisplayValue := aField.DisplayText;
       end;
     end;

  if not (csDesigning in ComponentState) then
     begin
       InplaceEditorsCreate;
       IE := InplaceEditByField (aField);
       if IE is TDBDicComboBox then
          with IE as TDBDicComboBox do
          begin
            if StoreID then
               begin
                 if DisplayValue <> '' then
                    begin
                      if Assigned (MasterDicBox) then
                         begin
                           DisplayValue := _GetTextFromID (aField.AsInteger);
                           //Rafraichir le sous dictionnaire

                           if DisplayValue = LibelleInconnu then
                              begin
                                IEPrev := MasterDicBox;
                                if Assigned (IEPrev) then
                                   begin
                                     IDMasterDic := 0;
                                     if IEPrev is TDBDicComboBox then
                                        begin
                                          try
                                            case TDBDicComboBox(IEPrev).Field.dataType of
                                               ftDate,ftDateTime :
                                                 begin
                                                   IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee], cLangage,0,yearToString(TDBDicComboBox(IEPrev).Field.AsDatetime),Dictionnaires.Databasename);
                                                   IDMasterDic := GetIDSousDicFromID (IDLibelle);
                                                 end
                                               else
                                                  if StoreID then
                                                     begin
                                                     try
                                                       IDLibelle := TDBDicComboBox(IEPrev).Field.AsInteger;
                                                       IDMasterDic := GetIDSousDicFromID (IDLibelle);
                                                     except
                                                       IDLibelle := 0;
                                                       IDMasterDic := 0;
                                                     end;
                                                     end
                                                   else
                                                     begin
                                                     try
                                                       Libelle := TDBDicComboBox(IEPrev).Field.AsString;
                                                       IDMasterDic := GetIDSousDicFromLibelle (Libelle);
                                                     except
                                                       Libelle := '';
                                                       IDMasterDic := 0;
                                                     end;
                                                     end;
                                            end;
                                          except
                                          end;
                                        end;
//                                     if DataLink.ActiveRecord=Self.Row then
// HE
                                        oldDic := IDDictionary;
                                        IDDictionary := IDMasterDic;
                                   end;

                                try
                                  case aField.dataType of
                                     ftDate,ftDateTime :
                                       begin
                                         IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee], clangage,0,yearToString(aField.AsDateTime),Dictionnaires.Databasename);
                                         DisplayValue := yearToString(aField.AsDateTime);
                                       end
                                     else
                                       begin
                                          IDLibelle := aField.AsInteger;
                                          DisplayValue := _GetTextFromID (IDLibelle);
                                       end;
                                  end;
                                except
                                  DisplayValue := '##ERR';
                                end;
                                IDDictionary := oldDic;
                              end;
                         end
                       else
                         try
                          case aField.dataType of
                             ftDate,ftDateTime :
                               begin
                                 IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee], cLangage,0,yearToString(aField.AsDateTime),Dictionnaires.Databasename);
                                 DisplayValue := yearToString(aField.AsDateTime);
                               end
                             else
                               begin
                                 IDLibelle := aField.AsInteger;
                                 DisplayValue := GetTextFromID (IDLibelle);
                               end;
                          end;
                         except
                           DisplayValue := '##ERR';
                         end;
                    end;
                 Column.Alignment := taLeftJustify;
               end;
          end
        else
       if IE is TDBCtnObjectCheckBox then
          begin
            WriteText(Canvas, Rect, 2, 2, '', Column.Alignment,
              UseRightToLeftAlignmentForField(aField, Column.Alignment));
            with TDBCtnObjectCheckBox (IE) do
            begin
              if not (CsDesigning in self.ComponentState) then
                 DoWriteText := false;
              Indicators.BkColor := FixedColor;
              Indicators.Draw(Canvas, Rect.Left,
                 ((Rect.Top + Rect.Bottom - Height+1) shr 1), word (Checked));
            end;
          end;
     end;

  if DoWriteText then
     WriteText(Canvas, Rect, 2, 2, DisplayValue, Column.Alignment,
              UseRightToLeftAlignmentForField(aField, Column.Alignment));


  inherited DrawColumnCell (Rect,Datacol,Column,State);
end;

procedure TDBControlGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var
  FrameOffs: Byte;

  function RowIsMultiSelected: Boolean;
  var
    Index: Integer;
  begin
    Result := (dgMultiSelect in Options) and Datalink.Active and
      SelectedRows.Find(Datalink.Datasource.Dataset.Bookmark, Index);
  end;

  procedure DrawTitleCell(ACol, ARow: Integer; Column: TColumn; var AState: TGridDrawState);
  const
    ScrollArrows: array [Boolean, Boolean] of Integer =
      ((DFCS_SCROLLRIGHT, DFCS_SCROLLLEFT), (DFCS_SCROLLLEFT, DFCS_SCROLLRIGHT));
  var
    MasterCol: TColumn;
    TitleRect, TextRect, ButtonRect: TRect;
    I: Integer;
    InBiDiMode: Boolean;
  begin
    TitleRect := CalcTitleRect(Column, ARow, MasterCol);

    if MasterCol = nil then
    begin
      Canvas.FillRect(ARect);
      Exit;
    end;

    Canvas.Font := MasterCol.Title.Font;
    Canvas.Brush.Color := MasterCol.Title.Color;
    if [dgRowLines, dgColLines] * Options = [dgRowLines, dgColLines] then
      InflateRect(TitleRect, -1, -1);
    TextRect := TitleRect;
    I := GetSystemMetrics(SM_CXHSCROLL);
    if ((TextRect.Right - TextRect.Left) > I) and MasterCol.Expandable then
    begin
      Dec(TextRect.Right, I);
      ButtonRect := TitleRect;
      ButtonRect.Left := TextRect.Right;
      I := SaveDC(Canvas.Handle);
      try
        Canvas.FillRect(ButtonRect);
        InflateRect(ButtonRect, -1, -1);
        IntersectClipRect(Canvas.Handle, ButtonRect.Left,
          ButtonRect.Top, ButtonRect.Right, ButtonRect.Bottom);
        InflateRect(ButtonRect, 1, 1);
        { DrawFrameControl doesn't draw properly when orienatation has changed.
          It draws as ExtTextOut does. }
        InBiDiMode := Canvas.CanvasOrientation = coRightToLeft;
        if InBiDiMode then { stretch the arrows box }
          Inc(ButtonRect.Right, GetSystemMetrics(SM_CXHSCROLL) + 4);
        DrawFrameControl(Canvas.Handle, ButtonRect, DFC_SCROLL,
          ScrollArrows[InBiDiMode, MasterCol.Expanded] or DFCS_FLAT);
      finally
        RestoreDC(Canvas.Handle, I);
      end;
    end;
    with MasterCol.Title do
      WriteText(Canvas, TextRect, FrameOffs, FrameOffs, Caption, Alignment,
        IsRightToLeft);
    if [dgRowLines, dgColLines] * Options = [dgRowLines, dgColLines] then
    begin
      InflateRect(TitleRect, 1, 1);
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_BOTTOMRIGHT);
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_TOPLEFT);
    end;
    AState := AState - [gdFixed];  // prevent box drawing later
  end;

var
  OldActive: Integer;
  Indicator: Integer;
  Highlight: Boolean;
  Value: string;
  DrawColumn: TColumn;
  MultiSelected: Boolean;
  ALeft: Integer;
  FTitleOffset : integer;
  FIndicatorOffset : integer;
  OldARow,OldACol : integer;
  OldARect : TRect;

begin
  OldARow := ARow;
  OldARect := ARect;
  OldACol := ACol;

  if csLoading in ComponentState then
  begin
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
    Exit;
  end;
  FTitleOffset := 0;
  if dgTitles in Options then
  begin
    FTitleOffset := 1;
  end;
  FIndicatorOffset := 0;
  if dgIndicator in Options then
    Inc(FIndicatorOffset);

  Dec(ARow, FTitleOffset);
  Dec(ACol, FIndicatorOffset);

  if (gdFixed in AState) and ([dgRowLines, dgColLines] * Options = [dgRowLines, dgColLines]) then
     begin
       InflateRect(ARect, -1, -1);
       FrameOffs := 1;
     end
   else
     FrameOffs := 2;

  if (gdFixed in AState) and (ACol < 0) then
  begin
    Canvas.Brush.Color := FixedColor;
    Canvas.FillRect(ARect);
    if Assigned(DataLink) and DataLink.Active  then
    begin
      MultiSelected := False;
      if ARow >= 0 then
      begin
        OldActive := DataLink.ActiveRecord;
        try
          Datalink.ActiveRecord := ARow;
          MultiSelected := RowIsMultiselected;
        finally
          Datalink.ActiveRecord := OldActive;
        end;
      end;
      if (ARow = DataLink.ActiveRecord) or MultiSelected then
      begin
        inherited DrawCell (OldACol, OldARow,OldARect,AState);
        exit;
(*
        Indicator := 0;
        if DataLink.DataSet <> nil then
          case DataLink.DataSet.State of
            dsEdit: Indicator := 1;
            dsInsert: Indicator := 2;
            dsBrowse:
              if MultiSelected then
                if (ARow <> Datalink.ActiveRecord) then
                  Indicator := 3
                else
                  Indicator := 4;  // multiselected and current row
          end;
        FIndicators.BkColor := FixedColor;
        ALeft := ARect.Right - FIndicators.Width - FrameOffs;
        if Canvas.CanvasOrientation = coRightToLeft then Inc(ALeft);
        FIndicators.Draw(Canvas, ALeft,
          (ARect.Top + ARect.Bottom - FIndicators.Height) shr 1, Indicator, True);
        if ARow = FDatalink.ActiveRecord then
          FSelRow := ARow + FTitleOffset;
*)
      end;
    end;
  end
  else
  with Canvas do
  begin
    DrawColumn := Columns[ACol];
    if not DrawColumn.Showing then Exit;
    if not (gdFixed in AState) then
    begin
      Font := DrawColumn.Font;
      Brush.Color := DrawColumn.Color;
    end;
    if (ARow < 0) then
      DrawTitleCell(ACol, ARow + FTitleOffset, DrawColumn, AState)
    else
    if (DataLink = nil) or not DataLink.Active then
       FillRect(ARect)
    else
    begin
      Value := '';
      OldActive := DataLink.ActiveRecord;
      try
        DataLink.ActiveRecord := ARow;
        if Assigned(DrawColumn.Field) then
          Value := DrawColumn.Field.DisplayText;
        Highlight := HighlightCell(ACol, ARow, Value, AState);
        if Highlight then
        begin
          Brush.Color := clHighlight;
          Font.Color := clHighlightText;
        end;
// HE
	DoCalcCellColors(GetColField(ACol), AState, Highlight, Font, Brush);

        if DefaultDrawing then
          WriteText(Canvas, ARect, 2, 2, Value, DrawColumn.Alignment,
            UseRightToLeftAlignmentForField(DrawColumn.Field, DrawColumn.Alignment));
        if Columns.State = csDefault then
          DrawDataCell(ARect, DrawColumn.Field, AState);
        DrawColumnCell(ARect, ACol, DrawColumn, AState);
      finally
        DataLink.ActiveRecord := OldActive;
      end;
      if DefaultDrawing and (gdSelected in AState)
        and ((dgAlwaysShowSelection in Options) or Focused)
        and not (csDesigning in ComponentState)
        and not (dgRowSelect in Options)
        and (UpdateLock = 0)
        and (ValidParentForm(Self).ActiveControl = Self) then
        Windows.DrawFocusRect(Handle, ARect);
    end;
  end;
  if (gdFixed in AState) and ([dgRowLines, dgColLines] * Options =
    [dgRowLines, dgColLines]) then
  begin
    InflateRect(ARect, 1, 1);
    DrawEdge(Canvas.Handle, ARect, BDR_RAISEDINNER, BF_BOTTOMRIGHT);
    DrawEdge(Canvas.Handle, ARect, BDR_RAISEDINNER, BF_TOPLEFT);
  end;
end;


function TDBControlGrid.InplaceEditByField(AField : TField) : TWinControl;
var
  AFieldName : string;

begin
  AFieldName := SelectedFieldName(AField);
  Result := InplaceEditByFieldName(AFieldName);
end;

function TDBControlGrid.InplaceEditByFieldName(AFieldName : string) : TWinControl;
var
  i : Integer;

begin
  { Rechercher le DBControl qui doit gérer l'édition du champ AField }
  if AFieldName <> '' then
     begin
       for i := 0 to IEList.Count -1 do
       begin
         Result := TWinControl(IEList.Items[i]);
         if (AnsiCompareText(GetDataFieldProperty(Result), AFieldName) = 0) then Exit;
       end;
     end;
  Result := nil;
end;

procedure TDBControlGrid.RestoreOldValue;
var
  F : TField;

begin
  F := nil;
  try
    if CurrentIE <> nil then
       F := Datasource.Dataset.FieldByName (GetDataFieldProperty (CurrentIE));
    if F <> nil then
       F.Text := FDBControlOldValue;
  except
  end;
end;

procedure TDBControlGrid.StoreOldValue;
var
  F : TField;

begin
  F := nil;
  try
    if CurrentIE <> nil then
       F := Datasource.Dataset.FieldByName (GetDataFieldProperty (CurrentIE));
    if F <> nil then
       FDBControlOldValue := F.Text;
  except
    FDBControlOldValue := '';
  end;
end;

Procedure TDBControlGrid.RefreshInplaceEditors;
begin
  if AutoCreateControls then
     begin
       InplaceEditorsDestroy;
       InplaceEditorsCreate;
     end;
end;

procedure TDBControlGrid.InplaceEditorsCreate;
var
  AColumn : TColumn;
{$include DbGridControlPlus.pas}

procedure TDBControlGrid.InplaceEditorsDestroy;
var
  i          : Integer;
  IE         : TWinControl;

begin
  if not FAutoCreateControls then exit;
  if not FIEditorsCreate then exit;
  if (csDesigning in ComponentState) then exit;
     begin
       BeginUpdate;
       for i := 0 to IEList.Count-1 do
       begin
         IE := IEList.Items [i];
         SetDataSourceProperty(IE, nil);
         SetDataFieldProperty(IE, '');
         IE.Parent := nil;
         IE.Free;
       end;
       FIEditorsCreate := false;
       IEList.Clear;
       EndUpdate;
     end;
end;

procedure TDBControlGrid.SetAutoCreateControls (value : boolean);
begin
  FAutoCreateControls := value;
  if Value then
     ControlStyle := ControlStyle-[csAcceptsControls]
   else
    { Accepter de dropper des composants en conception sur la grille }
    ControlStyle := ControlStyle + [csAcceptsControls];
end;

procedure TDBControlGrid.KeyDown(var Key: Word; Shift: TShiftState);
begin
  if not Readonly then
     if FDgEditing then
        Options := Options+[dgEditing];

  if ssCtrl in Shift then
    begin
      inherited KeyDown (Key,Shift);
      if ((Key = ord('f')) or (Key = ord('F'))) then
         begin
           EditorMode := True;
           if CurrentIE = nil then
              InternalMoveIE;
           IEKeyDown(CurrentIE,Key,Shift);
         end;
      exit;
    end
    else
      case Key of
        VK_RETURN:
          begin
            if fEnterMoveKey then
               begin
                 if Col+FixedCols = ColCount then
                    begin
                      Col := Fixedcols;
                      Key := VK_DOWN;
                    end
                 else
                   Key := VK_RIGHT;
               end;
         end;
      end;

  inherited KeyDown (Key,Shift);

  if (chr(Key) in [#32..#255]) and
//  CanEditAcceptKey(chr(Key)) and
     not (Key in [VK_INSERT,VK_F1,VK_F3..VK_F12,VK_UP, VK_LEFT,
          VK_RIGHT,VK_PRIOR, VK_DOWN, VK_NEXT, VK_HOME, VK_END]) then
     begin
       EditorMode := True;
       if CurrentIE = nil then
          InternalMoveIE;
     end;

  if CurrentIE <> nil then                    
     begin
       if (Key <> vk_f2) and (key <> vk_down) and (not (CurrentIE is TCtnDBMemo)) then
          begin
//            IESelectAll(CurrentIE);
            PostMessage(CurrentIE.Handle, WM_Clear, Key, 0);
            PostMessage(CurrentIE.Handle, WM_KEYDOWN, Key, 0);
          end;

        case Key of
          VK_DELETE :
             begin
               PostMessage(CurrentIE.Handle, WM_Clear, Key, 0);
             end;
          vk_f2 :
             begin
               IESelectAll(CurrentIE);
             end;
        end;
     end;
end;

procedure TDBControlGrid.KeyPress(var Key: Char);
begin
   case (Char(Key)) of
    ^V:PasteFromClipBoard;
    ^X:CutToClipBoard;
     ^C:CopyToClipBoard;
     ^A:self.SelectAll;
   end;
  if Key <> #13 then
  inherited KeyPress(Key);
end;

procedure TDBControlGrid.DoClearSelection;
begin
  SendMessage(Handle, WM_CLEAR, 0, 0);
end;

procedure TDBControlGrid.CopyToClipboard;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
end;

procedure TDBControlGrid.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TDBControlGrid.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TDBControlGrid.WMCut(var Message: TWMCut);
begin
  if ReadOnly then exit;
  try
  except
  end;
end;

procedure TDBControlGrid.WMCopy(var Message: TWMCopy);
var
  j:integer;
{$ifdef ver230_plus}
  Bm : TBytes;
{$else}
  Bm : TBookmark;
{$endif}
  St : string;

  function CopyRowToClipBoard : string;
  var
    i,k : integer;
    Co : integer;

  begin
    Result := '';
    if dgIndicator in Options then
       Co := 1
     else
       Co := 0;
    k := 0;
    for i := 0 to Columns.Count-1 do
      if Columns[i].visible then
         begin
           if i <> Columns.Count-1 then
//              Result:=Result+cells[k,0]+#9
              Result:=Result+cells[k,0]+#9
            else
              Result:=Result+Cells[k,0];
           Inc(k);
         end;
(*
    for i := FixedCols to ColCount-Co-1 do
      if i <> ColCount-Co-1 then
         Result:=Result+cells[i,0]+#9
       else
         Result:=Result+Cells[i,0]+#10;
*)
  end;

begin
  BeginUpdate;
  Datasource.Dataset.DisableControls;
  try
    St := '';
    if SelectedRows.Count = 0 then
       St := CopyRowToClipBoard
     else
       begin
         Bm := Datasource.Dataset.BookMark;
         for j := 0 to SelectedRows.Count-1 do
         begin
           Datasource.Dataset.BookMark := SelectedRows.Items [j];
//           St := St + CopyRowToClipBoard+#10

           if st <> '' then
              St := St + #10+CopyRowToClipBoard
            else
              St := CopyRowToClipBoard;
         end;
       end;
   finally
     Datasource.Dataset.EnableControls;
     Datasource.Dataset.BookMark := BM;
     ClipBoard.AsText := St;
     EndUpdate;
   end;
end;

procedure TDBControlGrid.WMPaste(var Message: TWMPaste);
var
  st,s2 : String;
  i : Integer;
  InsertRows : integer;
  InsertCols : integer;
  Bm : TBookmarkStr;
  oldRecNo : integer;
  doPast : boolean;

  procedure CopyRowFromClipBoard (S: string);
  var
    i,j : integer;
    Co : integer;

  begin
    if dgIndicator in Options then
       Co := 1
     else
       Co := 0;

    j := 0;
    for i := 0 to Columns.Count-1 do
    begin
      if columns[i].Visible then
         begin
           cells[j,0] := ReadSubstring([#9,#13,#$A,#$D],S,j+1);
           inc (j);
         end;
    end;
  end;

begin
  if ReadOnly then exit;
  doPast := true;
  DoBeforePast (doPast);
  if not doPast then exit;

 try
   st := ClipBoard.AsText;
   if st = '' then exit;

//   InsertRows := DecryptRowCount (#10,st)+1; //+1 Ajout d'une ligne car il n'y a pas de #10 à la fin de la dernière ligne
   InsertRows := DecryptRowCount (#10,st);

   InsertCols := DecryptColCount (#13,#9,st);
   If InsertRows * InsertCols = 0 then exit;
   oldRecno := Datalink.Dataset.Recno;
   self.BeginUpdate;
   try
   if SelectedRows.Count = 0 then
      for i := 1 to InsertRows do
      begin
        S2 := ReplaceStrStr (ReadSubstring([#10],st,i),#$D,'');
        if s2 <> '' then
           begin
              if (not (Datalink.Dataset.Eof)) then
                 begin
                   Datalink.Dataset.Edit;
                 end
               else
                 begin
                   Datalink.Dataset.Append;
                   Datalink.Dataset.Edit;
                 end;

              S2 := ReplaceStrStr (S2,#$A,'');
              CopyRowFromClipBoard (S2+#10);
              Datalink.Dataset.Post;


              if i < InsertRows then
                 begin
                   if (not (Datalink.Dataset.Eof)) then
                      Datalink.Dataset.Next;
                 end;
           end;

       end
     else
      for i := 1 to InsertRows do
      begin
        if (i > SelectedRows.Count) then
           begin
             if (not (Datalink.Dataset.Eof)) then
                Datalink.Dataset.Insert
              else
                begin
                  Datalink.Dataset.Append;
                  Datalink.Dataset.Edit;
                end;
           end;

        if i <= SelectedRows.Count then
           Datasource.Dataset.BookMark := SelectedRows.Items [i-1];

        Datalink.Dataset.Edit;

        S2 := ReplaceStrStr (ReadSubstring([#10],st,i),#$D,'');
        if s2 = '' then
           InsertRows := i+1
         else
           begin
              S2 := ReplaceStrStr (S2,#$A,'');
              CopyRowFromClipBoard (S2+#10);
              Datalink.Dataset.Post;
           end;
        if i < InsertRows then
           begin
             if (not (Datalink.Dataset.Eof)) then
                Datalink.Dataset.Next;
           end;
       end;
   finally
     Datalink.Dataset.Recno := oldRecno;
     self.EndUpdate;
   end;
  except
  end;
end;

procedure TDBControlGrid.DoFillIdUnit(sender : TObject; const fieldName : string);
var
  CtnM : TCustomCtnObject;
  Attr : TAttribute;
  InfoCtn : TFieldInfo;
  AField : TField;

begin
  CtnM := GetCtnObjectFromDatasource (Datasource);
  if Assigned (CtnM) then
     begin
//       Attr := CtnM.AttributeByName(fieldName);
       InfoCtn := ctnM.FieldInfoByName (FieldName);
       if InfoCtn.ChildLinkUnit  <> '' then
          begin
            FillIdUnite (Sender,TCtnDataset (Datasource.Dataset),InfoCtn.ChildLinkUnit);
            Refresh;
          end;
     end;
end;

procedure TDBControlGrid.DoOnColExit(sender : TObject; const fieldName : string);
begin
  Post;
  doFillIdUnit(sender,fieldName);
  if Assigned (FOnCloseUp) then
     FOnCloseUp (Sender, GetDataFieldProperty(Sender));
end;

procedure TDBControlGrid.DoOnColEnter(sender : TObject; const FieldName : string);
begin
  if Assigned (OnColEnter) then
     OnColEnter (Sender);
end;

procedure TDBControlGrid.SetFocus;
var
  F : TForm;

begin
  inherited SetFocus;
  F := GetActiveForm (self);
  if Assigned (F) then
     SendMessage (F.Handle,WM_EnterControl,0,longint(Handle));
end;

procedure TDBControlGrid.CBNCloseUp(var Message: TMessage);
var
  Sender : TObject;

begin
  Sender := TObject(Message.LParam);
  if Sender = nil then
     Sender := CurrentIE;
  if Sender is TObject then
     DoOnColExit (Sender, GetDataFieldProperty(Sender));
end;


function TDBControlGrid.GetCells(ACol, ARow: Integer): string;
begin
  Result := '';
  try
   if Assigned(Columns [ACol].Field) then
//      Result := GetDisplayValue(Columns[aCol]);
      Result := Columns [ACol].Field.AsString;
  except
  end;
end;

procedure TDBControlGrid.SetCells(ACol, ARow: Integer; const Value: string);
begin
  try
   if Assigned(Columns [ACol].Field) then
      Columns [ACol].Field.AsString := Value;
  except
  end;
end;

procedure TDBControlGrid.SetTwoColor(Value : Boolean);
begin
  if Value <> FTwoColorGrid then
  begin
    FTwoColorGrid := Value;
    Invalidate
  end;
end;

procedure TDBControlGrid.SetColorH(Value : TColor);
begin
  if Value <> FColorHigh then
  begin
    FColorHigh := Value;
    Invalidate
  end;
end;

procedure TDBControlGrid.SetColorL(Value : TColor);
begin
  if Value <> FColorLow then
  begin
    FColorLow := Value;
    Invalidate
  end;
end;

procedure TDBControlGrid.SetColorI(Value : TColor);
begin
  if Value <> FColorIns then
  begin
    FColorIns := Value;
    Invalidate
  end;
end;

procedure TDBControlGrid.DoCalcCellColors(Field: TField; State: TGridDrawState;
             highlight: boolean; AFont: TFont; ABrush: TBrush);
begin
  If (FTwoColorGrid and (not highlight)) then
     if Assigned (DataSource) then
        if Assigned (Datasource.DataSet) then
           if Datasource.DataSet.Active then
              begin
                RecNCur := DataSource.DataSet.RecNo;
                If (RecNCur mod 2) <> 0 then
                   ABrush.Color := FColorLow
                 else
                   ABrush.Color := FColorHigh;
                If RecNCur = -1 then
                   ABrush.Color := FColorIns;
              end;

  if Assigned(FOnCalcCellColors) then
     FOnCalcCellColors(Self, Field, State, highlight, AFont, ABrush);
end;

procedure TDBControlGrid.DoBeforePast (var aDoPast : boolean);
begin
  if Assigned(FOnBeforePast) then
     FOnBeforePast(Self, aDoPast);
end;

function TDBControlGrid.CellColor(ACol, ARow: integer): TColor;
begin
   result:= Color;
end;

procedure TDBControlGrid.CMMouseEnter(var Msg: TMessage);

begin
  font.color := FColorEnterLabel; //Change color when mouse is over label
end;


procedure TDBControlGrid.CMMouseLeave(var Msg: TMessage);

begin
  font.color := FColorLeaveLabel; //Change color when mouse leaves label (default color)
end;


procedure TDBControlGrid.SetColorLeaveLabel(aVal: TColor);
begin
  FColorLeaveLabel := aVal;
  font.color := aVal;
end;


(*
type
  TSettingEvent = Procedure(ARow,Acol: Longint;var Fcolor:Longint;var Bold,Italic,underline:boolean) of object;
  TMgrid = class(TStringGrid)
    private
      { Private fields of TMgrid }
        Fsetting:TSettingEvent;
        FColors1: Tcolor;
        FColors2: Tcolor;
        FColors3: Tcolor;
      { Private methods of TMgrid }
        { Method to set variable and property values and create objects }
        procedure AutoInitialize;
        { Method to free any objects created by AutoInitialize }
        procedure AutoDestroy;
    protected
        FBorderbitmap : tbitmap;
        FoddBitmap : Tbitmap;
        FevenBitmap : Tbitmap;

      { Protected methods of TMgrid }
        procedure Loaded; override;
        procedure Paint; override;
        Procedure setBorderColor(value : tcolor);
        Procedure setOddColor(value : tcolor);
        Procedure setEvencolor(value : tcolor);
        Procedure SetBorderBitmap(value: Tbitmap);
        Procedure SetOddBitmap(value: Tbitmap);
        Procedure SetEvenBitmap(value: Tbitmap);
    public
      { Public fields of TMgrid }
        procedure DrawCell(ACol, ARow: Longint; ARect: TRect;
              AState: TGridDrawState); override;
        procedure DrawCellText(ACol, ARow: Longint; ARect: TRect);
        constructor Create(AOwner: TComponent); override;
        destructor Destroy; override;
        function GetPalette: HPALETTE; override;
    published
      { Published properties of the component }
        Property BorderColor: Tcolor read Fcolors1 write setBorderColor;
        Property OddRowColor: Tcolor read Fcolors2 write setOddColor;
        Property EvenRowColor: Tcolor read Fcolors3 write setEvenColor;
        Property BorderPattern : Tbitmap read Fborderbitmap write SetBorderBitmap stored true;
        Property OddRowPattern : Tbitmap read FOddbitmap write SetOddBitmap;
        Property EvenRowPattern : Tbitmap read FEvenbitmap write SetEvenBitmap;
        Property Popupmenu;
        property OnClick;
        property OnDblClick;
        property OnDragDrop;
        property OnMouseDown;
        property OnMouseMove;
        property OnMouseUp;
        property OnKeyUp;
        property OnKeyDown;
        property OnKeyPress;
        property OnEnter;
        property OnExit;
        Property OnSetting: TSettingEvent read Fsetting write Fsetting;
        property OnDrawCell;
end;

procedure Register;

Implementation

procedure Register;
begin
     RegisterComponents('Custom', [TMgrid]);
end;
procedure TMgrid.SetBorderBitmap(value: Tbitmap);
begin
        FBorderbitmap.assign(value);
        refresh;

end;
procedure TMgrid.SetOddBitmap(value: Tbitmap);
begin
        FoddBitmap.assign(value);
        refresh;

end;

function TMgrid.GetPalette: HPALETTE;
begin
  Result := 0;	{ default result is no palette }
  Result := TBitmap(FoddBitmap).Palette;	{ use it if available }
end;

procedure TMgrid.SetEvenBitmap(value: Tbitmap);
begin
        FevenBitmap.assign(value);
        refresh;
end;
procedure TMgrid.setBorderColor(value : tcolor);
begin
fcolors1 := value;
refresh;
end;
procedure TMgrid.setOddColor(value : tcolor);
begin
fcolors2 := value;
refresh;
end;
procedure TMgrid.setEvencolor(value : tcolor);
begin
fcolors3 := value;
refresh;
end;

procedure TMgrid.AutoInitialize;
begin
FONT.name := 'Arial';
FONT.size := 10;
CANVAS.BRUSH.COLOR := color;
CANVAS.FONT := FONT;
FBorderbitmap := tbitmap.create;
FoddBitmap := Tbitmap.create;
FevenBitmap := Tbitmap.create;
fcolors1 := clsilver;
fcolors2 := clAqua;
fcolors3 := cllime;
refresh;
end; { of AutoInitialize }

{ Method to free any objects created by AutoInitialize }
procedure TMgrid.AutoDestroy;
begin
  FBorderbitmap.free;
  FoddBitmap.free;
  FevenBitmap.free;
end; { of AutoDestroy }


constructor TMgrid.Create(AOwner: TComponent);
begin
  
  inherited Create(AOwner);
  AutoInitialize;

end;

destructor TMgrid.Destroy;
begin
     AutoDestroy;
     inherited Destroy;
end;

procedure TMgrid.Loaded;
begin
inherited Loaded;
end;

procedure TMgrid.Paint;
begin
     { Make this component look like its parent component by calling
       its parent's Paint method. }
     inherited Paint;

end;


procedure TMgrid.DrawCellText(ACol, ARow: Longint; ARect: TRect);
var
    Text: array[0..255] of Char;
  begin
    StrPCopy(Text, Cells[ACol, ARow]);
    ExtTextOut(Canvas.Handle, ARect.Left + 2, ARect.Top + 2, ETO_CLIPPED or
      ETO_OPAQUE, @ARect, Text, StrLen(Text), nil);
end;


procedure TMgrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);

VAR OldColor : TColor;
   OldBrush : TBrush;
   fcolor : longint;
   u,i,b : boolean;
begin
with Canvas do
begin
    OldColor := Font.Color;
    OldBrush := Brush;
 brush.style := bssolid;
if (Acol < fixedcols) or (Arow < fixedrows) then
 begin
 if not Fborderbitmap.empty then
  begin
   brush.bitmap := Fborderbitmap;
   PaletteChanged(false);
  end
 else
  brush.color := Fcolors1;
  Font.Color := clblack;
 end
else
if odd(Arow) then
 begin
 if not Foddbitmap.empty then
 begin
   brush.bitmap := Foddbitmap;
   PaletteChanged(false);
 end
 else
  brush.color := Fcolors2;
 end
else
 begin
 if not FevenBitmap.empty then
 begin
  brush.bitmap := FevenBitmap;
  PaletteChanged(false);
 end
 else
  brush.color := Fcolors3;
 end;
 FillRect(ARect);
 SetBkMode(Canvas.Handle,TRANSPARENT);
 b:= fsbold in canvas.font.style;
 i:= fsitalic in canvas.font.style;
 u:= fsUnderline in canvas.font.style;
 fcolor := -1;
 if assigned(Fsetting) THEN
 begin
   Fsetting(arow,acol,FCOLOR,b,i,u);
   if fcolor >=0 then
    CANVAS.FONT.COLOR := TCOLOR(FCOLOR);
   CANVAS.FONT.style := [];
   if b then
      CANVAS.FONT.style := [fsbold];
   if i then
      CANVAS.FONT.style := CANVAS.FONT.style + [fsitalic];
   if u then
      CANVAS.FONT.style := CANVAS.FONT.style + [fsunderline];
 end;
 TextOut(ARect.Left+2,ARect.Top+2,Cells[ACol,ARow]);
 Font.Color := OldColor;
 Brush := OldBrush;
 end;
{IF (csDesigning in ComponentState)
OR (not assigned(Fsetting)) THEN
BEGIN
    DrawCellText(ACol, ARow, ARect);
    inherited DrawCell(ACol, ARow, ARect, AState);
    EXIT;
END;
CANVAS.BRUSH.COLOR := color;
CANVAS.FONT := FONT;
BCOLOR := -1;
b:= fsbold in canvas.font.style;
i:= fsitalic in canvas.font.style;
u:= fsUnderline in canvas.font.style;
if assigned(Fsetting) THEN
begin
 Fsetting(arow,acol,BCOLOR,FCOLOR,b,i,u);
 if (arow < fixedrows) then exit;
 if (acol < fixedcols) then exit;
 if bcolor >=0 then
  begin
      CANVAS.BRUSH.COLOR := TCOLOR(BCOLOR);
      CANVAS.FONT.COLOR := TCOLOR(FCOLOR);
     CANVAS.FONT.style := [];
     if b then
      CANVAS.FONT.style := [fsbold];
     if i then
      CANVAS.FONT.style := CANVAS.FONT.style + [fsitalic];
     if u then
      CANVAS.FONT.style := CANVAS.FONT.style + [fsunderline];
      CANVAS.FILLRECT(ARect);
      DrawCellText(ACol, ARow, ARect);
      CANVAS.BRUSH.COLOR := COLOR;
      CANVAS.FONT := FONT;
   end
   else
     BEGIN
      defaultdrawing := true;
      DrawCellText(ACol, ARow, ARect);
      inherited DrawCell(ACol, ARow, ARect, AState);
      EXIT;
  END;
 end; }

end;
*)
initialization
  RegisterClass(TDBControlGrid);
end.

unit MultilineGrid;

interface

uses Windows, Classes, SysUtils, Controls, Graphics, DBGrids, Db, Grids;

type
  TMultiLineGrid = class(TDBGrid)
    private
      FTitleHeight: Integer;
    protected
      procedure LayoutChanged; override;
      procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
      procedure SetTitleHeight(Value: Integer);
    public
      constructor Create(AOwner: TComponent); override;
      property Row;
      property Col;
    published
      property TitleHeight: Integer read FTitleHeight write SetTitleHeight;
      property OnMouseMove;
  end;

procedure Register;

implementation

constructor TMultiLineGrid.Create(AOwner: TComponent);
begin
  inherited;
  FTitleHeight:=17;
end;

procedure TMultiLineGrid.SetTitleHeight(Value: Integer);
begin
  if FTitleHeight<>Value then
  begin
    FTitleHeight:=Value;
    LayoutChanged;
  end;
end;

procedure TMultiLineGrid.LayoutChanged;
begin
  inherited;
  if dgTitles in Options then RowHeights[0]:=FTitleHeight;
end;

function BreakStr(ACanvas: TCanvas; StrWidth: Integer; Str: String): TStringList;
const Dividers=' ,.<>:;-*/+"''$#()=';
var i: Integer;
    tmp: String;
    Words: TStringList;
begin
  Words:=TStringList.Create;
  Result:=TStringList.Create;
  tmp:='';
  for i:=1 to Length(Str) do
  begin
    tmp:=tmp+Str[i];
    if Pos(Str[i],Dividers)>0 then begin Words.Add(tmp); tmp:='' end;
  end;
  Words.Add(tmp);
  tmp:='';
  Result.Add(Words[0]);
  for i:=1 to Words.Count-1 do
  begin
    if (ACanvas.TextWidth(Result[Result.Count-1]+Words[i])>StrWidth) then
    begin
      Result[Result.Count-1]:=Trim(Result[Result.Count-1]); //trim the blanks at the line's edges
      Result.Add(Words[i]);
    end
    else
      Result[Result.Count-1]:=Result[Result.Count-1]+Words[i];
  end;
end;

procedure TMultiLineGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var
    MasterCol,Column: TColumn;
    TitleRect: TRect;
    LeftPoint,i, LineHeight: Integer;
    Strs: TStringList;
begin
  if (dgTitles in Options) and (ARow=0) and ((ACol>0) or (not (dgIndicator in Options))) then
  begin
    if dgIndicator in Options then Column:=Columns[ACol-1] else Column:=Columns[ACol];
    TitleRect:=CalcTitleRect(Column, ARow, MasterCol);
    if MasterCol = nil then
    begin
      Canvas.Brush.Color := FixedColor;
      Canvas.FillRect(ARect);
      Exit;
    end;
    Canvas.Font := MasterCol.Title.Font;
    Canvas.Brush.Color := MasterCol.Title.Color;
    Canvas.FillRect(TitleRect);
    Strs:=BreakStr(Canvas,ARect.Right-ARect.Left-4,MasterCol.Title.Caption);
    LineHeight:=Canvas.TextHeight('Wg');
//    Strs:=BreakStr(Canvas,ARect.Right-ARect.Left-4,'asdfgad adsfgdffff gfdfg dfgdfgdg');
    for i:=0 to Strs.Count-1 do
    begin
      case Column.Title.Alignment of
        taLeftJustify:
          LeftPoint:=ARect.Left+2;
        taRightJustify:
          LeftPoint:=ARect.Right-Canvas.TextWidth(Strs[i])-3;
        taCenter:
          LeftPoint:=ARect.Left+(ARect.Right-ARect.Left) shr 1 - (Canvas.TextWidth(Strs[i]) shr 1);
      else
        LeftPoint:=0;
      end;
      Canvas.TextRect(ARect,LeftPoint,ARect.Top+2,Strs[i]);
      ARect.Top:=ARect.Top+LineHeight+2;
    end;
    Strs.Free;
    if [dgRowLines, dgColLines]*Options=[dgRowLines, dgColLines] then
    begin
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_BOTTOMRIGHT);
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_TOPLEFT);
    end;
  end
  else inherited;
end;

procedure Register;
begin
  RegisterComponents('Data Controls', [TMultilineGrid]);
end;

end.

