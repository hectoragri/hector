{ 08/05/2018 22:32:34 (GMT+2:00) > [herve.escriou] checked in   }
{ 03/02/2017 21:01:17 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 20/03/2016 21:50:00 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 16/09/2015 22:55:07 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.62.34)  }
{ 13/05/2013 22:18:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/07/2012 00:05:32 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 04/05/2012 22:10:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:13 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 14/11/2010 00:27:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 02/11/2007 14:21:33 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 01/08/2006 18:56:45 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 08/03/2006 18:10:13 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 10/10/2005 18:19:09 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 06/08/2003 16:24:15 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecCar50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls,
  DB,
{$ifdef AppliHector}
{$ifndef HectorLib}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
{$endif}
  HeCtn,
  CtnHecFac50Lib,CtnHecNiv50Lib, CtnHecDis50Lib,CtnHecOrd50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCtnHECCAR50 = class;
  TCustCtnHECCAR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdRecord : longint;
    FNbLigsEssai : word;
    FNbColsEssai : word;
    FNbRepEssai : word;
    FRepUtile : int64;
    FRepUtileReg : int64;
    FNbFactsControle : word;
    FNbFactsReel : word;
    FIdDispositif : longint;
    FCalCulCollet : Boolean;
    fIdObjLocInfo : longint;
    FIdTypeAnalyse : longint;
    FLgParc : Double;
    FNbRg : word;
    FEcartRg : Double;
    FRepUtile2 : int64;
    fNbDonneeManquante : integer;
    fMinRepetition : integer;
    fIdInformation_Stade : integer;
    procedure SetIdDispositif (value: longint);
    procedure SetIdTypeAnalyse (value: longint);
    procedure SetIdObjLocInfo (value: longint);
    procedure SetIdentObj (value : AnsiString);
    procedure SetRepUtileReg (value : int64);
    function GetRepUtileReg : int64;
    procedure SetNbLigsEssai (value : word);
    procedure SetNbColsEssai (value : word);
    procedure SetNbRepEssai (value : word);
    procedure SetLgParc (value : double);
    procedure SetNbRg (value : word);
    procedure SetEcartRg (value : double);
    procedure setIdInformation_Stade(const Value: integer);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure ClearContent; override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property Lignes : word read FNbLigsEssai write SetNbLigsEssai;
    Property Colonnes : word read FNbColsEssai write SetNbColsEssai;
    Property Repetitions : word read FNbRepEssai write SetNbRepEssai;
    Property RepUtile : int64 read FRepUtile write FRepUtile;
    Property RepUtile2 : int64 read FRepUtile2 write FRepUtile2;
    Property RepetitionsUtileReg : int64 read GetRepUtileReg write SetRepUtileReg;
    Property FacteursControles : word read FNbFactsControle write FNbFactsControle;
    Property FacteursReels : word read FNbFactsReel write FNbFactsReel;
    Property IdDispositif : longint read FIdDispositif write SetIdDispositif;
    Property IdObjLocInfo : longint read FIdObjLocInfo write SetIdObjLocInfo;
    Property CalCulCollet : Boolean read FCalCulCollet write FCalCulCollet;
    Property IdTypeAnalyse : longint read FIdTypeAnalyse write SetIdTypeAnalyse;
    Property LgParc : Double read FLgParc write SetLgParc;
    Property NbRg : word read FNbRg write SetNbRg;
    Property EcartRg : Double read FEcartRg write SetEcartRg;
    property NbDonneeManquante : integer read fNbDonneeManquante write fNbDonneeManquante;
    property MinRepetition : integer read fMinRepetition write fMinRepetition;
    property IdInformation_stade : integer read fIdInformation_Stade write setIdInformation_Stade;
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
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _02_NbLigsEssai : word read FNbLigsEssai write SetNbLigsEssai;
    Property _03_NbColsEssai : word read FNbColsEssai write SetNbColsEssai;
    Property _04_NbRepEssai : word read FNbRepEssai write SetNbRepEssai;
    Property _05_RepUtile : int64 read FRepUtile write FRepUtile;
    Property _06_NbFactsControle : word read FNbFactsControle write FNbFactsControle;
    Property _07_NbFactsReel : word read FNbFactsReel write FNbFactsReel;
    Property _08_IdDispositif : longint read FIdDispositif write SetIdDispositif;
    Property _16_CalCulCollet : Boolean read FCalCulCollet write FCalCulCollet;
    Property _17_RepUtileReg : int64 read FRepUtileReg write FRepUtileReg;
    Property _20_IdObjLoc : longint read FIdObjLocInfo write SetIdObjLocInfo;
    Property _21_IdTypeAnalyse : longint read FIdTypeAnalyse write SetIdTypeAnalyse;
    Property _25_LgParc : Double read FLgParc write SetLgParc;
    Property _26_NbRg : word read FNbRg write SetNbRg;
    Property _27_EcartRg : Double read FEcartRg write SetEcartRg;
    Property _30_RepUtile2 : int64 read FRepUtile2 write FRepUtile2;
    property _36_NbDonneeManquante : integer read fNbDonneeManquante write fNbDonneeManquante;
    property _40_MinRepetition : integer read fMinRepetition write fMinRepetition;
    property _44_IdInformation_stade : integer read fIdInformation_Stade write setIdInformation_Stade;
  protected
  private
    function GetDispositionNiveauFacteur : TCtnHecDis50;
    function GetDispositionParcelleUtile : TCtnHecOrd50;
    function GetListeFacteurs : TCtnHecFac50;
    function GetLibelleDispositif : AnsiString;
    function GetFacteur (fact : integer): TCustCtnHecFac50;
    function GetNomFacteur (fact : integer) : AnsiString;
    procedure SetNomFacteur (fact : integer; nom : AnsiString);
    function GetNombreNiveauxFacteur (fact : integer) : integer;
    procedure SetNombreNiveauxFacteur (fact : integer; niveau : integer);
    function GetListeNiveauxFacteur (fact : integer) : TCustCtnHecNiv50;
    function AtFacteur (Index : integer) : TCustCtnHecFac50;
    function GetTypeFacteur (facteur : integer) : byte;
    procedure SetTypeFacteur (facteur : integer; value : byte);
    procedure SetRepetitionsUtile (ARep : byte; value : boolean);
    function GetRepetitionsUtile (ARep : byte): boolean;
  public
    property TypeFacteur [fac : integer] : byte read GetTypeFacteur write SetTypeFacteur;
    property NomFacteur [fact : integer] : AnsiString read GetNomFacteur write SetNomFacteur;
    property DispositionNiveauFacteur : TCtnHecDis50 read GetDispositionNiveauFacteur;
    property DispositionParcelleUtile : TCtnHecOrd50 read GetDispositionParcelleUtile;
    property ListeFacteurs : TCtnHecFac50 read GetListeFacteurs ;
    property LibelleDispositif : AnsiString read GetLibelleDispositif;
    property Facteurs [fact : integer]: TCustCtnHecFac50 read GetFacteur;
    property NombreNiveauxFacteur [fact : integer] : integer read GetNombreNiveauxFacteur write SetNombreNiveauxFacteur;
    procedure InitListeFacteur;
    procedure Reset;
    procedure ValideIdDispositif;
    property ListeNiveauxFacteur [fact : integer] : TCustCtnHecNiv50 read GetListeNiveauxFacteur;
    procedure CopyAllNiveauUtilefrom (donSource,donCible : integer);
    function CopyParametresFrom (source : TCustCtnHeccar50) : boolean;
//    function CopyAllFrom (source : TCustCtnHecCar50) : boolean;
// ListeFacteur
    procedure Store; override;
    procedure Load; override;
    procedure EnleveVide;
    procedure ResetRepetitionUtile;
    property RepetitionsUtile [ARep : byte] : boolean read GetRepetitionsUtile write setRepetitionsUtile;
  end;


  (* Classe composant *)
  TCtnHECCAR50 = class(TCustCtnHECCAR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    procedure SetCreateCtnNodes (value : boolean); override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetTableName : String; override;
    function GetaliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
//   property CreateCtnLink;
  end;

{$ifdef AppliHector}
type
  TDBLookupEssai = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;
{$endif}

procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,CtnSysTools,IDDictios,Dictios,Constantes,ObjetsEssaiLib;

constructor TCustCtnHECCAR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  ClearContent;
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

procedure TCustCtnHECCAR50.ClearContent;
begin
  inherited ClearContent;
  FRepUtile := LONGINIT;
  FCalculCollet := true;
end;

class procedure TCustCtnHECCAR50.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     DisplayLabel := 'Code de l''essai';
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NbDonneeManquante') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre maxi données manquantes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 0;
     MaxValue := 99;
   end;
   with FieldInfoByName ('minRepetition') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre mini de répétitions';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 0;
     MaxValue := 99;
   end;
   with FieldInfoByName ('NbLigsEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Lignes';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 1;
     MaxValue := 99;
   end;
   with FieldInfoByName ('NbColsEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Colonnes';
     EditMask := '';
     Visible := true;
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 1;
     MaxValue := 99;
   end;
   with FieldInfoByName ('NbRepEssai') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Répétitions ';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MaxValue := 30;
     MinValue := 1;
   end;
   with FieldInfoByName ('RepUtile') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('NbFactsControle') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Facteurs Contrôlés';
     EditMask := '0';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     MinValue := 1;
     MaxValue := 2;
   end;
   with FieldInfoByName ('NbFactsReel') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdDispositif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Dispositif';
     EditMask := '';
     Visible := true;
     Dictionary := diDicDispositif;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdTypeAnalyse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Type statistique possible';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeAnalyseDispositif;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('TirageDispositif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Tirage';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('CalCulCollet') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('RepUtileReg') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('LgParc') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Longueur parcelles en m';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 9;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('NbRg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Nombre rangs/parcelle';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('EcartRg') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Ecartement entre rangs en cm';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 9;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

function TCustCtnHECCAR50.AtFacteur (Index : integer) : TCustCtnHecFac50;
begin
  Result := CtnList.ObjectItems [index-1] as TCustCtnHecFac50;
end;

procedure TCustCtnHECCAR50.SetNbColsEssai (value : word);
begin
  if fNbColsEssai <> value then Modified := true;
  fNbColsEssai := value;
end;

procedure TCustCtnHECCAR50.SetNbRepEssai (value : word);
begin
  if fNbRepEssai <> value then Modified := true;
  fNbRepEssai := value;
end;

procedure TCustCtnHECCAR50.SetLgParc (value : double);
begin
  if fLgParc <> value then Modified := true;
  fLgParc := value;
end;

procedure TCustCtnHECCAR50.SetNbRg (value : word);
begin
  if fNbRg <> value then Modified := true;
  fNbRg := value;
end;

procedure TCustCtnHECCAR50.SetEcartRg (value : double);
begin
  if fEcartRg <> value then Modified := true;
  fEcartRg := value;
end;

procedure TCustCtnHECCAR50.SetNbLigsEssai (value : word);
begin
  if fNbLigsEssai <> value then Modified := true;
  fNbLigsEssai := value;
end;

procedure TCustCtnHECCAR50.ResetRepetitionUtile;
begin
  ClearAllBits(fRepUtile);
  ClearAllBits(fRepUtile2);
end;

function TCustCtnHECCAR50.GetRepetitionsUtile (ARep : byte): boolean;
begin
  if Arep <= 60 then
     Result :=  iBitIsSet (RepUtile,Arep-1)
   else
     Result :=  iBitIsSet (RepUtile2,Arep-61);
end;

procedure TCustCtnHECCAR50.SetRepetitionsUtile (ARep : byte; value : boolean);
begin
  if ARep <= 60 then
     begin
       if value then
          RepUtile := SetInt64Bit (RepUtile, ARep-1)
        else
          RepUtile := ClearInt64Bit (RepUtile, ARep-1);
     end
   else
     begin
       if value then
          RepUtile2 := SetInt64Bit (RepUtile2, ARep-61)
        else
          RepUtile2 := ClearInt64Bit (RepUtile2, ARep-61);
     end;
end;

procedure TCustCtnHECCAR50.Store;
begin
  EnleveVide;
  // contournement d'un bug de mise à 0 des valeurs du dispositif
  if (Lignes*colonnes*FacteursControles*FNbRepEssai )= 0 then
     modified := false;

(*
  if IdInformation_Stade = 0 then
     IdInformation_Stade := CreateIdCtnObject ('TCtnHecLoc50');
*)
  inherited Store;
end;

procedure TCustCtnHECCAR50.ValideIdDispositif;
begin
  if FacteursControles > 1 then
     case IdDispositif of
       IDDispBloc,IDDispCarreLatin,
       IDDispRepetitionSansBloc,IDDispRandomisation,
       IDDispSpatial,IDDispBlocsIncomplets,
       IDDispAlphaPlan,IDDispAlphaPlanLatin :
         IdDispositif := IDDispFactorielBloc;
     end
   else
  if FacteursControles = 1 then
     case IdDispositif of
       IDDispFactorielSansBloc,IDDispFactorielBloc,
       IDDispSplitPlot,IDDispCrissCross :
         IdDispositif := IDDispBloc;
     end;
end;

procedure TCustCtnHECCAR50.Load;
begin
  inherited Load;
  case FacteursControles of
    0: FacteursReels:=0;
    1: FacteursReels := FacteursControles;
    2: Facteursreels := FacteursControles+1;
    3: FacteursReels := FacteursControles+3;
  end; //fin case..Of

  case IdDispositif of
    IDDispBlocsIncomplets,
    IDDispAlphaPlan :
       FacteursReels := FacteursReels+1;
    IDDispAlphaPlanLatin :
       FacteursReels := FacteursReels+3;
  end;
end;

procedure TCustCtnHECCAR50.EnleveVide;
var
  I     : byte;
  Vide     : boolean;

begin
  for i := 1 to CountElement do
  if i > FNbFactsReel then
     Suppress (AtFacteur (I));

  repeat
    Vide := true;
    for I := 1 to CountElement do
    begin
      with AtFacteur (I) do
       if TypeStat = 99 then
          begin
            CtnList.FreeAt (I-1);
            Vide := false;
            Break;
          end;
    end;
  until Vide;
end;

procedure TCustCtnHECCAR50.CopyAllNiveauUtilefrom (donSource,donCible : integer);
var
  i : integer;

  procedure CopieUtile (item : TCustCtnHecFac50);
  begin
    Item.CopyAllNiveauUtilefrom (donSource,donCible);
  end;

begin
  for i := 0 to CtnList.Count-1 do
    CopieUtile(Objectitems [i] as TCustCtnHecFac50);
end;

function TCustCtnHECCAR50.GetListeFacteurs : TCtnHecFac50;
begin
  Result := CtnList.CtnDetail as TCtnHECFac50;
end;

procedure TCustCtnHECCAR50.InitListeFacteur;
var
  L : TCustCtnHECFac50;
  i : integer;

begin
  L := GetListeFacteurs;
  Case IdDispositif of
     IDDispFactorielSansBloc,
     IDDispFactorielBloc,
     IDDispSplitPlot,
     IDDispCrissCross,
     IDDispSplitPlot123,
     IDDispSplitPlot1_23,
     IDDispSplitPlot12_3,
     IDDispCrissCross123,
     IDDispCrissCross1_23 :
       begin
         case facteursControles of
           2: Facteursreels := FacteursControles+1;
           3: FacteursReels := FacteursControles+3;
         end;
         with L do
         if CountElement < FacteursReels then
            Complete (FacteursReels);
         l := objectItems[FacteursReels-1] as TCustCtnHECFac50;
         l.FacteurInteraction := true;
       end;
     IDDispAlphaPlan :
       begin
         FacteursReels := FacteursControles+1;
         with L do
         if CountElement < FacteursReels then
            Complete (FacteursReels);
         l := objectItems[FacteursReels-1] as TCustCtnHECFac50;
         l.FacteurDispositif := true;
         l.Nom := 'Facteur bloc';
       end;
     IDDispCarreLatin : ;
     IDDispAlphaPlanLatin  :
       begin
         FacteursReels := FacteursControles+3;
         with L do
         if CountElement < FacteursReels then
            Complete (FacteursReels);

         l := objectItems[FacteursReels-3] as TCustCtnHECFac50;
         l.FacteurDispositif := true;
         l.Nom := 'Facteur ligne';
         l := objectItems[FacteursReels-2] as TCustCtnHECFac50;
         l.FacteurDispositif := true;
         l.Nom := 'Facteur colonne';
         l := objectItems[FacteursReels-1] as TCustCtnHECFac50;
         l.FacteurDispositif := true;
         l.Nom := 'Facteur bloc';
//         FacteursReels := FacteursControles;
       end;
   else
     begin
       FacteursReels := FacteursControles;
         with L do
         if CountElement < FacteursReels then
            Complete (FacteursReels);
     end;
   end;
end;

function TCustCtnHECCAR50.GetDispositionNiveauFacteur : TCtnHecdis50;
begin
  Result := GetNodeByClassName (TCtnHecDis50.ClassName) as TCtnHecDis50;
end;

function TCustCtnHECCAR50.GetDispositionParcelleUtile : TCtnHecOrd50;
begin
  Result := GetNodeByClassName (TCtnHecOrd50.ClassName) as TCtnHecOrd50;
end;

procedure TCustCtnHECCAR50.SetIdentobj (value : AnsiString);
begin
  if FIdentObj <> Value then Modified := true;
  FIdentObj := Value;
//  FIdRecord := 0;
  if GetDispositionNiveauFacteur <> nil then
     GetDispositionNiveauFacteur.IdentObj:= Value;
  if GetDispositionParcelleUtile <> nil then
     GetDispositionParcelleUtile.IdentObj := Value;
  if Assigned (CtnList) then
     if CtnList.CtnDetail is TCustCtnHecFac50 then
        TCustCtnHecFac50(CtnList.CtnDetail).IdentObj := Value;
end;

procedure TCustCtnHECCAR50.setIdInformation_Stade(const Value: integer);
begin
  if FIdInformation_Stade <> Value then Modified := true;
  FIdInformation_Stade := Value;
end;

procedure TCustCtnHECCAR50.SetRepUtileReg (value : int64);
begin
  if FRepUtileReg <> Value then Modified := true;
  FRepUtileReg := Value;
end;

function TCustCtnHECCAR50.GetRepUtileReg : int64;
begin
  if FRepUtileReg = 0 then
     RepetitionsUtileReg := RepUtile;
  Result := FRepUtileReg;
end;

procedure TCustCtnHECCAR50.Reset;
begin
  ClearAllContent;

  FRepUtile := LONGINIT;
  FCalculCollet := true;
end;

function TCustCtnHECCAR50.GetFacteur (fact : integer): TCustCtnHecFac50;
begin
  Result := nil;
  if fact <= CountElement then
     Result := ObjectItems [fact-1] as TCustCtnHecFac50;
end;

function TCustCtnHECCAR50.GetNombreNiveauxFacteur (fact : integer) : integer;
var
  FactTmp : TCustCtnHecFac50;

begin
  Result := 0;
  factTmp :=  GetFacteur (fact);
  if Assigned (FactTmp) then
      Result := FactTmp.NombreNiveau;
end;

procedure TCustCtnHECCAR50.SetNombreNiveauxFacteur (fact : integer; niveau : integer);
var
  FactTmp  : TCustCtnHecFac50;

begin
  FactTmp := GetFacteur (fact);
  if FactTmp = nil then exit;
  FactTmp.NombreNiveau := niveau;
end;

function TCustCtnHECCAR50.GetNomFacteur (fact : integer) : AnsiString;
begin
  Result := '';

  case fIdDispositif of
    IDDispBlocsIncomplets,
    IDDispAlphaPlan :
      case fact of
        0 : Result := 'Répliques';
        2 : Result := 'Blocs';
      else
        Result := GetFacteur (fact).Nom;
      end;
    IDDispAlphaPlanLatin :
      case fact of
        0 : Result := 'Répliques';
//        2 : Result := 'Blocs';
        2 : Result := 'Colonnes';
        3 : Result := 'Lignes';
        4 : Result := 'Blocs';
      else
        Result := GetFacteur (fact).Nom;
      end;
   else
     begin
       if GetFacteur (fact) = nil then exit;
       Result := GetFacteur (fact).Nom;
     end;
  end;
end;

procedure TCustCtnHECCAR50.SetNomFacteur (fact : integer; nom : AnsiString);
begin
   if GetFacteur (fact) = nil then exit;
  GetFacteur (fact).Nom := nom;
end;

function TCustCtnHECCAR50.GetTypeFacteur (facteur : integer) : byte;
begin
  Result := 0;
  if GetFacteur (facteur) = nil then exit;
  Result := GetFacteur (facteur).TypeStat;
end;

procedure TCustCtnHECCAR50.SetTypeFacteur (facteur : integer; value : byte);
begin
  if GetFacteur (facteur) = nil then exit;
  GetFacteur (facteur).TypeStat := value;
end;

function TCustCtnHECCAR50.GetListeNiveauxFacteur (fact : integer) : TCustCtnHecNiv50;
begin
  Result := nil;
  if GetFacteur (fact) = nil then exit;
  Result := GetFacteur (fact).CtnList.CtnDetail as TCustCtnHecNiv50;
end;

procedure TCustCtnHECCAR50.SetIdDispositif (value: longint);
begin
  if Value < NewID then
     FIdDispositif := Value + 400000
   else
     FIdDispositif := Value;
end;

procedure TCustCtnHECCAR50.SetIdTypeAnalyse (value: longint);
begin
  if fIdTypeAnalyse <> value then Modified := true;
  FIdTypeAnalyse := Value;
end;

procedure TCustCtnHECCAR50.SetIdObjLocInfo (value: longint);
begin
  if FidObjLocinfo <> Value then Modified := true;
  FidObjLocInfo := Value;
end;

function TCustCtnHECCAR50.GetLibelleDispositif : AnsiString;
begin
  if Dictionnaires = nil then exit;
  Result := Dictionnaires.IdToLibelle (idDic[diDicDispositif],cLangage,0,IdDispositif,self.AliasDatabase);
end;

function TCustCtnHECCAR50.CopyParametresFrom (Source : TCustCtnHECCAR50) : boolean;
  {-Recopie les paramètres d'un essai dans un autre}
begin
  CopyContentFrom (Source);
  Result := true;
end;


(*
function TCustCtnHECCAR50.CopyAllFrom (source : TCustCtnHECCAR50) : boolean;
  {-Recopie les facteurs et le dispositif d'un essai dans un autre}
begin
  Result := true;
end;
*)


{TCtnHecCar50}
function TCtnHECCAR50.GetTableName : String;
begin
  Result := 'HECCAR50';
end;

function TCtnHecCar50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECCAR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECCAR50;
end;

procedure TCtnHecCar50.SetCreateCtnNodes (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       InsertNode (TCtnHecDis50.CreateWithDataset (self));
       InsertNode (TCtnHecOrd50.CreateWithDataset (self));
     end;
end;

procedure TCtnHecCar50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecFac50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

{$ifdef AppliHector}
{ TDBLookupEssai }
function TDBLookupEssai.AddItem: boolean;
begin
end;

procedure TDBLookupEssai.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'identobj';
    Listfield := 'IdentObj:10;Rubrique:30;LieuEssai:30';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;

    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupEssai.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by '+AliasTable+'.cleannee, '+AliasTable+'.identobj ';
end;
{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECCAR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECCAR50,TCtnHECCAR50]);
  except
  end;

{$ifdef AppliHector}
  RegisterCtnPropertyeditor('TCtnHECCAR50','Identobj',TDBLookUpEssai);
{$endif}

end.
