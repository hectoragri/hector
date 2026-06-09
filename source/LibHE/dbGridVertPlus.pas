{ 03/05/2018 18:01:40 (GMT+2:00) > [herve.escriou] checked in   }
{ 03/10/2016 22:57:04 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 18/09/2016 23:26:23 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/09/2016 22:40:51 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 05/06/2016 23:11:02 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/06/2016 00:09:04 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/04/2016 22:23:21 (GMT+2:00) > [escriou3 on JWST162_HE] checked in \\(Checked out to 192.168.1.117)  }
{ 26/03/2016 21:35:50 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.100.44)  }
{ 26/06/2015 21:41:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 16/05/2015 23:59:10 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 04/12/2013 23:42:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/12/2013 23:08:24 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/06/2013 23:46:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/05/2013 21:44:23 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 07/05/2013 16:32:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 04/05/2013 11:33:06 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/06/2012 23:06:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/05/2012 21:13:16 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/11/2011 20:18:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/08/2010 16:15:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 25/10/2004 17:08:17 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 24/09/2004 17:13:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 12/08/2004 14:48:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{$INCLUDE Directives.pas}
{.$include DbGridControlPlus.pas}
{.$include DbGridPlusIEMOVE.pas}
{$define DbGridVert}

{$ifdef Hectorlib}
//error   directive noproxydlg manquante
{$endif}
{   PROJET : Objets containers
    unité DbGridVertPlus.pas
    Mise à jour le 4/05/2013
    Copyright (c) 95,2013 Hervé Escriou,  Ver 6.0   }

unit dbGridVertPlus;

interface

uses
  Windows, Messages, SysUtils, Classes,
  Graphics, Controls, Forms, Dialogs,
  Grids, DBGrids,DBGridsVert, DB, StdCtrls,
  Mask, ExtCtrls, DBCtrls,
  HistoryCombo,
  DbDateTime,
  JvDBDateTimePicker,
  JvToolEdit,
  JvBaseEdits,
  JvDBControls,
  JvColorButton,
  JvDBColorButton,
  JvDBSpinEdit,
  CtnConsts,DBCtnFilenameEdit;

type
  TNotifyEditEvent =  procedure (Sender: TObject; FieldName: string) of object;
  TSelection = record
    StartPos, EndPos: Integer;
  end;

  TDBControlGridVert = class(TDBGridVert)
  private
    FDBControlOldValue : string;
    FIEditorsCreate : boolean;
    FAutoCreateControls : boolean;
    FUseHistoryCombobox : boolean;
    FColorReadOnly : TColor;
    FOnCloseup : TNotifyEditEvent;
    procedure InplaceEditorsCreate;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure CMExit(var Message: TMessage); message CM_EXIT;
    procedure CMControlListChange(var Message: TCMControlListChange); message CM_CONTROLLISTCHANGE;
    procedure WMVScroll(var Message: TWMVScroll); message WM_VSCROLL;
    procedure SetAutoCreateControls (value : boolean);
    procedure CBNCloseUp(var Message: TMessage); message CBN_CLOSEUP;
    procedure WriteMemo( Canvas: TCanvas; Text: TStringList; Limitation: TRect);
    procedure SetColorReadOnly (value :TColor);
    procedure RestoreOldValue;
    procedure StoreOldValue;
    procedure setColumnReadOnly(aName : string; value :boolean);
  protected
    IEList : TList;
    CurrentIE : TWinControl;
//HE 2003    IEPrevProc : TFarProc;
//HE 2003    FInplaceEditInstance : TFarProc;
    InCanEditShow : Boolean;
    IENoFocus : Boolean;
    FInitialiseDone : Boolean;
    procedure LinkActive(Value: Boolean); override;
    procedure InvalidateRect(ARect: TGridRect);
//    procedure IEWndProc(var Message: TMessage);
    function  SelectedFieldName(AField : TField) : string;
    function  InplaceEditByField(AField : TField) : TWInControl;
    function  InplaceEditByFieldName(AFieldName : string) : TWInControl;
    function  GetInplaceEditor(AField : TField) : TWinControl;
    procedure UpdateDataLinks(Control: TControl);
    procedure UpdateLinkInplaceEdit;
    function  GridCanFocus : Boolean;
    procedure Loaded; override;
    procedure IEHide;
    function  IEHandle(Sender : TObject): HWnd;
    function  IEFocused(Sender : TObject): Boolean;
    procedure IEDeselect(Sender : TObject);
    procedure IESelectAll(Sender : TObject);
    function  IEGetSelection(Sender : TObject): TSelection;
    function  IEGetTextLen(Sender : TObject) : LongInt;
    procedure IEKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState); virtual;
    procedure IEMemoKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState); virtual;
    procedure IEMemoKeyPress(Sender : TObject; var Key: Char); virtual;
    procedure IEKeyPress(Sender : TObject; var Key: Char); virtual;
    procedure IEExit(Sender : TObject);
    function  InternalMoveIE : Boolean;
    function  CanEditShow: Boolean; override;
    function  CanEditModify: Boolean; override;
    procedure RowExit; override;
    procedure LayoutChanged; override;
    procedure TopLeftChanged; override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    function  AcquireFocus: Boolean;
    procedure LinkInplaceEdit(AControl: TControl);
    procedure DrawColumnCell(const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState); override;
    procedure DoOnColExit(sender : TObject; const fieldName : string);
    procedure DoOnColEnter(sender : TObject; const fieldName : string);
    procedure DoFillIdUnit(sender : TObject; const fieldName : string);
    procedure SetReadOnly(Value: Boolean); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState);override;
    procedure DoClearSelection;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    procedure RefreshInplaceEditors;
    procedure InplaceEditorsDestroy;
    procedure RefreshInplaceEditorsField;
    procedure DoExit; override;
    procedure SetFocus; override;
    procedure RefreshColumns;
    procedure Post;
    function State : TDataSetState;
    property InitialiseDone : boolean read fInitialiseDone write fInitialiseDone;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    procedure EndEdit;
    property ColumnReadOnly [aName : string]: Boolean write setColumnReadOnly;
  published
    property AutoCreateControls : boolean read FAutoCreateControls write SetAutoCreateControls;
    property UseHistoryCombobox : boolean read FUseHistoryCombobox write FUseHistoryCombobox;
    property ScrollBars;
    property ColorReadOnly : TColor read FColorReadOnly write SetColorReadOnly;
    property OnCloseUp : TNotifyEditEvent read FOnCloseup write FOnCloseUp;
  end;

