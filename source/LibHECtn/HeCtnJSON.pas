{   PROJET : Objets containers
    unité HeCtnJSON.pas
    Mise à jour le 15/08/2010
    Copyright (c) 85,2015 Hervé Escriou,  Ver 6.0   }
unit HeCtnJSON;

interface

uses
  Classes,
  HeCtnModel,
{$ifndef Android}
  HeCtnSession,
{$else}
  Android.CtnSysTools,
{$endif}
  HeCtn;

  function ConvertToJSON (aObject : TCustomCtnObject) : string;
  function ConvertFromJSON (aOwner : TComponent; aObject : TCustomCtnObject; aCtnSession : TCtnSession; aJSON : string) : TCustomCtnObject; overload;
  function ConvertFromJSON (aOwner : TComponent; aCtnSession : TCtnSession; aJSON : string) : TCustomCtnObject; overload;

implementation

uses
  Data.DBXJSON,
{$if compilerversion>30}
  json ,
  System.NetEncoding,
{$ifend}
  Soap.EncdDecd,
  ctnConsts,
{$ifndef Android}
//  jsonparser,
  SynMongoDB,
  SynCommons,
  jclMime,
  CtnSysTools,
{$else}
{$endif}
  SysUtils;

(*

Builder := TJSONObjectBuilder.Create(Writer);
  Builder
    .BeginObject
      .BeginArray('colors')
        .BeginObject
          .Add('name', 'red')
          .Add('hex', '#f00')
        .EndObject
    .EndArray
  .EndObject;

{
   "colors":[
      {
         "name":"red",
         "hex":"#f00"
      }
   ]
}

 JSONValue := TJSONObject.ParseJSONValue('{"colors":[{"name":"red", "hex":"#f00"}]}');

Memo1.Lines.Add('READER:');
if JSONValue is TJSONArray then
  //...
else if JSONVAlue is TJSONObject then
  Memo1.Lines.Add('colors');
  Memo1.Lines.Add('name: '+ JSONValue.GetValue<string>('colors[0].name'));
  Memo1.Lines.Add('hex: '+ JSONValue.GetValue<string>('colors[0].hex'));
*)
(*
function BitmapToBase64(Bitmap: Tbitmap): string;
var
  BS: TBitmapSurface;
  AStream: TMemoryStream;
begin
  BS := TBitmapSurface.Create;
  BS.Assign(Bitmap);
  BS.SetSize(300, 200);
  AStream := TMemoryStream.Create;
  try
    TBitmapCodecManager.SaveToStream(AStream, BS, '.png');
    Result := TNetEncoding.Base64.EncodeBytesToString(AStream.Memory, AStream.Size);
  finally
    AStream.Free;
    BS.Free;
  end;
end;
*)
(*
function TBitmapHelper.AsJSONArray: TJSONArray;
var
  St: TBytesStream;
  Bts: TArray<byte>;
  I: Integer;
begin
  St := TBytesStream.Create;
  try
    SaveToStream(St);
    Bts := St.Bytes;
    Result := TJSONArray.Create;
    for I := Low(Bts) to High(Bts) do
      Result.Add(Bts[I]);
  finally
    St.Free;
    Finalize(Bts);
  end;
end;

procedure TBitmapHelper.LoadFromJSONArray(const JSONArray: TJSONArray);
var
  Ms: TBytesStream;
  Bts: TArray<byte>;
  I: Integer;
begin
  Ms := TBytesStream.Create;
  try
    SetLength(Bts, JSONArray.EstimatedByteSize);
    // I := JSONArray.ToBytes(Bts, 0);
    for I := 0 to JSONArray.Count - 1 do
       Bts[I] := JSONArray.Items[I].GetValue<byte>;
    Ms.WriteData(Bts, Length(Bts));
    Ms.Position := 0;
    LoadFromStream(Ms);
  finally
    Finalize(Bts);
    Ms.Free;
  end;
end;
*)

//SetPrecisionMode(pmDouble);

(*
var
 C : TRttiContext;
 O : TObject;
begin
  O := (C.FindType('UnitName.TClassName') as TRttiInstanceType).MetaClassType.Create;
  ...
 end;

Here is an example of passing a parameter, using the TRttiMethod.Invoke()

var
 C : TRttiContext;
 T : TRttiInstanceType;
 V : TValue;

begin
  T := (C.FindType('StdCtrls.TButton') as TRttiInstanceType);
  V := T.GetMethod('Create').Invoke(T.metaClassType,[self]);
  (V.AsObject as TWinControl).Parent := self;
end;
*)

