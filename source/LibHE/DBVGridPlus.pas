{.$include DbGridControlPlus.pas}
{$INCLUDE Directives.pas}
unit DBVGridPlus;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Grids, DBVGrids, DB, DBTables, StdCtrls, Mask, ExtCtrls, DBCtrls,DBDateTime;

type
  TNotifyEditEvent =  procedure (Sender: TObject; FieldName: string) of object;
  TSelection = record
    StartPos, EndPos: Integer;
  end;
  TCalcCellColorsEvent =
     procedure (Sender: TObject; Field: TField; State: TGridDrawState;
		Highlight: boolean; AFont: TFont; ABrush: TBrush) of object;



  TVDBControlGrid = class(TVDBGrid)
  private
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
    procedure SetAutoCreateControls (value : boolean);
    procedure ClearSelection;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    function GetCells(ACol, ARow: Integer): string;
    procedure SetCells(ACol, ARow: Integer; const Value: string);
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure DoCalcCellColors(Field: TField; State: TGridDrawState;
             highlight: boolean; AFont: TFont; ABrush: TBrush); virtual;
  protected
    FInitialiseDone : Boolean;
    IEList : TList;
    CurrentIE : TWinControl;
    IEPrevProc : TFarProc;
    FInplaceEditInstance : TFarProc;
    InCanEditShow : Boolean;
    IENoFocus : Boolean;
    procedure InvalidateRect(ARect: TGridRect);
    procedure IEWndProc(var Message: TMessage);
    function  SelectedFieldName(AField : TField) : string;
    function  InplaceEditByField(AField : TField) : TWInControl;
    function  InplaceEditByFieldName(AFieldName : string) : TWInControl;
    function  GetInplaceEditor(AField : TField) : TWinControl;
    procedure UpdateDataLinks(Control: TControl);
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
    procedure LinkInplaceEdit(AControl: TWinControl);
    procedure DrawColumnCell(const Rect: TRect; DataCol: Integer;
      Column: TColumn; State: TGridDrawState); override;
    procedure DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState); override;
    Function CellColor(ACol, ARow: integer): TColor; virtual;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    Procedure RefreshInplaceEditors;
    procedure InplaceEditorsDestroy;
    property Cells[ACol, ARow: Integer]: string read GetCells write SetCells;
    procedure CMMouseEnter(var Msg: TMessage); message CM_MOUSEENTER; //Detect Mouse
    procedure CMMouseLeave(var Msg: TMessage); message CM_MOUSELEAVE; //Detect Mouse
  published
    property AutoCreateControls : boolean read FAutoCreateControls write SetAutoCreateControls;
    property ColorL : TColor read FColorLow write SetColorL;
    property ColorH : TColor read FColorHigh write SetColorH;
    property ColorI : TColor read FColorIns write SetColorI;
    property TwoColor : Boolean read FTwoColorGrid write SetTwoColor;
    property ColorLeave: TColor read FColorLeaveLabel write SetColorLeaveLabel;
    property ColorEnter: TColor read FColorEnterLabel write FColorEnterLabel;
    property OnCalcCellColors: TCalcCellColorsEvent read FOnCalcCellColors write FOnCalcCellColors;
    property OnCloseUp : TNotifyEditEvent read FOnCloseup write FOnCloseUp;
  end;

(*
procedure WriteText(ACanvas: TCanvas; ARect: TRect; DX, DY: Integer;
  const Text: string; Alignment: TAlignment);
*)

implementation

uses TypInfo,ClipBrd,ComCtrls,Hectn,IDDictios,
     DictiosCtrls,CtnDBCtrls,CtnSystools,HistoryCombo;

var
  DrawBitmap: TBitmap;

type
  TPublicWinControl = class(TWinControl)
  public
    property OnKeyDown;
    property OnKeyPress;
    property OnExit;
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
constructor TVDBControlGrid.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDgEditing := dgEditing in Options;
//  Options := Options +[dgRowSelect]-[dgMultiSelect];
  { Window proc de substitution pour les Inplace Edit }
  FInplaceEditInstance := MakeObjectInstance(IEWndProc);

  { Accepter de dropper des composants en conception sur la grille }
  AutoCreateControls := true;
  DefaultDrawing := false;
  Color := clWhite;

  { Liste des DBcontrols de la grille }
  IEList := TList.Create;
  FColorLow:= clWindow;
  FColorIns:= clWindow;
  FColorHigh := clBtnFace;
  FTwoColorGrid := False;
  Cursor := crHandPoint; //Set default cursor to pointing hand
