{ 22/08/2014 18:18:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.30)  }
{ 01/02/2014 10:29:01 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 29/01/2014 22:49:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/09/2004 13:53:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 02/09/2004 18:27:54 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2004 17:04:07 (GMT+2:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2004 09:13:09 (GMT+2:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/08/2004 09:06:05 (GMT+2:00) > [escriou2 on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 17:56:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 16:46:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 15:19:39 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 15:12:06 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 03/08/2004 14:57:48 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 09/04/2003 16:26:58 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{

  This component was designed and programmed by Jose Sebastian Battig,
  this is freeware software, so im not responsible for its use and possible damage and
  your pc total destruction. But, if you have questions about it's working just e-mail me

  E-Mail: sbattig@bigfoot.com

}
{$define UseTMS}
unit HistoryCombo;

interface

uses
  Windows, Messages,system.UITypes,
{$ifdef UseTMS}
  Classes,DB,AdvCombo, Lucombo,DBLuComb;
{$else}
   SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, DBCtrls, DB, DBGrids, ExtCtrls,Mask,FileCtrl;
{$endif}

type
{$ifdef UseTMS}
  TDBHistoryComboBox = class(TDBLUCombo)
  private
    procedure SetHistoryId (const value : string);
    function GetHistoryId : string;
    function GetField : TField;
  protected
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure wmClear (var Message: TWMClear); message wm_clear;
    procedure MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer); override;
  public
    constructor Create (AOwner : TComponent); override;
    constructor CreateAndLoad (AOwner : TComponent);
    procedure UpdateData(Sender : TObject);
    procedure DoChange (sender : Tobject);
    procedure DoExit; override;
    procedure UpdateStringList;
    procedure PasteFromClipboard;
    procedure CopyToClipboard;
    procedure CutToClipboard;
  published
    property HistoryId : string read GetHistoryId write SetHistoryId;
    property Field : TField read GetField;
  end;

  THistoryComboBox = class(TLUCombo)
  private
    procedure SetHistoryId (const value : string);
    function GetHistoryId : string;
  protected
    procedure DoExit; override;
  public
    constructor Create (AOwner : TComponent); override;
    procedure DoChange (sender : Tobject);
    procedure UpdateStringList;
    procedure KeyPress(var Key: Char); override;
    procedure PasteFromClipboard;
    procedure CopyToClipboard;
    procedure CutToClipboard;
  published
    property HistoryId : string read GetHistoryId write SetHistoryId;
  end;

{$else}
  TAddStringMode = (addOnExit, addOnUpdate);
  TAddStringModeSet = set of TAddStringMode;
  TDBHistoryComboBox = class(TDBComboBox)
  private
    FLastOnExit : TNotifyEvent;
    FHistoryId : string;
    FAddStringMode : TAddStringModeSet;
    FLastUpdateData : TNotifyEvent;
    FItemsList : TStringList;
    FEnabledTypeHelp : boolean;
    FEnabledGridTypeHelp : boolean;
    WaitChange : boolean;
    DataLink : TFieldDataLink;
    FDBGrid : TDBGrid;
    FDBColumn : integer;
    LastGridKeyPress : TKeyPressEvent;
    UpdateSelStart : boolean;
    function GetDataSource : TDataSource;
    procedure SetDataSource (value : TDataSource);
    function GetDataField : string;
    procedure SetDataField (const value : string);
    procedure SetHistoryId (const value : string);
    procedure SetAddStringMode (value : TAddStringModeSet);
    procedure NewOnExit (Sender : TObject);
    procedure NewUpdateData (Sender : TObject);
    class procedure AddString (SelfObject : TObject; const Cad : string);
    class procedure DeleteFromList (Obj : TObject);
    class procedure InsertInList (const Value : string; Obj : TObject);
    function GetKeepGlobalHistory : boolean;
    procedure SetKeepGlobalHistory (value : boolean);
    procedure NewGridKeyPress (Sender : TObject; var Key : char);
    procedure SetDBGrid (value : TDBGrid);
  protected
    procedure CreateParams(var Params: TCreateParams); override;
    procedure Loaded; override;
    procedure Change; override;
    procedure Notification (AComponent : TComponent; AOperation : TOperation); override;
    procedure ComboWndProc(var Message: TMessage; ComboWnd: HWnd;
                           ComboProc: Pointer); override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure AddText;
    procedure DoChange (sender : Tobject);
    procedure UpdateStringList;
    procedure UpdateData(Sender: TObject);
    procedure KeyPress(var Key : char); override;
  published
    property MaxLength;
    property DataSource : TDataSource read GetDataSource write SetDataSource;
    property DataField : string read GetDataField write SetDataField;
    property HistoryId : string read FHistoryId write SetHistoryId;
    property AddStringMode : TAddStringModeSet read FAddStringMode write SetAddStringMode;
    property KeepGlobalHistory : boolean read GetKeepGlobalHistory write SetKeepGlobalHistory default true;
    property EnabledTypeHelp : boolean read FEnabledTypeHelp write FEnabledTypeHelp default true;
    property EnabledGridTypeHelp : boolean read FEnabledGridTypeHelp write FEnabledGridTypeHelp default false;
    property DBGrid : TDBGrid read FDBGrid write SetDBGrid;
    property DBColumn : integer read FDBColumn write FDBColumn;
    property Ctl3D;
  end;


  THistoryComboBox = class(TComboBox)
  private
    FLastOnExit : TNotifyEvent;
    FHistoryId : string;
    FItemsList : TStringList;
    FEnabledTypeHelp : boolean;
    WaitChange : boolean;
    procedure SetHistoryId (const value : string);
    procedure NewOnExit (Sender : TObject);
    function GetKeepGlobalHistory : boolean;
    procedure SetKeepGlobalHistory (value : boolean);
  protected
    procedure Loaded; override;
    procedure KeyPress(var Key : char); override;
    procedure KeyDown(var Key: Word; Shift: TShiftState);override;
    procedure Change; override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure AddText;
    procedure DoChange (sender : Tobject);
    procedure UpdateStringList;
  published
    property HistoryId : string read FHistoryId write SetHistoryId;
    property KeepGlobalHistory : boolean read GetKeepGlobalHistory write SetKeepGlobalHistory default true;
    property EnabledTypeHelp : boolean read FEnabledTypeHelp write FEnabledTypeHelp default true;
    property Ctl3D;
  end;

{$endif}

  procedure Register;


implementation

{$ifdef UseTMS}
uses
  Forms,SysUtils,DbCtrls,Controls,ControlTools;

{$else}
uses
  TypInfo, Grids;
{$endif}


procedure Register;
begin
  RegisterComponents('ContrôleHE', [TDBHistoryComboBox, THistoryComboBox]);
end;

{$ifdef UseTMS}
procedure TDBHistoryComboBox.CopyToClipboard;
var
  OldSelStart : Integer;

begin
  OldSelStart := SelStart;
  SelStart := 0;
  SelLength := MaxInt;
  SendMessage(Handle, WM_COPY, 0, 0);
  SelStart := OldSelStart;
  SelLength := 0;
end;

constructor TDBHistoryComboBox.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  Persist.Key := 'history.ini';
  if not (csDesigning in ComponentState) then
//     Persist.Key := ExtractFilePath (Application.ExeName)+ 'history.ini';
     Persist.Key := GetDataPathName+'\'+'history.ini';
end;

constructor TDBHistoryComboBox.CreateAndLoad (AOwner : TComponent);
begin
  inherited Create (AOwner);
  LoadPersist;
end;

procedure TDBHistoryComboBox.CutToClipboard;
var
  OldSelStart : Integer;

begin
  OldSelStart := SelStart;
  SelStart := 0;
  SelLength := MaxInt;
  SendMessage(Handle, WM_CUT, 0, 0);
  SelStart := OldSelStart;
  SelLength := 0;
end;

procedure TDBHistoryComboBox.DoChange (sender : Tobject);
begin
//  DoExit;
//  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

procedure TDBHistoryComboBox.DoExit;
begin
  inherited DoExit;
  if not (csDesigning in ComponentState) then
     Persist.Key := GetDataPathName+'\'+ 'history.ini'
   else
     Persist.Key := 'history.ini';
end;

procedure TDBHistoryComboBox.UpdateStringList;
begin
end;

procedure TDBHistoryComboBox.wmClear(var Message: TWMClear);
begin
  Text := '';
  UpdateData (self);
end;

procedure TDBHistoryComboBox.UpdateData(Sender : TObject);
var
  f : TField;
  DataLink : TFieldDatalink;

begin
  F := GetField;
  if F <> nil then
     begin
       F.AsString := Text;
       Datalink := TFieldDatalink(SendMessage (self.handle,CM_GETDATALINK,0,0));
       if Datalink <> nil then
          Datalink.Modified;
     end;
end;

procedure TDBHistoryComboBox.SetHistoryId (const value : string);
var
  l : TStringList;
  pathName : string;

begin
  if not (csDesigning in ComponentState) then
     begin
       if value = '' then
          begin
            Persist.Enable := false;
            Persist.Section := value;
            exit;
          end;
       PathName := GetDataPathName+'\'+'History\';
          if not DirectoryExists(PathName) then
             CreateDir(PathName)
           else
          if FileExists(PathName+Value+'.txt') then
             begin
               l := TStringList.Create;
               try
                 l.LoadFromFile(PathName+Value+'.txt');
                 Items.AddStrings(l);
               finally
                  l.Free;
               end;
               sysUtils.DeleteFile (PathNAme+Value+'.txt');
             end;

          if Persist.Key = '' then
             Persist.Key := GetDataPathName+'\'+ 'history.ini';
//             Persist.Key := 'history.ini';
        end;
  Persist.Section := value;
  Persist.Enable := true;
  self.AutoHistory := true;
  self.AutoSynchronize := true;
  persist.storage := stInifile;
  fileLookup := false;
  LoadPersist;
//  Etched := true;
end;

function TDBHistoryComboBox.GetHistoryId : string;
begin
  Result := Persist.Section;
end;

procedure TDBHistoryComboBox.KeyDown(var Key: Word; Shift: TShiftState);
begin
  inherited KeyDown(key,shift);

end;

procedure TDBHistoryComboBox.KeyPress(var Key: Char);
begin
  inherited;

end;

procedure TDBHistoryComboBox.KeyUp(var Key: Word; Shift: TShiftState);
begin
  inherited;

end;

procedure TDBHistoryComboBox.MouseDown(Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  inherited;

end;

procedure TDBHistoryComboBox.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

function TDBHistoryComboBox.GetField : TField;
var
  DataLink : TFieldDatalink;

begin
  Datalink := TFieldDatalink(SendMessage (self.handle,CM_GETDATALINK,0,0));
//  procedure CMGetDataLink(var Message: TMessage); message CM_GETDATALINK;

  if Datalink <> nil then
     Result := Datalink.Field;
end;

procedure THistoryComboBox.CopyToClipboard;
var
  OldSelStart : Integer;

begin
  OldSelStart := SelStart;
  SelStart := 0;
  SelLength := MaxInt;
  SendMessage(Handle, WM_COPY, 0, 0);
  SelStart := OldSelStart;
  SelLength := 0;
end;

constructor THistoryComboBox.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  if not (csDesigning in ComponentState) then
     Persist.Key := GetDataPathName+'\'+ 'history.ini'
   else
     Persist.Key := 'history.ini';
end;

procedure THistoryComboBox.CutToClipboard;
var
  OldSelStart : Integer;

begin
  OldSelStart := SelStart;
  SelStart := 0;
  SelLength := MaxInt;
  SendMessage(Handle, WM_Cut, 0, 0);
  SelStart := OldSelStart;
  SelLength := 0;
end;

procedure THistoryComboBox.DoChange (sender : Tobject);
begin
  DoExit;
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

procedure THistoryComboBox.DoExit;
begin
  inherited DoExit;
  if not (csDesigning in ComponentState) then
     Persist.Key := GetDataPathName+'\'+ 'history.ini';
end;

procedure THistoryComboBox.UpdateStringList;
begin
end;

procedure THistoryComboBox.SetHistoryId (const value : string);
var
  l : TStringList;
  pathName : string;

begin
  if not (csDesigning in ComponentState) then
     begin
       if value = '' then
          begin
            Persist.Enable := false;
            Persist.Section := value;
            exit;
          end;

       PathName := GetDataPathName+'\'+'History\';
       if not DirectoryExists(PathName) then
          CreateDir(PathName)
        else
       if FileExists(PathName+Value+'.txt') then
          begin
            l := TStringList.Create;
            try
              l.LoadFromFile(PathName+Value+'.txt');
              Items.AddStrings(l);
            finally
              l.Free;
            end;
            sysUtils.DeleteFile (PathNAme+Value+'.txt');
          end;

       Persist.Key := GetDataPathName+'\'+ 'history.ini';
     end;
  Persist.Section := value;
  Persist.Enable := true;
  self.AutoHistory := true;
  self.AutoSynchronize := true;
  persist.storage := stInifile;
  fileLookup := false;
  LoadPersist;
  
//  Etched := true;
end;

function THistoryComboBox.GetHistoryId : string;
begin
  Result := Persist.Section;
end;

procedure THistoryComboBox.KeyPress(var Key: Char);
begin
  inherited;
end;

procedure THistoryComboBox.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

{$else}
type
  TTypingHelp = class
    DBCombo : TDBHistoryComboBox;
    LastJ : integer;
    procedure OnTimer (Sender : TObject);
  end;

  TExposeGrid = class (TCustomGrid)
    function GetInPlaceEditor : TInPlaceEdit;
    property InPlaceEditor : TInPlaceEdit read GetInPlaceEditor;
  end;

var
  RegisteredCombos : TStringList;
  History : TStringList;
  KeepHistory : boolean;
  HelpTimer : TTimer;
  TypingHelp : TTypingHelp;
  HistoryPathName : string = '';


{ TExposeGrid }

function TExposeGrid.GetInPlaceEditor;
begin
  Result := inherited InPlaceEditor;
end;

{ TTypingHelp }

procedure TTypingHelp.OnTimer;
var
  Cad : string;
  InPlaceEditor : TCustomEdit;
  i, j : integer;
  F : TField;
  
begin
  try
    if DBCombo <> nil
      then with DBCombo do
        begin
          InPlaceEditor := TExposeGrid (FDBGrid).InPlaceEditor;
          if (InPlaceEditor <> nil) and (FDBGrid.DataSource.State = dsEdit)
            then
            begin
              Cad := InPlaceEditor.Text;
              if not UpdateSelStart
                then
                begin
                  FItemsList.Find (Cad, i);
                  if (i < FItemsList.Count) and (Cad = copy (FItemsList [i], 1, length (Cad)))
                    then
                    begin
                      j := length (Cad);
                      F := FDBGrid.SelectedField;
                      if F <> nil
                        then
                        begin
                          F.AsString := FItemsList [i];
                          UpdateSelStart := true;
                          LastJ := j;
                        end;
                    end;
                end
                else
                begin
                  try
                    with TExposeGrid (FDBGrid).InPlaceEditor do
                      begin
                        SelStart := Lastj;
                        SelLength := length (Cad) - Lastj;
                      end;
                  finally
                    UpdateSelStart := false;
                    DBCombo := nil;
                  end;
                end;
            end;
        end;
  finally
    (Sender as TTimer).Enabled := DBCombo <> nil;
  end;
end;


{ TDBHistoryComboBox }

constructor TDBHistoryComboBox.Create;
begin
  inherited Create (AOwner);
  FAddStringMode := [addOnExit, addOnUpdate];
  FEnabledTypeHelp := true;
  DataLink := TFieldDataLink (Perform (CM_GETDATALINK, 0, 0));
(*
  ParentCtl3D := False;
  Ctl3D := False;
  DoubleBuffered := False;
*)
end;

procedure TDBHistoryComboBox.Loaded;
begin
  inherited Loaded;
  if not (csDesigning in ComponentState) then
    begin
      if addOnExit in FAddStringMode then
        begin
          FLastOnExit := OnExit;
          OnExit := NewOnExit;
        end;
      if (addOnUpdate in FAddStringMode) and (DataSource <> nil) then
        begin
          FLastUpdateData := DataSource.OnUpdateData;
          DataSource.OnUpdateData := NewUpdateData;
        end;
    end;
end;

procedure TDBHistoryComboBox.CreateParams(var Params: TCreateParams);
begin
  inherited CreateParams (Params);
  with Params do
  begin
    Style := Style and not WS_BORDER;
    ExStyle := ExStyle and not WS_EX_CLIENTEDGE;
    ExStyle := ExStyle and not WS_EX_WINDOWEDGE;
  end;
end;

procedure TDBHistoryComboBox.UpdateStringList;
begin
  try
    AddString (self, Text);
  except
  end;
end;

procedure TDBHistoryComboBox.DoChange (sender : Tobject);
begin
//  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

destructor TDBHistoryComboBox.Destroy;
begin
  if not (csDesigning in ComponentState) then
     DeleteFromList (self);
  if Datasource <> nil then
     DataSource.OnUpdateData := nil;
  inherited Destroy;
end;


procedure TDBHistoryComboBox.Notification;
begin
  inherited Notification (AComponent, AOperation);
  if (AOperation = opRemove) and (AComponent = FDBGrid) then
    begin
      FDBGrid := nil;
      LastGridKeyPress := nil;
    end;
end;

procedure TDBHistoryComboBox.SetDBGrid;
begin
  if Value <> FDBGrid then
    begin
      if (not (csDesigning in ComponentState)) and (FDBGrid <> nil) then
         FDBGrid.OnKeyPress := LastGridKeyPress;
      FDBGrid := Value;
      if (not (csDesigning in ComponentState)) and (FDBGrid <> nil) then
        begin
          FDBGrid.Columns [FDBColumn].PickList.AddStrings (Items);
          if FEnabledGridTypeHelp then
            begin
              LastGridKeyPress := FDBGrid.OnKeyPress;
              FDBGrid.OnKeyPress := NewGridKeyPress;
            end;
        end;
    end;
end;

class procedure TDBHistoryComboBox.AddString;
var
  i, j : integer;
  Combo : TObject;
  AItems : TStrings;

begin
  if not Assigned (RegisteredCombos) then exit;
  if not Assigned (History) then exit;
  if Trim (Cad) <> '' then
     begin
       j := RegisteredCombos.IndexOfObject (SelfObject);
       if j >= 0 then
          begin
            j := History.IndexOf (RegisteredCombos [j]);
            if j >= 0 then
               if TStringList (History.Objects [j]).IndexOf (Cad) < 0 then
                  begin
                    TStringList (History.Objects [j]).Add (Cad);
                    for i := 0 to RegisteredCombos.Count - 1 do
                      if History [j] = RegisteredCombos [i] then
                         begin
                           Combo := RegisteredCombos.Objects [i];
                           AItems := TStrings (GetOrdProp (Combo, GetPropInfo (Combo.ClassInfo, 'Items')));
                           if AItems <> nil then
                              AItems.Add (Cad);
                           if Combo is TDBHistoryComboBox then
                              with Combo as TDBHistoryComboBox do
                              begin
                                if FDBGrid <> nil then
                                   FDBGrid.Columns [FDBColumn].PickList.Add (Cad);
                              end;
                         end;
                  end;
          end;
     end;
end;

procedure TDBHistoryComboBox.KeyPress;
begin
  inherited KeyPress (Key);
  if FEnabledTypeHelp and (FItemsList <> nil) and
     (FItemsList.Count > 0) and (not (Key in [#8, #27])) then
     WaitChange := true;
end;

procedure TDBHistoryComboBox.NewGridKeyPress;
begin
  if (FEnabledGridTypeHelp) and (FItemsList <> nil) and (FItemsList.Count > 0) and (not (Key in [#8, #27])) then
    begin
      if (FDBGrid.SelectedField <> nil) and
         (FDBGrid.SelectedField = FDBGrid.Columns [FDBColumn].Field) then
        begin
          TypingHelp.DBCombo := self;
          HelpTimer.Enabled := true;
        end;
    end;
  if assigned (LastGridKeyPress) then
     LastGridKeyPress (Sender, Key);
end;

procedure TDBHistoryComboBox.UpdateData(Sender: TObject);
var
  i, j : integer;
  F : TField;

begin
  try
    FItemsList.Find (Text, i);
    if (i < FItemsList.Count) and (Text = copy (FItemsList [i], 1, length (Text))) then
       begin
         j := length (Text);
         if DataLink <> nil then
            begin
              F := DataLink.Field;
              if F <> nil then
                 begin
                   F.AsString := FItemsList [i];
                   Datalink.Modified;
                   { The next line is because the implementation of the SelStart and the
                     SelLength properties is buggy in the class TCustomComboBox, this
                     is the correct way to use the message CB_SETEDITSEL message }
//                   Perform (CB_SETEDITSEL, 0, MAKELPARAM (j, length (Text)));
                 end;
            end;
       end;
  finally
    WaitChange := false;
  end;
end;

procedure TDBHistoryComboBox.Change;
begin
  inherited Change;
  if WaitChange then
    begin
      UpdateData (self);
    end;
  Datalink.Modified;
end;

procedure TDBHistoryComboBox.NewOnExit(Sender : TObject);
begin
  try
    AddString (self, Text);
    TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
  finally
    if assigned (FLastOnExit)
      then FLastOnExit (Sender);
  end;
end;

procedure TDBHistoryComboBox.AddText;
begin
  AddString (self, Text);
end;

procedure TDBHistoryComboBox.NewUpdateData;
begin
(*
  try
    if Text <> '' then
       AddString (self, Text);
  finally
    if Assigned (FLastUpdateData) then
       FLastUpdateData (Sender);
  end;
*)
  if Text <> '' then ;

  try
    AddString (self, Text);
  finally
//    if Assigned (FLastUpdateData) then
//       FLastUpdateData (Sender);
  end;
end;

class procedure TDBHistoryComboBox.DeleteFromList;
var
  j : integer;
  Cad : string;

begin
  if not Assigned (RegisteredCombos) then exit;
  if not Assigned (History) then exit;
  if Obj is TDBHistoryComboBox then
     (Obj as TDBHistoryComboBox).FItemsList := nil
    else
     (Obj as THistoryComboBox).FItemsList := nil;
  j := RegisteredCombos.IndexOfObject (Obj);
  if j >= 0 then
    begin
      Cad := RegisteredCombos [j];
      RegisteredCombos.Delete (j);
      j := RegisteredCombos.IndexOf (Cad);
      if (j < 0) and (not KeepHistory) then
        begin
          j := History.IndexOf (Cad);
          if j >= 0 then
            begin
              with TStringList (History.Objects [j]) do
                begin
                  try
                    if HistoryPathName = '' then
                       begin
                         HistoryPathName := GetDataPathName+'\';
                         HistoryPathName := HistoryPathName+'History\';
                         if not DirectoryExists(HistoryPathName) then
                            CreateDir(HistoryPathName);
                       end;
                    SaveToFile (HistoryPathName + Cad + '.txt');
                  except
                  end;
                  Free;
                end;
              History.Delete (j);
            end;
        end;
    end;
end;

class procedure TDBHistoryComboBox.InsertInList(const Value : string; Obj : TObject);
var
  St : TStringList;
  j : integer;
  AItems : TStrings;
  Strings : TStringList;

begin
  if not Assigned (RegisteredCombos) then exit;
  if not Assigned (History) then exit;
  RegisteredCombos.AddObject (value, obj);
  j := History.IndexOf (value);
  AItems := TStrings (GetOrdProp (Obj, GetPropInfo (Obj.ClassInfo, 'Items')));
  if j < 0 then
    begin
      St := TStringList.Create;
      St.CaseSensitive := true;

      if Obj is TDBHistoryComboBox then
        (Obj as TDBHistoryComboBox).FItemsList := St
       else
        (Obj as THistoryComboBox).FItemsList := St;

      with St do
        begin
          Sorted := true;
          Duplicates := dupIgnore;
          try
            if HistoryPathName = '' then
               begin
                 HistoryPathName := GetDataPathName+'\';
                 HistoryPathName := HistoryPathName+'History\';
                 if not DirectoryExists(HistoryPathName) then
                    CreateDir(HistoryPathName);
               end;
            if FileExists(HistoryPathName + Value + '.txt') then
               LoadFromFile (HistoryPathName + Value + '.txt');
            AItems.AddStrings (St);
          except
          end;
        end;
      History.AddObject (Value, St);
    end
    else
    begin
      Strings := TStringList (History.Objects [j]);
      if Obj is TDBHistoryComboBox then
         (Obj as TDBHistoryComboBox).FItemsList := Strings
        else (Obj as THistoryComboBox).FItemsList := Strings;
      AItems.AddStrings (Strings);
    end;
end;

function TDBHistoryComboBox.GetDataSource;
begin
  Result := inherited DataSource;
end;

procedure TDBHistoryComboBox.SetDataSource;
begin
  if value <> DataSource then
    begin
      if [csDesigning, csReading, csLoading] * ComponentState = [] then
        begin
          if (DataSource <> nil) and (addOnUpdate in FAddStringMode) then
             DataSource.OnUpdateData := FLastUpdateData;
          FLastUpdateData := nil;
          if (addOnUpdate in FAddStringMode) and (value <> nil) then
            begin
              FLastUpdateData := value.OnUpdateData;
              value.OnUpdateData := NewUpdateData;
            end;
        end;
      inherited DataSource := value;
    end;
end;

function TDBHistoryComboBox.GetDataField;
begin
  Result := inherited DataField;
end;

procedure TDBHistoryComboBox.SetDataField;
begin
  if (csDesigning in ComponentState) and (Value <> inherited DataField) then
     if FHistoryId = '' then
        HistoryId := Value;
  inherited DataField := Value;
end;

procedure TDBHistoryComboBox.SetHistoryId;
begin
  if (FHistoryId <> value)
    then
    begin
      if not (csDesigning in ComponentState)
        then
        begin
          DeleteFromList (self);
          InsertInList (Value, self);
        end;
      FHistoryId := value;
    end;
end;

procedure TDBHistoryComboBox.SetAddStringMode;
begin
  if Value <> FAddStringMode
    then
    begin
      if [csDesigning, csReading, csLoading] * ComponentState = []
        then
        begin
          if DataSource <> nil
            then if not (addOnUpdate in FAddStringMode)
              then
              begin
                DataSource.OnUpdateData := FLastUpdateData;
                FLastUpdateData := nil;
              end
              else
              begin
                FLastUpdateData := DataSource.OnUpdateData;
                DataSource.OnUpdateData := NewUpdateData;
              end;
          if not (addOnExit in FAddStringMode)
            then
            begin
              OnExit := FLastOnExit;
              FLastOnExit := nil;
            end
            else
            begin
              FLastOnExit := OnExit;
              OnExit := NewOnExit;
            end;
        end;
      FAddStringMode := value;
    end;
end;

function TDBHistoryComboBox.GetKeepGlobalHistory;
begin
  Result := KeepHistory;
end;

procedure TDBHistoryComboBox.SetKeepGlobalHistory;
begin
  KeepHistory := value;
end;

procedure TDBHistoryComboBox.ComboWndProc(var Message: TMessage; ComboWnd: HWnd;
                           ComboProc: Pointer);
begin
  with Message do
   case Msg of
    CBN_DROPDOWN:
      begin
      end;
    CBN_CLOSEUP:
      begin
          NewOnExit(self);
      end;
  end;
  inherited ComboWndProc (Message,ComboWnd,ComboProc);
  with Message do
   case Msg of
    CBN_CLOSEUP: CloseUp;
   end;

end;


{ THistoryComboBox }

constructor THistoryComboBox.Create;
begin
  inherited Create (AOwner);
  FEnabledTypeHelp := true;
end;

procedure THistoryComboBox.UpdateStringList;
begin
  try
    TDBHistoryComboBox.AddString (self, Text);
  except
  end;
end;

procedure THistoryComboBox.DoChange (sender : Tobject);
begin
  TControl(Owner).Perform (cbn_closeUp,0,longint (Sender));
end;

destructor THistoryComboBox.Destroy;
begin
  if not (csDesigning in ComponentState) then
     TDBHistoryComboBox.DeleteFromList (self);
  inherited Destroy;
end;

procedure THistoryComboBox.Loaded;
begin
  inherited Loaded;
  if not (csDesigning in ComponentState)
    then
    begin
      FLastOnExit := OnExit;
      OnExit := NewOnExit;
    end;
end;

procedure THistoryComboBox.KeyPress(var Key: Char);
begin
//  inherited KeyPress (Key);
  if FEnabledTypeHelp and
     (FItemsList <> nil) and
     (FItemsList.Count > 0) and
     (not (Key in [#8, #27])) then
     WaitChange := true;
  inherited KeyPress (Key);
end;

procedure THistoryComboBox.KeyDown(var Key: Word;Shift: TShiftState);
begin
  inherited KeyDown (key,shift);
end;

procedure THistoryComboBox.Change;
var
  i, j : integer;
begin
  inherited Change;
  if WaitChange then
    begin
      try
        FItemsList.Find (Text, i);
        if (i < FItemsList.Count) and (Text = copy (FItemsList [i], 1, length (Text)))
          then
          begin
            j := length (Text);
            Text := FItemsList [i];
            { The next line is because the implementation of the SelStart and the
            SelLength properties is buggy in the class TCustomComboBox, this
            is the correct way to use the message CB_SETEDITSEL message }
            SelLength := length(text);
//            Perform (CB_SETEDITSEL, 0, MAKELPARAM (j, length (Text)));
          end;
      finally
        WaitChange := false;
      end;
    end;
end;

procedure THistoryComboBox.NewOnExit;
begin
  try
    TDBHistoryComboBox.AddString (self, Text);
  finally
    if assigned (FLastOnExit)
      then FLastOnExit (Sender);
  end;
end;

procedure THistoryComboBox.AddText;
begin
  TDBHistoryComboBox.AddString (self, Text);
end;

procedure THistoryComboBox.SetHistoryId;
begin
  if (FHistoryId <> value)
    then
    begin
      if not (csDesigning in ComponentState)
        then
        begin
          TDBHistoryComboBox.DeleteFromList (self);
          TDBHistoryComboBox.InsertInList (Value, self);
        end;
      FHistoryId := value;
    end;
end;

function THistoryComboBox.GetKeepGlobalHistory;
begin
  Result := KeepHistory;
end;

procedure THistoryComboBox.SetKeepGlobalHistory;
begin
  KeepHistory := value;
end;
{$endif}

Initialization
{$ifndef UseTMS}
  KeepHistory := true;
  RegisteredCombos := TStringList.Create;
  with RegisteredCombos do
    begin
      Sorted := true;
      Duplicates := dupAccept;
    end;
  History := TStringList.Create;
  with History do
    begin
      Sorted := true;
      Duplicates := dupIgnore;
    end;
  HelpTimer := TTimer.Create (nil);
  HelpTimer.Interval := 1;
  HelpTimer.Enabled := false;
  TypingHelp := TTypingHelp.Create;
  HelpTimer.OnTimer := TypingHelp.OnTimer;
{$endif}
finalization
{$ifndef UseTMS}
  if HistoryPathName = '' then
     begin
       HistoryPathName := GetDataPathName+'\';
       HistoryPathName := HistoryPathName+'History\';
       if not DirectoryExists(HistoryPathName) then
              CreateDir(HistoryPathName);
     end;
  while History.Count > 0 do
  begin
      with TStringList (History.Objects [0]) do
        begin
          SaveToFile (HistoryPathName + History [0] + '.txt');
          Free;
        end;
      History.Delete (0);
    end;
  TypingHelp.Free;
  HelpTimer.Free;
  History.Free;
  History := nil;
  RegisteredCombos.Free;
  RegisteredCombos := nil;
  HistoryPathName := '';
{$endif}
end.