procedure InternalConvertToJSON (aObject : TCustomCtnObject; aJSon,aKeyFields : TJsonObject);
var
  j2,j3,j4 : TJsonObject;
//  jk : TJsonObject;
  attr : TAttribute;
  i : integer;
  Obj : TCustomCtnObject;
  l : TStringList;

begin
  try
    j2 := TJSonObject.create;
    j2.AddPair (TJsonPair.Create ('ctnclassid',aObject.ctnClassID));
    j2.AddPair (TJsonPair.Create ('ctnclassname',aObject.Classname));
    j2.AddPair (TJsonPair.Create ('ctnobjectname',aObject.name));
    j2.AddPair (TJsonPair.Create ('createdataset',StrBoolean[aObject.createDataset]));
    j2.AddPair (TJsonPair.Create ('createctnlink',StrBoolean[aObject.createCtnLink]));
//    j2.AddPair (TJsonPair.Create ('createctnnodes',StrBoolean[aObject.CreateCtnNodes]));
    j2.AddPair (TJsonPair.Create ('ctnmasterfields',aObject.ctnMasterfields));
    j2.AddPair (TJsonPair.Create ('keyfieldcount',intToStr(aObject.keyfieldcount)));
    j2.AddPair (TJsonPair.Create ('linkfieldbyname',strBoolean[aObject.Linkfieldbyname]));
    j2.AddPair (TJsonPair.Create ('mergetomaster',strBoolean[aObject.MergeToMaster]));
    j2.AddPair (TJsonPair.Create ('lastmodified',DateTimeToStr(Now)));
    j2.AddPair (TJsonPair.Create (stmodified,strBoolean[aObject.Modified]));
    j2.AddPair (TJsonPair.Create ('one'+stmodified,strBoolean[aObject.OneModified]));

    j3 := TJsonObject.Create;
    j3.AddPair ('ctnobjectdesc',j2);

//    jk := TJSonObject.create;
    if (aKeyFields <> nil) then
    if aObject.LinkFieldbyName then
       begin
         l := TStringList.Create;
         try
           GetDelimitedText (L,aObject.CtnMasterFields);
           for i := 0 to l.Count-1 do
           begin
             attr := aObject.AttributeByName (l[i]);
             if attr <> nil then
                akeyFields.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),Attr.AsString));
           end;
         finally
           l.Free;
         end;
       end
      else
       for i := 0 to AObject.KeyFieldCount -1 do
       begin
         attr := aObject.Attributes[i];
         akeyFields.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),Attr.AsString));
       end;

    j2 := TJSonObject.create;
    for i := 0 to aObject.AttributesCount-1 do
    begin
      attr := aObject.Attributes[i];
      if Attr.isBlob then
//    Result := TNetEncoding.Base64.EncodeBytesToString(AStream.Memory, AStream.Size);
//         j2.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),EncodeString(Attr.AsString)))
{$ifndef android}
         j2.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),BinToBase64(Attr.AsString)))
{$else}
         j2.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),EncodeString(Attr.AsString)))
{$endif}
//Base64ToBin
//         j2.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),MimeEncodeString(Attr.AsString)))
//EncodeBase64 and DecodeBase64
       else
         j2.AddPair (TJsonPair.Create (lowercase(attr.FieldInfo.FieldName),Attr.AsString));
    end;
    j3.AddPair ('fieldvalues',j2);

    if aObject.CtnList <> nil then
       begin
         j4 := TJSonObject.create;
         j4.AddPair (TJsonPair.Create (lowercase('ctndetailscount'),intToStr(aObject.CountElement)));

         for i := 0 to aObject.CountElement -1 do
         begin
           obj := aObject.CtnList.ObjectItems[i];
           j2 := TJSonObject.create;
           InternalConvertToJSon(obj,j2,nil);
           j4.AddPair ('ctndetail_'+IntToStr(i),j2);
         end;
         j3.AddPair ('ctndetails',j4);
       end;

    if aObject.CtnObjectNodes <> nil then
       begin
         j4 := TJSonObject.create;
         j4.AddPair (TJsonPair.Create (lowercase('ctnnodescount'),intToStr(aObject.CtnObjectNodes.Count)));
         for i := 0 to aObject.CtnObjectNodes.Count -1 do
         begin
           obj := aObject.CtnObjectNodes[i];
