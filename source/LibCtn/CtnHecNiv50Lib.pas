{ 24/02/2017 21:52:37 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.126)  }
{ 19/02/2015 22:26:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.22)  }
{ 19/02/2015 21:14:22 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.159)  }
{ 10/02/2015 23:09:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.64.26)  }
{ 11/12/2014 23:22:48 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 11/12/2014 21:18:02 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 11/12/2014 20:05:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 10.62.62.38)  }
{ 11/02/2014 21:20:31 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 08/06/2013 16:04:39 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/03/2012 19:39:22 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:32 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 03/07/2008 18:03:19 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 24/08/2007 13:09:24 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 08/03/2006 18:10:16 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 14/11/2005 18:03:51 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 03/11/2004 19:26:17 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 26/10/2004 11:52:37 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 11/10/2004 16:19:28 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.143)  }
{ 21/04/2004 14:52:26 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 12:04:31 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 11/04/2003 14:50:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit CtnHecNiv50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifndef hectorlib}
  DB,ComCtrls,CtnListView,
{$endif}
  CtnSysTools,
  HeCtn,CtnHecTob50Lib,CtnHecLot50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECNIV50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjFacteur : word;
    FIdObjNiveau : word;
//    FIdRecord : longint;
//    FUUIdRecord : AnsiString;
    FCorresNiveau : word;
    FTemoin : Boolean;
    FNom : AnsiString;
    FUtile : Boolean;
    FUtileDon1 : longint;
    FUtileDon2 : longint;
    FUtileDon3 : int64;
    FUtileDon4 : int64;
    FCodeNFacteur : AnsiString;
    FRegroupe : Boolean;
    FIdTypeNiveau : longint;
    FIdEchantillon : longint;
    FIdTypeCodeNiveau : longint;
    procedure SetIdentObj (value : AnsiString);
    procedure SetIdObjNiveau (value : word);
    procedure SetIdEchantillon (value : longint);
    function  GetRegroupe : boolean;
    function  GetAskedRegroupe: Boolean;  //ajt JRO 13.12.2011 #268
    procedure SetCodeNFacteur (value : AnsiString);
    procedure SetIdTypeCodeNiveau (value : longint);
  protected
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetObjectName : String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    destructor Destroy; override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property IdObjNiveau : word read FIdObjNiveau write SetIdObjNiveau;
//    Property IdRecord : longint read FIdRecord write FIdRecord;
//    Property UUIdRecord : AnsiString read FUUIdRecord write FUUIdRecord;
    Property AskedRegroupe:Boolean read GetAskedRegroupe; //Ajt JRO 13.11.2011 Accès a regroupe avant "Strore"
    Property PrecedentRegroupe:Boolean read Fregroupe;//Tel qu'il était
    Property CorresNiveau : word read FCorresNiveau write FCorresNiveau;
    Property Temoin : Boolean read FTemoin write FTemoin;
    Property Nom : AnsiString read FNom write FNom;
    Property Utile : Boolean read FUtile write FUtile;
    Property UtileDon1 : longint read FUtileDon1 write FUtileDon1;
    Property UtileDon2 : longint read FUtileDon2 write FUtileDon2;
    Property UtileDon3 : int64 read FUtileDon3 write FUtileDon3;
    Property UtileDon4 : int64 read FUtileDon4 write FUtileDon4;
    Property CodeObjet : AnsiString read FCodeNFacteur write setCodeNFacteur;
    Property Regroupe : Boolean read GetRegroupe write FRegroupe;
    Property IdTypeNiveau : longint read FIdTypeNiveau write FIdTypeNiveau;
    Property IdEchantillon : longint read FIdEchantillon write SetIdEchantillon;
    Property IdTypeCodeNiveau : longint read FIdTypeCodeNiveau write setIdTypeCodeNiveau;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoadList;
    property OnAfterStoreList;
    property OnBeforeLoadList;
    property OnBeforeStoreList;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property _02_IdObjNiveau : word read FIdObjNiveau write SetIdObjNiveau;
