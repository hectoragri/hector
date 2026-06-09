{ 11/05/2014 15:15:54 (GMT+2:00) > [escriou2] checked in   }
unit JvDBColorButton;

interface

uses
  JvColorButton,
  Windows, Messages, SysUtils, Classes, Controls, StdCtrls,
  Graphics,Forms,Dialogs,Menus,ExtCtrls, DB,DBCtrls;
{$DEFINE READONLY}

type
  TJvDBColorButton = class(TJvColorButton)
  private
{$IFDEF READONLY}
    fReadOnly: boolean;
{$ENDIF}
    FFieldDataLink: TFieldDataLink;
    FOnChange: TNotifyEvent;
    { Private declarations }
    procedure DataChange(Sender: TObject); { Triggered when data changes in DataSource. }
    procedure UpdateData(Sender: TObject); { Triggered when data in control changes (via FFieldDataLink.UpdateRecord). }
    function GetDataField: string;      { Returns data field name. }
    function GetDataSource: TDataSource; { Returns linked data source. }
    procedure SetDataField(const newFieldName: string); { Assigns new field. }
    procedure SetDataSource(newSource: TDataSource); { Assigns new data source. }
    procedure CMExit(var Message: TCMExit); message CM_Exit; { called to update data }
{$IFDEF Win32}
    procedure CMGetDataLink(var Msg: TMessage); message CM_GetDataLink;
{$ENDIF}
    procedure SetReadOnly(Value: Boolean);
    procedure SetOnChange(const Value: TNotifyEvent);
  protected
    { Protected declarations }
    procedure DoChange(Sender: TObject);
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
  public
    { Public declarations }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  published
    { Published declarations }
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
{$IFDEF READONLY}
    property ReadOnly: Boolean read fReadOnly write SetReadOnly;
{$ENDIF}
    property OnChange: TNotifyEvent read FOnChange write SetOnChange;
  end;

procedure Register;

implementation

