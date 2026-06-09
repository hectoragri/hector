{ 26/03/2018 19:25:17 (GMT+2:00) > [sysdba] checked in   }
{   PROJET : Objets containers
    unité HeGenericCtnObject.pas
    Mise à jour le 15/08/2018
    Copyright (c) 85,2018 Hervé Escriou,  Ver 7.0   }
unit HeGenericCtnObject;

interface

uses
  Classes,HeCtn,IdDictios,Db;

type
  TAttributeItem = class;
  TAttributesCollection = class(TOwnedCollection)
  private
    function GetItem(Index: Integer): TAttributeItem;
    procedure SetItem(Index: Integer; Value: TAttributeItem);
    procedure RebuildExtendedAttribute;
  protected
    procedure Update(Item: TCollectionItem); override;
    procedure Notify(Item: TCollectionItem; Action: TCollectionNotification); override;
    function CreateFieldDef (AFieldDef : TFieldDef) : TAttributeItem; overload;
    function CreateFieldDef (AFieldDef : TDBCtnFieldDesc) : TAttributeItem; overload;
  public
    constructor Create(AOwner : TCustomCtnObject);
    property Items[Index: Integer]: TAttributeItem read GetItem write SetItem; default;
//    procedure EndUpdate; override;
  end;

  TAttributeItem = class(TCollectionItem)
  private
    fctnFieldDesc : TCtnFieldDesc;
    fFreeFieldDesc : boolean;
    function GetCtnFieldDesc : TCtnFieldDesc;
    function Getfieldname : string;
    procedure SetFieldName (value : string);
    function GetfieldDisplaylabel : string;
    procedure SetfieldDisplayLabel(value : string);
    function GetfieldSize : integer;
    procedure SetfieldSize(value : integer);
    function GetfieldDictionary: dicIDType;
    function GetfieldReadOnly: boolean;
    function GetfieldRequired: boolean;
    function GetfieldType: dBiBPFieldType;
    function GetfieldVisible: boolean;
    procedure SetfieldDictionary(const Value: dicIDType);
    procedure SetfieldReadOnly(const Value: boolean);
    procedure SetfieldRequired(const Value: boolean);
    procedure SetfieldType(const Value: dBiBPFieldType);
    procedure SetfieldVisible(const Value: boolean);
    procedure CreateCtnFieldDesc(AOwner : TCollection; AFieldName : string);
    function getFieldDisplayOrder: integer;
    procedure setFieldDisplayOrder(const Value: integer);
  protected
    function GetDisplayName: string; override;
  public
    constructor Create (Collection: TCollection); override;
    constructor CreateAndSearch (AOwner : TCollection; AFieldName : string);
    destructor Destroy; override;
    property CtnFieldDesc  : TCtnFieldDesc read GetCtnFieldDesc;
    procedure Assign(Source: TPersistent); override;
    procedure CopyContentFrom (Attr : TAttribute);
    procedure CopyContentTo (Attr : TAttribute);
  published
    property FieldName : string read Getfieldname write Setfieldname;
    property DisplayLabel : string read GetfieldDisplaylabel write SetfieldDisplayLabel;
    property Size : integer read GetfieldSize write SetfieldSize;
    property FieldType : dBiBPFieldType read GetfieldType write SetfieldType;
    property Required : boolean read GetfieldRequired write SetfieldRequired;
    property Dictionary : dicIDType read GetfieldDictionary write SetfieldDictionary;
    property FieldReadonly : boolean read GetfieldReadOnly write SetfieldReadOnly;
    property Visible : boolean read GetfieldVisible write SetfieldVisible;
    property DisplayOrder : integer read getFieldDisplayOrder write setFieldDisplayOrder;
  end;

type
  TGenericCtnObject = class(TCustomCtnObject)
  private
    fDesignAttributes : TAttributesCollection;
  protected
    procedure Loaded; override;
  public
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure BuildFromDataset(ADataset : TDataset);
    procedure BuildDataset(ADataset : TDataset);
  published
    property DesignAttributes : TAttributesCollection read fDesignAttributes write fDesignAttributes;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    property OnAfterLoad;
    property OnAfterStore;
  end;


