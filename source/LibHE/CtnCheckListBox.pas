{ 02/08/2004 17:14:03 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnCheckListBox;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  StdCtrls, CheckLst,CtnSysTools;

type
  TCtnCheckListBox = class(TCheckListBox)
  private
    { Déclarations privées}
   FSelection : TMultiSelRec;
  protected
    { Déclarations protégées}
  public
    { Déclarations publiques}
    destructor Destroy; override;
    procedure RefreshSelection (Selection : TMultiSelRec);
    function GetSelection : TMultiselRec;
    procedure ResetSelection;
  published
    { Déclarations publiées}
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Supplément', [TCtnCheckListBox]);
end;

destructor TCtnCheckListBox.Destroy;
begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  inherited Destroy;
end;
  
procedure TCtnCheckListBox.RefreshSelection (Selection : TMultiSelRec);
var
  i : integer;

begin
  if not Assigned (Selection) then exit;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  Selection.CopyMultiSelRecTo (FSelection);
  for i := 0 to Items.Count -1 do
    Checked [i]:= FSelection.isInMultiSelRec (i);
end;

procedure TCtnCheckListBox.ResetSelection;
var
  i : integer;

begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);

  for i := 0 to Items.Count-1 do
  begin
    Checked [i] := false;
  end;
end;

function TCtnCheckListBox.GetSelection : TMultiSelRec;
var
  i : integer;
  j : integer;

begin
  Result := nil;
  j := 0;
  for i := 0 to Items.Count-1 do
  begin
    if Checked [i] then inc (j);
  end;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  FSelection := AllocMultiSel (j);

  J := 0;
  for i := 0 to Items.Count-1 do
    if Checked [i] then
       begin
         FSelection [j] := i;
         inc (j);
       end;
  Result := FSelection;
end;

end.
