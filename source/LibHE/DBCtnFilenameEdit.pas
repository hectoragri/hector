{ 05/05/2003 18:29:52 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 17/04/2003 15:07:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 17/04/2003 14:18:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit DBCtnFilenameEdit;

interface

uses
  Windows,CommCtrl,SysUtils, Classes, Controls, StdCtrls,
  Mask, Messages,JvToolEdit,DB,DBCtrls;

type
  TDBCtnJvFilenameEdit = class(TJvFilenameEdit)
  private
    { Déclarations privées }
    FDataLink: TFieldDataLink;
    procedure DataChange(Sender: TObject);
    procedure EditingChange(Sender: TObject);
    function GetDataField: string;
    function GetDataSource: TDataSource;
    function GetField: TField;
    function GetReadOnly: Boolean;
    procedure SetDataField(const Value: string);
    procedure SetDataSource(Value: TDataSource);
    procedure SetReadOnly(Value: Boolean);
    procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;
    procedure CNNotify(var Message: TWMNotify); message CN_NOTIFY;
  protected
    { Déclarations protégées }
    procedure Change; virtual;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure WMCut(var Message: TMessage); message WM_CUT;
    procedure WMPaste(var Message: TMessage); message WM_PASTE;
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
    procedure DoAfterDialog(Sender: TObject;
      var Name: String; var Action: Boolean);
  public
    { Déclarations publiques }
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
    property Field: TField read GetField;
    procedure DoChange (sender : Tobject);
    procedure UpdateData(Sender: TObject);
  published
    property DataField: string read GetDataField write SetDataField;
    property DataSource: TDataSource read GetDataSource write SetDataSource;
    property ReadOnly: Boolean read GetReadOnly write SetReadOnly default False;
    property Ctl3D;
  end;

procedure Register;

implementation

constructor TDBCtnJvFilenameEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable];
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
  OnChange := DoChange;
  OnAfterDialog := DoAfterDialog;
end;

destructor TDBCtnJvFilenameEdit.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

procedure TDBCtnJvFilenameEdit.DoAfterDialog(Sender: TObject; var Name: String; var Action: Boolean);
begin
  Change;
  FileName := Name;
  UpdateData(Sender);
  DoChange (sender);
end;

procedure TDBCtnJvFilenameEdit.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState) then DataChange(Self);
end;

procedure TDBCtnJvFilenameEdit.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBCtnJvFilenameEdit.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_DELETE) or ((Key = VK_INSERT) and
     (ssShift in Shift)) then
    FDataLink.Edit;
end;

procedure TDBCtnJvFilenameEdit.KeyPress(var Key: Char);
begin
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
//        SelectAll;
        Key := #0;
      end;
  end;
end;

procedure TDBCtnJvFilenameEdit.Change;
begin
  FDataLink.Edit;
  FDataLink.Modified;
end;

function TDBCtnJvFilenameEdit.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBCtnJvFilenameEdit.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBCtnJvFilenameEdit.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBCtnJvFilenameEdit.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBCtnJvFilenameEdit.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBCtnJvFilenameEdit.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBCtnJvFilenameEdit.GetField: TField;
begin
  Result := FDataLink.Field;
end;

procedure TDBCtnJvFilenameEdit.EditingChange(Sender: TObject);
begin
//  ReadOnly := not FDataLink.Editing;
end;

procedure TDBCtnJvFilenameEdit.UpdateData(Sender: TObject);
begin
  try
    FDataLink.Field.AsString := self.FileName;
  except
  end;
end;

procedure TDBCtnJvFilenameEdit.DataChange(Sender: TObject);
var
  S : string;

begin
  if FDataLink.Field <> nil then
     begin
       try
         self.FileName := FDataLink.Field.AsString;
       except
       end;
     end;
end;

procedure TDBCtnJvFilenameEdit.WMPaste(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBCtnJvFilenameEdit.WMCut(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBCtnJvFilenameEdit.CMEnter(var Message: TCMEnter);
begin
  inherited;
  if SysLocale.FarEast and FDataLink.CanModify then
    ReadOnly := False;
end;

procedure TDBCtnJvFilenameEdit.CMExit(var Message: TCMExit);
begin
  try
    FDataLink.UpdateRecord;
  except
//    SelectAll;
    SetFocus;
    raise;
  end;
  DoExit;
end;

procedure TDBCtnJvFilenameEdit.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBCtnJvFilenameEdit.CNNotify(var Message: TWMNotify);
begin
  with Message, Message.NMHdr^ do
  begin
    Result := 0;
    case code of
      DTN_CLOSEUP:
        begin
          FDatalink.Edit;
//          DoChange(self);
        end;
    end;
    inherited;
  end;
end;

procedure TDBCtnJvFilenameEdit.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;


procedure Register;
begin
  RegisterComponents('ContrôleHE', [TDBCtnJvFilenameEdit]);
end;

end.
