{ 03/12/2011 00:08:51 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 13/11/2011 16:35:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.26)  }
{ 15/08/2010 16:30:05 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 12/08/2008 18:15:28 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 09/06/2008 18:43:02 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 19/10/2007 16:08:44 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{   PROJET : Librairie de pilotage de Wptools
    unité WptoolsInterface.pas
    Mise à jour le 15/08/2010
    Copyright (c) 95,2010 Hervé Escriou,  Ver 6.0   }
unit WPToolsInterface;

interface

uses
  Classes,
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows,vcl.Graphics,
  vcl.Dialogs,
  vcl.forms,vcl.Controls,
  vcl.ExtCtrls,
{$else}
  fmx.graphics,
{$endif}

{$ifdef usewptools}
  Collection,BarCode,
{$ifdef ver185}
  Chart,
{$else}
  vcltee.Chart,
{$endif}
  WPRTEDefs, WPCTRMemo,
  WPOBJ_Image,
  ObjetsStatutLib,
{$endif}
{$ifdef ver185}
  Chart,
{$else}
  vcltee.Chart,
{$endif}
  SysUtils;


{$ifdef usewptools}
type
  TTabelem = class (TObject)
  private
    UnitOffSet : real;
    TabType    : TTabKind;
  public
    constructor Create (UnOffSet : real; Kind : TTabKind);
  end;

  TListCollection = class (TObjectList)
  public
    constructor Create;
  end;

  TTabCollection = class (TListCollection)
  private
    function GetTabs (Index : integer) : TTabElem;
  protected
  public
    procedure InsertTab (UnOffSet : real; Kind : TTabKind);
    property Tabs [Index : integer] : TTabElem read GetTabs; default;
  end;

{Afficheur}
type
  TypeFragment = (fgParagraphe,fgMots,fgTabs,fgPolice,fgCorpsPolice,
                  fgAttributs, fgStyle,fgMarges,fgSautPage,fgSpaceAvantPara,fgSpaceApresPara,
                  fgCouleur, fgPicture,fgShape,fgTexteHandle,fgTexteStream,fgBordure,fgBitMap,
                  fgBarCode,fgPanel,fgPage,fgFontStyle,fgChart,fgFileName,fgMetafile);

  TFragment = class (TObject)
  private
    TypeFrag : TypeFragment;
  public
    constructor Create (UnTypeFrag : TypeFragment);
    function SendToEditor (Editor : TComponent) : boolean; virtual; abstract;
    procedure Ajoute (UnParagraphe : string); virtual;abstract;
    function NewFrag (UnTypeFrag : TypeFragment) : boolean; virtual;
  end;

  TFragmentCollection = class (TListCollection)
  private
    function GetFragments (index : integer) : TFragment;
  public
    property Fragments [index : integer] : TFragment read GetFragments;
    procedure TransferCollectionFragment (AParent : TComponent);
  end;

  TFragMots = class (TFragment)
  private
    FParagraphe : string;
  public
    constructor Create (UnTypeFrag : TypeFragment; UnParagraphe : string);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
    procedure Ajoute (UnParagraphe : string); override;
    function NewFrag (UnTypeFrag : TypeFragment) : boolean; override;
  end;

  TFragFileName = class (TFragMots)
  public
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragMetaFile = class (TFragMots)
  private
    fwidth : integer;
    fheight : integer;
  public
    constructor Create (UnTypeFrag : TypeFragment; const AFilename : string; aWidth,aHeight : integer);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragParagraphe = class (TFragMots)
  public
    constructor create (UnTypeFrag : TypeFragment; UnParagraphe : string);
    procedure Ajoute (UnParagraphe : string); override;
  end;

  TFragTabs = class (TFragment)
  private
    FTableTabs : TTabCollection;
  public
    constructor Create (UnTypeFrag : TypeFragment; UneTableTabs : TTabCollection);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragFont = class (TFragment)
  private
    FNom : string;
    FTaille : word;
  public
    constructor Create (UnTypeFrag : TypeFragment; Nom : string; Taille : word);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragFontSize = class (TFragment)
  private
    FontSize : word;
  public
    constructor Create (UnTypeFrag : TypeFragment; AFontSize : word);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragFontStyle = class (TFragment)
  private
    FontStyle : wrtStyle;
    AddStyle : boolean;
  public
    constructor Create (UnTypeFrag : TypeFragment; AFontStyle : wrtStyle;Add : boolean);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragSpacePara = class (TFragment)
  private
    SpacePara : word;
  public
    constructor Create (UnTypeFrag : TypeFragment; ASpacePara : real);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragSpaceApresPara = class (TFragSpacePara)
  public
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragAlign = class (TFragment)
  private
    Attr_Align : TParAlign;
  public
    constructor Create (UnTypeFrag : TypeFragment; AStyle : TParAlign);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragColor = class (TFragment)
  private
    Attr_Color : integer;
  public
    constructor Create (UnTypeFrag : TypeFragment; AColor : integer);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragStyle = class (TFragment)
  private
    Attr_Style : TOneWrtStyle;
  public
    constructor Create (UnTypeFrag : TypeFragment; AStyle : TOneWrtStyle);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragMarges = class (TFragment)
  private
     FLeft,FRight,FTop,FBottom : longint;
  public
    constructor Create (UnTypeFrag : TypeFragment;Left,Right,Top,Bottom : real);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragPage = class (TFragment)
  private
     FWidth,FHeight : longint;
  public
    constructor Create (UnTypeFrag : TypeFragment;Width,Height : real);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragSautPage = class (TFragment)
  public
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragPicture = class (TFragment)
  private
    FPictureName: string;
  public
    constructor Create (UnTypeFrag : TypeFragment; PictureName : string; FileType : word);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragBitMap = class (TFragment)
  private
    FBm: TBitMap;
  public
    constructor Create (UnTypeFrag : TypeFragment; Bm : TBitMap);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragBarCode = class (TFragment)
  private
    FBC: TasBarCode;
  public
    constructor Create (UnTypeFrag : TypeFragment; Bc : TasBarCode);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragChart = class (TFragment)
  private
    FChart: TChart;
  public
    constructor Create (UnTypeFrag : TypeFragment; Chart : TChart);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragPanel = class (TFragment)
  private
    FPanel: TCustomPanel;
    FPicture : TPicture;
  public
    constructor Create (UnTypeFrag : TypeFragment; Panel : TCustomPanel);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragShape = class (TFragment)
  private
    FShape: WPOBJ_Image.TShapeType;
    FColor : TColor;
    FWidth : integer;
    FHeigth : integer;
  public
    constructor Create (UnTypeFrag : TypeFragment; Color : TColor; Shape: WPOBJ_Image.TShapeType; Width, Height : integer);
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragHandle = class (TFragment)
//		FTexte : THandle;
//		FAttribut : THandle;
  public
    constructor Create (UnTypeFrag : TypeFragment; T,A : TStream);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragStream = class (TFragment)
  private
    FTexte : TMemoryStream;
  public
    constructor Create (UnTypeFrag : TypeFragment; AStream : TStream);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

  TFragBordure = class (TFragment)
  private

(*
 TOneBorderType = (BlEnabled,BlFinish,BlTop,BLBottom,
        BlLeft,BlRight,BLBox,BLDouble,BLDot,BLHair,BLBar,
        BlInnerEdge,BlOuterEdge,BlCenter,BlTabLines);
 TBorderType = Set of TOneBorderType;
 PTBorder= ^TBorder;
 TBorder = record
    LineType    : TBorderType;
    Thickness   : Byte;
    HColor      : Byte; { LO nibble = Color left, HI Nibble Color right Border }
    VColor      : Byte; { LO nibble = Color Top, HI Nibble Color Bottom Border }
    Space       : Byte; { space in pt (was mm) to the border }
 end;
*)
    FBorder : TBorder;
  public
    constructor Create (UnTypeFrag : TypeFragment; ABordure : TBorder);
    destructor Destroy; override;
    function SendToEditor (Editor : TComponent) : boolean; override;
  end;

{Afficheur}
type
  TAfficheur = class (TComponent)
   private
     FNomFichier : string;
     FFragments  : TFragmentCollection;
   public
     constructor Create (AOwner : TComponent); override;
     destructor Destroy; override;
   public
     function Visualise (Editor : TComponent): boolean;
     function EcritS (S : PChar) : boolean;
     function Ecrit (S : string) : boolean;
     function EcritMemo (S : TStringList) : boolean;
     function EcritFichier (AFileName : String) : boolean;
     function EcritBordure (Taille : byte) : boolean;
     function EcritMots (S : string) : boolean;
     procedure ChangeFont (Nom : string; Taille : word);
     procedure ChangeFontSize (Taille : word);
     procedure AjouteFontStyle (style : wrtStyle);
     procedure SupprimeFontStyle (style : wrtStyle);
     procedure ChangeEspaceAvant (Taille : real);
     procedure ChangeEspaceApres (Taille : real);
     procedure ChangeAlignement (AStyle : TParAlign);
     procedure ChangeStyle (AStyle : TOneWrtStyle);
     procedure ChangeCouleur (ACouleur : word);
     function SautLigne : boolean;
     function SautPage : boolean;
     procedure EcritTabulation (Tab : TTabCollection);
     procedure ClearTabulation;
     function EcritCodeBarre (Bc : TasBarCode) : boolean;
     function EcritChart (Chart : TChart) : boolean;
     function EcritPanel (Panel : TCustomPanel) : boolean;
     function EcritBitMapRes (Nom : string) : boolean;
     function EcritBitMap (ImageList: TImageList; index : integer) : boolean;
     function EcritBmp (Image: TBitMap) : boolean;
     function EcritMetafile (const AFileName : String; aWidth,aHeight : integer) : boolean;
     function EcritShape (Color : TColor; Shape :WPOBJ_Image. TShapeType;Width,Height : integer) : boolean;
     function EcritTexteHandle (T,A : TStream) : boolean;
     function EcritTexteStream (AStream : TStream) : boolean;
     function NombreLigne : word;
     procedure ChangeMarges (Left,Right,Top,Bottom : real);
     procedure ChangePage (Width,Height : real);
  end;
{$else}
type
  TAfficheur = class (TComponent)
   public
     function Visualise (Editor : TComponent): boolean;
     function Ecrit (S : string) : boolean;
     function SautLigne : boolean;
     function SautPage : boolean;
     function EcritBmp (Image: TBitMap) : boolean;
     function EcritMetafile (const AFileName : String; aWidth,aHeight : integer) : boolean;
     function EcritChart (Chart : TChart) : boolean;
     procedure ChangeMarges (Left,Right,Top,Bottom : real);
     procedure ChangePage (Width,Height : real);
  end;
{$endif}

  procedure Register;

implementation

{$ifdef usewptools}
uses
{$ifdef ver185}
   TeeStore,
   TeeBmpOptions,
   TeeVMLCanvas,
{$else}
   VclTee.TeeStore,
   VclTee.TeeBmpOptions,
   VclTee.TeeVMLCanvas,
{$endif}
   WpCTRRich;
{$endif}

  {.$R *.dcr}

procedure Register;
begin
  RegisterComponents ('ContrôleHe',[TAfficheur]);
end;

{$ifdef usewptools}
constructor TListCollection.Create;
begin
  inherited Create;
  DestroyObjects := true;
end;

{Afficheur}
function TFragmentCollection.GetFragments (index : integer) : TFragment;
begin
  Result := TFragment (Items[Index-1]);
end;

procedure TFragmentCollection.TransferCollectionFragment (AParent : TComponent);
var
  ilig : integer;
  Pas : integer;

begin
  if Count > 0 then
     begin
        Pas := trunc(Count*0.05);
        for ilig := 1 to Count do
        begin
          if Pas = 0 then
             MessageAction (('Patience préparation éditeur...'+IntToStr (trunc(100*ilig/Count))+' %'))
           else
             if ilig mod Pas = 0 then
                MessageAction (('Patience préparation éditeur...'+IntToStr (trunc(100*ilig/Count))+' %'));
          try
            Fragments [ilig].SendToEditor (AParent);
          except
          end;
        end;
     end;
end;

constructor TFragment.Create (UnTypeFrag : TypeFragment);
begin
  inherited Create;
  TypeFrag := UnTypeFrag;
end;

function TFragment.NewFrag (UnTypeFrag : TypeFragment) : boolean;
begin
  NewFrag := true;
  if TypeFrag = UnTypeFrag then
     NewFrag := false;
end;

constructor TFragMots.Create (UnTypeFrag : TypeFragment; UnParagraphe : string);
begin
  inherited Create (UnTypeFrag);
  FParagraphe := UnParagraphe;
end;

destructor TFragMots.Destroy;
begin
  FParagraphe := '';
  inherited Destroy;
end;

procedure TFragMots.Ajoute (UnParagraphe : string);
begin
  FParagraphe := FParaGraphe +UnParagraphe;
end;

function TFragMots.NewFrag (UnTypeFrag : TypeFragment) : boolean;
begin
  Result := inherited NewFrag (UnTypeFrag);
  if Length (FParagraphe) > 30000 then
     Result := true;
  NewFrag := Result;
end;

function TFragMots.SendToEditor (Editor : TComponent) : boolean;
var
//  Par : TParProps;
  i,j : integer;

begin
  result:=true;

(*
  FillChar (Par,SizeOf (TParProps),0);
  i := 0;
  try
    with Editor as TWPCustomRichText do
    begin

      Par.Attr := Attr;
      Par.Text := FParagraphe;
      Par.Options := [ppoenabled];
      FastAddText (Par);
    end;
  except
    result:=False;
  end;
*)


  Try
    with Editor as TWPCustomRichText do
    begin
      InputString (FParagraphe);
    end;
  Except
    result:=False;
  end;
end;

function TFragFileName.SendToEditor (Editor : TComponent) : boolean;
var
  l : TStringList;

begin
  result:=true;
  l := TStringList.create;
  try
    try
      l.LoadFromFile(FParagraphe);
      with Editor as TWPCustomRichText do
      begin
        InputString (l.text);
      end;
    Except
      result:=False;
    end;
  finally
    l.free;
  end;
end;

constructor TFragParagraphe.Create (UnTypeFrag : TypeFragment; UnParagraphe : string);
begin
  inherited Create (UnTypeFrag,UnParagraphe+#13);
end;

procedure TFragParagraphe.Ajoute (UnParagraphe : string);
begin
  FParagraphe := FParagraphe+UnParagraphe+#13;
end;

constructor TFragTabs.Create (UnTypeFrag : TypeFragment; UneTableTabs : TTabCollection);
begin
  inherited Create (UnTypeFrag);
  FTableTabs := UneTableTabs;
end;

destructor TFragTabs.Destroy;
begin
  FTableTabs.Free;
  inherited Destroy;
end;

function TFragTabs.SendToEditor (Editor : TComponent) : boolean;
var
  i : integer;

begin
  Result:=False;
   with Editor as TWPCustomRichText do
     CurrAttr.ClearAllTabs;
  if FTableTabs <> nil then
     begin
       with Editor as TWPCustomRichText do
       for i := 1 to FTableTabs.Count do
       with FTableTabs [i] do
         CurrAttr.AddTab (WPCentimeterToTwips(UnitOffSet),tabType);
     end;
     result:=true;
end;

constructor TFragStyle.Create (UnTypeFrag : TypeFragment; AStyle : TOneWrtStyle);
begin
  inherited Create (UnTypeFrag);
  Attr_Style := AStyle;
end;

function TFragStyle.SendToEditor (Editor : TComponent) : boolean;
begin
 Result:=False;
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.Style := CurrAttr.Style+[Attr_Style];
  end;
  result:=True;
end;

constructor TFragFontSize.Create (UnTypeFrag : TypeFragment; AFontSize : word);
begin
  inherited Create (UnTypeFrag);
  FontSize := AFontSize;
end;

function TFragFontSize.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.Size := FontSize;
  end;
  Result:=true;
end;

constructor TFragFontStyle.Create (UnTypeFrag : TypeFragment; AFontStyle : wrtStyle;Add : boolean);
begin
  inherited Create (unTypeFrag);
  FontStyle := AFontStyle;
  AddStyle := Add;
end;

function TFragFontStyle.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
   if AddStyle then
      CurrAttr.AddStyle(FontStyle)
    else
      CurrAttr.DeleteStyle(FontStyle)
  end;
  Result:=true;
end;

constructor TFragFont.Create (UnTypeFrag : TypeFragment; Nom : string; Taille : word);
begin
  inherited Create (UnTypeFrag);
  FNom := nom;
  FTaille := Taille;
end;

function TFragFont.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
   CurrAttr.FontName := FNom;
   if FTaille <> 0 then
      CurrAttr.Size := FTaille;
  end;
  Result:=true;
end;

constructor TFragSpacePara.Create (UnTypeFrag : TypeFragment; ASpacePara : real);
begin
  inherited Create (UnTypeFrag);
  SpacePara := WPCentimeterToTwips(ASpacePara);
end;

function TFragSpacePara.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.SpaceBefore := SpacePara;
  end;
  Result:=true;
end;

function TFragSpaceApresPara.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.SpaceAfter := SpacePara;
  end;
  Result:=true;
end;

constructor TFragAlign.Create (UnTypeFrag : TypeFragment; AStyle : TParAlign);
begin
  inherited Create (UnTypeFrag);
  Attr_Align := AStyle;
end;

function TFragAlign.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.Alignment := Attr_Align;
  end;
  Result:=true;
end;

constructor TFragColor.Create (UnTypeFrag : TypeFragment; AColor : integer);
begin
  inherited Create (UnTypeFrag);
  Attr_Color := AColor;
end;

function TFragColor.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    CurrAttr.Color := CurrAttr.ColorToNr(Attr_Color,true);
  end;
  Result:=true;
end;

constructor TFragMarges.Create (UnTypeFrag : TypeFragment;Left,Right,Top,Bottom : real);
begin
  inherited Create (UnTypeFrag);
  if Left <> -1 then
     FLeft := WPCentimeterToTwips(Left)
   else
     FLeft := KeepOldValue;
  if Right <> -1 then
     FRight := WPCentimeterToTwips(Right)
   else
     FRight := KeepOldValue;
  if Top <> -1 then
     FTop := WPCentimeterToTwips(Top)
   else
     FTop := KeepOldValue;
  if Bottom <> -1 then
     FBottom := WPCentimeterToTwips(Bottom)
   else
     FBottom := KeepOldValue;
end;

function TFragMarges.SendToEditor (Editor : TComponent) : boolean;
var
  PW,PH,
  MT,MB,ML,MR : longint;

begin
  with Editor as TWPCustomRichText do
  begin
    PW := Header.LayoutPIX.PaperW;
    PH := Header.LayoutPIX.PaperH;
    MT := Header.LayoutPIX.MargT;
    MB := Header.LayoutPIX.MargB;
    ML := Header.LayoutPIX.MargL;
    MR := Header.LayoutPIX.MargR;
//wp4
//    Set_PageSize (FLeft,FRight,FTop,FBottom,KeepOldValue,KeepOldValue);//PW,PH);//KeepOldValue,KeepOldValue);
//wp5
//    Header.SetPageWH (FLeft,FRight,FTop,FBottom,KeepOldValue,KeepOldValue);
    Header.RightMargin := fRight;
    Header.LeftMargin := fLeft;
    Header.TopMargin := fTop;
    Header.BottomMargin := fBottom;
    result:=true;
  end;
end;

constructor TFragPage.Create (UnTypeFrag : TypeFragment;Width,Height : real);
begin
  inherited Create (UnTypeFrag);
  if Width <> -1 then
     FWidth := WPCentimeterToTwips(Width)
   else
     FWidth := KeepOldValue;
  if Height <> -1 then
     FHeight := WPCentimeterToTwips(Height)
   else
     FHeight := KeepOldValue;
end;

function TFragPage.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
//wp5
    Header.SetPageWH (KeepOldValue,KeepOldValue,KeepOldValue,KeepOldValue,FWidth,fHeight);
    Header.PageWidth := FWidth;
    Header.PageHeight := fHeight;
    result:=true;
  end;
  end;

function TFragSautPage.SendToEditor (Editor : TComponent) : boolean;
var
  x : smallint;
  Y : integer;
begin
  with Editor as TWPCustomRichText do
  begin
    InputString (#12#0);
    result:=true;
  end;
end;

constructor TFragShape.Create (UnTypeFrag : TypeFragment; Color : TColor; Shape: WPOBJ_Image.TShapeType; Width, Height : integer);
begin
  inherited Create (UnTypeFrag);
  FColor := Color;
  FShape := Shape;
  FWidth := Width;
  FHeigth := Height;
end;

function TFragShape.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOShape;

begin
  Obj := TWPOShape.Create (Editor);
  obj.Brush.Color := FColor;
  obj.Shape := FShape;
  obj.Transparent := TRUE;
  with Editor as TWPCustomRichText do
  begin
    Obj.WidthTW := MulDiv(FWidth,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(FHeigth,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;
 result:=true;
end;

constructor TFragPicture.Create (UnTypeFrag : TypeFragment; PictureName : string; FileType : word);
begin
  inherited Create (UnTypeFrag);
  FPictureName := PictureName;
end;

function TFragPicture.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;
  P : TPicture;
  L : integer;

begin
  with Editor as TWPCustomRichText do
  begin
    Obj := TWPOImage.Create (Editor);
    P := TPicture.Create;
    P.BitMap := TBitMap.Create;
    P.BitMap.LoadFromResourceID(HInstance,integer (FPictureName));

//    Obj.Picture := P;
    obj.assignBitMap(p.graphic);
    Obj.WidthTW := MulDiv(P.Bitmap.Width,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(P.Bitmap.Height,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;
 result:=true;
end;

constructor TFragBitMap.Create (UnTypeFrag : TypeFragment; Bm : TBitMap);
begin
  inherited Create (UnTypeFrag);
  FBm := Bm;
end;

destructor TFragBitMap.Destroy;
begin
  FBm.Free;
  inherited Destroy;
end;

function TFragBitMap.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;
  L : integer;

begin
  with Editor as TWPCustomRichText do
  begin
    Obj := TWPOImage.CreateImage (TWPCustomRichText (Editor).RTFData ,fBm);
    Obj.WidthTW := MulDiv(fbm.Width,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(fbm.Height,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;

 result:=true;
end;

constructor TFragChart.Create (UnTypeFrag : TypeFragment; Chart : TChart);
begin
  inherited Create (UnTypeFrag);
  FChart := Chart;
end;

destructor TFragChart.Destroy;
begin
  FChart.Free;
  inherited Destroy;
end;

function TFragChart.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;
  w,h : integer;
  t : TMetafile;

begin
  with Editor as TWPCustomRichText do
  begin
    t := fChart.TeeCreateMetafile(true, fchart.BoundsRect);
    try
      Obj := TWPOImage.CreateImage (TWPCustomRichText(Editor).rtfData,t);
      w := t.Width;
      h := t.Height;
    finally
      t.free;
    end;
    Obj.WidthTW := MulDiv(w,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(h,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;
 result:=true;
end;

constructor TFragMetafile.Create (UnTypeFrag : TypeFragment; const AFilename : string; aWidth,aHeight : integer);
begin
  inherited create(UntypeFrag,AFilename);
  fWidth := aWidth;
  fHeight := aHeight;
end;

destructor TFragMetafile.Destroy;
begin
  if fparagraphe <> '' then
     try
       if SysUtils.FileExists(fParagraphe) then
          deletefile(fParagraphe);
     except
     end;
  inherited Destroy;
end;

function TFragMetaFile.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;

begin
  with Editor as TWPCustomRichText do
  begin
    Obj := TWPOImage.Create (TWPCustomRichText(Editor).rtfData);
    obj.LoadFromFile(fParagraphe);

(*
    w := trunc(obj.Graphic.Width*1.2);
    h := trunc(obj.Graphic.Height*1.2);
*)

    if fwidth*fheight <> 0 then
       begin
         Obj.WidthTW := MulDiv(fwidth,1440,Screen.PixelsPerInch);
         Obj.HeightTW := MulDiv(fheight,1440,Screen.PixelsPerInch);
       end;

    TextObjects.Insert(obj);
  end;
  result:=true;
end;

constructor TFragBarCode.Create (UnTypeFrag : TypeFragment; Bc : TasBarCode);
begin
  inherited Create (UnTypeFrag);
  FBc := Bc;
end;

destructor TFragBarCode.Destroy;
begin
  FBc.Free;
  inherited Destroy;
end;

function TFragBarCode.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;
  L : integer;
  w,h : integer;
  t : TMetafile;

begin
  with Editor as TWPCustomRichText do
  begin
    t := fbc.BarCodeAsMetafile;
    try
      Obj := TWPOImage.CreateImage (TWPCustomRichText(Editor).rtfData,t);
      w := t.Width;
      h := t.Height;
    finally
      t.free;
    end;


(*
    FPicture := TPicture.Create;
    try
      FPicture.BitMap.Width := 320;
      FPicture.BitMap.Height := FBc.Height;
      FBc.DrawBarCode (FPicture.BitMap.Canvas);
      FPicture.BitMap.Width := FBc.Width;
//    Obj.assignBitMap(fpicture.graphic);
//      Obj := TWPOImage.CreateImage (TWPCustomRichText(Editor).RTFData,FPicture.BitMap);
      w := fPicture.Bitmap.Width;
      h := fPicture.Bitmap.Height;
    finally
      FPicture.Free;
    end;
*)
    Obj.WidthTW := MulDiv(w,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(h,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;
 result:=true;
end;

constructor TFragPanel.Create (UnTypeFrag : TypeFragment; Panel : TCustomPanel);
begin
  inherited Create (UnTypeFrag);
  FPanel := Panel;
end;

destructor TFragPanel.Destroy;
begin
  FPanel.Free;
  FPicture.Free;
  inherited Destroy;
end;

type
  TIntCustomPanel = class (TCustomPanel)
  public
    property Canvas;
  end;

function TFragPanel.SendToEditor (Editor : TComponent) : boolean;
var
  Obj :TWPOImage;
  L : integer;
  R : TRect;

begin
  with Editor as TWPCustomRichText do
  begin
    Obj := TWPOImage.Create (Editor);
    FPicture := TPicture.Create;
    FPicture.BitMap.Height := FPanel.Height;
    FPicture.BitMap.Width := FPanel.Width;
    R := Rect(0,0,FPanel.Width,FPanel.Height);
    FPicture.BitMap.Canvas.CopyRect(R,TIntCustomPanel(FPanel).Canvas,R);
    Obj.assignBitMap(fpicture.graphic);
    Obj.WidthTW := MulDiv(FPicture.Bitmap.Width,1440,Screen.PixelsPerInch);
    Obj.HeightTW := MulDiv(FPicture.Bitmap.Height,1440,Screen.PixelsPerInch);
    TextObjects.Insert(obj);
  end;
 result:=true;
end;

constructor TFragHandle.Create (UnTypeFrag : TypeFragment; T,A : TStream);
begin
  inherited Create (UnTypeFrag);
//  FTexte := T^;
//  FAttribut := A^;
end;

destructor TFragHandle.Destroy;
begin
//  GlobalFree (FTexte);
//  GlobalFree (FAttribut);
  inherited Destroy;
end;

function TFragHandle.SendToEditor (Editor : TComponent) : boolean;
var
 T,A : TStream;

begin
(*
  T := FTexte;
  if GlobalSize (T) = 0 then
     T := 0;
  A := FAttribut;
  if GlobalSize (A) = 0 then
     A := 0;

  with PHighEditWindow (AParent)^ do
   SendMessage(hwndHighEdit, he_PasteData, 0, MakeLong (T,A));
*)
end;

constructor TFragStream.Create (UnTypeFrag : TypeFragment; AStream : TStream);
begin
  inherited Create (UnTypeFrag);
  FTexte := TMemoryStream.Create;
  FTexte.LoadFromStream (AStream);
end;

destructor TFragStream.Destroy;
begin
  FTexte.Free;
  inherited Destroy;
end;

function TFragStream.SendToEditor (Editor : TComponent) : boolean;
begin
  with Editor as TWPCustomRichText do
  begin
    LoadFromStream (FTexte);
    result:=true;
  end;
end;

constructor TFragBordure.Create (UnTypeFrag : TypeFragment; ABordure : TBorder);
begin
  inherited Create (unTypeFrag);
//  GetMem (FBorder,SizeOf (TBorder));
//  FBorder^:= ABordure;
end;

destructor TFragBordure.Destroy;
begin
//  FreeMem (FBorder,SizeOf (TBorder));
  inherited Destroy;
end;

function TFragBordure.SendToEditor (Editor : TComponent) : boolean;
begin
(*
       BeginUpdate;
       c := ColorToNr(clPurple, TRUE);
       LineColor[brdLeft]:= c;
       LineVisible[brdLeft]:= TRUE;
       LineColor[brdRight]:= c;
       LineVisible[brdRight]:= TRUE;

       LineColor[brdTop]:= c;
       LineVisible[brdTop]:= TRUE;
       LineColor[brdBottom]:= c;
       LineVisible[brdBottom]:= TRUE;
       LineWidth := 20;
       EndUpdate;
  end;
*)
//  with Editor as TWPCustomRichText do
  begin
//    CurrAttr.BorderProp := FBorder;
    result:=true;
  end;
end;

constructor TAfficheur.Create (AOwner : TComponent);
begin
  inherited Create(AOwner);
  FFragments := TFragmentCollection.Create;
  ChangeFontSize (9);
  ChangePage (21,29.7);

end; {Init}

destructor TAfficheur.Destroy;
begin
  FFragments.Free;

  inherited Destroy;
end; {Done}

function TAfficheur.EcritFichier (AFileName : String) : boolean;
begin
  Result := true;
  with FFragments do
    Add (TFragFileName.Create (fgFileName,aFileName));

end;

function TAfficheur.EcritMetafile (const AFileName : String; aWidth,aHeight : integer) : boolean;
begin
  Result := true;
  with FFragments do
    Add (TFragMetaFile.Create (fgMetaFile,aFileName,aWidth,aHeight));

end;

function TAfficheur.EcritMemo (S : TStringList) : boolean;
var
  i : integer;

begin
  Result := true;
  for i := 0 to S.Count-1 do
    Ecrit (S [i]);
end;

function TAfficheur.Ecrit (S : string) : boolean;
  {-Ecrit une ligne dans le tableau virtuel}
begin
  with FFragments do
  begin
    if Count > 0 then
       begin
         if not Fragments [Count].NewFrag (fgParagraphe)  then
            Fragments [Count].Ajoute (S)
          else
            Add (TFragParagraphe.Create (fgParagraphe,S));
       end
     else
      Add (TFragParagraphe.Create (fgParagraphe,S));
  end;
  Result := true;
end; {Ecrit}

function TAfficheur.EcritMots (S : string) : boolean;
  {-Ecrit une ligne dans le tableau virtuel}
begin
  with FFragments do
  begin
    if Count > 0 then
       begin
         if not Fragments [Count].NewFrag (fgMots) then
            Fragments [Count].Ajoute (S)
          else
            Add (TFragMots.Create (fgMots,S));
       end
     else
      Add (TFragMots.Create (fgMots,S));
  end;

  Result := true;
end; {EcritMots}

function TAfficheur.EcritS (S : PChar) : boolean;
  {-Ecrit une ligne dans le tableau virtuel}
begin
  with FFragments do
  begin
    if Count > 0 then
       begin
         if not Fragments [Count].NewFrag (fgParagraphe) then
            Fragments [Count].Ajoute (S)
          else
            Add (TFragParagraphe.Create (fgParagraphe,S));
       end
     else
      Add (TFragParagraphe.Create (fgParagraphe,S));
  end;

  Result := true;
end; {EcritS}

function TAfficheur.SautLigne : boolean;
  {-Ecrit une ligne dans le tableau virtuel}
begin
  Result := Ecrit ('');
end; {EcritSautLigne}

function TAfficheur.SautPage : boolean;
  {-Ecrit une ligne dans le tableau virtuel}
begin
  FFragments.Add (TFragSautPage.Create (fgSautPage));
  Result := true;
end; {EcritSautPage}

procedure TAfficheur.ChangeMarges (Left,Right,Top,Bottom : real);
begin
  FFragments.Add (TFragMarges.Create (fgMarges,Left,Right,Top,Bottom));
end;

procedure TAfficheur.ChangePage (Width,Height : real);
begin
  FFragments.Add (TFragPage.Create (fgPage,Width,Height));
end;

function TAfficheur.EcritBordure (Taille : byte) : boolean;
var
 B : TBorder;

begin
  Result := true;
(*
  with B do
  begin
    LineType    := [blEnabled,blBottom];
    Thickness   := 5;
    HColor      := clBlack+clBlack;
    VColor      := clBlack+ClBlack;
    Space       := 2;
  end;
*)
  FFragments.Add (TFragBordure.Create (fgBordure,B));
(*
property  BorderProp    : PTBorder;
   TBorderType = Set of (BlEnabled,BlFinish,BlTop,BLBottom,
	BlLeft,BlRight,BLBox,BLDouble,BLDot,BLHair,BLBar,
	BlInnerEdge,BlOuterEdge,BlCenter,BlTabLines);
 TOneBorderType = (BlEnabled,BlFinish,BlTop,BLBottom,
        BlLeft,BlRight,BLBox,BLDouble,BLDot,BLHair,BLBar,
        BlInnerEdge,BlOuterEdge,BlCenter,BlTabLines);
 TBorderType = Set of TOneBorderType;
 PTBorder= ^TBorder;
 TBorder = record
    LineType    : TBorderType;
    Thickness   : Byte;
    HColor      : Byte; { LO nibble = Color left, HI Nibble Color right Border }
    VColor      : Byte; { LO nibble = Color Top, HI Nibble Color Bottom Border }
    Space       : Byte; { space in pt (was mm) to the border }
 end;
*)
end;

procedure TAfficheur.EcritTabulation (Tab : TTabCollection);
begin
  FFragments.Add (TFragTabs.Create (fgTabs,Tab));
end; {EcritTabulation}

procedure TAfficheur.ClearTabulation;
begin
  FFragments.Add (TFragTabs.Create (fgTabs,nil));
end; {EcritTabulation}

function TAfficheur.EcritBitMapRes (Nom : string) : boolean;
begin
  FFragments.Add (TFragPicture.Create (fgPicture,Nom,0));
  Result := true;
end;

function TAfficheur.EcritPanel (Panel : TCustomPanel) : boolean;
begin
  FFragments.Add (TFragPanel.Create (fgPanel,Panel));
end;

function TAfficheur.EcritCodeBarre (Bc : TasBarCode) : boolean;
begin
  FFragments.Add (TFragBarCode.Create (fgBarCode,bc));
end;

function TAfficheur.EcritChart (Chart : TChart) : boolean;
begin
  FFragments.Add (TFragChart.Create (fgChart,Chart));
end;

function TAfficheur.EcritBmp (Image: TBitMap) : boolean;
begin
  FFragments.Add (TFragBitMap.Create (fgBitMap,Image));
  Result := true;
end;

function TAfficheur.EcritBitMap (ImageList: TImageList; index : integer) : boolean;
var
  Bm : TBitMap;

begin
  Bm := TBitMap.Create;
  ImageList.GetBitMap(index,bm);
  FFragments.Add (TFragBitMap.Create (fgBitMap,Bm));
  Result := true;
end;

function TAfficheur.EcritShape (Color : TColor; Shape : WPOBJ_Image.TShapeType;Width,Height : integer) : boolean;
begin
  FFragments.Add (TFragShape.Create (fgShape,Color,Shape,Width,Height));
  Result := true;
end;

function TAfficheur.EcritTexteHandle (T,A : TStream) : boolean;
begin
  FFragments.Add (TFragHandle.Create (fgTexteHandle,T,A));
//  T^ := 0;
//  A^ := 0;
  EcritTexteHandle := true;
end;

function TAfficheur.EcritTexteStream (AStream : TStream) : boolean;
begin
  FFragments.Add (TFragStream.Create (fgTexteStream,AStream));
  Result := true;
end;

procedure TAfficheur.ChangeFontSize (Taille : word);
begin
  FFragments.Add (TFragFontSize.Create (fgCorpsPolice,Taille));
end;
procedure TAfficheur.AjouteFontStyle (style : wrtStyle);
begin
  FFragments.Add (TFragFontStyle.Create (fgFontStyle,style,true));
end;
procedure TAfficheur.SupprimeFontStyle (style : wrtStyle);
begin
  FFragments.Add (TFragFontStyle.Create (fgFontStyle,style,false));
end;

procedure TAfficheur.ChangeEspaceAvant (Taille : real);
begin
  FFragments.Add (TFragSpacePara.Create (fgSpaceAvantPara,Taille));
end;

procedure TAfficheur.ChangeEspaceApres (Taille : Real);
begin
  FFragments.Add (TFragSpaceApresPara.Create (fgSpaceApresPara,Taille));
end;

procedure TAfficheur.ChangeFont (Nom : string; Taille : word);
begin
  FFragments.Add (TFragFont.Create (fgPolice,Nom,Taille));
end;

procedure TAfficheur.ChangeAlignement (AStyle : TParAlign);
begin
  FFragments.Add (TFragAlign.Create (fgAttributs,AStyle));
end;

procedure TAfficheur.ChangeStyle (AStyle : TOneWrtStyle);
begin
  FFragments.Add (TFragStyle.Create (fgStyle,AStyle));
end;

procedure TAfficheur.ChangeCouleur (ACouleur : word);
begin
  FFragments.Add (TFragColor.Create (fgCouleur,ACouleur));
end;

(*
procedure TAff.AfficheChampMemo (MemoN : PMemoField);
 {-Affiche le champ mémo dans l'afficheur}
begin
  EcritS (MemoN^);
end;
*)

function TAfficheur.NombreLigne : word;
  {-Renvoi le nombre de ligne dans l'afficheur}
begin
  Result := 0;

  if FFragments <> nil then
     Result := FFragments.Count
end; {NombreLigne}


function TAfficheur.Visualise (Editor : TComponent): boolean;
var
  Afficheur  : TWPCustomRichText;

begin
  Result := false;
  MessageAction ('Patience préparation éditeur...');
  Afficheur := Editor as TWPCustomRichText;
  Afficheur.beginupdate; // NoScreenOutPut := true;
  try
    FFragments.TransferCollectionFragment (Afficheur);

  finally
    Afficheur.EndUpdate;
//    Afficheur.Refresh;
    Afficheur.CPPosition := 0;
    LibereMessageAction;
  end;
  Result := true;
end; {Visualise}

procedure TTabCollection.InsertTab (UnOffSet : real; Kind : TTabKind);
begin
  Add (TTabElem.Create (UnOffSet,Kind));
end;

function TTabCollection.GetTabs (Index : integer) : TTabElem;
begin
  Result := TTabElem (Items [Index-1]);
end;

constructor TTabElem.Create (UnOffSet : Real; Kind : TTabKind);
begin
  inherited Create;
  UnitOffSet := UnOffSet;
  TabType := Kind;
end;
{$else}
function TAfficheur.EcritBmp(Image: TBitMap): boolean;
begin

end;

function TAfficheur.EcritChart(Chart: TChart): boolean;
begin

end;

function TAfficheur.EcritMetafile(const AFileName: String; aWidth,
  aHeight: integer): boolean;
begin

end;

function TAfficheur.SautLigne: boolean;
begin

end;

function TAfficheur.SautPage: boolean;
begin

end;

function TAfficheur.Visualise (Editor : TComponent): boolean;
begin
end;
procedure TAfficheur.ChangeMarges(Left, Right, Top, Bottom: real);
begin

end;

procedure TAfficheur.ChangePage(Width, Height: real);
begin

end;

function TAfficheur.Ecrit (S : string) : boolean;
begin
end;
{$endif}

end.