implementation

uses
{$ifndef android}
  Dialogs,
{$else}
{$endif}
  SysUtils,CtnConsts;


constructor TAttributeItem.Create (Collection: TCollection);
begin
  inherited Create(collection);
  CreateCtnFieldDesc (Collection,'');
end;

destructor TAttributeItem.Destroy;
begin
  if fFreeFieldDesc then
     fctnFieldDesc.Free;
  inherited Destroy;
end;

constructor TAttributeItem.CreateAndSearch (AOwner : TCollection; AFieldName : string);
begin
  inherited Create (nil);
  CreateCtnFieldDesc(AOwner,AFieldName);
end;

procedure TAttributeItem.CreateCtnFieldDesc (AOwner : TCollection; aFieldName : string);
begin
  if aFieldName = '' then
     begin
       fctnFieldDesc := TCtnFieldDesc.Create;
       ffreeFieldDesc := true;
       with fctnFieldDesc do
       begin
         FieldName := 'field'+IntToStr(self.id);
         fieldDisplayLabel := Fieldname;
         visible := true;
       end;
     end
   else
     begin
       fCtnFieldDesc := (TOwnedCollection(AOwner).Owner as TCustomCtnObject).FieldDescByName(AFieldName);
       ffreeFieldDesc := false;
       if fCtnFieldDesc = nil then
          begin
            fctnFieldDesc := TCtnFieldDesc.Create;
            ffreeFieldDesc := true;
            with fctnFieldDesc do
            begin
              FieldName := 'field'+IntToStr(self.id);
              fieldDisplayLabel := Fieldname;
              visible := true;
            end;
          end;
     end;
end;

function TAttributeItem.GetCtnFieldDesc : TCtnFieldDesc;
begin
  if fctnFieldDesc = nil then
     CreateCtnFieldDesc (Collection,'');
  Result := fctnFieldDesc;
end;

procedure TAttributeItem.CopyContentFrom (Attr : TAttribute);
begin
  FieldName := Attr.FieldInfo.FieldName;
  DisplayLabel := Attr.FieldInfo.DisplayLabel;
  DisplayOrder := Attr.FieldInfo.DisplayOrder;
  Size := Attr.FieldInfo.Size;
  FieldType := Attr.FieldInfo.RealType;
  Required := Attr.FieldInfo.Required;
  Dictionary := Attr.FieldInfo.Dictionary;
  FieldReadonly := Attr.FieldInfo.ReadOnly;
  Visible := Attr.FieldInfo.Visible;
end;

procedure TAttributeItem.CopyContentTo (Attr : TAttribute);
begin
  Attr.FieldInfo.FieldName := FieldName;
  Attr.FieldInfo.DisplayLabel := DisplayLabel;
  Attr.FieldInfo.DisplayOrder := DisplayOrder;
  Attr.FieldInfo.Size := size;
  Attr.FieldInfo.RealType := FieldType;
  Attr.FieldInfo.Required := Required;
  Attr.FieldInfo.Dictionary := Dictionary;
  Attr.FieldInfo.ReadOnly := FieldReadOnly;
  Attr.FieldInfo.Visible := visible;
end;

function TAttributeItem.GetDisplayName: string;
begin
  if fctnFieldDesc <> nil then
     Result := fctnFieldDesc.FieldName // FieldDisplayLabel
   else
     Result := 'field'+IntToStr(self.id);
end;

procedure TAttributeItem.Assign(Source: TPersistent);
var
  s : TAttributeItem;

begin
  if Source is TAttributeItem then
     begin
       s := TAttributeItem(source);
       FieldName := s.FieldName;
       DisplayLabel := s.DisplayLabel;
       DisplayOrder := s.DisplayOrder;
       Size := s.Size;
       FieldType := s.FieldType;
       Required := s.Required;
       Dictionary := s.Dictionary;
       FieldReadonly := s.FieldReadonly;
       Visible := s.Visible;
     end
  else inherited;
