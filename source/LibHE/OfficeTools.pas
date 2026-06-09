{ 15/08/2010 16:29:01 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 17/05/2006 14:22:56 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 17/05/2006 09:53:49 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 30/01/2004 18:24:13 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{   PROJET : Librairie de function de pilotage de Word
    unité OfficeTools.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit OfficeTools;

interface

uses
 Windows,Forms,OleServer, Variants;


implementation


(*
procedure DebutDocument (Word : TWordApplication);
var
 U,E : Olevariant;

begin
  U := wdStory;
  E := wdMove;
  Word.Selection.HomeKey(U,E);
end;


procedure InsererFichier (Word:TWordApplication;FileName : string);
var
  R,C,L,A : olevariant;

begin
  R := '';
  C := false;
  L := false;
  A := false;
  try
    Word.Selection.InsertFile(FileName, R, C, L, A);
  except
  end;
end;

procedure NouveauDocument (Word:TWordApplication;Template : string);
var
  v,T,B,d : oleVariant;

begin
  T := Template;
  B := false;
  v := true;
  d := null;
  Word.Documents.Add (T,B,d,v)
end;

procedure InsererSautPage (Word:TWordApplication);
var
  T : OleVariant;

begin
  T := wdPageBreak;
  try
    Word.Selection.InsertBreak(T);;
  except
  end;
end;

function InsertToSignet (Word : TWordApplication; dest,txt : string) : boolean;
begin
  Result := false;
  try
    if EditGoto (Word,Dest) then
       Word.Selection.InsertAfter (txt);
    Result := true;
  except
  end;
end;

function Insert (Word : TWordApplication; txt : string) : boolean;
begin
  Result := false;
  try
    Word.Selection.InsertAfter (txt);
    Result := true;
  except
  end;
end;

function EditGoto (Word : TWordApplication;dest : string) : boolean;
var
  What : olevariant;
  Which : olevariant;
  C : Olevariant;
  N : Olevariant;

begin
  Result := false;
  try
    What := wdGoToBookmark;
    Which := 0;
    C := 0;
    N := Dest;
    Word.Selection.Goto_(What,Which,C,N);
    Result := true;
  except
  end;
end;

function EditBookmarkDelete (Word : TWordApplication; dest : string) : Boolean;
var
  D : olevariant;

begin
  D := dest;
  try
    if Word.ActiveDocument.Bookmarks.Exists(dest) Then
       Word.ActiveDocument.Bookmarks.item(D).Delete
  except
  end;
end;

function TableauNextCell (Word : TWordApplication; cell : integer): boolean;
var
  What : olevariant;
  Which : olevariant;
  C : Olevariant;
  N : Olevariant;
  i : integer;

begin
  Result := false;
  try
    What := wdCell;
    C := Cell;
    Word.Selection.Move(What,C);
    Result := true;
  except
  end;
end;

function TableauPrevCell (Word : TWordApplication; cell : integer): boolean;
var
  What : olevariant;
  Which : olevariant;
  C : Olevariant;
  N : Olevariant;
  i : integer;

begin
  Result := false;
  try
    What := wdGoToTable;
    Which := wdGoToPrevious;
    C := Cell;
    N := '';
    Word.Selection.Goto_ (What,Which,C,N);
    Result := true;
  except
  end;
end;
*)


end.