//    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
//    Property _23_UUIdRecord : AnsiString read FUUIdRecord write FUUIdRecord;
    Property _04_CorresNiveau : word read FCorresNiveau write FCorresNiveau;
    Property _05_Temoin : Boolean read FTemoin write FTemoin;
    Property _06_Nom : AnsiString read FNom write FNom;
    Property _07_Utile : Boolean read FUtile write FUtile;
    Property _08_UtileDon1 : longint read FUtileDon1 write FUtileDon1;
    Property _09_UtileDon2 : longint read FUtileDon2 write FUtileDon2;
    Property _10_UtileDon3 : int64 read FUtileDon3 write FUtileDon3;
    Property _15_UtileDon4 : int64 read FUtileDon4 write FUtileDon4;
    Property _11_CodeNFacteur : AnsiString read FCodeNFacteur write setCodeNFacteur;
    Property _12_Regroupe : Boolean read FRegroupe write FRegroupe;
    Property _13_IdTypeNiveau : longint read FIdTypeNiveau write FIdTypeNiveau;
    Property _14_IdEchantillon : longint read FIdEchantillon write SetIdEchantillon;
    Property _20_IdTypeCodeNiveau : longint read FIdTypeCodeNiveau write setIdTypeCodeNiveau;
  private
    FSelections : TMultiSelRec;
    FInternalRegroupe : Boolean;
    function GetNiveauxUtiles (Idx : integer; Don : integer) : boolean;
    procedure SetNiveauxUtiles (Idx : integer; Don : integer; Ut : boolean);
    function GetNiveauxUtilesRegroupe (Idx : integer) : boolean;
    procedure SetNiveauxUtilesRegroupe (Idx : integer; Ut : boolean);
    function GetNiveaux (Idx : integer) : TCustCtnHecNiv50;
    function GetNiveauUtile (Don : integer) : boolean;
    function GetNiveauxUtileSel (Don : integer) : TMultiSelRec;
    procedure SetNiveauxUtileSel (Don : integer; Value : TMultiSelRec);
    function GetNiveauxUtileRegroupeSel  : TMultiSelRec;
    procedure SetNiveauxUtileRegroupeSel (Value : TMultiSelRec);
    procedure SetNiveauUtile (Don : integer; Ut : boolean);
    procedure SetIdentObjFact (codeEssai : AnsiString; IdObjFacteur, IdObjNiveau : word);
    procedure AjouteNiveau (UnNbNiv : word);
    procedure SupprimeNiveau (UnNbNiv : word);
  public
//    property Selections : PMultiSelRec read FSelections;
    property InternalRegroupe : Boolean  read FInternalRegroupe write FInternalRegroupe;
    property NiveauxUtileSel [Don : integer] : TMultiSelRec read GetNiveauxUtileSel write SetNiveauxUtileSel;
    property NiveauxUtileRegroupeSel : TMultiSelRec read GetNiveauxUtileRegroupeSel write SetNiveauxUtileRegroupeSel;
    property NiveauxUtiles [Idx : integer; don : integer] : boolean read GetNiveauxUtiles write SetniveauxUtiles;
    property NiveauxUtilesRegroupe [Idx : integer] : boolean read GetNiveauxUtilesRegroupe write SetniveauxUtilesRegroupe;
    property NiveauUtile [don : integer] : boolean read GetNiveauUtile write SetniveauUtile;
    property Niveaux [Idx : integer] : TCustCtnHecNiv50 read GetNiveaux;
    procedure AjusteNombreNiveau (UnNbNiv : word);
    procedure VerifieListeNiveau;
    procedure AsStringList (Value : TStringList; TabsStop : boolean; Don : integer);
{$ifndef hectorlib}
    procedure AsListItems (ListItem : TCtnListView);
{$endif}
    procedure SetIdentObjNiveaux (codeEssai : AnsiString; IdObjFact : byte);
    function CompareOrdreCodeObjet (AListeRef : TCustCtnHecNiv50) : boolean;
    function CompareOrdreCorresNiveau (AListeRef : TCustCtnHecNiv50) : boolean;
    function CompareContenuCodeObjet (AListeRef : TCustCtnHecNiv50) : boolean;
    procedure CopyAllNiveauUtilefrom (DonSource,DonCible : integer);
    procedure CompleteCodeNiveaux (ConfirmeChange : Boolean=false);
  end;

  (* Classe composant *)
