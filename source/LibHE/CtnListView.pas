{ 04/02/2017 14:03:31 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 11/05/2014 15:35:15 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/08/2010 08:25:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/08/2010 16:49:55 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 20/08/2010 00:18:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
unit CtnListView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls,CommCtrl,
  EnhListView,
  ExtListView,
//  JvListView,
  CtnSysTools;


(*
type
  TItem = class
  private
    fTitle: string;
    fValue: string;
  public
    constructor Create(const title, value : string) ;
    property Title: string read fTitle;
    property Value : string read fValue;
  end;

  TGroupItem = class
  private
    fItems : TObjectList;
    fCaption: string;
    fListItem: TListItem;
    fExpanded: boolean;
    function GetItems: TObjectList;
  public
    constructor Create(const caption : string; const numberOfSubItems : integer) ;
    destructor Destroy; override;

    procedure Expand;
    procedure Collapse;

    property Expanded : boolean read fExpanded;
    property Caption : string read fCaption;
    property Items : TObjectList read GetItems;
    property ListItem : TListItem read fListItem write fListItem;
  end;

  procedure TForm1.FillListViewGroups;

  procedure AddGroupItem(gi : TGroupItem) ;
  var
    li : TListItem;
  begin
    li := lvGroups.Items.Add;

    li.Caption := gi.Caption;
    li.ImageIndex := 1; //collapsed

    li.Data := gi;
    gi.ListItem := li; //link "back"
  end;
begin
  ClearListViewGroups;

  AddGroupItem(TGroupItem.Create('Group A', 3)) ;
  AddGroupItem(TGroupItem.Create('Group B', 1)) ;
  AddGroupItem(TGroupItem.Create('Group C', 4)) ;
  AddGroupItem(TGroupItem.Create('Group D', 5)) ;
end;
{$region 'TGroupItem'}

procedure TGroupItem.Collapse;
var
  li : TListItem;
begin
  if NOT Expanded then Exit;

  ListItem.ImageIndex := 1;
  fExpanded := false;

  li := TListView(ListItem.ListView).Items[ListItem.Index + 1];
  while (li <> nil) AND (TObject(li.Data) is TItem) do
  begin
    TListView(ListItem.ListView).Items.Delete(li.Index);
    li := TListView(ListItem.ListView).Items[ListItem.Index + 1];
  end;
end;

constructor TGroupItem.Create(const caption: string; const numberOfSubItems : integer);
var
  cnt : integer;
begin
  fCaption := caption;

  for cnt := 1 to numberOfSubItems do
  begin
    Items.Add(TItem.Create(caption + ' item ' + IntToStr(cnt), IntToStr(cnt)));
  end;
end;

destructor TGroupItem.Destroy;
begin
  FreeAndNil(fItems);
  inherited;
end;

procedure TGroupItem.Expand;
var
  cnt : integer;
  item : TItem;
begin
  if Expanded then Exit;

  ListItem.ImageIndex := 0;
  fExpanded := true;

  for cnt := 0 to -1 + Items.Count do
  begin
    item := TItem(Items[cnt]);
    with TListView(ListItem.ListView).Items.Insert(1 + cnt + ListItem.Index) do
    begin
      Caption := item.Title;
      SubItems.Add(item.Value);
      Data := item;
      ImageIndex := -1;
    end;
  end;
end;

function TGroupItem.GetItems: TObjectList;
begin
  if fItems = nil then fItems := TObjectList.Create(true);
  result := fItems;
end;
{$endregion}

{$region 'TItem' }

constructor TItem.Create(const title, value: string);
begin
  fTitle := title;
  fValue := value;
end;
{$endregion}
procedure TForm1.ClearListViewGroups;
var
  li : TListItem;
  qng : TGroupItem;
begin
  for li in lvGroups.Items do
  begin
    if TObject(li.Data) is TGroupItem then
    begin
      qng := TGroupItem(li.Data);
      FreeAndNil(qng);
    end;
  end;
  lvGroups.Clear;
end;

procedure TForm1.FillListViewGroups;

  procedure AddGroupItem(gi : TGroupItem);
  var
    li : TListItem;
  begin
    li := lvGroups.Items.Add;

    li.Caption := gi.Caption;
    li.ImageIndex := 1; //collapsed

    li.Data := gi;
    gi.ListItem := li; //link "back"
  end;
begin
  ClearListViewGroups;

  AddGroupItem(TGroupItem.Create('Group A', 3));
  AddGroupItem(TGroupItem.Create('Group B', 1));
  AddGroupItem(TGroupItem.Create('Group C', 4));
  AddGroupItem(TGroupItem.Create('Group D', 5));
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillListViewGroups;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  ClearListViewGroups;
end;

procedure TForm1.lvGroupsAdvancedCustomDrawItem(Sender: TCustomListView;
  Item: TListItem; State: TCustomDrawState; Stage: TCustomDrawStage;
  var DefaultDraw: Boolean);
begin
  //bold group items
  if TObject(item.Data) is TGroupItem then
  begin
    lvGroups.Canvas.Font.Style := lvGroups.Canvas.Font.Style + [fsBold];
  end;
end;

//handles TListView OnDblClick even
procedure TForm1.lvGroupsDblClick(Sender: TObject);
var
  hts : THitTests;
  gi : TGroupItem;
begin
  inherited;

  hts := lvGroups.GetHitTestInfoAt(lvGroups.ScreenToClient(Mouse.CursorPos).X, lvGroups.ScreenToClient(Mouse.CursorPos).y);

  if (lvGroups.Selected <> nil) then
  begin
    if TObject(lvGroups.Selected.Data) is (TGroupItem) then
    begin
      gi := TGroupItem(lvGroups.Selected.Data);

      if NOT gi.Expanded then
        gi.Expand
      else
        gi.Collapse;
    end;
  end;
end;


procedure TLVHintsForm.ListView1InfoTip(Sender: TObject; Item: TListItem; var InfoTip: string) ;
begin
  //Show the "full" item - with all the sub items
  InfoTip := InfoTip + #13#10 + item.SubItems[0] + #13#10 + item.SubItems[1];
end;
procedure TLVHintsForm.ListView1MouseMove(Sender: TObject; Shift: TShiftState; X, Y: Integer) ;
var
  pt: TPoint;
  li : TLIstItem;
  lvHitInfo: TLVHitTestInfo;
  hint : string;
begin
  pt := ListView1.ScreenToClient(Mouse.CursorPos) ;
  li := ListView1.GetItemAt(pt.x, pt.y) ;

  //over a sub item?
  if li = nil then
  begin
    FillChar(lvHitInfo, SizeOf(lvHitInfo), 0) ;
    lvHitInfo.pt := pt;
    //over a sub item!
    if -1 <> ListView1.Perform(LVM_SUBITEMHITTEST, 0, LParam(@lvHitInfo)) then
    begin
      hint := Format('Name: %s, %s : %s',[
        ListView1.Items[lvHitInfo.iItem].Caption,
        ListView1.Columns[lvHitInfo.iSubItem].Caption,
        ListView1.Items[lvHitInfo.iItem].SubItems[-1 + lvHitInfo.iSubItem]]) ;

      if hint <> Memo1.Lines[0] then
      begin
        Memo1.Lines.Insert(0, hint) ;
        //activate hint
        ListView1.Hint := hint;
        Application.ActivateHint(Mouse.CursorPos) ;
      end;
   end;
  end;
end;
*)

type
//  TCtnListView = class(TListView)
  TCtnListView = class(TdfsExtListView)
//  TCtnListView = class(TjvListView)
  private
    { Déclarations privées}
    FItemIndex : integer;
    FSelection : TMultiSelRec;
    FUpdating : boolean;
    FCheckState : boolean;
    fReadonlyEx : boolean;
    fCanChangeCheck : boolean;
    FUpdateCount: Integer;
    FCtnOnChange: TLVChangeEvent;
    FCtnOnChanging: TLVChangingEvent;
    FOnChangeCheck : TLVChangeEvent;
  protected
    { Déclarations protégées}
    function CanChange(Item: TListItem; Change: Integer): Boolean; override;
    procedure Change(Item: TListItem; Change: Integer); override;
    procedure SetReadOnlyEx(Value: Boolean);
    function GetReadOnlyEx : Boolean;
    procedure WMLButtonDblClk(var Message: TWMLButtonDblClk); message WM_LBUTTONDBLCLK;
    procedure WMLButtonUp(var Message: TWMLButtonUp); message WM_LBUTTONUp;
    procedure InternalDblClick;
    procedure InternalClick (var Message: TWMLButtonUp);
  public
    { Déclarations publiques}
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    procedure RefreshSelection (Selection : TMultiSelRec);
    function GetSelection : TMultiselRec;
    function GetSelCount : integer;
    procedure ResetSelection;
    procedure SelectAll;
    property CanChangeCheck : boolean read fCanChangeCheck write fCanChangeCheck;
    property Updating : boolean read FUpdating write FUpdating;
    procedure BeginUpdate;
    procedure EndUpdate;
    property ItemIndex : integer read FItemIndex write FItemIndex;
    procedure MultipleSelect (item : TListItem; shift : TShiftState);
  published
    { Déclarations publiées}
    property OnChangeCheck: TLVChangeEvent read FOnChangeCheck write FOnChangeCheck;
    property ReadOnlyEx: Boolean read GetReadOnlyEx write SetReadOnlyEx default False;
    property OnAdvancedCustomDraw;
    property OnAdvancedCustomDrawItem;
    property OnAdvancedCustomDrawSubItem;
  end;

procedure Register;

implementation

procedure Register;
begin
  RegisterComponents('Supplément', [TCtnListView]);
end;

constructor TCtnListView.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  FUpdating := false;
  CheckBoxes := true;
  ViewStyle := vsReport;
  RowSelect := true;
  FCtnOnChange := OnChange;
  FCtnonChanging := OnChanging;
  FItemIndex := -1;
  fCanChangeCheck := true;
end;

destructor TCtnListView.Destroy;
begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  inherited Destroy;
end;


procedure TCtnListView.SetReadOnlyEx(Value: Boolean);
begin
(*
  if inherited ReadOnly <> Value then
  begin
    inherited ReadOnly := Value;
  end;
*)
  if Value <> fReadOnlyEx then
  begin
    FReadOnlyEx := Value;
  end;
end;

function TCtnListView.GetReadOnlyEx : Boolean;
begin
  Result := fReadonlyEx;
end;

procedure TCtnListView.RefreshSelection (Selection : TMultiSelRec);
var
  i : integer;

begin
  if not Assigned (Selection) then exit;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  Selection.CopyMultiSelRecTo (FSelection);

  BeginUpdate;
  try
    for i := 0 to Items.Count -1 do
      Items[i].Checked := FSelection.isInMultiSelRec (i);
  finally
    EndUpdate;
  end;
end;

procedure TCtnListView.ResetSelection;
var
  i : integer;

begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);

  BeginUpdate;
  for i := 0 to Items.Count-1 do
  begin
    Items [i].Checked := false;
  end;
  EndUpdate;
