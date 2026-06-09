{ 28/11/2010 19:20:14 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/11/2010 23:15:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/11/2010 00:20:12 (GMT+1:00) > [escriou2] checked in   }
unit uFormGrille;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, IniManager, ComCtrls, ToolWin, StdCtrls, Wizard, ExtCtrls, Grids,
  ObjetsBlocDefEssai, CtnGrids, JvExExtCtrls, JvNetscapeSplitter;

type
  TformGrille = class(TForm)
    IniManager: TIniManager;
    Panel2: TPanel;
    Wizard1: TWizard;
    BarreTitre: TLabel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    Grille: TCtnStringGrid;
    PanelListeTitreDonnees: TPanel;
    JvNetscapeSplitter1: TJvNetscapeSplitter;
    ListeTitreDonnees: TCtnStringGrid;
    procedure ToolButton1Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure GrilleDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect;
      State: TGridDrawState);
    procedure GrilleKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Déclarations privées }
//    ListeTitre,ListeValeur : TStringList;
  public
    { Déclarations publiques }
    Essai : TCtnDefEssai;
    procedure AffichePlanVisite (ListeTitre,ListeValeur : TStringList);
  end;


implementation

{$R *.dfm}

uses
  uMessages,CtnConsts,CtnSysTools,Constantes;

procedure TformGrille.FormCreate(Sender: TObject);
begin
  IniManager.NomSection := self.Name;
  IniManager.InitOwnerForm;
//  ListeTitre := TStringList.Create;
//  ListeValeur := TStringList.Create;
end;

procedure TformGrille.FormDestroy(Sender: TObject);
begin
  IniManager.SaveOwnerForm;
  IniManager.Close;
//  ListeTitre.Free;
//  ListeValeur.Free;
end;

procedure TformGrille.FormShow(Sender: TObject);
begin
  IniManager.Open;

end;

procedure TformGrille.GrilleDrawCell(Sender: TObject; ACol, ARow: Integer;Rect: TRect; State: TGridDrawState);
begin
  with Sender as TStringGrid do with Canvas do
  begin
    { Sélection de la couleur de fond }
    if gdFixed in State then
      Brush.Color := clBtnFace
    else if gdSelected in State then
            Brush.Color := clNavy
          else Brush.Color := color;

    { Dessin du fond }
    FillRect(Rect);

    { Sélection de la couleur de texte }
    if gdSelected in State then
      SetTextColor(Canvas.Handle,clWhite)
    else SetTextColor(Canvas.Handle,clBlack);

    { Dessin du texte en utilisant la fonction API }
    DrawText(Canvas.Handle, PChar(Cells[ACol,ARow]), -1, Rect ,DT_NOPREFIX or DT_WORDBREAK );
  end;
end;

procedure TformGrille.GrilleKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
(*
  if Key = VK_RETURN then
    Grille.Cells[Grille.Col, Grille.Row] := Grille.Cells[Grille.Col, Grille.Row] + sLineBreak;
*)
end;

procedure TformGrille.ToolButton1Click(Sender: TObject);
begin
   SendMessage(Application.MainForm.Handle,WM_RETIREPAGE,0,0);
   Release;
end;

procedure TformGrille.AffichePlanVisite (ListeTitre,ListeValeur : TStringList);
var
  ILIG        : byte;
  gLIG        : byte;
  JCOL        : byte;
  KLIG        : byte;
  LDON        : byte;
  NDON        : integer;
  NbLigneDon  : integer;
  offset      : integer;

function ChercheRepNiv(NoD,Rep,Niv,offset : longint) : string;
var
  i : integer;
  slig,scol : integer;
  snod : integer;
  s : string;

begin
  Result := '';
  for i := 0+offSet to ListeValeur.Count-1 do
  begin
    s := ListeValeur[i];
    try
      snod := StrToInt(ExtractWord(1,S,[';']));
      slig := StrToInt(ExtractWord(2,S,[';']));
      scol := StrToInt(ExtractWord(3,S,[';']));
      if (rep=slig) and (niv=scol) and (NoD=sNod) then
         begin
           Result := ExtractWord(4,S,[';']);
           exit;
         end;
    except
    end;
  end;
  if Result = '' then Result := 'NA';
  end;