end;

function TAttributeItem.GetfieldDictionary: dicIDType;
begin
  Result := fctnFieldDesc.FieldDictionary;
end;

function TAttributeItem.GetfieldDisplaylabel: string;
begin
  Result := fctnFieldDesc.FieldDisplayLabel;
end;

function TAttributeItem.getFieldDisplayOrder: integer;
begin
  Result := fctnFieldDesc.FieldDisplayOrder;
end;

function TAttributeItem.Getfieldname: string;
begin
  Result := fctnFieldDesc.FieldName;
end;

function TAttributeItem.GetfieldReadOnly: boolean;
begin
  Result := fctnFieldDesc.FieldReadonly;
end;

function TAttributeItem.GetfieldRequired: boolean;
begin
  Result := fctnFieldDesc.FieldRequired;
end;

function TAttributeItem.GetfieldSize: integer;
begin
  Result := fctnFieldDesc.FieldSize;
end;

function TAttributeItem.GetfieldType: dBiBPFieldType;
begin
  Result := fctnFieldDesc.FieldType;
end;

function TAttributeItem.GetfieldVisible: boolean;
begin
  Result := fctnFieldDesc.FieldVisible;
end;

procedure TAttributeItem.SetfieldDictionary(const Value: dicIDType);
begin
  if fctnFieldDesc.FieldDictionary <> value then
     begin
       fctnFieldDesc.FieldDictionary := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldDisplayLabel(value: string);
begin
  if fctnFieldDesc.FieldDisplayLabel <> value then
     begin
       fctnFieldDesc.FieldDisplayLabel := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.setFieldDisplayOrder(const Value: integer);
begin
  if fctnFieldDesc.FieldDisplayOrder <> value then
     begin
       fctnFieldDesc.FieldDisplayOrder := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.SetFieldName(value: string);
var
  fOwner : TCustomCtnObject;

begin
  if fctnFieldDesc.FieldName <> value then
     begin
       fOwner := collection.owner as TCustomCtnObject;
       fOwner.DeleteExtendedAttribute (fCtnFieldDesc.FieldName);
       fctnFieldDesc.FieldName := value;
       fOwner.AddExtendedAttribute (fCtnFieldDesc);
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldReadOnly(const Value: boolean);
begin
  if fctnFieldDesc.FieldReadonly <> value then
     begin
       fctnFieldDesc.FieldReadonly := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldRequired(const Value: boolean);
begin
  if fctnFieldDesc.FieldRequired <> value then
     begin
       fctnFieldDesc.FieldRequired := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldSize(value: integer);
begin
  if fctnFieldDesc.FieldSize <> value then
     begin
       fctnFieldDesc.FieldSize := value;
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldType(const Value: dBiBPFieldType);
var
  fOwner : TCustomCtnObject;

begin
  if fctnFieldDesc.FieldType <> value then
     begin
       fOwner := Collection.Owner as TCustomCtnObject;
       fOwner.DeleteExtendedAttribute (fCtnFieldDesc.FieldName);
       fctnFieldDesc.FieldType := value;
       fOwner.AddExtendedAttribute (fCtnFieldDesc);
       Changed(false);
     end;
end;

procedure TAttributeItem.SetfieldVisible(const Value: boolean);
begin
  if fctnFieldDesc.FieldVisible <> value then
     begin
       fctnFieldDesc.FieldVisible := value;
       Changed(false);
     end;
end;




constructor TAttributesCollection.Create(AOwner : TCustomCtnObject);
begin
  inherited Create (AOwner,TAttributeItem);
end;

function TAttributesCollection.GetItem (index : integer) : TAttributeItem;
begin
  Result := TAttributeItem(inherited GetItem(Index));
end;

