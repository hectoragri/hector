{ 17/01/2011 23:07:28 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 04/11/2004 17:59:19 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.151)  }
{ 18/03/2002 18:17:35 (GMT+1:00) > [escriou on DELLXPS450_HE] checked in   }
{ 18/03/2002 18:17:12 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecMoy50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn, ObjetsEssaiLib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECMOY50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjListe : word;
    FIdObjFacteur : word;
    FIdObjNiveau : word;
    FIdRecord : longint;
    FValeur : Double;
    FValeurTemoin : Double;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property IdObjListe : word read FIdObjListe write FIdObjListe;
    Property IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Valeur : Double read FValeur write FValeur;
    Property ValeurTemoin : Double read FValeurTemoin write FValeurTemoin;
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
    Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_IdObjListe : word read FIdObjListe write FIdObjListe;
    Property _02_IdObjFacteur : word read FIdObjFacteur write FIdObjFacteur;
    Property _03_IdObjNiveau : word read FIdObjNiveau write FIdObjNiveau;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_Valeur : Double read FValeur write FValeur;
    Property _06_ValeurTemoin : Double read FValeurTemoin write FValeurTemoin;
  private
    FLigne,
    FColonne      : byte;
    FClasse : AnsiString;
//Gestion de la liste
    function GetMoyennes (Index : integer) : TCustCtnHECMOY50;
  public
    procedure _CopyFrom (Source : TCustCtnHECMOY50);
    procedure CopyFrom (Source : TMoyenneDonnee);
    procedure CopyTo (Cible : TMoyenneDonnee);
    procedure CopyFromDonCalc (Source : TDonneeCalc);
    procedure SetValeur (AValeur : double; AClasse : AnsiString);
    procedure SetLC (ALig,ACol : byte);
    procedure ClearDonCalc;
    procedure IncClasse (AClasse : AnsiString);
    function GetAsInteger : integer;
    function GetAsDouble : double;
    property Classe : AnsiString read FClasse write FClasse;
    procedure Tri (Descendant : boolean);
    procedure ListClearDonCalc;
    procedure PrepareListe (NbNiv : byte);
    property Moyennes [index : integer] : TCustCtnHecMoy50 read GetMoyennes; default;
  end;


  (* Classe composant *)
type
  TCtnHECMOY50 = class(TCustCtnHECMOY50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;



procedure Register;

implementation

uses
  CtnDBTools,IDDictios,CtnConsts;

constructor TCustCtnHECMOY50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  KeyFieldCount := 4;
end;

class procedure TCustCtnHECMOY50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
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
     Size :=8;
   end;
   with FieldInfoByName ('IdObjListe') do
   begin
     Alignment := taRightJustify;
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
   with FieldInfoByName ('IdObjFacteur') do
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
   with FieldInfoByName ('IdObjNiveau') do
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
   with FieldInfoByName ('IdRecord') do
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
   with FieldInfoByName ('Valeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Valeur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('ValeurTemoin') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Valeur Témoin';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECMOY50.SetLC (ALig, ACol : byte);
begin
  FLigne := ALig;
  FColonne := ACol;
end;

procedure TCustCtnHECMOY50.SetValeur (AValeur : Double; AClasse : AnsiString);
begin
  FValeur := AValeur;
  FClasse := AClasse;
end;

procedure TCustCtnHECMOY50.ClearDonCalc;
begin
  FLigne := 0;
  FColonne := 0;
  FValeur := 0;
  FValeurTemoin := 0;
  FClasse:= '';
end;

procedure TCustCtnHECMOY50._CopyFrom (Source : TCustCtnHECMOY50);
begin
  if Source <> nil then
     begin
       SetValeur (Source.Valeur,Source.Classe);
       SetLC (Source.FLigne,Source.FColonne);
     end
   else
     ClearDonCalc;
end;

procedure TCustCtnHECMOY50.CopyFrom (Source : TMoyenneDonnee);
begin
  if Source <> nil then
     begin
       SetValeur (Source.Valeur,Source.Classe);
       SetLC (Source.Ligne,Source.Colonne);
     end
   else
     ClearDonCalc;
end;

procedure TCustCtnHECMOY50.CopyTo (Cible : TMoyenneDonnee);
begin
  if Cible <> nil then
     begin
       Cible.SetValeurClasse (Valeur,Classe);
       Cible.SetLigneColonne (FLigne,FColonne);
     end
   else
     Cible.ClearDonCalc;
end;

procedure TCustCtnHECMOY50.CopyFromDonCalc (Source : TDonneeCalc);
begin
  if Source <> nil then
     begin
       SetValeur (Source.Valeur,'');
       SetLC (Source.Ligne,Source.Colonne);
     end
   else
     ClearDonCalc;
end;

procedure TCustCtnHECMOY50.IncClasse (AClasse : AnsiString);
begin
  FClasse := FClasse+AClasse
end;

function TCustCtnHECMOY50.GetAsInteger : integer;
begin
  Result := round (FValeur);
end;

function TCustCtnHECMOY50.GetAsDouble : double;
begin
  Result := FValeur;
end;

procedure TCustCtnHECMOY50.PrepareListe (NbNiv : byte);
var
  I : byte;

begin
  for I := 1 to NbNiv do
    CtnParentList.CreateAndAddCtnObject;
end;

function TCustCtnHECMOY50.GetMoyennes (Index : integer) : TCustCtnHECMOY50;
begin
  Result := TCustCtnHECMOY50 (CtnParentList.ObjectItems [Index-1]);
end;

procedure TCustCtnHECMOY50.ListClearDonCalc;
var
  i : integer;

  procedure VideElem (Item : TCustCtnHECMOY50); far;
  begin
    Item.ClearDonCalc;
  end;

begin
  for i := 0 to CtnParentList.Count -1 do
    VideElem(TCustCtnHECMOY50(CtnParentList.ObjectItems[i]));
end;

procedure TCustCtnHECMOY50.Tri (Descendant : boolean);
label
  SortieBoucle1,
  SortieBoucle2;
var
  Indx, Jndx, Inc : integer;
  Val : double;
  FVal : TCustCtnHECMOY50;

begin
  FVal := CtnParentList.CreateCtnObject as TCustCtnHECMOY50;
  Inc := 1;
  repeat
    Inc := 3 * Inc + 1
  until Inc > CtnParentList.count;

  repeat
    Inc := Inc div 3;
    for Indx := Inc + 1 to CtnParentList.count do
    begin
      Val := Moyennes [Indx].Valeur;
      FVal.CopyContentFrom (Moyennes [Indx]);
      Jndx := Indx;
      if Descendant then
         begin
           while Moyennes [Jndx-Inc].Valeur < Val do
           begin
              Moyennes [Jndx].CopyContentFrom (Moyennes [Jndx-Inc]);
              Jndx := Jndx - Inc;
              if Jndx <= Inc then goto SortieBoucle1
           end;
           SortieBoucle1 : Moyennes [Jndx].CopyContentFrom (FVal);
         end
       else
         begin
           while Moyennes [Jndx-Inc].Valeur > Val do
           begin
             Moyennes [Jndx].CopyContentFrom (Moyennes [Jndx-Inc]);
             Jndx := Jndx - Inc;
             if Jndx <= Inc then goto SortieBoucle2
           end;
           SortieBoucle2 : Moyennes [Jndx].CopyContentFrom (FVal);
         end;
    end;
  until Inc = 1;
  FVal.Free;
end;

function TCtnHecMOY50.GetTableName : String;
begin
  Result := 'HECMOY50';
end;

function TCtnHECMOY50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECMOY50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECMOY50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECMOY50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECMOY50,TCtnHECMOY50]);
  except
  end;
  try
  except
  end;
end.