implementation

uses
  Variants, Vcl.Imaging.jpeg,TypInfo,ComCtrls,
  HeCtn,constantes,
  SynEdit, SynDBEdit,
  SynHighlighterHtml, SynEditHighlighter, SynHighlighterXML,
  UdlgChoixDictio,IDDictios,DictiosCtrls,CtnDbCtrls,CtnSysTools,
  Dictios,ControlTools,CtnDbRadioGroup;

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


{-----------------------------------------------------------------------}
{------- TDBControlGridVert ----------------------------------------------}
{-----------------------------------------------------------------------}
constructor TDBControlGridVert.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  { Window proc de substitution pour les Inplace Edit }
//HE 2003  FInplaceEditInstance := MakeObjectInstance(IEWndProc);
  { Accepter de dropper des composants en conception sur la grille }
  AutoCreateControls := true;
  DefaultDrawing := false;
//  FColor := clWhite;
  FColorReadOnly := clWindow;
  { Liste des DBcontrols de la grille }
  IEList := TList.Create;
  FUseHistoryCombobox := true;
{$ifndef ver185}
  DrawingStyle := gdsGradient;
{$endif}
end;

destructor TDBControlGridVert.Destroy;
begin
  try
    IEList.Free;
  except
  end;
//HE 2003  FreeObjectInstance(FInplaceEditInstance);
  inherited Destroy;
end;

procedure TDBControlGridVert.setColumnReadOnly(aName : string; value :boolean);
var
  col : TColumn;

begin
  col := Columns.ColByName(aName);
  if col <> nil then
     begin
       if col.Field <> nil then
          col.Field.ReadOnly := value;
       setColorReadOnly (FColorReadOnly);
     end;
end;

procedure TDBControlGridVert.UpdateDataLinks(Control: TControl);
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

procedure TDBControlGridVert.CMControlListChange(var Message: TCMControlListChange);
begin
  inherited;
  if (csDesigning in ComponentState) and
     FInitialiseDone then
     begin
     with Message do
      if Inserting then
      begin
//      UpdateDataLinks(Control);
        // On peut aussi faire de la façon suivante :
        SetDataSourceProperty(Control, DataSource);
        // Il y a peut-être plus de chances qu'un DBControl appelle sa propriété 'DataSource'
        // plutôt qu'il réponde au message CM_GETDATALINK (apparu en Delphi 2)
      end;
  end;
end;

procedure TDBControlGridVert.Loaded;
// Après le chargement des propriétés persistantes
begin
  inherited Loaded;
//  DefaultRowHeight := DefaultRowHeight+3;
  FInitialiseDone := True;
end;

procedure TDBControlGridVert.LayoutChanged;
begin
  inherited LayoutChanged;
  if CurrentIE <> nil then
    InternalMoveIE;
  SetColorReadonly (FColorReadOnly);
  if AutoCreateControls then exit;
  if (Parent <> nil) and
     (Parent.ComponentState = []) then
       UpdateLinkInplaceEdit;
end;

procedure TDBControlGridVert.UpdateLinkInplaceEdit;
var
  i : Integer;
  c : TControl;

begin
  if (csDesigning in ComponentState) then Exit;
  { Parcourir la liste des controles de la grille
   (cad les controles dont la grille est le parent),
   et ajouter les DBControls adequats dans la liste. }
  if ControlCount = 0 then exit;

  i := 0;
(*
  repeat
    c := Controls[i];
    if GetDataFieldProperty(C) <> '' then
       begin
         LinkInplaceEdit(C);
         C.Visible := false;
         C.Parent := Parent;
       end
     else
       inc(i);
  until ((ControlCount = 0) or (i>=ControlCount));
*)
(*
  for i := ControlCount -1 downto 0 do
    { Rechercher le nom du champ du DBcontrol. S'il est non vide,
      on considère que le DBcontrol est à prendre en compte.
      On pourrait faire aussi :
      -  Test du DataSource par le message CM_GETDATALINK }
    if GetDataFieldProperty(Controls[i]) <> '' then
       begin
         LinkInplaceEdit(Controls[i]);
         // On initialise le controle à non visible
         Controls[i].Visible := false;
         { On le change de parent :
           - il ne sera pas repris en compte par un UpdateLinkInplaceEdit ultérieur
           - si on le laisse avec la grille comme parent, la mise à jour des données
             ne se fait pas correctement entre le DBcontrol et la grille. }
         c := Controls[i];
         c.Parent := nil;
         C.Parent := Parent;
       end;
*)
end;

procedure TDBControlGridVert.LinkInplaceEdit(AControl: TControl);
begin
  { Ajouter le DBControl dans la liste }
  IEList.Add(AControl);
  { Hooker les évènements OnKeyDown, OnKeyPress et OnExit du DBControl.
    Pas de précautions car ces évènements n'ont pas de raison d'être instanciés
    pour un InplaceEditeur (Il faut le faire au niveau de la grille).}

  if not (AControl is TCtnDBMemo) and not (AControl is TDBSynEdit) and not (AControl is TDBRichEdit)then
     begin
       TPublicWinControl(AControl).OnKeyDown := IEKeyDown;
       TPublicWinControl(AControl).OnKeyPress := IEKeyPress;
     end
   else
     begin
       TPublicWinControl(AControl).OnKeyDown := IEMemoKeyDown;
       TPublicWinControl(AControl).OnKeyPress := IEMemoKeyPress;
     end;
  TPublicWinControl(AControl).OnExit := IEExit;