function TAttributesCollection.CreateFieldDef (AFieldDef : TFieldDef) : TAttributeItem;
var
  i : integer;
  Attr : TAttributeItem;

begin
  Attr := nil;
  for i := 0 to Count -1 do
  begin
    Attr := Items[i] as TAttributeItem;
    if comparetext(Attr.FieldName,AFieldDef.Name) = 0 then
       break;
    Attr := nil;
  end;
  if Attr = nil then
     begin
       Attr := Add as TAttributeItem;
       Attr.FieldName := AFieldDef.Name;
       Attr.FieldType := DbiFieldTypeMap[AFieldDef.datatype];
     end;
  Attr.DisplayLabel := AFieldDef.DisplayName
end;

function TAttributesCollection.CreateFieldDef (AFieldDef : TDBCtnFieldDesc) : TAttributeItem;
begin
  Result := nil;
end;

procedure TAttributesCollection.SetItem (index : integer; value : TAttributeItem);
begin
  inherited SetItem(Index, Value);
end;

(*
procedure TAttributesCollection.EndUpdate;
begin
  inherited EndUpdate;
  RebuildExtendedAttribute;
end;
*)

procedure TAttributesCollection.RebuildExtendedAttribute;
var
  i : integer;

begin
  for i := 0 to Count -1 do
   TCustomCtnObject(Owner).AddExtendedAttribute ((items [i] as TAttributeItem).fCtnFieldDesc);
end;

procedure TAttributesCollection.Update(Item: TCollectionItem);
begin
//  inherited Update (item); classes
(*
if item <> nil then
   ShowMessage (item.DisplayName)
 else
   ShowMessage('item=nil');
*)
  if Item <> nil then
     begin
       TCustomCtnObject(Owner).AddExtendedAttribute ((item as TAttributeItem).fCtnFieldDesc);
     end
   else
     RebuildExtendedAttribute;

end;

procedure TAttributesCollection.Notify(Item: TCollectionItem; Action: TCollectionNotification);
begin
  inherited Notify(item,Action);
  case action of
    cnAdded :
      begin
        TCustomCtnObject(Owner).AddExtendedAttribute ((item as TAttributeItem).CtnFieldDesc);
//        Beep;
      end;
    cnDeleting :
      begin
        TCustomCtnObject(Owner).DeleteExtendedAttribute ((item as TAttributeItem).CtnFieldDesc.FieldName);
//        Beep;
      end;
  end;
end;

constructor TGenericCtnObject.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  fDesignAttributes := TAttributesCollection.Create(self);
end;

destructor TGenericCtnObject.Destroy;
begin
  fDesignAttributes.Free;
  inherited Destroy;
end;

procedure TGenericCtnObject.Loaded;
begin
  inherited Loaded;
//  self.RefreshCtnDatasetAttributes;
end;

procedure TGenericCtnObject.BuildFromDataset(ADataset : TDataset);
var
  i : integer;

begin
  for i := 0 to ADataset.FieldCount - 1 do
  begin
    self.fDesignAttributes.CreateFieldDef(ADataset.FieldDefs[i]);
  end;
end;

procedure TGenericCtnObject.BuildDataset(ADataset : TDataset);
var
  i : integer;
  f : TFieldDef;
  attr : TAttributeItem;

begin
  ADataset.Active := false;
  ADataset.FieldDefs.Clear;
  for i := 0 to self.fDesignAttributes.Count -1 do
  begin
    attr := self.fDesignAttributes[i] as TAttributeItem;
    f := nil;
    if ADataset.FieldDefs.indexof(attr.FieldName) <> -1 then
       f:= ADataset.FieldDefs.Find (attr.FieldName);
    if f = nil then
       begin
         f := Adataset.FieldDefs.AddFieldDef;
         f.DataType := DbiBPFieldTypeMap[attr.fieldtype];
         f.Name := attr.FieldName;
       end;
  end;
end;


Initialization
  try
    RegisterClasses([TGenericCtnObject]);
  except
  end;
end.
