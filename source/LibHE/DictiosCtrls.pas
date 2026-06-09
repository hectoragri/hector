{ 03/05/2018 18:01:29 (GMT+2:00) > [herve.escriou] checked in   }
{ 27/03/2018 01:08:32 (GMT+2:00) > [sysdba] checked in   }
{ 26/03/2018 23:08:23 (GMT+2:00) > [sysdba] checked in   }
{ 26/03/2018 19:19:24 (GMT+2:00) > [sysdba] checked in   }
{$INCLUDE Directives.pas}
{   PROJET : Objets containers
    unité DictiosCtrl.pas
    Mise à jour le 15/08/2018
    Copyright (c) 95,2018 Hervé Escriou,  Ver 7.0   }

unit DictiosCtrls;

interface

uses
  Winapi.Windows, SysUtils, Messages, Classes, Controls, Forms,
  Graphics, Menus, StdCtrls, ExtCtrls, Mask, Buttons, ComCtrls, Db,
  CtnDbCtrls,HeCtn,DBCtrls,IDDictios,Dictios,DragDropListBox;

type
  etlLibelle = (tlLibelle,tlLibelleReduit);

type
  TCustomDicListBox = class;
  TCustomDicComboBox = class;
  TCustomDicListBox = class (TDragDropListBox)
//  TCustomDicListBox = class (TCustomListBox)
  private
    FUseSoap : boolean;
    FSoapLoaded : boolean;
    FLoading : boolean;
    FTypeLibelle : eTlLibelle;
    FIDDico : longint;
    FBuffer : string;
    FChildListBox : TCustomDicListBox;
    FChildComboBox : TCustomDicComboBox;
    FMasterBox     : TWinControl;
    FColorFiltered : TColor;
    FOldColor : TColor;
    fFlagChargement : TDateTime;
    flcid : integer;
    procedure Set_Dictionary (value : dicIdType);
    function Get_Dictionary : dicIdType;
    procedure SetIDDictionary (value : longint);
    function GetIDDictionary : longint;
    procedure SetChildListBox (value : TCustomDicListBox);
    procedure SetChildComboBox (value : TCustomDicComboBox);
    procedure SetUseSoap (value : boolean);
    procedure CNCommand(var Message: TWMCommand); message CN_COMMAND;
    function GetItemID : longint;
    procedure SetItemID (value : integer);
    function GetUnitID : longint;
    function GetDictionaryGeneral : TStringList;
    function GetLibelleReduit : String;
    procedure InternalDataChange (Sender : TComponent); virtual;
    function GetLCID: longint;
    procedure SetLCID(const Value: longint);
  protected
    procedure WndProc(var Message: TMessage); override;
    procedure CreateWnd; override;
    procedure RefreshSousDictionnaire (Sender : TComponent);
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create (AOwner : TComponent); override;
    Property ItemID : longint read GetItemID write SetItemID;
    Property UnitID : longint read GetUnitID;
    function GetTextFromID (value : longint): string;
    property IDDictionary : longint read GetIDDictionary write SetIDDictionary;
    property DictionaryGeneral : TStringList read GetDictionaryGeneral;
    property LibelleReduit : string read GetLibelleReduit;
    procedure DoChange (sender : Tobject);
    property MasterDicBox : TWinControl read FMasterBox;
    procedure RefreshItems;
    procedure ForceRefreshItems;
  published
    property UseSoap : boolean read FUseSoap write SetUseSoap;
    property TypeLibelle : etlLibelle read FTypeLibelle write FTypeLibelle;
    property Dictionary : dicIdType read Get_Dictionary write Set_Dictionary;
    property ChildListBox : TCustomDicListBox read FChildListBox write SetChildListBox;
    property ChildComboBox : TCustomDicComboBox read FChildComboBox write SetChildComboBox;
    property ColorFiltered : TColor read FColorFiltered write FColorFiltered;
    property LCID : longint read GetLCID write SetLCID;
  end;

  TOnComplete = procedure (Sender: TObject; Key:Word; var CompleteWith:String; var DoComplete:Boolean) of object;

  TCustomDicComboBox = class(TCustomComboBox)
  private
    FUseSoap : boolean;
    FSoapLoaded : boolean;
    FLoading : boolean;
    FTypeLibelle : eTlLibelle;
    FIDDico : longint;
    FBuffer : string;
    FChildListBox : TCustomDicListBox;
    FChildComboBox : TCustomDicComboBox;
    FMasterBox : TWinControl;
    FComplete:Boolean;
    FKey:Word;
    FMinLength:Word;
    FOnComplete:TOnComplete;
    FOnCloseUp: TNotifyEvent;
    FColorFiltered : TColor;
    FOldColor : TColor;
    WaitChange : boolean;
    fFlagChargement : TDateTime;
    FLcId : integer;
    procedure SetUseSoap (value : boolean);
    procedure SetComplete(value:Boolean);
    procedure SetMinLength(value:Word);
    procedure Set_Dictionary (value : dicIdType);
    function Get_Dictionary : dicIdType;
    procedure SetIDDictionary (value : longint);
    function GetIDDictionary : longint;
    procedure SetChildListBox (value : TCustomDicListBox);
    procedure SetChildComboBox (value : TCustomDicComboBox);
    function GetFirstMasterComboBox : TCustomDicComboBox;
    procedure SetItemID (value : integer);
    function GetItemID : longint;
    function GetUnitID : longint;
    function GetDictionnaireGeneral : TStringList;
    function GetLibelleReduit : String;
    function GetComboText: string;
    procedure SetComboText(const Value: string);
    procedure InternalDataChange (Sender : TComponent); virtual;
    function ChercheItemID : integer;
    procedure SetLibelle(const Value: String);
    function getLibelle: String;
    function GetLCID: longint;
    procedure SetLCID(const Value: longint);
  protected
    procedure RefreshItems;
    procedure ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer); override;
    procedure WndProc(var Message: TMessage); override;
    procedure CreateWnd; override;
    procedure RefreshSousDictionnaire (Sender : TComponent);
    procedure Change; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key : char); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure CloseUp;dynamic;
  public
    OldHintHidePause:Integer;
    constructor Create(aOwner : TComponent); override;
    function GetIDSousDicFromLibelle (Libelle : string) : longint;
    function GetIDSousDicFromID (ID : longint) : longint;
    Property ItemID : longint read GetItemID write SetItemID;
    Property UnitID : longint read GetUnitID;
    function GetTextFromID (value : longint): string;
    function _GetTextFromID (value : longint): string;
    function ChercheItemLibelle : AnsiString;
    property IDDictionary : longint read GetIDDictionary write SetIDDictionary;
    property DictionnaireGeneral : TStringList read GetDictionnaireGeneral;
    property LibelleReduit : string read GetLibelleReduit;
    procedure DoChange (sender : Tobject);
    property MasterDicBox : TWinControl read FMasterBox;
  published
//    property Text;
    property Complete : Boolean read FComplete write SetComplete;
    property MinLengthComplete : Word read FMinLength write SetMinLength;
    property OnComplete : TOnComplete read FOnComplete write FOnComplete;
    property OnCloseUp : TNotifyEvent read FOnCloseUp write FOnCloseup;
    property TypeLibelle : etlLibelle read FTypeLibelle write FTypeLibelle;
    property UseSoap : boolean read FUseSoap write SetUseSoap;
    property Dictionary : dicIdType read Get_Dictionary write Set_Dictionary;
    property LCID : longint read GetLCID write SetLCID;
    property ChildListBox : TCustomDicListBox read FChildListBox write SetChildListBox;
    property ChildComboBox : TCustomDicComboBox read FChildComboBox write SetChildComboBox;
    property ColorFiltered : TColor read FColorFiltered write FColorFiltered;
    property Libelle : String read getLibelle write SetLibelle;
  end;

type
  TDicListBox = class (TCustomDicListBox)
  published
    property Align;
    property BorderStyle;
    property Color;
    property Columns;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    property ExtendedSelect;
    property Font;
    property ImeMode;
    property ImeName;
    property IntegralHeight;
    property ItemHeight;
//    property Items;
    property MultiSelect;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Sorted;
    property Style;
    property TabOrder;
    property TabStop;
    property TabWidth;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;


type
  TDicComboBox = class(TCustomDicComboBox)
  published
    property Align;
    property AutoComplete default True;
    property AutoDropDown default False;
    property AutoCloseUp default False;
    property BevelEdges;
    property BevelInner;
    property BevelKind default bkNone;
    property BevelOuter;
    property Style; {Must be published before Items}
    property Anchors;
    property BiDiMode;
    property CharCase;
    property Color;
    property Constraints;
    property Ctl3D;
    property DragCursor;
    property DragKind;
    property DragMode;
    property DropDownCount;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
    property ItemHeight;
    property ItemIndex default -1;
    property MaxLength;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Sorted;
    property TabOrder;
    property TabStop;
    property Text;
    property Visible;
    property OnChange;
    property OnClick;
    property OnCloseUp;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnDropDown;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnSelect;
    property OnStartDock;
    property OnStartDrag;
//    property Items; { Must be published after OnMeasureItem }
  end;