//           j2 := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(Obj.AsJSON),0) as TJSONObject;
           j2 := TJSonObject.create;
           InternalConvertToJSon(obj,j2,nil);
           j4.AddPair ('ctnnode_'+IntToStr(i),j2);
         end;
         j3.AddPair ('ctnnodes',j4);
       end;

//    j2 := TJSonObject.Create;
//    j2.AddPair ('$oid',ObjectID);
//    ajSon.AddPair('_id',J2);
//    ajSon.AddPair ('keyfields',jk);
    ajSon.AddPair ('ctnobject',j3);

//    Result := ajSon.ToString;
  finally
  end;
end;

(*
procedure ParseJson;
var
  LJsonObj  : TJSONObject;
  LJPair    : TJSONPair;
  LProducts : TJSONValue;
  LProduct  : TJSONValue;
  LItem     : TJSONValue;
  LIndex    : Integer;
  LSize     : Integer;
begin
    LJsonObj    := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(StrJson),0) as TJSONObject;
  try
     LProducts:=LJsonObj.Get('products').JsonValue;
     LSize:=TJSONArray(LProducts).Size;
     for LIndex:=0 to LSize-1 do
     begin
      LProduct := TJSONArray(LProducts).Get(LIndex);
      LJPair   := TJSONPair(LProduct);
      Writeln(Format('Product Name %s',[LJPair.JsonString.Value]));
        for LItem in TJSONArray(LJPair.JsonValue) do
        begin
           if TJSONPair(LItem).JsonValue is TJSONFalse then
            Writeln(Format('  %s : %s',[TJSONPair(LItem).JsonString.Value, 'false']))
           else
           if TJSONPair(LItem).JsonValue is TJSONTrue then
            Writeln(Format('  %s : %s',[TJSONPair(LItem).JsonString.Value, 'true']))
           else
            Writeln(Format('  %s : %s',[TJSONPair(LItem).JsonString.Value, TJSONPair(LItem).JsonValue.Value]));
        end;
     end;
  finally
     LJsonObj.Free;
  end;
*)

function ConvertToJSON (aObject : TCustomCtnObject) : string;
var
  j,jk,j2 : TJsonObject;

begin
{$ifndef Android}
  jk := TJsonObject.Create;
  j := TJsonObject.Create;
  try
    j2 := TJSonObject.Create;
//    j2.AddPair ('$oid',ObjectID);
    j.AddPair('_id',J2);
    InternalConvertToJson (aObject, j,jk);

    j.AddPair ('keyfields',jk);
    Result := j.ToString;
  finally
   j.Free;
  end;
{$else}
  Result := '';
{$endif}
end;

{$ifndef Android}
(*
procedure JSONParserToken(ATokenKind: TJSONTokenKind; AContent: string);
begin
end;
*)
{$endif}

function CreateNewCtnObject (AOwner : TComponent; aClassname : string; ACtnSession : TCtnSession) : TCustomCtnObject;
var
  Reference : TCtnClass;
  ObjTmp : TCustomCtnObject;

begin
  Reference := TCtnClass(GetClass(aClassName));
  if Assigned(Reference) then
     ObjTmp := GetInstanceCtnObject (AOwner,Reference,false)
   else
     begin
       Result := nil;
       exit;
     end;
end;

function InternalConvertFromJSON (aOwner : TComponent; aObject : TCustomCtnObject; aCtnSession : TCtnSession; aJSON : string) : TCustomCtnObject;
var
  j,j3,jCtnObjectDesc,jFieldValues,jKeyValues,jctnNodes,jCtnDetails : TJSonObject;
  j2,j2Node,j2detail, jctnProp : TJsonPair;
  attr : TAttribute;
  i : integer;
  Obj : TCustomCtnObject;
{$ifndef Android}
//  JParser: TJSONParser;
{$endif}
  aClassname : string;
  nodesCount,detailsCount : integer;

