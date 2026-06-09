{ 22/08/2010 16:50:03 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 02/08/2004 17:13:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnTreeView;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  ComCtrls,CtnSysTools;

type
  TCtnTreeView = class(TTreeView)
  private
      { Déclarations privées }
    FSelection : TMultiSelRec;
  protected
    { Déclarations protégées }
    FOldImages:TImageList;
    FIndicators:TImagelist;
    FCheckable:Boolean;
    FOnCheck:TNotifyEvent;
    FOnCheckOff:TNotifyEvent;
   //Fonte des noeuds sans enfants
    FItemFontStyle:TFontStyle;
    FItemFontColor:Tcolor;
    FMarkColor:TColor;
    FFonte:TFONT;
    //surcharge de OnCustomDrawItem
    FOnEditeNoeudCouleur:TTVCustomDrawItemEvent;
    // Créer les noeuds depuis table récursive

     FNameIdField:String;
     FNamePrecField:String;
     FNameLibField:String;
    //

    Procedure EditeNoeudCouleur(Sender: TCustomTreeView;
    Node: TTreeNode; State: TCustomDrawState; var DefaultDraw: Boolean);
     //Images représentant le check
    Procedure SetImagesTreeView;
    Procedure LoadDefaultImages;
    Function GetCheckMode:Boolean;
    Procedure SetCheckMode(Value:Boolean);
    Procedure UnLoadDefaultImages;
    Procedure Gerechecks; //IMAGES de checkage
    procedure MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer); override;
    Procedure SetItemFontColor(Value:TColor);
    Procedure SetItemFontStyle(Value:TFontStyle);
    Procedure SetMarkColor(Value:TColor);
    //

  public
    { Déclarations publiques }
     //
    PROPERTY CheckMode:BOOLEAN Read GetcheckMode Write SetCheckMode;
    Constructor Create(AOwner:Tcomponent);Override;
    destructor Destroy;Override;
    procedure RefreshSelection (Selection : TMultiSelRec);
    function GetSelection : TMultiselRec;
    function GetSelCount : integer;
    procedure ResetSelection;
    procedure SelectAll;
  published
    { Déclarations publiées }
    Function NodeIsChecked(Index:Integer):BOOLEAN;
    Property OnCheck:TNotifyEvent Read FOnCheck Write FOnCheck;
    Property OnCheckOff:TNotifyEvent Read FOnCheckOff Write FOnCheckOff;
    Property ItemFontColor:TColor Read FItemFontColor Write SetItemFontColor;
    Property ItemFontStyle:TFontStyle Read FItemFontstyle Write SetItemFontStyle;
    Property MarkColor : TColor Read FMarkColor Write SetMarkColor;
  end;

procedure Register;

implementation

{$R CtnTreeView.res}
 CONST
    IndexCoche=2;
    IndexVide=0;
    DefColor=ClRed;
    DefFont=[Fsbold];

procedure Register;
begin
  RegisterComponents('Supplément', [TCtnTreeView]);
end;

{ TCtnTreeView }

constructor TCtnTreeView.Create(AOwner:tcomponent);
begin
  inherited;
   FIndicators:=Nil;
   FOldImages:=Nil;
   FFonte:=TFont.Create;
   Ffonte.assign(Canvas.Font);//Rien au départ
   Ffonte.Color:=DefColor;
   Ffonte.Style:=DefFont;  //Fonte pour les items
   Fcheckable:=False;
   readOnly:=True;
   Inherited OnCustomDrawItem:=EditeNoeudCouleur;
end;

destructor TCtnTreeView.Destroy;
begin
  UnLOADdefaultImages;
  FIndicators:=Nil;
  FOldImages:=Nil;
  FFonte.Free;
  FFonte:=Nil;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
   inherited;
end;

 
procedure TCtnTreeView.GereChecks;
begin//Gère les clicks de souris...
  IF Not Fcheckable then Exit;
  IF Not Assigned(FIndicators) then Exit;
  If not assigned(images) then exit;
  If not assigned(selected) then EXIT;
   With selected do
    begin
      IF imageIndex=IndexCoche then
      Begin
          imageIndex:=IndexVide ;
          SelectedIndex:=IndexVide ;
          If assigned(FOnCheckOff) then FOnCheckOff(Self);
       end
       else
        IF imageIndex=0 then
       begin
          imageIndex:=IndexCoche;
          SelectedIndex:=indexCoche;
          IF assigned(FOncheck) then FOnCheck(Self);
       end;
      Refresh;
    end;
end;



procedure TCtnTreeView.SetImagesTreeView;
Var //Met les images selon la présence noeuds enfants
  i:Integer;
begin
   IF Not assigned(Images) then exit;
   IF (Images as TImageList).count<3 then exit;
   If Items.count<=0 then EXIT;
    For i:=0 to Items.count-1 Do
     If Items[i].Count=0 then
     begin
        Items[i].ImageIndex:=IndexVide;
        Items[i].SelectedIndex:=IndexVide;
     end
      else
     begin
        Items[i].ImageIndex:=1;
        Items[i].SelectedIndex:=1;
     end;
    Refresh;
  End;

