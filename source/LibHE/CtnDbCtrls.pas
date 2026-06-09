{ 05/06/2016 23:10:54 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 26/06/2015 21:41:04 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.64.42)  }
{ 16/05/2015 23:58:58 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.50)  }
{ 05/05/2014 00:11:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 21/04/2014 17:02:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 11/12/2013 22:58:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/09/2013 22:31:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 15/09/2013 21:47:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 06/07/2013 17:57:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/06/2013 17:28:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.41)  }
{ 25/06/2013 00:04:41 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/05/2013 22:18:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/12/2012 22:34:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/07/2012 22:57:09 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/11/2011 16:31:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/04/2011 22:33:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 19/06/2010 16:49:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 20:43:20 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:30 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/05/2010 22:02:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/03/2010 23:03:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/03/2010 22:45:07 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 21/02/2005 14:50:28 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{   PROJET : Objets containers
    unité CtnDbCtrls.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }

unit CtnDbCtrls;

{$INCLUDE Directives.pas}

{$R-}
{$ifdef Hectorlib}
//error   directive noproxydlg manquante
{$endif}
interface

uses
  Windows, Classes, StdCtrls, DB,Controls, Messages, SysUtils,
  Forms, Graphics, Menus, Buttons, DBGrids, Grids, DBCtrls,
{$ifndef UseSoapOnly}
{$ifdef UseFIBPlus}
   CtnFibDB,FIBDataSet, pFIBDataset,
{$elseif UseFib}
{$ifend}

{$else}
{$endif}
   MemoryDataset,
   JvDbControls,
   Mask,CommCtrl,ComCtrls,
//   jvSpin,
  JvDBSpinEdit,
  BMDDBSpinEdit,
  HeCtn;

type
  TCtnDBSpinEdit= class(TJvDBSpinEdit);
//  TCtnDBSpinEdit= class(TBMDDBSpinEdit);

type
  TRXDBCalcEdit = class (TJvDBCalcEdit)
  ;

type
  TCtnJvDBCalcEdit = class(TJvDBCalcEdit)
  protected
    procedure HidePopup; override;
  end;

type
  TDBDisplayLabel = class (TCustomLabel)
  private
    FDBControl : TWinControl;
    FCtrlDataLink : TFieldDatalink;
    FOnDataChange : TNotifyEvent;
    FOnFieldDataChange : TFieldNotifyEvent;
    FOnEditingChange : TNotifyEvent;
    FOnUpdateData : TNotifyEvent;
    procedure SetDBControl (value : TWinControl);
    procedure DataChange(Sender: TObject);
    procedure EditingChange(Sender: TObject);
    procedure UpdateData(Sender: TObject);
    function GetField : TField;
  protected
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Change;
  public
   destructor Destroy; override;
  published
    property DBControl : TWinControl read FDBControl write SetDBControl;
    property Align;
//    property Alignment;
    property AutoSize;
//    property Caption;
    property Color;
    property DragCursor;
    property DragMode;
    property Enabled;
//    property FocusControl;
    property Font;
    property ParentColor;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowAccelChar;
    property ShowHint;
    property Transparent;
    property Layout;
    property Visible;
    property WordWrap;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnEndDrag;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;

type
{ TLookup }
  TCustomLookup = class(TCustomMaskEdit)
//  TCustomLookup = class(TCustomLabel)
  private
    FBtnControl: TWinControl;
    FButton: TSpeedButton;
(*
    FClearBtnControl: TWinControl;
    FClearButton: TSpeedButton;
*)
    FOnDropDown: TNotifyEvent;
    fCanEditText : Boolean;
    procedure SetEditRect;
    procedure WMSize(var Message: TWMSize); message WM_SIZE;
    procedure CMEnabledChanged(var Message: TMessage); message CM_ENABLEDCHANGED;
    function getCanEditText: Boolean;
    procedure setCanEditText(const Value: Boolean);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    function EditCanModify: Boolean; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure DropDown; dynamic;
    property CanEditText : Boolean read getCanEditText write setCanEditText;
  published
    property AutoSelect;
    property Color;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
    property MaxLength;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly;
    property ShowHint;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnChange;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDropDown: TNotifyEvent read FOnDropDown write FOnDropDown;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;


{ TLookupButton }
  TLookupButton = class(TSpeedButton)
  protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  end;

  TClearButton = class(TSpeedButton)
  protected
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  end;

type
  TLookup = class (TCustomLookup)
  published
    property Text;
  end;

type
  TDBLookup = class (TCustomLookup)
  private
    FDataLink: TFieldDataLink;
    FCanvas: TControlCanvas;
    FAlignment: TAlignment;
    FFocused: Boolean;
    fModalResult : tModalResult;
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    function GetTextMargins: TPoint;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetFocused(Value: Boolean);
    procedure SetReadOnly(Value: Boolean);
    procedure WMCut(var Message: TMessage); message WM_CUT;
    procedure WMPaste(var Message: TMessage); message WM_PASTE;
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
  protected
    procedure DataChange(Sender: TObject); virtual;
    procedure UpdateData(Sender: TObject); virtual;
    procedure Change; override;
    function EditCanModify: Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure Reset; override;
    procedure DoCloseUp (sender : TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    procedure SetLookupPos (ADataList : TForm);
    procedure DoChange (sender : Tobject);
    procedure DropDown; override;
    property Modalresult: tModalResult read fModalResult write fModalResult;
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
  end;


type
  TDBCtnFontLookup = class (TDBLookup)
  private
  public
    procedure DropDown; override;
  end;

  TDBCtnColorLookup = class (TDBLookup)
  protected
    procedure DataChange(Sender: TObject); override;
    procedure UpdateData(Sender: TObject); override;
  public
    procedure DropDown; override;
  end;

type
//  TDBTableLookup = class(TJvDBComboEdit)
  TDBTableLookup = class(TDBLookup)
  private
    fKeyField : string;
    FLkupDataset : TDataset;
    FListFields : TList;
    fListFieldName : string;
    fDropDownRows : integer;
    FListActive: Boolean;
    fPopupList : TForm;
    fformClassName : string;
    fEnableAddItem : boolean;
    fEnableSearch : boolean;
    fAndSearchType : boolean;
    procedure SetListFieldName(const Value: string);
    procedure UpdateListFields;
    function GetCanEdit: boolean;
    procedure setCanEdit(const Value: boolean);
    function PrepareParams: boolean;
    procedure InternalDropDown;
    procedure setAndSearchType(const Value: boolean);
  protected
    procedure DropDown; override;
    procedure CBNCloseUp(var Message: TMessage); message CBN_CLOSEUP;
    property ListActive: Boolean read FListActive;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property LkupDataset : TDataset read FLkupDataset write FLkupDataset;
    procedure TransactionActive;
    function KeyValue : variant; virtual;
    procedure FreeForm;
    function ShowModal : tModalResult;
    property CanEdit : boolean read GetCanEdit write setCanEdit;
    procedure ShowFields;
    function SQLSearch (const ATableName,AliasTable : string) : string; virtual;
    function AddItem : boolean; virtual;
    procedure RefreshlkpDataset;
  published
    property KeyField : String read fKeyField write fKeyField;
    property ListField : String read fListFieldName write setListFieldName;
    property DropDownRows : integer read fDropDownRows write fDropDownRows;
//    property PopupList : Tform read fPopupList write fPopupList;
    property formClassName : String read fformClassName write fFormClassName;
    property EnableAddItem : boolean read fEnableAddItem write fEnableAdditem;
    property EnableSearch : boolean read fEnableSearch write fEnableSearch;
    property AndSearch : boolean read fAndSearchType write setAndSearchType;
  end;

type
  TCtnDBMemo = class (TDBMemo)
  protected
    procedure KeyPress(var Key: Char); override;
  end;


type
  TDBBitBtn = class(TBitBtn)
  private
    FDataLink: TFieldDataLink;
    FState: TButtonState;
    FDown: Boolean;
    procedure DataChange(Sender: TObject);
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);
    procedure UpdateData(Sender: TObject);
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure SetDown(Value: Boolean);
  protected
    procedure Change;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    property Down: Boolean read FDown write SetDown default False;
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property Ctl3D;
  end;

type
  TDBCtnObjectCheckBox = class (TDBCheckBox)
  private
    FIndicators: TImageList;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Indicators : TImageList read FIndicators;
  published
    property Ctl3D;
  end;

type
  TDBCtnObjectLookupComboBox = class(TDBLookupComboBox)
  private
    FListSource : TDatasource;
  protected
    procedure DoUpdate(Sender : TObject); virtual;
    procedure DoCloseUp (sender : TObject);
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property ListDatasource : TDatasource read FListSource write FListSource;
    property Ctl3D;
  end;

type
  TDBCtnLookupComboBox = class(TDBCtnObjectLookupComboBox)
  private
    FDataset : TCustomCtnDataset;
    function GetItemIndex : integer;
    function GetItemObject : TCustomCtnObject;
    procedure SetItemIndex (value : integer);
    procedure SetItemObject (value: TCustomCtnObject);
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    function InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean; virtual;
    property Dataset : TCustomCtnDataset read FDataset write FDataset;
    Property ItemIndex : integer read GetItemIndex write SetItemIndex;
    property ItemObject : TCustomCtnObject read GetItemObject write SetItemObject;
  end;

type
  TDBTableLookupComboBox = class(TDBCtnObjectLookupComboBox)
  private
    FLkupDataset : TDataset;
  protected
    procedure DropDown; override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property LkupDataset : TDataset read FLkupDataset write FLkupDataset;
    procedure TransactionActive;
  end;

  TDBQueryLookupComboBox = class(TDBCtnObjectLookupComboBox)
  private
    FLkupDataset : TDataset;
  protected
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    property LkupDataset : TDataset read FLkupDataset write FLkupDataset;
    procedure DropDown; override;
  end;

type
  TBoolFormat = (bfTrueFalse,bfYesNo,bfOnOff,bfByte);
  TBoolean = (btrue,bFalse,bNull);

  TDBBoolComboBox = class(TDBComboBox)
  private
     FBoolFormat:TBoolFormat;
     FValue:TBoolean;
     FAllowNull:Boolean;
     FOnCloseUp: TNotifyEvent;
  protected
     procedure CnCommand(var Message: TWMCommand); message CN_COMMAND;
  procedure ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer); override;
     procedure DoExit; override;
     procedure KeyPress(var Key: Char); override;
     procedure DblClick; override;
     procedure Change; override;
     procedure FillList(AFormat:TBoolFormat);
     procedure SetParent(AParent:TWinControl); override;
     procedure SetAllowNull(SetOn:Boolean);
     procedure SetBoolFormat(AFormat:TBoolFormat);
     procedure SetValue(AValue:TBoolean);
     procedure CloseUp;dynamic;
  public
     constructor Create(AOwner:TComponent); override;
     function ValueToText(AFormat:TBoolFormat):string;
     function IsTrue:Boolean;
     function IsNull:Boolean;
     procedure DoChange (sender : Tobject);
     procedure UpdateData(Sender: TObject);
  published
     property AllowNull:Boolean read FAllowNull write SetAllowNull;
     property BoolFormat:TBoolFormat read FBoolFormat write SetBoolFormat default bfTrueFalse;
     property Value:TBoolean read FValue write SetValue default bFalse;
     property Width default 65;
     property OnCloseUp : TNotifyEvent read FOnCloseUp write FOnCloseup;
  end;



