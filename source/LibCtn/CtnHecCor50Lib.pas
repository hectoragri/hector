{ 19/09/2016 22:37:49 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 17/01/2011 23:06:15 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{$INCLUDE Directives.pas}
unit CtnHecCor50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef UseFIB}
  IBCustomDataset,
{$endif}
{$ifdef AppliHector}
  ctnDbCtrls,
{$endif}
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECCOR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdentObjEssai : AnsiString;
    FOrdre : word;
    FCleDate : TDate;
    FCleHeure : Double;
    FCleFichier : word;
    FRefDonnee : Double;
    FIdRecord : longint;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property IdentObjEssai : AnsiString read FIdentObjEssai write FIdentObjEssai;
    Property Ordre : word read FOrdre write FOrdre;
    Property CleDate : TDate read FCleDate write FCleDate;
    Property CleHeure : Double read FCleHeure write FCleHeure;
    Property CleFichier : word read FCleFichier write FCleFichier;
    Property RefDonnee : Double read FRefDonnee write FRefDonnee;
    Property IdRecord : longint read FIdRecord write FIdRecord;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    Property _01_IdentObjEssai : AnsiString read FIdentObjEssai write FIdentObjEssai;
    Property _02_Ordre : word read FOrdre write FOrdre;
    Property _03_CleDate : TDate read FCleDate write FCleDate;
    Property _04_CleHeure : Double read FCleHeure write FCleHeure;
    Property _05_CleFichier : word read FCleFichier write FCleFichier;
    Property _06_RefDonnee : Double read FRefDonnee write FRefDonnee;
    Property _07_IdRecord : longint read FIdRecord write FIdRecord;
  end;


  (* Classe composant *)
type
  TCtnHECCOR50 = class(TCustCtnHECCOR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetChildCtnClass : TCtnClass; override;
    function GetAliasDatabase : String; override;
    function GetTableName : String; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;

{$ifdef AppliHector}
type
  TDBLookupComboBoxIdentObjEssai = class(TDBCtnLookupComboBox)
  private
    { Déclarations privées }
(*
    FTable : TTable;
    FSource : TDatasource;
*)
  protected
    { Déclarations protégées }
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
  published
    { Déclarations publiées }
  end;
{$endif}


procedure Register;

implementation

uses
  CtnConsts,CtnDbTools,IDDictios,vcl.dbCtrls;

constructor TCustCtnHECCOR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
end;

class procedure TCustCtnHECCOR50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdentObjEssai') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('Ordre') do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CleDate') do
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
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('CleHeure') do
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('CleFichier') do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RefDonnee') do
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
     Precision := 15;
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
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

class function TCustCtnHECCOR50.GetCtnClassID: string;
begin
  Result := '{119B40CA-5A42-4F11-A840-BC399248FA0E}';
end;

procedure TCustCtnHECCOR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECCOR50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECCOR50.GetTableName : String;
begin
  Result := 'HECCOR50';
end;

function TCtnHECCOR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECCOR50;
end;




{$ifdef AppliHector}
constructor TDBLookupComboBoxIdentObjEssai.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
(*
  FTable := TTable.create (self);
  FTable.Databasename := 'Hector_Fichier';
  FTable.TableName := 'HECBIB50.DB';
  FSource := TDatasource.Create (self);
  FSource.Dataset := FTable;
  FTable.Active := true;
  ListSource := FSource;
*)
  KeyField := 'IdentObj';
  Listfield := '';
  DropDownWidth := 0;
  DropdownRows := 10;
  DropdownAlign := daRight;
  Color := clWhite;
end;
{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECCOR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECCOR50,TCtnHECCOR50]);
  except
  end;
  try
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECCOR50','IdentObjEssai',TDBLookupComboBoxIdentObjEssai);
    RegisterCtnPropertyEditor('TCustCtnHECCOR50','IdentObjEssai',TDBLookupComboBoxIdentObjEssai);
{$endif}
  except
  end;
end.
