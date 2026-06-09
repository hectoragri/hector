{ 17/01/2011 23:07:55 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecRep50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECREP50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FUTILISATEUR : AnsiString;
    FDATEMODIFICATION : TDateTime;
    FVERSION : longint;
    FDELAI : word;
    procedure SetIdentObj (value : AnsiString);
    procedure SetVersion (value : longint);
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property UTILISATEUR : AnsiString read FUTILISATEUR write FUTILISATEUR;
    Property DATEMODIFICATION : TDateTime read FDATEMODIFICATION write FDATEMODIFICATION;
    Property VERSION : longint read FVERSION write SetVERSION;
    Property DELAI : word read FDELAI write FDELAI;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_UTILISATEUR : AnsiString read FUTILISATEUR write FUTILISATEUR;
    Property _02_DATEMODIFICATION : TDateTime read FDATEMODIFICATION write FDATEMODIFICATION;
    Property _03_VERSION : longint read FVERSION write SetVERSION;
    Property _04_DELAI : word read FDELAI write FDELAI;
  end;


  (* Classe composant *)
type
  TCtnHECREP50 = class(TCustCtnHECREP50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

  TCtnHECREP50Local = class(TCtnHECREP50)
  protected
    { Déclarations publiques }
    procedure InternalCreateModel; override;
    function GetAliasDatabase : String; override;
  end;

procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios;

constructor TCustCtnHecRep50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  KeyFieldCount := 2;
end;

procedure TCustctnHecREP50.SetIdentObj (value : AnsiString);
begin
  if Value <> FIdentObj then Modified := true;
  FIdentObj := Value;
end;

procedure TCustctnHecREP50.SetVersion (value : longint);
begin
  if Value <> FVersion then Modified := true;
  FVersion := Value;
end;

class procedure TCustCtnHECREP50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
     Size :=20;
   end;
   with FieldInfoByName ('UTILISATEUR') do
   begin
     Visible := false;
     Size :=1;
   end;
   with FieldInfoByName ('DATEMODIFICATION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('VERSION') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('DELAI') do
   begin
     Visible := false;
   end;
end;


function TCtnHecREP50.GetTableName : String;
begin
  Result := 'HECREP50';
end;

function TCtnHECREP50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECREP50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECREP50;
end;

function TCtnHECREP50Local.GetAliasDatabase : String;
begin
//  Result := inherited GetAliasDatabase;
//  if Result = '' then
     Result := stAliasHector_Local;
end;

procedure TCtnHecREP50Local.InternalCreateModel;
begin
  inherited;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECREP50,TCtnHECREP50Local]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECREP50,TCtnHECREP50,TCtnHECREP50Local]);
  except
  end;
end.
