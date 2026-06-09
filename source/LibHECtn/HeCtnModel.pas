{   PROJET : Objets containers
    unité HeCtnModel.pas
    Mise à jour le 15/08/2010
    Copyright (c) 85,2015 Hervé Escriou,  Ver 6.0   }
unit HeCtnModel;

interface

uses
  Classes,sysutils,
{$ifndef Android}
  HeCtnSession,
{$endif}
  DB;

type
  ECtnDatabaseReinitialized = class(Exception);

{$ifdef Android}
type
  TCtnSession = class(TComponent)
  end;
{$endif}

type
  TCtnModel = class (TComponent)
  private
    fDataset : TDataset;
    function GetDataset : TDataSet;
    procedure setDataset (value : TDataSet);
  protected
    function GetMastersource : TDataSource; virtual; abstract;
    procedure setMastersource (value : TDataSource); virtual; abstract;
    function GetDatabase : TComponent; virtual; abstract;
    procedure setDatabase (value : TComponent); virtual; abstract;
    function GetTransaction : TComponent; virtual; abstract;
    procedure setTransaction (value : TComponent); virtual; abstract;
    function GetDefaultTransaction : TComponent; virtual; abstract;
    procedure setDefaultTransaction (value : TComponent); virtual; abstract;
    function GetTransactionActive : boolean; virtual; abstract;
    procedure setTransactionActive (value : boolean); virtual; abstract;
    function GetActive : boolean; virtual;
    procedure setActive (value : boolean); virtual;
    function GetParamsCount : integer; virtual; abstract;
    function GetParamsName (index : integer) : string; virtual; abstract;
    procedure setParamsCount (value : integer); virtual; abstract;
  public
     constructor Create(aOwner : TComponent); override;
     constructor CreateWithDataset(aOwner : TComponent; aDataset : TDataset);
     destructor Destroy; override;
     procedure FreeDataset;
     function DatabaseConnected : boolean; virtual; abstract;
     function SelectSQL : TStrings; virtual; abstract;
     function InsertSQL : TStrings; virtual; abstract;
     function DeleteSQL : TStrings; virtual; abstract;
     function UpdateSQL : TStrings; virtual; abstract;

     procedure QueryPrepare(ACtnMasterSource: TComponent);
     procedure QueryUnPrepare; virtual;
    {funtion surchargeable permettant de définir le code sql à affecter dans la claus where
<br>@code(
<br>    Exemple :
    )
    }
     function CreateSQLSelectWhere (ACtnMasterSource: TComponent) : String; virtual;
     function CreateSQLSelect : string; virtual;
     function CreateLocateSQLSelect : string; virtual;
     function CreateSQLUpdate : string; virtual;
     function CreateSQLDelete : string; virtual;
     function CreateSQLInsert : string; virtual;
     function CreateSQLUpdateOrInsert : string; virtual;
    {@exclude}
     procedure CreateSQLDefaultParams; virtual; abstract;
    {@exclude}
     procedure AddSQLParam (AParamName : String; aParamIndex : integer=-1);
    {@exclude}
     function CreateCalcField(ADataset : TDataset; const FieldName : string; FieldClass : TFieldClass; Size : Word ) : TField;
    {@exclude}
     function QueryForLocate : boolean; virtual;
     function CreateSQLOrderBy : string;
     function InternalCreateSQLSelectWhere (callEvent : boolean= true) : String;

     procedure ApplyUpdates; virtual; abstract;
     function RecordCount : LongInt; virtual; abstract;
     procedure DisableControls;
     procedure EnableControls;
     procedure Open;
     procedure Close;
     procedure First;
     procedure Edit;
     procedure Append;
     procedure Delete;
     function eof : boolean;
     function bof : boolean;
     procedure next;
     procedure Post;
     procedure AddParam (const FieldName: string; Idx: Integer); virtual; abstract;
     procedure CreateDataset (ADatabaseName : String; CtnIBSession : TCtnSession; UserRegistry : boolean=true); virtual; abstract;
     procedure CreateStoredProc (ADatabaseName : string; AStoredProcName : string; CtnSession : TCtnSession; UserRegistry : boolean=true); virtual; abstract;
     function Locate(const KeyFields: string; const KeyValues: Variant;  Options: TLocateOptions): Boolean;
     function isDataset : Boolean; virtual; abstract;
     function haveDatabase : Boolean; virtual; abstract;
     function isStoredProc : Boolean; virtual; abstract;
     function isDatasetQuery : Boolean; virtual; abstract;
     procedure ExecProc; virtual; abstract;
     function CommitObject : boolean; virtual; abstract;
     function StartTransactionObject : boolean; virtual; abstract;
     function RollBackObject : boolean; virtual; abstract;
     function CommitRetainingObject : boolean; virtual; abstract;
     function GetCurrentTransaction : TComponent; virtual; abstract;
     procedure TransactionCommit; virtual; abstract;
     procedure setParams (value : string); virtual; abstract;
     procedure ResetTransaction; virtual; abstract;
     function CreateNewTransaction : TComponent; virtual; abstract;
     procedure TransfertToParams(ADataset : TDataset; aCtnDetail : TObject); virtual; abstract;
     procedure TransfertFromParams; virtual; abstract;
     procedure GetValueFromParam (Attribute : TObject; AParam : TObject); virtual; abstract;
     procedure PutValueToParam (Attribute : TObject; AParam : TObject); overload; virtual;  abstract;
     procedure PutValueToParam (Attribute : TObject; AParamIndex : integer); overload; virtual; abstract;
     property Active : boolean read GetActive write setActive;
     property Dataset : TDataSet read GetDataset write setDataset;
     property MasterSource : TDataSource read GetMastersource write setMasterSource;
     property ParamsCount : integer read GetParamsCount write setParamsCount;
     property ParamsName [index: integer] : string read GetParamsName;
     property Database : TComponent read GetDatabase write setDatabase;
     property Transaction : TComponent read GetTransaction write setTransaction;
     property TransactionActive : boolean read GetTransactionActive write setTransactionActive;
     property DefaultTransaction : TComponent read GetTransaction write setTransaction;
  published
  end;