end;

procedure TCtnListView.SelectAll;
var
  i : integer;

begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);

  BeginUpdate;
  try
    for i := 0 to Items.Count-1 do
    begin
      Items [i].Checked := true;
    end;
  finally
    EndUpdate;
  end;
end;

function TCtnListView.GetSelection : TMultiSelRec;
var
  i : integer;
  j,k : integer;

begin
  Result := nil;
  j := GetSelCount;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  FSelection := AllocMultiSel (j);

  k := 0;
  for i := 0 to Items.Count-1 do
    if Items [i].Checked then
       begin
         FSelection [k] := i;
         inc (k);
         if K >= j then Break;
       end;
  Result := FSelection;
end;

function TCtnListView.GetSelCount : integer;
var
  i : integer;
  j : integer;

begin
  Result := -1;
  j := 0;
  for i := 0 to Items.Count-1 do
  begin
    if Items[i].Checked then inc (j);
  end;
  Result := j;
end;

procedure TCtnListView.BeginUpdate;
begin
  if FUpdateCount = 0 then
     begin
      FUpdating := true;
      fCanChangeCheck := false;
     end;
  Inc(FUpdateCount);
  Items.BeginUpdate;
end;

procedure TCtnListView.EndUpdate;
begin
  Items.EndUpdate;
  Dec(FUpdateCount);
  if FUpdateCount = 0 then
     begin
       FUpdating := false;
       fCanChangeCheck := true;
     end;