begin
  with Essai,Description  do
  begin
    Grille.RowCount := Essai.NombreLignes;
    Grille.ColCount := Essai.NombreColonnes;

    NbLigneDon := ListeTitre.Count;
    OffSet := 0;
    BarreTitre.Caption := BarreTitre.Caption +'    Légende : Moyenne objet / % témoins / Valeur parcelle / Résidu';

    with ListeTitreDonnees do
    begin
      Colwidths[0] := 300;
      cells[0,0] := 'Données';
      Colwidths[1] := 80;
      cells[1,0] := 'Unité';
      Colwidths[2] := 80;
      cells[2,0] := 'Date';
      Colwidths[3] := 80;
      cells[3,0] := 'Etr';
      Colwidths[4] := 80;
      cells[4,0] := 'Risque';
      RowCount := ListeTitre.Count+1;
      ReadOnly := false;
      SelectionAll;
      DoPaste (ListeTitre.Text+crlf);
      ReadOnly := true;
    end;
    grille.DefaultRowHeight := 18*2+18*ListeTitre.Count;
    for JCOL := 1 to Colonnes do
    begin
      for ILIG := 1 to Lignes do
      begin
        glig := Grille.RowCount-ilig;
        Grille.Cells[jcol-1,glig]:= ValeurForm (0,ILIG*100+JCOL);
      end;

      for KLIG := FacteursControles downto 1 do
      begin
        for ILIG := 1 to Lignes do
        begin
          if ParcellesUtiles [ILIG,JCOL] then
             begin
               glig := Grille.RowCount-ilig;
               Grille.Cells[jcol-1,glig]:= NomNiveauFacteur (KLIG,NiveauFacteur [KLIG,ILIG,JCOL])+crlf+Grille.Cells[jcol-1,glig];
             end;
        end;

        for ldon := ListeTitre.Count downto 1 do
        begin
          ndon := ListeTravail.GetSelOrdre (ldon);
          for ILIG := 1 to Lignes do
          begin
            if ParcellesUtiles [ILIG,JCOL] then
               begin
                 glig := Grille.RowCount-ilig;
                 Grille.Cells[jcol-1,glig]:= ChercheRepNiv(ndon,NiveauFacteur [0,ILIG,JCOL],NiveauFacteur [KLIG,ILIG,JCOL],offset)+crlf+Grille.Cells[jcol-1,glig];
               end;
          end;
        end;

      end;
    end;
  end; {with}
end;


end.


procedure TForm1.StringGrid1DrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  with Sender as TStringGrid do with Canvas do
  begin
    { Sélection de la couleur de fond }
    if gdFixed in State then
      Brush.Color := clBtnFace
    else if gdSelected in State then
            Brush.Color := clNavy
          else Brush.Color := clWhite;

    { Dessin du fond }
    FillRect(Rect);

    { Sélection de la couleur de texte }
    if gdSelected in State then
      SetTextColor(Canvas.Handle,clWhite)
    else SetTextColor(Canvas.Handle,clBlack);

    { Dessin du texte en utilisant la fonction API }
    DrawText(Canvas.Handle, PChar(Cells[ACol,ARow]), -1, Rect ,DT_NOPREFIX or DT_WORDBREAK );
  end;
end;

// debut
type
  TAlignementVertical=(alVTop,alVCenter,alVBottom);
  TAlignementHorizontal=(alHLeft,alHCenter,alHRight);
  TJustification=(JustLeft,JustCenter,JustRight);
  procedure DessineTexteMultiligne(AString:string;ACanvas:TCanvas;ARect: TRect;
                       AlignementHorizontal:TAlignementHorizontal;
                       AlignementVertical:TAlignementVertical;
                       TextJustification:TJustification);

