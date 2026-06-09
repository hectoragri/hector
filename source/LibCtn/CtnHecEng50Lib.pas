{ 06/05/2013 18:47:36 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.190.147)  }
{ 24/04/2013 23:07:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 28/05/2012 10:09:54 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
unit CtnHecEng50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECENG50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdAmendement : longint;
    FIdRecord : longint;
    FIdTypeAmendement : longint;
    FIdEngrais : longint;
    FIdSociete : longint;
    FDescription : AnsiString;
    fIdUnite : Integer;
    Procedure SetIdentObj(Value:AnsiString);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdAmendement : longint read FIdAmendement write FIdAmendement;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdTypeAmendement : longint read FIdTypeAmendement write FIdTypeAmendement;
    Property IdEngrais : longint read FIdEngrais write FIdEngrais;
    Property IdSociete : longint read FIdSociete write FIdSociete;
    Property Description : AnsiString read FDescription write FDescription;
    property idUnite : integer read fIdUnite write fIdUnite;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdAmendement : longint read FIdAmendement write FIdAmendement;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdTypeAmendement : longint read FIdTypeAmendement write FIdTypeAmendement;
    Property _05_IdEngrais : longint read FIdEngrais write FIdEngrais;
    Property _06_IdSociete : longint read FIdSociete write FIdSociete;
    Property _07_Description : AnsiString read FDescription write FDescription;
    property _20_idUnite : integer read fIdUnite write fIdUnite;
  public
    procedure DoReport(Report:Tcomponent); override;
    procedure InitialiseReference;
    procedure ReInitialiseReference;
  end;


  (* Classe composant *)
type
  TCtnHECENG50 = class(TCustCtnHECENG50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName:String; override;
    function GetAliasDatabase: String; override;
    procedure SetCreateCtnLink (value : boolean); override;
    function GetChildCtnClass : TCtnClass; override;
  public
    { Déclarations publiques }
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,CtnSysTools,WPToolsInterface,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  Constantes,Informations,CtnHecDng50Lib,CtnHecEnr50Lib;

constructor TCustCtnHECENG50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 3;
  LinkFieldByName := false;
end;

class procedure TCustCtnHECENG50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := false;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := false;
   end;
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
     ChildLinkDictionary := 'IdEngrais';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdEngrais') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Engrais';
     EditMask := '';
     Visible := true;
     Dictionary := diDicEngraisChimique;
     ChildLinkDictionary := 'IdEngrais';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdSociete') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Société ';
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

procedure TCustCtnHECENG50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHECENG50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
end;

function TCtnHECENG50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECENG50.getTableName: String;
begin
   Result:='HECENG50';
end;

function TCtnHECENG50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECENG50;
end;

procedure TCtnHecENG50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecDng50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECENG50.ReInitialiseReference;
var
  ilig : integer;
  Ref : TCtnHecEng50;

begin
(*
  Ref := TCtnHecEng50.CreateWithDataset (self);
  Ref.createCtnLink := true;
  Ref.IdentObj := 'REFENRENC';
  Ref.IdObjLoc := 0;
  Ref.IdAmendement := IdEngrais;

  with GetReferenceEngrais^.F do
  begin
    F.IdSociete := IdSociete;
    F.Description := Description;
    F.IdEngrais := IdEngrais;
    F.IdTypeAmendement := IdTypeAmendement;
  end;

  for ilig := 1 to GetReferenceEngrais^.CountElement do
  begin
    if ilig > CountElement then
       with GetListeDetailEngrais^ do
         Insert (CreateObject (true));

    GetListeDetailEngrais^.AtN (ilig)^.
      CopyContentFrom (GetListeRefDetailEngrais^.AtN (ilig));

    with GetListeDetailEngrais^.AtN (ilig)^.F do
    begin
      IdentObj := F.IdentObj;
      IdObjLoc := F.IdObjLoc;
      IdAmendement := F.IdAmendement;
      IdObj := ilig;
    end;
  end;

  for ilig := GetReferenceEngrais^.CountElement+1 to CountElement do
  with GetListeDetailEngrais^.AtN (ilig)^.F do
  begin
    IdentObj := F.IdentObj;
    IdObjLoc := F.IdObjLoc;
    IdAmendement := F.IdAmendement;
    IdObj := ilig;
    IdElement := 0;
    Valeur := 0;
    IdUnite := 0;
  end;
*)
end;

procedure TCustCtnHECENG50.DoReport(Report:Tcomponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (AttributeByName ('IdEngrais').AsDictioItem+TAB+
                 Description+TAB+
                 AttributeByName ('IdSociete').AsDictioItem
                 );
  end;
{$endif}
end;

class function TCustCtnHECENG50.GetCtnClassID: string;
begin
  result := '{AAAA57EC-425C-4D51-91DE-86C7DC86CD85}';
end;

procedure TCustCtnHECENG50.InitialiseReference;
var
  Ref : TCtnHecEnr50;
  i : integer;

begin
  Ref := TCtnHecEnr50.CreateWithDataset (self);
  try
    Ref.createCtnLink := true;
    Ref.IdAmendement := IdEngrais;
//    Ref.Locate ('IdAmendement',IdEngrais);
    Ref.Load;
    if Ref.LoadResult then
       begin
         IdSociete := Ref.IdSociete;
         Description := Ref.Description;
         IdEngrais := Ref.IdAmendement;
         IdTypeAmendement := Ref.IdTypeAmendement;
         Modified := true;
       end;

    CtnList.SuppressAll;
    CtnList.CopyObjectsFrom (Ref.CtnList);
    for i := 0 to CountElement-1 do
    with ObjectItems[i] as TCustCtnHecDng50 do
    begin
      IdentObj := self.IdentObj;
      IdObjLoc := self.IdObjLoc;
      IdAmendement := self.IdAmendement;
    end;
  finally
    Ref.Free;
  end;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECENG50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECENG50,TCtnHECENG50]);
  except
  end;

  RegisterInformationForm (IdInfoDescriptionEngrais,nil,tfGrand,'',TCtnHecEng50);
  RegisterInformationClass ([TCtnHecEng50]);
finalization
  UnRegisterInformationForm (IdInfoDescriptionEngrais);
end.