end;


function TCtnListView.CanChange(Item: TListItem; Change: Integer): Boolean;
var
  ItemChange: TItemChange;
begin
  Result := True;
  case Change of
    LVIF_TEXT: ItemChange := ctText;
    LVIF_IMAGE: ItemChange := ctImage;
    LVIF_STATE: ItemChange := ctState;
  else
    Exit;
  end;


  Result := inherited CanChange (Item,Change);


  if (not Updating) then
     if (ReadOnlyEx) and (ItemChange = ctState) then
        begin
          Result := false;
          exit;
        end;


  if not Updating then
     if ItemChange = ctState then
        FCheckState := Item.Checked;
end;

procedure TCtnListView.Change(Item: TListItem; Change: Integer);
var
  ItemChange: TItemChange;
begin
  FItemIndex := Items.IndexOf (Item);
  case Change of
    LVIF_TEXT: ItemChange := ctText;
    LVIF_IMAGE: ItemChange := ctImage;
    LVIF_STATE: ItemChange := ctState;
  else
    Exit;
  end;

//  if (not Updating) then
     if (fReadOnlyEx) and (ItemChange = ctState) then
     if FCheckState <> Item.Checked then
        begin
          exit;
        end;


  inherited Change (Item,Change);

  if not Updating then
     if FCheckState <> Item.Checked then
        if (Assigned(FOnChangeCheck)) and (fCanChangeCheck) then
           FOnChangeCheck(Self, Item,ItemChange);
