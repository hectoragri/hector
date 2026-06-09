{ 17/01/2011 23:07:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecSigShapesLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
  HeGenericCtnObject,db,GISReadWrite,GISShape,
{$endif}
  StdCtrls, HeCtn;

type
  TMasterCtnHECSigShape = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdRecord : longint;
    FDateCreation : TDate;
    FDescription : AnsiString;
    fCarte : TCtnImageField;
    fWorldInfo : TCtnMemoField;
    Procedure SetIdentObj(Value:AnsiString);
    Procedure SetDescription(Value:AnsiString);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property DateCreation : TDate read FDateCreation write FDateCreation;
    Property Description : AnsiString read FDescription write SetDescription;
    property Carte : TCtnImageField read fCarte write fCarte;
    property WorldInfo : TCtnMemoField read fWorldInfo write fWorldInfo;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _10_IdRecord : longint read FIdRecord write FIdRecord;
    Property _12_DateCreation : TDate read FDateCreation write FDateCreation;
    Property _14_Description : AnsiString read FDescription write SetDescription;
    property _20_Carte : TCtnImageField read fCarte write fCarte;
    property _22_WorldInfo : TCtnMemoField read fWorldInfo write fWorldInfo;

  Public
{$ifdef AppliHector}
    procedure StoreFromGIS (aShapeReader : TSVOGISReadWrite; SigObject : TGenericCtnObject);
    procedure loadToGIS (aShapeReader : TSVOGISReadWrite; SigObject : TGenericCtnObject);
    procedure BuildGisObject (AShapeInfo :TGenericCtnObject; AShapeList : TSVOShapeList);
    procedure SuppressShapeList (AShapeList : TSVOShapeList);
{$endif}
  end;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecSigShape = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : AnsiString;
   FIdObjLoc : longint;
   FIdObj : longint;
   FIdRecord : longint;
   fGisLayerType : integer;
   FDateCreation : TDate;
   FDescription : AnsiString;
   FShapeCount : integer;
   FShape : TCtnBlobField;
   FShapeIndex : TCtnBlobField;
   FShapeStyle : TCtnBlobField;
   FShapeData : TCtnBlobField;
   FShapeDataDesc : TCtnBlobField;
   FIdOrdre : integer;
   Procedure SetIdentObj(Value:AnsiString);
   Procedure SetDescription(Value:AnsiString);
   Procedure SetIdOrdre(Value:integer);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property IdObj : longint read FIdObj write FIdObj;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property GisLayerType : longint read FGisLayerType write FGisLayerType;
   Property DateCreation : TDate read FDateCreation write FDateCreation;
   Property Description : AnsiString read FDescription write SetDescription;
   Property Shape : TCtnBlobField read FShape write FShape;
   Property ShapeIndex : TCtnBlobField read FShapeIndex write FShapeIndex;
   Property ShapeStyle : TCtnBlobField read FShapestyle write FShapeStyle;
   Property ShapeData : TCtnBlobField read FShapeData write FShapeData;
   Property ShapeDataDesc : TCtnBlobField read FShapeDataDesc write FShapeDataDesc;
   Property ShapeCount : integer read FShapeCount write FShapeCount;
   Property IdOrdre : integer read FIdOrdre write SetIdOrdre;
  published
    { Déclarations publiées }
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
   Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
   Property _04_IdObj : longint read FIdObj write FIdObj;
   Property _06_IdRecord : longint read FIdRecord write FIdRecord;
   Property _08_DateCreation : TDate read FDateCreation write FDateCreation;
   Property _10_Description : AnsiString read FDescription write SetDescription;
   Property _12_Shape : TCtnBlobField read FShape write FShape;
   Property _14_ShapeIndex : TCtnBlobField read FShapeIndex write FShapeIndex;
   Property _18_ShapeStyle : TCtnBlobField read FShapestyle write FShapeStyle;
   Property _20_ShapeData : TCtnBlobField read FShapeData write FShapeData;
   Property _22_ShapeDataDesc : TCtnBlobField read FShapeDataDesc write FShapeDataDesc;
   Property _24_GisLayerType : longint read FGisLayerType write FGisLayerType;
   Property _26_ShapeCount : integer read FShapeCount write FShapeCount;
   Property _28_IdOrdre : integer read FIdOrdre write SetIdOrdre;
 public
{$ifdef AppliHector}
    procedure CreateGISDatasetFieldDefs(ADataset: TDataset; NewShapeList: TSVOShapeList; AddSpecialsFields : boolean);
    function loadGISObject (SigObject : TGenericCtnObject) : boolean;
    procedure StoreGISObject (SigObject : TGenericCtnObject);
    function loadGISDataset (SigDataset : TDataset) : boolean;
    procedure StoreGISDataset (SigDataset : TDataset);
    function loadGISData (AShapeList : TSVOShapeList) : boolean;
    procedure StoreGISData (AShapeList : TSVOShapeList);
{$endif}
  end;


  (* Classe composant *)
type
  TCtnHecSigShape = class(TCustCtnHecSigShape)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
{$ifdef AppliHector}
  SVOLegend,DrawMarkUnit,Datafields,GISImage,
..  kbmMemTable, kbmMemBinaryStreamFormat,
{$endif}
  Variants,CtnConsts,CtnDBTools,IDDictios;

constructor TMasterCtnHECSigShape.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECSigShape.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

Procedure TMasterCtnHECSigShape.SetDescription(Value:AnsiString);
begin
  if FDescription <> value then Modified := true;
  FDescription := value;
end;

class procedure TMasterCtnHECSigShape.SetupFieldsProperties;
begin
end;

procedure TMasterCtnHecSigShape.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecSigShape.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnHecSigShape.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := 'idobj';
  KeyFieldCount := 3;
  self.SQLOrderByStatement := ' idordre desc';
end;

Procedure TCustCtnHECSigShape.SetDescription(Value:AnsiString);
begin
  if FDescription <> value then Modified := true;
  FDescription := value;
end;

Procedure TCustCtnHECSigShape.SetIdOrdre(Value:integer);
begin
  if FIdOrdre <> value then Modified := true;
  FIdOrdre := value;
end;

Procedure TCustCtnHECSigShape.SetIdentobj(Value:AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHecSigShape.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('DateCreation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Date création';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
end;

procedure TCustCtnHecSigShape.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCtnHECSigShape.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECSigShape.GettableName : String;
begin
  Result := 'HECSIGSHAPES';
end;

function TCtnHecSigShape.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecSigShape;
end;

function TMasterCtnHECSigShape.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TMasterCtnHECSigShape.GettableName : String;
begin
  Result := 'HECSIGSHAPE';
end;

{$ifdef AppliHector}
procedure TCustCtnHecSigShape.CreateGISDatasetFieldDefs(ADataset: TDataset; NewShapeList: TSVOShapeList; AddSpecialsFields : boolean);
var
  f : Integer;
  AField, DataFields : AnsiString;
  aFieldType : TFieldType;
  aFieldSize : integer;

begin
  ADataset.Active := false;
  ADataset.FieldDefs.Clear;
  if AddSpecialsFields then
     ADataset.fieldDefs.Add('GIS_LAYER_ID',ftinteger);

  for f := 0 to NewShapeList.DataFields.Count - 1 do
  begin
    AField := NewShapeList.DataFields.FieldNames[f];
    aFieldSize := 0;
    case NewShapeList.DataFields[f].FieldType of
      ctString :
        begin
          AFieldType := ftString;
          aFieldSize := NewShapeList.DataFields[f].Size;
        end;
      ctWord, ctInteger, ctSmallInt : AFieldType := ftInteger;
      ctFloat, ctBCD : AFieldType := ftFloat;
      ctDate : AFieldType := ftDate;
      ctTime : AFieldType := ftTime;
      ctDateTime : AFieldType := ftDateTime;
    end;
   ADataset.fieldDefs.Add(AField,aFieldType,aFieldSize);
  end;
  // Add an extra field that will hold the shape information
  if AddSpecialsFields then
     ADataset.fieldDefs.Add('SVO$SHAPE_BLOB',ftblob);
  if ADataset is TkbmMemTable then
     with ADataset as TkbmMemTable do
     begin
       indexdefs.Clear;
       if indexdefs.IndexOf('idx_GIS_LAYER_ID') = -1 then
          indexdefs.Add('idx_GIS_LAYER_ID','GIS_LAYER_ID',[ixUnique]);
       SortFields := 'GIS_LAYER_ID';
     end;
end;

procedure TMasterCtnHecSigShape.BuildGisObject (AShapeInfo :TGenericCtnObject; AShapeList : TSVOShapeList);
var
  o : TCustCtnHecSigShape;
  TableTmp : TDataset;

begin
  o := Ctnlist.Locate('idobj',VarArrayOf([AShapeList.Tag])) as TCustCtnHecSigShape;
  if o <> nil then
     begin
       if not o.LoadGISObject(AShapeinfo) then
          begin
            TableTmp := TDataset.Create(self);
            try
              o.CreateGISDatasetFieldDefs(TableTmp,AShapeList,false);
              AShapeInfo.BuildFromDataset (TableTmp);
            finally
              TableTmp.Free;
            end;
          end;
     end;
end;

procedure TMasterCtnHecSigShape.StoreFromGIS (aShapeReader : TSVOGISReadWrite; SigObject : TGenericCtnObject);
var
  i,j,k : integer;
  obj : TCustCtnHecSigShape;
  AShapeList : TSVOShapeList;
  o : TCustomCtnObject;
  aFieldName : AnsiString;
  aStream : TStringStream;
  aBlobStr : AnsiString;
  TableTmp : TkbmMemTable;
  IndexChanged : boolean;

begin
  Screen.Cursor := crHourGlass;
  try
    with aShapeReader do
    begin
      for i := 0 to ImageCanvas.ShapeLists.Count -1 do
      begin
        AShapeList := ImageCanvas.ShapeLists[i];
        FileType := sftArcView;
        ShapeList := AShapeList;
        o := self.ctnlist.Locate('idobj',VarArrayOf([aShapelist.Tag]));
        if o <> nil then
           begin
             obj := o as TCustCtnHecSigShape;
             indexChanged := (obj.IdOrdre <> ImageCanvas.Legend.IndexOfShapeList(AShapeList));
           end;
        if IndexChanged or (o=nil) or (shapelist.Modified) or (ShapeList.DataSet.Modified) then
           begin
             ImportFileName := AShapeList.Source;
             ExportFileName := AShapeList.DisplayName;
             if o = nil then
                begin
                  obj := self.lCreateAndAddCtnObject as TCustCtnHecSigShape;
                  obj.DateCreation := now;
                end;
             obj.GisLayerType := ord(Shapelist.ShapeType);
             obj.Description := AShapeList.DisplayName;
             obj.ShapeStyle.Position := 0;
             obj.ShapeData.Position := 0;
             obj.ShapeDataDesc.Position := 0;
             obj.ShapeCount := ShapeList.Count;
             obj.IdOrdre := i;
             obj.IdOrdre := ImageCanvas.Legend.IndexOfShapeList(AShapeList);
             Obj.ShapeStyle.Memory.WriteComponent (ShapeList.GraphicStyles);
             aShapeReader.DataSet.Active := true;
             aShapeReader.SaveShapeToStream(obj.Shape.memory,obj.ShapeIndex.Memory);
             obj.StoreGisObject(sigObject);

             obj.StoreGISData (ShapeList);
             AShapeList.Modified := false;
           end;
      end;
    end;
  finally
    Screen.Cursor := crDefault;
  end;
end;

procedure TMasterCtnHecSigShape.SuppressShapeList (AShapeList : TSVOShapeList);
var
  obj : TCustCtnHecSigShape;

begin
  obj := self.ctnlist.Locate('idobj',VarArrayOf([aShapelist.Tag])) as TCustCtnHecSigShape;
  ctnList.Suppress(obj);
end;

procedure TMasterCtnHecSigShape.loadToGIS (aShapeReader : TSVOGISReadWrite; SigObject : TGenericCtnObject);
var
  i,j : integer;
  obj : TCustCtnHecSigShape;
  NewShapeList : TSVOShapeList;
  AGraphicStyles : TGraphicStyles;

begin
  Screen.Cursor := crHourGlass;
  try
    for i := 0 to self.CountElement - 1 do
    begin
      obj := ObjectItems[i] as TCustCtnHecSigShape;
      with aShapeReader do
      begin
        obj.Shape.Position := 0;
        obj.ShapeIndex.Position := 0;
        obj.ShapeStyle.Position := 0;
        obj.ShapeData.Position := 0;
        obj.ShapeDataDesc.Position := 0;
        NewShapeList := TSVOShapeList.Create;
        AShapeReader.ShapeList := NewShapeList;

        try
          NewShapeList.Tag := obj.IdObj;
          NewShapeList.DisplayName := obj.Description;
          ImportFileName := obj.Description;
          NewShapeList.FileType := filetype;

          AGraphicStyles := TGraphicStyles.Create;
          try
            Obj.ShapeStyle.Memory.ReadComponent (AGraphicStyles);
            NewShapeList.GraphicStyles.Assign (AGraphicStyles);
          finally
            AGraphicStyles.Free;
          end;

          aShapeReader.DataSet.Active := false;
          obj.LoadGisObject(sigObject);
          aShapeReader.DataSet.Active := true;

          ReadGisStream(obj.Shape.Memory,obj.ShapeIndex.Memory);
          if (newShapeList.Count > obj.ShapeCount) and (obj.ShapeCount <> -1) then
             while (newShapeList.count > obj.shapeCount) do
               newShapeList.Delete(newShapeList.count-1);

          NewShapeList.DefaultGraphicStyles;
          aShapeReader.DataSet.Active := false;
        except
        end;
      end;

      obj.loadGISData (NewShapeList);

      NewShapeList.Modified := false;
    end;
//!!!    AShapeReader.Active := false;
  finally
    Screen.Cursor := crDefault;
  end;
end;

function TCustCtnHecSigShape.loadGISObject (SigObject : TGenericCtnObject) : boolean;
var
  sigTmp : TGenericCtnObject;

begin
  Result := false;
  ShapeDataDesc.Position := 0;
  if ShapeDatadesc.size = 0 then exit;
  sigTmp := TGenericCtnObject.Create(self);
  try
    ShapeDataDesc.Memory.ReadComponent(SigTmp);
    sigObject.DesignAttributes.Assign(sigTmp.DesignAttributes);
  finally
    sigTmp.Free;
  end;                                    
  Result := true;
end;

procedure TCustCtnHecSigShape.StoreGISObject (SigObject : TGenericCtnObject);
var
  sigTmp : TGenericCtnObject;

begin
  ShapeDataDesc.Position := 0;
  ShapeDataDesc.Memory.WriteComponent(sigObject);
end;

function TCustCtnHecSigShape.loadGISDataset (SigDataset : TDataset) : boolean;
var
  TableTmp : TkbmMemTable;
  TmpDefaultFormat : TkbmBinaryStreamFormat;

begin
  if not (sigDataset is TkbmMemTable) then exit;
  if ShapeData.Size <> 0 then
     begin
       TableTmp := sigDataset as TkbmMemTable;
       TmpDefaultFormat := TkbmBinaryStreamFormat.Create (TableTmp);
       try
         TableTmp.DefaultFormat := TmpDefaultFormat;
         ShapeData.Position := 0;
         TableTmp.LoadFromStream(ShapeData.Memory);
       finally
         TableTmp.DefaultFormat := nil;
         TmpDefaultFormat.free;
       end;
     end;
end;

procedure TCustCtnHecSigShape.StoreGISDataset (SigDataset : TDataset);
var
  TableTmp : TkbmMemTable;
  TmpDefaultFormat : TkbmBinaryStreamFormat;

begin
  if not (sigDataset is TkbmMemTable) then exit;
  TableTmp := sigDataset as TkbmMemTable;
  TmpDefaultFormat := TkbmBinaryStreamFormat.Create (TableTmp);
  try
    TableTmp.DefaultFormat := TmpDefaultFormat;
    ShapeData.Position := 0;
    TableTmp.SaveToStream(ShapeData.Memory);
   finally
     TableTmp.DefaultFormat := nil;
     TmpDefaultFormat.free;
   end;
end;

function TCustCtnHecSigShape.loadGISData (AShapeList : TSVOShapeList) : boolean;
var
  i,j : integer;
  newShape: TSVOShapeObject;
  TableTmp : TkbmMemTable;

  procedure AddShapeTableData(ADataSet: TDataSet; AShape: TSVOShapeObject);
  var
    k : Integer;
    afieldname : AnsiString;

  begin
    for k := 0 to ADataSet.Fields.Count - 1 do
    begin
      aFieldname := ADataSet.Fields[k].FieldName;
(*
      if AShape.DataOwner.DataFields.FieldNames.IndexOf(AFieldName) >= 0 then
        AShape.DataOwner.DataFields.FieldByName(AFieldName).Value := ADataSet.Fields[i].AsVariant;
*)
      if AShape.FieldByName(AFieldName) <> nil then
        AShape.FieldByName(AFieldName).Value := ADataSet.Fields[k].AsVariant;
    end;
  end;

begin
  if ShapeData.Size <> 0 then
     begin
       tableTmp := TkbmMemTable.Create(self);
       try
         tableTmp.DefaultFormat := TkbmBinaryStreamFormat.Create (tableTmp);
         TableTmp.LoadFromStream(ShapeData.Memory);
         j := 0;
         TableTmp.active := true;
         tableTmp.First;
         while (not TableTmp.EOF) and (j<AShapeList.Count) do
         begin
           newShape := AShapeList.Items[j];
           AddShapeTableData(TableTmp, newShape);
           TableTmp.Next;
           inc (j);
         end;
       finally
         TableTmp.free;
       end;
     end;
end;

procedure TCustCtnHecSigShape.StoreGISData (AShapeList : TSVOShapeList);
var
  TableTmp : TkbmMemTable;
  j,k : integer;
  AFieldName : AnsiString;
  aBlobStr : AnsiString;
  AStream : TStringStream;

begin
  tableTmp := TkbmMemTable.Create(self);
  try
    tableTmp.DefaultFormat := TkbmBinaryStreamFormat.Create (tableTmp);
    CreateGISDatasetFieldDefs(TableTmp,AShapeList,true);
    AShapeList.Records.First;
    TableTmp.Active := true;
    for j := 0 to AShapeList.Count - 1 do
    begin
      TableTmp.append;
      TableTmp.fieldbyname('GIS_LAYER_ID').AsInteger := j + 1;
      for k := 0 to AShapeList.DataFields.Count - 1 do
      begin
        AFieldName := AShapeList.DataFields.FieldNames[k];
        TableTmp.fieldbyname(AFieldName).AsVariant := AShapeList.DataFields.FieldByName(AFieldName).Value;
      end;
      aBlobStr := 'shapelist';
      AStream := TStringStream.Create(ABlobStr);
      try
        aStream.Position := 0;
        if AShapeList.Items[j] <> nil then
           begin
             AShapeList.Items[j].SaveToStream(AStream);
             TableTmp.fieldbyname('SVO$SHAPE_BLOB').AsString := AStream.DataString;
           end;
      finally
        AStream.Free;
      end;
      TableTmp.Post;
      AShapeList.Records.Next;
    end;
    TableTmp.SaveToStream(ShapeData.Memory);
    TableTmp.Active := false;
  finally
    TableTmp.Free;
  end;
  Modified := true;
end;

{$endif}

function KeyInt(const SourceStr : AnsiString): Integer;
var
  i, x: Integer;
begin
  Result := 0;
  for i := 1 to Length(SourceStr) do
  begin
    Result := (Result shl 4) + Ord(SourceStr[i]);
    x := Result and 2013265920;
    if (x <> 0) then
      Result := Result xor (x shr 24);
    Result := Result and (not x);
  end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHecSigShape,TMasterCtnHECSigShape]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHecSigShape,TCtnHecSigShape,TMasterCtnHECSigShape]);
  except
  end;
end.