type
  TDBDicComboBox = class(TCustomDicComboBox)
  private
    FDataLink: TFieldDataLink;
    FPaintControl: TPaintControl;
    FStoreID : boolean;
    FRefreshed : boolean;
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetEditReadOnly;
    procedure SetItems(Value: TStrings);
    procedure SetReadOnly(Value: Boolean);

    procedure DataChange(Sender: TObject);
    procedure InternalDataChange (Sender : TComponent); override;

    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure WMPaint(var Message: TWMPaint); message WM_PAINT;
    function getFieldName : string;
  protected
    procedure Change; override;
    procedure Click; override;
    procedure ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer); override;
    procedure CreateWnd; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure SetStyle(Value: TComboboxStyle); override;
    procedure WndProc(var Message: TMessage); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    function ExecuteAction(Action: TBasicAction): Boolean; override;
    function UpdateAction(Action: TBasicAction): Boolean; override;
    function UseRightToLeftAlignment: Boolean; override;
    property Field: TField read GetField;
    property Text;
    property Items write SetItems;
    procedure UpdateData(Sender: TObject);
    procedure Edit;
    procedure FillIdUnite (aFieldName : AnsiString='idunite');
    procedure FillAttribute (aFieldName : AnsiString; aValue : string); overload;
    procedure FillAttribute (aFieldName : AnsiString; aValue : longint); overload;
  published
    property Style; {Must be published before Items}
    property Anchors;
    property AutoComplete;
    property AutoDropDown;
    property BevelEdges;
    property BevelInner;
    property BevelOuter;
    property BevelKind;
    property BevelWidth;
    property BiDiMode;
    property CharCase;
    property Color;
    property Constraints;
    property Ctl3D;
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DragCursor;
    property DragKind;
    property DragMode;
    property DropDownCount;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
    property ItemHeight;
//    property Items write SetItems;
    property ParentBiDiMode;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property ShowHint;
    property Sorted;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnChange;
    property OnClick;
    property OnContextPopup;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnDropDown;
    property OnEndDock;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnStartDock;
    property OnStartDrag;
    property StoreID : boolean read FStoreID write FStoreID;

(*
    property Style; {Must be published before Items}
    property Color;
    property Ctl3D;
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DragMode;
    property DragCursor;
    property DropDownCount;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
    property ItemHeight;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property ShowHint;
    property Sorted;
    property StoreID : boolean read FStoreID write FStoreID;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnChange;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnDropDown;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnStartDrag;
*)
  end;

{ TDBDicListBox }

  TDBDicListBox = class(TCustomDicListBox)
  private
    FDataLink: TFieldDataLink;
    FStoreID : boolean;
    procedure DataChange(Sender: TObject);
    procedure UpdateData(Sender: TObject);

    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);
    procedure SetItems(Value: TStrings);
    procedure WMLButtonDown(var Message: TWMLButtonDown); message WM_LBUTTONDOWN;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
  protected
    procedure Click; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    property Items write SetItems;
  published
    property Align;
    property BorderStyle;
    property Color;
    property Ctl3D default True;
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property DragCursor;
    property DragMode;
    property Enabled;
    property Font;
    property ImeMode;
    property ImeName;
    property IntegralHeight;
    property ItemHeight;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property ShowHint;
    property StoreID : boolean read FStoreID write FStoreID;
    property Style;
    property TabOrder;
    property TabStop;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;

type
  TDicCheckListBox = class(TCustomDicListBox)
  private
    FAllowGrayed: Boolean;
    FStandardItemHeight: Integer;
    FOnClickCheck: TNotifyEvent;
    FSaveStates: TList;
    procedure CNDrawItem(var Message: TWMDrawItem); message CN_DRAWITEM;
    procedure CMFontChanged(var Message: TMessage); message CM_FONTCHANGED;
    procedure ResetItemHeight;
    procedure DrawCheck( R: TRect; AState: TCheckBoxState );
    procedure SetChecked( Index: Integer; Checked: Boolean );
    function GetChecked( Index: Integer ): Boolean;
    procedure SetState( Index: Integer; AState: TCheckBoxState );
    function GetState( Index: Integer ): TCheckBoxState;
    procedure ToggleClickCheck( Index: Integer );
    procedure InvalidateCheck( Index: Integer );
    function CreateWrapper( Index: Integer ): TObject;
    function ExtractWrapper( Index: Integer ): TObject;
    function GetWrapper( Index: Integer): TObject;
    function HaveWrapper( Index: Integer): Boolean;
  protected
    procedure DrawItem(Index: Integer; Rect: TRect;
      State: TOwnerDrawState); override;
{$ifdef ver185}
    procedure SetItemData( Index: Integer; AData: longint ); override;
    function GetItemData( Index: Integer ): LongInt; override;
{$else}
    procedure SetItemData( Index: Integer; AData: nativeInt ); override;
    function GetItemData( Index: Integer ): nativeInt; override;
{$endif}
    procedure KeyPress(var Key: Char); override;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    procedure ResetContent; override;
    procedure DeleteString(Index: Integer); override;
    procedure ClickCheck; dynamic;
    procedure CreateParams(var Params: TCreateParams); override;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
    function GetCheckWidth: Integer;
  public
    destructor Destroy; override;
    property Checked[Index: Integer]: Boolean read GetChecked write SetChecked;
    property State[Index: Integer]: TCheckBoxState read GetState write SetState;
  published
    property OnClickCheck: TNotifyEvent read FOnClickCheck write FOnClickCheck;
    property Align;
    property AllowGrayed: Boolean read FAllowGrayed write FAllowGrayed default False;
    property BorderStyle;
    property Color;
    property Columns;
    property Ctl3D;
    property DragCursor;
    property DragMode;
    property Enabled;
    //property ExtendedSelect;
    property Font;
    property ImeMode;
    property ImeName;
    property IntegralHeight;
    property ItemHeight;
//    property Items;
    //property MultiSelect;
    property ParentColor;
    property ParentCtl3D;
    property ParentFont;
    property ParentShowHint;
    property PopupMenu;
    property ShowHint;
    property Sorted;
    property Style;
    property TabOrder;
    property TabStop;
    property TabWidth;
    property Visible;
    property OnClick;
    property OnDblClick;
    property OnDragDrop;
    property OnDragOver;
    property OnDrawItem;
    property OnEndDrag;
    property OnEnter;
    property OnExit;
    property OnKeyDown;
    property OnKeyPress;
    property OnKeyUp;
    property OnMeasureItem;
    property OnMouseDown;
    property OnMouseMove;
    property OnMouseUp;
    property OnStartDrag;
  end;

type
  TDBDicLookup = class (TDBLookup)
  private
    FIDDico : longint;
    procedure Set_Dictionary (value : dicIdType);
    function Get_Dictionary : dicIdType;
    procedure SetIDDictionary (value : longint);
    function GetIDDictionary : longint;
  protected
    function EditCanModify: Boolean; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
  public
    procedure DropDown; override;
    property IDDictionary : longint read GetIDDictionary write SetIDDictionary;
  published
    property Dictionary : dicIdType read Get_Dictionary write Set_Dictionary;
  end;

(*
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
*)


(*
type
  TComboBoxExt = class; //forward
  TNotifyComboEvent = procedure(Sender: TComboBoxExt; const I: Integer) of object;

  TComboBoxExt = class(TCustomComboBox)
  private
    FLastItemIndex: Integer;
    FOnItemIndexChange: TNotifyComboEvent;
    procedure WndProc(var Message: TMessage); override;
  public
    constructor Create(AOwner: TComponent); override;
	...
    property OnItemIndexChange: TNotifyComboEvent read FOnItemIndexChange write FOnItemIndexChange;

implementation

{ TComboBoxExt }

constructor TComboBoxExt.Create(AOwner: TComponent);
begin
  inherited;
  FLastItemIndex := -1;
end;

procedure TComboBoxExt.WndProc(var Message: TMessage);
begin
  inherited;
  if ((Message.Msg = WM_COMMAND) and (TWMCommand(Message).NotifyCode = CBN_SELCHANGE))
    or (Message.Msg = CB_SETCURSEL) then
    begin
      if Assigned(FOnItemIndexChange) and (FLastItemIndex <> ItemIndex) then
        FOnItemIndexChange(Self, FLastItemIndex);
      FLastItemIndex := ItemIndex;
    end;
end;
*)

procedure FillIdUnite (Sender : TObject;ACtnDataset : TCtnDataset; aFieldName : AnsiString='idunite');

implementation

uses
  UMessages,
  UdlgChoixDictio,Constantes,
  UdlgChoixSynonymeDictio,
  RTLConsts,Consts, Clipbrd,
  StrUtils,DBConsts, VDBConsts,Dialogs,
  ctnConsts,DictiosClient;


function YearToString (ADate : Tdatetime) : String;
begin
  Result := FormatDateTime('yyyy',ADate);
end;
function YearToDate (Ayear : integer) : TDate; overload;
begin
  Result := EncodeDate (aYear,01,01)
end;
function YearToDate (Ayear : AnsiString) : TDate; overload;
begin
  try
    Result := YearToDate (strToInt(aYear))
  except
  end;
end;

