{ 26/03/2016 17:03:27 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 18/09/2014 08:30:46 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 15/07/2014 13:21:49 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 16/02/2005 16:10:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 08/04/2003 19:19:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$I Directives.pas}
unit DBDateTime;

{$R-}

interface

uses Windows, Classes, StdCtrls, DB,
     Controls, Messages, SysUtils,
     Forms, Graphics, Menus, Buttons, DBGrids,
     Grids, DBCtrls,
     Mask,CommCtrl,ComCtrls,
     JvDBDateTimePicker,JvDBDatePickerEdit;

type
//  TjvDBCtnDateTimePicker = class (TJvDBDateTimePicker)
  TjvDBCtnDateTimePicker = class (TJvDBDatePickerEdit)
  private
    procedure CNNotify(var Msg: TWMNotify); message CN_NOTIFY;
    procedure UpdateCalendar(CalHandle: THandle);
  public
    constructor Create (aOwner : TComponent); override;
  end;

type
  TDBDateTimePicker = class(TDateTimePicker)
  private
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
    procedure Change; virtual;
    procedure Loaded; override;
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure WMCut(var Message: TMessage); message WM_CUT;
    procedure WMPaste(var Message: TMessage); message WM_PASTE;
    procedure CMEnter(var Message: TCMEnter); message CM_ENTER;
    procedure CMExit(var Message: TCMExit); message CM_EXIT;
  public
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

implementation

uses DBConsts;

const
  sNondefinie = 'Non définie';

procedure SetCalendarStyle(AHandle:THandle; Value: Integer; UseStyle: Boolean);
var
  Style: Integer;
begin
  if AHandle <> 0 then
  begin
    Style := GetWindowLong(AHandle, GWL_STYLE);
    if not UseStyle then Style := Style and not Value
    else Style := Style or Value;
    SetWindowLong(AHandle, GWL_STYLE, Style);
  end;
end;

procedure TjvDBCtnDateTimePicker.CNNotify(var Msg: TWMNotify);
var
  ACal: THandle;
  ST: TSystemTime;

begin
  with Msg do
    case NMHdr^.code of
      DTN_DROPDOWN:
        begin
//          if DateTime = 0 then
          if Date = 0 then
             begin
//               DateTime := Now;
               ACal := DateTime_GetMonthCal(Handle);
//               UpdateCalendar(ACal);
               DateTimeToSystemTime(Now, ST);
               MonthCal_SetCurSel(ACal, ST);
//               DateTime := 0;
             end;
        end;
      DTN_CLOSEUP:
        begin
//          TControl(Self.Parent.Parent.Owner).Perform (cbn_closeup,0,longint (Self.Parent.Parent));
        end;
    end;
  inherited;
end;

constructor TjvDBCtnDateTimePicker.Create(aOwner: TComponent);
begin
  inherited create (aOwner);
//    DropDownDate: TDate read FDropDownDate write FDropDownDate;
    // The Date/Time (depending on the Kind property) that represents an empty "null" value, default is 1899-12-31
//  NullDate := 0;
    // The text to display when NullDate = Date/Time
//  NullText:= sNondefinie;

end;

procedure TJvDBCtnDateTimePicker.UpdateCalendar(CalHandle: THandle);
begin
  if CalHandle <> 0 then
  begin
(*
    SetCalendarStyle(CalHandle,MCS_WEEKNUMBERS, WeekNumbers);
    SetCalendarStyle(CalHandle,MCS_NOTODAY, not ShowToday);
    SetCalendarStyle(CalHandle,MCS_NOTODAYCIRCLE, not ShowTodayCircle);
*)
  end;
end;

constructor TDBDateTimePicker.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  ControlStyle := ControlStyle + [csReplicatable];
  FDataLink := TFieldDataLink.Create;
  FDataLink.Control := Self;
  FDataLink.OnDataChange := DataChange;
  FDataLink.OnEditingChange := EditingChange;
  FDataLink.OnUpdateData := UpdateData;
  OnChange := DoChange;
