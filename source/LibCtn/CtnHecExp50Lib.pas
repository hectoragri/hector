{ 05/05/2014 22:33:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 16/03/2014 20:03:26 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/03/2014 10:17:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.190)  }
{ 04/12/2013 15:52:18 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 04/12/2013 15:46:35 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.160)  }
{ 05/07/2012 00:00:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/04/2012 22:56:18 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/01/2012 22:45:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 13/01/2012 21:17:24 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2012 23:51:58 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 02/01/2012 19:48:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/01/2012 23:42:43 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 31/12/2011 19:09:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 20:58:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 04/01/2011 22:45:00 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 13/06/2010 20:43:26 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:38 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/03/2010 23:03:39 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 09/03/2010 22:45:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 22/05/2007 18:15:59 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 09/06/2005 18:33:33 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 11/04/2003 16:22:20 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{ 11/04/2003 14:45:23 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
{$INCLUDE Directives.pas}
unit CtnHecExp50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows, Messages,
  Graphics, Controls,
{$ifdef AppliHector}
{$ifndef HectorLib}
   Forms, Dialogs,uMessages,
  DbCtrls,StdCtrls, CtnDBCtrls,
  WPToolsInterface,
{$endif}
{$endif}

{$else}
{$endif}
  SysUtils, Classes,
  HeCtn,
  CtnHecAdr50Lib;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECEXP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdRecord : longint;
    FCodeRegion : String;
    FUsine : String;
    FIdAdresse : longint;
    FIdPaiement : longint;
    FExperimentateur : String;
    FIdUsage : longint;
    fuuidRecord : String;
    FIdAuteur : longint;
    fIdTypeAcces : longint;
    procedure SetIdentObj(value:String);
  private
    procedure setExperimentateur(const Value: String);
  private
    procedure setIdUsage(const Value: longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property CodeRegion : String read FCodeRegion write FCodeRegion;
    Property Usine : String read FUsine write FUsine;
    Property IdAdresse : longint read FIdAdresse write FIdAdresse;
    Property IdPaiement : longint read FIdPaiement write FIdPaiement;
    Property Experimentateur : String read FExperimentateur write setExperimentateur;
    Property IdUsage : longint read FIdUsage write setIdUsage;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    property OnAfterStore;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _07_CodeRegion : String read FCodeRegion write FCodeRegion;
    Property _02_Usine : String read FUsine write FUsine;
    Property _03_IdAdresse : longint read FIdAdresse write FIdAdresse;
    Property _04_IdPaiement : longint read FIdPaiement write FIdPaiement;
    Property _05_Experimentateur : String read FExperimentateur write setExperimentateur;
    Property _06_IdUsage : longint read FIdUsage write FIdUsage;
    Property _10_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _12_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  private
    { Déclarations privées }
  public
    function GetAdresse : TCustCtnHecAdr50;
    function GetAdressePaiement : TCustCtnHecAdr50;
    procedure DoReport (Report : TComponent); override;
    function GetCodePostal : String;
  end;


  (* Classe composant *)
type
  T_CtnHECEXP50 = class(TCustCtnHECEXP50)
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

  TCtnHECEXP50 = class(T_CtnHECEXP50)
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
    procedure Store; override;
    procedure Suppress; override;
  end;

  TCtnHECEXP50Local = class(T_CtnHECEXP50)
  protected
    procedure SetCreateCtnLink (value : boolean); override;
    function GetAliasDatabase : String; override;
  public
    { Déclarations publiques }
  end;

type
  TCustCtnHECEXP_usage = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    FIdobj : longint;
    FIdRecord : longint;
    FIdUsage : longint;
//    fIdenqueteSite : integer;
//    fAvancementFormulaire : integer;
    procedure SetIdentObj(value:String);
    procedure setIdObj(const Value: longint);
    procedure setidUsage (value : integer);
    procedure setidEnqueteSite (value : integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
//    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
    Property IdObj : longint read FIdobj write setIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdUsage : longint read FIdUsage write setIdUsage;
//    Property IdEnqueteSite : longint read FIdEnqueteSite write setIdEnqueteSite;
//    Property AvancementFormulaire : integer read fAvancementFormulaire write fAvancementFormulaire;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
    Property _02_IdObj : longint read FIdobj write setIdObj;
    Property _05_IdRecord : longint read FIdRecord write FIdRecord;
    Property _06_IdUsage : longint read FIdUsage write setIdUsage;
//    Property _07_AvancementFormulaire : integer read fAvancementFormulaire write fAvancementFormulaire;
//    Property _0_IdEnqueteSite : longint read FIdEnqueteSite write setIdEnqueteSite;
  private
    { Déclarations privées }
  public
  end;


  (* Classe composant *)
type
  TCtnHECEXP_usage = class(TCustCtnHECEXP_usage)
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

type
  TMasterCtnHECEXP_usage = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    procedure SetIdentObj(value:String);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
  private
    { Déclarations privées }
  published
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

type
  TCtnHECEXP_usage_selection = class(TCustCtnHECEXP_usage)
  private
    FIdSelection : longint;
    procedure SetIdselection(value:integer);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdSelection : longint read FIdSelection write setIdSelection;
  published
    Property _05_IdSelection : longint read FIdSelection write setIdSelection;
  end;

type
  TMasterCtnHECEXP_usage_Selection = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : String;
    procedure SetIdentObj(value:String);
  protected
    class function GetCtnClassID : string; override;
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    Property IdentObj : String read FIdentObj write SetIdentObj;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : String read FIdentObj write SetIdentObj;
  private
    { Déclarations privées }
  published
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

{$ifndef android}
{$ifdef AppliHector}
{$ifndef HectorLib}
type
  TDBLookupComboBoxIdAdresse = class(TDBTableLookupComboBox)
  public
    constructor Create (AOwner : TComponent); override;
  end;

type
  TDBLookupIdAdresse = class(TDBTableLookup)
  protected
    procedure DropDown; override;
//    function  KeyValue: variant;override;//Ajt 24.02.2012
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;
{$endif}
{$endif}
{$endif}


procedure Register;

implementation

uses
  CtnConsts,
{$ifndef android}
  CtnDBTools,
  CtnSysTools,
{$else}
  Android.CtnSysTools,
{$endif}
  IDDictios,
  Dictios,
  Constantes,
  Informations,
  CtnHECLOC50Lib,
  CtnHecRam50Lib;


constructor TCustCtnHECEXP50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldcount := 1;
end;

procedure TCustCtnHECEXP50.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

procedure TCustCtnHECEXP50.setIdUsage(const Value: longint);
begin
  if not Modified then
     If Value<>FIdUsage then Modified:=True;
  FIdUsage := Value;
end;

class procedure TCustCtnHECEXP50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := TRUE;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('IdTypeacces') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Droit d''accès';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicTypeAcces;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('Idauteur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Auteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicListeUtilisateursHector;//diDicAuteursHector;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('CodeRegion') do
   begin
     Visible := false;
     Size :=1;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := False;
   end;
   with FieldInfoByName ('Usine') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Usine';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSucrerie;
     ChildLinkDictionary := '';
     Size :=60;
   end;
   with FieldInfoByName ('IdAdresse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Adresse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdPaiement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Adresse Paiement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Experimentateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := False;
     DisplayWidth := 0;
     DisplayLabel := 'Exploitation';
     Visible := true;
     Size :=60;
   end;
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Usage Exploitation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Usage Exploitation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdAvancementSaisie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := true;
     DisplayWidth := 30;
     DisplayLabel := 'Etat formulaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicAvancementFormulaire;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

function TCustCtnHECEXP50.GetAdresse : TCustCtnHecAdr50;
var
  i : integer;
  s : String;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    s := CtnObjectNodes [i].CtnMasterFields;
    s := StripChar (S,';');
    if AnsiCompareText(s,'idadresse') = 0 then
       begin
         Result := CtnObjectNodes [i] as TCustCtnHecAdr50;
         Break;
       end;
  end;
end;

function TCustCtnHECEXP50.GetCodePostal : String;
var
  adr : TCustCtnHecAdr50;

begin
  Result := '';
  Adr := GetAdresse;
  if Adr <> nil then
     Result := Adr.CodePostal;
end;

class function TCustCtnHECEXP50.GetCtnClassID: string;
begin
  result := '{AC537E76-F5E4-4B77-8176-5322BD7204A6}';
end;

procedure TCustCtnHECEXP50.setExperimentateur(const Value: String);
begin
  if not Modified then
     If Value<>FExperimentateur then Modified:=True;
  FExperimentateur := Value;
end;

function TCustCtnHECEXP50.GetAdressePaiement : TCustCtnHecAdr50;
var
  i : integer;
  s : String;

begin
  Result := nil;
  if Assigned (CtnObjectNodes) then
  for i := 0 to CtnObjectNodes.Count -1 do
  begin
    s := CtnObjectNodes [i].CtnMasterFields;
    s := StripChar (S,';');
    if AnsiCompareText(s,'idpaiement') = 0 then
       begin
         Result := CtnObjectNodes [i] as TCustCtnHecAdr50;
         Break;
       end;
  end;
end;

procedure TCustCtnHECEXP50.Doreport(Report:Tcomponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit ('Références exploitation ');
    EcritBordure (65);
    Ecrit ('Usine'+Tab+Usine);

    EcritBordure (65);
    SAUTLIGNE;
    if IdAdresse <> 0 then
       if GetAdresse <> nil then
       GetAdresse.DoReport (Report);
    if IdAdresse <> IdPaiement then
       if IdPaiement <> 0 then
          if GetAdressePaiement <> nil then
             GetAdressePaiement.DoReport (Report);
  end;
{$endif}
end;

function T_CtnHecExp50.GetTableName: String;
begin
  Result := 'HECEXP50';
end;

function T_CtnHECEXP50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECEXP50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHecEXP50.SetCreateCtnLink (value : boolean);
var
//  A : TCtnHecAdr50;
  A : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       A := TCtnHecAdr50.CreateWithDataset (self);
       A.CtnMasterFields := 'IDADRESSE';
       A.CreateCtnLink := true;
       InsertNode (A);
       A := TCtnHecAdr50.CreateWithDataset (self);
       A.CtnMasterFields := 'IDPAIEMENT';
       A.CreateCtnLink := true;
       InsertNode (A);

       A := TMasterCtnHecExp_Usage.CreateWithDataset(self);
       A.CreateCtnLink := true;
       InsertNode (A);
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCtnHECEXP50.Store;
var
  CtnLocal : TCustomCtnObject;

begin
  inherited Store;
  if not Assigned (ParamUtilisateur) then exit;
  if not ParamUtilisateur.IsDelegation then exit;

  CtnLocal := TCtnHECEXP50Local.CreateWithDataset (self);
  try
    if not SameText(AliasDatabase,CtnLocal.AliasDatabase) then
       begin;
         CtnLocal.CopyContentFrom (self);
         CtnLocal.Store;
       end;
  finally
    CtnLocal.Free;
  end;
end;

procedure TCtnHECEXP50.Suppress;
begin
  inherited Suppress;
end;

function TCtnHECEXP50Local.GetAliasDatabase : String;
begin
//  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := stAliasHector_Local;
end;

procedure TCtnHecEXP50Local.SetCreateCtnLink (value : boolean);
var
//  A : TCtnHecAdr50Local;
  A : TCustomCtnObject;

begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       A := TCtnHecAdr50Local.CreateWithDataset (self);
       A.CtnMasterFields := 'IDADRESSE';
       A.CreateCtnLink := true;
       InsertNode (A);
       A := TCtnHecAdr50Local.CreateWithDataset (self);
       A.CtnMasterFields := 'IDPAIEMENT';
       A.CreateCtnLink := true;
       InsertNode (A);

       A := TMasterCtnHecExp_Usage.CreateWithDataset(self);
       A.CreateCtnLink := true;
       InsertNode (A);
     end;
  inherited SetCreateCtnLink (value);
end;


function T_CtnHECEXP50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECEXP50;
end;

{$ifdef AppliHector}
{$ifndef HectorLib}
constructor TDBLookupComboBoxIdAdresse.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
(*
  CreateQuery (self,LkupDataset,stAliasHector_Local,nil);
  with LkupDataset do
  begin
    TransactionActive;
    if not Active then
       begin
       end;
  end;
*)
{$endif}
  LkupDataset.Open;
  ListSource := ListDataSource;
  KeyField := 'IdAdresse';
//  Listfield := 'IdAdresse;LibelleAffichage;CPCommune';
  Listfield := 'IdAdresse;Nom;Commune';
  DropdownRows := 20;
  DropDownWidth := 650;
  DropdownAlign := daRight;
  Color := clYellow;
{$endif}
end;

function TDBLookupIdAdresse.AddItem: boolean;
begin
  SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertAdr);
  inherited AddItem;
end;

procedure TDBLookupIdAdresse.DropDown;
begin
  Keyfield := 'idAdresse';
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    Listfield := 'IdAdresse:8;Nom:20;Prenom:20;CodePostal:6;Commune:20';
    DropdownRows := 20;
    EnableAddItem := true;
    EnableSearch := true;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue; //lkupDataset.fieldbyname(keyfield).AsString;
        self.SelectAll;
*)
       end;
  finally
    freeForm;
  end;
end;


//Ajt 24.02.2012
(*
function TDBLookupIdAdresse.KeyValue: variant;
var
  aux:string;

  function ajt(ch2 :string):string;
  begin
    result:=trim(aux+ch2);
  end;

begin
     Result := '';
     aux:='';
     if (KeyField <> '') then exit;
     //Ajt 24.02.2012 : on ne veut pas d'adresse vide
     with LkupDataset do
     begin
        aux:=ajt(fieldByname('Nom').AsString);
        aux:=ajt(fieldByname('PreNom').AsString);
        aux:=ajt(fieldByname('Denomination').AsString);
        if (length(aux)<4) then KeyField:='';
        if (fieldByname('CodeRegion').AsString='') then KeyField:='';
     end;
     Result := LkupDataset.fieldbyname(Keyfield).AsString;
end;
*)
//Fin Ajt 24.02.2012


function TDBLookupIdAdresse.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by adr.nom ';

(*
  ' select adr.* from TS$Select_OR(''HECADR50'', :cherche, 0) TS '+
  ' left join  hecadr50 adr  on adr.fts_id = ts.obj_id '+
  ' order by adr.nom ';
*)
end;
{$endif}
{$endif}



{ TCtnHECEXP_usage }

function TCtnHECEXP_usage.GetAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECEXP_usage.GetChildCtnClass: TCtnClass;
begin
  Result := TCtnHECEXP_usage;
end;

function TCtnHECEXP_usage.GetTableName: String;
begin
  Result := 'HECEXPUSAGE';
end;


{ TCustCtnHECEXP_usage }

constructor TCustCtnHECEXP_usage.Create(AOwner: TComponent);
begin
  inherited;
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  KeyFieldCount := 2;
  SQLOrderByStatement := ' idusage desc';
end;

class function TCustCtnHECEXP_usage.GetCtnClassID: string;
begin
  Result := '{672DF91B-3D80-408E-ACE8-00DD3238549E}';
end;

procedure TCustCtnHECEXP_usage.setidEnqueteSite(value: integer);
begin
(*
  if not Modified then
     If Value<>FIdenqueteSite then Modified:=True;
  FIdenqueteSite:=Value;
*)
end;

procedure TCustCtnHECEXP_usage.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

procedure TCustCtnHECEXP_usage.setIdObj(const Value: longint);
begin
  if not Modified then
     If Value<>FIdObj then Modified:=True;
  FIdobj := Value;
end;

procedure TCustCtnHECEXP_usage.setidUsage(value: integer);
begin
  if not Modified then
     If Value<>FIdUsage then Modified:=True;
  FIdUsage:=Value;
end;

(*
procedure TCustCtnHECEXP_usage.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject (nil);
end;
*)

class procedure TCustCtnHECEXP_usage.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdUsage') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Usage Exploitation';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUsageExperimentateur;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

{ TCtnHECEXP_usage_selection }

constructor TCtnHECEXP_usage_selection.Create(AOwner: TComponent);
begin
  inherited;
  NameIdObject := stIdObj;
end;

class function TCtnHECEXP_usage_selection.GetCtnClassID: string;
begin
  Result := '{8BF518D6-1B59-432D-A26F-6C2618459C99}';
end;

procedure TCtnHECEXP_usage_selection.SetIdselection(value: integer);
begin
  if not Modified then
     If Value<>FIdselection then Modified:=True;
  FIdSelection:=Value;
end;

class procedure TCtnHECEXP_usage_selection.SetupFieldsProperties;
begin
  inherited;
   with FieldInfoByName ('Idselection') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Condition';
     EditMask := '';
     Visible := true;
     Dictionary := diDicConditionsRecherche;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


{ TMasterCtnHECEXP_usage_Selection }

constructor TMasterCtnHECEXP_usage_Selection.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

class function TMasterCtnHECEXP_usage_Selection.GetCtnClassID: string;
begin
  Result := '{44D344BF-0975-4D76-A264-82EDBC8F0423}';
end;

procedure TMasterCtnHECEXP_usage_Selection.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECEXP_usage_Selection.Create (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECEXP_usage_Selection.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;


{ TMasterCtnHECEXP_usage }

constructor TMasterCtnHECEXP_usage.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 1;
end;

class function TMasterCtnHECEXP_usage.GetCtnClassID: string;
begin
  Result := '{0F39BDE5-3AB6-44D6-8E2D-6C7648926941}';
end;

procedure TMasterCtnHECEXP_usage.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECEXP_usage.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECEXP_usage.SetIdentObj(value: String);
begin
  if not Modified then
     If Value<>FIdentObj then Modified:=True;
  FIdentObj:=Value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECEXP50,TCtnHECEXP50Local,TCtnHECEXP_usage,TCtnHECEXP_usage_selection,TMasterCtnHECEXP_usage_selection,TMasterCtnHECEXP_usage]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECEXP50,TCtnHECEXP50,TCtnHECEXP50Local,TMasterCtnHECEXP_usage,TCtnHECEXP_usage,TCustCtnHECEXP_usage,TCtnHECEXP_usage_selection,TMasterCtnHECEXP_usage_selection,TMasterCtnHECEXP_usage_selection]);
{$ifndef android}
    RegisterInformationClass ([TCtnHECExp50,TCtnHECEXP_usage,TCtnHECEXP_usage_selection]);
{$else}
{$endif}
  except
  end;
  try
{$ifndef android}
{$ifdef AppliHector}
{$ifndef HectorLib}
    RegisterCtnPropertyEditor('TCtnHECEXP50','IdAdresse',TDBLookupIdAdresse);
    RegisterCtnPropertyEditor('TCustCtnHECEXP50','IdAdresse',TDBLookupIdAdresse);
    RegisterCtnPropertyEditor('TCtnHECEXP50','IdPaiement',TDBLookupIdAdresse);
    RegisterCtnPropertyEditor('TCustCtnHECEXP50','IdPaiement',TDBLookupIdAdresse);
{$endif}
{$endif}
{$endif}
  except
  end;
end.