procedure TJvDBColorButton.KeyDown(var Key: Word; Shift: TShiftState);
{	Only process the keyboard input if it is cursor motion or if the data
  link can edit the data. Otherwise, call the OnKeyDown event handler
  (if it's assigned). }
var
  KeyDownEventHandler: TKeyEvent;
begin
  if ((not ReadOnly) and FFieldDataLink.Edit) or (Key in [VK_UP, VK_DOWN, VK_LEFT,
    VK_RIGHT, VK_END, VK_HOME, VK_PRIOR, VK_NEXT]) then
    inherited KeyDown(Key, Shift)
  else
  begin                                 { Our responsibility to call OnKeyDown if it's assigned, as we're skipping inherited method. }
    KeyDownEventHandler := OnKeyDown;
    if Assigned(KeyDownEventHandler) then
      KeyDownEventHandler(Self, Key, Shift);
  end;
end;                                    { KeyDown }

procedure TJvDBColorButton.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
{	Only process mouse messages if the data link can edit the data. Otherwise,
  call the OnMouseDown event handler (if it's assigned). }
var
  MouseDownEventHandler: TMouseEvent;
begin
  if (not ReadOnly) and FFieldDataLink.Edit then { OK to edit. }
    inherited MouseDown(Button, Shift, X, Y)
  else
  begin                                 { Our responsibility to call OnMouseDown if it's assigned, as we're skipping inherited method. }
    MouseDownEventHandler := OnMouseDown;
    if Assigned(MouseDownEventHandler) then
      MouseDownEventHandler(Self, Button, Shift, X, Y);
  end;
end;                                    { MouseDown }


procedure TJvDBColorButton.DoChange(Sender: TObject);
begin
  if FFieldDataLink.Edit then
  begin
    FFieldDataLink.Modified;            { Data has changed. }
    if Assigned(FOnChange) then
      FOnChange(self);
  end;
end;                                    { Change }


procedure TJvDBColorButton.CMExit(var Message: TCMExit);
begin
  try
    FFieldDataLink.UpdateRecord;        { tell data link to update database }
  except
    SetFocus;                           { if it failed, don't let focus leave }
    raise;
  end;                                  { try/except }
  inherited;
end;                                    { CMExit }

procedure TJvDBColorButton.UpdateData(Sender: TObject);
{ UpdateData is only called after calls to both FFieldDataLink.Modified and
  FFieldDataLink.UpdateRecord. }
begin
  if not readonly then
  begin
    FFieldDataLink.Field.AsInteger := self.Color;
  end;
end;                                    { UpdateData }

procedure TJvDBColorButton.DataChange(Sender: TObject); { Triggered when data changes in DataSource. }
begin
  if FFieldDataLink.Field = nil then
  begin
    Self.Color := clBlack;
    exit;
  end;
  Self.Color := FFieldDataLink.Field.AsInteger;
end;                                    { DataChange }

function TJvDBColorButton.GetDataField: string; { Returns data field name. }
begin
    { FFieldDataLink is built in TJvDBSpinEdit.Create; there's no need to check to see if it's assigned. }
  GetDataField := FFieldDataLink.FieldName;
end;                                    { GetDataField }

function TJvDBColorButton.GetDataSource: TDataSource; { Returns linked data source. }
begin
    { FFieldDataLink is built in TJvDBSpinEdit.Create; there's no need to check to see if it's assigned. }
  GetDataSource := FFieldDataLink.DataSource;
end;                                    { GetDataSource }

procedure TJvDBColorButton.SetDataField(const newFieldName: string); { Assigns new field. }
begin
    { FFieldDataLink is built in TJvDBSpinEdit.Create; there's no need to check to see if it's assigned. }
  FFieldDataLink.FieldName := newFieldName;
end;                                    { SetDataField }

{$IFDEF Win32}

procedure TJvDBColorButton.CMGetDataLink(var Msg: TMessage);
begin
  Msg.Result := LongInt(FFieldDataLink);
end;                                    { CMGetDataLink }
{$ENDIF}

procedure TJvDBColorButton.SetDataSource(newSource: TDataSource); { Assigns new data source. }
begin
    { FFieldDataLink is built in TJvDBSpinEdit.Create; there's no need to check to see if it's assigned. }
  FFieldDataLink.DataSource := newSource;
{$IFDEF Win32}
    { Tell the new DataSource that our TJvDBSpinEdit component should be notified
      (using the Notification method) if the DataSource is ever removed from
      a data module or form that is different than the owner of this control. }
  if newSource <> nil then
    newSource.FreeNotification(Self);
{$ENDIF}
end;                                    { SetDataSource }


constructor TJvDBColorButton.Create(AOwner: TComponent);
{ Creates an object of type TJvDBSpinEdit, and initializes properties. }
begin
  inherited Create(AOwner);
  OtherCaption := '&Autres...';
  EdgeWidth := 1;
  ArrowWidth := 16;
  FFieldDataLink := TFieldDataLink.Create;
  FFieldDataLink.Control := Self;
  FFieldDataLink.OnDataChange := DataChange; { So we can respond to changes in data. }
  FFieldDataLink.OnUpdateData := UpdateData; { So data in linked table is updated when user edits control. }
  inherited OnChange := self.DoChange;
end;                                    { Create }

destructor TJvDBColorButton.Destroy;
begin
  FFieldDataLink.Free;
  inherited Destroy;
end;                                    { Destroy }

{$IFDEF READONLY}

procedure TJvDBColorButton.SetReadOnly(Value: Boolean);
begin
  if fReadOnly <> Value then
  begin
    fReadOnly := Value;
    FFieldDataLink.ReadOnly := Value;
  end;

end;                                    {SetReadOnly}
{$ENDIF}

procedure TJvDBColorButton.SetOnChange(const Value: TNotifyEvent);
begin
  FOnChange := Value;
end;


procedure Register;
begin
  RegisterComponents('ContrôleHE', [TJvDBColorButton]);
end;

end.