end;

destructor TDBDateTimePicker.Destroy;
begin
  FDataLink.Free;
  FDataLink := nil;
  inherited Destroy;
end;

procedure TDBDateTimePicker.Loaded;
begin
  inherited Loaded;
  if (csDesigning in ComponentState) then DataChange(Self);
end;

procedure TDBDateTimePicker.Notification(AComponent: TComponent;
  Operation: TOperation);
begin
  inherited Notification(AComponent, Operation);
  if (Operation = opRemove) and (FDataLink <> nil) and
    (AComponent = DataSource) then DataSource := nil;
end;

procedure TDBDateTimePicker.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(Key, Shift);
  if (Key = VK_DELETE) or ((Key = VK_INSERT) and
     (ssShift in Shift)) then
    FDataLink.Edit;
end;

procedure TDBDateTimePicker.KeyPress(var Key: Char);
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

procedure TDBDateTimePicker.Change;
begin
  FDataLink.Edit;
  FDataLink.Modified;
end;

function TDBDateTimePicker.GetDataSource: TDataSource;
begin
  Result := FDataLink.DataSource;
end;

procedure TDBDateTimePicker.SetDataSource(Value: TDataSource);
begin
  FDataLink.DataSource := Value;
  if Value <> nil then Value.FreeNotification(Self);
end;

function TDBDateTimePicker.GetDataField: string;
begin
  Result := FDataLink.FieldName;
end;

procedure TDBDateTimePicker.SetDataField(const Value: string);
begin
  FDataLink.FieldName := Value;
end;

function TDBDateTimePicker.GetReadOnly: Boolean;
begin
  Result := FDataLink.ReadOnly;
end;

procedure TDBDateTimePicker.SetReadOnly(Value: Boolean);
begin
  FDataLink.ReadOnly := Value;
end;

function TDBDateTimePicker.GetField: TField;
begin
  Result := FDataLink.Field;
end;


procedure TDBDateTimePicker.EditingChange(Sender: TObject);
begin
//  ReadOnly := not FDataLink.Editing;
end;

procedure TDBDateTimePicker.UpdateData(Sender: TObject);
begin
  try
   if Kind = dtkDate then
     FDataLink.Field.AsDateTime := self.Date
   else
  if Kind = dtkTime then
     FDataLink.Field.AsDateTime := self.Time;
  except
  end;
end;

procedure TDBDateTimePicker.DataChange(Sender: TObject);
var
  S : string;

begin
  if FDataLink.Field <> nil then
     begin
       try
         if Kind = dtkDate then
            begin
              S := DateToStr (FDataLink.Field.AsDateTime);
              try
                self.Date := StrToDate (S);
              except
              end;
//              self.refresh;
//              self.text:=S;
            end
          else
         if Kind = dtkTime then
            self.DateTime := FDataLink.Field.AsDateTime;
       except
       end;
     end;
end;

procedure TDBDateTimePicker.WMPaste(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBDateTimePicker.WMCut(var Message: TMessage);
begin
  FDataLink.Edit;
  inherited;
end;

procedure TDBDateTimePicker.CMEnter(var Message: TCMEnter);
begin
  inherited;
  if SysLocale.FarEast and FDataLink.CanModify then
    ReadOnly := False;
end;

procedure TDBDateTimePicker.CMExit(var Message: TCMExit);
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

procedure TDBDateTimePicker.CMGetDataLink(var Message: TMessage);
begin
  Message.Result := Integer(FDataLink);
end;

procedure TDBDateTimePicker.CNNotify(var Message: TWMNotify);
begin
  with Message, Message.NMHdr^ do
  begin
    Result := 0;
    case code of
      DTN_DATETIMECHANGE:
        begin
          Change;
//          DoChange(self);
        end;
      DTN_CLOSEUP:
        begin
          FDatalink.Edit;
//          DoChange(self);
        end;
    end;
    inherited;
  end;
end;

procedure TDBDateTimePicker.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

end.