//Voir FAQ Delphi de www.developpez.com pour cette fonction :
//URL : http://delphi.developpez.com/faq/?page=typechaine#dimensionstexte
Function TextSize(Phrase : string; Police : TFont = nil) : TPoint;
var
  DC: HDC;
  X: Integer;
  Rect: TRect;
  C : TBitmap;
begin
  C := TBitmap.create;
  if police <> nil then  C.canvas.Font := police;

    Rect.Left := 0;
    Rect.Top:=0;
    Rect.Right:=0;
    Rect.Bottom:=0;
    DC := GetDC(0);
    C.Canvas.Handle := DC;
    DrawText(C.Canvas.Handle, PChar(Phrase), -1, Rect, (DT_EXPANDTABS or DT_CALCRECT));
    C.Canvas.Handle := 0;
    ReleaseDC(0, DC);
    result.X:=Rect.Right-Rect.Left;
    result.Y:=Rect.Bottom-Rect.Top;
    C.Free;
end;

//Notre procedure d'affichage de texte multiligne
procedure DessineTexteMultiligne(AString: string;ACanvas:TCanvas;ARect: TRect;
                       AlignementHorizontal:TAlignementHorizontal;
                       AlignementVertical:TAlignementVertical;
                       TextJustification:TJustification);
var
  AHeight,AWidth:integer;
  Rect,oldClipRect:TRect;
  ATop,ALeft,H,W:Integer;
  AText:string;
  JustificationDuTexte:Integer;
  MyRgn:HRGN;
begin
  with ACanvas do
  begin
    Lock;
    AHeight:=ARect.Bottom-ARect.Top;

    AWidth:=ARect.Right-ARect.Left;
    //on calcule la taille du rectangle dans lequel va tenir le texte
    W:=TextSize(AString,ACanvas.Font).X;
    H:=TextSize(AString,ACanvas.Font).Y;

    //on calcule la position (Haut,Gauche) du rectangle dans lequel va tenir le texte
    //en fonction de l'alignement horizontal et vertical choisi
    ATop:=ARect.Top;
    ALeft:=ARect.Left;


    case AlignementVertical of
      alVBottom : ATop:=ARect.Bottom-H;
      alVCenter : ATop:=ARect.Top+((AHeight-H) div 2);
      alVTop    : ATop:=ARect.Top;
    end;

    case AlignementHorizontal of
      alHLeft  : ALeft:=ARect.Left;
      alHCenter: ALeft:=ARect.Left+(AWidth-W) div 2;
      alHRight : ALeft:=ARect.Right-W;
    end;

    //Fin du calcul du rectangle, on met le resultat dans Rect
    Rect:=Bounds(ALeft,ATop,W,H);

    //On remplit le rectangle de la zone sinon on voit le texte que delphi à dessiné
    FillRect(ARect);

    //On détermine les paramètres de justification à passer à Windows
    case TextJustification of
      JustLeft  : JustificationDuTexte:=DT_LEFT;
      JustCenter: JustificationDuTexte:=DT_CENTER;
      JustRight : JustificationDuTexte:=DT_RIGHT;
    end;

    //Si le texte est plus grand que notre zone, on prend cette précaution (Clipping)
    with ARect do MyRgn :=CreateRectRgn(Left,Top,Right,Bottom);
    SelectClipRgn(Handle,MyRgn);

    //On dessine le texte
    DrawText(Handle,PChar(AString),-1,Rect,JustificationDuTexte or DT_NOPREFIX or DT_WORDBREAK );

    //On a plus besoin de la zone de clipping
    SelectClipRgn(Handle,0);
    DeleteObject(MyRgn);
    Unlock;
  end;
end;

//

