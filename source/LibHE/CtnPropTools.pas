{ 23/10/2016 00:40:05 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 07/07/2016 23:25:30 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 22/04/2015 20:51:08 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.42)  }
{ 05/02/2012 18:08:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/01/2011 23:21:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/01/2011 22:58:29 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:22:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:10:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/07/2005 19:12:55 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 20/07/2005 18:54:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{   PROJET : Objets containers
    unité CtnPropTools.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit CtnPropTools;

interface

uses
  Classes,TypInfo;

procedure SetPropsValue (Instance : TObject; const PropName : String; value : variant);
function CtnGetPropInfo(AComponent : TObject; Const PropName : String; Var PropInfo : PPropInfo) : Boolean;
function CtnEnumProperties(AComponent : TObject; Var PropList   : TStringList) : Integer;
function CtnSetLongProp(AComponent : TObject; const PropName : String; PropValue : longint) : Boolean;
function CtnGetLongProp(AComponent : TObject; const PropName : String; Var PropValue : longint) : Boolean;
function CtnSetInt64Prop(AComponent : TObject; const PropName : String; PropValue : int64) : Boolean;
function CtnGetInt64Prop(AComponent : TObject; const PropName : String; Var PropValue : int64) : Boolean;
function CtnGetRealProp(AComponent : TObject; const PropName : String; Var PropValue : Double) : Boolean;
function CtnSetRealProp(AComponent : TObject; const PropName : String; PropValue : Double) : Boolean;
function CtnGetStrProp(AComponent : TObject; const PropName : String; Var PropValue : String) : Boolean;
function CtnSetStrProp(AComponent : TObject; const PropName : String; Const PropValue  : String) : Boolean;
function CtnGetBoolProp(AComponent : TObject; const PropName : String; Var PropValue : Boolean) : Boolean;
function CtnSetBoolProp(AComponent : TObject; const PropName : String; PropValue : Boolean) : Boolean;
function CtnGetIntProp(AComponent : TObject; const PropName : String; Var PropValue  : Integer) : Boolean;
function CtnSetIntProp(AComponent : TObject; const PropName : String; PropValue : Integer) : Boolean;
function CtnGetClassProp(AComponent : TObject; const PropName : String; Var PropValue  : TObject) : Boolean;
function CtnSetClassProp(AComponent : TObject; const PropName : String; PropValue : TObject) : Boolean;
//function CtnSetLongProp(AComponent : TComponent; Prop : PPropInfo; PropValue : longint) : Boolean;
//function CtnGetLongProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : longint) : Boolean;
//function CtnGetRealProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : Double) : Boolean;
//function CtnSetRealProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Double) : Boolean;
//function CtnGetStrProp(AComponent : TComponent; Prop : PPRopInfo; Var PropValue : AnsiString) : Boolean;
//function CtnSetStrProp(AComponent : TComponent; Prop : PPropInfo; Const PropValue  : AnsiString) : Boolean;
//function CtnGetBoolProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : Boolean) : Boolean;
//function CtnSetBoolProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Boolean) : Boolean;
//function CtnGetIntProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue  : Integer) : Boolean;
//function CtnSetIntProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Integer) : Boolean;

const
  PropIdent ='_';

function IsPropertyField (const S : String) : boolean;

implementation

uses
  SysUtils;

function ExtractFieldName(const Fields: String; var Pos: Integer; Delimiter : String): String;
var
  I: Integer;
begin
  I := Pos;
  while (I <= Length(Fields)) and (Fields[I] <> delimiter) do Inc(I);
  Result := Trim(Copy(Fields, Pos, I - Pos));
  if (I <= Length(Fields)) and (Fields[I] = delimiter) then Inc(I);
  Pos := I;
end;

procedure GetDelimitedText(List: TStrings; const S: String;Delimiter : String =';');
var
  Pos: Integer;
begin
  Pos := 1;
  while Pos <= Length(S) do
    List.Add(ExtractFieldName(S, Pos,delimiter));
end;


function CtnGetPropInfo(AComponent : TObject; Const PropName : String; Var PropInfo : PPropInfo) : Boolean;
begin
  PropInfo := nil;
  if AComponent <> nil then
    try
      PropInfo := GetPropInfo(AComponent.ClassInfo,PropName);
    except
      PropInfo := nil;
    end;
  Result := PropInfo <> nil;
end;

function CtnGetClassProp(AComponent : TObject; const PropName : String; Var PropValue  : TObject) : Boolean;
begin
  Result := true;
  try
    PropValue := GetObjectProp(AComponent,PropName,TPersistent);
  except
    Result := false;
  end;
end;

function CtnSetClassProp(AComponent : TObject; const PropName : String; PropValue : TObject) : Boolean;
begin
  Result := true;
  try
    SetObjectProp(AComponent,PropName,PropValue);
  except
    Result := false;
  end;
end;

function CtnGetBoolProp(AComponent : TObject; const PropName : String; Var PropValue : Boolean) : Boolean;
begin
  Result := true;
  try
    PropValue := Boolean(GetOrdProp(AComponent,PropName));
  except
    Result := false;
  end;
end;

function CtnSetBoolProp(AComponent : TObject; const PropName : String; PropValue : Boolean) : Boolean;
var
  PValue : Integer;

begin
  PValue:=Ord(PropValue);
  Result := true;
  try
    SetOrdProp (AComponent,PropName,PValue);
  except
    Result := false;
  end;
end;

function CtnGetIntProp(AComponent : TObject; const PropName : String; Var PropValue  : Integer) : Boolean;
begin
  Result := true;
  try
    PropValue := GetOrdProp(AComponent,PropName);
  except
    Result := false;
  end;
end;

function CtnSetIntProp(AComponent : TObject; const PropName : String; PropValue : Integer) : Boolean;
begin
  Result := true;
  try
    SetOrdProp(AComponent,PropName,PropValue);
  except
    Result := false;
  end;
end;

function CtnGetRealProp(AComponent : TObject; const PropName : String; Var PropValue : Double) : Boolean;
begin
  Result := true;
  try
    PropValue:=GetFloatProp(AComponent,PropName);
  except
    Result := false;
  end;
end;

function CtnSetRealProp(AComponent : TObject; const PropName : String; PropValue : Double) : Boolean;
begin
  Result := true;
  try
    SetFloatProp(AComponent,PropName,PropValue);
  except
    Result := false;
  end;
end;

function CtnGetStrProp(AComponent : TObject; const PropName : String; Var PropValue : String) : Boolean;
Var
  PropInfo : PPropInfo;
  d : double;
  i : integer;

begin
  Result := true;
  try
    CtnGetPropInfo(AComponent,PropName,PropInfo);
    if propInfo^.PropType^^.Kind = tkFloat then
       begin
         d := GetFloatProp(AComponent,PropName);
         PropValue := FloatToStr(d);
       end
     else
    if propInfo^.PropType^^.Kind = tkInteger then
       begin
         i := GetOrdProp(AComponent,PropName);
         PropValue := IntToStr(i);
       end
     else
       PropValue := GetStrProp(AComponent,PropName);
//    PropValue:=GetAnsiStrProp(TObJect(AComponent),PropName);
  except
    Result := false;
  end;
end;

function CtnSetStrProp(AComponent : TObject; const PropName : String; Const PropValue  : String) : Boolean;
Var
  PropInfo : PPropInfo;
  d : double;
  i : integer;

begin
  Result := true;
  try
    CtnGetPropInfo(AComponent,PropName,PropInfo);
    if propInfo^.PropType^^.Kind = tkFloat then
       begin
         try
           d := StrToFloat(propValue);
           setFloatProp(AComponent,PropName,d);
         except
         end;
       end
     else
    if propInfo^.PropType^^.Kind = tkInteger then
       begin
         try
           i := StrToInt(PropValue);
           setOrdProp(AComponent,PropName,i);
         except
         end;
       end
     else
       SetStrProp(AComponent,PropName,PropValue);
//    SetAnsiStrProp(TObJect(AComponent),PropName,PropValue);
  except
    Result := false;
  end;
end;

function CtnGetLongProp(AComponent : TObject; const PropName : String; Var PropValue : longint) : Boolean;
begin
  Result := true;
  try
    PropValue:=GetOrdProp(AComponent,PropName);
  except
    Result := false;
  end;
end;

function CtnSetLongProp(AComponent : TObject; const PropName : String; PropValue : longint) : Boolean;
begin
  Result := true;
  try
    SetOrdProp(AComponent,PropName,PropValue);
  except
    Result := false;
  end;
end;

function CtnGetInt64Prop(AComponent : TObject; const PropName : String; Var PropValue : int64) : Boolean;
begin
  Result := true;
  try
    PropValue:=GetInt64Prop(AComponent,PropName);
  except
    Result := false;
  end;
end;

function CtnSetInt64Prop(AComponent : TObject; const PropName : String; PropValue : int64) : Boolean;
begin
  Result := true;
  try
    SetInt64Prop(AComponent,PropName,PropValue);
  except
    Result := false;
  end;
end;

(*
function CtnGetBoolProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : Boolean) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    PropValue:=Boolean(GetOrdProp(TObJect(AComponent),Prop))
  else
    PropValue:=False;
end;

function CtnSetBoolProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Boolean) : Boolean;
var
  PValue : Integer;

begin
  PValue:=Ord(PropValue);
  Result:=Assigned (Prop);
  if Result then
    SetOrdProp(TObJect(AComponent),Prop,PValue);
end;

function CtnGetIntProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue  : Integer) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    PropValue:=GetOrdProp(TObJect(AComponent),Prop)
  else
    PropValue:=0;
