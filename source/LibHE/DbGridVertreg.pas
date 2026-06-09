unit DbGridVertreg;

interface

uses
   Windows,Classes;

procedure Register;


implementation

uses
   DSgnIntf,
    DB,DbGridsVert;


type
  TCtnDatafieldProperty = class(TStringProperty)
  public
    function GetAttributes: TPropertyAttributes; override;
    procedure GetValues(Proc: TGetStrProc); override;
  end;


function TCtnDatafieldProperty.GetAttributes: TPropertyAttributes;
begin
  Result := [paValueList,paSortList];
end;

procedure TCtnDatafieldProperty.GetValues(Proc: TGetStrProc);
var
  I: Integer;
  c : TPersistent;
  L : TStringList;

begin
  L := TStringList.Create;
  try
    C := GetComponent (0);
    if C is TColumn then
       with TColumn (C) do
       begin
         if Assigned (Field) then
            if Assigned (Field.Dataset) then
               begin
                 Field.Dataset.GetFieldNames (L);
                 for I := 0 to L.Count - 1 do
                   Proc(L[i]);
               end;
       end;
  finally
    L.Free;
  end;
end;

procedure Register;
begin
  RegisterComponents('ContrôleHE', [TDBGridVert]);
  RegisterPropertyEditor(TypeInfo(string),TColumn,
                         'FieldName',TCtnDatafieldProperty);
end;


end.