procedure FillIdUnite (Sender : TObject; ACtnDataset : TCtnDataset; aFieldName : AnsiString='idunite');
var
  Obj : TCustomCtnObject;
  attr : Tattribute;

begin
  if (Sender is TDBDicComboBox) then //il faudrait renvoyer IdUnité comme idsousDic
     TDBDicCombobox(sender).FillIdUnite (aFieldName);
(*
  if (Sender is TDBDicComboBox) then //il faudrait renvoyer IdUnité comme idsousDic
     begin
       if ACtnDataset = nil then
          ACtnDataset := TDBDicCombobox(sender).DataSource.dataset as TCtnDataset;

       if ACtnDataset <> nil then
          begin
            if ACtnDataset.State = dsInsert then
               Obj := ACtnDataset.InsertedObject
             else
               Obj:=(ACtnDataset.CtnObject.ObjectDetails[ACtnDataset.RecNo-1]);
          end
        else
          begin
            Obj := (TDBDicComboBox(sender).DataSource.DataSet as TCtnDataSet).CtnObject;
          end;

        if Obj <> nil then
           begin
             Attr := Obj.AttributeByName (aFieldName);
             if Attr<> nil then
                Attr.AsLongint := (Sender as TDbDicComboBox).UnitId;
           end;
     end
*)
end;


constructor TCustomDiclistBox.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FColorFiltered := clYellow;
  FOldcolor := Color;
  FLcid := cLangage; //langAppli;
end;

procedure TCustomDicListBox.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

procedure TCustomDicListBox.SetChildListBox (value : TCustomDicListBox);
begin
  if value = self then exit;
  if Assigned (FChildListBox) then
     begin
       if Assigned (FChildListBox.FMasterBox) then
           if FChildListBox.FMasterBox is TCustomListBox then
              with FChildListBox.FMasterBox as TCustomListBox do
                FChildListBox := nil
            else
           if FChildListBox.FMasterBox is TCustomComboBox then
              with FChildListBox.FMasterBox as TCustomComboBox do
                FChildComboBox := nil;
     end;

  FChildListBox := value;
  if Assigned (Value) then
     Value.FMasterBox := self;
end;

procedure TCustomDicListBox.SetChildComboBox (value : TCustomDicComboBox);
begin
  if Assigned (FChildComboBox) then
     begin
       if Assigned (FChildComboBox.FMasterBox) then
           if FChildComboBox.FMasterBox is TCustomListBox then
              with FChildComboBox.FMasterBox as TCustomListBox do
                FChildListBox := nil
            else
           if FChildComboBox.FMasterBox is TCustomComboBox then
              with FChildComboBox.FMasterBox as TCustomComboBox do
                FChildComboBox := nil;
     end;

  if not Assigned (Value) then
     if Assigned (FChildComboBox) then
        FChildComboBox.FMasterbox := nil;

  FChildComboBox := value;
  if Assigned (Value) then
     Value.FMasterBox := self;
end;

function TCustomDicListBox.GetDictionaryGeneral : TStringList;
begin
  Result := nil;
  if Dictionnaires <> nil then
     begin
       Result := Dictionnaires.DictionnaireGeneral(Dictionnaires.Databasename);
       Items.Assign (Result);
     end;
end;

procedure TCustomDicListBox.Set_Dictionary (value : dicIdType);
begin
  if GetdicIDType(FIDDico) = value then exit;
  try
    FIDDico := idDic[value];
    RefreshItems;
  except
  end;
end;

function TCustomDicListBox.get_Dictionary : dicIdType;
begin
  try
    Result := GetdicIDType(FIDDico);
  except
    Result := diDicVide;
  end;
end;

procedure TCustomDicListBox.SetUseSoap (value : boolean);
begin
  if FUseSoap <> value then
     begin
       FUseSoap := value;
       FSoapLoaded := false;
       RefreshItems;
     end;
end;

procedure TCustomDicListBox.SetIDDictionary (value : longint);
begin
  if FIDDico = Value then exit;
  FIDDico := value;
  fFlagChargement := 0;
  RefreshItems;
//  Set_Dictionary (GetdicIDType (value));
end;

function TCustomDicListBox.GetIDDictionary : longint;
begin
  Result := FIDDico;
end;

procedure TCustomDicListBox.SetItemID (value : integer);
begin
  ItemIndex := Items.IndexOf((GetTextFromID(value)));
  RefreshItems;
  RefreshSousDictionnaire (Self);
end;

procedure TCustomDicListBox.SetLCID(const Value: longint);
begin
  if FLcid = Value then exit;
  fLcid :=value;
  fFlagChargement := 0;
  RefreshItems;
end;

function TCustomDicListBox.GetItemID : longint;
begin
  Result := 0;
  if (Items.Count>0) and (ItemIndex >= 0) then
     if Dictionnaires <> nil then
        begin
          if FTypeLibelle = tlLibelle then
             Result := Dictionnaires.LibelleToID (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename)
           else
             Result := Dictionnaires.LibelleToID (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename);
        end;
end;

function TCustomDicListBox.GetUnitID : longint;
begin
  Result := 0;
  if (Items.Count>0) and(ItemIndex >=0) then
     if Dictionnaires <> nil then
        begin
          if FTypeLibelle = tlLibelle then
             Result := Dictionnaires.LibelleToIDUnite (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename)
           else
             Result := Dictionnaires.LibelleReduitToIDUnite (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename)
        end;
end;

function TCustomDicListBox.GetLCID: longint;
begin
  Result := fLcid;
end;

function TCustomDicListBox.GetLibelleReduit : String;
begin
  Result := '';
  if Dictionnaires <> nil then
     begin
       Result := Dictionnaires.IDToLibelleReduit (FIDDico,FLcid,0,ITemID,Dictionnaires.Databasename)
     end;
end;

function TCustomDicListBox.GetTextFromID (value : longint): string;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.IDToLibelle (FIDDico,FLcid,0,Value,Dictionnaires.Databasename)
        else
          Result := Dictionnaires.IDToLibelleReduit (FIDDico,FLcid,0,Value,Dictionnaires.Databasename);
     end
   else
     Result := ''
end;

procedure TCustomDicListBox.CNCommand(var Message: TWMCommand);
var
  IDSousDictio : longint;

begin
  inherited;
  RefreshSousDictionnaire (self);
end;

procedure TCustomDicListBox.RefreshSousDictionnaire (Sender : TComponent);
var
  IDSousDictio : longint;

begin
  if Dictionnaires <> nil then
     with Dictionnaires do
     begin
       if ItemIndex < 0 then exit;
       IdSousDictio := IDToIdSousDictio (FIDDico,FLcid,0,ItemID,Dictionnaires.Databasename);
       if Assigned (FChildListBox) then
          begin
            if IdSousDictio <> FChildListBox.FIDDico then
               begin
                 if IdSousDictio = 0 then
                    FChildListBox.Items.Clear
                  else
                    begin
                      FChildListBox.IdDictionary := IDSousDictio;
                      FChildListBox.RefreshItems;
                    end;
               end;
          end;

       if Assigned (FChildComboBox) then
          begin
            if IdSousDictio <> FChildComboBox.FIDDico then
               begin
                 if IdSousDictio = 0 then
                    FChildComboBox.Items.Clear
                  else
                    begin
                      FChildComboBox.IdDictionary := IDSousDictio;
                      FChildComboBox.RefreshItems;
                      FChildComboBox.InternalDataChange (Sender);
                    end;
               end;
          end;
     end;
end;

procedure TCustomDicListBox.WndProc(var Message: TMessage);
var
  I : integer;
  
begin
  if Dictionnaires <> nil then
     with Message do
     case Msg of
        WM_KEYDOWN:
          begin
            case TWMKey(Message).CharCode of
              vk_Back,vk_Delete,vk_Clear :
              begin
                i := Length (FBuffer);
                if i > 0 then
                   begin
                     dec (i);
                     FBuffer:= copy (FBuffer,1,i);
                     if FBuffer = '' then
                        Color := FOldColor;
                     Dictionnaires.Selectionne (FIDDico,fLcid,0,FBuffer,Length(fBuffer)<3,Dictionnaires.Databasename);
                     Self.RefreshItems;
                   end;
              end;
             end;
           end;
        WM_CHAR:
          begin
            case TWMKey(Message).CharCode of
              ord ('A')..ord ('Z'),
              ord ('a')..ord ('z'),
              ord ('0')..ord ('9') :
              begin
                if Length (FBuffer) < 20 then
                   begin
                     FBuffer := FBuffer + UpCase (Char (TWMKey(Message).CharCode));
                     if Length (FBuffer) = 1 then
                        begin
                          FOldColor := Color;
                          Color := FColorFiltered;
                        end;
                     Dictionnaires.Selectionne (FIDDico,fLcid,0,FBuffer,False,Dictionnaires.Databasename);
                     FSoapLoaded := false;
                     Self.RefreshItems;
                   end;
              end;
            end;
          end;
     end;
  inherited WndProc (Message);
end;

procedure TCustomDicListBox.RefreshItems;
begin
  if (csLoading in ComponentState) then exit;
