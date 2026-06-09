{ 03/05/2018 18:01:45 (GMT+2:00) > [herve.escriou] checked in   }
{ 26/03/2018 19:10:30 (GMT+2:00) > [sysdba] checked in   }
{ 18/12/2015 00:39:08 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.64.114)  }
{ 15/05/2013 21:48:52 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 02/10/2012 21:18:11 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/12/2011 19:47:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 05/01/2004 17:51:07 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit UdlgChoixDictio;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  UADLGFORM, IniManager, ImgList, ComCtrls, ToolWin, StdCtrls, Wizard,
  ExtCtrls, Buttons, DragDropListBox, DictiosCtrls, JPSplitr,IdDictios,
  System.ImageList;

type
  TdlgChoixDictio = class(TADlgForm)
    Panel1: TPanel;
    Panel2: TPanel;
    edtDicApplication: TDicComboBox;
    dicSource: TDicListBox;
    lbSelection: TDragDropListBox;
    BtnRightOne: TSpeedButton;
    btnRightAll: TSpeedButton;
    BtnLeftAll: TSpeedButton;
    BtnLeftOne: TSpeedButton;
    btnImporter: TToolButton;
    btnParent: TToolButton;
    btnAjouter: TToolButton;
    btnSupprimer: TToolButton;
    btnResetFiltre: TToolButton;
    procedure dicSourceDblClick(Sender: TObject);
    procedure btnParentClick(Sender: TObject);
    procedure lbSelectionKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnResetFiltreClick(Sender: TObject);
    procedure lbSelectionDblClick(Sender: TObject);
  private
    { Déclarations privées }
    procedure ClickLeft(Sender: TObject);
    procedure ClickRight(Sender: TObject);
    procedure DblClickLeft(Sender: TObject);
    procedure DblClickRight(Sender: TObject);
    procedure LeftAllClick(Sender: TObject);
    procedure RightAllClick(Sender: TObject);
    procedure LeftOneClick(Sender: TObject);
    procedure RightOneClick(Sender: TObject);
    procedure DraggingOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
    procedure DragDropped(Sender, Source: TObject; X, Y: Integer);
  public
    { Déclarations publiques }
    IdDictionnaire : longint;
    AliasDatabase : string;
  end;

// Permet de Choisir des éléments dans un dictionnaire
function SelectionDictionnaire (AOwner : TComponent; const Titre,AliasDatabaseName : Ansistring; IdDictio : dicIdType; Resultat : TStringList;Separateur : char; Default : Ansistring='';ListeDictio : boolean= false) : Ansistring;

implementation

{$R *.DFM}

uses
  CtnSysTools,Dictios,Constantes;

function SelectionDictionnaire (AOwner : TComponent; const Titre,AliasDatabaseName : Ansistring; IdDictio : dicIdType; Resultat : TStringList; Separateur : char; Default : Ansistring=''; ListeDictio : boolean= false) : Ansistring;
var
  i : integer;
  l : TStringList;

begin
  Result := '';
  with TdlgChoixDictio.Create (AOwner) do
  try
    if idDictio = diDicVide then
       idDictio := diDicDictionnaireApplication;

    IdDictionnaire := iddic[IdDictio];
    AliasDatabase := AliasDatabaseName;
    if ListeDictio then
       begin
         edtDicApplication.Visible := true;
         edtDicApplication.ChildListBox := dicSource;
         edtDicApplication.IdDictionary := IdDictionnaire;
         dicSource.IdDictionary := IdDictionnaire;
       end
     else
       begin
         edtDicApplication.Visible := false;
         edtDicApplication.ChildListBox := nil;
//         edtDicApplication.IdDictionary := IdDictionnaire;
         dicSource.IdDictionary := IdDictionnaire;
       end;

    I := IniDlg.ReadValueAsInteger('itemID');
    if I <> 0 then
       edtDicApplication.ItemID := i;
//    lbSelection.DragMode := dmAutomatic;

    lbSelection.OnDragOver := DraggingOver;
    lbSelection.OnDragDrop := DragDropped;
    if Default <> '' then
       begin
         l := TStringList.Create;
         try
           GetDelimitedText(L,default,',');
           lbSelection.Items.AddStrings(l);
         finally
           l.Free;
         end;
       end;
    BtnRightOne.onclick := RightOneClick;
    btnRightAll.onclick := RightAllClick;
    BtnLeftAll.onclick := LeftAllClick;
    BtnLeftOne.onclick := LeftOneClick;
    if Titre <> '' then
       begin
         Indic.Caption := _(titre);
         Caption := _(titre);
       end;
    if Resultat <> nil then
       lbSelection.Items.Assign(Resultat);

    if ShowModal = mrOk then
       begin
         for i := 0 to lbSelection.Items.Count -1 do
           if i = 0 then
              Result := lbSelection.items[i]
            else
              Result := Result +Separateur+lbSelection.items[i];

         if Resultat <> nil then
            Resultat.Assign (lbSelection.Items);
         Result := Result +Separateur;
         IniDlg.WriteValueAsInteger('ItemID',edtDicApplication.ItemID);
       end
     else
       Result := Default;
  finally
    Free;
  end;
end;

procedure TdlgChoixDictio.ClickLeft(Sender: TObject);
var
  I: Integer;

begin
  I := DicSource.ItemIndex;
  BtnRightOne.Enabled := I >= 0;
end;

procedure TdlgChoixDictio.ClickRight(Sender: TObject);
var I: Integer;
begin
  I := lbSelection.ItemIndex;
  BtnLeftOne.Enabled := I >= 0;
end;

procedure TdlgChoixDictio.DblClickLeft(Sender: TObject);
begin
(*
  if NOT (moDblClick in MoveOptions) then
    Exit;
*)
  RightOneClick(NIL);
end;

procedure TdlgChoixDictio.DblClickRight(Sender: TObject);
begin
(*
  if NOT (moDblClick in MoveOptions) then
    Exit;
*)

  LeftOneClick(NIL);
end;

procedure TdlgChoixDictio.LeftOneClick(Sender: TObject);
var
  I: Integer;
  S: string;

begin
(*
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;
*)
  if lbSelection.SelCount > 1 then // if MultiSlect=False, SelCount always return -1
     begin
       for i:=lbSelection.Items.Count-1 downto 0 do
        if lbSelection.Selected[i] then
           begin
             S := lbSelection.Items[I];
             lbSelection.Items.delete(i);
           end;
     end
   else
     begin
       I := lbSelection.ItemIndex;
       if I >= 0 then
          begin
            S := lbSelection.Items[I];
            lbSelection.Items.Delete(I);
          end;
     end;
  ClickRight(Self);
end;

procedure TdlgChoixDictio.RightOneClick(Sender: TObject);
var
  I: Integer;
  S: string;

begin
(*
  if (NOT (moWithButton in MoveOptions)) and (Sender <> NIL) then
    Exit;
*)

  if dicSource.SelCount > 1 then // if MultiSlect=False, SelCount always return -1
     begin
       for i:=dicSource.Items.Count-1 downto 0 do
        if dicSource.Selected[i] then
           begin
             S := dicSource.Items[I];
             lbSelection.Items.Add(S);
           end;
     end
   else
     begin
       I := dicSource.ItemIndex;
       if I >= 0 then
          begin
            S := dicSource.Items[I];
            lbSelection.Items.Add(S);
          end;
     end;
  ClickLeft(Self);
end;

procedure TdlgChoixDictio.LeftAllClick(Sender: TObject);
begin
  lbSelection.Items.Clear;
end;

procedure TdlgChoixDictio.RightAllClick(Sender: TObject);
begin
  lbSelection.Items.Clear;
  lbSelection.Items.AddStrings(dicSource.Items);
end;

procedure TdlgChoixDictio.DraggingOver(Sender, Source: TObject; X, Y: Integer; State: TDragState; var Accept: Boolean);
begin
  Accept := False;
  if not (Source is TDicListBox) then exit;

(*
  if (Source = FBrother) and AcceptBrotherItems then
    Accept := True;

  if (Source = Self) and AcceptOwnItems then
    Accept := True;
*)
  Accept := True;
end;

procedure TdlgChoixDictio.DragDropped(Sender, Source: TObject; X, Y: Integer);
var
  I, AtIndex: Integer;

begin
  if not (Source is TDicListBox) then exit;

  AtIndex := (Sender as TListBox).TopIndex + Y div (Sender as TListBox).ItemHeight;
  I := dicSource.ItemIndex;
  if I < 0 then exit;

  if AtIndex >= (Sender as TListBox).Items.Count then
    (Sender as TListBox).Items.Add(dicSource.Items[I]) else
    (Sender as TListBox).Items.Insert(AtIndex, dicSource.Items[I]);
end;

procedure TdlgChoixDictio.dicSourceDblClick(Sender: TObject);
begin
  inherited;
  if edtDicApplication.Visible then
     edtDicApplication.ItemID := dicSource.ItemID
   else
     RightOneClick(sender);
end;

procedure TdlgChoixDictio.btnParentClick(Sender: TObject);
begin
  inherited;
//  edtDicApplication.IdDictionary := IdDictionnaire;
//  dicSource.IdDictionary := Iddictionnaire;
  edtDicApplication.IdDictionary := IdDictionnaire;
  edtDicApplication.ItemID := 0;

  dicsource.IdDictionary := Iddictionnaire;
  dicsource.RefreshItems;
end;

procedure TdlgChoixDictio.lbSelectionDblClick(Sender: TObject);
begin
  inherited;
  LeftOneClick(Sender);
end;

procedure TdlgChoixDictio.lbSelectionKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  inherited;
  if key = vk_delete then
    LeftOneClick(Sender);

end;

procedure TdlgChoixDictio.btnResetFiltreClick(Sender: TObject);
begin
  inherited;
  Dictionnaires.Selectionne(dicSource.IDDictionary,cLangage,0,'',True,AliasDatabase);
  dicSource.ForceRefreshItems;
end;

end.
