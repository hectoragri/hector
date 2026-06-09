{ 03/06/2013 23:24:28 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 24/05/2012 19:57:02 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:07:42 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:45:53 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 04/03/2004 11:12:37 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecPro50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef Android}
  Windows,
  Messages,
  Graphics, Controls, Forms, Dialogs,
  DB,
  Informations,
{$else}
{$endif}
  SysUtils, Classes,
  HeCtn;

const
   TCustCtnHECPRO50_gui ='{B6A5560C-53D5-411F-84C9-6F01A0F05936}';
   (* Classe ancêtre utilisée comme classe détail*)
type
  trTraitement = (trGaucho90,trTachigaren40,trForce4,trImprimo);

type
{$ifndef Android}
  TCustCtnHECPRO50 = class(TCustomCtnInformation)
{$else}
  TCustCtnHECPRO50 = class(TCustomCtnObject)
{$endif}
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdTraitement : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdTypeProduit : longint;
    FIdProduit : longint;
    FDose : Double;
    FIdUnite : longint;
    Procedure SetIdentobj(value:String);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdTypeProduit : longint read FIdTypeProduit write FIdTypeProduit;
    Property IdProduit : longint read FIdProduit write FIdProduit;
    Property Dose : Double read FDose write FDose;
    Property IdUnite : longint read FIdUnite write FIdUnite;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property _03_IdObj : longint read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _06_IdTypeProduit : longint read FIdTypeProduit write FIdTypeProduit;
    Property _07_IdProduit : longint read FIdProduit write FIdProduit;
    Property _08_Dose : Double read FDose write FDose;
    Property _09_IdUnite : longint read FIdUnite write FIdUnite;
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
{$ifndef Android}
    function GetInternalAsEdiXML : String; override;
{$else}
{$endif}
    class function GetCtnClassID : string; override;
   Public
    Procedure DoReport(report:TComponent); override;
    procedure AjouteTraitementString (const value : String);
  end;


  (* Classe composant *)
