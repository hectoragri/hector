{ 30/04/2016 17:48:16 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 03/10/2014 16:34:58 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 17/12/2013 21:49:47 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 18/08/2013 16:17:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 17/01/2011 23:06:54 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 08/03/2006 18:10:15 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:48:57 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/03/2004 15:27:11 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 08/03/2002 11:36:52 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 08/03/2002 10:46:52 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecFac50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CtnSysTools,
  HeCtn,CtnHecNiv50Lib,CtnHecRiv50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCtnHECFAC50 = class;
  TCustCtnHECFAC50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObj : word;
    FIdRecord : longint;
    FIdTypeFacteur : longint;
    FTypeStat : word;
    FNom : AnsiString;
    FNbNiveaux : word;
    FNbTemoin : word;
    fFacteurControle : boolean;
    fFacteurInteraction : boolean;
    fFacteurDispositif : boolean;
    fUtiliseFormuleTemoin : boolean;
    fFormuleTemoin : TCtnMemoField;
    procedure SetNombreNiveau (value : word);
    procedure SetNbNiveau (value : word);
    procedure SetIdentObj (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetObjectName : String; override;
    function GetFacteurInteraction : boolean;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure Load; override;
    procedure Store; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeFacteur : longint read FIdTypeFacteur write FIdTypeFacteur;
    Property TypeStat : word read FTypeStat write FTypeStat;
    Property Nom : AnsiString read FNom write FNom;
    Property NombreNiveau : word read FNbNiveaux write SetNombreNiveau;
    Property NombreTemoin : word read FNbTemoin write FNbTemoin;
    Property FacteurControle : boolean read FFacteurControle write FFacteurControle;
    Property FacteurInteraction : boolean read GetFacteurInteraction write FFacteurInteraction;
    Property FacteurDispositif : boolean read FFacteurDispositif write FFacteurDispositif;
    Property UtiliseFormuleTemoin : boolean read fUtiliseFormuleTemoin write fUtiliseFormuleTemoin;
    Property FormuleTemoin : TCtnMemoField read FFormuleTemoin write fFormuleTemoin;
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
    Property _01_IdObj : word read FIdObj write FIdObj;
    Property _02_IdRecord : longint read FIdRecord write FIdRecord;
    Property _03_IdTypeFacteur : longint read FIdTypeFacteur write FIdTypeFacteur;
    Property _04_TypeStat : word read FTypeStat write FTypeStat;
    Property _05_Nom : AnsiString read FNom write FNom;
    Property _06_NbNiveau : word read FNbNiveaux write SetNbNiveau;
    Property _07_NbTemoin : word read FNbTemoin write FNbTemoin;
    Property _10_FacteurControle : boolean read FFacteurControle write FFacteurControle;
    Property _11_FacteurInteraction : boolean read FFacteurInteraction write FFacteurInteraction;
    Property _12_FacteurDispositif : boolean read FFacteurDispositif write FFacteurDispositif;
    Property _30_UtiliseFormuleTemoin : boolean read fUtiliseFormuleTemoin write fUtiliseFormuleTemoin;
    Property _40_FormuleTemoin : TCtnMemoField read FFormuleTemoin write fFormuleTemoin;
  private
    function GetListeNiveaux : TCustCtnHecNiv50;
    function GetNiveaux (Index : integer) : TCustCtnHecNiv50;
    function AtFacteur (Index : integer) : TCustCtnHecFac50;
  public
    procedure Complete (Element : byte);
    procedure CopyNiveauxFrom (Source : TCustCtnHecFac50);
    procedure CopyAllNiveauUtilefrom (Source,Cible : byte);
    procedure InitNewNiveaux;
    function InitSelOrdre (SelOrd : TMasterCtnHecRIV50) : boolean;
    function CreateSelOrdre (SelOrd : TMasterCtnHecRIV50; Sel :TMultiSelRec) : boolean;
    procedure SetIdentObjNiveaux (codeEssai : AnsiString; IdObjFact : byte);
    property ListeNiveaux : TCustCtnHecNiv50 read GetListeNiveaux;
    procedure CompleteListeNiveau;
    property Niveaux [Index : integer] : TCustCtnHecNiv50 read GetNiveaux;
    property Facteur [Index : integer] : TCustCtnHecFac50 read AtFacteur;
  end;

  (* Classe composant *)
  TCtnHECFAC50 = class(TCustCtnHECFAC50)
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
  private
  public
// Liste facteur
    procedure CopyAllNiveauUtilefrom (Source,Cible : byte);
    procedure AsStringList (Strings : TStringList; TabsStop : boolean);
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios;

constructor TCustCtnHECFAC50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'Idobj';
//  NameIdOrdre := 'Idobj';
  SQLOrderbyStatement := 'IdentObj ASC,Idobj ASC';
  KeyFieldCount := 2;
end;

function TCustCtnHECFac50.GetTableName : String;
begin
  Result := 'HECFAC50';
end;

function TCustCtnHECFac50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class procedure TCustCtnHECFAC50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTypeFacteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Facteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypefacteurControle;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TypeStat') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 3;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Nom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 100;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=100;
   end;
   with FieldInfoByName ('NbNiveau') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Nombre Niveaux';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
//     MinValue := 1;
//     MaxValue := 99;
   end;
   with FieldInfoByName ('NbTemoin') do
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
   with FieldInfoByName ('facteurControle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Facteur contrôlé';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('facteurinteraction') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Facteur interaction';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('facteurdispositif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Facteur dispositif';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('utiliseformuletemoin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Utilise la formule de calcul des témoins';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('formuletemoin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Formule de calcul du témoin';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     DisplayRows := 15;
     DisplayOrder := 20;
     ChildLinkDictionary := '';
   end;
end;

procedure TCustCtnHECFAC50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject (nil);
end;

function TCustCtnHecFac50.GetObjectName : String;
begin
  Result := 'Fact. '+Nom;
end;

function TCustCtnHecFac50.GetFacteurInteraction : boolean;
begin
  Result := FFacteurInteraction;
  if (fIdObj >= 3) and (not fFacteurDispositif) then
     fFacteurInteraction := true;
end;

function TCustCtnHecFac50.GetNiveaux (Index : integer) : TCustCtnHecNiv50;
var
 Lniv : TCustCtnHecNiv50;

begin
  LNiv := ListeNiveaux;
  if Assigned (LNiv) then
     Result := ListeNiveaux.Niveaux [index]
   else
     Result := nil;
end;

function TCustCtnHecFac50.GetListeNiveaux : TCustCtnHecNiv50;
begin
  Result := CtnList.CtnDetail as TCustCtnHecNiv50;
end;

procedure TCustCtnHecFac50.CompleteListeNiveau;
begin
  if ListeNiveaux <> nil then
     begin
       ListeNiveaux.LoadWithoutMasterSource; //charge si des niveaux existent
       ListeNiveaux.AjusteNombreNiveau (FNbNiveaux);
     end;
end;

procedure TCustCtnHecFac50.CopyAllNiveauUtilefrom (Source,Cible : byte);
begin
  if Assigned (CtnList) then
     if (CtnList.CtnDetail) is TCustCtnHecNiv50 then
      TCustCtnHecNiv50(CtnList.CtnDetail).CopyAllNiveauUtileFrom (Source,Cible);
end;

function TCustCtnHECFac50.InitSelOrdre (SelOrd : TMasterCtnHecRiv50) : boolean;
  {-Initialise l'ordre et la selection de la liste selon le tableau}
var
  ILIG : integer;
  SEL  : integer;
  i,j : integer;

  procedure InitSelOrd (Item : TCustCtnHecRiv50); far;
  begin
    begin
      with AtFacteur (Item.IdObjFacteur) do
        Niveaux[Item.IdObjNiveau].InternalRegroupe := Item.Utile;
    end;
  end;

begin
  Result := false;
  for i := 1 to NombreNiveau do
   Niveaux[i].InternalRegroupe := true;
   
  if SelOrd = nil then exit;


  SEL := 0;
  for i := 0 to SelOrd.CountElement -1 do
   InitSelOrd (selOrd.ObjectItems [i] as TCustCtnHecRiv50);

  Result := true;
end; {InitSelOrdre}

function TCustCtnHECFac50.CreateSelOrdre (SelOrd : TMasterCtnHecRiv50; Sel :TMultiSelRec) : boolean;
var
  ILIG : integer;
  TTemp : TCustCtnHecRiv50;
  NbElem : integer;
  i : integer;
  Niv : TCustCtnHecNiv50;

begin
  if self = nil then exit;
  
  if SelOrd = nil then exit;
  NbElem := SelOrd.CountElement;

  if Sel = nil then exit;

  for i := 1 to NombreNiveau do
  begin
    Niv := Niveaux [i];
    TTemp := SelOrd.GetNiveauUtile (Niv.IdObjFacteur,Niv.IdObjNiveau);
    if not sel.IsInMultiSelRec (i-1) then
       begin
         if not Assigned (TTemp) then
            TTemp := SelOrd.CtnList.CreateAndAddCtnObject as TCustCtnHecRiv50;
        TTemp.IdentObj := SelOrd.IdentObj;
        TTemp.IdObjEssai := SelOrd.IdObjEssai;
        TTemp.IdRecord := SelOrd.IdRecord;
        TTemp.IdObjFacteur := Niv.IdObjFacteur;
        TTemp.IdObjNiveau := Niv.IdObjNiveau;
        TTemp.Utile := false;
      end
    else
      if Assigned (TTemp) then
         SelOrd.Suppress (TTemp);
  end;
  Result := true;
end;

procedure TCustCtnHECFac50.InitNewNiveaux;
var
  i : integer;
  Niv : TCustCtnHecNiv50;

begin
  for i := 1 to NombreNiveau do
  begin
    Niv := Niveaux [i];
//    Niv.IdRecord := 0;
    Niv.CorresNiveau := i;
  end;
end;

procedure TCustCtnHecFac50.CopyNiveauxFrom (Source : TCustCtnHecFac50);
var
  ILIG : integer;
  LSource : TCtnObjectList;
  NivTmp : TCustCtnHecNiv50;

begin
  if Source = nil then exit;
  CtnList.CopyContentFrom (Source.CtnList);
  InitNewNiveaux;
end;

procedure TCustCtnHecFac50.SetNbNiveau (value : word);
begin
  Modified := Value <> FNbNiveaux;
  FNbNiveaux:=Value;
end;

procedure TCustCtnHecFac50.SetNombreNiveau (value : word);
var
  NbNiveau : integer;

begin
  if Value = FNbNiveaux then exit;
  Modified := true;
  FNbNiveaux := Value;
  NbNiveau := CountElement;
  if nbNiveau <> Value then
     begin
       CompleteListeNiveau;
(*
       with CtnList.CtnDetail as TCustCtnHecNiv50 do
        AjusteNombreNiveau (Value)
*)
(*
       if NbNiveau < Value then
          with CtnList.CtnDetail as TCustCtnHecNiv50 do
            AjouteNiveau (Value-NbNiveau)
        else
          with CtnList.CtnDetail as TCustCtnHecNiv50 do
            SupprimeNiveau (Value-NombreNiveau)
*)
     end;
end;

procedure TCustCtnHECFAC50.SetIdentObj (Value : AnsiString);
var
  IdObjFact : byte;
  i : integer;

  procedure SetIdent (item : TCustCtnHecFac50); far;
  begin
    Item.FIdentObj := Value;
    Item.FIdObj := IdObjFact;
    Item.IdRecord := 0;
    Item.SetIdentObjNiveaux (Value,IdObjFact);
    inc (IdObjFact);
  end;

begin
//  if FIdentObj = Value then exit;
  if FIdentObj <> Value then Modified := true;
  FIdentObj := Value;
  FIdRecord := 0;
  IdObjFact := 1;
  for i := 0 to CountDetail -1 do
    SetIdent(ObjectDetails [i] as TCustCtnHecFac50);
end;

procedure TCustCtnHecFac50.SetIdentObjNiveaux (codeEssai : AnsiString; IdObjFact : byte);
begin
  if FIdentObj <> CodeEssai then Modified := true;
  FIdentObj := CodeEssai;
  FIdObj := IdObjFact;
  FIdRecord := 0;
  if Assigned (CtnList) then
     if CtnList.CtnDetail is TCustCtnHecNiv50 then
        TCustCtnHecNiv50(CtnList.CtnDetail).SetIdentObjNiveaux (codeEssai,IdObjFact);
end;

procedure TCustCtnHecFac50.Load;
begin
  inherited Load;
  CompleteListeniveau;

(*
   if Assigned (CtnList) then
      with CtnList.CtnDetail as TCtnHecNiv50 do
      AjusteNombreNiveau (FNbNiveaux);
*)
end;

procedure TCustCtnHECFAC50.Store;
begin
  if Assigned (CtnList) then
     with CtnList.Ctndetail as TCustCtnHecNiv50 do
      VerifieListeNiveau;
  inherited Store;
end;

procedure TCustCtnHECFAC50.Complete (Element : byte);
var
  i : byte;
  ObjTmp : TCustomCtnObject;

begin
  for i := CountDetail to Element-1 do
  begin
    ObjTmp := CtnParentlist.CreateAndAddCtnObject;
    CloneCtnObject (ObjTmp);
  end;
end;

procedure TCustCtnHecFac50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecNiv50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECFAC50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECFAC50;
end;

function TCustCtnHecFac50.AtFacteur (Index : integer) : TCustCtnHecFac50;
begin
  Result := ObjectDetails [index-1] as TCustctnHecfac50;
end;



procedure TCtnHecFac50.CopyAllNiveauUtilefrom (Source,Cible : byte);
var
  i : integer;

  procedure CopieUtile (item : TCustCtnHecFac50); far;
  begin
    Item.CopyAllNiveauUtilefrom (Source,Cible);
  end;

begin
  for i := 0 to CountDetail -1 do
    CopieUtile(ObjectDetails [i] as TCustctnHecFac50);
end;

procedure TCtnHecFac50.AsStringList (Strings : TStringList; TabsStop : boolean);
var
  i : integer;
  ST : AnsiString;

  procedure Ajoute (Item : TCustCtnHecFac50); far;
  begin
    with Item do
    begin
      ST := ' Facteur '+Valeurform (0,IdObj)+' . '+ Nom;
    end;
    with Strings do
        Add (ST);
  end;

begin
  if Strings <> nil then
     Strings.Clear
   else
     exit;
  for i := 0 to CountDetail-1 do
    Ajoute(AtFacteur (i+1));
end;

procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECFAC50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECFAC50,TCtnHECFAC50]);
  except
  end;
end.
