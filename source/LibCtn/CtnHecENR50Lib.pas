{ 06/05/2013 18:47:37 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 17/01/2011 23:06:49 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecENR50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECENR50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
//    FIdentObj : AnsiString;
    FIdAmendement : longint;
    FIdRecord : longint;
    FIdTypeAmendement : longint;
    FIdEngrais : longint;
    FIdSociete : longint;
    FDescription : AnsiString;
    FNom : AnsiString;
    fIdUnite : Integer;
    procedure SetIdAmendement(Value:longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
//    Property IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property IdAmendement : longint read FIdAmendement write SetIdAmendement;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeAmendement : longint read FIdTypeAmendement write FIdTypeAmendement;
    Property IdSociete : longint read FIdSociete write FIdSociete;
    property IdEngrais : longint read FIdEngrais write FIdEngrais;
    Property Description : AnsiString read FDescription write FDescription;
    Property Nom : AnsiString read FNom write FNom;
    property IdUnite : Integer read fIdUnite write fIdUnite;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
//    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _02_IdAmendement : longint read FIdAmendement write SetIdAmendement;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdTypeAmendement : longint read FIdTypeAmendement write FIdTypeAmendement;
    Property _06_IdSociete : longint read FIdSociete write FIdSociete;
    property _07_IdEngrais : longint read FIdEngrais write FIdEngrais;
    Property _08_Description : AnsiString read FDescription write FDescription;
    Property _09_Nom : AnsiString read FNom write FNom;
    property _20_IdUnite : Integer read fIdUnite write fIdUnite;
  end;


  (* Classe composant *)
type
  TCtnHECENR50 = class(TCustCtnHECENR50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName: String;Override;
    function GetAliasDatabase: String;Override;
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
  CtnConsts,CtnDBTools,IDDictios,CtnHecDnr50Lib,CtnHecEng50Lib;

constructor TCustCtnHECENR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 1;
end;

class function TCustCtnHECENR50.GetCtnClassID: string;
begin
  Result := '{56DBCD76-CD90-4B11-B93D-4219B5998DFB}';
end;

procedure TCustCtnHECENR50.SetIdAmendement(Value: longint);
begin
  if FIdAmendement <> value then Modified := true;
  FIdAmendement := value;
end;

class procedure TCustCtnHECENR50.SetupFieldsProperties;
begin
(*
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
*)
   with FieldInfoByName ('IdAmendement') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTypeAmendement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Amendement';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeAmendement;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdSociete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Société';
     EditMask := '';
     Visible := true;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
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
     Size := 30;
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECENR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECENR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECENR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECENR50;
end;

procedure TCtnHecENR50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDnr50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

function TCtnHECENR50.GetTableName: String;
begin
  Result:='HECENR50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECENR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECENR50,TCtnHECENR50]);
  except
  end;

end.