//  if FUseSoap then
  if FUseSoap and (Dictionnaires = nil) then
     begin
       if (not FSoapLoaded) and (not fLoading) then
          begin
            fLoading := true;
            try
              FSoapLoaded := LoadDictionary (Items,FIdDico,Dictionnaires.Databasename,false,'');
            finally
              fLoading := false;
            end;
          end;
     end
   else
  if Dictionnaires <> nil then
     begin
       if fFlagChargement <> Dictionnaires.FlagModification(FIDDico,FLcid,0,Dictionnaires.Databasename) then
          begin
//            Items := Dictionnaires.Dictionnaire (FIDDico,Dictionnaires.Databasename);
            Items.Clear;
            Items.AddStrings (Dictionnaires.Dictionnaire (FIDDico,FLcid,0,Dictionnaires.Databasename));
            fFlagChargement := Dictionnaires.FlagModification(FIDDico,FLcid,0,Dictionnaires.Databasename);
          end;
     end;
end;

procedure TCustomDicListBox.ForceRefreshItems;
begin
  if (csLoading in ComponentState) then exit;
//  if FUseSoap then
  if FUseSoap and (Dictionnaires = nil) then
     begin
//       if not FSoapLoaded then
       if (not FLoading) then
          begin
            fLoading := true;
            try
             FSoapLoaded := LoadDictionary (Items,FIdDico,Dictionnaires.Databasename,false,'');
            finally
              fLoading := false;
            end;
          end;
     end
   else
  if Dictionnaires <> nil then
     begin
//       if fFlagChargement <> Dictionnaires.FlagModification(FIDDico) then
          begin
            items.Clear;
            Items.AddStrings(Dictionnaires.Dictionnaire (FIDDico,FLcid,0,Dictionnaires.Databasename));
            fFlagChargement := Dictionnaires.FlagModification(FIDDico,FLcid,0,Dictionnaires.Databasename);
          end;
     end;
end;

procedure TCustomDicListBox.CreateWnd;
begin
  inherited CreateWnd;
  RefreshItems;
end;

procedure TCustomDicListBox.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) then
     begin
       if (AComponent = ChildListBox) then ChildListBox := nil
     else
       if (AComponent = ChildComboBox) then ChildComboBox := nil
     else
       if (AComponent = MasterDicBox) then FMasterBox := nil;
     end;
end;

procedure TCustomDicListBox.InternalDataChange (Sender : TComponent);
begin
end;

{TCustomDicComboBox}
constructor TCustomDicComboBox.Create(AOwner : Tcomponent);
begin
  inherited create(AOwner);
  Style := csDropDown;
  FComplete:=True;
  FKey:=0;
  FMinLength:=0;
  MaxLength := 40;
  FColorFiltered := clYellow;
  FOldColor := Color;
  FLcId := cLangage; //langappli;
end;

procedure TCustomDicComboBox.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

procedure TCustomDicComboBox.CloseUp;
begin
  WaitChange := true;
  if Assigned(FOnCloseup) then FOnCloseUp(Self);
end;

procedure TCustomDicComboBox.SetComboText(const Value: string);
var
  I: Integer;
  Redraw: Boolean;

begin
  if Value <> GetComboText then
  begin
    if Style <> csDropDown then
    begin
      Redraw := (Style <> csSimple) and HandleAllocated;
      if Redraw then SendMessage(Handle, WM_SETREDRAW, 0, 0);
      try
        if Value = '' then
           I := -1
         else
           I := Items.IndexOf(Value);
        ItemIndex := I;
      finally
        if Redraw then
        begin
          SendMessage(Handle, WM_SETREDRAW, 1, 0);
          Invalidate;
        end;
      end;
      if I >= 0 then Exit;
    end;
    if Style in [csDropDown, csSimple] then
       Text := Value;
  end;
end;

procedure TCustomDicComboBox.InternalDataChange (Sender : TComponent);
begin
end;

function TCustomDicComboBox.GetComboText: string;
var
  I: Integer;
begin
  if Style in [csDropDown, csSimple] then
     Result := Text
   else
     begin
       I := ItemIndex;
       if I < 0 then Result := ''
        else
          Result := Items[I];
     end;
end;