type
  TCtnHECPRO50 = class(TCustCtnHECPRO50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
    property OnAfterCreateObject;
  end;

type
  TCustCtnMelanges_Phyto = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdObjLoc : longint;
    FIdTraitement : longint;
    FIdRecord : longint;
    FIDDGAL : String;
    FIDFICHE : String;
    FAMM  : String;
    FDATEDEPOT : TDate;
    FANNEEHOMOLOGATION : TDate;
    FPHRASE_PRECONISATION : TCtnMemoField;
    FSTATUT : longint;
    Procedure SetIdentobj(value:String);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdDGAL : String read FIdDgal write FIdDgal;
    Property IdFiche : String read FIdFiche write FIdFiche;
    Property Amm : String read FAmm write FAmm;
    Property DateDepot : TDate read FDateDepot write FDateDepot;
    Property ANNEEHOMOLOGATION : TDate read FANNEEHOMOLOGATION write FANNEEHOMOLOGATION;
    Property Statut : longint read FStatut write FStatut;
    Property Phrase_preconisation : TCtnMemoField read FPhrase_preconisation write FPhrase_preconisation;
  published
    { Déclarations publiées }
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdTraitement : longint read FIdTraitement write FIdTraitement;
    Property _06_IdRecord : longint read FIdRecord write FIdRecord;
    Property _07_IdDGAL : String read FIdDgal write FIdDgal;
    Property _08_IdFiche : String read FIdFiche write FIdFiche;
    Property _09_Amm : String read FAmm write FAmm;
    Property _10_DateDepot : TDate read FDateDepot write FDateDepot;
    Property _11_ANNEEHOMOLOGUATION : TDate read FANNEEHOMOLOGATION write FANNEEHOMOLOGATION;
    Property _12_Statut : longint read FStatut write FStatut;
    Property _13_Phrase_preconisation : TCtnMemoField read FPhrase_preconisation write FPhrase_preconisation;
  end;

type
  TCtnMelanges_phyto = class(TCustCtnMelanges_phyto)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    procedure SetCreateCtnLink (value : boolean); override;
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
  CtnConsts,
{$ifndef Android}
  CtnDBTools,
  CtnSysTools,
  WPToolsInterface,
{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,
  Dictios,
  Constantes,
  CtnHECLOC50Lib;

constructor TCustCtnHECPRO50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdOrdre;
  SQLOrderByStatement := 'IDOrdre ASC';
  KeyFieldCount:=4;
end;

procedure TCustCtnHECPRO50.SetIdentobj(value: String);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECPRO50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdTraitement') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTypeProduit') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type produit';
     EditMask := '';
     Visible := true;
     Dictionary := diDicProduitPhyto; //En fait typeproduitPhyto qui existe pas
     ChildLinkDictionary := 'IdProduit';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdProduit') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Produit';
     Visible := true;
     Dictionary := diDicProduitPhyto;//Varie selon le dictionnaire virtuel.
     ChildLinkDictionary := '';
     ChildLinkUnit := 'idunite';
   end;
   with FieldInfoByName ('Dose') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Dose';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 15;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECPRO50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  o : TCustomCtnObject;

begin
//  Idobj := Owner.CreateNewIdObject(nil);
  if owner <> nil then
     o := Owner.LastObject;
  if o<> nil then
     begin
       IdTypeProduit := TCustCtnHecPro50(o).IdTypeProduit;
     end;

end;
(*
    var
  Tabulation : TTabCollection;
  Ligne      : AnsiString;

begin
   with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (IDToLibelle (IDDic[DidicTypeEnnemi],IDTypeEnnemi)+TAB+
           IDToLibelle (IdToIdSousDictio(IDDic[DidicTypeEnnemi],IDTypeEnnemi),IDEnnemi)+TAB+
           IDToLibelle (IDDic[didicStadesAdventices],IDStade)+TAB+
           ValeurForm (2,Infestation)+TAB+
           IDToLibelle (IDDic[DidicUniteMesure],IDUnite));
  end;
end;
   *)
procedure TCustCtnHECPRO50.DoReport(Report:Tcomponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
(*
    Ecrit (
    IDToLibelle (IDToIdSousDictio (IDDic[DiDicTypeTraitement],IDTypeProduit),IDProduit)+TAB+
                 ValeurForm (2,Dose)+TAB+
                 IdToLibelle (IDDic[DiDicUniteMesure],IdUnite));
*)
    Ecrit (AttributeByName ('IdProduit').AsDictioItem+TAB+
                 ValeurForm (2,Dose)+TAB+
                 AttributeByName ('idunite').AsDictioItem);
  end;
{$endif}
end;


procedure TCustCtnHECPRO50.AjouteTraitementString (const value : String);
var
  Obj : TCustCtnHecPRO50;

begin
  inherited;
  if not Assigned (CtnParentList) then exit;
  Obj := CtnParentList.CreateAndAddCtnObject as TCustCtnHecPRO50;  //CustomCtnObject
  with Dictionnaires do
  begin
//    Obj.IdTraitement := 0;
    try
      Obj.IdTypeProduit := StrToInt(ExtractWord (2,value,[';']));
    except
    end;
    try
      Obj.IdProduit := StrToInt (ExtractWord (3,value,[';']));
    except
    end;
    try
      Obj.Dose := StrToFloat(ExtractWord (4,Value,[';']));
    except
    end;
    try
      Obj.IdUnite := StrToInt (ExtractWord (5,Value,[';']));
    except
    end;
  end;
end;

function TCustCtnHECPRO50.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TCustCtnHECPRO50.GetCtnClassID: string;
begin
  Result := TCustCtnHECPRO50_gui;
end;

{$ifndef android}
function TCustCtnHECPRO50.GetInternalAsEdiXML: String;
var
  I  : Integer;
  specific : boolean;
  attr : TAttribute;

begin
	result := '';
  result := result + tagStr('type_intrant', 'Traitement');
  result := result + TagStr('nom_intrant', AttributeByName('idproduit').AsDictioItem);
	result := result + AttributeByName('dose').AsTag('dose');
  result := result + tagStr('unite', AttributeByName('idUnite').AsDictioItem );
  result :=  TagStr('intrant', result);
end;
{$endif}

function TCustCtnHECPRO50.GetTableName: String;
begin
  Result:='HECPRO50';
end;

function TCtnHECPRO50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPRO50;
end;


constructor TCustCtnMelanges_phyto.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
end;

procedure TCustCtnMelanges_Phyto.SetIdentobj(value: String);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnMelanges_phyto.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdentObj) do
   begin
     Visible := false;
     Size := 8;
   end;
   with FieldInfoByName ('Iddgal') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Identifiant DGAL';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 40;
   end;
   with FieldInfoByName ('Idfiche') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Identifiant ITB';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 20;
   end;
   with FieldInfoByName ('amm') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'AMM';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     Size := 20;
   end;
   with FieldInfoByName ('statut') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 25;
     DisplayLabel := 'Statut';
     EditMask := '';
     Visible := true;
     Dictionary := diDicPhytoStatutDepot;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('phrase_preconisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Préconisation';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('ANNEEHOMOLOGATION') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Année homologation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'yyyy';
   end;
   with FieldInfoByName ('DATEDEPOT') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date dépot';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
end;

procedure TCtnMelanges_phyto.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecPro50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnMelanges_phyto.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnMelanges_phyto.GetTableName: String;
begin
  Result:='MELANGES_PHYTO';
end;

function TCtnMelanges_phyto.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnMelanges_phyto;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECPRO50, TCtnMelanges_phyto]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECPRO50,TCtnHECPRO50,TCustCtnMelanges_phyto,TCtnMelanges_phyto]);
{$ifndef Android}
    RegisterInformationClass ([TCtnHECPRO50]);
{$else}
{$endif}
  except
  end;
end.
