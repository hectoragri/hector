{ 17/01/2011 23:08:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:58:05 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecTOB_DONPubLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,HeCtn,CtnHecTOBGROUPEPUBLib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECTOB_DONPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDGROUPEDONNEE : longint;
    procedure SetIDPUBLICATION (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property _01_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
  public
    procedure DoReport (Report:TComponent); override;
 end;

  TCustCtnHECTOB_DONPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDGROUPEDONNEE : longint;
    FIDOBJ : longint;
    FIDRECORD : longint;
    FIDORDRE : longint;
    FIDRUBRIQUEPUBLICATION : longint;
    FIDTYPEDONNEE : longint;
    FDATECREATION : TDateTime;
    FLIBELLE : AnsiString;
    FLEGENDEAXE : AnsiString;
    FVALEURMAX : Double;
    FVALEURMIN : Double;
    FVALEURMOY : Double;
    FVALEURSTD : Double;
    FFORMULE : AnsiString;
    FIDTYPEMODULE : longint;
    FRADAR : boolean;

    FCOULEUR : TColor;
    FCOULEURTEMOIN : TColor;
    FCOULEURSuperposition : TColor;
    FAFFICHETEMOIN : boolean;
    FCOULEURFOND : TColor;
    FAFFICHEVALEUR : boolean;
    FCOULEURVALEUR : TColor;
    FNBDECIMALETEXTE : word;
    FCOULEURAXERADAR : TColor;
    FGRADUATIONAXERADAR : word;
    FFONTVALEUR : TFont;
    procedure SetIDPUBLICATION (Value : longint);
    procedure SetFontValeur(Value: TFont);
  protected
    procedure SetCreateCtnNodes (value : boolean); override;
    function GetAliasDatabase : String; override;
    function GetTableName : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    Property IDOBJ : longint read FIDOBJ write FIDOBJ;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property IDORDRE : longint read FIDORDRE write FIDORDRE;
    property IDRUBRIQUEPUBLICATION : longint read FIDRUBRIQUEPUBLICATION write FIDRUBRIQUEPUBLICATION;
    Property IDTYPEDONNEE : longint read FIDTYPEDONNEE write FIDTYPEDONNEE;
    Property DATECREATION : TDateTime read FDATECREATION write FDATECREATION;
    Property LIBELLE : AnsiString read FLIBELLE write FLIBELLE;
    Property LEGENDEAXE : AnsiString read FLEGENDEAXE write FLEGENDEAXE;
    Property VALEURMAX : Double read FVALEURMAX write FVALEURMAX;
    Property VALEURMIN : Double read FVALEURMIN write FVALEURMIN;
    Property VALEURMOY : Double read FVALEURMOY write FVALEURMOY;
    Property VALEURSTD : Double read FVALEURSTD write FVALEURSTD;
    Property FORMULE : AnsiString read FFORMULE write FFORMULE;
    Property IDTYPEMODULE : longint read FIDTYPEMODULE write FIDTYPEMODULE;
    property RADAR : boolean read FRADAR write FRADAR;
    property COULEUR : TColor read FCOULEUR write FCOULEUR;
    property COULEURTEMOIN : TColor read FCOULEURTEMOIN write FCOULEURTEMOIN;
    property COULEURFOND : TColor read FCOULEURFOND write FCOULEURFOND;
    property COULEURSUPERPOSITION : TColor read FCOULEURSUPERPOSITION write FCOULEURSUPERPOSITION;
    property AFFICHEVALEUR : boolean read FAFFICHEVALEUR write FAFFICHEVALEUR;
    property AFFICHETEMOIN : boolean read FAFFICHETEMOIN write FAFFICHETEMOIN;
    property NBDECIMALETEXTE : word read FNBDECIMALETEXTE write FNBDECIMALETEXTE;
    property COULEURAXERADAR : TColor read FCOULEURAXERADAR write FCOULEURAXERADAR;
    property GRADUATIONAXERADAR : word read FGRADUATIONAXERADAR write FGRADUATIONAXERADAR;
    property FONTVALEUR : TFont read FFontValeur write SetFontValeur;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    property _01_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    property _02_IDOBJ : longint read FIDOBJ write FIDOBJ;
    property _03_IDRECORD : longint read FIDRECORD write FIDRECORD;
    property _04_IDORDRE : longint read FIDORDRE write FIDORDRE;
    property _05_IDRUBRIQUEPUBLICATION : longint read FIDRUBRIQUEPUBLICATION write FIDRUBRIQUEPUBLICATION;
    Property _06_IDTYPEDONNEE : longint read FIDTYPEDONNEE write FIDTYPEDONNEE;
    Property _07_DATECREATION : TDateTime read FDATECREATION write FDATECREATION;
    Property _08_LIBELLE : AnsiString read FLIBELLE write FLIBELLE;
    Property _09_LEGENDEAXE : AnsiString read FLEGENDEAXE write FLEGENDEAXE;
    Property _12_VALEURMAX : Double read FVALEURMAX write FVALEURMAX;
    Property _13_VALEURMIN : Double read FVALEURMIN write FVALEURMIN;
    Property _14_VALEURMOY : Double read FVALEURMOY write FVALEURMOY;
    Property _15_VALEURSTD : Double read FVALEURSTD write FVALEURSTD;
    property _16_FORMULE : AnsiString read FFORMULE write FFORMULE;
    property _17_IDTYPEMODULE : longint read FIDTYPEMODULE write FIDTYPEMODULE;
    property _21_AFFICHETEMOIN : boolean read FAFFICHETEMOIN write FAFFICHETEMOIN;
    property _24_AFFICHEVALEUR : boolean read FAFFICHEVALEUR write FAFFICHEVALEUR;
    property _27_RADAR : boolean read FRADAR write FRADAR;

(*
    property _18_COULEUR : TColor read FCOULEUR write FCOULEUR;
    property _19_COULEURFOND : TColor read FCOULEURFOND write FCOULEURFOND;
    property _20_COULEURSUPERPOSITION : TColor read FCOULEURSUPERPOSITION write FCOULEURSUPERPOSITION;
    property _22_COULEURTEMOIN : TColor read FCOULEURTEMOIN write FCOULEURTEMOIN;
    property _23_AFFICHEVALEUR : boolean read FAFFICHEVALEUR write FAFFICHEVALEUR;
    property _26_NBDECIMALETEXTE : word read FNBDECIMALETEXTE write FNBDECIMALETEXTE;
    property _28_COULEURAXERADAR : TColor read FCOULEURAXERADAR write FCOULEURAXERADAR;
    property _29_GRADUATIONAXERADAR : word read FGRADUATIONAXERADAR write FGRADUATIONAXERADAR;
    property _30_FONTVALEUR : TFont read FFontValeur write SetFontValeur;
*)
  public
    procedure DoReport (Report:TComponent); override;
    procedure GenereModule (AStream : TStream; ObjGroupe : TCustCtnHECTOBGROUPEPUB;const W,H : integer; Valeur,ValeurModule,ValeurTemoin : double);
    procedure GenereModule2D (AStream : TStream; ObjGroupe : TCustCtnHECTOBGROUPEPUB;const W,H : integer; ObjDon1,ObjDon2 : TCustCtnHECTOB_DONPUB; Valeur1,ValeurModule1,ValeurTemoin1,Valeur2,ValeurModule2,ValeurTemoin2 : double);
    procedure Load; override;
  end;


  (* Classe composant *)
type
  TCtnHECTOB_DONPUB = class(TCustCtnHECTOB_DONPUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
   property CtnMasterFields;
  end;

const
  rbEquPoidsRichesse= 33603905;
  rbPoids= 33603910;
  rbRichesse= 33603911;


procedure Register;

implementation

uses
  CtnConsts,ExtCtrls,JPeg,CtnDbTools,IDDictios,Dictios,
  CtnSysTools,CtnHecTOB_VALPUBLib;

constructor TMasterCtnHECTOB_DONPUB.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 2;
end;

procedure TMasterCtnHECTOB_DONPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  If Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

procedure TMasterCtnHECTOB_DONPUB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECTOB_DONPUB.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECTOB_DONPUB.DoReport(report:TComponent);
//var
//  Tabulation : TTabCollection;

begin
(*  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation := TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (4,TkLeft);
      InsertTab (9,TkLeft);
      InsertTab (13,TkLeft);
      InsertTab (14.5,TkLeft);
    end;
    EcritTabulation (Tabulation);
    SAUTLIGNE;
    Ecrit ('INFO');
    inherited Doreport (Report);
    ClearTabulation;
  end;*)
end;

constructor TCustCtnHECTOB_DONPUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  KeyFieldCount := 3;
  self.SQLOrderByStatement := stidordre;
  FFontValeur := TFont.create;
end;

destructor TCustCtnHECTOB_DONPUB.Destroy;
begin
  FFontValeur.Free;
  inherited Destroy;
end;

procedure TCustCtnHECTOB_DONPUB.SetFontValeur(Value: TFont);
begin
  FFontValeur.Assign(Value);
end;

procedure TCustCtnHECTOB_DONPUB.Load;
begin
  inherited Load;
end;

procedure TCustCtnHECTOB_DONPUB.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TMasterCtnHECTOB_VALPUB.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;

procedure TCustCtnHECTOB_DONPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  if Value <> FIDPUBLICATION then Modified := true;
  FIDPUBLICATION := Value;
end;

class procedure TCustCtnHECTOB_DONPUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDGROUPEDONNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDOBJ) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDORDRE) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Ordre d''utilisation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('IDTYPEDONNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DATECREATION') do
   begin
     Visible := false;
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('LIBELLE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Libellé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('LEGENDEAXE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Légende axe';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('VALEURMAX') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Valeur maxi';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VALEURMIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Valeur mini';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VALEURMOY') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Valeur témoin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('VALEURSTD') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ecart type';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 8;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('FORMULE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Formule de calcul';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('IDTYPEMODULE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Type de module';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IDRUBRIQUEPUBLICATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Rubrique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicPublicationRubrique;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Affiche sur le radar';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('COULEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Couleur module';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('COULEURSUPERPOSITION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Couleur superposition module';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('COULEURTEMOIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Couleur fond témoin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('COULEURFOND') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Couleur fond';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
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
   with FieldInfoByName ('NBDECIMALETEXTE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Décimale texte';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('AFFICHEVALEUR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Affiche les valeurs';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('AFFICHETEMOIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Affiche le fond témoin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('COULEURAXERADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Couleur de l''axe du radar';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('GRADUATIONAXERADAR') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Graduation de l''axe du radar';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECTOB_DONPUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IdObj := Owner.CreateNewIdObject(nil);
  DATECREATION := Date;
  COULEUR := rgb(0,255,0);
  COULEURSuperposition := rgb(49,215,40);
  COULEURTEMOIN := rgb(128,128,128);
  COULEURFOND := clWhite;
  AFFICHEVALEUR := false;
  AFFICHETEMOIN := true;
  COULEURAXERADAR := clBlack;
  GRADUATIONAXERADAR := 4;
end;

procedure TCustCtnHECTOB_DONPUB.GenereModule (AStream : TStream; ObjGroupe : TCustCtnHECTOBGROUPEPUB;const W,H : integer; Valeur,ValeurModule,ValeurTemoin : double);
var
  jp: TJpegImage;
  Image : TImage;
  RetraitFond : integer;
  Echelle : double;
  fw,fh : integer;

function TailleModule (Value : double): integer;
begin
  if Value < ValeurMin then
     Result := 0
   else
     Result := trunc((Value-ValeurMin)*Echelle);
end;

begin
  if not Assigned (AStream) then exit;
  RetraitFond := 1;
  Image := TImage.Create (nil);
  jp := TJpegImage.Create;
  if ValeurModule = 0 then
     ValeurModule := Valeur;

  try
    if (ValeurMax-ValeurMin) = 0 then
       Echelle := 1
     else
       Echelle := W /(ValeurMax-ValeurMin);
  except
    Echelle := 1;
  end;

  try
    with Image do
    begin
      Width := W;
      Height := H;
      with Canvas do
      begin
        Brush.Color := ObjGroupe.CouleurFond;
        Pen.Color := Brush.Color;
        Pen.Style := pssolid;
        Rectangle(0, 0,  W,  h);
        if (Valeur = -99)  then
           begin
             Jp.Assign (Image.Picture.Graphic);
             AStream.Size := 0;
             Jp.SaveToStream (AStream);
             exit;
           end;

      if AfficheTemoin then
         begin
           Pen.Color := ObjGroupe.CouleurTemoin;
           Brush.Color := Pen.Color;
           Pen.Style := psSolid;
           Rectangle(0, 0,  TailleModule(ValeurTemoin), H );
         end;
      Brush.Color := ObjGroupe.couleur;
      Pen.Color := Brush.Color;
      Pen.Style := psSolid;
      Rectangle(0, RetraitFond,  TailleModule (ValeurModule),  h-(RetraitFond));

      if ValeurModule > ValeurTemoin then
         ValeurModule := ValeurTemoin;

// Couleur superposition
      Brush.Color := ObjGroupe.CouleurSuperposition;
      Pen.Color := Brush.Color;
      Pen.Style := psSolid;
//      Brush.Bitmap := ;
      Rectangle(0, RetraitFond,  TailleModule (ValeurModule),  h-(RetraitFond));

      if AfficheValeur then
         begin
           Brush.Style := bsClear;
           TextFlags := TextFlags and (not ETO_OPAQUE);
           Font.Assign (ObjGroupe.FontValeur);
           fw := TextWidth (ValeurForm (ObjGroupe.NbDecimaleTexte,Valeur));
           fh := TextHeight (ValeurForm (ObjGroupe.NbDecimaleTexte,Valeur));

           TextOut (1,(h-fh) div 2,ValeurForm (ObjGroupe.NbDecimaleTexte,Valeur));
         end;
      end;
    end;
    Jp.Assign (Image.Picture.Graphic);
    AStream.Size := 0;
    Jp.SaveToStream (AStream);
  finally
    Image.Free;
    jp.Free;
  end;
end;

procedure TCustCtnHECTOB_DONPUB.GenereModule2D (AStream : TStream; ObjGroupe : TCustCtnHECTOBGROUPEPUB;const W,H : integer; ObjDon1,ObjDon2 : TCustCtnHECTOB_DONPUB; Valeur1,ValeurModule1,ValeurTemoin1,Valeur2,ValeurModule2,ValeurTemoin2 : double);
var
  jp: TJpegImage;
  Image : TImage;
  RetraitFond : integer;
  Echelle1,Echelle2 : double;
  fw,fh : integer;
  Milieu : integer;

function TailleModule (Value : double; ValeurMin : double; Echelle : double): integer;
begin
  if Value < ValeurMin then
     Result := 0
   else
     Result := trunc((Value-ValeurMin)*Echelle);
end;

begin
  if not Assigned (AStream) then exit;
  RetraitFond := 1;
  Image := TImage.Create (nil);
  jp := TJpegImage.Create;
  if ValeurModule1 = 0 then
     ValeurModule1 := Valeur1;
  if ValeurModule2 = 0 then
     ValeurModule2 := Valeur2;

  with ObjDon1 do
  try
    if (ValeurMax-ValeurMin) = 0 then
       Echelle1 := 1
     else
       Echelle1 := (W div 2) /((ValeurMax-ValeurMin));
  except
    Echelle1 := 1;
  end;

  with ObjDon2 do
  try
    if (ValeurMax-ValeurMin) = 0 then
       Echelle2 := 1
     else
       Echelle2 := (W div 2) /((ValeurMax-ValeurMin));
  except
    Echelle2 := 1;
  end;

  try
    with Image do
    begin
      Width := W;
      Height := H;
      with Canvas do
      begin
        Pen.Color := ObjGroupe.CouleurFond;
        Brush.Color := Pen.Color;
        Pen.Style := psSolid;
        Rectangle(0, 0,  W,  h);
        Milieu := w div 2;
        if (Valeur1 = -99) or (Valeur2 = -99) then
           begin
             Jp.Assign (Image.Picture.Graphic);
             AStream.Size := 0;
             Jp.SaveToStream (AStream);
             exit;
           end;

      if AfficheTemoin then
         begin
           Pen.Color := ObjGroupe.CouleurTemoin;
           Brush.Color := Pen.Color;
           Pen.Style := psSolid;
           Rectangle(Milieu-TailleModule(ValeurTemoin1,ObjDon1.VALEURMIN,Echelle1), 0, Milieu, H );
           Rectangle(Milieu, 0,  Milieu+TailleModule(ValeurTemoin2,ObjDon2.VALEURMIN, Echelle2), H );
         end;

      Brush.Color := ObjGroupe.couleur;
      Pen.Color := Brush.Color;
      Pen.Style := psClear;;
      Rectangle(Milieu-TailleModule (ValeurModule1,ObjDon1.VALEURMIN,Echelle1), RetraitFond, Milieu,  h-(RetraitFond));
      Rectangle(Milieu, RetraitFond,  Milieu+TailleModule (ValeurModule2,ObjDon2.VALEURMIN,Echelle2),  h-(RetraitFond));

      if ValeurModule1 > ValeurTemoin1 then
         ValeurModule1 := ValeurTemoin1;
      if ValeurModule2 > ValeurTemoin2 then
         ValeurModule2 := ValeurTemoin2;

//Couleur superposition
      Brush.Color := ObjGroupe.CouleurSuperposition;
      Pen.Color := Brush.Color;
      Pen.Style := psSolid;
//      Brush.Bitmap := ;
      if AfficheTemoin then
         Rectangle(Milieu-TailleModule (ValeurModule1,ObjDon1.VALEURMIN,Echelle1), RetraitFond,  Milieu+TailleModule (ValeurModule2,ObjDon2.VALEURMIN,Echelle2),  h-(RetraitFond));

// Dessine axe
      Pen.Color := ObjGroupe.CouleurTemoin;
      Brush.Color := Pen.Color;
      Pen.Style := psSolid;
      MoveTo (Milieu,0);
      Canvas.LineTo (Milieu,h);

      if AfficheValeur then
         begin
           Brush.Style := bsClear;
           TextFlags := TextFlags and (not ETO_OPAQUE);
           Font.Assign (ObjGroupe.FontValeur);
           fw := TextWidth (ValeurForm (ObjGroupe.NbDecimaleTexte,Valeur1));
           fh := TextHeight (ValeurForm (ObjGroupe.NbDecimaleTexte,Valeur1));

//           TextOut (1,(h-fh) div 2,ValeurForm (NbDecimaleTexte,Valeur1));
         end;
      end;
    end;
    Jp.Assign (Image.Picture.Graphic);
    AStream.Size := 0;
    Jp.SaveToStream (AStream);
  finally
    Image.Free;
    jp.Free;
  end;
end;

procedure TCustCtnHECTOB_DONPUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCustCtnHECTOB_DONPUB.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCustCtnHECTOB_DONPUB.GetTableName : String;
begin
  Result := 'HECTOBDONPUB';
end;

function TCtnHECTOB_DONPUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOB_DONPUB;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTOB_DONPUB,TMasterCtnHECTOB_DONPUB]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOB_DONPUB,TCtnHECTOB_DONPUB]);
    RegisterClasses([TMasterCtnHECTOB_DONPUB]);
  except
  end;
end.