implementation

uses
{$ifdef Android}
  Android.Ctnsystools,
{$else}
  Ctnsystools,
{$endif}
  HeCtn;

{ TCtnModel }
constructor TCtnModel.Create(aOwner: TComponent);
begin
  inherited Create(aOwner);
  fDataset := nil;
end;

function TCtnModel.CreateCalcField(ADataset: TDataset; const FieldName: string; FieldClass: TFieldClass; Size: Word): TField;
begin
  Result := nil;
  if Adataset = nil then exit;
  Result := ADataset.FindField (FieldName);
  if Result = nil then
  begin
    if FieldClass = nil then
       exit;
    { Create Desired Field Object using a Class Reference Variable }
    Result := FieldClass.Create (ADataset);
    try
      Result.FieldName := FieldName;

      { Size is only necessary if new field is one of the following types }
      if ( Result is TStringField ) or
         ( Result is TBCDField ) or
         ( Result is TBlobField ) or
         ( Result is TBytesField ) or
         ( Result is TVarBytesField ) then
      begin
        Result.Size := Size;
      end;
      Result.Calculated := True;
      Result.Dataset := ADataset;
      Result.Name := ADataset.Name + FieldName;
    except
      Result.Free;                { If error occurs, be sure to release memory }
      raise;
    end;
  end;
end;

procedure TCtnModel.QueryUnPrepare;
begin
{$ifndef UseSoapOnly}
{$ifdef UseFIBFibPlus}
   Close;
   if fDataset <> nil then
      begin
        SelectSQL.Clear;
        DeleteSQL.Clear;
        InsertSQL.Clear;
        UpdateSQL.Clear;
      end;
{$endif}
{$endif}
end;

function TCtnModel.CreateLocateSQLSelect: string;
begin
  Result := CreateSQLSelect+InternalCreateSQLSelectWhere(false);
end;

function TCtnModel.CreateSQLDelete: string;
begin

end;

function TCtnModel.CreateSQLInsert: string;
begin

end;

function TCtnModel.CreateSQLOrderBy: string;
var
  o : TCustomCtnObject;

begin
  o := TCustomCtnObject(Owner);
  if o.SQLOrderByStatement <> '' then
     Result := ' order by '+o.SQLOrderByStatement
   else
     Result := '';
end;

function TCtnModel.CreateSQLSelect: string;
var
  o : TCustomctnObject;

begin
  o := TCustomCtnObject (Owner);
  Result := 'select distinct '+o.Attributes.SelectColumns (o.TablePrefix<>'')+
            ' from '+o.TableName+' '+copy (o.TablePrefix,1,length(o.TablePrefix)-1)+' ';
end;

function TCtnModel.CreateSQLSelectWhere(ACtnMasterSource: TComponent): String;
var
  i : integer;
  L : TStringList;
  FMasterFields : string;
  Attr : TAttribute;
  SParam : string;
  UseDatasource : boolean;
  s1,S2 : string;
  fPrefix : String;
  o : TCustomCtnObject;

begin
  Result := '';
{$ifdef UseFIBFibPlus}
  o := TCustomCtnObject(owner);
  FMasterFields := o.CtnMasterFields;
  if ((not Assigned (ACtnMasterSource)) and (FMasterFields = '')) then
     FMasterFields := o.CreateCtnMasterFields;
  L := nil;
  UseDatasource := true;
  // Restaure les laisons existantes
  if FMasterFields <> '' then
     try
       fPrefix := o.TablePrefix;

       L := TStringList.Create;
       GetDelimitedText (L,FMasterFields);
       if (L.Count > 0) then
          begin
            Result :=' where (';
            for i := 0 to L.Count-1 do
            begin
// Modif 05/08/2005
              s1 := leftPart(l[i]);
              s2 := rightPart(l[i]);
              if s2 = '' then
                 s2 := s1;
              if o.LinkFieldByName then
                 Attr := o.Attributes.ItemByName (s2)
               else
                Attr := o.Attributes [i];

              if attr = nil then
                Attr := o.Attributes [i];
