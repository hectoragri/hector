{ 13/11/2012 22:40:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/03/2012 20:01:49 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/11/2011 20:18:37 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/11/2010 19:20:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 15/08/2010 16:25:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{   PROJET : Objets containers
    unité CtnGrids.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit CtnGrids;

interface

uses
  Windows, SysUtils, Messages, Classes, Controls, Forms, StdCtrls,
  ExtCtrls,Graphics, Grids, Menus,clipbrd,buttons;


type
   {Ne concerne que la manière dont Les CELLULES sont remplies
   {Cells[Acol,Arow] ou Cells[ARow,ACol], Les Rows[i] et Cols[i] sont
   inchangés et toujours comptés pareil}
  TCtnOrientation=(OLeftToRight,OTopToBottom);//ORightToLeft,OBottomToTop (pas utile)
  TConcerne=(ImpAll,ImpNone,ImpRows,ImpCols);
  Tcellstyle=(csRaised,csLowered,csNone);

  TNumericInplaceEdit=Class(TInplaceEdit)
  private
    FAlignment: TAlignment;
    FDecimals: ShortInt;
    FMaxValue: Double;
    FMinValue: Double;
    FInvalidEntry: TNotifyEvent;
    FormatMask: String;
    procedure SetAlignment(Value: TAlignment);
    procedure SetDecimals(Value: ShortInt);
    procedure SetMaxValue(Value: Double);
    procedure SetMinValue(Value: Double);
    procedure InvalidEntry;
    procedure SetFormatMask;
    function GetAsFloat: Double;
    procedure SetAsFloat(Value: Double);
    function GetValue: Double;
    procedure SetValue(Value: Double);
  protected
    { Protected declarations }
    procedure DoEnter; override;
    procedure DoExit; override;
    procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    procedure DeleteSelection;
    procedure DeleteKey(Key: Word);
    procedure UpdateContents; override;
  public
    constructor Create(AOwner: TComponent); override;
    procedure CreateParams(var Params: TCreateParams); override;
    property MaxLength;
    property Alignment: TAlignment read FAlignment write SetAlignment default taRightJustify;
    property Decimals: ShortInt read FDecimals write SetDecimals default 2;
    property MaxValue: Double read FMaxValue write SetMaxValue;
    property MinValue: Double read FMinValue write SetMinValue;
    property OnInvalidEntry: TNotifyEvent read FInvalidEntry write FInvalidEntry;
    property AsFloat: Double read GetAsFloat write SetAsFloat;
    property Value: Double read GetValue write SetValue;
  end;


  TCtnStringGrid = class(TStringGrid)
  private
    FAlignment: TAlignment;
    FDecimals: ShortInt;
    FMaxValue: Double;
    FMinValue: Double;
    FReadOnly:BOOLEAN;
    FOldOptions:TGridOptions;
    FOnCut:TnotifyEvent;
    FOnCopy:TnotifyEvent;
    FOnPaste:TNotifyevent;
    FStriped:boolean;
    FstripColor:Tcolor;
    {Implace edits facultatifs}
    Flignes,FColonnes:array of Integer;
    FInplaceCtrl:Tcontrol;
    FChecks:Tconcerne;
    Fimagelist:TImageList;
    FNegStr:string;
    FposSTR:string;
    FOnRefreshGrid : TNotifyEvent;
    FInvalidEntry: TNotifyEvent;
    (* Orientation saisies *)
    FCtnOrientation:TCtnOrientation;
    FNumericEdit : boolean;
    procedure WMCut(var Message: TWMCut); message WM_CUT;
    procedure WMCopy(var Message: TWMCopy); message WM_COPY;
    procedure WMPaste(var Message: TWMPaste); message WM_PASTE;
    procedure CopyToClipboard;
    procedure CutToClipboard;
    procedure PasteFromClipboard;
    procedure UndoSelection;
    {-------}
    procedure SetReadOnly (value:boolean);
    procedure RefreshInplaces;
    procedure InvalidEntry(Sender : TObject);
    procedure SetAlignment(Value: TAlignment);
    procedure SetDecimals(Value: ShortInt);
    procedure SetMaxValue(Value: Double);
    procedure SetMinValue(Value: Double);
  protected
    procedure DrawCell(Acol,ARow:Longint;rect:TRect;state:TGridDrawState);Override;
    procedure MouseDown(Button : TMouseButton;Shift:TShiftState;X,Y:integer); override;
    Procedure KeyDown(var Key: Word; Shift: TShiftState); override;
    procedure KeyPress(var Key: Char); override;
    Procedure MouseUp(Button:TMouseButton;Shift:TShiftState;X,Y:integer); override;
    procedure KeyUp(var Key: Word; Shift: TShiftState); override;
    procedure SetStriped (value : boolean);
    Procedure SetStripColor(Value:TColor);
    Procedure SetChecks(Value:TConcerne);
    Procedure appuie(St:TObject);
    PROCEDURE ParamsBtns(S:TspeedButton;Acol,Arow:Integer);
    Procedure SetNegStr(Value:String);
    Procedure SetPosStr(Value:String);
    Procedure SetImageList(Value:TImageList);
    Procedure WashGrid;
    function CreateEditor:TinplaceEdit;Override;
    procedure DoOnRefreshGrid;
    function GetEditText(ACol, ARow: Longint): string; override;
    //comportement curseur selectionné
    procedure ProgresseCommeTableur(Sel:TgridRect);
    (*Orientation de la grille : Comportement indépendant. Les properties
    et méthodes du StrinGGridde base ne sont pas perturbées.
    "NormalLig" et "NormalCol" représentent les coordonnées exprimées dans
    la stringGrid originelle.*)
    procedure setCtnOrientation(Value:TCtnOrientation);
  public
    constructor Create(Aowner:TComponent); override;
    destructor Destroy; override;
    property InplaceEditor;
    property CtnOrientation : TCtnOrientation read FCtnOrientation write SetCtnOrientation;
    procedure ClearGrid;
    procedure DoPaste (Value: string);
    procedure SetFocus; override;
    procedure ClearSelection;
    procedure SelectionAll;
  published
    property OnRefreshGrid : TNotifyEvent read FOnRefreshGrid write FOnRefreshGrid;
    Property ReadOnly:Boolean read FReadOnly Write SetReadOnly;
    property Striped:BOOLEAN Read Fstriped Write SetStriped;
    Property StripColor : Tcolor Read Fstripcolor Write SetStripColor;
    Property checks:Tconcerne Read Fchecks Write SetChecks;
    property NegStr : string read FNegStr Write SetNegStr;
    property posStr : string read FPosStr Write SetposStr;
    property Imagelist : TImagelist Read Fimagelist Write SETImageList;
    Property OnCut:TnotifyEvent read FOnCut Write FOnCut;
    Property OnCopy:TnotifyEvent Read FOnCopy Write FOnCopy;
    Property OnPaste:TnotifyEvent read FOnPaste Write FOnPaste;
    property Alignment: TAlignment read FAlignment write SetAlignment default taRightJustify;
    property Decimals: ShortInt read FDecimals write SetDecimals default 2;
    property MaxValue: Double read FMaxValue write SetMaxValue;
    property MinValue: Double read FMinValue write SetMinValue;
    property NumericEdit: boolean read FNumericEdit write FNumericEdit;
    property OnInvalidEntry: TNotifyEvent read FInvalidEntry write FInvalidEntry;
  end;

type
  TCtnDrawGrid = class(TDrawGrid)
  end;

procedure Register;

implementation

uses
  CtnConsts,ControlTools,CtnSysTools;

(*
type
  CharSet = set of Char;
*)
(*
Const //pour faire des case..of
  COLeftToRight=1;
  COTopToBottom=2;
  CORightToLeft=3;
  COBottomToTop=4;
*)

procedure Register;
begin
  RegisterComponents ('Supplément',[TCtnStringGrid,TCtnDrawGrid]);
end;
(*
function ExtractWord(N : Byte; S : string; WordDelims : CharSet) : string;
  {-Given a set of word delimiters, return the N'th word in S}
var
  I : Word;                 {!!.12}
  Count, Len : Byte;
  SLen : integer;

begin
  Count := 0;
  I := 1;
  Len := 0;
  SLen := Length (S);
  Result := '';
//  SetLength (Result,SLen);
  while (I <= SLen) and (Count <> N) do
  begin
    {skip over delimiters}
    while (I <= SLen) and (S[I] in WordDelims) do
      Inc(I);

    {if we're not beyond end of S, we're at the start of a word}
    if I <= SLen then
      Inc(Count);

    {find the end of the current word}
    while (I <= SLen) and not(S[I] in WordDelims) do
    begin
      {if this is the N'th word, add the I'th character to Tmp}
      if Count = N then
      begin
        Inc(Len);
        Result := Result + S[I];
      end;

        Inc(I);
    end;
  end;
end;

  {routines de trt des chaînes}
Function ReadSubstring(Separ:CharSet;st:string;numero:integer):string;
VAR
 i,NbMotsLus,lgmot:integer;{i:position curseur}
 aux:string;

BEGIN
  Result := '';
  TRY
    IF (Numero<1) OR (St='') or (separ=[]) THEN
       BEGIN
         Result:='' ;
         EXIT;
       END;

    IF numero = 1 THEN
       BEGIN
         i:=1;
         While NOT ((st[i] in separ) OR (i > Length(st))) DO
          inc (i);
         result:=Copy (st,1,i-1);
         EXIT;
       END;
    i:=0;
    NbMotsLus:=0;
    While (i <= Length(st)) AND (NbMotsLus < Numero-1) DO
    BEGIN
      Inc(i);
      IF (st[i] in Separ) THEN
         begin
           Inc(NbMotsLus);
           if #13 in Separ then
              begin
                if i+1 < Length (St) then
                   if St[i+1] = #10 then
                      inc (i);
              end;
         end;
      IF NbMotslus = Numero-1 THEN
         BEGIN
           LgMot:=0;
           While NOT (st[i+LgMot+1] in separ) Do
           inc(Lgmot);
           Aux:=Copy(St,i+1,lgmot);
         END;
    END;
  result:=Aux;
  EXcept
    Result:='';
  END;
End;

Function CountSubstrings(Separ:CharSet;St:string):Integer;
VAR
  NbmotsLus,i:integer;

BEGIN
  Result := 0;
  TRY
   If separ=[] THEN
      begin
        Result:=Length(st);
        exit;
      end;
   i:=1;
   nbmotsLus:=0;
   While (i<=Length(st)) DO
   BEGIN
     IF (St[i] in Separ) AND (i<=Length(st)) THEN
        BEGIN
          Inc(NbmotsLus);
        End;
     inc(i);
   End;
   result:=NbmotsLus;
   EXCEPT
   END;
END;


Function DecryptColcount(sl,sc:Char;st:string):integer;
Var
  n1,n2:integer;
  Sc1,sc2:charset;

BEgin
  Result := 0;
  IF st='' THEN EXIT;
  sc1:=[Sl];Sc2:=[sl,sc];
  n1:=CountSubstrings(Sc1,St);
  n2:=CountSubstrings(SC2,st); {nb total}

  try
   result:=Round(N2/N1);
  except
  END;
End;

function DecryptRowcount(sl:Char;st:string):integer;
var
  cs:charSet;

BEGIN
  cs:=[sl];
  result:=CountSubstrings(cs,st);
END;

Function ChangeSeparatorChar(St:String;Ancien,Nouveau:Char):String;
Var
 i:integer;

BEGIN
  Result := Ancien;
  TRY
   i:=1;
   While i<=Length(st) DO
   BEGIN
     IF St[i]=ancien then st[i]:=nouveau;
        inc(i);
   End;
  EXCEPT
  END;
  Result:=St;
END;
*)

constructor TctnstringGrid.Create;
begin
  Inherited Create(AOwner);
  FctnOrientation := OLeftToRight; //défaut
  FOldOptions := Options;
  FReadOnly := true;
  FstripColor := clSkyBlue; //ClAqua;
  FNegStr := 'FAUX';
  FPosStr := 'VRAI';
  FChecks := ImpNone;
  fNumericEdit := true;
{$ifndef ver185}
  DrawingStyle := gdsGradient;
{$endif}
end;

destructor TCtnstringGrid.destroy;
begin
  inherited Destroy;
end;

procedure TCtnStringgrid.SetStripColor(Value:Tcolor);
begin
  FStripColor:=Value;
  Invalidate;
end;

procedure TCtnStringGrid.SetStriped(Value : boolean);
begin
  if FStriped = value then exit;
  FStriped := value;
  Invalidate;
end;

procedure TCtnStringgrid.DrawCell(Acol,ARow:Longint;rect:TRect;state:TGridDrawState);
VAR
  X,Y:INTEGER;
  s:string;

begin
  inherited DrawCell(ACol,ARow,rect,state);
  with Canvas do
  begin
    if (((Arow/2)<>Round(ARow/2)) and (FStriped=TRUE)) then
       begin
         if not ((GdSelected in State) or (GdFixed in state)) then
            begin
              Pen.Style := PsClear;
              Brush.style := Bssolid;
              Brush.color := FStripColor;
              Rectangle(Rect.left,Rect.Top,Rect.right,rect.Bottom);
            end;
         s := Cells[Acol,Arow];
         x := 2+Rect.Left;
         y := 1+Rect.Top+(Rect.Bottom-Rect.Top-TextHeight(s))div 2;
         Font.style := [FsBold];
         font.color := clred;
         TextOut(x,y,s);
         Pen.Style := psSolid;
       end;
  end;
  inherited DrawCell(ACol,ARow,rect,state);
end;

procedure TCtnStringGrid.KeyUp(var Key: Word; Shift: TShiftState);
begin
  Options:=FOldoptions;
  inherited KeyUp(key,shift);
end;

 //progression curseur (private procedure)
procedure TCtnStringGrid.ProgresseCommeTableur(sel:TgridRect);
begin

end;

procedure TCtnStringGrid.KeyDown(var Key: Word; Shift: TShiftState);
var
  Sel:TgridRect;//selection de départ

begin
  if not FReadOnly then
     begin
       if (key=VK_RETURN) then
          options:=options-[Goediting];
       if ((Key <> VK_RETURN) and (not (Char(Key) in [^V,^X,^C,^A]))) then     //Char(Ctrl-Cut)=^C
          begin
            options:=Options+[goEditing]; //pas de GoEditing pour ENTER (Chr(13))
          end;
     end;
   //Gestion comportement curseur enter
  Sel:=selection;

  case Key of
    vk_delete :
      begin
        ClearSelection;
        inherited KeyDown(Key,Shift);
        Exit;
      end;
    vk_Return : ;
  else
//  if key <> VK_RETURN then
     begin
       inherited KeyDown(Key,Shift);
       Exit;
     end;
  end;
     
  if selection.right<ColCount-1 then
     begin
       Col := Col+1;
     end
   else //descend d'une ligne...
     begin
       if selection.Bottom < RowCount-1 then //Si il reste des lg en dessous
          begin //on revient à la première colonne 1 lg + bas
            Row := Row+1;
            Col :=0;
          end
        else //si dernière ligne=>revient tout au début
          begin
            Row := 0;
            Col :=0;
          end;
     end;
   //
  inherited KeyDown(Key,Shift);
end;

procedure TCtnStringGrid.MouseUp(Button :TMouseButton;Shift:TShiftState;X,Y:integer);
begin
  if (mbLeft = Button) then  Options:=FOldOptions;
  inherited MouseUp (Button,Shift,X,Y);
end;

procedure TCtnStringGrid.MouseDown(Button :TMouseButton;Shift:TShiftState;X,Y:integer);
begin
  if (mbLeft = Button) then  Options:=Options-[GoEditing];
  inherited MouseDown (Button,Shift,X,Y);
end;

 {Rtines component}
(*
procedure TCtnStringGrid.ClearGrid;
var
  i:integer;

begin
  for i:=0 to (RowCount-1) do Rows[i].Clear;
end;
*)

procedure TCtnStringGrid.ClearGrid;
var
  i,j:integer;

begin
  for i:=0 to (RowCount-1) do
    for j := 0 to ColCount-1 do
      if numericEdit then
         cells[j,i] := '0'
       else
         cells[j,i] := '';
end;


procedure TCtnStringGrid.ClearSelection;
var
  i,j:integer;

begin
  if FReadOnly then exit;
  SendMessage(Handle, WM_CLEAR, 0, 0);
  try
    for j:=selection.Top to Selection.Bottom do
      for i:=Selection.left to Selection.Right do
      begin
       if numericEdit then
          cells[i,j]:='0'
        else
          cells[i,j]:='';
      end;
  except
  end;
end;

procedure TCtnStringGrid.SelectionAll;
var
  R: TGridRect;
  
begin
  with r do
  begin
    Left := 0+FixedCols;
    Top := 0+FixedRows;
    Right := self.ColCount-1;
    Bottom := self.RowCount -1;
  end;
  self.Selection := r;
//    Update;
end;

procedure TCtnStringGrid.CopyToClipboard;
begin
  SendMessage(Handle, WM_COPY, 0, 0);
end;

procedure TCtnStringGrid.CutToClipboard;
begin
  SendMessage(Handle, WM_CUT, 0, 0);
end;

procedure TCtnStringGrid.PasteFromClipboard;
begin
  SendMessage(Handle, WM_PASTE, 0, 0);
end;

procedure TCtnStringGrid.UndoSelection;
begin
  if FReadOnly then exit;
  SendMessage(Handle, WM_UNDO, 0, 0);
end;

procedure TCtnStringGrid.KeyPress (var Key: Char);
begin
  case (Char(Key)) of
    ^V : PasteFromClipBoard;
    ^X : CutToClipBoard;
    ^C : CopyToClipBoard;
    ^A : SelectionAll;
    ^Z : UndoSelection
  end;
  inherited KeyPress(Key);
end;

procedure TCtnStringGrid.WMCut(var Message: TWMCut);
var
  i,j:integer;
  st:String;

begin
  if FreadOnly then exit;
  try
    st:='';
    for j:=selection.Top to Selection.Bottom do
      for i:=Selection.left to Selection.Right do
      begin
        if i <> selection.Right then
           st:=st+cells[i,j]+#9
         else //Important : Caract fin de ligne/fin colonne
           st:=st+Cells[i,j]+#13+#$A;//Frt. #$D+#$A Oblig. pr copy ds QUATTRO
       if NumericEdit then
          cells[i,j]:='0'
         else
          cells[i,j]:='';
      end;
     ClipBoard.AsText := st;
  except
  end;
  if Assigned (FOnCut) then FOnCut(self);
end;

procedure TCtnStringGrid.WMCopy(var Message: TWMCopy);
var
  i,j:integer;
  st:String;

begin
  try
    st:='';
    for j := selection.Top to Selection.Bottom do
     for i := Selection.left to Selection.Right do
       if i <> selection.Right then
          st:=st+cells[i,j]+#9
        else //Important : Caract fin de ligne/fin colonne
          st:=st+Cells[i,j]+#13+#$A;//Frt. #$D+#$A Oblig. pr copy ds QUATTRO
    ClipBoard.AsText := st;
  except
  end;
end;

procedure TCtnStringGrid.WMPaste(var Message: TWMPaste);
begin
  DoPaste (ClipBoard.AsText);
end;

procedure TCtnStringGrid.DoPaste (Value: string);
var
  st,s : string;
  tp,bt,lt,rt,w,h:integer;
  Xd,Yd:Integer;
  X,Y:Integer;
  i,j : integer;

begin
  try
    if FReadOnly then exit;
    tp := selection.Top;
    bt := selection.Bottom;
    lt := Selection.left;
    rt := selection.right;
    if Value = '' then exit;

    st := Value;
    if (st[length (st)] <> #13) and (st[length (st)-1] <> #13) then
       St := st+#13;
    st := ReplaceStrStr (St,'   ',#9);
    st := ReplaceStrStr (St,'  ',#9);
    w := DecryptRowCount(#13,st);
    h := DecryptColCount(#13,#9,st); //colonne
    s := ReadSubstring([#13,#$A,#$D],st,1)+#9;
    h := DecryptColCount(#13,#9,s); //colonne dans la ligne s

    st := ReplaceStrStr (St,#$A,'');
    st := ReplaceStrStr (St,#10,'');
    if w*h=0 then exit;

(*
    if ((tp=bt) and (lt=Rt)) then
       begin
         bt:=tp+w-1;
         rt:=Lt+h-1;
       end;
*)
    Xd:=Lt;
    Yd:=Tp;
    cells[Xd,Yd] := ReadSubstring ([#9,#13,#$A,#$D],st,1);
    X:=0;
    Y:=0;

    if ((tp=bt) and (lt=Rt)) then
    for i := 1 to w do
    begin
      s := ReadSubstring([#13,#$A,#$D],st,i)+#9;
      h := DecryptColCount(#13,#9,s); //colonne dans la ligne s
      for j := 1 to h do
      begin
        cells[Xd+j-1,Yd+i-1] := ReadSubstring([#9,#13,#$A,#$D],s,j);
      end;
    end
    else
    while YD<=bt do
    begin {1}
      while Xd<=rt do
      begin {2}
        while (Y<w) do
        begin  {3}
          s := ReadSubstring([#13,#$A,#$D],st,Y+1)+#9;
          h := DecryptColCount(#13,#9,s); //colonne dans la ligne s
//          if xd>h then Break;
          while (X<h) do
          begin {4}
//            cells[Xd+X,Yd+y] := ReadSubstring([#9,#13,#$A,#$D],st,x+1+Y*h);
            cells[Xd+X,Yd+y] := ReadSubstring([#9],s,x+1);
            inc(x);
            if ((xd+X)>rt) then
               x:=h;
          end; {4}
          x:=0;
          inc(Y);
          if ((Yd+Y)>bt) then y:=w;
        end; {3}
        Xd:=Xd+h;
        X:=0;Y:=0
      end;{2}
      Yd:=yd+W;
      Xd:=lt;
      Y:=0;X:=0;
    end; {1}

  except
    exit;
  end;
  DoOnRefreshGrid;
end;

procedure TCtnStringGrid.SetReadonly(Value:Boolean);
begin
  if Value = FReadOnly then exit;
  FReadOnly := Value;
  if Value then
     Options:=Options-[Goediting]
   else
     Options:=Options+[GoEditing];
  FOldoptions:=Options;
end;

 {Inplace edits préprogrammés}
PROCEDURE TCtnstringgrid.Appuie(St:TObject);
VAR
  str:String;
  i,j:Integer;

 BEGIN
    If Not (st is TspeedButton) then exit;
    str:=(St as TsPeedButton).Hint;
    i:=strToInt(Copy(Str,1,Pos(',',Str)-1));
    j:=strToInt(Copy(Str,Pos(',',str)+1,255));
    (St as TspeedButton).Glyph:=NIL;
    IF (St AS TspeedButton).down=TRUE THEN
    BEGIN
    If assigned(Fimagelist) THEN
    FimageList.getBitmap(1,(St As TspeedButton).glyPh) ELSE
    BEGIN
       (St as tSpeedbutton).caption:=Negstr;
       (ST as TSpeedButton).Font.Color:=ClGray;
    END;
    Cells[i,j]:=NegStr;
    END ELSE
    BEGIN
    If assigned(Fimagelist) THEN
    FImageList.getBitMap(0,(St as TSpeedbutton).Glyph) ELSE
    BEGIN
       (St as tSpeedbutton).caption:=PosStr;
       (ST as TSpeedButton).Font.Color:=ClBlack;
    End;
    cells[i,j]:=PosStr; {Valeur positive}
    END;
 END;


procedure Tctnstringgrid.ParamsBtns(S:TspeedButton;Acol,Arow:Integer);
begin
  if Cells[Acol,ARow] = Negstr then
     begin
        S.Down := true;
        if Assigned (Fimagelist) then
           begin
             FImagelist.GetBitMap(1,S.Glyph);
             S.Caption:='';
           end
         else
           begin
             S.Caption := Negstr;
             S.Font.Color := ClGray;
           end;
     end
   else {si<>de la châine négative}
     begin
       S.Down := false;
       if Assigned(Fimagelist) then
          begin
            FImagelist.GetBitmap(0,S.Glyph);
            S.Caption:='';
          end
        else
          begin
            S.Caption:=PosStr;
            S.Font.Color:=ClBlack;
          end;
     end;
end;

 {ote les inplace Edits}
procedure TctnStringgrid.WashGrid;
var
  i:integer;

begin
  i := ControlCount;
  if i = 0 then exit;
  repeat
    Dec(i);
    if controls[i] is TspeedButton then
      (Controls[i] as tspeedButton).Free;
  until i=0;
  font.color:=ClBlack;
end;


 PROCEDURE TctnStringgrid.SetChecks(Value:TConcerne);
 VAR
  i,j,k:Integer;
  r:Trect;
 begin
  Fchecks:=Value;
  Case FChecks OF
  ImpAll,ImpRows,ImpCols:BEGIN   {'Tout ou rien' Provisoire}
  Washgrid; {nettoie tout}
  k:=0;
  font.color:=ClWhite;
   FOR i:=0 TO ColCount-1 DO
     FOR j:=0 TO RowCount-1 DO
     BEGIN
        inc(k);
        r:=Cellrect(i,j);
        FInplaceCtrl:=TspeeDButton.create(Self);
        FInplaceCtrl.hint:=IntTostr(i)+','+intTostr(j);
       (FInplaceCtrl as TSpeedButton).flat:=TRUE;
       (FInplaceCtrl as TSpeedButton).Onclick:=Appuie;
        FInplaceCtrl.parent:=self;
        FInplaceCtrl.visible:=True;
        FInplaceCtrl.boundsrect:=r;
       (FInplaceCtrl as TSpeedButton).AllowallUp:=TRUE;
       (FInplaceCtrl As TspeedButton).GroupIndex:=k;
       ParamsBtns((FInplaceCtrl as TspeedButton),i,j);
     END;
     END;
     ImpNone:Begin
               WashGrid;
             END;
      END; {fin de case..OF}
end;

procedure TCtnStringgrid.SetNegStr (value : string);
begin
  if (value=NegStr) or (value=PosStr) then exit;
  FNegStr:=Value;   {valeur de la chaîne signifiant 'False'}
  RefreshInplaces;
end;

procedure TctnStringgrid.SetposStr (Value : string);
begin
  if (value=NegStr) or (value=PosStr) then exit;
  FPosStr:=Value;   {valeur de la chaîne signifiant 'False'}
  RefreshInplaces;
end;

procedure TCtnStringGrid.setImageList(Value:TImageList);
begin
  try
    FImagelist:=Value;
    refreshInplaces;
  except
  end;
end;

procedure TCtnStringgrid.RefreshInplaces;
begin
  if ControlCount = 0 then exit;
  setChecks(Checks);
end;

function TCtnStringGrid.CreateEditor: TInplaceEdit;
begin
  if FNumericEdit then
     begin
       Result := TNumericInplaceEdit.Create(self);
       TNumericInplaceEdit(Result).OnInvalidEntry := InvalidEntry;
     end
   else
     Result := inherited CreateEditor;
end;

procedure TCtnStringGrid.SetAlignment(Value: TAlignment);
begin
  if FAlignment <> Value then
  begin
    FAlignment := Value;
    if Assigned (InplaceEditor) then
       if InplaceEditor is TNumericInplaceEdit then
          TNumericInplaceEdit(InplaceEditor).Alignment := Value;
       DoOnRefreshGrid;
  end;
end;

procedure TCtnStringGrid.SetDecimals(Value: ShortInt);
begin
  if FDecimals <> Value then
    if Value < 0 then
      Value := 0;
    if Value > 9 then
      Value := 9;
    begin
      FDecimals := Value;
       if Assigned (InplaceEditor) then
          if InplaceEditor is TNumericInplaceEdit then
             TNumericInplaceEdit(InplaceEditor).Decimals := Value;
       DoOnRefreshGrid;
    end;
end;

procedure TCtnStringGrid.SetMaxValue(Value: Double);
begin
  if FMaxValue <> Value then
     begin
       FMaxValue := Value;
       if Assigned (InplaceEditor) then
          if InplaceEditor is TNumericInplaceEdit then
             TNumericInplaceEdit(InplaceEditor).MaxValue := Value;
       DoOnRefreshGrid;
     end;
end;

procedure TCtnStringGrid.SetMinValue(Value: Double);
begin
  if FMinValue <> Value then
     begin
       FMinValue := Value;
       if Assigned (InplaceEditor) then
          if InplaceEditor is TNumericInplaceEdit then
             TNumericInplaceEdit(InplaceEditor).MinValue := Value;
       DoOnRefreshGrid;
     end;
end;

procedure TCtnStringGrid.DoOnRefreshGrid;
begin
  if Assigned (FOnRefreshGrid) then
     FOnRefreshGrid (self);
end;

function  TCtnStringGrid.GetEditText(ACol, ARow: Longint): string;
begin
  Result := inherited GetEditText (ACol,ARow);
end;

procedure TCtnStringGrid.SetFocus;
var
  F : TForm;

begin
  inherited SetFocus;
  F := GetActiveForm (self);
  if Assigned (F) then
     SendMessage (F.Handle,WM_EnterControl,0,longint(Handle));
end;

procedure TCtnStringGrid.InvalidEntry(Sender : TObject);
begin
  if assigned(FInvalidEntry) then
    FInvalidEntry(Sender);
end;

{TNumericInplaceEdit}
constructor TNumericInplaceEdit.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  FAlignment := taRightJustify;
  FDecimals := 2;
  FMaxValue := 999;
  FMinValue := 0;
  if AOwner is TCtnStringGrid then
     begin
       FDecimals := TCtnStringGrid (AOwner).Decimals;
       FMaxValue := TCtnStringGrid (AOwner).MaxValue;
       FMinValue := TCtnStringGrid (AOwner).MinValue;
     end;
  SetFormatMask;
end;

procedure TNumericInplaceEdit.SetFormatMask;
begin
  if FDecimals = 0 then
    FormatMask := '0'
  else
    FormatMask := '0.'+StringOfChar('0', FDecimals);
  Text := FormatFloat(FormatMask, AsFloat);
end;

procedure TNumericInplaceEdit.SetAlignment(Value: TAlignment);
begin
  if FAlignment <> Value then
  begin
    FAlignment := Value;
    RecreateWnd;
  end;
end;

procedure TNumericInplaceEdit.SetDecimals(Value: ShortInt);
begin
  if FDecimals <> Value then
    if Value < 0 then
      Value := 0;
    if Value > 9 then
      Value := 9;
    begin
      FDecimals := Value;
      SetFormatMask;
    end;
end;

procedure TNumericInplaceEdit.SetMaxValue(Value: Double);
begin
  if FMaxValue <> Value then begin
    FMaxValue := Value;
  end;
end;

procedure TNumericInplaceEdit.SetMinValue(Value: Double);
begin
  if FMinValue <> Value then begin
    FMinValue := Value;
  end;
end;

function TNumericInplaceEdit.GetAsFloat: Double;
begin
  Result := 0;
  if Text = '' then exit;
  Result := StrToFloat(Text);
end;

procedure TNumericInplaceEdit.SetAsFloat(Value: Double);
begin
  Text := FormatFloat(FormatMask, Value);
end;

procedure TNumericInplaceEdit.InvalidEntry;
begin
  if assigned(FInvalidEntry) then
    FInvalidEntry(Self);
end;

procedure TNumericInplaceEdit.DoEnter;
begin
  { Need this since AutoSelect has no effect for multi-line controls }
  if AutoSelect and not (csLButtonDown in ControlState) then
    SelectAll;
  inherited DoEnter;
end;

procedure TNumericInplaceEdit.DoExit;
begin
  if FMinValue <> FMaxValue then
    if (AsFloat < FMinValue) or (AsFloat > FMaxValue) then
      InvalidEntry;
  inherited DoExit;
end;

procedure TNumericInplaceEdit.KeyDown(var Key: Word; Shift: TShiftState);
  procedure SendToParent;
  begin
    TCtnStringGrid (Grid).KeyDown(Key, Shift);
    Key := 0;
  end;

begin
  if not ReadOnly then        // Added 26.03.97
  case Key of
    VK_DELETE :
    begin
      if SelLength > 0 then
        DeleteSelection
      else
        DeleteKey(VK_DELETE);
      { "Eat" the keystroke here to prevent default handling }
      Key := 0;
    end;
    VK_RETURN :
    begin
      SendToParent;
    end;
  end;
  inherited KeyDown(Key, Shift);
end;

procedure TNumericInplaceEdit.KeyPress(var Key: Char);
var
  X: Integer;
  N: Boolean;
  T : string;
  V : double;

begin
  inherited KeyPress(Key);
  if ReadOnly then            // Added 26.03.97
    exit;
  { Ctrl C, V and X. }
  if Key in [#3, #22, #24] then
    exit;
  if Key = FormatSettings.DecimalSeparator then
    SelLength := 0
  else
    DeleteSelection;

  N := (Pos('-', Text) > 0);
  { Only accept 0, 1, 2, 3, 4, 5, 6, 7, 8, 9, -, decimal separator and backspace }
  if Not (Key in ['0'..'9', FormatSettings.DecimalSeparator, '-', #3, #8, #22, #24]) Then
    Key := #0;
  if (Key = FormatSettings.DecimalSeparator) and (FDecimals = 0) then
    { Is decimal separator pressed and no decimals? }
    Key := #0;
  if Key = '-' then
     begin
       X := SelStart;
       if Pos('-', Text) = 0 then
          begin
            Text := '-' + Text;
            SelStart := X + 1;
          end
        else
          begin
            Text := Copy(Text, 2, Length(Text) - 1);
            SelStart := X - 1;
          end;
       Key := #0;
     end;
  if (SelStart = Length(Text)) and (Key <> #8) and (Key <> FormatSettings.DecimalSeparator) and (FDecimals > 0) then
    Key := #0;
  if Key = FormatSettings.DecimalSeparator then
     begin
      { Decimal separator is pressed }
      SelStart := Length(Text) - FDecimals;
      Key := #0;
     end;
  if N and (SelStart = 0) then
    { Don't overwrite - }
    SelStart := 1;
  if Key <> #0 then
    if Key = #8 then
       begin
         if SelLength > 0 then
            DeleteSelection
           else
            DeleteKey(VK_BACK);
         { "Eat" the keystroke here to prevent default handling }
         Key := #0;
       end
     else
       if FDecimals = 0 then
          begin
            { No decimals }
            if (SelStart <= 2) and (Copy(Text, 2, 1) = '0') and N  then
               begin
                 { Overwrite zero when negative }
                 SelStart := 1;
                 SelLength := 1;
               end
             else
               if (SelStart <= 1) and (Copy(Text, 1, 1) = '0') then
                  begin
                    { Overwrite zero when not negative }
                    SelStart := 0;
                    SelLength := 1;
                  end;
          end
        else
          begin
            { Decimals }
            if (SelStart <= 2) and (Copy(Text, 2, 1) = '0') and N then
               begin
                 { Overwrite zero when negative }
                 SelStart := 1;
                 SelLength := 1;
               end
             else
               if (SelStart <= 1) and (Copy(Text, 1, 1) = '0') then
                  begin
                    { Overwrite zero when not negative }
                    SelStart := 0;
                    SelLength := 1;
                  end
                else
                  if SelStart >= (Length(Text) - FDecimals) then
                     { Overwrite decimals }
                     SelLength := 1
                   else
                     if SelStart < (Length(Text) - FDecimals) - 1 then
                        { Overwrite digit if left of decimal point }
                        SelLength := 1;
          end;

  if MaxValue <> 0 then
     begin
        T := Text+Key;
        V := 0;
        try
          V := StrToFloat(T);
        except
        end;
        if V > MaxValue then
          Key := #0;
     end;
end;

procedure TNumericInplaceEdit.DeleteSelection;
var
  X: Integer;
  Y: Integer;
begin
  Y := Length(SelText);
  SelStart := SelStart + Y;
  for X:= 1 to Y do begin
    DeleteKey(VK_BACK);
  end;
end;

procedure TNumericInplaceEdit.DeleteKey(Key: Word);
var
  P: Integer;
  N: Boolean;
begin
  { Always delete character to the left of P }
  if Key = VK_DELETE then
    P := SelStart + 1
  else
    P := SelStart;
  N := (Pos('-', Text) > 0);
  if (P = 0) or (P = Length(Text) + 1) then
    { Can't delete non-existent character }
    exit;
  if FDecimals = 0 then begin
    { No decimals }
    if (P = 2) and (Length(Text) = 2) and N then begin
      { Reset only digit to 0 when negative - no decimals}
      Text := '-0' + Copy(Text, 3, Length(Text) - 2);
      SelStart := 1;
    end else if (P = 1) and (Length(Text) = 1) then begin
      { Reset only digit to 0 - no decimals }
      Text := '0' + Copy(Text, 2, Length(Text) - 1);
      SelStart := 1;
    end else begin
      Text := Copy(Text, 1, P - 1) + Copy(Text, P + 1, Length(Text) - P);
      SelStart := P - 1;
    end
  end else begin
    { Decimals }
    if P > (Length(Text) - FDecimals) then begin
      { Delete decimal - reset to 0 }
      Text := Copy(Text, 1, P - 1) + Copy(Text, P + 1, Length(Text) - P) + '0';
      SelStart := P - 1;
    end else if (P = (Length(Text) - FDecimals)) then
      { Not possible to delete decimal point }
      if Key = VK_DELETE then
        SelStart := (Length(Text) - FDecimals)
      else
        SelStart := (Length(Text) - FDecimals) - 1
    else if (P = 2) and (P = (Length(Text) - FDecimals) - 1) and N then begin
      { Reset only digit to 0 when negative }
      Text := '-0' + Copy(Text, 3, Length(Text) - 2);
      SelStart := 1;
    end else if (P = 1) and (P = (Length(Text) - FDecimals) - 1) then begin
      { Reset only digit to 0 }
      Text := '0' + Copy(Text, 2, Length(Text) - 1);
      SelStart := 1;
    end else if P > 0 then begin
      { Delete digit left of decimal point }
      Text := Copy(Text, 1, P - 1) + Copy(Text, P + 1, Length(Text) - P);
      SelStart := P - 1;
    end;
  end;
end;

function TNumericInplaceEdit.GetValue: Double;
begin
  Result := StrToFloat(EditText);
end;

procedure TNumericInplaceEdit.SetValue(Value: Double);
begin
  EditText := FormatFloat(FormatMask, Value);
end;

procedure TNumericInplaceEdit.UpdateContents;
var
  st:String;
begin
  Value := 0;
  try
    St:=TCtnStringGrid(Grid).GetEditText(TCtnStringGrid(Grid).Col, TCtnStringGrid(Grid).Row);
    if trim(St)='' then st:='0';
    Value := StrToFloat (st);
  except
  end;
  MaxLength := TCtnStringGrid(Grid).GetEditLimit;
end;

procedure TNumericInplaceEdit.CreateParams(var Params: TCreateParams);
const
  Alignments: array[TAlignment] of Word = (ES_LEFT, ES_RIGHT, ES_CENTER);
begin
  inherited CreateParams(Params);
  Params.Style := Params.Style or ES_MULTILINE or Alignments[FAlignment];
end;

(*
  TBSSGrid = class(TStringGrid)
  private
    { Private declarations }
    Fcellstyle:Tcellstyle;
    procedure setcellstyle(value:Tcellstyle);
  protected
    { Protected declarations }
    procedure DrawCell(ACol, ARow: Longint;ARect: TRect; AState: TGridDrawState); override;
  public
    { Public declarations }
    gridrow:longint;
    constructor Create(AOwner : TComponent); override;
    destructor destroy; override;
  published
    { Published declarations }
    property Cellstyle:tcellstyle read fcellstyle write setcellstyle;
  end;

constructor TBSSGrid.Create(AOwner : TComponent);
begin
inherited Create(AOwner);
color:=clSilver;
cellstyle:=csnone;
end;

procedure TBSSGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var p1,p2:Tcolor;

procedure drawrect;
begin
with ARect do
  begin
  Canvas.Pen.Color :=p1 ;
  Canvas.PolyLine([Point(Left+1, Bottom - 1), Point(Left+1, Top), Point(Right, Top)]);
  Canvas.Pen.Color :=p2;
  Canvas.PolyLine([Point(Left+1, Bottom - 1), Point(right,bottom-1), Point(Right, Top)]);
  end;
end;

procedure cellraised;
begin
p1:=clWindow;
p2:=clBtnShadow;
drawrect;
end;

procedure celllowered;
begin
p2:=clBtnShadow;
p1:=clWindow;
drawrect;
end;

begin
inherited DrawCell(ACol, ARow,ARect,AState);
gridrow:=row;
  case fcellstyle of
  csraised:       cellraised;
  cslowered:      celllowered;
  end
end;


procedure TBSSGrid.Setcellstyle(Value:Tcellstyle);
begin
if (fcellstyle<>value) then fcellstyle:=value;
if (csDesigning in componentstate) then invalidate;
end;


destructor TBSSGrid.destroy;
begin
inherited destroy;
end;


*)

    //*********************************************************
    //                       Orientation
    //*********************************************************

procedure TCtnStringGrid.setCtnOrientation(Value: TCtnOrientation);
var
  old,new:integer;
  L : TStringList;

  Procedure TransposeGrid;//échange lignes et cols en gardant les indices
  var
     i,j:Integer;
     oldRowCount,oldColCount:Integer;
     lig,col : integer;
     k : integer;
     max:integer;
     aux:string;
     auxR:Tlist;

  begin
    L := TStringList.Create;
    try
      for i := 0 to RowCount-1 do
        for j := 0 to ColCount-1 do
          L.Add (Cells[j,i]);

      OldColCount := ColCount;
      OldRowCount := rowCount;

      case FCtnOrientation of
        OLeftToRight : // passe en oTopToBottom
          begin
            RowCount := ColCount;
            ColCount := OldRowCount;
            for i := 0 to RowCount-1 do
              for j := 0 to ColCount-1 do
              begin
                k := OldColcount*(OldRowCount-j-1)+i;
                try
                  Cells[j,i] := L[k];
                except
                end;
              end;
          end;
        OTopToBottom : // passe en oLeftToRight
          begin
            RowCount := ColCount;
            ColCount := OldRowCount;
            for i := 0 to RowCount-1 do
              for j := 0 to ColCount-1 do
              begin
                k := OldColcount*(j)+(oldColCount-i-1);
                try
                  Cells[j,i] := L[k];
                except
                end;
              end;
          end;
      end;

    finally
      L.Free;
    end;
  end;

begin
  if Value = FCtnOrientation then exit;

  TransposeGrid;
  FCtnOrientation := Value;
end;

end.