end;

procedure TCtnListView.WMLButtonDblClk(var Message: TWMLButtonDblClk);
begin
  inherited;
  InternalDblClick;
end;

procedure TCtnListView.WMLButtonUp(var Message: TWMLButtonUp);
begin
  inherited;
//  InternalClick(Message);
end;

procedure TCtnListView.MultipleSelect (item : TListItem; shift : TShiftState);
var
  i,j : integer;
  debut : boolean;

begin
  if Items.count=0 then exit;

if item = nil then
   item := Items[0]
 else
   begin
     if item.Index < Items.count-1 then
        item := Items[item.Index+1];
   end;
  if (ssctrl in Shift) and (ssshift in Shift)then
     begin
       beginUpdate;
       try
         for i := item.Index to Items.Count-1 do
         begin
           Items[i].Checked := not Items[i].Checked;
         end;
       finally
         EndUpdate;
       end;
     end
   else
  //shift+click selectionne entre la premiere selection et la derniere
  if (ssshift in Shift) and not (ssctrl in Shift) then
     begin
       debut := false;
       beginUpdate;
       try
         for i := 0 to Item.Index-1 do
         begin
           if debut then
              begin
                Items[i].Checked := true;
              end;
           if Items[i].Checked then
              debut := true;
         end;
       finally
         EndUpdate;
       end;
     end;
end;

procedure TCtnListView.InternalClick(var Message: TWMLButtonUp);
var
  item : TListItem;

begin
  Item := self.ItemFocused;
  if item =nil then exit;
  MultipleSelect (item,KeysToShiftState(Message.Keys));
end;

procedure TCtnListView.InternalDblClick;
var
  item : TListItem;

begin
  Item := self.ItemFocused;
  if item =nil then exit;
  item.Checked := not Item.Checked;
end;

end.