procedure TVDBControlGrid.DrawCell(ACol, ARow: Longint; ARect: TRect; AState: TGridDrawState);
var
  FrameOffs: Byte;

  function RowIsMultiSelected: Boolean;
  var
    Index: Integer;
  begin
    Result := (dgMultiSelect in Options) and Datalink.Active and
      SelectedRows.Find(Datalink.Datasource.Dataset.Bookmark, Index);
  end;

  procedure DrawTitleCell(ACol, ARow: Integer; Column: TColumn; var AState: TGridDrawState);
  const
    ScrollArrows: array [Boolean, Boolean] of Integer =
      ((DFCS_SCROLLRIGHT, DFCS_SCROLLLEFT), (DFCS_SCROLLLEFT, DFCS_SCROLLRIGHT));
  var
    MasterCol: TColumn;
    TitleRect, TextRect, ButtonRect: TRect;
    I: Integer;
    InBiDiMode: Boolean;
  begin
    TitleRect := CalcTitleRect(Column, ARow, MasterCol);

    if MasterCol = nil then
    begin
      Canvas.FillRect(ARect);
      Exit;
    end;

    Canvas.Font := MasterCol.Title.Font;
    Canvas.Brush.Color := MasterCol.Title.Color;
    if [dgRowLines, dgColLines] * Options = [dgRowLines, dgColLines] then
      InflateRect(TitleRect, -1, -1);
    TextRect := TitleRect;
    I := GetSystemMetrics(SM_CXHSCROLL);
    if ((TextRect.Right - TextRect.Left) > I) and MasterCol.Expandable then
    begin
      Dec(TextRect.Right, I);
      ButtonRect := TitleRect;
      ButtonRect.Left := TextRect.Right;
      I := SaveDC(Canvas.Handle);
      try
        Canvas.FillRect(ButtonRect);
        InflateRect(ButtonRect, -1, -1);
        IntersectClipRect(Canvas.Handle, ButtonRect.Left,
          ButtonRect.Top, ButtonRect.Right, ButtonRect.Bottom);
        InflateRect(ButtonRect, 1, 1);
        { DrawFrameControl doesn't draw properly when orienatation has changed.
          It draws as ExtTextOut does. }
        InBiDiMode := Canvas.CanvasOrientation = coRightToLeft;
        if InBiDiMode then { stretch the arrows box }
          Inc(ButtonRect.Right, GetSystemMetrics(SM_CXHSCROLL) + 4);
        DrawFrameControl(Canvas.Handle, ButtonRect, DFC_SCROLL,
          ScrollArrows[InBiDiMode, MasterCol.Expanded] or DFCS_FLAT);
      finally
        RestoreDC(Canvas.Handle, I);
      end;
    end;
    with MasterCol.Title do
      WriteText(Canvas, TextRect, FrameOffs, FrameOffs, Caption, Alignment,
        IsRightToLeft);
    if [dgRowLines, dgColLines] * Options = [dgRowLines, dgColLines] then
    begin
      InflateRect(TitleRect, 1, 1);
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_BOTTOMRIGHT);
      DrawEdge(Canvas.Handle, TitleRect, BDR_RAISEDINNER, BF_TOPLEFT);
    end;
    AState := AState - [gdFixed];  // prevent box drawing later
  end;

var
  OldActive: Integer;
  Indicator: Integer;
  Highlight: Boolean;
  Value: string;
  DrawColumn: TColumn;
  MultiSelected: Boolean;
  ALeft: Integer;
  FTitleOffset : integer;
  FIndicatorOffset : integer;
  OldARow,OldACol : integer;
  OldARect : TRect;