procedure TCustomDicComboBox.KeyPress(var Key : char);
begin
  if (Items <> nil) and
     (Items.Count > 0) and
     (not (Key in [#8, #27])) then
     WaitChange := true;
  inherited KeyPress (Key);
end;

procedure TCustomDicComboBox.Change;
var
  IDSousDictio : longint;
  tmp:string;
  c:word;
  DoIt:boolean;
  i : integer;
  s : string;

begin
  inherited Change;
//  if WaitChange then
     begin
       try
       if not DroppedDown then
          if (FKey <> 8) and (FKey <> 46) and (length(text) >= FMinLength) and (Items.Count>0) then
             begin
               if FBuffer = '' then
                  FBuffer := chr(fkey);
// selectionne  dans un dictionnaire

               for c := 0 to Items.Count-1 do
               begin
                 s := items.strings[c];
                 if (fBuffer = uppercase (leftStr(s,length(fBuffer))) ) then
                    begin
                      tmp := S;
                      Text := '';
                      DoIt := true;
                    end
                  else
                 if ((Length(fBuffer)>=3) and (Pos(UpperCase(fBuffer),UpperCase(s))<> 0)) then
                    begin
                      tmp := s;
                      Text := '';
                      DoIt := true;
                    end;

                if Doit then
                   begin
                    if Assigned (FOnComplete) then
                       FOnComplete (Self,FKey,tmp,DoIt);
                     Text := Text + Tmp;
                     SelLength := length(text);
                     Break;
                   end;

               end;
             end;

// apparement ne géne pas empeche la saisie directe des dbdiccombo
// quand c'est un sousdictionnaire
// ne rafraichit le control appelant
        GetFirstMasterComboBox.RefreshSousDictionnaire (self);
      finally
        WaitChange := false;
      end;
     end;
end;

procedure TDBDicComboBox.FillIdUnite (aFieldName : AnsiString='idunite');
begin
  if aFieldName ='' then
     aFieldName :='idunite';
  FillAttribute (aFieldName,UnitID);
end;

procedure TDBDicComboBox.FillAttribute (aFieldName : AnsiString; aValue : longint);
begin
  FillAttribute (aFieldName, IntToStr(aValue));
end;

procedure TDBDicComboBox.FillAttribute (aFieldName : AnsiString; aValue : string);
var
  Obj : TCustomCtnObject;
  attr : Tattribute;
  ACtnDataset : TCtnDataset;

begin
  ACtnDataset := DataSource.dataset as TCtnDataset;

  if ACtnDataset <> nil then
     begin
       Obj := ActnDataset.CtnObject;
       if obj = nil then exit;

       if obj.CtnParentList <> nil then
          begin
            if ACtnDataset.State = dsInsert then
               Obj := ACtnDataset.InsertedObject
             else
               Obj := (ACtnDataset.CtnObject.ObjectDetails[ACtnDataset.RecNo-1]);
          end;
     end ;

  if Obj <> nil then
     begin
       if aFieldName = '' then
          aFieldName := self.GetFieldName;
       Attr := Obj.AttributeByName (aFieldName);
       if Attr<> nil then
          Attr.AsString := aValue;
     end;
end;

function TCustomDicComboBox.ChercheItemID : integer;
var
  s : string;

begin
  s := ChercheItemLibelle;
  if s <> ''  then
     begin
       Result := Dictionnaires.LibelleToID (IdDictionary,flcid,0,s,'');
       if self is TDBDicCombobox then
          TDBDicCombobox(self).FillIdUnite;
     end
   else
     Result := -1;
end;

function TCustomDicComboBox.ChercheItemLibelle : AnsiString;
var
  dlg : TDlgChoixSynonymeDictio;
  d : TCustomDicComboBox;

begin
  Result := '';
  dlg := TDlgChoixSynonymeDictio.Create(self);
  try
    dlg.IdDictionnaire := idDictionary;
    d := GetFirstMasterComboBox;
    if (d <> nil) and (d<>self)then
       begin
         dlg.IdDictionnaireParent := d.IDDictionary;
         dlg.IdItemDicParent := d.ItemID;
       end
     else
       dlg.IdDictionnaireParent := -1;

    if dlg.ShowModal = mrOk then
       begin
         if dlg.dicSource.ItemIndex >= 0 then
            begin
              Result := dlg.dicSource.Items[dlg.dicSource.ItemIndex];
              if (d <> nil) and (d<>self)then
                 begin
                   d.ItemID := dlg.IdItemDicParent;
                   if d is TDBDicCombobox then
                      TDBDicCombobox(d).fillAttribute('',dlg.IdItemDicParent);
                 end;
            end
          else
            Result := '';
       end;
  finally
    dlg.Free;
  end;
end;


procedure TCustomDicComboBox.KeyDown(var Key: Word; Shift: TShiftState);
var
  i : integer;

begin
  if (ssCtrl in shift) and ((Key= ord('F')) or (Key=ord ('f'))) then  //ctrl F
      begin
        // ouvre une boite de dialogue de recherche dans le dictionnaire avec utilisation des synonymes
        self.SelectAll;
//        self.Text := ChercheItemLibelle(Self.IDDictionary);
        i := ChercheItemID;
        if i<> -1 then
           begin

             self.ItemID := i;
             self.text := Dictionnaires.IdToLibelle (iddictionary,FLcid,0,i,'');
           end;
        SelLength := length(text);
        exit;
      end;

  inherited KeyDown(Key,Shift);

  if (ssCtrl in shift) and ((Key= VK_ADD) or (Key=187)) then    //Ctrl+
      begin
        SendMessage(Application.Mainform.Handle,WM_SHOWEXPERT,Self.IDDictionary,ExpertDic);
        //recharge la liste
      end;

  FKey := Key;
end;

procedure TCustomDicComboBox.SetComplete(value:Boolean);
begin
  FComplete := value;
end;

procedure TCustomDicComboBox.SetMinLength(value:Word);
begin
  FMinLength:=value;
end;

procedure TCustomDicComboBox.CreateWnd;
begin
  inherited CreateWnd;
  RefreshItems;
end;

procedure TCustomDicComboBox.RefreshSousDictionnaire (Sender : TComponent);
var
  IDSousDictio : longint;

begin
  if Dictionnaires <> nil then
     with Dictionnaires do
     begin
       IdSousDictio := IDToIdSousDictio (FIDDico,FLcid,0,ItemID,Dictionnaires.Databasename);
       if Assigned (FChildListBox) then
          begin
            if IdSousDictio <> FChildListBox.FIDDico then
               begin
                 if IdSousDictio = 0 then
                    begin
                      FChildListBox.Items.Clear;
                      FChildListBox.FIDDico := 0;
                    end
                  else
                    begin
                      if Owner is TWinControl then
                         TWinControl (Owner).Refresh;
                      FChildListBox.IdDictionary := IDSousDictio;
                    end;
               end;
            FChildListBox.InternalDataChange(sender);
          end;

       if Assigned (FChildComboBox) then
          begin
            if (IdSousDictio <> FChildComboBox.FIDDico) then
               begin
                 if IdSousDictio = 0 then
                    begin
                      FChildComboBox.Items.Clear;
                      FChildComboBox.SetComboText ('');
                      FChildComboBox.FIDDico := 0;
                    end
                  else
                    begin
                      if Owner is TWinControl then
                         TWinControl (Owner).Refresh;

                      FChildComboBox.IdDictionary := IDSousDictio;
                      if FChildComboBox.Text <> '' then
                         with FChildComboBox do
                         try
                           Text := Items  [Items.IndexOf (Text)];
                         except
                           Text := '';
                         end;
                    end;
               end;
            FChildComboBox.InternalDataChange(sender);
          end;
     end;
end;

procedure TCustomDicComboBox.SetChildListBox (value : TCustomDicListBox);
begin
  if Assigned (FChildListBox) then
     begin
       if Assigned (FChildListBox.FMasterBox) then
           if FChildListBox.FMasterBox is TCustomListBox then
              with FChildListBox.FMasterBox as TCustomListBox do
                FChildListBox := nil
            else
           if FChildListBox.FMasterBox is TCustomComboBox then
              with FChildListBox.FMasterBox as TCustomComboBox do
                FChildComboBox := nil;
     end;

  FChildListBox := value;
  if Assigned (Value) then
     Value.FMasterBox := self;
end;

function TCustomDicComboBox.GetFirstMasterComboBox : TCustomDicComboBox;
var
  S : TCustomDicComboBox;

begin
  S := self;
  Result := self;
  repeat
    if Assigned (S.FMasterBox) then
       if S.FMasterBox is TCustomDicComboBox then
          Result := TCustomDiccomboBox(S.FMasterBox).GetFirstMastercomboBox;
    S := Result;
  until not Assigned (S.FMasterBox);
end;

procedure TCustomDicComboBox.SetChildComboBox (value : TCustomDicComboBox);
begin
  if value = self then exit;
  if Assigned (FChildComboBox) then
     begin
       if Assigned (FChildComboBox.FMasterBox) then
           if FChildComboBox.FMasterBox is TCustomListBox then
              with FChildComboBox.FMasterBox as TCustomListBox do
                FChildListBox := nil
            else
           if FChildComboBox.FMasterBox is TCustomComboBox then
              with FChildComboBox.FMasterBox as TCustomComboBox do
                FChildComboBox := nil;
     end;

  if not Assigned (Value) then
     if Assigned (FChildComboBox) then
        FChildComboBox.FMasterbox := nil;

  FChildComboBox := value;
  if Assigned (Value) then
     Value.FMasterBox := self;
end;

function TCustomDicComboBox.GetLibelleReduit : String;
begin
  Result := '';
  if Dictionnaires <> nil then
     Result := Dictionnaires.IDToLibelleReduit (FIDDico,FLcid,0,ITemID,Dictionnaires.Databasename)
end;

procedure TCustomDicComboBox.SetItemID (value : integer);
begin
  if self is TDBDicComboBox then
     TDBDicComboBox(self).Edit;
  self.SetComboText (GetTextFromID(value));
  if self is TDBDicComboBox then
     TDBDicComboBox(self).Change;
  RefreshItems;
  RefreshSousDictionnaire (Self);
end;

procedure TCustomDicComboBox.SetLCID(const Value: longint);
begin
  if FLcid = Value then exit;
  fLcid :=value;
  fFlagChargement := 0;
  RefreshItems;
end;

procedure TCustomDicComboBox.SetLibelle(const Value: String);
begin
  if Dictionnaires <> nil then
     setItemID (Dictionnaires.LibelleToID (FIDDico,flcid,0,value,Dictionnaires.Databasename))
   else
     Text := value;
end;

function TCustomDicComboBox.GetItemID : longint;
var
  i : longint;

begin
  Result := 0;
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.LibelleToID (FIDDico,FLcid,0,Text,Dictionnaires.Databasename)
        else
          Result := Dictionnaires.LibelleReduitToID (FIDDico,FLcid,0,Text,Dictionnaires.Databasename);
     end;
end;

function TCustomDicComboBox.GetLCID: longint;
begin
  Result := FLcId;
end;

function TCustomDicComboBox.getLibelle: String;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.IDToLibelle (FIDDico,FLcid,0,ItemID,Dictionnaires.Databasename)
        else
          Result := Dictionnaires.IDToLibelleReduit (FIDDico,FLcid,0,ItemID,Dictionnaires.Databasename);
     end;
//  Result := Text;
end;

function TCustomDicComboBox.GetUnitID : longint;
begin
  Result := 0;
//  if  (ItemIndex < 0) then
     ItemIndex := Items.IndexOf (Text);
  if (Items.Count>0) and(ItemIndex >=0) then
     if Dictionnaires <> nil then
        begin
          if FTypeLibelle = tlLibelle then
             Result := Dictionnaires.LibelleToIDUnite (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename)
           else
             Result := Dictionnaires.LibelleReduitToIDUnite (FIDDico,FLcid,0,Items [ItemIndex],Dictionnaires.Databasename);
        end;
end;

function TCustomDicComboBox.GetTextFromID (value : longint): string;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.IDToLibelle (FIDDico,FLcid,0,Value,Dictionnaires.Databasename)
        else
          Result := Dictionnaires.IDToLibelleReduit (FIDDico,FLcid,0,Value,Dictionnaires.Databasename);
     end
   else
     Result := '';
end;

function TCustomDicComboBox._GetTextFromID (value : longint): string;
begin
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.GetLibelleFromID (FLcId,0,Value,Dictionnaires.Databasename)
        else
//          Result := Dictionnaires.GetLibelleReduitFromID (Value,'');
     end
   else
     Result := '';
end;

function TCustomDicComboBox.GetDictionnaireGeneral : TStringList;
begin
  Result := nil;
  if Dictionnaires <> nil then
     begin
       Result := Dictionnaires.DictionnaireGeneral(Dictionnaires.Databasename);
       Items.Assign (Result);
     end;
end;

function TCustomDicComboBox.GetIDSousDicFromLibelle (Libelle : string) : longint;
begin
  Result := 0;
  if Dictionnaires <> nil then
     begin
       if FTypeLibelle = tlLibelle then
          Result := Dictionnaires.GetIDSousDicFromLibelle (FLcid,0,Libelle,Dictionnaires.Databasename)
        else
          Result := Dictionnaires.GetIDSousDicFromLibelleReduit (FLcId,0,Libelle,Dictionnaires.Databasename);
     end;
end;

function TCustomDicComboBox.GetIDSousDicFromID (ID : longint) : longint;
begin
  Result := 0;
  if Dictionnaires <> nil then
     begin
       Result := Dictionnaires.GetIDSousDicFromID (ID,FLcid,0,Dictionnaires.Databasename)
     end;
end;

procedure TCustomDicComboBox.Set_Dictionary (value : dicIdType);
begin
  if FIDDico = idDic[value] then exit;
  try
    FIDDico := idDic[value];
    RefreshItems;
  except
  end;
end;

function TCustomDicComboBox.Get_Dictionary : dicIdType;
begin
  try
    Result := GetdicIDType(FIDDico);
  except
    Result := diDicVide;
  end;
end;

procedure TCustomDicComboBox.SetUseSoap (value : boolean);
begin
  if FUseSoap <> value then
     begin
       FUseSoap := value;
       RefreshItems;
     end;
end;

procedure TCustomDicComboBox.SetIDDictionary (value : longint);
begin
  if FIDDico = value then exit;
  FIDDico := value;
  fFlagChargement := 0;
  RefreshItems;
//  SetDictionary (GetdicIDType (value));
end;

function TCustomDicComboBox.GetIDDictionary : longint;
begin
  Result := FIDDico
end;

procedure TCustomDicComboBox.RefreshItems;
var
  oldText : string;

begin
  if (csLoading in ComponentState) then exit;
  if FUseSoap and (Dictionnaires = nil) then
     begin
       if (not FSoapLoaded) and (not fLoading) then
          begin
            fLoading := true;
            try
              FSoapLoaded := LoadDictionary (Items,FIdDico,Dictionnaires.Databasename,false,'');
            finally
              fLoading := false;
            end;
          end;
     end
   else
  if Dictionnaires <> nil then
     begin
       if fFlagChargement <> Dictionnaires.FlagModification(FIDDico,fLcId,0,Dictionnaires.Databasename) then
          begin
            oldText := Text;
            try
              Items.Clear;
              Items.AddStrings (Dictionnaires.Dictionnaire (FIDDico,FLcid,0,Dictionnaires.Databasename));
            finally
              Text := oldText;
            end;
            fFlagChargement := Dictionnaires.FlagModification(FIDDico,FLcid,0,Dictionnaires.Databasename);
          end;
     end;
end;

procedure TCustomDicComboBox.ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer);
var
  I : integer;

begin
  with Message do
   case Msg of
    CBN_DROPDOWN:
      begin
        RefreshItems;
      end;
    CBN_CLOSEUP:
      if FBuffer <> '' then
         begin
           FBuffer := '';
           Color := FOldColor;
           Dictionnaires.Selectionne (FIDDico,FLcid,0,FBuffer,Length(fbuffer)<3,Dictionnaires.Databasename);
           Self.RefreshItems;
         end;
    WM_KEYDOWN:
//       if DroppedDown then
          begin
            case TWMKey(Message).CharCode of
              vk_Back,vk_Delete,vk_Clear :
                begin
                i := Length (FBuffer);
                if i > 0 then
                   begin
                     dec (i);
                     FBuffer:= LeftStr(FBuffer,i);
                     if FBuffer = '' then
                        Color := FOldColor;

                 if DroppedDown then
                    begin
                     Dictionnaires.Selectionne (FIDDico,FLcid,0,FBuffer,Length(fbuffer)<3,Dictionnaires.Databasename);
                     Self.RefreshItems;
                     self.Text := FBuffer;
                     exit;
                    end;
                   end;
              end;
             end;
           end;
    WM_CHAR:
       begin
         case TWMKey(Message).CharCode of
            ord ('a')..ord ('z'):
            TWMKey(Message).CharCode := ord (UpCase (Char (TWMKey(Message).CharCode)));
         end;
//         if DroppedDown then
            begin
              if Dictionnaires <> nil then
                 case TWMKey(Message).CharCode of
                   ord ('A')..ord ('Z'),
                   ord ('0')..ord ('9') :
                   begin
                     if Length (FBuffer) < 20 then
                        begin
                          FBuffer := FBuffer + Char (TWMKey(Message).CharCode);
                          if Length (FBuffer) = 1 then
                             begin
                               FOldColor := Color;
                               Color := FColorFiltered;
                             end;

                       if DroppedDown then
                          begin
                          dictionnaires.Selectionne (FIDDico,FLcid,0,FBuffer,Length(fbuffer)<3,Dictionnaires.Databasename);
                          Self.RefreshItems;
                          self.Text := FBuffer;
                          exit;
                         end;
                        end;
                   end;
                 end;
            end;
          end;
   end;
  inherited ComboWndProc (Message,ComboWnd,ComboProc);
  with Message do
   case Msg of
    CBN_CLOSEUP: CloseUp;
   end;
end;

procedure TCustomDicComboBox.WndProc(var Message: TMessage);
begin
  inherited WndProc(Message);
end;

procedure TCustomDicComboBox.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) then
     begin
       if (AComponent = ChildListBox) then ChildListBox := nil
     else
       if (AComponent = ChildComboBox) then ChildComboBox := nil
     else
       if (AComponent = MasterDicBox) then FMasterBox := nil;
     end;
end;

{ TDBDicComboBox }
constructor TDBDicComboBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable];
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnUpdateData := UpdateData;
  FDataLink.OnEditingChange := EditingChange;
  FPaintControl := TPaintControl.Create(Self, 'COMBOBOX');
  FStoreID := true;
  FRefreshed := false;
  FLcid := cLangage;  //langappli;
