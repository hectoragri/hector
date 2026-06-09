{ 26/03/2018 19:17:00 (GMT+2:00) > [sysdba] checked in   }
unit CtnHecFiltreLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
 {$ifdef AppliHector}
{$ifndef HectorLib}
   uMessages,
   DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

type
  TMasterCtnHecFiltre = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdUtilisateur : longint;
    FIdFiltre : longint;
    Procedure SetIdUtilisateur(Value:longint);
  protected
    class function GetCtnClassID : string; override;
  public
    constructor Create (AOwner : TComponent); override;
    Property IdUtilisateur : longint read FIdUtilisateur write SetIdUtilisateur;
    Property IdFiltre : longint read FIdFiltre write FIdFiltre;
    procedure AddStrings(AList : TStrings);
  published
    Property _00_IdUtilisateur : longint read FIdUtilisateur write SetIdUtilisateur;
    Property _01_IdFiltre : longint read FIdFiltre write FIdFiltre;
  end;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecFiltre = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdUtilisateur : longint;
    FIdFiltre : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FNom : AnsiString;
    FFiltreSQL : TCtnMemoField;
    Procedure SetIdUtilisateur(Value:longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdUtilisateur : longint read FIdUtilisateur write SetIdUtilisateur;
    Property IdFiltre : longint read FIdFiltre write FIdFiltre;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property NomFiltre : AnsiString read FNom write FNom;
    Property SQL : TCtnMemoField read FFiltreSQL write FFiltreSQL;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _01_IdUtilisateur : longint read FIdUtilisateur write SetIdUtilisateur;
    Property _02_IdFiltre : longint read FIdFiltre write FIdFiltre;
    Property _03_IdObj : longint read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_NomFiltre : AnsiString read FNom write FNom;
    Property _06_SQL : TCtnMemoField read FFiltreSQL write FFiltreSQL;
  public
  end;


  (* Classe composant *)
type
  TCtnHecFiltre = class(TCustCtnHecFiltre)
  private
    { Déclarations privées }
  protected
    function GetTablename: String; override;
    function GetAliasDatabase: String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
  end;

{$ifdef AppliHector}
{$ifndef HectorLib}
type
  TDBLookupComboBoxIdUtilisateur = class(TDBTableLookupComboBox)
  public
    constructor Create (AOwner : TComponent); override;
  end;

type
  TDBLookupIdUtilisateur = class(TDBTableLookup)
  protected
    procedure DropDown; override;
    function  KeyValue: variant;override;//Ajt 24.02.2012
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
    function AddItem: boolean; override;
  end;
{$endif}
{$endif}



procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools;


constructor TMasterCtnHecFiltre.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

class function TMasterCtnHecFiltre.GetCtnClassID: string;
begin
  Result := '{2CE8B825-42A2-4276-8B8B-7B01B3B99F0A}';
end;

Procedure TMasterCtnHecFiltre.SetIdUtilisateur(Value:longint);
begin
  if FIdUtilisateur <> value then Modified := true;
  FIdUtilisateur := value;
end;

procedure TMasterCtnHecFiltre.AddStrings(AList : TStrings);
var
  i : integer;

begin
  AList.Clear;
  for i := 0 to self.CountElement-1 do
  begin
    AList.Add(TCustCtnHecFiltre(self.ObjectItems[i]).NomFiltre);
  end;
end;

constructor TCustCtnHecFiltre.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  SQLOrderByStatement := 'IDUtilisateur ASC';
  KeyFieldCount := 3;
end;

class function TCustCtnHecFiltre.GetCtnClassID: string;
begin
  Result := '{A3195B66-A9DF-424A-9E95-8102AB34404C}';//Alt-Ctrl-G
end;

procedure TCustCtnHecFiltre.SetIdUtilisateur(Value: longint);
begin
  if FIdUtilisateur <> value then Modified := true;
  FIdUtilisateur := value;
end;

class procedure TCustCtnHecFiltre.SetupFieldsProperties;
begin
   with FieldInfoByName ('Idutilisateur') do
   begin
     Visible := False;
   end;
   with FieldInfoByName ('IdFiltre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Opération';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Nomfiltre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nom du filtre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('SQL') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Requête SQL';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
   end;
end;

procedure TCustCtnHecFiltre.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject(nil);
end;

function TCtnHECFiltre.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecFiltre.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecFiltre;
end;

function TCtnHecFiltre.GetTablename: String;
begin
  Result:='HECFILTRE';
end;

//------------------- Contrôles lookUps ----------------------------------------
{$ifdef AppliHector}
{$ifndef HectorLib}
constructor TDBLookupComboBoxIdUtilisateur.Create (AOwner : TComponent);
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
  KeyField := 'Idutilisateur';
//  Listfield := 'IdAdresse;LibelleAffichage;CPCommune';
  Listfield := 'Utilisateur';
  DropdownRows := 20;
  DropDownWidth := 650;
  DropdownAlign := daRight;
  Color := clYellow;
{$endif}
end;

//TODO : voir si vraiment nécessaire.
function TDBLookupIdUtilisateur.AddItem: boolean;
begin
  //SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertFILTRE);
  inherited AddItem;
end;

procedure TDBLookupIdUtilisateur.DropDown;
begin
  Keyfield := 'idUtilisateur';
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    Listfield := 'IdUtilisateur:8;Utilisateur:20;';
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
function TDBLookupIdUtilisateur.KeyValue: variant;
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
        aux:=ajt(fieldByname('IDUtilisateur').AsString);
        if (length(aux)<4) then KeyField:='';
     end;
     Result := LkupDataset.fieldbyname(Keyfield).AsString;
end;
//Fin Ajt 24.02.2012


 function TDBLookupIdUtilisateur.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by FILTRE.IDUTILISATEUR ';

(*
  ' select adr.* from TS$Select_OR(''HECADR50'', :cherche, 0) TS '+
  ' left join  hecadr50 adr  on adr.fts_id = ts.obj_id '+
  ' order by adr.nom ';
*)
end;
{$endif}
{$endif}



procedure Register;
begin
  RegisterComponents(stHeObject,[TCtnHecFiltre,TMasterCtnHEcFiltre]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHecFiltre,TCtnHEcFiltre,TMasterCtnHEcFiltre]);
  except
  end;
  try
{$ifdef AppliHector}
{$ifndef HectorLib}
    RegisterCtnPropertyEditor('TCtnHECFILTRE50','IdUtilisateur',TDBLookupIdUtilisateur);
    RegisterCtnPropertyEditor('TCustCtnHECFILTRE50','IdUtilisateur',TDBLookupIdUtilisateur);
{$endif}
{$endif}
  except
  end;
end.