procedure TCtnTreeView.MouseUp(Button: TMouseButton; Shift: TShiftState;
      X, Y: Integer);
begin
   inherited;//default
   gerechecks;//gère le cochage "OnCheck" déclenché Si et seulement si CheckMode=TRUE
end;

procedure TCtnTreeView.LoadDefaultImages;
var
  Bmp: TBitmap;
begin
  Bmp := TBitmap.Create;
  try
    Bmp.LoadFromResourceName(HInstance, 'ANNOTVIDE');
    FIndicators := TImageList.CreateSize(Bmp.Width, Bmp.Height);
    FIndicators.AddMasked(Bmp, clSilver);
    Bmp.LoadFromResourceName(HInstance,'ANNOTNODE' );
    FIndicators.AddMasked(Bmp, clwhite);
    Bmp.LoadFromResourceName(HInstance,'ANNOTPLEINE' );
    FIndicators.AddMasked(Bmp, clSilver);
  finally
    Bmp.Free;
    bmp:=nil;
  end;
    FOldImages:=(Images As TImageList);
    Images:=FIndicators;
end;


procedure TCtnTreeView.UnLoadDefaultImages;
begin
  If assigned(FIndicators) then
  Begin
     IF FIndicators=Images then
     Images:=FOldImages;
     FIndicators.Free;
     FIndicators:=Nil;
  End;
end;


function TCtnTreeView.GetCheckMode: Boolean;
begin
  Result:=False;
  IF Not assigned(FIndicators) then EXIT;
  If not assigned(Images) then exit;
  If Images.count<3 then EXIT;
  Result:=TRUE;
end;


procedure TCtnTreeView.SetCheckMode(Value: Boolean);
begin
  If value=False then
  begin
  UnLoadDefaultImages;
  FCheckable:=False;
  end
  else
  begin
     LoadDefaultImages;
     SetImagesTreeview;
     Fcheckable:=true;
     //FullExpand;
  end;
end;


function TCtnTreeView.NodeIsChecked(Index: Integer): BOOLEAN;
begin
  Result:=False;
  if index<=0 then Exit;
  Try
    IF Items[Index].selectedIndex=IndexCoche Then
       result:=TRUE;
  except
    Exit;
  end;
end;



procedure TCtnTreeView.EditeNoeudCouleur(Sender: TCustomTreeView;
  Node: TTreeNode; State: TCustomDrawState; var DefaultDraw: Boolean);
begin
  If not assigned(Node) then exit;
  If Node.Count<>0 Then exit;
  DefaultDraw:=TRUE;
  IF (sender is TTreeView) then
    Begin
       Sender.Canvas.Font.Color:=FFonte.Color;
       Sender.Canvas.Font.Style:=FFonte.Style;
      if (cdsSelected in State) then  //Condition
        Sender.Canvas.Brush.Color:=FMarkColor;
    end;
end;

procedure TCtnTreeView.SetItemFontColor(Value: TColor);
begin
  FItemFontColor:=Value;
  FFonte.Color:=Value;
  Refresh;
end;

procedure TCtnTreeView.SetItemFontStyle(Value: TFontStyle);
begin
   FItemFontStyle:=Value;
   FFonte.Style:=[value];
   Refresh;
end;

procedure TCtnTreeView.SetMarkColor(Value: TColor);
begin
  FMarkColor:=Value;
  Refresh;
end;

procedure TCtnTreeView.RefreshSelection (Selection : TMultiSelRec);
var
  i : integer;
  j : integer;

begin
  if not Assigned (Selection) then exit;
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);
  Selection.CopyMultiSelRecTo (FSelection);

(*
  Items.BeginUpdate;
  for i := 0 to Items.Count -1 do
    Items[i].Checked := isInMultiSelRec (i,FSelection);
  Items.EndUpdate;
*)
end;

procedure TCtnTreeView.ResetSelection;
var
  i : integer;

begin
  if Assigned (FSelection) then
     FreeMultiSel (FSelection);

  Items.BeginUpdate;
  try
    for i := 0 to Items.Count-1 do
    begin
//    Items [i].Checked := false;
    end;
   finally
    Items.EndUpdate;
  end;
end;

function TCtnTreeView.GetSelection : TMultiSelRec;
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
    if NodeIsChecked (i) then
       begin
         FSelection [k] := i;
         inc (k);
         if K >= j then Break;
       end;
  Result := FSelection;
end;

function TCtnTreeView.GetSelCount : integer;
var
  i : integer;
  j : integer;

begin
  Result := 0;
  j := 0;
  for i := 0 to Items.Count-1 do
  begin
    if NodeIsChecked (i) then inc (j);
  end;
  Result := j;
end;

procedure TCtnTreeView.SelectAll;
var
  i : integer;

begin
  self.Items.BeginUpdate;
  try
    for i := 0 to Items.Count-1 do
    with Items[I] do
    begin
      selectedIndex:=IndexCoche;
      imageIndex:=IndexCoche;
    end;
  finally
    Items.EndUpdate;
  end;

end;

end.
