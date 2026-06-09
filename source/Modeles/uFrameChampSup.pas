unit uFrameChampSup;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms, 
  Dialogs, ExtCtrls, JPSplitr, StdCtrls, DB, HeCtn, Grids, dbgridsVert,
  dbGridVertPlus,HeGenericCtnObject;

type
  TframeChampSup = class(TFrame)
    gr: TDBControlGridVert;
    DBFieldDesc: TDBCtnFieldDesc;
    setDBFieldDesc: TCtnDataSet;
    ds: TDataSource;
    lbDescField: TListBox;
    JPSplitter1: TJPSplitter;
    procedure lbDescFieldClick(Sender: TObject);
  private
    { Déclarations privées }
    fOldItemIndex : integer;
    fCtnObject : TCustomCtnObject;
    fDesignAttributes : TAttributesCollection;
    function GetCtnObject: TCustomCtnObject;
    procedure setCtnObject(const Value: TCustomCtnObject);
    procedure ResetAttributeList;
  public
    { Déclarations publiques }
    constructor Create (aOwner : TComponent); override;
    destructor Destroy; override;
    property CtnObject : TCustomCtnObject read GetCtnObject write setCtnObject;
    procedure AddAttribute;
  end;

implementation

{$R *.dfm}

{ TframeChampSup }

constructor TframeChampSup.Create (aOwner : TComponent);
begin
  inherited Create (aOwner);
  fOldItemIndex := -1;
end;

destructor TframeChampSup.Destroy;
begin
  if fDesignAttributes <> nil then
     fDesignAttributes.Free;
  inherited destroy;
end;  

function TframeChampSup.GetCtnObject: TCustomCtnObject;
begin
  Result := fctnObject;
end;

procedure TframeChampSup.setCtnObject(const Value: TCustomCtnObject);
begin
  if fCtnObject = value then exit;
  fCtnObject := value;
  if fDesignAttributes <> nil then
     fDesignAttributes.Free;
  if fCtnObject <> nil then
     fDesignAttributes := TAttributesCollection.Create(fCtnObject)
   else
     fDesignAttributes := nil;
  ResetAttributeList;
  lbDescField.itemIndex := 0;
  lbDescFieldClick(lbDescField);
end;

procedure TframeChampSup.ResetAttributeList;
var
  i : integer;
  Attr : TAttribute;
  Attri : TAttributeItem;

begin
  lbDescField.Items.Clear;
  if fCtnObject = nil then exit;
  fDesignAttributes.Clear;
  for i := 0 to fctnObject.AttributesCount -1 do
  begin
    attr := fCtnObject.AttributeByIndex(i);
    if Attr is TattributeEx then
       begin
         attrI := TAttributeItem.CreateAndSearch (fDesignAttributes,Attr.FieldInfo.FieldName);
         attrI.Collection := fDesignAttributes;
         attrI.CopyContentFrom (attr);
         lbDescField.Items.AddObject(Attri.DisplayName,attrI);
//         lbDescField.Items.AddObject(Attr.FieldInfo.DisplayLabel,attr);
       end;
  end;
end;

procedure TframeChampSup.AddAttribute;
var
  Attri : TAttributeItem;

begin
  attrI := fDesignAttributes.Add as TAttributeItem;
  lbDescField.Items.AddObject(Attri.DisplayName,attrI);
end;

procedure TframeChampSup.lbDescFieldClick(Sender: TObject);
var
  Attr : TAttributeItem;
  fieldDesc : TCtnFieldDesc;

begin
  if (fOldItemIndex > -1) and (foldItemIndex< lbDescField.Count-1) and (setdbFieldDesc.Modified) then
     begin
       Attr := lbDescField.Items.objects[fOlditemindex] as TAttributeItem;
       Attr.CtnFieldDesc.copyContentFrom (DBFieldDesc);
     end;
  foldItemIndex := lbDescField.ItemIndex;
  Attr := lbDescField.Items.objects[lbDescField.itemindex] as TAttributeItem;
  Attr.CtnFieldDesc.copyContentTo (DBFieldDesc);
  setDBFieldDesc.Refresh;
end;

end.