type
  TCtnHECNIV50 = class(TCustCtnHECNIV50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure InternalCreateModel; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  private
  public
// Liste des niveaux
    procedure AtInsere (Idx: Integer; Item: Pointer);
  end;

{$ifndef Hectorlib}
type
  TDBLookupComboBoxTOB = class(TDBCustomLookupComboBoxTOB)
  end;


  TDBLookupComboBoxLOTNIV = class(TDBCustomLookupComboBoxLOT)
  end;
{$endif}

procedure Register;

implementation

uses
  CtnConsts,
{$ifndef hectorlib}
  UMessagesDialogs,ObjetsStatutLib,
{$endif}
  CtnDBTools,IDDictios,Constantes;

constructor TCustCtnHECNIV50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  NameIdRecord := 'IdRecord';
//  NameUUIdRecord := 'UUIdRecord';
  NameIdObject := 'IdObj';
//  NameIdOrdre := 'Idobj';
  SQLOrderByStatement := 'IdentObj ASC,IdObjFacteur ASC,IdObjNiveau ASC';
  KeyFieldCount := 3;
end;

Destructor TCustCtnHecNiv50.Destroy;
begin
  if FSelections <> nil then
     FreeMultiSel (FSelections);
  FSelections := nil;
  inherited Destroy;
end;

procedure TCustCtnHECNIV50.SetIdentObj (value : AnsiString);
begin
  if not Modified then
     if FIdentObj <> Value then Modified := true;
  FIdentObj := value;
//  FIdrecord := 0;
end;

procedure TCustCtnHECNIV50.SetIdObjNiveau (value : word);
begin
  if not Modified then
     if FIdObjNiveau <> Value then Modified := true;
  FIdObjNiveau := value;
end;

procedure TCustCtnHECNIV50.SetIdTypeCodeNiveau (value : longint);
begin
  if not Modified then
     if FIdTypeCodeNiveau <> Value then Modified := true;
  FIdTypeCodeNiveau := value;
end;

function TCustCtnHECNIV50.GetObjectName : String;
begin
  Result := nom;
end;

procedure TCustCtnHECNIV50.SetCodeNFacteur(value: AnsiString);
begin
  if not Modified then
     if FCodeNFacteur <> Value then Modified := true;
  FCodeNFacteur := value;
end;

procedure TCustCtnHECNIV50.SetIdEchantillon (value : longint);
begin
  if not Modified then
     if FIdEchantillon <> Value then Modified := true;
  FIdEchantillon := value;
end;

function TCustCtnHECNiv50.GetRegroupe : boolean;
begin
  if FRegroupe then
     Result := (FInternalRegroupe and self.FUtile)
   else
     Result := FRegroupe;
end;


function TCustCtnHECNiv50.GetTableName : String;
begin
  Result := 'HECNIV50';
end;

function TCustCtnHECNiv50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

//Ajt JRO 13.12.2011 #268
function TCustCtnHECNIV50.GetAskedRegroupe: Boolean;
begin
   Result:=(Fregroupe and self.Utile);
end;
//Fin Ajt JRO 13.12.2011 #268

class procedure TCustCtnHECNIV50.SetupFieldsProperties;
begin
   with FieldInfoByName ('CorresNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Temoin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Témoin';
     EditMask := '10';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Nom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('Utile') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Utile';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('CodeNFacteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code Niveau';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('Regroupe') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Regroupe';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('IdTypeNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Niveau Facteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeniveauFacteur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeCodeNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type code Niveau Facteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypefacteurControle;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idechantillon') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 8;
     DisplayLabel := 'Echantillon / lot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('idobjniveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 4;
     DisplayLabel := 'N°';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECNIV50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

procedure TCustCtnHECNIV50.SetIdentObjFact (codeEssai : AnsiString; IdObjFacteur, IdObjNiveau : word);
begin
  IdentObj := codeEssai;
//  FIdRecord := 0;
  FIdObjFacteur := IdObjFacteur;
  FIdObjNiveau := IdObjNiveau;
end;

procedure TCustCtnHecNiv50.SetIdentObjNiveaux (codeEssai : AnsiString; IdObjFact : byte);
var
  i : integer;
  IdObjNiv : integer;

  procedure SetIdent (item : TCustCtnHecNiv50); far;
  begin
    Item.SetIdentObjFact (codeEssai,IdObjFact,IdObjNiv);
    inc (IdObjNiv);
  end;

begin
  if FIdentObj <> CodeEssai then Modified := true;
  IdObjNiv := 1;
  for i := 0 to CountDetail-1 do
    SetIdent(ObjectDetails [i] as TCustCtnHecNiv50);
end;

function TCustCtnHECNIV50.GetNiveauUtile (Don : integer) : boolean;
var
  v : int64;

begin
  Result := false;
  if Don = 0 then
     Result := FUtile
   else
     if Don <= 30 then
        Result := LBitIsSet (FUtileDon1,Don-1)
   else
     if (Don > 30) and (Don <= 60) then
        Result := LBitIsSet (FUtileDon2,Don-1-30)
   else
     if (Don > 60) and (Don <= 120) then
        begin
          v := TInt64BitList(FUtileDon3);
          Result := iBitIsSet (v,Don-1-60);
          FUtileDon3 := int64(v);
        end
   else
     if (Don > 120) and (Don <= 240) then
        begin
          Result := iBitIsSet (TInt64BitList(FUtileDon4),Don-1-120);
          v := TInt64BitList(FUtileDon4);
          Result := iBitIsSet (v,Don-1-120);
          FUtileDon4 := int64(v);
        end;
end;

procedure TCustCtnHECNIV50.SetNiveauUtile (Don : integer; Ut : boolean);
var
  v : int64;

begin
  if Don = 0 then
     FUtile := Ut
   else
     if Don <= 30 then
        begin
          SetBitValue (FUtileDon1,don-1,ut);
        end
   else
     if (Don > 30) and (Don <= 60) then
        begin
          SetBitValue (FUtileDon2,don-1-30,ut);
        end
   else
     if (Don > 60) and (Don <= 120) then
        begin
          v := TInt64BitList(FUtileDon3);
          SetBitValue (v,don-1-60,ut);
          FUtileDon3 := int64(v);
        end
   else
     if (Don > 120) and (Don <= 240) then
        begin
          v := TInt64BitList(FUtileDon4);
          SetBitValue (v,don-1-120,ut);
          FUtileDon4 := int64(v);
        end;
end;

function TCustCtnHecNiv50.GetNiveaux (Idx : integer) : TCustCtnHecNiv50;
begin
  Result := ObjectDetails [Idx-1] as TCustCtnHecNiv50;
end;

procedure TCustCtnHecNiv50.AjouteNiveau (UnNbNiv : word);
var
  ILIG : word;
  NivTemp : TCustCtnHecNiv50;

begin
  for ILIG := 1 to UnNbNiv do
  begin
    NivTemp := CtnParentList.CreateAndAddCtnObject as TCustCtnHecNiv50;
    {Alloue en mémoire le tableau}
    with  NivTemp do
    begin
      IdentObj := FIdentObj;
      IdObjFacteur := FIdObjFacteur;
      IdObjNiveau := CountDetail;
      CodeObjet := '';
      Nom := '';
      Utile := true;
      UtileDon1 := LONGINIT;
      UtileDon2 := LONGINIT;
      UtileDon3 := -1;
      UtileDon4 := -1;
      Temoin := false;
      CorresNiveau := IdObjNiveau;
      Regroupe := true;
      idTypeNiveau := 0;
      idTypeCodeNiveau := Self.FIdTypeNiveau;
    end;
  end;
//  CtnParentList.OrderBy ('IdObjNiveau',true);
  CtnParentList.SortBy ('IdObjNiveau:desc');
end;

procedure TCustCtnHecNiv50.SupprimeNiveau (UnNbNiv : word);
var
  ILIG : word;

begin
  for ILIG := 1 to UnNbNiv do
  begin
    CtnParentList.Suppress (ObjectDetails [CountDetail-1]);
  end;
end;

procedure TCustCtnHecNiv50.AjusteNombreNiveau (UnNbNiv : word);
var
  NbAjoute : integer;

begin
  NbAjoute := UnNbNiv - CountDetail;
  if nbAjoute > 0 then
     AjouteNiveau (NbAjoute)
   else
  if nbAjoute < 0 then
     SupprimeNiveau (-NbAjoute);
end;

procedure TCustCtnHecNiv50.VerifieListeNiveau;
var
  i : integer;
  NivTemp : TCustCtnHecNiv50;

begin
  for i := 0 to CountDetail-1 do
  begin
    NivTemp := ObjectDetails [i]as TCustCtnHecNiv50;
    NivTemp.IdObjNiveau := i+1;
    if NivTemp.IdTypeCodeNiveau = 0 then
       NivTemp.IdTypeCodeNiveau := Self.IdTypeNiveau;
  end;
end;

procedure TCustCtnHecNiv50.CompleteCodeNiveaux(ConfirmeChange : Boolean=false);
var
  i : integer;
  NivTemp : TCustCtnHecNiv50;
  CleRecd : AnsiString;
  NomObjet : AnsiString;
  OldCode : AnsiString;
begin
  for i := 0 to CountDetail-1 do
  begin
    NivTemp := ObjectDetails [i]as TCustCtnHecNiv50;
    OldCode := NivTemp.CodeObjet;

//    if NivTemp.CodeObjet= '' then
    NomObjet := NivTemp.Nom;
    if LitCodeObjet (CleRecd,NomObjet) then
       begin
         if NivTemp.IdTypeCodeNiveau = 0 then
            NivTemp.IdTypeCodeNiveau := Self.IdTypeNiveau;

         if OldCode='' then
            NivTemp.CodeObjet :=  CleRecd
          else
            begin
{$ifndef hectorlib}
              if ((OldCode<>CleRecd) and ConfirmeChange) then
                 if Confirme ('Code objet '+IntToStr(i+1)+' '+NomObjet+' modifié : êtes-vous sur de '+crlf+'vouloir l''enregistrer ?') then
                    NivTemp.CodeObjet :=  CleRecd;
{$endif}
            end;

       end;
  end;
end;

{$ifndef hectorlib}
procedure TCustCtnHecNiv50.AsListItems (ListItem : TCtnListView);
var
  i : integer;
  IT : TListItem;

  procedure Ajoute (Item : TCustCtnHecNiv50);
  begin
    with Item do
    begin
      IT := ListItem.Items.Add;
      IT.Caption := '';
      IT.SubItems.Add (IntToStr(Item.IdObjNiveau));
      IT.SubItems.Add (Item.Nom);
      IT.SubItems.Add (Item.CodeObjet);
      IT.SubItems.Add (StrOuiNon[Item.Temoin]);
      IT.SubItems.Add ((Item.AttributeByName('idtypeniveau').AsDictioItem));
      IT.SubItems.Add (StrOuiNon[Item.Regroupe]);
      IT.SubItems.Add ((Item.AttributeByName('idtypecodeniveau').AsDictioItem));
    end;
  end;

begin
  if ListItem = nil then exit;

  ListItem.BeginUpdate;
  try
    ListItem.Items.Clear;
    for i := 0 to CountDetail-1 do
      Ajoute(Niveaux [i+1]);
  finally
    ListItem.EndUpdate;
  end;
end;
{$endif}

procedure TCustCtnHecNiv50.AsStringList (Value : TStringList; TabsStop : boolean; Don : integer);
var
  i : integer;
  ST : AnsiString;
  U  : char;
  T  : char;

  procedure Ajoute (Item : TCustCtnHecNiv50);
  begin
    U := ' ';
    T := ' ';

    with Item do
    begin
      if GetNiveauUtile (Don) then U := 'X';
      if Temoin then T := 'T';
      if TabsStop then
         ST := U+Tab+T+Tab+ValeurForm (0,Item.IdObjNiveau)+' . '+ Item.Nom
       else
         ST := U+' '+T+'  '+Valeurform (0,Item.IdObjNiveau)+' . '+ Item.Nom;
    end;
    with Value do
        Add (ST);
  end;

begin
  if Value <> nil then
     Value.Clear
   else
     exit;
  for i := 0 to CountDetail-1 do
    Ajoute(Niveaux [i+1]);
end;

procedure TCustCtnHecNiv50.CopyAllNiveauUtilefrom (donSource,donCible : integer);
var
  i : integer;

  procedure CopieUtile (Item : TCustCtnHecNiv50); far;
  begin
    with Item do
    begin
      if GetNiveauUtile (donSource) <> GetNiveauUtile (donCible) then
         SetNiveauUtile (donCible,GetNiveauUtile (donSource));
      Modified := true;
    end;
  end;

begin
  for i := 0 to CountDetail-1 do
    CopieUtile (ObjectDetails [i] as TCustCtnHecNiv50);
end;

{TCtnHecNiv50}

procedure TCtnHecNiv50.InternalCreateModel;
begin
{$ifndef UseSoapOnly}
  inherited;
{$endif}
end;

function TCtnHECNIV50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECNIV50;
end;

procedure TCtnHecNiv50.AtInsere (Idx: Integer; Item: Pointer);
var
  NivTmp : TCustCtnHecNiv50;
  Id : integer;
  i : integer;

  function Insere (It: TCustCtnHecNiv50): Boolean; far;
  begin
    inc (Id);
    if Idx < It.IdObjNiveau then
       Insere := true
     else
       Insere := false;
  end;

begin
  Id := -1;
  nivTmp := nil;
  if CountElement = 0 then
     CtnList.Add (Item)
   else
     begin
       for i := 0 to CountElement -1 do
         if Insere (ObjectItems [i] as TCustCtnHecNiv50) then
            begin
              NivTmp := ObjectItems [i] as TCustCtnHecNiv50;
              Break;
            end;

       if NivTmp = nil then
          CtnList.Add (Item)
        else
          begin
            CtnList.Insert (Id,Item);
          end;
     end;
end;

function TCustCtnHecNiv50.GetNiveauxUtiles (Idx : integer; Don : integer) : boolean;
begin
  Result := Niveaux [idx].GetNiveauUtile (Don);
end;

procedure TCustCtnHecNiv50.SetNiveauxUtiles (Idx : integer; Don : integer; Ut : boolean);
begin
  Niveaux [Idx].SetNiveauUtile (Don,Ut);
end;

function TCustCtnHecNiv50.GetNiveauxUtilesRegroupe (Idx : integer) : boolean;
begin
  Result := Niveaux [idx].Regroupe and
            Niveaux [idx].GetNiveauUtile (0);
end;

procedure TCustCtnHecNiv50.SetNiveauxUtilesRegroupe (Idx : integer; Ut : boolean);
begin
  Niveaux [Idx].Regroupe := Ut;
end;


function TCustCtnHecNiv50.GetNiveauxUtileSel (Don : integer) : TMultiSelRec;
var
  i : integer;
  nbSel : integer;

begin
  NbSel := 0;
  for i := 1 to CountDetail do
   if NiveauxUtiles [i,Don] then
      inc (NbSel);
  if FSelections <> nil then
     FreeMultiSel (FSelections);
  FSelections := AllocMultiSel (NbSel);
  NbSel := 0;
  for i := 1 to CountDetail do
   if NiveauxUtiles [i,Don] then
      begin
        FSelections [NbSel] := i-1;
        inc (NbSel);
      end;
  Result := FSelections;
end;

procedure TCustCtnHecNiv50.SetNiveauxUtileSel (Don : integer; Value : TMultiSelRec);
var
  i : integer;
  U1,U2 : boolean;

begin
  for I := 1 to CountDetail do
  begin
    U1 := NiveauxUtiles [i,Don];
    U2 := Value.isInMultiSelRec (i-1);
    if U1 <> U2 then
       begin
         ObjectDetails [i-1].Modified := true;
         NiveauxUtiles [i,Don] := U2;
       end;
  end;
end;

function TCustCtnHecNiv50.GetNiveauxUtileRegroupeSel : TMultiSelRec;
var
  i : integer;
  nbSel : integer;

begin
  NbSel := 0;
  for i := 0 to CountDetail-1 do
   if NiveauxUtilesRegroupe [i+1] then
      inc (NbSel);
  if FSelections <> nil then
     FreeMultiSel (FSelections);
  FSelections := AllocMultiSel (NbSel);
  NbSel := 0;
  for i := 0 to CountDetail-1 do
   if NiveauxUtilesRegroupe [i+1] then
      begin
        FSelections [NbSel] := i;
        inc (NbSel);
      end;
  Result := FSelections;
end;

procedure TCustCtnHecNiv50.SetNiveauxUtileRegroupeSel (Value : TMultiSelRec);
var
  i : integer;
  U1,U2 : boolean;

begin
  for I := 1 to CountDetail do
  begin
    U1 := NiveauxUtilesRegroupe [i];
    U2 := Value.isInMultiSelRec (i-1);
    if U1 <> U2 then
       begin
         ObjectDetails [i-1].Modified := true;
         NiveauxUtilesRegroupe [i] := U2;
       end;

  end;
end;

function TCustCtnHecNiv50.CompareOrdreCorresNiveau (AListeRef : TCustCtnHecNiv50) : boolean;
var
  ILIG : integer;
  IDX  : integer;

begin
  Result := false;
  if CountDetail <= 0 then exit;
  if AListeRef.CountDetail <= 0 then exit;

  if CountDetail > AListeRef.CountDetail then
     IDX := AListeRef.CountDetail
   else
     IDX := CountDetail;

  for ILIG := 1 to IDX do
  with Niveaux [ILIG] do
  begin
    if (FRegroupe) or (FUtile) then
       if not (Corresniveau = AListeRef.Niveaux [ILIG].CorresNiveau) then
          begin
{$ifndef hectorlib}
            MessageErreur (ids_10079+' '+AListeRef.identobj+' ==> '+IdentObj+' : '+self.Nom);
{$endif}
            exit;
          end;
  end;

  Result := true;
end;

function TCustCtnHecNiv50.CompareOrdreCodeObjet (AListeRef : TCustCtnHecNiv50) : boolean;
var
  ILIG : integer;
  IDX  : integer;

begin
  Result := false;
  if CountDetail <= 0 then exit;
  if AListeRef.CountDetail <= 0 then exit;

  if CountDetail <> AListeRef.CountDetail then exit;

  for ILIG := 1 to CountDetail do
  with Niveaux [ILIG] do
  begin
    if (FRegroupe) or (FUtile) then
       if not (CodeObjet = AListeRef.Niveaux [ILIG].CodeObjet) then
          begin
{$ifndef hectorlib}
            MessageErreur (ids_10079+' '+AListeRef.identobj+' ==> '+IdentObj+' : '+self.Nom);
{$endif}
            exit;
          end;
  end;

  Result := true;
end;

function TCustCtnHecNiv50.CompareContenuCodeObjet (AListeRef : TCustCtnHecNiv50) : boolean;
var
  ILIG : integer;
  Niv  : integer;
  CodeTmp : AnsiString;
  i : integer;

  procedure SetRegroupe (item : TCustCtnHecNiv50; Value : boolean); far;
  begin
    with Item do
      FRegroupe := value;
  end;

  function ChercheCode (List : TCustCtnHecNiv50;Code : AnsiString) : integer; far;
  var
    j : integer;

  begin
    Result := 0;
    for j := 0 to List.CountDetail -1 do
    with List.ObjectDetails [j] as TCustCtnHecNiv50 do
    begin
      if CodeObjet = Code then
        begin
          Regroupe := true;
          Result := j+1;
          Break
        end;
    end;
  end;

begin
  Result := false;
  if CountDetail <= 0 then exit;
  if AListeRef.CountDetail <= 0 then exit;

  if CountDetail <> AListeRef.CountDetail then
     begin
{$ifndef hectorlib}
       MessageErreur (ids_10081+' ==> '+IdentObj+' Nombre de niveau diffèrents '+IntToStr (CountDetail)+'<>'+IntToStr(AListeRef.CountDetail));
{$endif}
//       exit;
     end;

  for i := 0 to CountDetail-1 do
    SetRegroupe(ObjectDetails [i] as TCustCtnHecNiv50,false);

  for ILIG := 1 to AListeRef.CountDetail do
  with AListeRef.Niveaux [ILIG] do
  begin
    Niv := 0;
    CodeTmp := CodeObjet;

    if CodeTmp = '' then
       begin
{$ifndef hectorlib}
         MessageErreur (ids_10081+' - '+self.identobj+' ==> '+IdentObj+' Niveau '+CodeTmp+' '+Nom);
{$endif}
//         exit;
       end;

    if FRegroupe then
       begin
         Niv := ChercheCode(self,CodeTmp);
         if Niv = 0 then
          begin
            FRegroupe := false;
            FUtile := false;
            fCorresNiveau := 0;
{$ifndef hectorlib}
            MessageErreur (ids_10081+' ==> '+IdentObj+' Niveau '+CodeTmp+' '+Nom);
{$endif}
          end
        else
          begin
            self.Niveaux [Niv].FCorresNiveau := FCorresNiveau;
            SetRegroupe(self.Niveaux [Niv],true);
          end;
       end;
  end;

  Result := true;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECNIV50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECNIV50,TCtnHECNIV50]);
  except
  end;
{$ifndef Hectorlib}
  try
    RegisterCtnPropertyEditor('TCtnHECNIV50','CodeNFacteur',TDBLookupComboBoxTOB);
    RegisterCtnPropertyEditor('TCustCtnHECNIV50','CodeNFacteur',TDBLookupComboBoxTOB);
  except
  end;
  try
    RegisterCtnPropertyEditor('TCtnHECNIV50','IdEchantillon',TDBLookupComboBoxLOTNIV);
    RegisterCtnPropertyEditor('TCustCtnHECNIV50','IdEchantillon',TDBLookupComboBoxLOTNIV);
  except
  end;
{$endif}
end.
