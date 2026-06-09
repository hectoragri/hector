{ 17/01/2011 23:08:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:58:36 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit ctnHecTOBGROUPEPUBLib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB, HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TMasterCtnHECTOBGROUPEPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    procedure SetIDPUBLICATION (Value : longint);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
  public
    procedure DoReport (Report:TComponent); override;
 end;

  TCustCtnHECTOBGROUPEPUB = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDPUBLICATION : longint;
    FIDGROUPEDONNEE : longint;
    FIDRECORD : longint;
    FNOM : AnsiString;
    FANNEEDEBUT : AnsiString;
    FANNEEFIN : AnsiString;
    FPUBLIC : boolean;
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
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property NOM : AnsiString read FNOM write FNOM;
    Property ANNEEDEBUT : AnsiString read FANNEEDEBUT write FANNEEDEBUT;
    Property ANNEEFIN : AnsiString read FANNEEFIN write FANNEEFIN;
    property PUBLICWEB : boolean read FPUBLIC write FPUBLIC;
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
    Property _00_IDPUBLICATION : longint read FIDPUBLICATION write SetIDPUBLICATION;
    Property _01_IDGROUPEDONNEE : longint read FIDGROUPEDONNEE write FIDGROUPEDONNEE;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_NOM : AnsiString read FNOM write FNOM;
    Property _05_ANNEEDEBUT : AnsiString read FANNEEDEBUT write FANNEEDEBUT;
    Property _06_ANNEEFIN : AnsiString read FANNEEFIN write FANNEEFIN;
    property _10_PUBLIC : boolean read FPUBLIC write FPUBLIC;
    property _18_COULEUR : TColor read FCOULEUR write FCOULEUR;
    property _19_COULEURFOND : TColor read FCOULEURFOND write FCOULEURFOND;
    property _20_COULEURSUPERPOSITION : TColor read FCOULEURSUPERPOSITION write FCOULEURSUPERPOSITION;
    property _21_AFFICHETEMOIN : boolean read FAFFICHETEMOIN write FAFFICHETEMOIN;
    property _22_COULEURTEMOIN : TColor read FCOULEURTEMOIN write FCOULEURTEMOIN;
    property _23_AFFICHEVALEUR : boolean read FAFFICHEVALEUR write FAFFICHEVALEUR;
    property _24_AFFICHEVALEUR : boolean read FAFFICHEVALEUR write FAFFICHEVALEUR;
    property _26_NBDECIMALETEXTE : word read FNBDECIMALETEXTE write FNBDECIMALETEXTE;
    property _28_COULEURAXERADAR : TColor read FCOULEURAXERADAR write FCOULEURAXERADAR;
    property _29_GRADUATIONAXERADAR : word read FGRADUATIONAXERADAR write FGRADUATIONAXERADAR;
    property _30_FONTVALEUR : TFont read FFontValeur write SetFontValeur;
  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECTOBGROUPEPUB = class(TCustCtnHECTOBGROUPEPUB)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetAliasDatabase : String; override;
    function GetTableName : String; Override;
    function GetChildCtnClass : TCtnClass; override;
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
  CtnSysTools,CtnHecTOB_DONPubLib;

constructor TMasterCtnHECTOBGROUPEPUB.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

procedure TMasterCtnHECTOBGROUPEPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  If Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

procedure TMasterCtnHECTOBGROUPEPUB.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECTOBGROUPEPUB.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECTOBGROUPEPUB.DoReport(report:TComponent);
begin
end;

constructor TCustCtnHECTOBGROUPEPUB.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := 'IDGROUPEDONNEE';
  KeyFieldCount := 2;
  FFontValeur := TFont.create;
end;

destructor TCustCtnHECTOBGROUPEPUB.Destroy;
begin
  FFontValeur.Free;
  inherited Destroy;
end;

procedure TCustCtnHECTOBGROUPEPUB.SetFontValeur(Value: TFont);
begin
  FFontValeur.Assign(Value);
end;

procedure TCustCtnHECTOBGROUPEPUB.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TMasterCtnHECTOB_DONPUB.CreateWithDataset (self)).CreateCtnLink := true;
     end;
end;


procedure TCustCtnHECTOBGROUPEPUB.SetIDPUBLICATION (Value : longint);
begin
  if not Modified then
  If Value <> FIDPUBLICATION then Modified:=True;
  FIDPUBLICATION := Value;
end;

class procedure TCustCtnHECTOBGROUPEPUB.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDPUBLICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IDGROUPEDONNEE') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NOM') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
   with FieldInfoByName ('ANNEEDEBUT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Année début';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
   end;
   with FieldInfoByName ('ANNEEFIN') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Année Fin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeAnnee;
     ChildLinkDictionary := '';
     Size :=4;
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

procedure TCustCtnHECTOBGROUPEPUB.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  IDGROUPEDONNEE := Owner.CreateNewIdObject(nil);
  Nom := 'Groupe '+IntToStr (IDGROUPEDONNEE);
  COULEUR := rgb(0,255,0);
  COULEURSuperposition := rgb(49,215,40);
  COULEURTEMOIN := rgb(128,128,128);
  COULEURFOND := clWhite;
  AFFICHEVALEUR := false;
  AFFICHETEMOIN := true;
  COULEURAXERADAR := clBlack;
  GRADUATIONAXERADAR := 4;
end;

procedure TCustCtnHECTOBGROUPEPUB.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECTOBGROUPEPUB.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECTOBGROUPEPUB;
end;

function TCtnHECTOBGROUPEPUB.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECTOBGROUPEPUB.GetTableName : String;
begin
  Result := 'HECTOBGROUPEPUB';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECTOBGROUPEPUB,TMasterCtnHECTOBGROUPEPUB]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECTOBGROUPEPUB,TCtnHECTOBGROUPEPUB]);
    RegisterClasses([TMasterCtnHECTOBGROUPEPUB]);
  except
  end;
end.
 