end;

function TDBControlGridVert.SelectedFieldName(AField : TField) : string;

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

procedure TDBControlGridVert.SetAutoCreateControls (value : boolean);
begin
  FAutoCreateControls := value;
  if Value then
     ControlStyle := ControlStyle-[csAcceptsControls]
   else
    { Accepter de dropper des composants en conception sur la grille }
    ControlStyle := ControlStyle + [csAcceptsControls];
end;


function TDBControlGridVert.InplaceEditByField(AField : TField) : TWinControl;
var
  AFieldName : string;

begin
  AFieldName := SelectedFieldName (AField);
  Result := InplaceEditByFieldName (AFieldName);
end;

function TDBControlGridVert.InplaceEditByFieldName(AFieldName : string) : TWinControl;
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

function TDBControlGridVert.GetInplaceEditor(AField : TField) : TWinControl;
begin
  { Rechercher le DBControl qui doit gérer l'édition du champ AField.
    Ne le rend que si le controle est Enabled. }
  InplaceEditorsCreate;
  Result := InplaceEditByField (AField);
  if (Result <> nil) and not (Result.Enabled) then
    Result := nil;
end;

procedure TDBControlGridVert.DoClearSelection;
begin
  SendMessage(Handle, WM_CLEAR, 0, 0);
end;

procedure TDBControlGridVert.CopyToClipboard;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
end;

procedure TDBControlGridVert.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TDBControlGridVert.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TDBControlGridVert.EndEdit;
begin
  IEHide;
end;

procedure TDBControlGridVert.IEHide;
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

procedure TDBControlGridVert.DoExit;
begin
  RowExit;
  inherited DoExit;
end;

procedure TDBControlGridVert.SetReadOnly(Value: Boolean);
begin
  inherited SetReadOnly (value);
  if Value then
     IEExit (CurrentIE);
end;