function IndexOfStart(const SubString:string; AStringList:TStrings; IsSorted:Boolean):Integer;


procedure Register;

implementation

uses
  DBConsts,Dialogs,Themes,UMessages,
  CtnPropTools,CtnSysTools;

{$R CtnDbCtrls.res}

procedure Register;
begin
  RegisterComponents ('ContrôleBD',[TDBDisplayLabel,TCtnDBMemo,TDBTableLookup]);
end;


procedure TDBCtnFontLookup.DropDown;
var
  CtnFontTmp : TCtnFont;

begin
  inherited;
  with TFontDialog.Create (nil) do
  try
    if Text <> '' then
       begin
         CtnFontTmp := StringToComponent(Text) as TCtnFont;
         if CtnFontTmp <> nil then
            try
              Font.Assign(CtnFontTmp.Font);
            finally
              CtnFontTmp.Free;
            end;
       end;
    if Execute then
       begin
         CtnFontTmp := TCtnFont.create(nil);
         try
           CtnFontTmp.Font := Font;
           Text := ComponentToString(CtnFontTmp);
           UpdateData(self);
         finally
           CtnFontTmp.Free;
         end;
       end;
  finally
    Free;
  end;
end;

procedure TDBCtnColorLookup.DropDown;
begin
  inherited;
  with TColorDialog.Create (nil) do
  try
    Options:=[cdAnyColor];
    Color := self.color;
    CustomColors.Add ('ColorA='+IntToHex(color,4));
    if Execute then
       begin
         try
           self.color := color;
//           self.Text := inttostr (color);
           UpdateData(self);
         finally
         end;
       end;
  finally
    Free;
  end;
end;

procedure TDBCtnColorLookup.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
  begin
    if FAlignment <> FDataLink.Field.Alignment then
    begin
      EditText := '';  {forces update}
      FAlignment := FDataLink.Field.Alignment;
    end;

    if FFocused and FDataLink.CanModify then
      Color := FDataLink.Field.AsInteger
    else
    begin
      if FDataLink.Editing (*and FDataLink.FModified *)then
        Modified := True;
    end;
  end else
  begin
    FAlignment := taLeftJustify;
    if csDesigning in ComponentState then
      EditText := Name else
      EditText := '';
  end;
end;

procedure TDBCtnColorLookup.UpdateData(Sender: TObject);
begin
//  ValidateEdit;
  FDataLink.Field.AsInteger := self.Color;
end;

procedure TCtnJvDBCalcEdit.HidePopup;
begin
  inherited Hidepopup;
end;


{ TCustomLookup }
constructor TCustomLookup.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  AutoSize := False;
  FBtnControl := TWinControl.Create(Self);
  FBtnControl.Width := 18;
  FBtnControl.Height := 18;
  FBtnControl.Visible := True;
  FBtnControl.Parent := Self;
  FButton := TLookupButton.Create(Self);
  FButton.SetBounds(0, 0, FBtnControl.Width, FBtnControl.Height);
  FButton.Glyph.Handle := LoadBitmap(HInstance, 'DOTS');
  FButton.Visible := True;
  FButton.Parent := FBtnControl;
