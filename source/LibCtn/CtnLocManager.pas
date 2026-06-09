{ 16/06/2012 16:15:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/06/2012 14:22:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/05/2012 23:40:42 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 23/05/2012 23:27:11 (GMT+2:00) > [escriou2] checked in   }
unit CtnLocManager;

interface

uses
  Classes,HeCtn,CtnHecLoc50Lib;

type
  TCtnLocmanager= class;
  TCtnLocObject = class(TCollectionItem)
  private
    FCtnObject : TCustomCtnObject;
    fMasterLoc : TCustCtnHecLoc50;
    procedure setCtnObject(const Value: TCustomCtnObject);
    procedure setMasterLoc(const Value: TCustCtnHecLoc50);
  protected
    function GetDisplayName: String; override;
  published
    property CtnObject : TCustomCtnObject read fCtnObject write setCtnObject;
    property MasterLoc : TCustCtnHecLoc50 read fMasterLoc write setMasterLoc;
  end;

  TlistCtnObjects = class (TCollection)
  private
    FCtnLocmanager: TCtnLocmanager;
    function GetItem(Index: Integer): TCtnLocObject;
    procedure SetItem(Index: Integer; Value: TCtnLocObject);
    function GetCtnObject(Index: Integer): TCustomCtnObject;
  protected
    function GetOwner: TPersistent; override;
  public
    constructor Create(CtnLocManager: TCtnLocmanager);
    function Add: TCtnLocObject;
    property Items[Index: Integer]: TCtnLocObject read GetItem write SetItem; default;
    property CtnLocmanager: TCtnLocmanager read FCtnLocmanager write FCtnLocmanager;
  end;

  TCtnLocmanager = class(TComponent)
  private
    { Déclarations privées }
    FlistCtnObjects : TlistCtnObjects;
    procedure setlistCtnObjects(const Value: TlistCtnObjects);
  public
    Constructor create(AOwner:TComponent);Override;
    Destructor destroy;Override;
    procedure doStoreLoc;
  protected
    procedure Notification(AComponent: TComponent; Operation: TOperation); override;
  published
    Property CtnLocObjects : TlistCtnObjects Read FlistCtnObjects Write setlistCtnObjects;
  end;

implementation

uses
  Informations,sysUtils;

{ TCtnLocObject }

procedure TCtnLocObject.setCtnObject(const Value: TCustomCtnObject);
begin
  fCtnObject := Value;
end;

procedure TCtnLocObject.setMasterLoc(const Value: TCustCtnHecLoc50);
begin
  fMasterLoc := Value;
end;

function TCtnLocObject.GetDisplayName: String;
begin
  if Assigned (CtnObject) then
     Result := CtnObject.Name;
  if Result = '' then Result := inherited GetDisplayName;
end;

{ TCtnLocmanager }

constructor TCtnLocmanager.create(AOwner: TComponent);
begin
  inherited;
  FlistCtnObjects := TlistCtnObjects.Create (self);
end;

destructor TCtnLocmanager.destroy;
begin
  FlistCtnObjects.free;
  inherited;
end;

procedure TCtnLocmanager.doStoreLoc;
var
  i : integer;
  f : TCtnLocObject;
  loc : TCtnHecLoc50;
  dater : TDateTime;
  attr : TAttribute;

begin
  if FListCtnObjects.Count= 0 then exit;
  loc := TCtnHecLoc50.Create (self);
  try
    f := FListCtnObjects.Items [0];
    if f.CtnObject <> nil then
       loc.CtnSession := f.CtnObject.ctnSession;
    loc.CreateDataset := true;
    for i := 0 to FListCtnObjects.Count-1 do
    begin
      f := FListCtnObjects.Items [i];
      if f= nil then continue;
      if (f.CtnObject = nil) or (f.masterloc = nil) then continue;

      loc.IdentObj := f.CtnObject.AttributeByName('identobj').AsString;
      loc.IdInformation := GetIdInformationFromCtnClass (TCtnClass(getClass (f.CtnObject.classname)));
      loc.IdObjLoc := f.CtnObject.AttributeByName('idobjloc').AsInteger;
      loc.Load;
      Attr := f.CtnObject.AttributeByName('daterealisation');
      if attr <> nil then
         DateR := Attr.AsDateTime
       else
         DateR := now();

      loc.IdentObj := f.CtnObject.AttributeByName('identobj').AsString;
      loc.IdInformation := GetIdInformationFromCtnClass (TCtnClass(getClass (f.classname)));
      loc.IdObjLoc := f.CtnObject.AttributeByName('idobjloc').AsInteger;

      Loc.Proprietaire := f.MasterLoc.Proprietaire;
      Loc.Description := f.MasterLoc.Description;
      Loc.IdProprietaire := f.MasterLoc.IdProprietaire;
      Loc.IdAuteur := f.MasterLoc.IdAuteur;
      Loc.IdTypeAcces := f.MasterLoc.IdTypeAcces;

      Loc.DateModification := now();
      Loc.DateRealisation := DateR;

      LOC.Store;

    end;
  finally
    loc.CtnSession := nil;
    loc.Free;
  end;
end;

procedure TCtnLocmanager.Notification(AComponent: TComponent;  Operation: TOperation);
var
  i : integer;
  f : TCustomCtnObject;

begin
  inherited;
  if Operation = opRemove then
     begin
       for i := 0 to FListCtnObjects.Count-1 do
        if FListCtnObjects.Items [i].CtnObject = AComponent then
           begin
             FListCtnObjects.Items [i].CtnObject := nil;
             Break;
           end;
     end
   else
  if Operation = opInsert then
     begin
(*
       if (csDesigning in componentState) and
          ((aComponent is TDBControlGridVert) or (aComponent is TDBControlGrid)) then
          begin
            f := Panels.add;
            f.Control := aComponent as TControl;
            f.AutoColor := true;
          end;
*)
     end;

end;

procedure TCtnLocmanager.setlistCtnObjects(const Value: TlistCtnObjects);
begin
  FlistCtnObjects := Value;
end;

{ TlistCtnObjects }

function TlistCtnObjects.Add: TCtnLocObject;
begin
  Result := TCtnLocObject(inherited Add);
end;

constructor TlistCtnObjects.Create(CtnLocManager: TCtnLocmanager);
begin
  inherited Create(TCtnLocObject);
  FCtnLocManager := CtnLocManager;
end;

function TlistCtnObjects.GetCtnObject(Index: Integer): TCustomCtnObject;
var
  o : TCollectionItem;

begin
  o := inherited GetItem(Index);
  if o <> nil then
     Result := TCtnLocObject(o).CtnObject
   else
     Result := nil;
end;

function TlistCtnObjects.GetItem(Index: Integer): TCtnLocObject;
var
  o : TCollectionItem;

begin
  o := inherited GetItem(Index);
  if o <> nil then
     Result := TCtnLocObject(o)
   else
     Result := nil;
end;

function TlistCtnObjects.GetOwner: TPersistent;
begin
  Result := FCtnLocmanager;
end;

procedure TlistCtnObjects.SetItem(Index: Integer; Value: TCtnLocObject);
begin
  inherited SetItem(Index, Value);
end;

end.