end;

destructor TDBDicComboBox.Destroy;
begin
  FPaintControl.Free;
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

procedure TDBDicComboBox.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState) then
     InternalDataChange (self);
end;

procedure TDBDicComboBox.Notification(AComponent: TComponent; Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBDicComboBox.CreateWnd;
begin
  inherited CreateWnd;
  SetEditReadOnly;
end;

procedure TDBDicComboBox.Change;
begin
  FDataLink.Edit;
  inherited Change;
  FDataLink.Modified;
end;

procedure TDBDicComboBox.Edit;
begin
  FDataLink.Edit;
end;

function TDBDicCombobox.getFieldName : string;
begin
  if (fDatalink <> nil) and (FDataLink.Field <> nil) then
      result := FDataLink.Field.FieldName
    else
      Result := '';
end;

procedure TDBDicComboBox.InternalDataChange (Sender : TComponent);
var
  Libelle : string;
  Tmp : TDBDicComboBox;

begin
  if (FDataLink.Field <> nil) and
      (FDataLink.Field.FieldName <> '') then
    begin
      try
        if Sender <> self then
           begin
             if StoreID then
                Libelle := GetTextFromID (FDataLink.Field.AsInteger)
              else
                Libelle := FDataLink.Field.Text;
             {Rafraichissement des sous Dictionnaires}
             SetComboText  (Libelle);
           end
         else
           begin
             Tmp := GetFirstMasterComboBox as TDBDicComboBox;
             if Tmp = self then
                begin
                 case FDataLink.Field.DataType of
                   ftDate,ftDateTime :
                      Libelle := YearToString (FDataLink.Field.AsDateTime)
                   else
                      if StoreID then
                         Libelle := GetTextFromID (FDataLink.Field.AsInteger)
                       else
                         Libelle := FDataLink.Field.Text;
                  end;

                  {Rafraichissement des sous Dictionnaire}
                  SetComboText  (Libelle);
                end;
           end;
        FRefreshed := true;
        RefreshSousDictionnaire(sender);
      except
      end;
    end
  else
    begin
      if csDesigning in ComponentState then
         SetComboText(Name)
//         SetComboText('')
       else
         SetComboText('');
    end;
end;

procedure TDBDicComboBox.DataChange(Sender: TObject);
var
  Tmp : TDBDicComboBox;

begin
  if DroppedDown then Exit;
  FRefreshed := false;
  Tmp := GetFirstMasterComboBox as TDBDicComboBox;
  if Tmp = self then
     InternalDataChange (self)
   else
    if Tmp.FRefreshed then
       Tmp.InternalDataChange (self);
end;

procedure TDBDicComboBox.UpdateData(Sender: TObject);
begin
  try
     case FDataLink.Field.DataType of
       ftDate,ftDateTime :
           FDataLink.Field.AsDateTime := yearToDate(GetComboText)
       else
        if StoreID then
           FDataLink.Field.AsInteger := ItemID
          else
            FDataLink.Field.Text := GetComboText;
    end;
  except
  end;
end;

procedure TDBDicComboBox.Click;
begin
  FDataLink.Edit;
  inherited Click;
  FDataLink.Modified;
end;

function TDBDicComboBox.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBDicComboBox.SetDataSource(Value: TDataSource);
begin
  if not (FDataLink.DataSourceFixed and (csLoading in ComponentState)) then
     FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBDicComboBox.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBDicComboBox.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBDicComboBox.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBDicComboBox.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBDicComboBox.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDBDicComboBox.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if Key in [VK_BACK, VK_DELETE, VK_UP, VK_DOWN, 32..255] then
     begin
       if not FDataLink.Edit and (Key in [VK_UP, VK_DOWN]) then
          Key := 0;
     end;
end;

procedure TDBDicComboBox.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  if not StoreID then
     begin
       if (Key in [#32..#255]) and (FDataLink.Field <> nil) and
          not FDataLink.Field.IsValidChar(Key) then
          begin
            MessageBeep(0);
            Key := #0;
          end;
     end;

  case Key of
    ^H, ^V, ^X, ^F,#32..#255:
      FDataLink.Edit;
    #27:
      begin
        FDataLink.Reset;
        SelectAll;
      end;
  end;
end;

procedure TDBDicComboBox.EditingChange(Sender: TObject);
begin
  SetEditReadOnly;
end;

procedure TDBDicComboBox.SetEditReadOnly;
begin
  if (Style in [csDropDown, csSimple]) and HandleAllocated then
    SendMessage(EditHandle, EM_SETREADONLY, Ord(not FDataLink.Editing), 0);
end;

procedure TDBDicComboBox.WndProc(var Message: TMessage);
begin
  if not (csDesigning in ComponentState) then
    case Message.Msg of
      WM_COMMAND:
        if TWMCommand(Message).NotifyCode = CBN_SELCHANGE then
          if not FDataLink.Edit then
          begin
            if Style <> csSimple then
              PostMessage(Handle, CB_SHOWDROPDOWN, 0, 0);
            Exit;
          end;
      CB_SHOWDROPDOWN:
        if Message.WParam <> 0 then FDataLink.Edit else
          if not FDataLink.Editing then
             InternalDataChange (self); {Restore text}
//             DataChange(Self); {Restore text}
      WM_CREATE,
      WM_WINDOWPOSCHANGED,
      CM_FONTCHANGED:
        FPaintControl.DestroyHandle;
    end;
  inherited WndProc(Message);
end;

procedure TDBDicComboBox.ComboWndProc(var Message: TMessage; ComboWnd: HWnd; ComboProc: Pointer);
begin
  if not (csDesigning in ComponentState) then
    case Message.Msg of
      WM_LBUTTONDOWN:
        if (Style = csSimple) and (ComboWnd <> EditHandle) then
          if not FDataLink.Edit then Exit;
    end;
  inherited ComboWndProc(Message, ComboWnd, ComboProc);
end;

procedure TDBDicComboBox.CMEnter(var Message: TCMEnter);
begin
  inherited;
  if SysLocale.FarEast and FDataLink.CanModify then
    SendMessage(EditHandle, EM_SETREADONLY, Ord(False), 0);
end;

procedure TDBDicComboBox.CMExit(var Message: TCMExit);
begin
  try
// Modif du 04/08/2005
    FDataLink.Modified;
// fin de l'ajout
    FDataLink.UpdateRecord;
  except
    SelectAll;
    SetFocus;
    raise;
  end;
  inherited;
end;

procedure TDBDicComboBox.WMPaint(var Message: TWMPaint);
var
  S: string;
  R: TRect;
  P: TPoint;
  Child: HWND;

begin
  if csPaintCopy in ControlState then
  begin
    if FDataLink.Field <> nil then S := FDataLink.Field.Text else S := '';
    if Style = csDropDown then
    begin
      SendMessage(FPaintControl.Handle, WM_SETTEXT, 0, Longint(PChar(S)));
      SendMessage(FPaintControl.Handle, WM_PAINT, Message.DC, 0);
      Child := GetWindow(FPaintControl.Handle, GW_CHILD);
      if Child <> 0 then
      begin
        winapi.Windows.GetClientRect(Child, R);
        Winapi.Windows.MapWindowPoints(Child, FPaintControl.Handle, R.TopLeft, 2);
        GetWindowOrgEx(Message.DC, P);
        SetWindowOrgEx(Message.DC, P.X - R.Left, P.Y - R.Top, nil);
        IntersectClipRect(Message.DC, 0, 0, R.Right - R.Left, R.Bottom - R.Top);
        SendMessage(Child, WM_PAINT, Message.DC, 0);
      end;
    end
    else
    begin
      SendMessage(FPaintControl.Handle, CB_RESETCONTENT, 0, 0);
      if Items.IndexOf(S) <> -1 then
      begin
        SendMessage(FPaintControl.Handle, CB_ADDSTRING, 0, Longint(PChar(S)));
        SendMessage(FPaintControl.Handle, CB_SETCURSEL, 0, 0);
      end;
      SendMessage(FPaintControl.Handle, WM_PAINT, Message.DC, 0);
    end;
  end else
    inherited;
end;

procedure TDBDicComboBox.SetItems(Value: TStrings);
begin
//  inherited SetItems(Value);
  items.Clear;
  items.AddStrings(value);
  InternalDataChange (self);
end;

procedure TDBDicCombobox.SetStyle(Value: TComboboxStyle);
begin
  if (Value = csSimple) and Assigned(FDatalink) and FDatalink.DatasourceFixed then
    DatabaseError(SNotReplicatable);
  inherited SetStyle(Value);
end;

procedure TDBDicCombobox.CMGetDatalink(var Message: TMessage);
begin
//  Message.Result := Integer(FDataLink);
  Message.Result := Winapi.Windows.LRESULT(FDataLink);
end;

function TDBDicComboBox.UseRightToLeftAlignment: Boolean;
begin
  Result := DBUseRightToLeftAlignment(Self, Field);
end;

function TDBDicComboBox.ExecuteAction(Action: TBasicAction): Boolean;
begin
  Result := inherited ExecuteAction(Action) or (FDataLink <> nil) and
    FDataLink.ExecuteAction(Action);
end;

function TDBDicComboBox.UpdateAction(Action: TBasicAction): Boolean;
begin
  Result := inherited UpdateAction(Action) or (FDataLink <> nil) and
    FDataLink.UpdateAction(Action);
end;


{ TDBDicListBox }
constructor TDBDicListBox.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnUpdateData := UpdateData;
  FStoreID := true;
end;

destructor TDBDicListBox.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

procedure TDBDicListBox.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBDicListBox.DataChange(Sender: TObject);
begin
  if FDataLink.Field <> nil then
     begin
      try
      if StoreID then
         ItemIndex := Items.IndexOf(GetTextFromID (FDataLink.Field.AsInteger))
       else
         ItemIndex := Items.IndexOf(FDataLink.Field.Text);
      except
      end;
     end
   else
     ItemIndex := -1;
end;

procedure TDBDicListBox.UpdateData(Sender: TObject);
begin
  if (Items.Count>0) and (ItemIndex >= 0) then
     begin
       try
       if StoreID then
          FDataLink.Field.AsInteger := ItemID
        else
          FDataLink.Field.Text := Items[ItemIndex]
       except
       end;
     end
    else
      FDataLink.Field.Text := '';
end;

procedure TDBDicListBox.Click;
begin
  if FDataLink.Edit then
  begin
    inherited Click;
    FDataLink.Modified;
  end;
end;

function TDBDicListBox.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBDicListBox.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBDicListBox.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBDicListBox.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBDicListBox.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBDicListBox.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBDicListBox.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDBDicListBox.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if Key in [VK_PRIOR, VK_NEXT, VK_END, VK_HOME, VK_LEFT, VK_UP,
    VK_RIGHT, VK_DOWN] then
    if not FDataLink.Edit then Key := 0;
end;

procedure TDBDicListBox.KeyPress(var Key: Char);
begin
  inherited KeyPress(Key);
  case Key of
    #32..#255:
      if not FDataLink.Edit then Key := #0;
    #27:
      FDataLink.Reset;
  end;
end;

procedure TDBDicListBox.WMLButtonDown(var Message: TWMLButtonDown);
begin
  if FDataLink.Edit then inherited
  else
  begin
    SetFocus;
    with Message do
      MouseDown(mbLeft, KeysToShiftState(Keys), XPos, YPos);
  end;
end;

procedure TDBDicListBox.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
    SetFocus;
    raise;
  end;
  inherited;
end;

procedure TDBDicListBox.SetItems(Value: TStrings);
begin
//  Items.Assign(Value);
  items.Clear;
  items.AddStrings(value);
  DataChange(Self);
end;

type
  TCheckListBoxDataWrapper = class
  private
    FData: LongInt;
    FState: TCheckBoxState;
    procedure SetChecked( Check: Boolean );
    function GetChecked: Boolean;
  public
    class function GetDefaultState: TCheckBoxState;
    property Checked: Boolean read GetChecked write SetChecked;
    property State: TCheckBoxState read FState write FState;
  end;



var
  FCheckWidth, FCheckHeight: Integer;

procedure GetCheckSize;
begin
  with TBitmap.Create do
    try
      Handle := LoadBitmap( 0, PChar(32759) );
      FCheckWidth := Width div 4;
      FCheckHeight := Height div 3;
    finally
      Free;
    end;
end;

{ TCheckListBoxDataWrapper }
procedure TCheckListBoxDataWrapper.SetChecked( Check: Boolean );
begin
  if Check then FState := cbChecked else FState := cbUnchecked;
end;

function TCheckListBoxDataWrapper.GetChecked: Boolean;
begin
  Result := FState = cbChecked;
end;

class function TCheckListBoxDataWrapper.GetDefaultState: TCheckBoxState;
begin
  Result := cbUnchecked;
end;

{ TDicCheckListBox }
destructor TDicCheckListBox.Destroy;
begin
  FSaveStates.Free;
  inherited;
end;

procedure TDicCheckListBox.CreateWnd;
begin
  inherited CreateWnd;
  if FSaveStates <> nil then
  begin
    FSaveStates.Free;
    FSaveStates := nil;
  end;
  ResetItemHeight;
end;

procedure TDicCheckListBox.DestroyWnd;
var
  I: Integer;
  FWrappers: TList;
begin
  FWrappers := nil;
  if Items.Count > 0 then
  begin
    FSaveStates := TList.Create;
    FWrappers := TList.Create;
    for I := 0 to Items.Count -1 do
    begin
      FSaveStates.Add( TObject( State[I]) );
      FWrappers.Add( ExtractWrapper( I ) );
    end;
  end;
  inherited DestroyWnd;
  if FWrappers <> nil then
  begin
    for I := 0 to FWrappers.Count-1 do
      TCheckListBoxDataWrapper(FWrappers[I]).Free;
    FWrappers.Free;
  end;
end;

procedure TDicCheckListBox.CreateParams(var Params: TCreateParams);
begin
  inherited;
  with Params do
    if Style and (LBS_OWNERDRAWFIXED or LBS_OWNERDRAWVARIABLE ) = 0 then
      Style := Style or LBS_OWNERDRAWFIXED;
end;

function TDicCheckListBox.GetCheckWidth: Integer;
begin
  Result := FCheckWidth + 2;
end;

procedure TDicCheckListBox.CMFontChanged(var Message: TMessage);
begin
  inherited;
  ResetItemHeight;
end;

procedure TDicCheckListBox.ResetItemHeight;
begin
  if HandleAllocated and (Style = lbStandard) then
  begin
    Canvas.Font := Font;
    FStandardItemHeight := Canvas.TextHeight('Wg');
    Perform(LB_SETITEMHEIGHT, 0, FStandardItemHeight);
  end;
end;


procedure TDicCheckListBox.DrawItem(Index: Integer; Rect: TRect;
  State: TOwnerDrawState);
var
  R: TRect;
  SaveEvent: TDrawItemEvent;
begin

  if Index < Items.Count then
  begin
    R := Rect;
    R.Right := Rect.Left;
    R.Left := R.Right - GetCheckWidth;
    DrawCheck( R, GetState( Index ) );
  end;

  if (Style = lbStandard) and Assigned(OnDrawItem) then
  begin
    // Force lbStandard list to ignore OnDrawItem event.
    SaveEvent := OnDrawItem;
    OnDrawItem := nil;
    try
      inherited;
    finally
      OnDrawItem := SaveEvent;
    end;
  end
  else
    inherited;
end;


procedure TDicCheckListBox.CNDrawItem(var Message: TWMDrawItem);
begin 
    with Message.DrawItemStruct^ do
        rcItem.Left := rcItem.Left + GetCheckWidth;
    inherited;
end;


procedure TDicCheckListBox.DrawCheck( R: TRect; AState: TCheckBoxState );
var
  DrawState: Integer;
  DrawRect: TRect;
begin
  case AState of
    cbChecked:
      DrawState := DFCS_BUTTONCHECK or DFCS_CHECKED;
    cbUnchecked:
      DrawState := DFCS_BUTTONCHECK;
    else // cbGrayed
      DrawState := DFCS_BUTTON3STATE or DFCS_CHECKED;
  end;
  DrawRect.Left := R.Left + (R.Right - R.Left - FCheckWidth) div 2;
  DrawRect.Top := R.Top + (R.Bottom - R.Top - FCheckWidth) div 2;
  DrawRect.Right := DrawRect.Left + FCheckWidth;
  DrawRect.Bottom := DrawRect.Top + FCheckHeight;

  DrawFrameControl( Canvas.Handle,
     DrawRect,  DFC_BUTTON,  DrawState);

end;



procedure TDicCheckListBox.SetChecked( Index: Integer; Checked: Boolean );
begin
  if Checked <> GetChecked( Index ) then
  begin
    TCheckListBoxDataWrapper(GetWrapper(Index)).SetChecked( Checked );
    InvalidateCheck( Index );
  end;
end;

procedure TDicCheckListBox.SetState( Index: Integer; AState: TCheckBoxState );
begin
  if AState <> GetState( Index ) then
  begin
    TCheckListBoxDataWrapper(GetWrapper(Index)).State := AState;
    InvalidateCheck( Index );
  end;
end;

procedure TDicCheckListBox.InvalidateCheck( Index: Integer );
var
  R: TRect;
begin
  R := ItemRect( Index );
  R.Right := R.Left + GetCheckWidth;
  InvalidateRect(Handle, @R, not (csOpaque in ControlStyle));
  UpdateWindow(Handle);
end;

function TDicCheckListBox.GetChecked( Index: Integer ): Boolean;
begin
  if HaveWrapper( Index ) then
    Result := TCheckListBoxDataWrapper(GetWrapper(Index)).GetChecked
  else
    Result := False;
end;

function TDicCheckListBox.GetState( Index: Integer ): TCheckBoxState;
begin
  if HaveWrapper( Index ) then
    Result := TCheckListBoxDataWrapper(GetWrapper(Index)).State
  else
    Result := TCheckListBoxDataWrapper.GetDefaultState;
end;

procedure TDicCheckListBox.KeyPress(var Key: Char);
begin
  inherited;
  if (Key = ' ') then ToggleClickCheck( ItemIndex );
end;

procedure TDicCheckListBox.MouseDown(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer);
var
  Index: Integer;
begin
  inherited;
  Index := ItemAtPos(Point(X,Y),True);
  if Index <> -1 then
    if X - ItemRect(Index).Left < GetCheckWidth then
      ToggleClickCheck(Index);
end;


procedure TDicCheckListBox.ToggleClickCheck;
var
  State: TCheckBoxState;
begin
  if (Index >= 0) and (Index < Items.Count) then
  begin
    State := Self.State[Index];
    case State of
      cbUnchecked:
        if AllowGrayed then State := cbGrayed else State := cbChecked;
      cbChecked: State := cbUnchecked;
      cbGrayed: State := cbChecked;
    end;
    Self.State[Index] := State;

    ClickCheck;
  end;
end;

procedure TDicCheckListBox.ClickCheck;
begin
  if Assigned(FOnClickCheck) then FOnClickCheck(Self);
end;

{$ifdef ver185}
function TDicCheckListBox.GetItemData(Index: Integer): LongInt;
{$else}
function TDicCheckListBox.GetItemData(Index: Integer): nativeInt;
{$endif}
begin
  Result := 0;
  if HaveWrapper( Index ) then
    Result := TCheckListBoxDataWrapper(GetWrapper(Index)).FData;
end;

function TDicCheckListBox.GetWrapper( Index: Integer ): TObject;
begin
  Result := ExtractWrapper( Index );
  if Result = nil then
    Result := CreateWrapper( Index );
end;

function TDicCheckListBox.ExtractWrapper( Index: Integer ): TObject;
begin
  Result := TCheckListBoxDataWrapper(inherited GetItemData( Index ));
  if LB_ERR = Integer(Result) then
    raise EListError.CreateFmt(SListIndexError, [Index]);
  if (Result <> nil) and (not (Result is TCheckListBoxDataWrapper)) then
    Result := nil;
end;

function TDicCheckListBox.CreateWrapper( Index: Integer ): TObject;
begin
  Result := TCheckListBoxDataWrapper.Create;
  inherited SetItemData(Index, LongInt(Result));
end;

function TDicCheckListBox.HaveWrapper( Index: Integer ): Boolean;
begin
  Result := ExtractWrapper( Index ) <> nil;
end;

{$ifdef ver185}
procedure TDicCheckListBox.SetItemData(Index: Integer; AData: LongInt);
{$else}
procedure TDicCheckListBox.SetItemData(Index: Integer; AData: nativeInt);
{$endif}
var
  Wrapper: TCheckListBoxDataWrapper;
begin
  Wrapper := TCheckListBoxDataWrapper(GetWrapper( Index ));
  Wrapper.FData := AData;
  if FSaveStates <> nil then
    if FSaveStates.Count > 0 then
    begin
     Wrapper.FState := TCheckBoxState(FSaveStates[0]);
     FSaveStates.Delete(0);
    end;
end;


procedure TDicCheckListBox.ResetContent;
var
  I: Integer;
begin
  for I := 0 to Items.Count - 1 do
    if HaveWrapper(I) then
      GetWrapper( I ).Free;
  inherited;
end;

procedure TDicCheckListBox.DeleteString(Index: Integer);
begin
  if HaveWrapper(Index) then
    GetWrapper( Index ).Free;
  inherited;
end;


procedure TDBDicLookup.DropDown;
var
  s : string;

begin
  inherited;
 self.Text := SelectionDictionnaire ( self,'','',Dictionary,nil,';',self.Text,false);
//diDicDictionnaireApplication;
end;

function TDBDicLookup.EditCanModify: Boolean;
begin
  Result := false;
end;

function TDBDicLookup.GetIDDictionary: longint;
begin
  Result := FIDDico;
end;

function TDBDicLookup.Get_Dictionary: dicIdType;
begin
  try
    Result := GetdicIDType(FIDDico);
  except
    Result := diDicVide;
  end;
end;

procedure TDBDicLookup.KeyDown(var Key: Word; Shift: TShiftState);
begin
  Key := 0;
  inherited KeyDown(Key, Shift);
end;

procedure TDBDicLookup.KeyPress(var Key: Char);
begin
  Key := #0;
  inherited KeyPress(key);
end;

procedure TDBDicLookup.SetIDDictionary(value: Integer);
begin
  if FIDDico = Value then exit;
  FIDDico := value;
end;

procedure TDBDicLookup.Set_Dictionary(value: dicIdType);
begin
  if FIDDico = idDic[value] then exit;
  try
    FIDDico := idDic[value];
  except
  end;
end;

initialization
  GetCheckSize;
end.
