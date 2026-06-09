{ 21/04/2018 17:16:09 (GMT+2:00) > [sysdba] checked in   }
{ 14/08/2015 21:51:13 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in \\(Checked out to 10.62.63.46)  }
{ 17/11/2011 21:28:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/06/2010 23:10:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 14/08/2007 13:47:26 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 04/01/2005 18:36:56 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 04/01/2005 18:04:46 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 30/04/2003 14:17:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 08/04/2003 11:33:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/04/2003 18:50:27 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 07/04/2003 16:34:02 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 04/04/2003 16:31:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$include directives.pas}
unit MemoryDataset2;

interface

uses
  DB,Messages,
  System.Classes,
{$ifdef fmx}
  Datasnap.DBClient,
  FMX.Dialogs,
  FMX.Types,
{$else}
  Vcl.Dialogs,
..  kbmMemTable,
  ExtCtrls,
{$endif}
  HeCtnXML,HeCtn,XMLDataset,UMessages;

type
 TCheckProviderEOFNotifyEvent = procedure (Sender: TObject; after : boolean) of object;

type
  TMemoryDataset = class;
  TmdtDatasetType = (mdtFirebird,mdtSoap,mdtMemTable);
{$ifdef fmx}
  TMemoryDataset = class(TClientDataSet)
{$else}
  TMemoryDataset = class(TkbmCustomMemTable)
{$endif}
  private
    FDatabaseAliasName : string;
    FDatasettype : TmdtDatasetType;
    FSelectSQL : TStringList;
    FSQlParams : TParams;
    FInsertSQL : TStringList;
    FUpdateSQL : TStringList;
    FDeleteSQL : TStringList;
    FCtnObject : TCustomCtnObject;
    FUnidirectional : boolean;
    FDataLoading : boolean;
    FPacketRecords: Integer;
    FProviderEOF: Boolean;
    FFetchOnDemand: Boolean;
    FFetchDataTimer : TTimer;
    FAfterCheckProviderEOFEvent : boolean;
    procedure doOnFetchDataTimer(Sender: TObject);
    procedure ActivateFetchDataTimer;
    function GetProviderEOF: Boolean;
    procedure SetProviderEOF(Value: Boolean);
    procedure SetSelectSQL (value : TStringList);
    procedure SetUpdateSQL (value : TStringList);
    procedure SetInsertSQL (value : TStringList);
    procedure SetDeleteSQL (value : TStringList);
    procedure SetCtnObject (value : TCustomCtnObject);
    procedure LoadFromStreamAsXML (stream : TStream; Dataonly : boolean);
    procedure IBDatasetSavetoStream (stream : TStream; DataOnly : boolean);
    procedure SoapSaveToStream (stream : TStream; DataOnly : boolean);
    procedure LoadWithIBDataset (DataOnly : boolean);
    procedure LoadWithsoap (DataOnly : boolean);
    procedure SetupFields;
    procedure Load;
    procedure FetchMoreData;
    function AddDataPacket(stream: TMemoryStream): Boolean;
    procedure AppendData(const Data: Ansistring; HitEOF: Boolean);
    procedure DoAfterConvertDatasetToXML(DataSet:TDataSet; Options : TXMLDatasetOptions);
    function CheckProviderEOF : boolean;
    function InternalSelectSQL : Ansistring;
    procedure InternalEmptyTable;
    procedure SetDatabaseAliasName (value : string);
  protected
    procedure WMWaitDataset(var Msg: TMessage); message WM_WaitDataset;
    procedure SetActive(Value:boolean); override;
    Procedure Notification(AComponent: TComponent; Operation: TOperation); override;
    procedure DoAfterScroll; override;
    procedure DoAfterOpen; override;
    procedure DoBeforeClose; override;
    procedure DoBeforePost; override;
    procedure DoBeforeDelete; override;
    procedure InternalLast;override;
    function GetNextRecord: Boolean; override;
    function GetRecordCount: integer;override;
{$ifdef ver185}
    function GetRecord(Buffer: PChar; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
{$else}
    function GetRecord(Buffer: TRecordBuffer; GetMode: TGetMode; DoCheck: Boolean): TGetResult; override;
{$endif}
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure ApplyUpdates;
    procedure InternalPrepare;
    procedure TransactionActive;
    property Unidirectional : boolean read FUnidirectional write FUnidirectional;
    function UpdateSQlStr : Ansistring;
    function InsertSQlStr : Ansistring;
    function DeleteSQlStr : Ansistring;
    procedure LoadFromSourceToStreamAsXML (stream : TStream; DataOnly : boolean);
    procedure SaveToStreamAsXML (stream : TStream; DataOnly : boolean);
    procedure FetchAll;
    procedure LoadOnlyData;
    property ProviderEOF: Boolean read GetProviderEOF write SetProviderEOF;
    function TableName : Ansistring;
  published
    property ReadOnly;
    property Active;
{$ifdef fmx}
{$else}
    property EnableVersioning;
    property VersioningMode;
    property Version;
{$endif}
//    property Filter;
//    property FilterOptions;
//    property OnFilterRecord;
    property BeforeScroll;
    property AfterScroll;
    property BeforePost;
    property BeforeOpen;
    property AfterPost;
    property BeforeDelete;
    property AfterDelete;
    property OnCalcFields;
    property DatabaseAliasName : string read FDatabaseAliasName write SetDatabaseAliasName;
    property CtnObject : TCustomCtnObject read FCtnObject write SetCtnObject;
//    property DatasetType : TmdtDatasetType read FDatasetType write FDatasetType;
    property SelectSQL : TStringList read FSelectSQL write SetSelectSQL;
    property SQLParams : TParams read FSQLParams write FSQlparams;
    property UpdateSQL : TStringList read FUpdateSQL write SetUpdateSQL;
    property InsertSQL : TStringList read FInsertSQL write SetInsertSQL;
    property DeleteSQL : TStringList read FDeleteSQL write SetDeleteSQL;
    property PacketRecords: Integer read FPacketRecords write FPacketRecords default -1;
    property FetchOnDemand: Boolean read FFetchOnDemand write FFetchOnDemand;
    property DatasetType : TmdtDatasetType read FDatasettype write FDatasettype;

  end;

{$ifdef fmx}
{$else}
  TMemoryDatasetDeltaHandler = class(TkbmCustomDeltaHandler)
  protected
     procedure InsertRecord(var Retry:boolean; var State:TUpdateStatus); override;
     procedure DeleteRecord(var Retry:boolean; var State:TUpdateStatus); override;
     procedure ModifyRecord(var Retry:boolean; var State:TUpdateStatus); override;
     procedure UnmodifiedRecord(var Retry:boolean; var State:TUpdateStatus); override;
  public
  end;
{$endif}



implementation

uses
{$ifndef UseSoapOnly}
  FIBDataSet,pFIBDataset,
{$endif}
  system.SysUtils,
{$ifdef fmx}
  FMX.forms,
  System.UITypes,
{$else}
  Controls,Forms,
{$endif}
  CtnSysTools,CtnConsts,
  CtnDbTools,
  Windows;

const
  AllRecords = -1;
  cTimerInterval = 1;

constructor TMemoryDataset.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  FSelectSQL := TStringList.Create;
  FdeleteSQL := TStringList.Create;
  FInsertSQL := TStringList.Create;
  FUpdateSQL := TStringList.Create;
  FSQlParams := TParams.Create(self);
  FProviderEOF := false;
  FAfterCheckProviderEOFEvent := true;
  FDatasettype := mdtMemTable;
end;

destructor TMemoryDataset.Destroy;
begin
  FSelectSQL.Free;
  FdeleteSQL.Free;
  FInsertSQL.Free;
  FUpdateSQL.Free;
  FSQLParams.Free;
  inherited Destroy;
end;

procedure TMemoryDataset.SetDatabaseAliasName (value : string);
begin
  fDatabaseAliasName := value;
  if value = '' then
     begin
       fDatasetType := mdtMemTable;
       exit;
     end;

  if (GetServerTypeFromAlias (value,RegistryKey)= stSoap) then
     fDatasetType := mdtSoap
   else
  if (GetServerTypeFromAlias (value,RegistryKey)= stFirebird) then
     fDatasetType := mdtFirebird
   else
     fDatasetType := mdtMemTable;
end;

procedure TMemoryDataset.SetSelectSQL (value : TStringList);
begin
  FselectSQL.Assign(Value);
  FSQLParams.ParseSQL (Value.Text,true);
end;

procedure TMemoryDataset.SetInsertSQL (value : TStringList);
begin
  FInsertSQL.Assign(Value);
end;

procedure TMemoryDataset.SetUpdateSQL (value : TStringList);
begin
  FUpdateSQL.Assign(Value);
end;

procedure TMemoryDataset.SetDeleteSQL (value : TStringList);
begin
  FdeleteSQL.Assign(Value);
end;

function TMemoryDataset.InternalSelectSQL : Ansistring;
var
  FirstRecord : integer;

begin
  if FetchOnDemand and (PacketRecords <> -1) then
     begin
       if Active then
          FirstRecord := inherited GetRecordCount //RecordCount
        else
          FirstRecord := 0;
       Result := FirstRecordSelect (FirstRecord,PacketRecords,SelectSQL.Text);
     end
   else
     Result := SelectSQL.Text;
end;

procedure TMemoryDataset.IBDatasetSaveToStream (stream : TStream; DataOnly : boolean);
{$ifndef UseSoapOnly}
var
  IbDataset : TpFIBDataset;
  fXMLDataset :TXMLDataset;
  i : integer;
  nameParam : Ansistring;
  msg : TMessage;
{$endif}

begin
{$ifndef UseSoapOnly}
  IbDataset := TpFIBDataset.Create(self);
  fXMLDataset := TXMLDataset.Create(self);
  try
    fXMLDataset.StringFieldOption := sfAsCDATA;
//    fXMLDataset.StringFieldOption := sfAsString;
    if DataOnly then
       fXMLDataset.Options := [doStandAlone,doHasRecordData];
    fXMLDataset.AfterConvertDatasetToXML := DoAfterConvertDatasetToXML;
    CreateQuery (self,IbDataset,DatabaseAliasName,nil);
    IbDataset.Unidirectional := false;
    ctnDbTools.TransactionActive(IbDataset.Transaction);
    fXMLDataset.DataSet := IBDataset;

    IBDataset.SelectSQL.Text := InternalSelectSQL;

    for i := 0 to FSQLParams.Count - 1 do
    begin
      NameParam := FSQLParams[i].Name;
{$ifdef UseFIB}
      IBDataset.Params.AddName (NameParam,i);
{$endif}
      if FSQLParams[i].DataType = ftDateTime then
         IBDataset.Params[i].AsDatetime := FSQLParams[i].AsDateTime
       else
         IBDataset.Params[i].AsString := FSQLParams[i].AsString;
    end;

    IBDataset.Active := true;
    if IBDataset.RecordCount > 0 then
       begin
         try
           IBDataset.Last;

           Msg.Msg := wm_waitDataset;
           repeat
             Dispatch(Msg);
             Application.ProcessMessages;
           until Msg.Result = 1;

           IBDataset.First;
         finally
         end;
       end;
    fXMLDataset.SaveToStream (stream);
    Stream.Position := 0;
  finally
    IbDataset.Free;
    fXMLDataset.Free;
  end;
{$endif}
end;

procedure TMemoryDataset.SoapSaveToStream (stream : TStream; DataOnly : boolean);
var
  fXMLDataset : TXMLSoapDataset;

begin
  fXMLDataset := TXMLSoapDataset.Create(self);
  try
    fXMLDataset.StringFieldOption := sfAsCDATA;
    fXMLDataset.AfterConvertDatasetToXML := DoAfterConvertDatasetToXML;
    fXMLDataset.AliasDatabaseName := self.DatabaseAliasName;
    fXMLDataset.SelectSQL.Text := InternalSelectSQL;
    fXMLDataset.SQLParams.Assign(SQLParams);
    fXMLDataset.DataSet := nil;
    fXMLDataset.LoadWithSoap (dataonly);
    fXMLDataset.SaveToStreamAsXML (Stream);
  finally
    fXMLDataset.Free;
  end;
end;

procedure TMemoryDataset.LoadFromSourceToStreamAsXML (stream : TStream; DataOnly : boolean);
var
  OldCursor : TCursor;

begin
{$ifdef fmx}
  if Application.MainForm <> nil then
     OldCursor := Application.MainForm.Cursor;
{$else}
  OldCursor := Screen.Cursor;
{$endif}
  try
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := crCursorSoap;
{$else}
    Screen.Cursor := crCursorSoap;
{$endif}
    FDataLoading := true;
    case FDatasetType of
      mdtFirebird : IBDatasetSaveToStream (stream,DataOnly);
      mdtSoap : SoapSaveToStream (stream,DataOnly);
    end;
  finally
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := OldCursor;
{$else}
    Screen.Cursor := OldCursor;
{$endif}
  end;
end;

procedure TMemoryDataset.LoadWithIBDataset (DataOnly : boolean);
var
  stream : TMemoryStream;

begin
  Stream := TMemoryStream.Create;
  try
    IBDatasetSaveToStream (stream,dataOnly);
    LoadFromStreamAsXML(stream,DataOnly);
  finally
    Stream.Free;
  end;
end;

procedure TMemoryDataset.SaveToStreamAsXML (stream : TStream; DataOnly : boolean);
var
  fXMLDataset :TXMLDataset;

begin
  fXMLDataset := TXMLDataset.Create(self);
  try
    fXMLDataset.StringFieldOption := sfAsCDATA;
    if DataOnly then
       fXMLDataset.Options := [doStandAlone,doHasRecordData];
    fXMLDataset.DataSet := self;
    Stream.Position := 0;
    fXMLDataset.SaveToStream (stream);
    Stream.Position := 0;
  finally
   fXMLDataset.Free;
  end;
end;

procedure TMemoryDataset.LoadFromStreamAsXML (stream : TStream; Dataonly : boolean);
var
  fXMLDataset :TXMLDataset;

begin
  fXMLDataset := TXMLDataset.Create(self);
  try
    fXMLDataset.StringFieldOption := sfAsCDATA;
    fXMLDataset.AfterConvertDatasetToXML := DoAfterConvertDatasetToXML;
    if DataOnly then
       fXMLDataset.Options := [doStandAlone,doHasRecordData];
    fXMLDataset.DataSet := self;
    Stream.Position := 0;
    fXMLDataset.LoadFromStream (stream);
    Stream.Position := 0;
  finally
    fXMLDataset.Free;
  end;
end;

procedure TMemoryDataset.LoadWithsoap (Dataonly : boolean);
var
  fXMLDataset : TXMLSoapDataset;
  stream : TMemoryStream;

begin
  fXMLDataset := TXMLSoapDataset.Create(self);
  Stream := TMemoryStream.Create;
  try
    fXMLDataset.AfterConvertDatasetToXML := DoAfterConvertDatasetToXML;
    fXMLDataset.StringFieldOption := sfAsCDATA;
    fXMLDataset.AliasDatabaseName := self.DatabaseAliasName;
    fXMLDataset.SelectSQL.Text := InternalSelectSQL;
    fXMLDataset.SQLParams.Assign(SQLParams);
    fXMLDataset.DataSet := self;
    fXMLDataset.Active := true;
    if not fXMLDataset.Active then
       self.FDataLoading := false;
  finally
    fXMLDataset.Free;
    Stream.Free;
  end;
end;

procedure TMemoryDataset.Load;
var
  OldCursor : TCursor;

begin
  if FDatasetType = mdtMemTable then exit;

{$ifdef fmx}
  if Application.MainForm <> nil then
     OldCursor := Application.MainForm.Cursor;
{$else}
  OldCursor := Screen.Cursor;
{$endif}
  try
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := crCursorSoap;
{$else}
    Screen.Cursor := crCursorSoap;
{$endif}
    FDataLoading := true;
    try
      case FDatasetType of
        mdtFirebird : LoadWithIBDataset (false);
        mdtSoap : LoadWithSoap (false);
      end;
      if not ProviderEOF and FFetchOnDemand and (FPacketRecords >= 0) then
         if inherited GetRecordCount < FPacketRecords then
            ProviderEOF := true;
    except
      FDataLoading := false;
    end;
    DataEvent(deDataSetScroll, 0);
  finally
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := OldCursor;
{$else}
    Screen.Cursor := OldCursor;
{$endif}
  end;
end;

procedure TMemoryDataset.DoBeforePost;
begin
  inherited;
end;

procedure TMemoryDataset.DoBeforeDelete;
begin
  inherited;
end;

procedure TMemoryDataset.DoBeforeClose;
begin
  inherited;
  FDataLoading := false;
  FProviderEOF:= false;
end;

procedure TMemoryDataset.Notification(AComponent: TComponent; Operation: TOperation);
begin
  Inherited Notification(AComponent, Operation);
  If Operation <> opRemove Then Exit;
  If AComponent = FCtnObject Then CtnObject := nil;
end;

procedure TMemoryDataset.SetCtnObject (value : TCustomCtnObject);
begin
  FCtnObject := value;
  SetupFields;
end;

procedure TMemoryDataset.SetActive(Value:boolean);
begin
  if fdatasettype=mdtMemTable then
     begin
       inherited SetActive (value);
       exit
     end;

  if (not FDataLoading) and Value then
     begin
       Application.ProcessMessages;
       Load;
     end
   else
   inherited SetActive (value);
end;

procedure TMemoryDataset.DoAfterOpen;
begin
  inherited;
  SetupFields;
end;

procedure TMemoryDataset.DoAfterConvertDatasetToXML(DataSet:TDataSet; Options : TXMLDatasetOptions);
begin
  FDataLoading := false;
  if (doHasFieldDefs in Options) or (doHasIndexDefs in Options) then
     begin
       DisableControls;
       try
         Resync([]);
         First;
       finally
         EnableControls;
       end;
     end;
end;

procedure TMemoryDataset.SetupFields;
var
  JLIG : integer;
  Att : TAttribute;
  AField : TField;

begin
  if not Assigned (FCtnObject) then exit;
  if not Assigned (FCtnObject.CtnDatasetAttributes) then exit;
  with FCtnObject.CtnDatasetAttributes do
  for JLIG := 0 to Count-1 do
  begin
    Att := Fields [JLIG];
    with Att,FieldInfo do
    begin
      AField := FindField (FieldName);

      if AField <> nil then
         with AField do
         begin
           AField.Alignment := FieldInfo.Alignment;
           AField.Visible := FieldInfo.Visible;
           AField.ReadOnly := FieldInfo.ReadOnly;
           AField.Required := FieldInfo.Required;
           AField.DefaultExpression := FieldInfo.DefaultExpression;
//           AField.ValidChars := FieldInfo.ValidChars;
           if FieldInfo.DisplayLabel <> '' then
              AField.DisplayLabel := FieldInfo.DisplayLabel;
           if FieldInfo.DisplayWidth <> -1 then
              AField.DisplayWidth := FIeldInfo.DisplayWidth;
           if FieldInfo.EditMask <> '' then
              AField.EditMask := FIeldInfo.EditMask;

           if FieldInfo.Precision <> 0 then
              if AField is TFloatField then
                 TFloatField (AField).Precision := FIeldInfo.Precision;
           if FieldInfo.DisplayFormat <> '' then
              begin
                if AField is TDateTimeField then
                   TDateTimeField (AField).DisplayFormat := FIeldInfo.DisplayFormat;
                if AField is TNumericField then
                   TNumericField (AField).DisplayFormat := FIeldInfo.DisplayFormat;
              end;
           if FieldInfo.EditFormat <> '' then
              if AField is TNumericField then
                 TNumericField (AField).EditFormat := FIeldInfo.EditFormat;
           if FieldInfo.DisplayValues <> '' then
              if AField is TBooleanField then
                 TBooleanField (AField).DisplayValues := FIeldInfo.DisplayValues;
         end;
    end;
  end;
end;

procedure TMemoryDataset.ApplyUpdates;
begin
{$ifdef fmx}
{$else}
  DeltaHandler := TMemoryDatasetDeltaHandler.Create(Self);
  try
    DeltaHandler.Resolve;
    CheckPoint;
  finally
    DeltaHandler.Free;
    DeltaHandler := nil;
  end;
{$endif}
end;

procedure TMemoryDataset.InternalPrepare;
begin
end;

procedure TMemoryDataset.TransactionActive;
begin
end;

function TMemoryDataset.UpdateSQlStr : Ansistring;
var
  s : string;
  i : integer;
  fldname : array of string;
  fldvalue : array of variant;

begin
//   S := SqlUpdate(fldvalue,'HECDON50', fldname,'Identobj=');
end;

function TMemoryDataset.InsertSQlStr : Ansistring;
begin
end;

function TMemoryDataset.DeleteSQlStr : Ansistring;
begin
end;

{$ifdef ver185}
function TMemoryDataset.GetRecord(Buffer: PChar; GetMode: TGetMode; DoCheck: Boolean): TGetResult;
{$else}
function TMemoryDataset.GetRecord(Buffer: TRecordBuffer; GetMode: TGetMode; DoCheck: Boolean): TGetResult;
{$endif}
begin
  result := inherited GetRecord (Buffer,GetMode,DoCheck);
  if FDataloading then exit;
  case GetMode of
    gmNext :
      if (Result = grEOF) then
         ActivateFetchDataTimer;
  end;
end;

function TMemoryDataSet.GetProviderEOF: Boolean;
begin
  Result := FProviderEOF;
end;

procedure TMemoryDataSet.SetProviderEOF(Value: Boolean);
begin
  FProviderEOF := Value;
end;


function TMemoryDataSet.AddDataPacket(stream: TMemoryStream) : boolean;
var
  oldRecordCount : integer;
  oldRecno : integer;

begin
  Result := true;
  oldRecordCount := inherited GetRecordCount;
  oldRecno := Recno;
  try
    Stream.Position := 0;
    LoadFromStreamAsXML (stream,true);
    Recno := OldRecno;
  except
  end;
  if PacketRecords = 0 then
     Result := true
   else
     Result := ((inherited GetRecordCount-OldRecordCount) <> PacketRecords);
end;

procedure TMemoryDataSet.AppendData(const Data: Ansistring; HitEOF: Boolean);
begin
  if State <> dsBrowse then Exit;
  if IsEmpty then First else
    begin
      UpdateCursorPos;
      Resync([]);
    end;
end;

function TMemoryDataSet.GetRecordCount: integer;
begin
  if not FetchOnDemand then
     Result := inherited GetRecordCount
   else
     begin
       if ProviderEOF then
          Result := inherited GetRecordCount
        else
          Result := (inherited GetRecordCount*2)+3;
//          Result := inherited GetRecordCount;
     end;
end;

procedure TMemoryDataSet.FetchMoreData;
var
  stream : TMemoryStream;
  OldCursor : TCursor;
  OldCheckProvider : boolean;

begin
{$ifdef fmx}
  if Application.MainForm <> nil then
     OldCursor := Application.MainForm.Cursor;
{$else}
  OldCursor := Screen.Cursor;
{$endif}
  OldCheckProvider := FAfterCheckProviderEOFEvent;
  stream := TMemoryStream.Create;
  try
{$ifdef fmx}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := crCursorSoap;
{$else}
    Screen.Cursor := crCursorSoap;
{$endif}
    FDataLoading := true;
    FAfterCheckProviderEOFEvent := true;
    LoadFromSourceToStreamAsXML (stream,true);

    ProviderEOF := AddDataPacket(Stream);
  finally
    FAfterCheckProviderEOFEvent := OldCheckProvider;
    stream.Free;
{$ifdef vcl}
    if Application.MainForm <> nil then
       Application.MainForm.Cursor := OldCursor;
{$else}
    Screen.Cursor := OldCursor;
{$endif}
  end;
end;

function TMemoryDataset.CheckProviderEOF : boolean;
begin
  if not ProviderEOF and FFetchOnDemand and (FPacketRecords >= 0) then
     begin
       Result := true;
       FetchMoreData;
     end
   else
     Result := false;
end;

procedure TMemoryDataset.InternalLast;
var
  OldPacketRecords : integer;

begin
  if not FDataLoading then
     begin
       OldPacketRecords := PacketRecords;
       try
         Packetrecords := 0;
         CheckProviderEOF;
       finally
         PacketRecords := OldPacketRecords;
       end;
     end;
  inherited InternalLast;
end;

procedure TMemoryDataset.DoAfterScroll;
begin
  inherited DoAfterScroll;
end;

function TMemoryDataset.GetNextRecord: Boolean;
begin
  Result := inherited GetNextRecord;
end;

procedure TMemoryDataset.ActivateFetchDataTimer;
begin
  if FFetchDataTimer = nil then
     FFetchDataTimer := TTimer.Create (self);
  FFetchDataTimer.OnTimer := doOnFetchDataTimer;
  FAfterCheckProviderEOFEvent := false;
  FFetchDataTimer.Enabled := true;
  FFetchDataTimer.Interval := cTimerInterval;
end;

procedure TMemoryDataset.WMWaitDataset(var Msg: TMessage);
begin
  Msg.Result := integer(FAfterCheckProviderEOFEvent);
end;

procedure TMemoryDataset.doOnFetchDataTimer(Sender: TObject);
var
  oldrecno : longint;

begin
  if FFetchDataTimer <> nil then
     FFetchDataTimer.Enabled := false;
  oldrecno := Recno;
  DisableControls;
  try
    if CheckProviderEOF then
        begin
          if State <> dsBrowse then Exit;
             if IsEmpty then First
               else
                 begin
                   Resync([]);
                   if OldRecno <= 0 then
                      recno := 1
                    else
                      recno := oldrecno;
                 end;
        end;
   finally
     FAfterCheckProviderEOFEvent := true;
     Enablecontrols;
   end;
end;

procedure TMemoryDataset.InternalEmptyTable;
begin
  while not Eof do
    Delete;
end;

procedure TMemoryDataset.LoadOnlyData;
begin
  if not Active then exit;
{$ifdef fmx}
{$else}
  EmptyTable;
{$endif}
  ProviderEOF := false;
  DoOnFetchDataTimer (self);
  DataEvent(deDataSetScroll, 0);
end;

procedure TMemoryDataset.FetchAll;
var
  OldPacketRecords : integer;

begin
  if not FDataLoading then
     begin
       OldPacketRecords := PacketRecords;
       try
         Packetrecords := 0;
         CheckProviderEOF;
       finally
         PacketRecords := OldPacketRecords;
       end;
     end;
end;

function TMemoryDataset.TableName : Ansistring;
begin
  result := TableNamefromSQL (selectSQL.Text);
end;

{$ifdef fmx}
{$else}
procedure TMemoryDatasetDeltaHandler.InsertRecord(var Retry:boolean; var State:TUpdateStatus);
begin
  try
//function InsertRecords (UseSoap : boolean; const DatabaseName,tableName : string; colnames : array of string; paramType : array of TFieldType; paramValues : array of const) : integer;
  except
  end
end;

procedure TMemoryDatasetDeltaHandler.DeleteRecord(var Retry:boolean; var State:TUpdateStatus);
begin
//function DeleteRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : string; paramType : array of TFieldType; paramValues : array of const) : integer;
end;

procedure TMemoryDatasetDeltaHandler.ModifyRecord(var Retry:boolean; var State:TUpdateStatus);
begin
//function UpdateRecords (UseSoap : boolean; const DatabaseName,tableName,whereClause : string; colnames : array of string; paramType : array of TFieldType; paramValues : array of const) : integer;
end;

procedure TMemoryDatasetDeltaHandler.UnmodifiedRecord(var Retry:boolean; var State:TUpdateStatus);
begin
end;
{$endif}


end.