end;


destructor TVDBControlGrid.Destroy;
begin
  IEList.Free;
  FreeObjectInstance(FInplaceEditInstance);
  inherited Destroy;
end;

procedure SetDataSourceProperty(Source: TObject; AValue : TDataSource);
var PropInfo : PPropInfo;
begin
  if not Assigned(Source) then Exit;

  { Si l'objet a une propriété publiée de nom 'DataSource',
    on initialise sa valeur }
  PropInfo := GetPropInfo(Source.ClassInfo, 'DataSource');
  if Assigned(PropInfo) then
    SetOrdProp(Source, PropInfo, LongInt(AValue));
end;


procedure TVDBControlGrid.UpdateDataLinks(Control: TControl);
var
  DataLink: TDataLink;

begin
  // Les DataControls doivent implémenter une réponse au message CM_GETDATALINK
  DataLink := TDataLink(Control.Perform(CM_GETDATALINK, 0, 0));
  if DataLink <> nil then
     begin
       DataLink.DataSourceFixed := False;
       DataLink.DataSource := DataSource;
       DataLink.DataSourceFixed := True;
     end;
end;

procedure TVDBControlGrid.CMControlListChange(var Message: TCMControlListChange);
begin
  inherited;

  if (csDesigning in ComponentState) and FInitialiseDone then
  begin
    with Message do
      if Inserting then
      begin
        UpdateDataLinks(Control);
        // On peut aussi faire de la façon suivante :
//      SetDataSourceProperty (Control, DataSource);
        // Il y a peut-être plus de chances qu'un DBControl appelle sa propriété 'DataSource'
        // plutôt qu'il réponde au message CM_GETDATALINK (apparu en Delphi 2)
      end;
  end;
end;

procedure TVDBControlGrid.Loaded;
// Après le chargement des propriétés persistantes
begin
  inherited Loaded;

  FInitialiseDone := True;
end;

procedure TVDBControlGrid.LayoutChanged;
begin
  inherited LayoutChanged;
  if AutoCreateControls then exit;
  if (Parent <> nil) and
     (Parent.ComponentState = []) then
    UpdateLinkInplaceEdit;
end;

procedure TVDBControlGrid.UpdateLinkInplaceEdit;
var
  i : Integer;

begin
  if (csDesigning in ComponentState) then Exit;

  { Parcourir la liste des controles de la grille
   (cad les controles dont la grille est le parent),
   et ajouter les DBControls adequats dans la liste. }
  for i := ControlCount -1 downto 0 do
    { Rechercher le nom du champ du DBcontrol. S'il est non vide,
      on considère que le DBcontrol est à prendre en compte.
      On pourrait faire aussi :
      -  Test du DataSource par le message CM_GETDATALINK }
    if GetDataFieldProperty(Controls[i]) <> '' then
       begin
         LinkInplaceEdit (TWinControl(Controls[i]));
      // On initialise le controle à non visible
         TWinControl (Controls[i]).Visible := false;
      { On le change de parent :
        - il ne sera pas repris en compte par un UpdateLinkInplaceEdit ultérieur
        - si on le laisse avec la grille comme parent, la mise à jour des données
          ne se fait pas correctement entre le DBcontrol et la grille. }
         TWinControl(Controls[i]).Parent := Parent;
       end;
end;

procedure TVDBControlGrid.LinkInplaceEdit(AControl: TWinControl);
begin
  { Ajouter le DBControl dans la liste }
  IEList.Add(AControl);
  { Hooker les évènements OnKeyDown, OnKeyPress et OnExit du DBControl.
    Pas de précautions car ces évènements n'ont pas de raison d'être instanciés
    pour un InplaceEditeur (Il faut le faire au niveau de la grille).}
  TPublicWinControl(AControl).OnKeyDown := IEKeyDown;
  TPublicWinControl(AControl).OnKeyPress := IEKeyPress;
  TPublicWinControl(AControl).OnExit := IEExit;
end;

function TVDBControlGrid.SelectedFieldName(AField : TField) : string;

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

function TVDBControlGrid.GetInplaceEditor(AField : TField) : TWinControl;
begin
  { Rechercher le DBControl qui doit gérer l'édition du champ AField.
    Ne le rend que si le controle est Enabled. }
  InplaceEditorsCreate;
  Result := InplaceEditByField(AField);
  if (Result <> nil) and not (Result.Enabled) then
     Result := nil;
