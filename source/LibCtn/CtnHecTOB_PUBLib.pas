{ 21/12/2015 23:32:19 (GMT+1:00) > [escriou3] checked in \\(Checked out to 10.62.62.70)  }
{ 17/01/2011 23:08:12 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecTOB_PUBLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, HeCtn,CtnHecTOBGROUPEPUBLib,CtnHecTOB_VARPUBLib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECTOB_PUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDRECORD : longint;
    FIDAUTEUR : longint;
    FDATECREATION : TDateTime;
    FNOM : AnsiString;
    FDESCRIPTION : AnsiString;
    FLONGUEURMODULE : longint;
    FLARGEURMODULE : longint;
    FTAILLERADAR : longint;
    FPUBLIC : boolean;
    FIDCAMPAGNE : longint;
    FFONTLIBELLEAXE : TFont;
    FFONTVALEUR : TFont;
    FTAILLEAXEX : longint;
    FTAILLEAXEY : longint;
    FMargeAXERADAR : longint;
    FDrawRadar : boolean;
    fAnnee : AnsiString;
    procedure SetIDPUBLICATION (Value : longint);
    procedure SetFontLibelleAxe(Value: TFont);
    procedure SetFontValeur(Value: TFont);
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDAUTEUR : longint read FIDAUTEUR write FIDAUTEUR;
    Property DATECREATION : TDateTime read FDATECREATION write FDATECREATION;
    Property NOM : AnsiString read FNOM write FNOM;
    property DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    property LONGUEURMODULE : longint read FLONGUEURMODULE write FLONGUEURMODULE;
    property LARGEURMODULE : longint read FLARGEURMODULE write FLARGEURMODULE;
    property TAILLERADAR : longint read FTAILLERADAR write FTAILLERADAR;
    property PUBLICWEB : boolean read FPUBLIC write FPUBLIC;
    property IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    property FONTLIBELLEAXE : TFont read FFontLibelleAxe write SetFontLibelleAxe;
    property FONTVALEUR : TFont read FFontValeur write SetFontValeur;
    property TAILLEAXEX : longint read FTAILLEAXEX write FTAILLEAXEX;
    property TAILLEAXEY : longint read FTAILLEAXEY write FTAILLEAXEY;
    property MARGEAXERADAR : longint read FMargeAxeRadar write FMargeAxeRadar;
    property DrawRadar : boolean read FDrawRadar write FDrawRadar;
    Property Annee : AnsiString read FAnnee write FAnnee;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property _01_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _02_IDAUTEUR : longint read FIDAUTEUR write FIDAUTEUR;
    Property _03_DATECREATION : TDateTime read FDATECREATION write FDATECREATION;
    Property _04_NOM : AnsiString read FNOM write FNOM;
    Property _06_DESCRIPTION : AnsiString read FDESCRIPTION write FDESCRIPTION;
    Property _07_LONGUEURMODULE : longint read FLONGUEURMODULE write FLONGUEURMODULE;
    Property _08_LARGEURMODULE : longint read FLARGEURMODULE write FLARGEURMODULE;
    property _09_TAILLERADAR : longint read FTAILLERADAR write FTAILLERADAR;
    property _10_PUBLIC : boolean read FPUBLIC write FPUBLIC;
    property _11_IDCAMPAGNE : longint read FIDCAMPAGNE write FIDCAMPAGNE;
    property _13_FONTLIBELLEAXE : TFont read FFontLibelleAxe write SetFontLibelleAxe;
    property _14_FONTVALEUR : TFont read FFontValeur write SetFontValeur;
    property _15_TAILLEAXEX : longint read FTAILLEAXEX write FTAILLEAXEX;
    property _16_TAILLEAXEY : longint read FTAILLEAXEY write FTAILLEAXEY;
    property _17_MARGEAXERADAR : longint read FMargeAxeRadar write FMargeAxeRadar;
    property _18_DrawRadar : boolean read FDrawRadar write FDrawRadar;
    Property _20_Annee : AnsiString read FAnnee write FAnnee;
  public
    procedure DoReport (Report:TComponent); override;
    procedure GenereRadar (AStream : TStream;ObjVar :TCustCtnHECTOB_VARPUB; ObjGroupe :TCustCtnHECTOBGROUPEPUB; FormatImage : AnsiString);
    procedure GenereXY (AParent : TWinControl; ObjGra : TCustCtnHecTOB_GRAPUB; ObjVar :TCustCtnHECTOB_VARPUB;  MTobVar : TMasterCtnHECTOB_VARPUB;ObjGroupe :TCustCtnHECTOBGROUPEPUB);
  end;


  (* Classe composant *)
type
  TCtnHECTOB_PUB = class(TCustCtnHECTOB_PUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
    procedure SetCreateCtnNodes (value : boolean); override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,
  CtnSysTools,
  CtnHecTOB_DONPUBLib,CtnHecTOB_VALPUBLib,Jpeg,ExtCtrls,
  UDessinateur,GraphicEx,XYGraph;

constructor TCustCtnHECTOB_PUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
  FFontLibelleAxe := TFont.create;
  FFontValeur := TFont.create;
end;

destructor TCustCtnHECTOB_PUB.Destroy;
begin
  FFontLibelleAxe.Free;
  FFontValeur.Free;
  inherited Destroy;
end;

procedure TCustCtnHECTOB_PUB.SetFontLibelleAxe(Value: TFont);
begin
  FFontLibelleAxe.Assign(Value);
end;

procedure TCustCtnHECTOB_PUB.SetFontValeur(Value: TFont);
begin
  FFontValeur.Assign(Value);
end;


procedure TCustCtnHECTOB_PUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  If Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

class procedure TCustCtnHECTOB_PUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'ID de la publication';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDAUTEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('DATECREATION') do
   begin
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom de la publication';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('IDGROUPEPUBLICATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Groupe de publication';
     EditMask := '';
     Visible := true;
     Dictionary := diDicPublicationGroupe;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('DESCRIPTION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('LONGUEURMODULE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Longueur des modules';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('LARGEURMODULE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Largeur des modules';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TAILLERADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Taille du radar';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TAILLEAXEX') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Largeur Graphe XY';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TAILLEAXEY') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Hauteur Graphe XY';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('PUBLIC') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Publication Web';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idcampagne') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Campagne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCampagnes;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('FONTLIBELLEAXE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Police libellé axe';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 250;
   end;
   with FieldInfoByName ('FONTVALEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Police valeurs';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 250;
   end;
   with FieldInfoByName ('MARGEAXERADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Marge axe radar';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('drawRADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Dessine les radars';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECTOB_PUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  LONGUEURMODULE := 100;
  LARGEURMODULE := 16;
  TAILLERADAR := 240;
  TAILLEAXEX := 320;
  TAILLEAXEY := 200;
  FontValeur.Name :='Small fonts';
  FontValeur.Size := 7;
  FontLibelleAxe.Name :='Small fonts';
  FontLibelleAxe.Size := 6;
end;

procedure TCustCtnHECTOB_PUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;
(*
procedure TForm1.SpinEdit1Change(Sender: TObject);
var
 point,i,angle,x0,y0,dx,dy: integer;
begin
 Image1.Canvas.FillRect(Image1.Canvas.ClipRect);

 x0 := Image1.Width div 2;
 y0 := Image1.Height div 2;
 point := 45;
 angle := SpinEdit1.Value;

 dx := Round (100 * sin ((point - angle)/180 * Pi));
 dy := Round (100 * cos ((point - angle)/180 * Pi));
 Image1.Canvas.MoveTo (x0 + dx, y0 - dy);

 for i := 1 to 4 do
   begin
   //this does the iterations for the points at
   //135,225,315,405 degrees plus the angle at each point
   point := point + 90;
   dx := Round (100 * sin ((point - angle)/180 * Pi));
   dy := Round (100 * cos ((point - angle)/180 * Pi));
   Image1.Canvas.LineTo (x0 + dx, y0 - dy);
   end;
end;
*)

procedure TCustCtnHECTOB_PUB.GenereRadar (AStream : TStream; ObjVar :TCustCtnHECTOB_VARPUB; ObjGroupe :TCustCtnHECTOBGROUPEPUB; FormatImage : AnsiString);
var
  jp: TJpegImage;
  gif : TGifGraphic;
  Image : TImage;
  Echelle : double;
  ValeurMax : double;
  ValeurMin : double;
  ValeurModule : double;
  ValeurDepart : double;
  ObjDon : TCustCtnHECTOB_DONPUB;
  ObjMVal : TMasterCtnHECTOB_VALPUB;
  ObjVal : TCustCtnHECTOB_VALPUB;
  i,j : integer;
  DxAngle,Angle : integer;
  NbAxe : integer;
  X0,Y0,x00,y00,Dx,dy : integer;
  Points: array of TPoint;
  Manque : boolean;
  InitDebut : boolean;
  ObjDessin : TDessinateur;
  Bmp : TBitMap;
  NbPoint : integer;

const
  DefaultW = 240;
  M = 16;

  function TailleModule (Value : double): integer;
  begin
    Result := trunc((Value-ValeurMin)*Echelle);
  end;

  procedure AfficheLib (Value : AnsiString;Canvas : TCanvas; x,y: integer; Width,Height : integer);
  var
    w,mxTexte,myTexte : integer;

  begin
    W := Canvas.TextWidth (Value);
    mxTexte := w div 2;
    myTexte := Canvas.TextHeight (Value) div 2;
    if x >= 0 then
       x := x  - mxTexte
     else
       x := x - mxTexte;

    if y >= 0 then
       y := y - myTexte
      else
       y := y - myTexte;


    if x+(mxTexte*2) >= (Width div 2) then
       x := (Width div 2) -(mxTexte*2)-2
     else
    if x <= -(width div 2) then
       x := -(width div 2)+2;
    if y+(myTexte*2) >= (Height div 2) then
       y := Height -(myTexte*2)-2
     else
    if y <= -(height div 2) then
       y := - (height div 2)+2;

    Canvas.TextOut (x0+x,y0+y,Value);
  end;

begin
  if not Assigned (AStream) then exit;
  Image := TImage.Create (nil);
  jp := TJpegImage.Create;
  Gif := TGifGraphic.Create;
  if TailleRadar = 0 then
     TailleRadar := DefaultW;

  try
    with Image do
    begin
      Width := TailleRadar;
      Height := Tailleradar;
      NbAxe := 0;

//      if PapierMilimetre then
         begin
           ObjDessin := TDessinateur.Create (Image);
           bmp:=TBitmap.create;
           try
             Image.Picture.bitmap.Assign(bmp);
             ObjDessin.papierMillimetre;
           finally
             bmp.Free;
             ObjDessin.Free;
           end;
         end;
      for i := 0 to ObjGroupe.CtnObjectNodes[0].CountElement -1 do
      begin
        ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
        if ObjDon.Radar then
           inc (NbAxe);
      end;

      if NbAxe = 0 then exit;

      Angle := 360 div NbAxe;
      SetLength(Points, NbAxe);

      NbAxe := ObjGroupe.CtnObjectNodes[0].CountElement;
      x0 := Width div 2;
      y0 := Height div 2;

// Dessine les axes
      DxAngle := -180;
      Canvas.Pen.Color := ObjGroupe.COULEURAXERADAR;
      Canvas.Brush.Color := clWhite;
      Canvas.Pen.Style := psSolid;
      Canvas.Pen.Width := 2;
      Canvas.Font.Color := ObjGroupe.COULEURAXERADAR;
      Canvas.Font.Assign (FontLibelleAxe);
      j := 0;
      for i := 0 to NbAxe-1 do
      begin
        ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
        if not ObjDon.Radar then Continue;

        Canvas.Pen.Color := ObjGroupe.couleurAxeRadar;
        dx := Round ((x0-M) * sin ((Dxangle)/180 * Pi));
        dy := Round ((y0-M) * cos ((Dxangle)/180 * Pi));
        Canvas.MoveTo (x0,y0);
        Canvas.LineTo (x0+dx,y0+dy);

//        dx := Round ((x0-M) * sin ((Dxangle-5)/180 * Pi));
//        dy := Round ((y0-M) * cos ((Dxangle-5)/180 * Pi));
        if ObjGroupe.GraduationAxeRadar <> 0 then
           begin
           end;
        inc (j);
        Dxangle := DxAngle-Angle;
      end;
// Fin Axe


// Dessine les témoins
      DxAngle := 0;
      Canvas.Pen.Color := ObjGroupe.COULEURTEMOIN;
      Canvas.Pen.Style := psDot;
      Canvas.Pen.Width := 3;
      j := 0;
      for i := 0 to NbAxe-1 do
      begin
        ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
        if not ObjDon.Radar then Continue;
        ValeurMax := ObjDon.VALEURMAX+MargeAxeRadar;
        ValeurMin := ObjDon.VALEURMIN;

        try
          if (ValeurMax-ValeurMin) = 0 then
             Echelle := 1
           else
             Echelle := (x0-M) /(ValeurMax-ValeurMin);
        except
          Echelle := 1;
        end;

        dx := Round ((TailleModule (ObjDon.VALEURMOY)) * sin ((Dxangle)/180 * Pi));
        dy := Round ((TailleModule (ObjDon.VALEURMOY)) * cos ((Dxangle)/180 * Pi));

        if j = 0 then
           begin
             Canvas.MoveTo (x0-dx,y0-dy);
             x00 := x0-dx;
             y00 := y0-dy;
           end
         else
           Canvas.LineTo (x0-dx,y0-dy);

        if i = NbAxe-1 then
           Canvas.LineTo (x00,y00);

        Dxangle := DxAngle-Angle;
        Points[j].x := x0-Dx;
        Points[j].y := y0-Dy;
        inc (j);
      end;
      Canvas.Brush.Color := ObjGroupe.COULEURTEMOIN;
      Canvas.Pen.Style := psSolid;
      Canvas.Polygon (Points);

// Dessine la ligne des valeurs
      DxAngle := 0;
      Canvas.Pen.Color := ObjGroupe.COULEUR;
      Canvas.Pen.Style := psSolid;
      Canvas.Pen.Width := 3;
      j := 0;
      x00 := 0;
      y00 := 0;
      NbPoint := 0;
      InitDebut := false;
      ValeurDepart := -99;
      for i := 0 to NbAxe-1 do
      begin
        ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
        if not ObjDon.Radar then Continue;
        ValeurMax := ObjDon.VALEURMAX+MargeAxeRadar;
        ValeurMin := ObjDon.VALEURMIN;
        ObjMVal := ObjDon.CtnObjectNodes[0] as TMasterCtnHECTOB_VALPUB;
        ObjVal := ObjMVAL.GetValByName (ObjVar.IDELEMENT);

        if ObjVal <> nil then
           begin
             if ObjVal.ValeurModule = 0 then
                ValeurModule := ObjVal.Valeur
              else
                ValeurModule := ObjVal.ValeurModule;
           end
         else
           begin
             ValeurModule := -99;
           end;
        if ValeurModule <> -99 then
           begin
             if ValeurModule > ValeurMax then
                ValeurModule := ValeurMax;
             if ValeurModule < ValeurMin then
                ValeurModule := ValeurMin;
           end;


        try
          if (ValeurMax-ValeurMin) = 0 then
             Echelle := 1
           else
             Echelle := (x0-M) /(ValeurMax-ValeurMin);
        except
          Echelle := 1;
        end;

        dx := Round ((TailleModule (ValeurModule)) * sin ((Dxangle)/180 * Pi));
        dy := Round ((TailleModule (ValeurModule)) * cos ((Dxangle)/180 * Pi));


        if ValeurModule = -99 then
           Manque := true;

        if (Manque) or (not InitDebut) then
           Canvas.MoveTo (x0-dx,y0-dy)
         else
           Canvas.LineTo (x0-dx,y0-dy);

        if ValeurModule <> -99 then
           Manque := false;

        if not InitDebut then
           begin
             ValeurDepart := ValeurModule;
             x00 := x0-dx;
             y00 := y0-dy;
             InitDebut := true;
           end;

        Dxangle := DxAngle-Angle;
      end;

// Lien final
      DxAngle := 0;
      dx := Round ((TailleModule (ValeurDepart)) * sin ((Dxangle)/180 * Pi));
      dy := Round ((TailleModule (ValeurDepart)) * cos ((Dxangle)/180 * Pi));
      if ValeurDepart = -99 then
         Manque := true;

      if Manque then
         Canvas.MoveTo (x00,y00)
       else
         Canvas.LineTo (x00,y00);

// Dessine les axes
      DxAngle := -180;
      Canvas.Pen.Color := ObjGroupe.COULEURAXERADAR;
      Canvas.Brush.Color := clWhite;
      Canvas.Pen.Style := psSolid;
      Canvas.Pen.Width := 2;
      Canvas.Font.Color := ObjGroupe.COULEURAXERADAR;
      Canvas.Font.Assign (FontLibelleAxe);
      j := 0;
      for i := 0 to NbAxe-1 do
      begin
        ObjDon := ObjGroupe.CtnObjectNodes[0].ObjectItems[i] as TCustCtnHECTOB_DONPUB;
        if not ObjDon.Radar then Continue;


        Canvas.Pen.Color := ObjGroupe.couleurAxeRadar;
        dx := Round ((x0-M) * sin ((Dxangle)/180 * Pi));
        dy := Round ((y0-M) * cos ((Dxangle)/180 * Pi));
(*
        Canvas.MoveTo (x0,y0);
        Canvas.LineTo (x0+dx,y0+dy);
*)

//        dx := Round ((x0-M) * sin ((Dxangle-5)/180 * Pi));
//        dy := Round ((y0-M) * cos ((Dxangle-5)/180 * Pi));
        if ObjGroupe.GraduationAxeRadar <> 0 then
           begin
           end;
        inc (j);

// affiche les libellés des axes
        Canvas.Font.Assign (FontLibelleAxe);
//        AfficheLib (ObjDon.AttributeByName ('IDRUBRIQUEPUBLICATION').AsDictioItem,Canvas,dx,dy,Width,Height);
        if ObjDon.LEGENDEAXE = '' then
           AfficheLib (ObjDon.LIBELLE,Canvas,dx,dy,Width,Height)
         else
           AfficheLib (ObjDon.LEGENDEAXE,Canvas,dx,dy,Width,Height);

//  Affiche les valeur sur les axes
        ValeurMax := ObjDon.VALEURMAX+MArgeAxeRadar;
        ValeurMin := ObjDon.VALEURMIN;
        ObjMVal := ObjDon.CtnObjectNodes[0] as TMasterCtnHECTOB_VALPUB;
        ObjVal := ObjMVAL.GetValByName (ObjVar.IDELEMENT);

        if ObjVal <> nil then
           begin
             if ObjVal.ValeurModule = 0 then
                ValeurModule := ObjVal.Valeur
              else
                ValeurModule := ObjVal.ValeurModule;
           end
         else
           begin
             ValeurModule := -99;
           end;

        try
          if (ValeurMax-ValeurMin) = 0 then
             Echelle := 1
           else
             Echelle := (x0-M) /(ValeurMax-ValeurMin);
        except
          Echelle := 1;
        end;

        dx := Round ((TailleModule (ValeurModule)) * sin ((Dxangle)/180 * Pi));
        dy := Round ((TailleModule (ValeurModule)) * cos ((Dxangle)/180 * Pi));

        if ValeurModule <> -99 then
           begin
             Canvas.Font.Assign (ObjGroupe.FontValeur);
             AfficheLib (ValeurForm (0,ObjVal.Valeur),Canvas,dx,dy,Width,Height);
           end;

        Dxangle := DxAngle-Angle;
      end;
// Fin Axe


    end;

    Jp.Assign (Image.Picture.Graphic);
//    Gif.Assign (Image.Picture.Graphic);
    AStream.Size := 0;
    Jp.SaveToStream (AStream);
//    Gif.SaveToStream (AStream);
  finally
    Image.Free;
    jp.Free;
//    Gif.Free;
  end;
end;

type
  TIntCustomPanel = class (TCustomPanel)
  public
    property Canvas;
  end;

procedure TCustCtnHECTOB_PUB.GenereXY (AParent : TWinControl; ObjGra : TCustCtnHecTOB_GRAPUB; ObjVar :TCustCtnHECTOB_VARPUB; MTobVar : TMasterCtnHECTOB_VARPUB; ObjGroupe :TCustCtnHECTOBGROUPEPUB);
var
  XY : TXYGraph;
  jp : TJpegImage;
  Image : TImage;
  R : TRect;
  ObjDon,objDonX,ObjDonY : TCustCtnHECTOB_DONPUB;
  ObjGroupeDon : TCustCtnHECTOBGROUPEPUB;
  InvX,InvY : integer;
  T : TSeries;
  ObjMValX,ObjMValY : TMasterCtnHECTOB_VALPUB;
  ObjValX,ObjValY : TCustCtnHECTOB_VALPUB;
  ObjVarTmp : TCustCtnHECTOB_VARPUB;
  i : integer;
  M : TMark;

const
  DefaultX = 240;
  DefaultY = 200;

    function AjouteSerie (Graph : TXYGraph; NomSerie : AnsiString) : TSeries;
    var
      i:integer;

    begin
      i := graph.LastSeriesIndex + 1;
      graph[i].SeriesName := NomSerie;
      Result := Graph.Series[i];
    end;

begin
  if not Assigned (ObjGra) then exit;
  if TailleAXEX = 0 then
     TailleAXEX := DefaultX;
  if TailleAXEY = 0 then
     TailleAXEY := DefaultY;

  Image := TImage.Create (nil);
  jp := TJpegImage.Create;

  XY := TXYGraph.Create (AParent.Owner);
  with XY do
  begin
    Visible := false;
    Parent := AParent;
    Top := 0;
    Left := 0;
    BorderStyle := bsNone;
  end;


  try
    ObjGroupeDon := ObjGroupe.GetObjectDetailFromIdRecord(ObjGra.IDRecordGroupeDon) as TCustCtnHecTOBGroupePub;
    ObjDon := ObjGroupeDon.CtnObjectNodes[0].CtnDetail as TCustCtnHECTOB_DONPUB;
    ObjDonX := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonX) as TCustCtnHECTOB_DONPUB;
    ObjDonY := ObjDon.GetObjectDetailFromIdRecord (ObjGra.IDRecordDonY) as TCustCtnHECTOB_DONPUB;

    if ObjGra.InverseX then
       InvX := -1 else
       InvX := 1;

    if ObjGra.InverseY then
       InvY := -1 else
       InvY := 1;

    if (ObjDonX = nil) or (ObjDonY = nil) then exit;
    ObjMValX := ObjDonX.CtnObjectNodes[0] as TMasterCtnHECTOB_VALPUB;
    ObjMValY := ObjDonY.CtnObjectNodes[0] as TMasterCtnHECTOB_VALPUB;
    ObjValX := ObjMVALX.GetValByName (ObjVar.IDELEMENT);
    ObjValY := ObjMVALY.GetValByName (ObjVar.IDELEMENT);

    if (ObjValX.Valeur <> -99) and (ObjValY.Valeur <> -99) then

    with XY do
    begin
      Width := TailleAxeX;
      Height := TailleAxeY;
      Visible := true;

      with Appearance do
      begin
        AllowDuplicates := true;
        PlotOffGraph := true;
        GridStyle := psClear;
        GraphTitle := ObjGra.Titre;
//        BackGroundColor := ObjGra.CouleurFond;
//        MarginColor := ObjGra.CouleurMarge;
        BackGroundColor := rgb(200,200,200);
        MarginColor := rgb(200,200,200);
        ShowMarks := true;
        TitleFont.Color := clGreen;
        CaptionFont.style := [fsBold];
        CaptionFont.Size := 9;
      end;

      with Dimensions do
      begin
        YAxisTitleOffset := 8;
        XAxisTitleOffset := 8;
        LeftMargin := 50
      end;

      with XAxis do
      begin
        Inversed := ObjGra.InverseX;
        if Inversed then
           begin
//             Min := InvX*ObjDonX.VALEURMAX;
//             Max := InvX*ObjDonX.VALEURMIN;
             Min := InvX*Objgra.MAXAXEX;
             Max := InvX*Objgra.MINAXEX;
           end
         else
           begin
             Max := InvX*Objgra.MAXAXEX;
             Min := InvX*Objgra.MINAXEX;
           end;
        StepSize := 2;
        if ObjDonX.LEGENDEAXE = '' then
           Title := ObjDonX.LIBELLE
         else
          Title := ObjDonX.LEGENDEAXE;
        Reversed := false;
      end;

      with YAxis do
      begin
        Inversed := ObjGra.InverseY;
        if Inversed then
           begin
             Min := InvY*Objgra.MAXAXEY;
             Max := InvY*Objgra.MINAXEY;
           end
         else
           begin
             Max := InvY*Objgra.MAXAXEY;
             Min := InvY*Objgra.MINAXEY;
           end;
        StepSize := 2;

        if ObjDonY.LEGENDEAXE = '' then
           Title := ObjDonY.LIBELLE
         else
          Title := ObjDonY.LEGENDEAXE;

        Reversed := false;
      end;

      T := AjouteSerie (XY,'X100');
      with T do
      begin
        Clear;
        DrawLine := true;
        DrawPoints := false;
        LineColor := clRed;
        LineStyle := psSolid;
        Add(XAxis.Min,InvY*100);
        Add(XAxis.Max,InvY*100);
        Active := true;
      end;

      T := AjouteSerie (XY,'Y100');
      with T do
      begin
        Clear;
        DrawLine := true;
        DrawPoints := false;
        LineColor := clRed;
        LineStyle := psSolid;
        Add(invX*100,YAxis.Min);
        Add(invX*100,YAxis.Max);
        Active := true;
      end;

      T := AjouteSerie (XY,'Variétés non conseillées');
      with T do
      begin
        Clear;
        Clear;
        DrawLine := false;
        DrawPoints := true;
        PointColor := clblue;
        PointSize := 4;
        PointShape := ps_Circle;
        for i := 0 to MTobVar.CountElement -1 do
        begin
          ObjVarTmp := MTobVar.ObjectItems[i] as TCustCtnHecTob_Varpub;
          if not ObjVarTmp.IsConseillee (Idcampagne) then
             begin
               PointColor := clblue;
               PointSize := 8;
               PointShape := ps_Circle;
               ObjValX := ObjMVALX.GetValByName (ObjVarTmp.IDELEMENT);
               ObjValY := ObjMVALY.GetValByName (ObjVarTmp.IDELEMENT);
               if (ObjValX.Valeur <> -99) and (ObjValY.Valeur <> -99) then
                  Add(invX*ObjValX.VALEUR,invY*ObjValY.Valeur);
             end;
        end;
        Active := true;
        LegendStatus := lsNone;
//        TLegendStatus = (lsNone, lsNameOnly, lsPoints, lsLines, lsAll);
      end;

      T := AjouteSerie (XY,'Variétés conseillées');
      with T do
      begin
        Clear;
        Clear;
        DrawLine := false;
        DrawPoints := true;
        PointColor := clblue;
        PointSize := 4;
        PointShape := ps_Circle;
        for i := 0 to MTobVar.CountElement -1 do
        begin
          ObjVarTmp := MTobVar.ObjectItems[i] as TCustCtnHecTob_Varpub;
          if ObjVarTmp.IsConseillee (Idcampagne) then
             begin
               PointColor := clRed;
               PointSize := 8;
               PointShape := ps_Circle;
               ObjValX := ObjMVALX.GetValByName (ObjVarTmp.IDELEMENT);
               ObjValY := ObjMVALY.GetValByName (ObjVarTmp.IDELEMENT);
               if (ObjValX.Valeur <> -99) and (ObjValY.Valeur <> -99) then
                  Add(invX*ObjValX.VALEUR,invY*ObjValY.Valeur);
             end;
        end;
        Active := true;
        LegendStatus := lsAll;
//  TLegendStatus = (lsNone, lsNameOnly, lsPoints, lsLines, lsAll);
      end;

//      Legend.visible := true;

      T := AjouteSerie (XY,ObjVar.AttributeByName ('IdElement').AsDictioItem);
      with T do
      begin
        Clear;
        DrawLine := false;
        DrawPoints := true;
        PointColor := clGreen;
        PointSize := 5;
        PointShape := ps_Square;
        ObjValX := ObjMVALX.GetValByName (ObjVar.IDELEMENT);
        ObjValY := ObjMVALY.GetValByName (ObjVar.IDELEMENT);
        Add(invX*ObjValX.VALEUR,invY*ObjValY.Valeur);
        Active := true;
      end;
      M := TMark.Create (1,ObjVar.AttributeByName ('IdElement').AsDictioItem,dtAfter);
//      M.MarkType := mtPoint;
      M.MarkType := mtXMark;
      M.Color := clBlack;
      M.x1 := (invX*ObjValX.VALEUR);
      M.y1 := invY*ObjValY.Valeur;
//      M.x2 :=(invX*ObjValX.VALEUR)+(invx*4)+30;
//      M.y2 :=invY*ObjValY.Valeur+10;
//      M.x1 := 50;
//      M.y1 := 50;
//      M.x2 :=10;
//      M.y2 :=20;
      M.MarkPos := mpupRight;
//  et_MarkPos = (mpUpLeft, mpDownLeft, mpUpRight, mpDownRight);

      AddAnnotation(M);

      M := TMark.Create (2,ObjVar.AttributeByName ('IdElement').AsDictioItem,dtAfter);
      M.MarkType := mtYMark;
      M.Color := clBlack;
      M.x1 := (invX*ObjValX.VALEUR);
      M.y1 := invY*ObjValY.Valeur;
      M.MarkPos := mpupRight;
      AddAnnotation(M);
(*
      Addmark(1,(invX*ObjValX.VALEUR)+(invx*4),invY*ObjValY.Valeur, x2,y2: Double;
                   clBlack, ObjVar.AttributeByName ('IdElement').AsDictioItem,
                   mtPoint:et_marktype; markpos:et_MarkPos;
                   drawtime:TDrawTime);

*)

    end;

//    XY.Visible := true;

    if (ObjValX.Valeur <> -99) and (ObjValY.Valeur <> -99) then
       begin
         Image.Width := XY.Width;
         Image.Height := XY.Height;
         R := Rect(0,0,XY.Width,XY.Height);

         Image.Canvas.CopyRect (R,(XY).canvas,R);
         Jp.Assign (Image.Picture.Graphic);
         ObjGra.Image.Size := 0;
         Jp.SaveToStream (ObjGra.Image.Memory);
         ObjGra.TailleImage := ObjGra.Image.Size;
         ObjGra.Modified := true;
       end
     else
       ObjGra.Modified := false;
  finally
    XY.Visible := false;
    XY.Free;
    Jp.Free;
    Image.Free;
  end;
end;

function TCtnHECTOB_PUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB_PUB;
end;

function TCtnHECTOB_PUB.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTOB_PUB.GetTableName : String;
begin
  Result := 'HECTOBPUB';
end;

procedure TCtnHECTOB_PUB.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TMasterCtnHECTOBGROUPEPUB.CreateWithDataset (self)).CreateCtnLink := true;
       InsertNode (TMasterCtnHECTOB_VARPUB.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTOB_PUB]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOB_PUB,TCtnHECTOB_PUB]);
  except
  end;
end.