procedure TDBControlGridVert.RowExit;
begin
  { Cacher l'éditeur en sortie de ligne }
  IEHide;
  inherited RowExit;
end;

procedure TDBControlGridVert.TopLeftChanged;
// La cellule Haut/Gauche a changé
begin
  inherited TopLeftChanged;

  // Si un DB éditeur, le repositionner
  if EditorMode then
    InternalMoveIE;
end;

function TDBControlGridVert.CanEditModify: Boolean;
begin
  { Rend True si la colonne est éditable }
  Result := False;
  if not ReadOnly and Datalink.Active and not Datalink.Readonly then
    with Columns[SelectedIndex] do
      if (not ReadOnly) and Assigned(Field) and Field.CanModify
        and (not Field.IsBlob or Assigned(Field.OnSetText)
        or (GetInplaceEditor(SelectedField) <> nil) ) then
      begin
        Datalink.Edit;
        Result := Datalink.Editing;
        if Result then Datalink.Modified;
      end;
end;

function TDBControlGridVert.GridCanFocus : Boolean;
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

procedure TDbControlGridVert.SetColorReadOnly (value :TColor);
var
  i : integer;

begin
//  if Value = FColorReadOnly then exit;
  FColorReadOnly := Value;
  for i := 0 to Columns.Count-1 do
  if Assigned (Columns[i].Field) then
     begin
       if Columns[i].Field.ReadOnly then
          Columns [i].Color := FColorReadOnly
        else
          Columns [i].Color := color;
     end;
end;

function TDBControlGridVert.InternalMoveIE : Boolean;
// Affiche l'éditeur associé au champ courant et rend True.
// Rend False si la colonne n'est pas gérée par un DBControl.
{$include DbGridPlusIEMOVE.pas}


function TDBControlGridVert.CanEditShow: Boolean;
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

function TDBControlGridVert.IEHandle(Sender : TObject) : HWnd;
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

function  TDBControlGridVert.IEFocused(Sender : TObject): Boolean;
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

(*
procedure TDBControlGridVert.IEWndProc(var Message: TMessage);
begin
  { Pour pouvoir capturer la touche Tab tapée dans le DBControl, il faut
    installer notre propre WindowProc sur l'inplace editeur.}
  with Message do
  begin
    case Msg of
      CN_KEYDOWN :
      begin
        case TWMKeyDown(Message).CharCode of
          VK_ESCAPE : Result := 0;
          VK_TAB, VK_UP, VK_DOWN, VK_PRIOR, VK_NEXT,
          VK_LEFT, VK_RIGHT, VK_HOME, VK_END,
          VK_RETURN:
            Result := 0;
          VK_F2:
            IEHide;
        else
//HE 2003          Result := CallWindowProc(IEPrevProc, IEHandle(CurrentIE), Msg, wParam, lParam);
        end;
      end;
    else
//HE 2003      Result := CallWindowProc(IEPrevProc, IEHandle(CurrentIE), Msg, wParam, lParam);
    end;
  end;
end;
*)

procedure TDBControlGridVert.IEExit(Sender : TObject);
// WMSetFocus et WMKillFocus posent problème quand le focus provient/va vers un DBControl :
// Sortie du DB éditeur, on le cache si nécessaire
var
  OnExitTmp : TNotifyEvent;

begin
  if Sender is TWinControl then
    if not (dgAlwaysShowEditor in Options) and
//       not ((Screen.ActiveControl = Self) or (CurrentIE <> nil)) then
       ((Screen.ActiveControl <> Self) or (CurrentIE <> nil)) then
    begin
      DoOnColExit (Sender, GetDataFieldProperty(Sender));
      InvalidateRect(Selection);
      HideEditor;
      CurrentIE := nil;
      OnExitTmp := TPublicWinControl(Sender).OnExit;
      try
        TPublicWinControl(Sender).OnExit := nil;
        TWinControl(Sender).Visible := False;
      finally
        TPublicWinControl(Sender).OnExit := OnExittmp;
      end;
      DoExit;
    end;
end;

procedure TDBControlGridVert.IESelectAll(Sender : TObject);
// Select All dans le DBcontrol
begin
  if Sender is TDBSynEdit then
  else
  if Sender is TCtnDBMemo then
  else
  if Sender is TDBRichEdit then
  else
  if Sender is TCustomEdit then
     TCustomEdit(Sender).SelectAll
  else
  if Sender is TCustomMaskEdit then
     TCustomMaskEdit(Sender).SelectAll
  else
  if Sender is TDBHistoryComboBox then
     begin
       TDBHistoryComboBox(Sender).SelStart := 0;
       TDBHistoryComboBox(Sender).SelLength := Longint($FFFFFFFF);
       TDBHistoryComboBox(Sender).SelText := TDBHistoryComboBox(Sender).Text;
       TDBHistoryComboBox(Sender).SelectAll
     end
  else
  if Sender is TCustomComboBox then
     TCustomComboBox(Sender).SelectAll;
end;

procedure TDBControlGridVert.IEDeselect(Sender : TObject);
// DeSelect dans le DBcontrol
begin
  if (Sender is TWinControl) then
    SendMessage(TWinControl(Sender).Handle, EM_SETSEL, $7FFFFFFF, Longint($FFFFFFFF));
end;

function TDBControlGridVert.IEGetTextLen(Sender : TObject) : LongInt;
// Longueur du texte dans le DBcontrol
begin
  Result := 0;
  if (Sender is TWinControl) then
    Result := SendMessage(TWinControl(Sender).Handle, WM_GETTEXTLENGTH, 0, 0);
end;

function TDBControlGridVert.IEGetSelection(Sender : TObject): TSelection;
// Texte sélectionné dans le DBcontrol
begin
  Result.StartPos := 0;
  Result.EndPos := 0;
  if (Sender is TCustomEdit) then
    SendMessage(TCustomEdit(Sender).Handle, EM_GETSEL, Longint(@Result.StartPos), Longint(@Result.EndPos))
  else
    Result.EndPos := IEGetTextLen(Sender);
end;

procedure TDBControlGridVert.KeyDown(var Key: Word; Shift: TShiftState);
begin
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
    end;

  if (chr(Key) in [#32..#255]) and
//  CanEditAcceptKey(chr(Key)) and
     not (Key in [VK_INSERT,VK_F1,VK_F3..VK_F12,VK_UP, VK_LEFT,
          VK_RIGHT,VK_PRIOR, VK_DOWN, VK_NEXT, VK_HOME, VK_END]) then
     begin
       EditorMode := True;
       if CurrentIE = nil then
          InternalMoveIE;
     end;

  inherited KeyDown (Key,Shift);

  if CurrentIE <> nil then
     begin
       if (Key <> vk_f2) and (not (CurrentIE is TCtnDBMemo)) then
          PostMessage(CurrentIE.Handle, WM_KEYDOWN, Key, 0);
     end;
end;

procedure TDBControlGridVert.IEKeyPress(Sender : TObject; var Key: Char);
// Comportement du KeyPress du DBControl : Passer les touches appropriées à la grille.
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

procedure TDBControlGridVert.IEKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState);
// Comportement du KeyDown du DBControl : Passer les touches appropriées
// à la grille.
var
  i,j : integer;
  s2,s : string;
  field : Tfield;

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
        SendToParent;
      end;
    VK_INSERT:
      if Shift = [] then SendToParent
       else
      if (Shift = [ssShift]) and not CanEditModify then Key := 0;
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
      end;
    VK_TAB: if not (ssAlt in Shift) then
      SendToParent;
    VK_RETURN: if not (ssAlt in Shift) then
      begin
        if sender is TDBDicCombobox then
          TDBDicCombobox(sender).FillIdUnite;
        IEHide;
        if Datasource.Dataset.State = dsEdit then
;//           Datasource.Dataset.Post;
        Key := 0;
      end;
    else
      begin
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
            if (Sender is TDBDicComboBox) then
               begin
                 TDBDicComboBox(sender).Edit;
                 s := TDBDicComboBox(sender).ChercheItemLibelle;
                 if s <> '' then
                    TDBDicComboBox(sender).Text := s;
               end;
           end;

      end;
  end;

  if (Key = VK_DELETE) and not CanEditModify then Key := 0;

  if Key <> 0 then
     begin
       ParentEvent;
     end;
end;

procedure TDBControlGridVert.IEMemoKeyDown(Sender : TObject; var Key: Word; Shift: TShiftState);
// Comportement du KeyDown du DBControl : Passer les touches appropriées
// à la grille.
var
  i,j : integer;
  s2,s : string;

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
    VK_F2:
      begin
        ParentEvent;
        IEDeselect(Sender);
        if TWinControl(Sender).Focused then
           begin
             IEHide;
             Key := 0;
           end;
      end;
    VK_TAB: if not (ssAlt in Shift) then
      SendToParent;
    else
       if (Ctrl) then
          begin
            s := '';
            if ((Key = ord('d')) or (Key = ord('D'))) then
               begin
                 s := SelectionDictionnaire (TWinControl(sender),'','',diDicDictionnaireApplication,nil,',');
               end;
          end
        else
       if (Ctrl) and (ssShift	 in Shift) then
          begin
            s := '';
            if ((Key = ord('d')) or (Key = ord('D'))) then
               begin
                 s := SelectionDictionnaire (TWinControl(sender),'','',diDicDictionnaireApplication,nil,',');
               end
             else
            if ((Key = ord('k')) or (Key = ord('K'))) then
               begin
                 s := tagstr('keywords','');
               end
             else
            if ((Key = ord('p')) or (Key = ord('P'))) then
               begin
                 s := TagStr('public','');
               end
             else
            if ((Key = ord('a')) or (Key = ord('A'))) then
               begin
                 s := TagStr('author','');
               end
             else
            if ((Key = ord('r')) or (Key = ord('R'))) then
               begin
                 s := TagStr('private','');
               end
             else
            if ((Key = ord('i')) or (Key = ord('I'))) then
               begin
                 s := TagStr('index','');
               end
             else
            if ((Key = ord('f')) or (Key = ord('F'))) then
               begin
                 s := TagStr('folder','');
               end;

            if s <> '' then
               begin
                 if Sender is TCtnDBMemo then
                    begin
                      i := TCtnDBMemo(sender).SelStart;
                      j := TCtnDBMemo(sender).SelLength;
                      if j <> 0 then
                         begin
                           S2 := TCtnDBMemo(Sender).Field.AsString;
                           delete (s2,i,j);
                           Insert (S,S2,i+1);
                           TCtnDBMemo(Sender).Field.AsString := S2;
                         end
                       else
                         begin
                           S2 := TCtnDBMemo(Sender).Field.AsString;
                           Insert (S,S2,i+1);
                           TCtnDBMemo(Sender).Field.AsString := S2;
                         end;

                      TCtnDBMemo(sender).SetFocus;
                      TCtnDBMemo(sender).SelStart := i+length (s);
                    end
                  else
                    if Sender is TDBSynEdit then
                       begin
                         i := TDBSynEdit(sender).SelStart;
                         j := TDBSynEdit(sender).SelEnd-TDBSynEdit(sender).SelStart;
                         if j <> 0 then
                            begin
                              S2 := TDBSynEdit(Sender).Field.AsString;
                              delete (s2,i,j);
                              Insert (S,S2,i+1);
                              TDBSynEdit(Sender).Field.AsString := S2;
                            end
                          else
                            begin
                              S2 := TDBSynEdit(Sender).Field.AsString;
                              Insert (S,S2,i+1);
                              TDBSynEdit(Sender).Field.AsString := S2;
                            end;
                         TDBSynEdit(sender).SetFocus;
                         TDBSynEdit(sender).SelStart := i+length (s);
                       end
                  else
                    if Sender is TDBRichEdit then
                       begin
                         i := TDBRichEdit(sender).SelStart;
                         j := TDBRichEdit(sender).SelLength;
                         if j <> 0 then
                            begin
                              S2 := TDBRichEdit(Sender).Field.AsString;
                              delete (s2,i,j);
                              Insert (S,S2,i+1);
                              TDBRichEdit(Sender).Field.AsString := S2;
                            end
                          else
                            begin
                              S2 := TDBRichEdit(Sender).Field.AsString;
                              Insert (S,S2,i+1);
                              TDBrichEdit(Sender).Field.AsString := S2;
                            end;
                         TDBRichEdit(sender).SetFocus;
                         TDBRichEdit(sender).SelStart := i+length (s);
                       end;
               end;
          end;
  end;
end;

procedure TDBControlGridVert.IEMemoKeyPress(Sender : TObject; var Key: Char);
// Comportement du KeyPress du DBControl : Passer les touches appropriées à la grille.
var
  Selection: TSelection;

begin
  if not (Sender is TWinControl) then Exit;

  if (Key in [#32..#255]) and not CanEditAcceptKey(Key) then
  begin
    Key := #0;
    MessageBeep(0);
  end;
  case Key of
    #9, #27: Key := #0;
(*
    #13:
    begin
      Selection := IEGetSelection(Sender);
      if (Selection.StartPos = 0) and (Selection.EndPos = IEGetTextLen(Sender)) then
        IEDeselect(Sender)
      else
        IESelectAll(Sender);
      Key := #0;
    end;
*)
  end;
end;


procedure TDBControlGridVert.LinkActive(Value: Boolean);
begin
  if AutoCreateControls then
     InplaceEditorsDestroy;
  inherited LinkActive (value);
end;

procedure TDBControlGridVert.InvalidateRect(ARect: TGridRect);
// Invalidate d'une sélection de cellules
var InvalidRect: TRect;
begin
  if not HandleAllocated then Exit;
  InvalidRect := BoxRect(ARect.Left, ARect.Top, ARect.Right, ARect.Bottom);
  Windows.InvalidateRect(Handle, @InvalidRect, False);
end;

function TDBControlGridVert.AcquireFocus: Boolean;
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

procedure TDBControlGridVert.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
// Mouse down :
// Shunter AcquireFocus.
// Au niveau de TCustomGrid, mouse down cherche à obtenir le focus pour la grille. Il faut la lui
// laisser, on utilise IENoFocus qui indique au DBControl de temporairement ne pas prendre le focus.
var LAcquireFocus : Boolean;

begin
  if not AcquireFocus then Exit;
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

procedure TDBControlGridVert.WMVScroll(var Message: TWMVScroll);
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


procedure TDBControlGridVert.CMExit(var Message: TMessage);
begin
  // Si on va vers un éditeur de la grille,
//  il ne faut pas effectuer le CancelOnExit
  if Screen.ActiveControl <> CurrentIE then
     begin
       IEHide;
       inherited;
     end;
end;

procedure TDBControlGridVert.WMSize(var Message: TWMSize);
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

procedure TDBControlGridVert.DrawColumnCell(const Rect: TRect; DataCol: Integer; Column: TColumn; State: TGridDrawState);
var
  DisplayValue : string;
  IE : TWinControl;
  IEPrev : TWinControl;
  Libelle  : string;
  IDLibelle : longint;
  IDMasterDic : longint;
  DoWriteText : boolean;
  HiddenLines: TStringList;
  DrawPict: TPicture;
  JpPict: TJPegImage;
  bs: TStream;
  CtnM : TCustomCtnObject;
  Attr : TAttribute;
  InfoCtn : TFieldInfo;
  Drawcolor : TColor;
  ARect: TRect;
  CtnFontTmp : TCtnFont;
  FontTmp : TFont;

  const
  ColorWidth = 22;

begin
  DisplayValue := '';
  DoWriteText := true;
  if Assigned(Column.Field) then
     begin
       if Column.Field.Required then
          begin
            if (Column.Field.AsString ='') then
                begin
                  if Column.Title.Color <> clRed then
                     begin
                       Column.Title.Color := clRed;
                       // Redessine le titre
                       self.InvalidateTitles;
                     end;
                end
              else
                begin
                  if Column.Title.Color <> clWindow then
                     begin
                       Column.Title.Color := clBtnFace;
                       // Redessine le titre
                       self.InvalidateTitles;
                     end;
                end;
          end
        else
          begin
            if Column.Title.Color <> clWindow then
               begin
                 Column.Title.Color := clBtnFace;
                 // Redessine le titre
                 self.InvalidateTitles;
               end;
          end;

       case Column.Field.DataType of
         ftMemo:
           begin
             IE := InplaceEditByField (Column.Field);
             if IE is TDBMemo then
                begin
             //             DisplayValue := Column.Field.AsString;
                  HiddenLines := TStringList.Create;
                  try
                    HiddenLines.Text := Column.Field.AsString;
                    WriteMemo( Canvas, HiddenLines, Rect);
                  finally
                    HiddenLines.Free;
                  end;
                  exit;
                end
              else
             if IE is TDBSynEdit then
                begin
                  HiddenLines := TStringList.Create;
                  try
                    HiddenLines.Text := Column.Field.AsString;
                    WriteMemo( Canvas, HiddenLines, Rect);
                  finally
                    HiddenLines.Free;
                  end;
                  exit;
                end
              else
             if IE is TDBRichEdit then
                begin
                  HiddenLines := TStringList.Create;
                  try
                    HiddenLines.Text :=  TDBRichEdit(IE).lines.text;
                    WriteMemo( Canvas, HiddenLines, Rect);
                  finally
                    HiddenLines.Free;
                  end;
                  exit;
                end;
           end;
         ftGraphic:
           begin
             CtnM := GetCtnObjectFromDatasource (Datasource);
             if Assigned (CtnM) then
                begin
                  Attr := CtnM.GetCtnDatasetAttributesField (Column.Field);
                  if Assigned (Attr) then
                     begin
                       InfoCtn := Attr.Owner.FieldInfoByName (Column.Field.FieldName);
                       if InfoCtn.RealType = fldRJPEG then
                          begin
                            if Assigned(Column.Field) and Column.Field.IsBlob then
                               begin
                                 bs:= Datalink.DataSet.CreateBlobStream(tblobfield(Column.Field),bmread);
                                 if Assigned (bs) then
                                 if bs.Size > 0 then
                                    begin
                                      jppict := TJpegImage.Create;
                                      try
                                        Jppict.LoadFromStream (Bs);
                                        Canvas.StretchDraw( Rect, JpPict);
                                      finally
                                        JpPict.Free;
                                        Bs.Free;
                                      end;
                                    end
                                  else
                                    begin
                                      Canvas.FillRect ( Rect);
                                      DisplayValue := Column.Field.DisplayText;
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
             Try
              DrawPict := TPicture.Create;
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
                  Attr := CtnM.GetCtnDatasetAttributesField (Column.Field);
                  if Assigned (Attr) then
                  begin
                  InfoCtn := Attr.Owner.FieldInfoByName (Column.Field.FieldName);
                  if InfoCtn.RealType = fldRcolor then
                     begin
                       DrawColor := TColor(Column.Field.AsInteger);
                       ARect := Rect;
                       Inc(ARect.Top, 2);
                       Inc(ARect.Left, 4);
                       Dec(ARect.Bottom, 2);
                       Canvas.FillRect(Rect);
                       IE := InplaceEditByField (Column.Field);
(*
                       if IE is TDBColorComboBoxEx then
                          begin
                            if TDBColorComboBoxEx(IE).ShowStyle = ssOnlyColor then  // Mostrar sólo color
                               Dec(ARect.Right, 4)
                             else                              // Mostrar color y texto
                               begin
                                 ARect.Right := ARect.Left + ColorWidth;
                                 Canvas.TextOut(ARect.Right + 8, ARect.Top, TDBColorComboBoxEx(IE).Items[TDBColorComboBoxEx(IE).IndexOfColor (DrawColor)]);
                               end;
*)
                               // Dibuja el cuadro del elemento con el color especificado en "Index"
                            with Canvas do
                            begin
                              Brush.Color := DrawColor;
                              with ARect do
                                Rectangle(Left, Top, Right, Bottom);
                            end;
//                        end;
                     end
                   else
                     DisplayValue := Column.Field.DisplayText;
                   end;
                end
              else
                DisplayValue := Column.Field.DisplayText;
           end;
         ftDate,ftDateTime :
           begin
             if Column.Field.Value = null then
                DisplayValue := sNondefinie
              else
                begin
                  if Column.Field.AsDateTime = 0.0 then
                     DisplayValue := sNondefinie
                   else
                     DisplayValue := Column.Field.DisplayText;
                end;
           end;
         else
          DisplayValue := Column.Field.DisplayText;
       end; //case
(*
       if Column.Field.FieldName = 'IdObjNiveau' then
          ShowMessage (IntToStr (Datasource.Dataset.FieldByName ('IdObjNiveau').AsInteger));
*)
     end;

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
                                            case TDBDicComboBox(IEPrev).Field.dataType of
                                               ftDate,ftDateTime :
                                                 begin
                                                   IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee],cLangage,0, yearToString(TDBDicComboBox(IEPrev).Field.AsDatetime),Dictionnaires.Databasename);
                                                   IDMasterDic := GetIDSousDicFromID (IDLibelle);
                                                 end
                                               else
                                                if StoreID then
                                                   begin
                                                     try
                                                       IDLibelle := TDBDicComboBox(IEPrev).Field.AsInteger;
                                                       IDMasterDic := GetIDSousDicFromID (IDLibelle);
                                                     except
      //                                                 IDLibelle := 0;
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
                                     IDDictionary := IDMasterDic;
                                   end;

                                try
                                  case Column.Field.dataType of
                                     ftDate,ftDateTime :
                                       begin
                                         IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee],cLangage,0, yearToString(Column.Field.AsDateTime),Dictionnaires.Databasename);
                                         DisplayValue := yearToString(Column.Field.AsDateTime);
                                       end
                                     else
                                       begin
                                         IDLibelle := Column.Field.AsInteger;
                                         DisplayValue := _GetTextFromID (IDLibelle);
                                       end;
                                  end;
                                except
                                  DisplayValue := '##ERR';
                                end;
                              end;
                         end
                       else
                         try
                          case Column.Field.dataType of
                             ftDate,ftDateTime :
                               begin
                                 IDLibelle := dictionnaires.LibelletoId (idDic[diDicListeAnnee],cLangage,0, yearToString(Column.Field.AsDateTime),Dictionnaires.Databasename);
                                 DisplayValue := yearToString(Column.Field.AsDateTime);
                               end
                             else
                               begin
                                 IDLibelle := Column.Field.AsInteger;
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
              UseRightToLeftAlignmentForField(Column.Field, Column.Alignment));
            with TDBCtnObjectCheckBox (IE) do
            begin
              if not (CsDesigning in self.ComponentState) then
                 DoWriteText := false;
              Indicators.BkColor := FixedColor;
              Indicators.Draw(Canvas, Rect.Left,
                 ((Rect.Top + Rect.Bottom - Height+1) shr 1), word (Checked));
            end;
          end
        else
       if IE is TDBCtnFontLookup then
          begin
						with TDBCtnFontLookup (IE) do
						begin
								DisplayValue := Column.Field.DisplayText;

							if Column.Field.DisplayText <> '' then
								 begin
									 CtnFontTmp := StringToComponent(Column.Field.DisplayText) as TCtnFont;
									 if CtnFontTmp <> nil then
											begin
												FontTmp := TFont.Create;
												try
													FontTmp.Assign (Canvas.font);
													Canvas.Font.Assign (CtnFontTmp.Font);
													DisplayValue := Canvas.Font.Name;
													WriteText(Canvas, Rect, 2, 2, DisplayValue, Column.Alignment,
																UseRightToLeftAlignmentForField(Column.Field, Column.Alignment));
													DoWriteText := false;
												finally
													CtnFontTmp.Free;
													Canvas.Font.Assign (FontTmp);
													FontTmp.Free;
												end;
											end;
								 end;
						end;
					end;
		 end;

  if DoWriteText then
     WriteText(Canvas, Rect, 2, 2, DisplayValue, Column.Alignment,
              UseRightToLeftAlignmentForField(Column.Field, Column.Alignment));
  inherited DrawColumnCell (Rect,Datacol,Column,State);