end;

procedure TVDBControlGrid.IEHide;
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
         SetWindowLong(IEHandle(CurrentIE), GWL_WNDPROC, LongInt(IEPrevProc));
         CurrentIE.Visible := False;
         if GridCanFocus then
            SetFocus;
       finally
         CurrentIE := nil;
         InCanEditShow := False;
       end;
     end;
end;

procedure TVDBControlGrid.ColExit;
begin
  { Cacher l'éditeur en sortie de colonne }
  IEHide;
  inherited ColExit;
end;

procedure TVDBControlGrid.Scroll(Distance: Integer);
begin
  { Cacher l'éditeur en sortie de ligne }
  if HandleAllocated then
    IEHide;

  inherited Scroll(Distance);
end;

procedure TVDBControlGrid.TopLeftChanged;
// La cellule Haut/Gauche a changé
begin
  inherited TopLeftChanged;

  // Si un DB éditeur, le repositionner
  if EditorMode then
    InternalMoveIE;
end;

function TVDBControlGrid.CanEditModify: Boolean;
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

function TVDBControlGrid.GridCanFocus : Boolean;
// L'éditeur peut-il recevoir le focus ?
var LF : TForm;
begin
  Result := CanFocus;
  if Result then
  begin
    LF := TForm(GetParentForm(Self));
    Result := (LF <> nil) and (LF.Visible) and (LF.Enabled);
  end;
end;

function TVDBControlGrid.InternalMoveIE : Boolean;
// Affiche l'éditeur associé au champ courant et rend True.
// Rend False si la colonne n'est pas gérée par un DBControl.
var
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;

const
  CheckBoxSize = 13;

  procedure IEMove(Rect : TRect);
  // Afficher l'éditeur dans la cellule
  begin
    // Si l'éditeur dérive d'un CheckBox ...
    if CurrentIE is TCustomCheckBox then
      with CurrentIE do
      begin
        // Le placer en fonction de l'alignement de la colonne
        case Columns[SelectedIndex].Alignment of
          taLeftJustify :
            Left   := Self.Left + Rect.Left + 2;
          taCenter :
            Left   := Self.Left + Rect.Left + 2 +(Rect.Right - Rect.Left - CheckBoxSize) shr 1;
          taRightJustify :
            Left   := Self.Left + Rect.Right - CheckBoxSize;
        end;
        Top    := Self.Top + Rect.Top + 2 + (Rect.Bottom - Rect.Top - CheckBoxSize) shr 1;
        Width  := CheckBoxSize;
        Height := CheckBoxSize;
      end
    else
      with CurrentIE do
      begin
        if (CurrentIE is TCustomEdit) and
           (TEdit(CurrentIE).BorderStyle = bsNone) then
        begin
          { Pas de bordure sur l'éditeur : on le centre de 2 pixels }
          Left   := Self.Left + Rect.Left + 3;
          Top    := Self.Top + Rect.Top + 3;
          Width  := Rect.Right - Rect.Left - 2;
          Height := Rect.Bottom - Rect.Top - 2;
        end
      else
        begin
          { Par défaut, on le place dans la cellule }
          Left   := Self.Left + Rect.Left+1;
          Top    := Self.Top + Rect.Top+1;
          Width  := Rect.Right - Rect.Left +2;
          Height := Rect.Bottom - Rect.Top +2;
        end;
      end;
  end;

begin
  Result := False;
    // Grille en lecture seule
  if ReadOnly  or (not Assigned (SelectedField)) then
     begin
       InCanEditShow := False;
       Result := true;
       exit;
     end;
  if Assigned (SelectedField) then
     if SelectedField.ReadOnly then
        begin
          InCanEditShow := False;
          Result := true;
          exit;
        end;

  if Columns.Count = 0 then Exit;
  // Les colonnes sont initialisées

  if (CurrentIE <> nil) then
  // La cellule courante n'a pas changée : on la réaffiche
     begin
       IEMove(CellRect(Col, Row));
       if not IENoFocus and GridCanFocus then
          CurrentIE.SetFocus;
       Result := True;
       Exit;
     end;

  InCanEditShow := True;
  try
    // Récupérer le DB éditeur de la colonne courante
    IE := GetInplaceEditor(SelectedField);

    if (IE <> nil) then
    // Un éditeur est trouvé
      begin
        HideEditor;
        CurrentIE := IE;

        { Conserver la WindowProc de l'inplace editor courant}
        IEPrevProc := Pointer(GetWindowLong(IEHandle(IE), GWL_WNDPROC));
        { Lui affecter la WindowProc modifiée }
        SetWindowLong(IEHandle(IE), GWL_WNDPROC, LongInt(FInplaceEditInstance));

      //Rafraichir le sous dictionnaire
      if IE is TDBDicComboBox then
         with IE as TDbDicComboBox do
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
                           IDLibelle := TDBDicComboBox(IEPrev).Field.AsInteger;
                           IDMasterDic := GetIDSousDicFromID (IDLibelle);
                         end
                       else
                         begin
                           Libelle := Fields [TDBDicComboBox(IEPrev).Field.Index].AsString;
                           IDMasterDic := GetIDSousDicFromLibelle (Libelle);
                         end;
                     except
                     end;
                   end;
                IDDictionary := IDMasterDic;
                if StoreID then
                   Text := GetTextFromID (Field.AsInteger);
              end;
         end;

      // Afficher l'éditeur dans la cellule
      IEMove(CellRect(Col, Row));

      // Le rendre visible
      IE.Visible := True;
      IE.BringToFront;

      // Lui mettre le focus
      if not IENoFocus and GridCanFocus then
        IE.SetFocus;

// Tout sélectionner
      IESelectAll(IE);

// Positionner EditorMode  (InCanEditShow l'empêchera de rappeler UpdateEdit)
      ShowEditor;

      Result := True;
    end;
  finally
    InCanEditShow := False;
  end;
end;

function TVDBControlGrid.CanEditShow: Boolean;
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

function TVDBControlGrid.IEHandle(Sender : TObject) : HWnd;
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

function  TVDBControlGrid.IEFocused(Sender : TObject): Boolean;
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

procedure TVDBControlGrid.IEWndProc(var Message: TMessage);
begin
  { Pour pouvoir capturer la touche Tab tapée dans le DBControl, il faut
    installer notre propre WindowProc sur l'inplace editeur.}
  with Message do
  begin
    case Msg of
      CN_KEYDOWN :
      begin
        case TWMKeyDown(Message).CharCode of
          VK_TAB, VK_UP, VK_DOWN, VK_PRIOR, VK_NEXT, VK_ESCAPE,
          VK_LEFT, VK_RIGHT, VK_HOME, VK_END,
          VK_RETURN:
            Result := 0;
          VK_F2:
            IEHide;
        else
          Result := CallWindowProc(IEPrevProc, IEHandle(CurrentIE), Msg, wParam, lParam);
        end;
      end;
    else
      Result := CallWindowProc(IEPrevProc, IEHandle(CurrentIE), Msg, wParam, lParam);
    end;
  end;
end;

procedure TVDBControlGrid.IEExit(Sender : TObject);
// WMSetFocus et WMKillFocus posent problème quand le focus provient/va vers un DBControl :
// Sortie du DB éditeur, on le cache si nécessaire
begin
  if Sender is TWinControl then

    if not (dgAlwaysShowEditor in Options) and
       not (Screen.ActiveControl = Self) then
    begin
      InvalidateRect(Selection);

      HideEditor;

      SetWindowLong(IEHandle(TWinControl(Sender)), GWL_WNDPROC, LongInt(IEPrevProc));
      CurrentIE := nil;
      TWinControl(Sender).Visible := False;
      DoExit;
    end;
end;

procedure TVDBControlGrid.IESelectAll(Sender : TObject);
// Select All dans le DBcontrol
begin
  if Sender is TCustomEdit then TCustomEdit(Sender).SelectAll
  else if Sender is TCustomMaskEdit then TCustomMaskEdit(Sender).SelectAll
  else if Sender is TCustomComboBox then TCustomComboBox(Sender).SelectAll;
end;

procedure TVDBControlGrid.IEDeselect(Sender : TObject);
// DeSelect dans le DBcontrol
begin
  if (Sender is TWinControl) then
    SendMessage(TWinControl(Sender).Handle, EM_SETSEL, $7FFFFFFF, Longint($FFFFFFFF));
end;

function TVDBControlGrid.IEGetTextLen(Sender : TObject) : LongInt;
// Longueur du texte dans le DBcontrol
begin
  Result := 0;
  if (Sender is TWinControl) then
    Result := SendMessage(TWinControl(Sender).Handle, WM_GETTEXTLENGTH, 0, 0);
end;

function TVDBControlGrid.IEGetSelection(Sender : TObject): TSelection;
// Texte sélectionné dans le DBcontrol
begin
  Result.StartPos := 0;
  Result.EndPos := 0;
  if (Sender is TCustomEdit) then
    SendMessage(TCustomEdit(Sender).Handle, EM_GETSEL, Longint(@Result.StartPos), Longint(@Result.EndPos))
  else
    Result.EndPos := IEGetTextLen(Sender);
end;

procedure TVDBControlGrid.IEKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState);
// Comportement du KeyDown du DBControl : Passer les touches appropriées
// à la grille.

  procedure SendToParent;
  begin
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
    if Assigned(GridKeyDown) then GridKeyDown(Self, Key, Shift);
  end;

begin
  if not (Sender is TWinControl) then Exit;

  case Key of
    VK_UP, VK_DOWN, VK_PRIOR, VK_NEXT, VK_ESCAPE: SendToParent;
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
//          Exit;
      end;
    VK_TAB: if not (ssAlt in Shift) then
      SendToParent;
    VK_RETURN: if not (ssAlt in Shift) then
      begin
        ParentEvent;
        IEDeselect(Sender);
        IEHide;
        if Datasource.Dataset.State = dsEdit then
;//           Datasource.Dataset.Post;
        Key := 0;
      end;
  end;

  if (Key = VK_DELETE) and not CanEditModify then Key := 0;

  if Key <> 0 then
  begin
    ParentEvent;
  end;
end;

procedure TVDBControlGrid.IEKeyPress(Sender : TObject; var Key: Char);
{ Comportement du KeyPress du DBControl : Passer les touches appropriées à la grille.}
var Selection: TSelection;
begin
  if not (Sender is TWinControl) then Exit;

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

procedure TVDBControlGrid.InvalidateRect(ARect: TGridRect);
// Invalidate d'une sélection de cellules
var InvalidRect: TRect;
begin
  if not HandleAllocated then Exit;
  InvalidRect := BoxRect(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  Windows.InvalidateRect(Handle, @InvalidRect, False);
end;

function TVDBControlGrid.AcquireFocus: Boolean;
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

procedure TVDBControlGrid.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
// Mouse down :
// Shunter AcquireFocus.
// Au niveau de TCustomGrid, mouse down cherche à obtenir le focus pour la grille.
// Il faut la lui laisser, on utilise IENoFocus qui indique au
// DBControl de temporairement ne pas prendre le focus.
var
  LAcquireFocus : Boolean;
  OldRow : integer;
  Cell: TGridCoord;

begin
  if not AcquireFocus then Exit;
  OldRow := Row;
  Cell := MouseCoord(X, Y);
//  Col := Cell.X;
  if (Button = mbLeft) and
     (({(Cell.X = OldCol)and}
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

procedure TVDBControlGrid.WMVScroll(var Message: TWMVScroll);
// WMVScroll :
// Shunter AcquireFocus
var LAcquireFocus : Boolean;
begin
  if not AcquireFocus then Exit;
  LAcquireFocus := FAcquireFocus;
  try
    FAcquireFocus := False;
    inherited;
  finally
    FAcquireFocus := LAcquireFocus;
  end;
end;


procedure TVDBControlGrid.CMExit(var Message: TMessage);
begin
  // Si on va vers un éditeur de la grille, il ne faut pas effectuer le CancelOnExit
  if Screen.ActiveControl <> CurrentIE then
     begin
       IEHide;
       inherited;
     end;  
end;

procedure TVDBControlGrid.WMSize(var Message: TWMSize);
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

procedure TVDBControlGrid.DrawColumnCell(const Rect: TRect; DataCol: Integer;
  Column: TColumn; State: TGridDrawState);
var
  DisplayValue : string;
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;
  DoWriteText : boolean;

begin
  DisplayValue := '';
  DoWriteText := true;

  if Assigned(Column.Field) then
     DisplayValue := Column.Field.DisplayText;

  if not (csDesigning in ComponentState) then
     begin
       InplaceEditorsCreate;
       IE := InplaceEditByField (Column.Field);
       if IE is TDBDicComboBox then
          with IE as TDBDicComboBox do
          begin
            if StoreID then
               begin
                 if DisplayValue <> '' then
                    begin
                      if Assigned (MasterDicBox) then
                         begin
                           DisplayValue := _GetTextFromID (Column.Field.AsInteger);
                           //Rafraichir le sous dictionnaire

                           if DisplayValue = 'INCONNU' then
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
                                except
                                  DisplayValue := '##ERR';
                                end;
                              end;
                         end
                       else
                         try
                           IDLibelle := Column.Field.AsInteger;
                           DisplayValue := GetTextFromID (IDLibelle);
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
              UseRightToLeftAlignmentForField(Column.Field, Column.Alignment));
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
              UseRightToLeftAlignmentForField(Column.Field, Column.Alignment));


  inherited DrawColumnCell (Rect,Datacol,Column,State);
end;

procedure TVDBControlGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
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

  if (gdFixed in AState) and ([dgRowLines, dgColLines] * Options =
    [dgRowLines, dgColLines]) then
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
  else with Canvas do
  begin
    DrawColumn := Columns[ACol];
    if not DrawColumn.Showing then Exit;
    if not (gdFixed in AState) then
    begin
      Font := DrawColumn.Font;
      Brush.Color := DrawColumn.Color;
    end;
    if ARow < 0 then
      DrawTitleCell(ACol, ARow + FTitleOffset, DrawColumn, AState)
    else if (DataLink = nil) or not DataLink.Active then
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


function TVDBControlGrid.InplaceEditByField(AField : TField) : TWinControl;
var
  AFieldName : string;

begin
  AFieldName := SelectedFieldName(AField);
  Result := InplaceEditByFieldName(AFieldName);
end;

function TVDBControlGrid.InplaceEditByFieldName(AFieldName : string) : TWinControl;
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

Procedure TVDBControlGrid.RefreshInplaceEditors;
begin
  if AutoCreateControls then
     begin
       InplaceEditorsDestroy;
       InplaceEditorsCreate;
     end;
end;

procedure TVDBControlGrid.InplaceEditorsCreate;
var
  AColumn : TColumn;
{$include DbGridControlPlus.pas}


procedure TVDBControlGrid.InplaceEditorsDestroy;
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
         IE.Free;
       end;
       FIEditorsCreate := false;
       IEList.Clear;
       EndUpdate;
     end;
end;

procedure TVDBControlGrid.SetAutoCreateControls (value : boolean);
begin
  FAutoCreateControls := value;
  if Value then
     ControlStyle := ControlStyle-[csAcceptsControls]
   else
    { Accepter de dropper des composants en conception sur la grille }
    ControlStyle := ControlStyle + [csAcceptsControls];
end;


procedure TVDBControlGrid.KeyDown(var Key: Word; Shift: TShiftState);
begin
  if not Readonly then
     if FDgEditing then
        Options := Options+[dgEditing];

  if ssCtrl in Shift then
    begin
    end
    else
      case Key of
        VK_RETURN:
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
  inherited KeyDown (Key,Shift)
end;

procedure TVDBControlGrid.KeyPress(var Key: Char);
begin
   case (Char(Key)) of
    ^V:PasteFromClipBoard;
    ^X:CutToClipBoard;
     ^C:CopyToClipBoard;
   end;
  if Key <> #13 then
  inherited KeyPress(Key);
end;

procedure TVDBControlGrid.ClearSelection;
begin
  SendMessage(Handle, WM_CLEAR, 0, 0);
end;

procedure TVDBControlGrid.CopyToClipboard;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
end;

procedure TVDBControlGrid.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TVDBControlGrid.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TVDBControlGrid.WMCut(var Message: TWMCut);
begin
  IF ReadOnly then EXIT;
  TRY
  EXCEPT
  END;
end;

procedure TVDBControlGrid.WMCopy(var Message: TWMCopy);
VAR
  j:integer;
  Bm : TBookmarkStr;
  St : string;
  
  function CopyRowToClipBoard : string;
  var
    i : integer;

  begin
    Result := '';
    FOR i:=FixedCols to ColCount DO
      IF i <> ColCount then
         Result:=Result+cells[i,0]+#9
       ELSE
         Result:=Result+Cells[i,0]+#13;
  end;

begin
  TRY
    St := '';
    BeginUpdate;
    if SelectedRows.Count = 0 then
       St := CopyRowToClipBoard
     else
       begin
         Bm := Datasource.Dataset.BookMark;
         FOR j:=0 TO SelectedRows.Count-1 DO
         begin
           Datasource.Dataset.BookMark := SelectedRows.Items [j];
           St := St + CopyRowToClipBoard
         end;
       end;
   finally
     Datasource.Dataset.BookMark := BM;
     ClipBoard.AsText := St;
     EndUpdate;
   END;
end;

procedure TVDBControlGrid.CBNCloseUp(var Message: TMessage);
var
  Sender : TObject;

begin
  Sender := TObject(Message.LParam);
  if Sender is TObject then
     if Assigned (FOnCloseUp) then
        FOnCloseUp (Sender, GetDataFieldProperty(Sender));
end;

procedure TVDBControlGrid.WMPaste(var Message: TWMPaste);
VAR
  st:String;
  tp,bt,lt,rt,w,h:integer;
  Xd,Yd:Integer;
  X,Y:Integer;

begin
 TRY
   IF ReadOnly then EXIT;
   tp:=selection.Top;
   bt:=selection.Bottom;
   lt:=Selection.left;
   rt:=selection.right;

   st:=ClipBoard.AsText;
   w:=DecryptRowcount(#13,st);
   h:=DecryptColcount(#13,#9,st);
   If w*h=0 THEN EXIT;

   IF ((tp=bt) AND (lt=Rt)) THEN
      BEGIN
        bt:=tp+w-1;
        rt:=Lt+h-1;
      END;
   Xd:=Lt;Yd:=Tp;
   cells[Xd,Yd]:=ReadSubstring([#9,#13],st,1);
   X:=0;Y:=0;

   WHILE YD<=bt DO
   BEGIN {1}
     WHILE Xd<=rt DO
     BEGIN {2}
       While (Y<w) DO
       BEGIN  {3}
         WHILE (X<h) DO
         BEGIN {4}
           cells[Xd+X,Yd+y]:=ReadSubstring([#9,#13],st,x+1+Y*h);
           inc(x);
           IF ((xd+X)>rt) then x:=h;
         END; {4}
         x:=0;
         inc(Y);
         IF ((Yd+Y)>bt) Then y:=w;
       END; {3}
       Xd:=Xd+h;
       X:=0;Y:=0
     END;{2}
     Yd:=yd+W;
     Xd:=lt;
     Y:=0;X:=0;
   END; {1}
  EXCEPT
  EXIT;
  END;
end;

function TVDBControlGrid.GetCells(ACol, ARow: Integer): string;
begin
  Result := '';
  try
   if Assigned(Columns [ACol-FixedCols].Field) then
      Result := Columns [ACol-FixedCols].Field.AsString;
  except
  end;
end;

procedure TVDBControlGrid.SetCells(ACol, ARow: Integer; const Value: string);
begin
  try
   if Assigned(Columns [ACol-FixedCols].Field) then
      Columns [ACol-FixedCols].Field.AsString := Value;
  except
  end;
end;

procedure TVDBControlGrid.SetTwoColor(Value : Boolean);
begin
  if Value <> FTwoColorGrid then
  begin
    FTwoColorGrid := Value;
    Invalidate
  end;
end;

procedure TVDBControlGrid.SetColorH(Value : TColor);
begin
  if Value <> FColorHigh then
  begin
    FColorHigh := Value;
    Invalidate
  end;
end;

procedure TVDBControlGrid.SetColorL(Value : TColor);
begin
  if Value <> FColorLow then
  begin
    FColorLow := Value;
    Invalidate
  end;
end;

procedure TVDBControlGrid.SetColorI(Value : TColor);
begin
  if Value <> FColorIns then
  begin
    FColorIns := Value;
    Invalidate
  end;
end;

procedure TVDBControlGrid.DoCalcCellColors(Field: TField; State: TGridDrawState;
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

function TVDBControlGrid.CellColor(ACol, ARow: integer): TColor;
begin
   result:= Color;
end;

procedure TVDBControlGrid.CMMouseEnter(var Msg: TMessage);

begin
  font.color := FColorEnterLabel; //Change color when mouse is over label
end;


procedure TVDBControlGrid.CMMouseLeave(var Msg: TMessage);

begin
  font.color := FColorLeaveLabel; //Change color when mouse leaves label (default color)
end;


procedure TVDBControlGrid.SetColorLeaveLabel(aVal: TColor);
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
end.