end;

function CtnSetIntProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Integer) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    SetOrdProp(TObJect(AComponent),Prop,PropValue);
end;

function CtnGetRealProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : Double) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    PropValue:=GetFloatProp(TObJect(AComponent),Prop)
  else
    PropValue:=0;
end;

function CtnSetRealProp(AComponent : TComponent; Prop : PPropInfo; PropValue : Double) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    SetFloatProp(TObJect(AComponent),Prop,PropValue);
end;

function CtnGetStrProp(AComponent : TComponent; Prop : PPRopInfo; Var PropValue : AnsiString) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    PropValue:=GetStrProp(TObJect(AComponent),Prop)
  else
    PropValue:='';
end;

function CtnSetStrProp(AComponent : TComponent; Prop : PPropInfo; Const PropValue  : AnsiString) : Boolean;
begin
  Result:=Assigned (Prop);
  if Result then
    SetStrProp(TObJect(AComponent),Prop,PropValue);
end;

function CtnGetLongProp(AComponent : TComponent; Prop : PPropInfo; Var PropValue : longint) : Boolean;
begin
  Result:= Assigned (Prop);
  if Result then
    PropValue:=GetOrdProp(TObJect(AComponent),Prop)
  else
    PropValue:=0;
end;

function CtnSetLongProp(AComponent : TComponent; Prop : PPropInfo; PropValue : longint) : Boolean;
begin
  Result := Assigned (Prop);
  if Result then
    SetOrdProp(TObJect(AComponent),Prop,PropValue);