begin
  result := nil;
  j := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(AJSON),0) as TJSONObject;
  try
    j2 := j.Get('ctnobject');
    j3 := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j2.jsonvalue.toString),0) as TJSONObject;
    jCtnObjectDesc := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j3.get('ctnobjectdesc').jsonvalue.tostring),0) as TJSONObject;
    jCtnProp := jCtnObjectDesc.Get('ctnclassname');
    aClassname := jCtnObjectDesc.Get('ctnclassname').JsonValue.Value;
    if aObject = nil then
       begin
         aObject := CreateNewCtnObject (AOwner, aClassname, ACtnSession);
         Result := aObject;
       end;
    if AnsiSameText (aObject.ClassName,aClassName) then
       begin
         aObject.Name := jCtnObjectDesc.Get('ctnobjectname').JsonValue.Value;
       end;
    aObject.CtnMasterFields := jCtnObjectDesc.Get('ctnmasterfields').JsonValue.Value;
    aObject.KeyFieldCount := StrToInt(jCtnObjectDesc.Get('keyfieldcount').JsonValue.Value);
    aObject.linkfieldbyname := StrToBoolean(jCtnObjectDesc.Get('keyfieldcount').JsonValue.Value);
    aObject.MergeToMaster := StrToBoolean(jCtnObjectDesc.Get('keyfieldcount').JsonValue.Value);

    jFieldValues := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j3.get('fieldvalues').jsonvalue.tostring),0) as TJSONObject;
    jFieldValues.get('identobj').jsonvalue.tostring;

    if j3.get('keyvalues') <> nil then
       jKeyValues := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j3.get('keyvalues').jsonvalue.tostring),0) as TJSONObject;

    if j3.get('ctnnodes') <> nil then
       begin
         jCtnNodes := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j3.get('ctnnodes').jsonvalue.tostring),0) as TJSONObject;
         nodesCount :=  StrToInt(jCtnNodes.Get('ctnnodescount').JsonValue.Value);
         //ctnobject Node j2node.jsonValue.ToString appel recursif
         for i := 0 to nodesCount -1 do
         begin
           j2node := (TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(jCtnNodes.get('ctnnode_'+IntToStr(i)).jsonvalue.tostring),0) as TJSONObject).Get('ctnobject');
           Result := InternalConvertFromJSON (aOwner,aObject, aCtnSession,j2node.jsonValue.ToString);
           aObject.InsertNode(Result);
         end;
       end;

    if j3.get('ctndetails') <> nil then
       begin
         jCtnDetails := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j3.get('ctndetails').jsonvalue.tostring),0) as TJSONObject;
         detailsCount :=  StrToInt(jCtnNodes.Get('ctndetailscount').JsonValue.Value);
         if aObject.Ctnlist = nil then
            begin
              aObject.CtnList := TCtnObjectList.Create (aObject);

            end;
         for i := 0 to detailsCount -1 do
         begin
           j2Detail := (TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(jCtnDetails.get('ctndetail_0').jsonvalue.tostring),0) as TJSONObject).Get('ctnobject');
           Result := InternalConvertFromJSON (aOwner,aObject, aCtnSession,j2node.jsonValue.ToString);
           aObject.CtnList.CreateAndAddCtnObject (Result);
         end;
       end;


  finally
    j.free;
  end;
end;

function ConvertFromJSON (aOwner : TComponent; aCtnSession : TCtnSession; aJSON : string) : TCustomCtnObject;
begin
  result := nil;
end;

function ConvertFromJSON (aOwner : TComponent; aObject : TCustomCtnObject; aCtnSession : TCtnSession; aJSON : string) : TCustomCtnObject;
var
  j,jCtnObjectDesc : TJSonObject;
  j2,jctnclassname,jk : TJsonPair;
  attr : TAttribute;
  i : integer;
  Obj : TCustomCtnObject;
{$ifndef Android}
//  JParser: TJSONParser;
{$endif}
  aClassname : string;

begin
  result := nil;
(*
  JParser:= TJSONParser.Create(nil);
  try
    JPArser.JsonText := AJSON;
    JParser.OnToken := JSONParserToken;

  finally
    jPArser.Free;
  end;
*)


  j := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(AJSON),0) as TJSONObject;
  try
    j2 := j.Get('ctnobject');
    jCtnObjectDesc := TJSONObject.ParseJSONValue(TEncoding.ASCII.GetBytes(j2.Value),0) as TJSonObject;
    jCtnClassname := jCtnObjectDesc.Get('ctnclassname');
    if AnsiSameText (aObject.ClassName,jCtnClassname.JsonValue.Value) then
       begin

       end;
 //   obj := TCustomCtnObject.CreateClasse (aOwner,aClassname,aCreateDataset);
(*
roducts   := jPair.Get('products');
purse      := products.GetJsonValue().Get('Purse');
purseManuf := purse.GetJsonValue().Get('manufacturer');
products   := jPair.Get('products');
for prodPair in products.GetEnumerator() do
begin
    prodName := prodPair.GetJsonString();
    prodObj  := prodPair.GetJsonValue();
    ...
*)
  finally
    j.free;
  end;
end;

end.