(*
  FClearBtnControl := TWinControl.Create(Self);
  FClearBtnControl.Width := 17;
  FClearBtnControl.Height := 17;
  FClearBtnControl.Visible := True;
  FClearBtnControl.Parent := Self;
  FClearButton := TClearButton.Create(Self);
  FClearButton.SetBounds(0, 0, FClearBtnControl.Width, FClearBtnControl.Height);
  FClearButton.Glyph.Handle := LoadBitmap(HInstance, 'DOTS');
  FClearButton.Visible := True;
  FClearButton.Parent := FClearBtnControl;
*)
  Height := 21;
end;

procedure TCustomLookup.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or ES_MULTILINE or WS_CLIPCHILDREN;
end;

procedure TCustomLookup.CreateWnd;
begin
  inherited CreateWnd;
  SetEditRect;
end;

procedure TCustomLookup.SetEditRect;
var
  Loc: TRect;
begin
  Loc.Bottom := ClientHeight + 1;  {+1 is workaround for windows paint bug}
  Loc.Right := FBtnControl.Left - 2;
  Loc.Top := 0;
  Loc.Left := 0;
  SendMessage(Handle, EM_SETRECTNP, 0, LongInt(@Loc));
end;

procedure TCustomLookup.WMSize(var Message: TWMSize);
begin
  inherited;
  FBtnControl.width := ClientHeight;
  FButton.width := ClientHeight;
  if NewStyleControls then
     FBtnControl.SetBounds(ClientWidth - FButton.Width, 0, FButton.Width, ClientHeight)
   else
     FBtnControl.SetBounds(ClientWidth - FButton.Width, 1, FButton.Width, ClientHeight - 1);
  FButton.Height := FBtnControl.Height;
  SetEditRect;
end;

procedure TCustomLookup.CMEnabledChanged(var Message: TMessage);
begin
  inherited;
  FButton.Enabled := Enabled;
end;

procedure TCustomLookup.DropDown;
begin
  if Assigned(FOnDropDown) then FOnDropDown(Self);
end;



function TCustomLookup.EditCanModify: Boolean;
begin
  Result := fCanEditText;
end;

function TCustomLookup.getCanEditText: Boolean;
begin
  Result := fCanEditText;
end;

procedure TCustomLookup.setCanEditText(const Value: Boolean);
begin
  fCanEditText := value;
end;

{ TLookupButton }
procedure TLookupButton.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseDown (Button, Shift, X, Y);
  with TDBLookup (Parent.Parent) do
  begin
    DropDown;
    if modalResult= mrOk then
       TControl(Self.Parent.Parent.Owner).Perform (cbn_closeup,0,longint (Self.Parent.Parent));
//  sendmessage (Parent.Handle,cbn_closeup,0,longint (Sender));
  end;
end;

{ TCancelButton }
procedure TClearButton.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseDown (Button, Shift, X, Y);
  with TLookup (Parent.Parent) do
    Clear;
end;

{ TDBLookup }

procedure ResetMaxLength(DBEdit: TDBLookup);
var
  F: TField;
begin
  with DBEdit do
  if (MaxLength > 0) and Assigned(DataSource) and Assigned(DataSource.DataSet) then
  begin
    F := DataSource.DataSet.FindField(DataField);
    if Assigned(F) and (F.DataType = ftString) and (F.Size = MaxLength) then
      MaxLength := 0;
  end;
end;

{TDBDisplayLabel}
destructor TDBDisplayLabel.Destroy;
begin
  if Assigned (FCtrlDataLink) then
     begin
       FCtrlDatalink.OnDataChange := FOnDataChange;
       FCtrlDatalink.OnEditingChange := FOnEditingChange;
       FCtrlDatalink.OnUpdateData := FOnUpdateData;
     end;
  inherited Destroy;
end;

function TDBDisplayLabel.GetField : TField;
begin
  Result := nil;
  if Assigned (FCtrlDatalink) then
     Result := FCtrlDataLink.Field;
end;
     
procedure TDBDisplayLabel.SetDBControl (value : TWinControl);
begin
  if FDbControl = Value then exit;
  FCtrlDatalink := TFieldDataLink (Value.Perform (cm_GetDatalink,0,0));
  if not Assigned (FCtrlDataLink) then exit;
  FocusControl := Value;
  if Assigned (FDBControl) then
     begin
       FCtrlDatalink.OnDataChange := FOnDataChange;
       FCtrlDatalink.OnEditingChange := FOnEditingChange;
       FCtrlDatalink.OnUpdateData := FOnUpdateData;
     end;

  FDBControl := Value;
  if Assigned (FDBControl) then
     begin
       FOnDataChange :=  FCtrlDataLink.OnDataChange;
       FOnEditingChange := FCtrlDataLink.OnEditingChange;
       FOnUpdateData := FCtrlDataLink.OnUpdateData;
       FCtrlDatalink.OnDataChange := DataChange;
       FCtrlDatalink.OnEditingChange := EditingChange;
       FCtrlDatalink.OnUpdateData := UpdateData;
     end;
  DataChange (self);
end;

procedure TDBDisplayLabel.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState) then
     DataChange(Self);
end;