end;
*)

function IsPropertyField (const S : String) : boolean;
begin
  Result := false;
  if copy (S,1,1) = PropIdent then
     Result := true;
end;

function CtnEnumProperties(AComponent : TObject; Var PropList   : TStringList) : Integer;
var
  PKinds : TTypeKinds;
  PList : PPropList;
  PropInfo : PPropInfo;
  I : Integer;

begin
  PropList := nil;
{$ifdef ver185}
  PKinds:=[tkInteger, tkInt64,tkChar, tkEnumeration, tkFloat,tkString, tkSet, tkClass, tkLString];
{$else}
  PKinds:=[tkInteger, tkInt64,tkChar, tkEnumeration, tkFloat,tkString, tkSet, tkClass, tkLString,tkWString,tkUString];
{$endif}
  Result := GetPropList(AComponent.ClassInfo,PKinds,nil);
  if Result > 0 then
     begin
       GetMem (PList,Result * SizeOf(Pointer));
       try
         Result := GetPropList(AComponent.ClassInfo,PKinds,PList);
         if Result > 0 then
            begin
              PropList := TStringList.Create;
              for I := 0 to result - 1 do
              begin
                PropInfo := PList^[I];
{$ifndef Android}
                if IsPropertyField (PropInfo^.Name) then
                   PropList.AddObject(PropInfo^.Name,TObject(PropInfo));
{$else}
                if IsPropertyField (PropInfo^.NameFld.ToString) then
                   PropList.AddObject(PropInfo^.NameFld.ToString,TObject(PropInfo));
{$endif}
              end;
            end;
       finally
         if Result > 0 then
            FreeMem (PList,Result*SizeOf(Pointer));
       end;
  end;
end;

procedure SetPropsValue (Instance : TObject; const PropName : String; value : variant);
var
  l : tstringlist;
  p : PPropInfo;
  i : integer;
  o : TObject;
  s : String;

begin
  l := TStringList.Create;
  try
    GetDelimitedText(L,propName,'.');
    if l.count <> 0 then
       begin
         p :=  GetPropInfo(Instance, l[0],tkProperties);
         o := Instance;
         s := l[0];
         for i := 1 to l.count-1 do
         begin
           if p = nil then exit;
           if p^.PropType^^.Kind = tkclass then
              begin
                o := GetObjectProp(o,s);
                s := l[i];
                p := GetPropInfo(o, s,tkProperties);
              end
            else
              begin
                s := l[i];
                p := GetPropInfo(p^.PropType^, s,tkProperties);
              end;
         end;

         if (o <> nil) and (p=nil) then
            begin
              if (o is TStrings) and (AnsiCompareText(s,'text') = 0) then
                 Tstrings(o).Text := value
            end
          else
         if (o <> nil) and (p <> nil) then
            begin
              try
                SetPropValue(o,s,value);
              except
              end;
            end;
       end;
  finally
    l.free;
  end;
end;


end.