end;

procedure TDBControlGridVert.RestoreOldValue;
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

procedure TDBControlGridVert.StoreOldValue;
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

procedure TDBControlGridVert.RefreshInplaceEditors;
begin
  if AutoCreateControls then
     begin
       InplaceEditorsDestroy;
       InplaceEditorsCreate;
     end;
end;

procedure TDBControlGridVert.InplaceEditorsCreate;
var
  AColumn : TColumn;
{$include DbGridControlPlus.pas}

procedure TDBControlGridVert.InplaceEditorsDestroy;
var
  i : Integer;
  IE : TWinControl;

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
         SetDataFieldProperty(IE,'');
         IE.Parent := nil;
         IE.Free;
       end;
       FIEditorsCreate := false;
       IEList.Clear;
       CurrentIE := nil;
       EndUpdate;
     end;
end;

procedure TDBControlGridVert.RefreshInplaceEditorsField;
var
  i : Integer;
  IE : TWinControl;
  s : string;

begin
  if not FAutoCreateControls then exit;
  if not FIEditorsCreate then exit;
  if (csDesigning in ComponentState) then exit;
     begin
       BeginUpdate;
       for i := 0 to IEList.Count-1 do
       begin
         IE := IEList.Items [i];
         s := GetDataFieldProperty (IE);
         SetDataFieldProperty(IE,'');
         SetDataFieldProperty(IE,S);
       end;
       EndUpdate;
     end;