procedure TDBDisplayLabel.Notification(AComponent: TComponent;  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and
    (AComponent = DBControl) then
    begin
      DBControl := nil;
      FCtrlDatalink := nil;
    end;
end;

procedure TDBDisplayLabel.Change;
var
  F : TField;

begin
  F := GetField;
  try
    if F.OldValue <> F.NewValue then
       Font.Style := Font.Style + [fsBold]
     else
      Font.Style := Font.Style - [fsBold];
  except
  end;
end;

procedure TDBDisplayLabel.DataChange(Sender: TObject);
var
  F : TField;

begin
  if Assigned (FOnDataChange) then
     FOnDataChange (FCtrlDataLink);
  F := GetField;
  if F <> nil then
     begin
       Caption := F.DisplayLabel;
       if Alignment <> F.Alignment then
          Alignment := F.Alignment;

       if FCtrlDataLink.Editing then
          Change;
      end
    else
      begin
        Alignment := taLeftJustify;
        if csDesigning in ComponentState then
           Caption := Name;
      end;
end;

procedure TDBDisplayLabel.EditingChange(Sender: TObject);
begin
  if Assigned (FOnEditingChange) then
     FOnEditingChange (FCtrlDataLink);
end;

procedure TDBDisplayLabel.UpdateData(Sender: TObject);
begin
  if Assigned (FOnUpdateData) then
     FOnUpdateData (FCtrlDataLink);
  Font.Style := Font.Style - [fsBold];
end;

constructor TDBLookup.Create(AOwner: TComponent);
const
  LookupStyle = [csOpaque, csNeedsBorderPaint];

begin
  inherited Create(AOwner);
  inherited ReadOnly := True;
//  ControlStyle := ControlStyle + [csReplicatable];
  if NewStyleControls then
    ControlStyle := LookupStyle
  else
    ControlStyle := LookupStyle + [csFramed];

  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
end;

destructor TDBLookup.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  FCanvas.Free;
  inherited Destroy;
end;

procedure TDBLookup.Loaded;
begin
  inherited Loaded;
  ResetMaxLength(Self);
  if (csDesigning in ComponentState) then
     DataChange(Self);
end;

procedure TDBLookup.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBLookup.KeyDown(var Key: Word; Shift: TShiftState);
begin
  if not fCanEditText then
     begin
       Key :=0;
       Exit;
     end;
   KeyDown(Key, Shift);
  if (Key = VK_DELETE) or ((Key = VK_INSERT) and (ssShift in Shift)) then
    FDataLink.Edit;
end;

procedure TDBLookup.KeyPress(var Key: Char);
begin
  if not fCanEditText then
     begin
       Key :=#0;
       Exit;
     end;
  inherited KeyPress(Key);
  if (Key in [#32..#255]) and (FDataLink.Field <> nil) and
    not FDataLink.Field.IsValidChar(Key) then
  begin
    MessageBeep(0);
    Key := #0;
  end;
  case Key of
    ^H, ^V, ^X, #32..#255:
      FDataLink.Edit;
    #27:
      begin
        FDataLink.Reset;
        SelectAll;
        Key := #0;
      end;
  end;
end;

procedure TDBLookup.DropDown;
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBLookup.SetLookupPos (ADataList : TForm);
var
  P: TPoint;
  I, Y: Integer;
  S: string;
  ADropDownAlign: TDropDownAlign;

begin
  begin
    ADataList.Color := Color;
    ADataList.Font := Font;

(*
    if FDropDownWidth > 0 then
      ADataList.Width := FDropDownWidth else
      ADataList.Width := Width;
*)
    ADataList.Width := Width;
    if ADataList.width < 120 then
       ADataList.width :=  300;

    P := Parent.ClientToScreen(Point(Left, Top));
    Y := P.Y + Height;
    if Y + ADataList.Height > Screen.Height then
       Y := P.Y - ADataList.Height;

    ADropDownAlign := daRight;
    case ADropDownAlign of
      daRight: Dec(P.X, ADataList.Width - Width);
      daCenter: Dec(P.X, (ADataList.Width - Width) div 2);
    end;
    ADatalist.Top := Y;
    ADatalist.Left := p.X;
(*
    SetWindowPos(ADataList.Handle, HWND_TOP, P.X, Y, 0, 0,
      SWP_NOSIZE or SWP_NOACTIVATE or SWP_SHOWWINDOW);
*)

//    Repaint;
  end;
end;


function TDBLookup.EditCanModify: Boolean;
begin
  Result := fCanEditText;
  if Result then
  Result := FDataLink.Edit;
end;

procedure TDBLookup.Reset;
begin
  FDataLink.Reset;
  SelectAll;
end;

procedure TDBLookup.SetFocused(Value: Boolean);
begin
  if FFocused <> Value then
  begin
    FFocused := Value;
    if (FAlignment <> taLeftJustify) and not IsMasked then Invalidate;
    FDataLink.Reset;
  end;
end;

procedure TDBLookup.Change;
begin
  FDataLink.Modified;
  inherited Change;
  DoChange (self);
end;

procedure TDBLookup.DoChange (sender : Tobject);
begin
//  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

function TDBLookup.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBLookup.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBLookup.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBLookup.SetDataField(const Value: string);
begin
  if not (csDesigning in ComponentState) then
    ResetMaxLength(Self);
  FDataLink.FieldName := Value;
end;

function TDBLookup.GetReadOnly: Boolean;
begin
  Result := not fCanEditText;
  if not Result then
     Result := FDataLink.ReadOnly;
end;

procedure TDBLookup.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBLookup.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDBLookup.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
  begin
    if FAlignment <> FDataLink.Field.Alignment then
    begin
      EditText := '';  {forces update}
      FAlignment := FDataLink.Field.Alignment;
    end;
    EditMask := FDataLink.Field.EditMask;
    if not (csDesigning in ComponentState) then
    begin
      if (FDataLink.Field.DataType = ftString) and (MaxLength = 0) then
        MaxLength := FDataLink.Field.Size;
    end;
    if FFocused and FDataLink.CanModify then
      Text := FDataLink.Field.Text
    else
    begin
      EditText := FDataLink.Field.DisplayText;
      if FDataLink.Editing (*and FDataLink.FModified *)then
        Modified := True;
    end;
  end else
  begin
    FAlignment := taLeftJustify;
    EditMask := '';
    if csDesigning in ComponentState then
      EditText := Name else
      EditText := '';
  end;
end;

procedure TDBLookup.EditingChange(Sender: TObject);
begin
  inherited ReadOnly := not FDataLink.Editing;
end;

procedure TDBLookup.UpdateData(Sender: TObject);
begin
//  ValidateEdit;
  FDataLink.Field.AsString := self.Text;
end;

procedure TDBLookup.WMPaste(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBLookup.WMCut(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBLookup.CMEnter(var Message: TCMEnter);
begin
  SetFocused(True);
  inherited;
  if SysLocale.FarEast and FDataLink.CanModify then
    inherited ReadOnly := False;
end;

procedure TDBLookup.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    SelectAll;
    SetFocus;
    raise;
  end;
  SetFocused(False);
  CheckCursor;
  DoExit;
end;

procedure TDBLookup.WMPaint(var Message: TWMPaint);
var
  Left: Integer;
  Margins: TPoint;
  R: TRect;
  DC: HDC;
  PS: TPaintStruct;
  S: string;
begin
  if ((FAlignment = taLeftJustify) or FFocused) and
    not (csPaintCopy in ControlState) then
  begin
    inherited;
    Exit;
  end;
{ Since edit controls do not handle justification unless multi-line (and
  then only poorly) we will draw right and center justify manually unless
  the edit has the focus. }
  if FCanvas = nil then
  begin
    FCanvas := TControlCanvas.Create;
    FCanvas.Control := Self;
  end;
  DC := Message.DC;
  if DC = 0 then DC := BeginPaint(Handle, PS);
  FCanvas.Handle := DC;
  try
    FCanvas.Font := Font;
    with FCanvas do
    begin
      R := ClientRect;
      if not (NewStyleControls and Ctl3D) and (BorderStyle = bsSingle) then
      begin
        Brush.Color := clWindowFrame;
        FrameRect(R);
        InflateRect(R, -1, -1);
      end;
      Brush.Color := Color;
      if (csPaintCopy in ControlState) and (FDataLink.Field <> nil) then
      begin
        S := FDataLink.Field.DisplayText;
        case CharCase of
          ecUpperCase: S := AnsiUpperCase(S);
          ecLowerCase: S := AnsiLowerCase(S);
        end;
      end else
        S := EditText;
      if PasswordChar <> #0 then FillChar(S[1], Length(S), PasswordChar);
      Margins := GetTextMargins;
      case FAlignment of
        taLeftJustify: Left := Margins.X;
        taRightJustify: Left := ClientWidth - TextWidth(S) - Margins.X - 1;
      else
        Left := (ClientWidth - TextWidth(S)) div 2;
      end;
      TextRect(R, Left, Margins.Y, S);
    end;
  finally
    FCanvas.Handle := 0;
    if Message.DC = 0 then EndPaint(Handle, PS);
  end;
end;

procedure TDBLookup.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

function TDBLookup.GetTextMargins: TPoint;
var
  DC: HDC;
  SaveFont: HFont;
  I: Integer;
  SysMetrics, Metrics: TTextMetric;
begin
  if NewStyleControls then
  begin
    if BorderStyle = bsNone then I := 0 else
      if Ctl3D then I := 1 else I := 2;
    Result.X := SendMessage(Handle, EM_GETMARGINS, 0, 0) and $0000FFFF + I;
    Result.Y := I;
  end else
  begin
    if BorderStyle = bsNone then I := 0 else
    begin
      DC := GetDC(0);
      GetTextMetrics(DC, SysMetrics);
      SaveFont := SelectObject(DC, Font.Handle);
      GetTextMetrics(DC, Metrics);
      SelectObject(DC, SaveFont);
      ReleaseDC(0, DC);
      I := SysMetrics.tmHeight;
      if I > Metrics.tmHeight then I := Metrics.tmHeight;
      I := I div 4;
    end;
    Result.X := I;
    Result.Y := I;
  end;
end;


{  TDBBitBtn  }
constructor TDBBitBtn.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable];
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
end;

destructor TDBBitBtn.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

procedure TDBBitBtn.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState) then DataChange(Self);
end;

procedure TDBBitBtn.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBBitBtn.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited MouseDown(Button,Shift,X, Y);
  FDataLink.Edit;
end;

procedure TDBBitBtn.Change;
begin
  FDataLink.Edit;
  FDataLink.Modified;
end;

function TDBBitBtn.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBBitBtn.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBBitBtn.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBBitBtn.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBBitBtn.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBBitBtn.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBBitBtn.GetField: TField;
begin
  Result := FDataLink.Field;
end;


procedure TDBBitBtn.EditingChange(Sender: TObject);
begin
//  ReadOnly := not FDataLink.Editing;
end;

procedure TDBBitBtn.UpdateData(Sender: TObject);
begin
  FDataLink.Field.AsBoolean :=  not self.Down;
end;

procedure TDBBitBtn.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
     begin
       self.Down := not FDataLink.Field.AsBoolean
     end;
end;

procedure TDBBitBtn.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    raise;
  end;
end;

procedure TDBBitBtn.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBBitBtn.SetDown(Value: Boolean);
begin
  if Value <> FDown then
  begin
    FDown := Value;
    if Value then
    begin
      if FState = bsUp then Invalidate;
      FState := bsExclusive
    end
    else
    begin
      FState := bsUp;
      Repaint;
    end;
  end;
end;

constructor TDBCtnObjectCheckBox.Create(AOwner: TComponent);
var
  Bmp: TBitmap;
begin
  inherited Create(AOwner);
  Bmp := TBitmap.Create;
  try
    Bmp.LoadFromResourceName(HInstance, 'CHECK0');
    FIndicators := TImageList.CreateSize(Bmp.Width, Bmp.Height);
    FIndicators.AddMasked(Bmp, clWhite);
    Bmp.LoadFromResourceName(HInstance,'CHECK1' );
    FIndicators.AddMasked(Bmp, clWhite);
  finally
    Bmp.Free;
  end;
end;

destructor TDBCtnObjectCheckBox.Destroy;
begin
  FIndicators.Free;
  inherited Destroy;
end;

constructor TDBCtnObjectLookupComboBox.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FListSource := TDatasource.create (self);
  OnCloseUp := DoCloseUp;
end;

destructor TDBCtnObjectLookupComboBox.Destroy;
begin
  inherited Destroy;
end;

procedure TDBCtnObjectLookupComboBox.DoCloseUp (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeup,0,longint (Sender));
//  sendmessage (Parent.Handle,cbn_closeup,0,longint (Sender));
end;

procedure TDBCtnObjectLookupComboBox.DoUpdate(Sender : TObject);
begin
end;

constructor TDBTableLookupComboBox.Create (AOwner : TComponent);
var
  Dataset : TDataset;
  ObjTmp : TCustomCtnObject;
  oldActive : boolean;

begin
  inherited Create (AOwner);
  Dataset := GetCtnPropertyLookupDataset (ClassName);
  LkupDataset := Dataset;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not Assigned (LkupDataset) then
     begin
(*
       FLkupDataset := TCtnFIBDataset.Create (self);
       TCtnFIBDataset(FLkupDataset).UniDirectional := false;
*)
       FLkupDataset := TpFIBDataset.Create (self);
       TpFIBDataset(FLkupDataset).UniDirectional := false;
     end;
{$endif}
{$else}
  if not Assigned (LkupDataset) then
     FLkupDataset := TMemoryDataset.Create (self);
{$endif}
  FListSource.Dataset := FLKupDataset;
end;

procedure TDBTableLookupComboBox.DropDown;
var
  ObjTmp : TCustomCtnObject;
  oldActive : boolean;

begin
  ObjTmp := GetCtnObjectFromComponent (Owner);
  if ObjTmp <> nil then
     begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
//       if LKupDataset is TCtnFIBDataset then
       if LKupDataset is TpFIBDataset then
          begin
            TransactionActive;
//            TCtnFibDataset(fLkupDataset).Prepare;
            TpFibDataset(fLkupDataset).Prepare;
//            if TCtnFIBDataset(fLKupDataset).Params.Count > 0 then
            if TpFIBDataset(fLKupDataset).Params.Count > 0 then
               begin
                 oldActive := flkupDataset.Active;
                 flkupDataset.Active := false;
                 ObjTmp.TransferToDatasetParams (FLkupDataset);
                 flkupDataset.Active := oldActive;
               end;
          end;
{$endif}
{$else}
       if LKupDataset is TMemoryDataset then
            if TMemoryDataset(fLKupDataset).SQLParams.Count > 0 then
               begin
                 oldActive := flkupDataset.Active;
                 flkupDataset.Active := false;
                 ObjTmp.TransferToDatasetParams (FLkupDataset);
                 flkupDataset.Active := oldActive;
               end;
{$endif}
     end;
  inherited;
end;

destructor TDBTableLookupComboBox.Destroy;
begin
  FListSource.Dataset := nil;
  inherited Destroy;
end;

procedure TDBTableLookupComboBox.TransactionActive;
begin
{$ifndef UseSoapOnly}
  if lkupDataset is TCtnFIBDataset then
     TCtnFIBDataset(LkupDataset).Transaction.Active;
{$endif}
end;

constructor TDBTableLookup.Create(AOwner: TComponent);
var
  Dataset : TDataset;
  ObjTmp : TCustomCtnObject;
  oldActive : boolean;

begin
  inherited Create (AOwner);
  self.ReadOnly := true;
  fListFields := TList.Create;
  Dataset := GetCtnPropertyLookupDataset (ClassName);
  LkupDataset := Dataset;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not Assigned (LkupDataset) then
     begin
       FLkupDataset := TpFIBDataset.Create (self);
       TpFIBDataset(FLkupDataset).UniDirectional := false;
     end;
{$endif}
{$else}
  if not Assigned (LkupDataset) then
     FLkupDataset := TMemoryDataset.Create (self);
{$endif}
//  FListSource.Dataset := FLKupDataset;
  fCanEditText := False;
end;

(*
procedure TDBTableLookup.ConnectLkpDataset;
var
  Dataset : TDataset;

begin
  Dataset := GetCtnPropertyLookupDataset (ClassName);
  LkupDataset := Dataset;
end;
*)

destructor TDBTableLookup.Destroy;
begin
//  FListSource.Dataset := nil;
  fListFields.free;
  fListFields := nil;
  inherited Destroy;
end;

procedure TDBTableLookup.CBNCloseUp(var Message: TMessage);
begin
//inherited;
end;

procedure TDBTableLookup.DropDown;
begin
  RefreshLkpDataset;  // rafraichit le dataset
  InternalDropDown;
end;

function TDBTableLookup.AddItem: boolean;
begin
  Result := true;
  RefreshLkpDataset;
end;

procedure TDBTableLookup.InternalDropDown;
var
  ObjTmp : TCustomCtnObject;
  oldActive : boolean;
  SaveCursor: TCursor;

begin
  ObjTmp := GetCtnObjectFromComponent (Owner);
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crSQLWait;
  if ObjTmp <> nil then
     begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
       if LKupDataset is TpFIBDataset then
          begin
            TransactionActive;
            TpFibDataset(fLkupDataset).Prepare;
            if TpFIBDataset(fLKupDataset).Params.Count > 0 then
               begin
                 oldActive := flkupDataset.Active;
                 flkupDataset.Active := false;
                 ObjTmp.TransferToDatasetParams (FLkupDataset);
                 flkupDataset.Active := oldActive;
               end;
            if flkupDataset.Active and (Datafield<>'') then
               LkupDataset.Locate(keyfield,objTmp.AttributebyName(Datafield).AsVariant,[]);
          end;
{$endif}
{$else}
       if LKupDataset is TMemoryDataset then
            if TMemoryDataset(fLKupDataset).SQLParams.Count > 0 then
               begin
                 oldActive := flkupDataset.Active;
                 flkupDataset.Active := false;
                 ObjTmp.TransferToDatasetParams (FLkupDataset);
                 flkupDataset.Active := oldActive;
               end;
{$endif}
     end;
  finally
    Screen.Cursor := SaveCursor;
  end;
  inherited;
end;

procedure TDBTableLookup.FreeForm;
begin
  fPopupList.Free;
  fPopupList := nil;
end;

function TDBTableLookup.GetCanEdit: boolean;
begin
  result := false;
end;

function TDBTableLookup.KeyValue: variant;
begin
  Result := '';
  if fKeyField <> '' then
     Result := fLkupDataset.fieldbyname(Keyfield).AsString;
end;

function TDBTableLookup.PrepareParams: boolean;
begin
  Result := true;
end;

procedure TDBTableLookup.RefreshlkpDataset;
begin
//  InternalDropDown;
  flkupDataset.Active := False;
  flkupDataset.Active := true;
  ShowFields;
end;

procedure TDBTableLookup.setAndSearchType(const Value: boolean);
begin
  fAndSearchType := Value;
end;

procedure TDBTableLookup.setCanEdit(const Value: boolean);
begin

end;

procedure TDBTableLookup.TransactionActive;
begin
{$ifndef UseSoapOnly}
  if lkupDataset is TCtnFIBDataset then
     TCtnFIBDataset(LkupDataset).Transaction.Active;
{$endif}
end;

procedure TDBTableLookup.SetListFieldName(const Value: String);
begin
  if FListFieldName <> Value then
  begin
    FListFieldName := Value;
    UpdateListFields;
  end;
end;

procedure TDBLookup.DoCloseUp (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeup,0,longint (Sender));
end;

function TDBTableLookup.ShowModal: tModalResult;
var
//  ds : TDatasource;
  i : integer;
  o : TComponent;
  f : TField;
  ObjTmp : TCustomCtnObject;
  Reference : TPersistentClass;
  SaveCursor: TCursor;

begin
  Result := 0;
  SaveCursor := Screen.Cursor;
  try
    Screen.Cursor := crSQLWait;
    if fPopupList = nil then
       begin
         Reference := GetClass (fFormClassname);

         if Assigned (Reference) then
            fPopupList := TFormClass(Reference).Create (self);
       end;

    if fPopupList = nil then exit;

(*
  for i := 0 to fPopupList.ComponentCount - 1 do
  begin
    o := fPopupList.Components[i];
    if o is Tdatasource then
       begin
         ds := o as Tdatasource;
         break;
       end;
  end;

  ds.dataset := self.FLkupDataset;
  ds.dataset.Active := true;
*)
    CtnSetBoolProp(fPopupList,'enableAddButton', fEnableAddItem);
    CtnSetBoolProp(fPopupList,'enableSearchButton', fEnableSearch);
    ShowFields;

    SetLookupPos (fPopupList);
    ObjTmp := GetCtnObjectFromComponent (Owner);

    if fEnableSearch and (objTmp <> nil) then
       Windows.SendMessage(fPopupList.Handle,WM_TODETFORM,0,nativeInt(objTmp.AttributebyName(datafield).AsString));

    if (ObjTmp <> nil) and (datafield<>'') then
       try
         fLkupDataset.Locate(keyfield,objTmp.AttributebyName(datafield).AsVariant,[loCaseInsensitive]);
       except
       end;
  finally
    Screen.Cursor := SaveCursor;
  end;

  result := fPopupList.ShowModal;
  if result =mrok  then
     begin
        self.Modified := (self.Text <> keyValue);
        self.Text := keyValue;
        if Self.Field <> nil then
           self.Field.AsString := keyvalue;
        self.SelectAll;
       fmodalResult := result;
       DoCloseUp (self);
     end;
end;

function TDBTableLookup.SQLSearch(const ATableName, AliasTable: String): String;
begin
//  Result := ' left join  TS$Select_OR('''+UpperCase(AtableName)+''', :cherche, 0) TS  on '+AliasTable+'.fts_id = ts.obj_id ';
  if fAndSearchType then
  Result := ' select '+AliasTable+'.* from TS$Select_AND('''+UpperCase(AtableName)+''', :cherche, 0) TS  '+
  ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id '
    else
  Result := ' select '+AliasTable+'.* from TS$Select_OR('''+UpperCase(AtableName)+''', :cherche, 0) TS  '+
  ' inner join '+ATableName+' '+AliasTable+' on '+AliasTable+'.fts_id = ts.obj_id ';
end;

procedure TDBTableLookup.ShowFields;
var
  ds : TDatasource;
  i : integer;
  o : TComponent;
  f : TField;

begin
  if fPopupList = nil then exit;
  ds := nil;

  for i := 0 to fPopupList.ComponentCount - 1 do
  begin
    o := fPopupList.Components[i];
    if o is Tdatasource then
       begin
         ds := o as Tdatasource;
         break;
       end;
  end;

  UpdateListFields;


  if ds <> nil then
     ds.dataset := self.FLkupDataset;
(*
  if self.FListFields.Count <> 0 then
     begin
       for I := 0 to self.flkupDataset.FieldCount - 1 do
       begin
         f := flkupDataset.Fields[i];
         f.visible := false;
       end;
       for I := 0 to self.FListFields.Count - 1 do
       begin
         f := self.FListFields[i];
         f.Visible := true;
         f.DisplayLabel := '';
         f.DisplayWidth := f.d
       end;
     end;
*)
end;

procedure TDBTableLookup.UpdateListFields;
var
  DataSet: TDataSet;
  ResultField: TField;
  s,s1,s2,s3 : AnsiString;
  l,l1 : TStringList;
  i,j : integer;
  f : TField;

begin
  FListActive := False;

  FListFields.Clear;

  DataSet := self.LkupDataset;

  dataset.active := true;

  l1 := TStringList.create;
  try
  l := TStringList.create;
  try
    GetDelimitedText(L,FListFieldName);
    s3 := '';
    for i := 0 to l.count-1 do
    begin
      s := l[i];
      S2 := '';
      j := pos (':',s);
      if j <> 0 then
         begin
           s1 := copy (s,1,j-1);
           s2 := copy (s,j+1,length(s));
         end
       else
         s1 := s;
      s3 := s3+s1+';';
      l1.Values[s1] := S2;
    end;
  finally
    l.free;
  end;

  try
    DataSet.GetFieldList(FListFields, s3);
  except
    DatabaseErrorFmt(SFieldNotFound, [Self.Name, s3]);
  end;

  if self.FListFields.Count <> 0 then
     begin
       for I := 0 to self.flkupDataset.FieldCount - 1 do
       begin
         f := flkupDataset.Fields[i];
         f.visible := false;
       end;
       for I := 0 to self.FListFields.Count - 1 do
       begin
         f := self.FListFields[i];
         f.Visible := true;
         f.DisplayLabel := '';
         s2 := l1.Values[f.FieldName];
         if s2 <> '' then
            f.DisplayWidth := strToInt(s2)
       end;
     end;
  finally
    l1.free;
  end;
  FListActive := True;
end;


constructor TDBQueryLookupComboBox.Create (AOwner : TComponent);
var
  Dataset : TDataset;

begin
  inherited Create (AOwner);
  Dataset := GetCtnPropertyLookupDataset (ClassName);
  LkupDataset := Dataset;
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
  if not Assigned (LkupDataset) then
     FLkupDataset := TCtnFIBDataset.Create (self);
{$endif}
{$else}
  if not Assigned (LkupDataset) then
     FLkupDataset := TMemoryDataset.Create (self);
{$endif}
  FListSource.Dataset := FLKupDataset;
end;

procedure TDBQueryLookupComboBox.DropDown;
var
  ObjTmp : TCustomCtnObject;
  oldActive : boolean;

begin
  ObjTmp := GetCtnObjectFromComponent (Owner);
  if ObjTmp <> nil then
     begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
       if LKupDataset is TCtnFIBDataset then
          begin
//            TransactionActive;
            TCtnFibDataset(fLkupDataset).Prepare;
            if TCtnFIBDataset(fLKupDataset).Params.Count > 0 then
               begin
                 oldActive := flkupDataset.Active;
                 flkupDataset.Active := false;
                 ObjTmp.TransferToDatasetParams (FLkupDataset);
                 flkupDataset.Active := oldActive;
               end;
          end;
{$endif}
{$else}
{$endif}
     end;
  inherited;
end;

destructor TDBQueryLookupComboBox.Destroy;
begin
  FListSource.Dataset := nil;
  inherited Destroy;
end;

constructor TDBCtnLookupComboBox.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FDataset := TCtnDataset.create (self);
  FListSource.Dataset := FDataset;
end;

destructor TDBCtnLookupComboBox.Destroy;
begin
  FListSource.Dataset := nil;
  FDataset.Free;
  FDataset := nil;
  inherited Destroy;
end;

function TDBCtnLookupComboBox.InitCtnDataset (ACtnObject : TCustomCtnObject) : boolean;
var
  Ctn : TCustomCtnObject;

begin
  Result := false;
  Ctn := nil;
  if not Assigned (ACtnObject) then exit;
  if Assigned (ACtnObject.CtnList) then
     Ctn := ACtnObject.CtnList.CtnDetail;
  if Assigned (Ctn) then
     begin
       if Assigned(Ctn.CtnDataset) then
          FDataset := Ctn.CtnDataset
        else
         begin
           FDataset := TCtnDataset.Create (self);
           FDataset.CtnObject := Ctn;
         end;
       if not Assigned (FDataset.Datasource) then
          begin
            FListSource := TDatasource.Create (self);
            FListSource.Dataset := FDataset;
          end
        else
          FListSource := FDataset.Datasource;
       FDataset.Active := true;
       Result := true;

       if not Assigned (ACtnObject.CtnDataset) then
          ACtnObject.CtnDataset := TCtnDataset.Create (self);
     end;

end;

function TDBCtnLookupComboBox.GetItemIndex : integer;
begin
  Result := Dataset.RecNo-1;
end;

procedure TDBCtnLookupComboBox.SetItemIndex (value : integer);
begin
  Dataset.RecNo := value+1;
end;

function TDBCtnLookupComboBox.GetItemObject : TCustomCtnObject;
begin
  try
    Result := FDataset.CtnObject.CtnList.ObjectItems [ItemIndex];
  except
    Result := nil;
  end;
end;

procedure TDBCtnLookupComboBox.SetItemObject (value: TCustomCtnObject);
begin
end;


function IndexOfStart(const SubString:string; AStringList:TStrings; IsSorted:Boolean):Integer;

   function Dichotomic(SubString:string; AStringList:TStrings):Integer;
   var Left,Right,L,I:Integer; S:string; Found:Boolean;
   begin
      L := Length(SubString);
      Left := 0;
      Right := AStringList.Count-1;
      I := (Left+Right) div 2;
      SubString := Uppercase(SubString);
      S := Uppercase(Copy(AStringList.Strings[I],1,L));
      Found := S = SubString;
      while (not Found) and ((Right-Left) > 1) do
         begin
            if S < SubString then
               begin
                  Left := I;
                  I := (Succ(I)+Right) div 2;
               end
            else
               begin
                  Right := I;
                  I := (Pred(I)+Left) div 2;
               end;
            S := Uppercase(Copy(AStringList.Strings[I],1,L));
            Found := S = SubString;
         end;
      if Found then
         Result := I
      else
         Result := -1;
   end;

   function Sequential(SubString:string; AStringList:TStrings):Integer;
   var MaxIndex,L,I:Integer; Found:Boolean;
   begin
      SubString := Uppercase(SubString);
      L := Length(SubString);
      MaxIndex := AStringList.Count-1;
      I := 0;
      Found := False;
      while (not Found) and (I <= MaxIndex) do
         if Uppercase(Copy(AStringList.Strings[I],1,L)) = SubString then
            Found := True
         else
            Inc(I);
      if Found then
         Result := I
      else
         Result := -1;
   end;
begin
   if (SubString = '') or (AStringList = nil) or (AStringList.Count = 0) then
      Result := -1
   else if IsSorted then
      Result := Dichotomic(SubString,AStringList)
   else
      Result := Sequential(SubString,AStringList)
end;

constructor TDBBoolComboBox.Create(AOwner:TComponent);
var
  Datalink : TFieldDatalink;
  
begin
  inherited Create(AOwner);
  FBoolFormat := bfTrueFalse;
  FValue := bFalse;
  Width := 65;
  DataLink := TFieldDataLink(self.Perform(CM_GETDATALINK, 0, 0));
  if Datalink <> nil then
     DataLink.OnUpdateData := UpdateData;
end;

procedure TDBBoolComboBox.SetParent(AParent:TWinControl);
begin
  inherited SetParent(AParent);
  if AParent <> nil then FillList(FBoolFormat);
end;

procedure TDBBoolComboBox.CnCommand(var Message: TWMCommand);
var
  I:Integer;

begin
  if Message.NotifyCode = CBN_SELCHANGE then
     begin
        I := ItemIndex;
        if I = -1 then
           if FAllowNull then
              FValue := bNull
           else
              begin
                 ItemIndex := 1;
                 FValue := bFalse;
              end
        else
           FValue := TBoolean(ItemIndex);
     end;
  inherited;
end;

procedure TDBBoolComboBox.ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer);
begin
  inherited ComboWndProc (Message,ComboWnd,ComboProc);
  with Message do
   case Msg of
    CBN_CLOSEUP: CloseUp;
   end;
end;

procedure TDBBoolComboBox.CloseUp;
begin
  if Assigned(FOnCloseup) then FOnCloseUp(Self);
end;

procedure TDBBoolComboBox.DoExit;
begin
  if Text = '' then
     if FAllowNull then
        begin
          if FValue <> bNull then
             begin
               SetValue(bNull);
               inherited Change;
             end;
        end
      else
        begin
          SetValue(bFalse);
          inherited Change;
        end;
  inherited DoExit;
end;

procedure TDBBoolComboBox.DblClick;
begin
  inherited DblClick;
  case ItemIndex of
    -1 : SetValue(bFalse);
     1 : SetValue(bTrue);
     0 : if FAllowNull then
            SetValue(bNull)
    else
     SetValue(bFalse);
  end;
  inherited Change;
end;

procedure TDBBoolComboBox.Change;
begin
   inherited Change;
   if (not FAllowNull) and (Text = '') then
      SetValue(bFalse);
   DoChange(self);
end;

procedure TDBBoolComboBox.UpdateData(Sender: TObject);
var
  Datalink : TFieldDatalink;

begin
  DataLink := TFieldDataLink(self.Perform(CM_GETDATALINK, 0, 0));
  DataLink.Field.Text := Text;
end;

procedure TDBBoolComboBox.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

procedure TDBBoolComboBox.KeyPress(var Key: Char);
var
  NewString : string;
  I : integer;

begin
  NewString := '';
  if Key in ['n','N','o','O','Y','y','V','v','f','F'] then
     Change;
//  inherited KeyPress(Key);
  if (Key > #31) and (Key <> #127) then
     begin
       NewString := Text;
       if SelLength > 0 then
          Delete(NewString,SelStart+1,SelLength);
       Insert(Key,NewString,SelStart+1);
       I := IndexOfStart(NewString,Items,Sorted);
       Key := #0;
       if I = -1 then
          MessageBeep(MB_ICONEXCLAMATION)
        else
          begin
            ItemIndex := I;
            SetValue(TBoolean(I));
            inherited Change;
            SelLength := Length(Text);
          end;
      end;
  inherited KeyPress(Key);
end;

procedure TDBBoolComboBox.FillList(AFormat:TBoolFormat);
begin
  Text := '';
  Items.Clear;
  with Items do
    case AFormat of
      bfTrueFalse :
         begin
           Add('Vrai');
           Add('Faux');
           MaxLength := 5;
         end;
      bfYesNo :
         begin
           Add('Oui');
           Add('Non');
           MaxLength := 3;
         end;
      bfOnOff :
         begin
           Add('On');
           Add('Off');
           MaxLength := 3;
         end;
      bfByte :
         begin
           Add('1');
           Add('0');
           MaxLength := 1;
         end;
    end;
  if FValue = bNull then
     ItemIndex := -1
   else
      begin
        if FValue = bTrue then
           ItemIndex := 0
         else
           ItemIndex := 1;
      end;
end;

procedure TDBBoolComboBox.SetAllowNull(SetOn:Boolean);
begin
   if FAllowNull <> SetOn then
      begin
         FAllowNull := SetOn;
         if FAllowNull and (ItemIndex = 1) and (csDesigning in ComponentState) then
            SetValue(bNull)
         else
         if (not FAllowNull) and (ItemIndex = -1) then
            SetValue(bFalse);
      end;
end;

procedure TDBBoolComboBox.SetBoolFormat(AFormat:TBoolFormat);
begin
   if FBoolFormat <> AFormat then
      begin
         FBoolFormat := AFormat;
         FillList(FBoolFormat);
      end;
end;

procedure TDBBoolComboBox.SetValue(AValue:TBoolean);
begin
   if (AValue = bNull) and not FAllowNull then
      Exit;
   FValue := AValue;
   Text := '';
   Text := ValueToText (boolFormat);

   if FValue = bNull then
      ItemIndex := -1
   else
      begin
        if FValue = bTrue then
           begin
             ItemIndex := 0;
             if Field <> nil then
                Field.Value := true;
           end
         else
           begin
             ItemIndex := 1;
             if Field <> nil then
                if field.DataSet.state <> dsEdit then
                   field.DataSet.Edit;
                Field.Value := false;
           end;
      end;
end;

function TDBBoolComboBox.ValueToText(AFormat:TBoolFormat):string;
begin
   if FAllowNull and (FValue = bNull) then
      Result := ''
   else
      case AFormat of
         bfTrueFalse :
            begin
               if FValue = bTrue then
                  Result := 'Vrai'
               else
                  Result := 'Faux';
            end;
         bfYesNo :
            begin
               if FValue = bTrue then
                  Result := 'Oui'
               else
                  Result := 'Non';
            end;
         bfOnOff :
            begin
               if FValue = bTrue then
                  Result := 'On'
               else
                  Result := 'Off';
            end;
         bfByte :
            begin
               if FValue = bTrue then
                  Result := '1'
               else
                  Result := '0';
            end;
      end;

end;

function TDBBoolComboBox.IsTrue:Boolean;
begin
   Result := FValue = bTrue;
end;

function TDBBoolComboBox.IsNull:Boolean;
begin
   Result := FAllowNull and (FValue = bNull) or (Text = '');
end;

procedure TCtnDBMemo.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
(*
  case Key of
    ^H, ^V, ^X, #32..#255:
      DataLink.Edit;
    #27:
      begin
        DataLink.Reset;
        SelectAll;
        Key := #0;
      end;
  end;
*)
end;

(*
{***************************************************************
 *
 * Component   : DateTimeEdit
 * Description : This component is a descendant of TDateTimePicker
 *             : that ships with Delphi 3.0.  It adds the ability
 *             : to specify the Time Format when using the Time
 *             : selection mode.  It also adds the missing TabOrder
 *             : property.
 * Author      : Steve Gill
 * Use With    : Delphi 3.0
 * History     : Version 1.00 09/07/98
 *
 ****************************************************************}
unit DateTimeEdit;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls;

type
  // TTimeFormat
  TTimeFormatKind = (tfSeconds, tfAMPM, tfTwoDigitHour);
  TTimeFormat = set of TTimeFormatKind;

  // TDateTimeEdit
  TDateTimeEdit = class(TDateTimePicker)
  private
    { Private declarations }
    FTimeFormat : TTimeFormat;
    procedure SetTimeFormat(Value : TTimeFormat);
  protected
    { Protected declarations }
  public
    { Public declarations }
    constructor Create(AOwner : TComponent); override;
  published
    { Published declarations }
    property TabOrder;
    property TimeFormat : TTimeFormat
       read FTimeFormat
       write SetTimeFormat;
  end;

procedure Register;

implementation

{$R *.RES}

// TDateTimeEdit
constructor TDateTimeEdit.Create(AOwner : TComponent);
begin
     inherited Create(AOwner);

     // Set default time format
     FTimeFormat := [tfSeconds, tfTwoDigitHour, tfAMPM];
end;

procedure Register;
begin
     RegisterComponents('Win32', [TDateTimeEdit]);
end;

procedure TDateTimeEdit.SetTimeFormat(Value : TTimeFormat);
var
   MyTimeFormat : string;
begin
     if FTimeFormat <> Value then
     begin
          FTimeFormat := Value;

          // Do you want one or two digit hours?
          if tfTwoDigitHour in FTimeFormat then MyTimeFormat := 'hh:mm'
             else MyTimeFormat := 'h:mm';

          // Do you want seconds?
          if tfSeconds in FTimeFormat then MyTimeFormat := MyTimeFormat + ':ss';

          // Do you want AM/PM?
          if tfAMPM in FTimeFormat then MyTimeFormat := MyTimeFormat + ' tt';

          // Set the format
          SendMessage(Handle, $1005, 0, Longint(PChar(MyTimeFormat)));
          Invalidate;
     end;
end;

end.

*)


end.