// fin modif
             if (Attr.FieldInfo.DatabaseAccess)  then
                begin
                  if UseDatasource then
                     SParam := s1
                   else
                     begin
                       if o.LinkFieldByName then
                          sParam := s1
                        else
                          SParam := Attr.Name;
                     end;

                  if i = L.Count-1 then
                     Result := Result+fPrefix+Attr.Name+'=:'+SParam
                   else
                     Result := Result+fPrefix+Attr.Name+'=:'+SParam+' and ';
                end;
            end;
          end;
    Result := Result+')';

    if Assigned (o.OnSQLSelectWhere) then
       begin
         o.OnSQLSelectWhere (self,Result);
       end;

     finally
       L.free;
     end;
{$endif}
end;

function TCtnModel.CreateSQLUpdate: string;
begin

end;

function TCtnModel.CreateSQLUpdateOrInsert: string;
begin

end;

destructor TCtnModel.destroy;
begin
  FreeDataset;
  inherited;
end;
procedure TCtnModel.FreeDataset;
begin
  if (fdataset <> nil) and (fDataset.Owner=self) then
     fDataset.Free;
  fDataset := nil;
end;


procedure TCtnModel.AddSQLParam(AParamName: String; aParamIndex: integer);
var
  idx : Integer;

begin
{$ifdef UseFIBFibPlus}
{$ifdef UseFIB}
  if aParamIndex >-1 then
     idx := aParamIndex
   else
     idx := self.ParamsCount+1;

  self.AddParam(AParamName,idx);
{$endif}
{$endif}
end;

procedure TCtnModel.Append;
begin
  if fDataset = nil then Exit;
  fDataset.Append;
end;

function TCtnModel.bof: boolean;
begin
  Result := True;
  if fDataset = nil then Exit;
  Result := fDataset.bof;
end;

procedure TCtnModel.Close;
begin
  if fDataset = nil then Exit;
  fDataset.Close;
end;


constructor TCtnModel.CreateWithDataset(aOwner: TComponent; aDataset: TDataset);
begin
  inherited Create(aOwner);
  fDataset := aDataset;
end;

procedure TCtnModel.Delete;
begin
  if fDataset = nil then Exit;
  fDataset.Delete;
end;


procedure TCtnModel.DisableControls;
begin
  if fDataset = nil then Exit;

  if fDataset.Active then
     fDataset.DisableControls;
end;

procedure TCtnModel.Edit;
begin
  if fDataset = nil then Exit;
  fDataset.Edit;
end;

procedure TCtnModel.EnableControls;
begin
  if fDataset = nil then Exit;
  if fDataset.Active then
     while fDataset.ControlsDisabled do
       fDataset.EnableControls;
end;

function TCtnModel.eof: boolean;
begin
  Result := True;
  if fDataset = nil then Exit;
  Result := fDataset.eof;
end;

procedure TCtnModel.First;
begin
  if fDataset = nil then Exit;
  fDataset.First;
end;

function TCtnModel.GetActive: boolean;
begin
  Result := False;
  if fDataset = nil then Exit;
  Result := fDataset.Active;
end;

function TCtnModel.GetDataset: TDataSet;
begin
  Result := fDataset;
end;


function TCtnModel.InternalCreateSQLSelectWhere(callEvent: boolean): String;
var
  o : TCustomCtnObject;
  i : integer;
  Attr : TAttribute;

begin
  o := TCustomCtnObject(Owner);
  try
    Result := ' where (';
    for i := 0 to o.KeyFieldCount-1 do
    begin
      Attr := o.Attributes [i];
      if (Attr.FieldInfo.DatabaseAccess)  then
         if i = o.KeyFieldCount-1 then
            Result := Result +' '+Attr.Name+'=:'+Attr.Name
          else
            Result := Result + ' '+Attr.Name+'=:'+Attr.Name+' and';
    end;
    Result := Result+')';

    if CallEvent and Assigned (o.OnSQLSelectWhere) then
       begin
         o.OnSQLSelectWhere (self,Result);
       end;
  finally
  end;
end;

function TCtnModel.Locate(const KeyFields: string; const KeyValues: Variant;  Options: TLocateOptions): Boolean;
begin
  result := false;
  if fDataset = nil then Exit;
  Result := fDataset.Locate(keyFields,KeyValues,Options)
end;

procedure TCtnModel.next;
begin
  if fDataset = nil then Exit;
  fDataset.Next;
end;

procedure TCtnModel.Open;
begin
  if fDataset = nil then Exit;
  fDataset.Open;
end;

procedure TCtnModel.Post;
begin
  if fDataset = nil then Exit;
  fDataset.Post;
end;

function TCtnModel.QueryForLocate: boolean;
begin
  result := true;
end;

procedure TCtnModel.QueryPrepare(ACtnMasterSource: TComponent);
begin

end;

procedure TCtnModel.setActive(value: boolean);
begin
  if fDataset = nil then Exit;
  fDataset.Active := value;
end;

procedure TCtnModel.setDataset(value: TDataSet);
begin
  fDataset := value;
end;

initialization
  try
    RegisterClasses ([TCtnModel]);
  except
  end;
end.