end;

procedure TDBControlGridVert.DoFillIdUnit(sender : TObject; const fieldName : string);
var
  CtnM : TCustomCtnObject;
//  Attr : TAttribute;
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

procedure TDBControlGridVert.DoOnColEnter(sender : TObject; const FieldName : string);
begin
  if Assigned (OnRowEnter) then
     OnRowEnter (Sender);
end;

procedure TDBControlGridVert.SetFocus;
var
  F : TForm;

begin
  inherited SetFocus;
  F := GetActiveForm (self);

  if Assigned (F) then
     SendMessage (F.Handle,WM_EnterControl,0,longint(Handle));
end;

procedure TDBControlGridVert.DoOnColExit(sender : TObject; const fieldName : string);
begin
  if sender is TDBTableLookup then exit;

  Post;
  doFillIdUnit(sender,fieldname);

  if Assigned (FOnCloseUp) then
     FOnCloseUp (Sender, GetDataFieldProperty(Sender));
end;

procedure TDBControlGridVert.CBNCloseUp(var Message: TMessage);
var
  Sender : TObject;

begin
  Sender := TObject(Message.LParam);
  if (Sender = nil) and not (currentie is TDBTableLookup) then
     Sender := CurrentIE;

  doFillIdUnit(sender,GetDataFieldProperty(Sender));

  if sender is TDBLookup then
     begin
       if TDBLookup (sender).modalResult= mrOk then
          if Assigned (FOnCloseUp) then
             FOnCloseUp (Sender, GetDataFieldProperty(Sender));
       TDBLookup (sender).modalResult:= mrNone;
     end
   else
  if Sender is TObject then
     if Assigned (FOnCloseUp) then
        FOnCloseUp (Sender, GetDataFieldProperty(Sender));
