unit ObjectListFactory;

interface

uses
  System.SysUtils, System.Generics.Collections, System.Classes;

type
  TObjectListFactory = reference to function: TObject;

  TObjectListFactoryRegistry = class
  private
    class var Factories: TDictionary<string, TObjectListFactory>;
  public
    class constructor Create;
    class destructor Destroy;

    class procedure RegisterFactory(const ClassName: string; Factory: TObjectListFactory);
    class function CreateInstance(const ClassName: string): TObject;
  end;

(*
procedure RegisterObjectLists;
begin
TObjectListFactoryRegistry.RegisterFactory('TMyItemList',
    function: TObject
    begin
      Result := TMyItemList.Create(True);
    end);
end;

procedure TestDynamicFactory;
var
  Obj: TObject;
  List: TMyItemList;
begin
  Obj := TObjectListFactoryRegistry.CreateInstance('TMyItemList');
  try
    List := TMyItemList(Obj);
    List.Add(TMyItem.Create);
    List[0].Name := 'Test Name';
    Writeln('Name: ', List[0].Name);
  finally
    Obj.Free;
  end;
end;
*)

implementation

{ TObjectListFactoryRegistry }

class constructor TObjectListFactoryRegistry.Create;
begin
  Factories := TDictionary<string, TObjectListFactory>.Create;
end;

class destructor TObjectListFactoryRegistry.Destroy;
begin
  Factories.Free;
end;

class procedure TObjectListFactoryRegistry.RegisterFactory(const ClassName: string; Factory: TObjectListFactory);
begin
  Factories.AddOrSetValue(ClassName, Factory);
end;

class function TObjectListFactoryRegistry.CreateInstance(const ClassName: string): TObject;
var
  Factory: TObjectListFactory;

begin
  result := nil;
  if Factories.TryGetValue(ClassName, Factory) then
     Result := Factory();
end;

end.

