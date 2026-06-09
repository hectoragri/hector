{ 25/07/2016 16:48:47 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 10/03/2016 22:50:41 (GMT+1:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 14/08/2015 21:51:52 (GMT+2:00) > [escriou2 on B39GK4J_HE] checked in   }
{ 16/03/2014 20:02:59 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 12/03/2014 10:17:34 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.198.190)  }
{ 08/07/2012 22:55:50 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 20:58:10 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 11/09/2010 18:17:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/06/2010 16:49:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 20:43:21 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 13/06/2010 00:43:35 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 10/03/2010 23:03:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 19/03/2004 15:24:06 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 19/03/2004 14:57:52 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecAdr50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows, Messages,
{$ifdef AppliHector}
    CtnLkupCommune,ctnDbCtrls,
{$endif}
  wpToolsInterface,
{$else}

{$endif}
  SysUtils, Classes,
{$ifdef fmx}
  fmx.Controls,fmx.forms,FMX.dialogs,
{$else}
  vcl.Graphics, vcl.Controls,vcl.forms,vcl.dialogs,
  vcl.StdCtrls,
{$endif}
  DB,  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECADR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdAdresse : tAutoInc;
    FIdRecord : longint;
    FCodeRegion : String;
    FDenomination : String;
    FTitre : String;
    FNom : String;
    FPrenom : String;
    FInfoAdresse : TCtnMemoField;
    FCodePostal : String;
    FCommune : String;
    FPays : String;
    FTelephone : String;
    FTelecopie : String;
    FPortable : String;
    FEMail : String;
    FClassement : String;
    FCategories : TCtnMemoField;
    fuuidRecord : String;
    fCodeInsee : integer;
    FIdAuteur : longint;
    fIdTypeAcces : longint;
    procedure SetIdAdresse(Value:Longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdAdresse : tautoinc read FIdAdresse write SetIdAdresse;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property CodeRegion : String read FCodeRegion write FCodeRegion;
    Property Denomination : String read FDenomination write FDenomination;
    Property Titre : String read FTitre write FTitre;
    Property Nom : String read FNom write FNom;
    Property Prenom : String read FPrenom write FPrenom;
    Property InfoAdresse : TCtnMemoField read FInfoAdresse write FInfoAdresse;
    Property CodePostal : String read FCodePostal write FCodePostal;
    Property Commune : String read FCommune write FCommune;
    Property Pays : String read FPays write FPays;
    Property Telephone : String read FTelephone write FTelephone;
    Property Telecopie : String read FTelecopie write FTelecopie;
    Property EMail : String read FEMail write FEMail;
    Property Classement : String read FClassement write FClassement;
    Property Categories : TCtnMemoField read FCategories write FCategories;
    Property CodeInsee : integer read FCodeInsee write FCodeInsee;
    Property Portable : String read FPortable write FPortable;
    Property IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    PROPERTY OnAfterLoad;
    Property _00_IdAdresse : tautoinc read FIdAdresse write SetIdAdresse;
    Property _01_IdRecord : longint read FIdRecord write FIdRecord;
    Property _07_CodeRegion : String read FCodeRegion write FCodeRegion;
    Property _02_Denomination : String read FDenomination write FDenomination;
    Property _03_Titre : String read FTitre write FTitre;
    Property _04_Nom : String read FNom write FNom;
    Property _05_Prenom : String read FPrenom write FPrenom;
    Property _06_InfoAdresse : TCtnMemoField read FInfoAdresse write FInfoAdresse;
    Property _07_CodePostal : String read FCodePostal write FCodePostal;
    Property _08_Commune : String read FCommune write FCommune;
    Property _09_Pays : String read FPays write FPays;
    Property _10_Telephone : String read FTelephone write FTelephone;
    Property _12_Portable : String read FPortable write FPortable;
    Property _14_Telecopie : String read FTelecopie write FTelecopie;
    Property _16_EMail : String read FEMail write FEMail;
    Property _18_Classement : String read FClassement write FClassement;
    Property _20_Categories : TCtnMemoField read FCategories write FCategories;
    Property _22_CodeInsee : integer read FCodeInsee write FCodeInsee;
    Property _24_IdAuteur : longint read FIdAuteur write FIdAuteur;
    Property _26_IdTypeAcces : longint read FIdTypeAcces write FIdTypeAcces;
  public
    procedure DoReport (Report : TComponent); override;
    procedure store; Override;
  end;


  (* Classe composant *)
type
  T_CtnHECADR50 = class(TCustCtnHECADR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
  end;

  TCtnHECADR50 = class(T_CtnHECADR50)
  protected
    function GetAliasDatabase : string; override;
  public
    { Déclarations publiques }
    procedure Store; override;
    procedure Suppress; override;
  end;

  TCtnHECADR50Local = class(T_CtnHECADR50)
  protected
    { Déclarations publiques }
    function GetAliasDatabase : String; override;
  end;

{$ifndef android}
{$ifdef AppliHector}
type
  TDBLookupCommuneAdresse = class(TDBCustomLookupCommune)
  protected
    procedure DropDown; override;
  public
  end;
{$endif}
{$endif}

procedure Register;

implementation

{$R CTNLIB.DCR}

uses
  CtnConsts,
{$ifndef android}
  CtnDbTools,
  CtnSysTools,
{$ifdef UseWpTools}
  WPrteDefs,
{$endif}
{$else}
{$endif}
  IDDictios,
  Dictios,
  Constantes,
  CtnHecRam50Lib;


constructor TCustCtnHECADR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

procedure TCustCtnHECADR50.setIdadresse(Value: Integer);
begin
  If Value <> FIdAdresse then Modified:=True;
  FIdadresse := Value;
end;

class procedure TCustCtnHECADR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdAdresse') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := FALSE;
   end;
   with FieldInfoByName ('CodeRegion') do
   begin
     Visible := false;
     Size := 1;
   end;
   with FieldInfoByName ('Denomination') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Société';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('Titre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Titre civilité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTitreCivilite;
     ChildLinkDictionary := '';
     Size :=15;
   end;
   with FieldInfoByName ('Nom') do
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
     Size :=40;
   end;
   with FieldInfoByName ('Prenom') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Prénom';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=25;
   end;
   with FieldInfoByName ('InfoAdresse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Adresse (rue,lieu dit)';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('CodePostal') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Code postal';
     EditMask := '00000;0;';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=5;
   end;
   with FieldInfoByName ('Commune') do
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
   with FieldInfoByName ('Pays') do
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
     Size :=20;
   end;
   with FieldInfoByName ('Telephone') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Téléphone';
     EditMask := '00-00-00-00-00';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=18;
   end;
   with FieldInfoByName ('Portable') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Portable';
     EditMask := '00-00-00-00-00';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=18;
   end;
   with FieldInfoByName ('Telecopie') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Télécopie';
     EditMask := '00-00-00-00-00';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=18;
   end;
   with FieldInfoByName ('EMail') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'E-mail';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('Classement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Classement sous';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('Categories') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Catégories';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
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
end;

//AJT JRO 28.10.2011 : Il ne faut pas créer d'adresses vides (demande 507)
procedure TCustCtnHECADR50.store;
var
  ok:Boolean;
begin
  //Ajt 28.10.2011 Vérifie les champs obligatoires : NOM
  ok:=false;
  if (trim(nom+prenom+denomination)<>'') then ok:=true;
  if not ok then exit;
  //Fin ajt 28.10.2011
  inherited;
end;
//Fin AJT JRO 28.10.2011

procedure TCustCtnHecAdr50.DoReport(Report:Tcomponent);
{$ifdef UseWpTools}
var
  Tabulation : TTabCollection;
{$endif}

begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Tabulation :=TTabCollection.create;
    with Tabulation do
    begin
      InsertTab (6,TkLeft);
    end;
    EcritTabulation (Tabulation);
    Ecrit (Tab+Trim (Denomination));

    Ecrit ('Nom prénom'+Tab+Trim (Titre)+' '+Trim (Nom)+' '+Trim (Prenom));
    Ecrit ('Adresse');
    EcritMemo (InfoAdresse.Lines);
    Ecrit (Tab+CodePostal + ' '+ Trim (Commune));
    Ecrit ('Téléphone'+Tab+Telephone);
    Ecrit ('Télécopie'+Tab+Telecopie);
    Ecrit ('Portable'+Tab+Telecopie);
    ClearTabulation;
  end;
{$endif}
end;

class function TCustCtnHECADR50.GetCtnClassID: string;
begin
  Result := '{CC27599E-2DFE-47AA-B90D-E2ABF2E722DA}';
end;

function T_CtnHecAdr50.GetTableName : String;
begin
  Result := 'HECADR50';
end;

function T_CtnHecADR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function T_CtnHECADR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECADR50;
end;

function TCtnHecADR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHECADR50.Store;
var
  CtnLocal : TCustomCtnObject;

begin
  inherited Store;
  if not Assigned (ParamUtilisateur) then exit;
  if not ParamUtilisateur.IsDelegation then exit;
  CtnLocal := TCtnHECADR50Local.CreateWithDataset (self);
  try
    CtnLocal.CopyContentFrom (self);
    CtnLocal.Store;
  finally
    CtnLocal.Free;
  end;
end;

procedure TCtnHECADR50.Suppress;
begin
  inherited Suppress;
end;

function TCtnHecADR50Local.GetAliasDatabase : String;
begin
//  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := stAliasHector_Local;
end;

{$ifdef AppliHector}
procedure TDBLookupCommuneAdresse.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:8;codepostal:8;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    AndSearch :=true;
    ReadOnly := false;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue;
        self.SelectAll;
*)
        self.datasource.dataset.fieldByName('codepostal').AsString := LkupDataset.fieldbyname('codepostal').AsString;
        self.datasource.dataset.fieldByName('commune').AsString := LkupDataset.fieldbyname('nom').AsString;
        self.datasource.dataset.fieldByName('codeinsee').AsString := LkupDataset.fieldbyname('codeinsee').AsString;
       end;
  finally
    freeForm;
  end;
end;

{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECADR50,TCtnHECADR50Local]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHECADR50,TCtnHECADR50,TCtnHECADR50Local]);
  except
  end;
  try
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECAdr50','Commune',TDBLookupCommuneAdresse);
    RegisterCtnPropertyEditor('TCtnHECAdr50','Codepostal',TDBLookupCommuneAdresse);
    RegisterCtnPropertyEditor('TCtnHECAdr50local','Commune',TDBLookupCommuneAdresse);
    RegisterCtnPropertyEditor('TCtnHECAdr50local','Codepostal',TDBLookupCommuneAdresse);
{$endif}
  except
  end;
end.