//     DoOnColExit (sender, GetDataFieldProperty(Sender));
end;

procedure TDBControlGridVert.WriteMemo( Canvas: TCanvas; Text: TStringList; Limitation: TRect);
var XOffSet, YOffset, FontHeight, TextWidth, CurrentLine, MaxWidth, MaxHeigth: Integer;
    OneWord, Line: String;
begin
  FontHeight := Canvas.TextHeight( Text.Text );
  XOffSet := 2 + Limitation.Left;
  YOffset := 2 + Limitation.Top;
  MaxWidth := Limitation.Right;
  MaxHeigth := Limitation.Bottom - FontHeight;
  CurrentLine := 0;
  Canvas.FillRect(Limitation);
  If Text.Text = '' then Exit;
  While (MaxHeigth - (YOffSet + 2)) > 0 do
  begin
    Line := Text.Strings[CurrentLine];
    While Line <> '' do
    begin
      If Pos(#32, Line) > 0 then
         begin
           OneWord := Copy(Line, 1, Pos(#32, Line));
           Delete( Line, 1, Pos(#32, Line));
         end
       else
         begin
           OneWord := Line;
           Line := '';
         end;
       TextWidth := Canvas.TextWidth(OneWord);
       If MaxWidth - (TextWidth+XOffSet) > 0 then
          begin
            Canvas.TextOut( XOffSet, YOffSet, OneWord );
            Inc( XOffSet, TextWidth);
          end
        else
          begin
            XOffSet := 2 + Limitation.Left;
            Inc( YOffset, FontHeight);
            If (MaxHeigth - (YOffSet + 2)) < 0 then exit;
          end;
    end;
    XOffSet := 2+ Limitation.Left;
    Inc(CurrentLine, 1);
    Inc(YOffset, FontHeight);
    If CurrentLine >= Text.Count then Exit;
  end;
end;

procedure TDBControlGridVert.Post;
begin
  if Datasource = nil then exit;
  if Datasource.Dataset = nil then exit;
  if Datasource.Dataset.State in [dsEdit,dsInsert] then
     Datasource.Dataset.Post;
end;

function TDBControlGridVert.State : TDataSetState;
begin
  Result := dsInactive;
  if Datasource = nil then exit;
  if Datasource.Dataset = nil then exit;
  Result := Datasource.Dataset.State;
end;

procedure TDBControlGridVert.RefreshColumns;
var
  CtnM : TCustomCtnObject;
  i : integer;
  Attr : TAttribute;
  c : TColumn;
  NewCol : boolean;

begin
  if IsDatasetCtnDataset (Datasource) then
     begin
       CtnM := GetCtnObjectFromDatasource (Datasource);
       if Assigned (CtnM) then
          begin
            NewCol := false;
            for i := 0 to CtnM.AttributesCount -1 do
            begin
              Attr := CtnM.Attributes[i];
              if Attr is TAttributeEx then
                 begin
                   c := Columns.ColByName (Attr.Name);
                   if c = nil then
                      begin
                        c := Columns.Add;
                        NewCol := true;
                      end;
                   c.FieldName := Attr.Name;
                   c.Title.Caption := Attr.FieldInfo.DisplayLabel;
                   c.ReadOnly := Attr.FieldInfo.ReadOnly;
                 end;
            end;
            if NewCol then
               begin
                 CtnM.RefreshCtnDatasetAttributes;
                 RefreshInplaceEditors;
               end;
          end;
        SetColorReadonly (FColorReadOnly);
     end;
end;


(*

type
Tcellstyle=(csRaised,csLowered,csNone);

type
  TBSDBGrid = class(TDBGrid)
  private
    Fcellstyle:Tcellstyle;
    FOnMouseDown:TMouseEvent;
    FOnMouseUp:TMouseEvent;
    procedure setcellstyle(value:Tcellstyle);
  protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure DrawCell(ACol, ARow: Longint;ARect: TRect; AState: TGridDrawState); override;
  public
    gridrow:longint;
    gridcol:longint;
    constructor Create(AOwner : TComponent); override;
    destructor destroy; override;
  published
    property Cellstyle:tcellstyle read fcellstyle write setcellstyle;
    property OnMouseDown read FOnMouseDown write FOnMouseDown;
    property OnMouseUp read FOnMouseUp write FOnMouseUp;
  end;

procedure Register;

implementation

constructor TBSDBGrid.Create(AOwner : TComponent);
begin
inherited Create(AOwner);
color:=clBtnFace;
cellstyle:=csNone;
end;

procedure TBSDBGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var p1,p2:Tcolor;

procedure drawrect;
begin
with ARect do
  begin
  Canvas.Pen.Color :=p1 ;
  Canvas.PolyLine([Point(Left+1, Bottom - 1), Point(Left+1, Top), Point(Right, Top)]);
  Canvas.Pen.Color :=p2;
  Canvas.PolyLine([Point(Left+1, Bottom - 1), Point(right,bottom-1), Point(Right, Top)]);
  end;
end;

procedure cellraised;
begin
p1:=clWindow;
p2:=clBtnShadow;
drawrect;
end;

procedure celllowered;
begin
p2:=clWindow;
p1:=clbtnshadow;
drawrect;
end;

begin
inherited DrawCell(ACol, ARow,ARect,AState);
gridrow:=arow;
gridcol:=acol;
  case fcellstyle of
  csraised:       cellraised;
  cslowered:      celllowered;
  end
end;


procedure TBSDBGrid.Setcellstyle(Value:Tcellstyle);
begin
if (fcellstyle<>value) then fcellstyle:=value;
if (csDesigning in componentstate) then invalidate;
end;

procedure TBSDBGrid.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(FOnMouseDown) then FOnMouseDown(Self, Button, Shift, X, Y);
  inherited MouseDown(Button, Shift, X, Y);
end;

procedure TBSDBGrid.MouseUp(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Assigned(FOnMouseUp) then FOnMouseUp(Self, Button, Shift, X, Y);
  inherited MouseUp(Button, Shift, X, Y);
end;

destructor TBSDBGrid.destroy;
begin
inherited destroy;
end;

procedure Register;
begin
RegisterComponents('BSoft', [TBSDBGrid]);
end;


*)

initialization
  RegisterClass(TDBControlGridVert);
end.

