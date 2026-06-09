{ 26/01/2017 21:39:11 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.0.109)  }
{ 22/05/2011 19:27:24 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 12/01/2011 23:15:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:25:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:07:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 02/05/2003 18:23:18 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 18/12/2001 16:31:15 (GMT+1:00) > [sysdba on DELLXPS450_HE] checked in   }
{ 18/12/2001 16:30:51 (GMT+1:00) > [sysdba on DELLXPS450_HE] checked out / }
{   PROJET : Objets de gestion de collections
    unité Collection.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit Collection;

interface
{$ifdef CLR}
{$unsafecode on}
{$endif}
uses
  SysUtils,Classes,iniFiles;

type
  FFirstThat = function (Item: TObject) : boolean of object;

type
  TObjectList = class (TList)
  private
    FDestroy : Boolean;
  protected
    procedure InternalFreeObject(Item: tObject); virtual;
  public
    constructor Create;
    destructor Destroy; override;
    function SwapObjects(idx1,idx2:Integer) : boolean;
    function MoveObjects(srcIdx1,tgtIdx2:Integer) : boolean;
    {Intervertit des objets dans une liste}
    function Decale(IdxDepart,nombre:Integer) : Boolean;
    { Un objet se décale de "nombre" crans dans une liste }
     function synchroniseListes(avant,apres:Array of integer) : boolean;
    Procedure FreeAll;
    Procedure FreeAt(Index:integer);
    Procedure FreeObject(Item: tObject);
    procedure DeleteObject (item : tobject);
    procedure CopyTo (Cible : TObjectList);
    Property DestroyObjects:Boolean read FDestroy write FDestroy;
  end;

  (*
type
  TListSortCompare = function (Item1, Item2: Pointer): Integer;
  procedure Sort(Compare: TListSortCompare);
*)

type
  TObjectThreadList = class (TThreadList)
  private
    FDestroy : Boolean;
  protected
    Procedure InternalFreeObject(Item: tObject); virtual;
  public
    constructor Create;
    destructor Destroy; override;
    Procedure FreeAll;
    Procedure FreeAt(Index:integer);
    Procedure FreeObject(Item: tObject);
    procedure DeleteObject (item : tobject);
    Property DestroyObjects:Boolean read FDestroy write FDestroy;
    procedure MoveTo (value : TObject; var Cible : TObjectThreadList);
  end;

type
//  TObjectStringList = class(THashedStringList) //inifiles
  TObjectStringList = class (TStringList)
  private
    FDestroy : Boolean;
  protected
    Procedure InternalFreeObject(Item: tObject); virtual;
  public
    constructor Create(SetSorted : boolean; WithDuplicates:TDuplicates);
    destructor  Destroy; override;
    function Search (Key  : string; var Index : Integer) : Boolean; virtual;
    Procedure FreeAll;
    Procedure FreeAt(Index:integer);
    Procedure FreeObject(Item: tObject);
    procedure DeleteObject (item : tobject);
    procedure CopyTo (Cible : TObjectStringList);
    property Items[Index: integer]: tObject read GetObject write PutObject; default;
    Property DestroyObjects:Boolean read FDestroy write FDestroy;
  end;

(*
type
{ TFixCollection - fix TCollection.RemoveItem issue in Delphi 3,4,5 }
   TFixCollection = class(TCollection)
   public
   { Unfortunately Clear is not a virtual or dynamic procedure so we will have to reintroduce it }
      procedure Clear;
      destructor Destroy; override;
   end;
*)

{$OPTIMIZATION OFF}
//procedure ForEach(const A: array of Integer; Proc: Pointer); overload;
// Proc prototype:  procedure (I: Integer); far;
{$OPTIMIZATION ON}

{$OPTIMIZATION OFF}
//procedure ForEach(const A: array of TObject; Proc: Pointer); overload;
// Proc prototype:  procedure (I: Integer); far;
{$OPTIMIZATION ON}


implementation

{$ifndef Android}
uses
  Windows;
{$endif}

(*
procedure TForm1.FormCreate(Sender: TObject);
  procedure CaptionIt(Obj: TObject); far;
  begin
    Caption := Caption +' '+Obj.ClassName;
  end;
var
  A : array[1..2] of TObject;
begin
  A[1] := Self;
  A[2] := Application;
  Caption := '';
  ForEach(A,@CaptionIt);
end;
*)

{$OPTIMIZATION OFF}
(*
procedure ForEach(const A: array of Integer; Proc: Pointer); overload;
// Proc prototype:  procedure (I: Integer); far;
var Index: Integer;
    Value: Integer;
    CallerBP: Cardinal;
BEGIN
  asm
    mov   EAX,[ebp]
    mov   CallerBP,EAX
  end;
  for Index := Low(A) to High(A) do begin
    Value := A[Index];
    asm
      mov   EAX,Value
      push  CallerBP
      call  Proc
      pop   EAX
    end;
  end;
END;
*)
{$OPTIMIZATION ON}


{$OPTIMIZATION OFF}
(*
procedure ForEach(const A: array of TObject; Proc: Pointer); overload;
// Proc prototype:  procedure (I: Integer); far;
var Index: Integer;
    Value: TObject;
    CallerBP: Cardinal;
BEGIN
  asm
    mov   EAX,[ebp]
    mov   CallerBP,EAX
  end;
  for Index := Low(A) to High(A) do begin
    Value := A[Index];
    asm
      mov   EAX,Value
      push  CallerBP
      call  Proc
      pop   EAX
    end;
  end;
END;
*)
{$OPTIMIZATION ON}

constructor TObjectStringList.Create(SetSorted : boolean; WithDuplicates:TDuplicates);
begin
  inherited Create;
  Duplicates := WithDuplicates;
  Sorted := SetSorted;
  FDestroy:=True;
end;

destructor TObjectStringList.Destroy;
begin
 FreeAll;
 inherited Destroy;
end;

procedure TObjectStringList.FreeAll;
var
  i : Integer;
  t : TObject;

begin
  if FDestroy then
     for i := 0 to Count - 1 do
     begin
       T := Objects [i] as TObject;
       InternalFreeObject(T);
     end;
  Clear;
end; {FreeAll}

procedure TObjectStringList.CopyTo (Cible : TObjectStringList);
var
  I,J : Integer;
  T : TObject;
  S : string;
  Ignore : boolean;

begin
  Ignore := false;
  for I := 0 TO Count - 1 DO
  begin
    S := Strings[i];
    if (not Sorted) and (Duplicates = dupIgnore) then
       if Cible.Search (S,J) then
          Ignore := true
        else
          Ignore := false;
    if not Ignore then
       begin
         T :=  TObject (Objects [I]);
         Cible.AddObject(S,T);
       end;
  end;
end;

procedure TObjectStringList.FreeAt (Index : Integer);
var
  Item : TObject;

begin
  Item := TObject(Objects[Index]);
  Delete(Index);
  if fDestroy then
     InternalFreeObject(Item);
end; {FreeItem}

Procedure TObjectStringList.InternalFreeObject(Item: tObject);
begin
  FreeAndNil(Item);
end;

procedure TObjectStringList.FreeObject (Item : TObject);
begin
  DeleteObject (Item);
  if fDestroy then
     InternalFreeObject(Item);
end; {FreeItem}

procedure TObjectStringList.DeleteObject (Item : TObject);
begin
  Delete (IndexOfObject (item));
end;

function TObjectStringList.Search(Key : string; var Index:integer):boolean;
var
  L, H, I: integer;
  c : boolean;

begin
  Result := False;
  CaseSensitive := false;
  index := IndexOf (key);
  Result := index <> -1;
exit;  
  if not Sorted then
     begin
       for i := 0 to Count -1 do
       begin
         C := (UpperCase (Strings[I])= UpperCase (Key));
         if C then Result := true;
       end;
     end
   else
     begin
       L := 0;
       H := Count - 1;
       while L <= H do
       begin
         I := (L + H) shr 1;
         C := (UpperCase (Strings[I])= UpperCase (Key));
         if not C  then
            L := I + 1
          else
            begin
              H := I - 1;
              Result := True;
              if Duplicates<>dupAccept then L := I;
            end;
       end;
       Index := L;
     end;
end;

constructor TObjectList.Create;
begin
  inherited Create;
  FDestroy:=True;
end;

destructor TObjectList.Destroy;
begin
 FreeAll;
 Clear;
 Inherited Destroy;
end;

procedure TObjectList.FreeAll;
var
  I : Integer;
  T : TObject;

begin
  if FDestroy then
     for I := 0 to Count - 1 do
     begin
       T :=  TObject (Items [I]);
       try
         InternalFreeObject(T);
       except
       end;
     end;
  Clear;
end; {FreeAll}

procedure TObjectList.CopyTo (Cible : TObjectList);
var
  I : Integer;
  T : TObject;

begin
  for I := 0 to Count - 1 do
  begin
    T :=  TObject (Items [I]);
    Cible.Add(T);
  end;
end;

procedure TObjectList.FreeAt (Index : Integer);
var
  Item : TObject;

begin
  Item := TObject(Items[Index]);
  Delete(Index);
  if fDestroy then
     InternalFreeObject(Item);
end; {FreeItem}

Procedure TObjectList.InternalFreeObject(Item: tObject);
begin
  FreeAndNil(Item);
end;

 //Ajt JR 21.10.2011 : Pouvoir interchanger les objets d'une liste
function TObjectList.SwapObjects(idx1,idx2:Integer):boolean;
var
  aux:Tobject;

begin
  result:=false;
  if Count<2 then exit;
  if (idx1=idx2) then exit;
  if ((Idx1>=Count) or (Idx2>=Count)) then exit;
  try
    aux:=Items[idx1];
    Items[idx1]:=items[idx2];
    items[idx2]:=aux;
  except
    result:=false;
    exit;
  end;
  result:=true;
end;

function TObjectList.MoveObjects(srcIdx1,tgtIdx2:Integer):boolean;
begin
  Move (srcIdx1,tgtIdx2);
end;

//UNE donnée à la fois placée initialement à l'indice idx1 remonte de nombre items (se retrouve en idx1+nombre)
function TObjectList.Decale(IdxDepart,nombre:Integer):Boolean;
var
  aux:Tobject;

begin
  result:=false;
  if Count<2 then exit;
  if (Idxdepart>Count) then exit;
  if ((idxDepart+nombre)>=Count) then nombre:=Count-idxdepart;
  try
    swapObjects(idxDepart,IdxDepart+nombre);
  except
    result:=false;
    exit;
  end;
  result:=true;
end;

  //Liste source : les index avant et apres le tri. On réarrange listeCible de la même façon
  function TObjectList.synchroniseListes(avant,apres:Array of integer):boolean;
  var
    i:integer;
  begin
    result:=true;
  try
      for I := 0 to high(avant) do
      begin
          if (avant[i]=apres[i]) then continue;
          SwapObjects(avant[i],apres[i]);
      end;
  except
    result:=false;
  end;
  end;
  //Fin Ajt JR 21.10.2011



procedure TObjectList.FreeObject (Item : TObject);
begin
  DeleteObject (Item);
  if fDestroy then
     InternalFreeObject(Item);
end; {FreeItem}



procedure TObjectList.DeleteObject (Item : TObject);
begin
  Delete (IndexOf (item));
end;

(*
constructor THashedObjectList.Create;
begin
  inherited Create;
  FDestroy:=True;
end;

destructor THashedObjectList.Destroy;
begin
 FreeAll;
 Clear;
 Inherited Destroy;
end;

procedure THashedObjectList.FreeAll;
var
  I : Integer;
  T : TObject;

begin
  if FDestroy then
     for I := 0 to Count - 1 do
     begin
       T :=  TObject (Objects [I]);
       try
         InternalFreeObject(T);
       except
       end;
     end;
  Clear;
end; {FreeAll}

procedure THashedObjectList.CopyTo (Cible : THashedObjectList);
var
  I : Integer;
  T : TObject;

begin
  for I := 0 to Count - 1 do
  begin
    T :=  TObject (Objects [I]);
    Cible.AddObject('',T);
  end;
end;

procedure THashedObjectList.FreeAt (Index : Integer);
var
  Item : TObject;

begin
  Item := TObject(Objects[Index]);
  Delete(Index);
  InternalFreeObject(Item);
end; {FreeItem}

Procedure THashedObjectList.InternalFreeObject(Item: tObject);
begin
  Item.Free;
end;

procedure THashedObjectList.FreeObject (Item : TObject);
begin
  DeleteObject (Item);
  InternalFreeObject(Item);
end; {FreeItem}

procedure THAshedObjectList.DeleteObject (Item : TObject);
begin
  Delete (IndexOf (item));
end;
*)


constructor TObjectThreadList.Create;
begin
  inherited Create;
  FDestroy:=True;
end;

destructor TObjectThreadList.Destroy;
begin
 FreeAll;
 Clear;
 Inherited Destroy;
end;

procedure TObjectThreadList.FreeAll;
var
  I : Integer;
  T : TObject;

begin
  with LockList do
  try
    if FDestroy then
       for I := 0 to Count - 1 do
       begin
         T :=  TObject (Items [I]);
         try
           InternalFreeObject(T);
         except
         end;
       end;
    Clear;
  finally
    UnlockList;
  end;
end; {FreeAll}

procedure TObjectThreadList.FreeAt (Index : Integer);
var
  Item : TObject;

begin
  with LockList do
  try
    Item := TObject(Items[Index]);
    Delete(Index);
    if fDestroy then
       InternalFreeObject(Item);
  finally
    UnlockList;
  end;
end; {FreeAt}

Procedure TObjectThreadList.InternalFreeObject(Item: tObject);
begin
  FreeAndNil(Item);
end;

procedure TObjectThreadList.FreeObject (Item : TObject);
begin
  DeleteObject (Item);
  if fDestroy then
     InternalFreeObject(Item);
end; {FreeObject}

procedure TObjectThreadList.DeleteObject (Item : TObject);
begin
  with LockList do
  try
    Delete (IndexOf (item));
  finally
    UnlockList;
  end;
end;

procedure TObjectThreadList.MoveTo (value : TObject; var Cible : TObjectThreadList);
begin
  if not Assigned (Cible) then
     Cible := TObjectThreadList.Create;
  Cible.Add (value);
  DeleteObject (value);
end;

(*
procedure TFixCollection.Clear;
var
 i: integer;
 AList, OrgList: TList;

begin
  AList := TList.Create;
  try
    OrgList := TList(PDWORD(DWORD(Self) + $4 + SizeOf(TPersistent))^);

    { Save original pointers to collection items }
    for i := 0 to OrgList.Count-1 do
      AList.Add(OrgList[i]);

    OrgList.Clear;

    { Destroy collection items }
    for i := 0 to AList.Count-1 do
      TCollectionItem(AList[i]).Free;
  finally
    AList.Free;
  end;
  inherited;
end;

destructor TFixCollection.Destroy;
begin
   Clear;
   inherited;
end;
*)

{$ifdef CLR}
{$unsafecode off}
{$endif}
end.