begin
  OldARow := ARow;
  OldARect := ARect;
  OldACol := ACol;

  if csLoading in ComponentState then
  begin
    Canvas.Brush.Color := Color;
    Canvas.FillRect(ARect);
    Exit;
  end;
  FTitleOffset := 0;
  if dgTitles in Options then
  begin
    FTitleOffset := 1;
  end;
  FIndicatorOffset := 0;
  if dgIndicator in Options then
    Inc(FIndicatorOffset);

  Dec(ARow, FTitleOffset);
  Dec(ACol, FIndicatorOffset);

  if (gdFixed in AState) and ([dgRowLines, dgColLines] * Options =
    [dgRowLines, dgColLines]) then
  begin
    InflateRect(ARect, -1, -1);
    FrameOffs := 1;
  end
  else
    FrameOffs := 2;

  if (gdFixed in AState) and (ACol < 0) then
  begin
    Canvas.Brush.Color := FixedColor;
    Canvas.FillRect(ARect);
    if Assigned(DataLink) and DataLink.Active  then
    begin
      MultiSelected := False;
      if ARow >= 0 then
      begin
        OldActive := DataLink.ActiveRecord;
        try
          Datalink.ActiveRecord := ARow;
          MultiSelected := RowIsMultiselected;
        finally
          Datalink.ActiveRecord := OldActive;
        end;
      end;
      if (ARow = DataLink.ActiveRecord) or MultiSelected then
      begin
        inherited DrawCell (OldACol, OldARow,OldARect,AState);
        exit;
(*
        Indicator := 0;
        if DataLink.DataSet <> nil then
          case DataLink.DataSet.State of
            dsEdit: Indicator := 1;
            dsInsert: Indicator := 2;
            dsBrowse:
              if MultiSelected then
                if (ARow <> Datalink.ActiveRecord) then
                  Indicator := 3
                else
                  Indicator := 4;  // multiselected and current row
          end;
        FIndicators.BkColor := FixedColor;
        ALeft := ARect.Right - FIndicators.Width - FrameOffs;
        if Canvas.CanvasOrientation = coRightToLeft then Inc(ALeft);
        FIndicators.Draw(Canvas, ALeft,
          (ARect.Top + ARect.Bottom - FIndicators.Height) shr 1, Indicator, True);
        if ARow = FDatalink.ActiveRecord then
          FSelRow := ARow + FTitleOffset;
*)
      end;
    end;
  end
  else with Canvas do
  begin
    DrawColumn := Columns[ACol];
    if not DrawColumn.Showing then Exit;
    if not (gdFixed in AState) then
    begin
      Font := DrawColumn.Font;
      Brush.Color := DrawColumn.Color;
    end;
    if ARow < 0 then
      DrawTitleCell(ACol, ARow + FTitleOffset, DrawColumn, AState)
    else if (DataLink = nil) or not DataLink.Active then
      FillRect(ARect)
    else
    begin
      Value := '';
      OldActive := DataLink.ActiveRecord;
      try
        DataLink.ActiveRecord := ARow;
        if Assigned(DrawColumn.Field) then
          Value := DrawColumn.Field.DisplayText;
        Highlight := HighlightCell(ACol, ARow, Value, AState);
        if Highlight then
        begin
          Brush.Color := clHighlight;
          Font.Color := clHighlightText;
        end;
// HE
	DoCalcCellColors(GetColField(ACol), AState, Highlight, Font, Brush);

        if DefaultDrawing then
          WriteText(Canvas, ARect, 2, 2, Value, DrawColumn.Alignment,
            UseRightToLeftAlignmentForField(DrawColumn.Field, DrawColumn.Alignment));
        if Columns.State = csDefault then
          DrawDataCell(ARect, DrawColumn.Field, AState);
        DrawColumnCell(ARect, ACol, DrawColumn, AState);
      finally
        DataLink.ActiveRecord := OldActive;
      end;
      if DefaultDrawing and (gdSelected in AState)
        and ((dgAlwaysShowSelection in Options) or Focused)
        and not (csDesigning in ComponentState)
        and not (dgRowSelect in Options)
        and (UpdateLock = 0)
        and (ValidParentForm(Self).ActiveControl = Self) then
        Windows.DrawFocusRect(Handle, ARect);
    end;
  end;
  if (gdFixed in AState) and ([dgRowLines, dgColLines] * Options =
    [dgRowLines, dgColLines]) then
  begin
    InflateRect(ARect, 1, 1);
    DrawEdge(Canvas.Handle, ARect, BDR_RAISEDINNER, BF_BOTTOMRIGHT);
    DrawEdge(Canvas.Handle, ARect, BDR_RAISEDINNER, BF_TOPLEFT);
  end;
end;

