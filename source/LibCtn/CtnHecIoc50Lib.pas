{ 08/05/2018 22:33:01 (GMT+2:00) > [herve.escriou] checked in   }
{ 17/01/2011 23:07:11 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 26/06/2006 11:51:17 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:51:07 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:23:00 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 18/03/2002 18:13:49 (GMT+1:00) > [escriou on DELLXPS450_HE] checked out / }
unit CtnHecIoc50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
{$ifndef android}
  Windows, Messages,
  Graphics, Controls, Forms, Dialogs,
{$else}
{$endif}
  SysUtils, Classes,
  Dictios,HeCtn;

type
  TMasterCtnHECIOC50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : String;
    FIdProtocole : longint;
    procedure SetIdProtocole (value : longint);
    procedure SetIdentobj (value : String);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdProtocole : longint read FIdProtocole write SetIdProtocole;
    Property Identobj : String read FIdentobj write SetIdentobj;
    procedure AsStringList (var Strings : TStringList);
    function InformationExiste (Info,Localisation : longint) : boolean;
  published
    { Déclarations publiées }
//    property CreateCtnLink;
    property CtnDataSet;
    property CtnParentList;
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnList;
    property ReadWrite;
//    Property _00_IdProtocole : longint read FIdProtocole write SetIdProtocole;
    Property _01_Identobj : String read FIdentobj write SetIdentobj;
  end;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECIOC50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentobj : String;
    FIdObj : longint;
    FIdProtocole : longint;
    FIdRecord : longint;
    FIdInformation : longint;
    FIdLocalisation : longint;
    procedure SetIdProtocole (value : longint);
    procedure SetIdentobj (value : String);
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    Property Identobj : String read FIdentobj write SetIdentobj;
   Property IdObj : longint read FIdObj write FIdObj;
   Property IdProtocole : longint read FIdProtocole write SetIdProtocole;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdInformation : longint read FIdInformation write FIdInformation;
   Property IdLocalisation : longint read FIdLocalisation write FIdLocalisation;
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
   Property _00_Identobj : String read FIdentobj write SetIdentobj;
   Property _01_IdObj : longint read FIdObj write FIdObj;
   Property _04_IdProtocole : longint read FIdProtocole write SetIdProtocole;
   Property _06_IdRecord : longint read FIdRecord write FIdRecord;
   Property _08_IdInformation : longint read FIdInformation write FIdInformation;
   Property _10_IdLocalisation : longint read FIdLocalisation write FIdLocalisation;
  end;


  (* Classe composant *)
type
  TCtnHECIOC50 = class(TCustCtnHECIOC50)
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
{$ifndef android}
  CtnDBTools,constantes,
{$else}
{$endif}
  IDDictios,CtnConsts;

constructor TMasterCtnHECIOC50.Create (AOwner : TComponent);
begin
  inherited create (AOwner);
  KeyFieldCount := 1;
end;

class procedure TMasterCtnHECIOC50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdProtocole') do
   begin
     Visible := false;
   end;
end;

procedure TMasterCtnHECIOC50.SetIdProtocole (value : longint);
begin
  if value <> FIdProtocole then Modified := true;
  FIdProtocole := value;
end;

procedure TMasterCtnHECIOC50.SetIdentobj (value : String);
begin
  if value <> FIdentobj then Modified := true;
  FIdentobj := value;
end;

procedure TMasterCtnHecIOC50.SetCreateCtnLink (value : boolean);
var
  CtnList : TCtnObjectList;
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       CtnList := TCtnObjectlist.Create (Owner);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecIoc50.CreateWithDataset (Owner);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

constructor TCustCtnHECIOC50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdobj;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECIOC50.SetIdProtocole (value : longint);
begin
  if value <> FIdProtocole then Modified := true;
  FIdProtocole := value;
end;

procedure TCustCtnHECIOC50.SetIdentobj (value : String);
begin
  if value <> FIdentobj then Modified := true;
  FIdentobj := value;
end;

class procedure TCustCtnHECIOC50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdInformation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Nature Information';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeinformation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdLocalisation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLocalisationMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECIOC50.SetupChildCtnObject (Owner : TCtnObjectList);
var
  attr : TAttribute;

begin
  Idobj := Owner.CreateNewIdObject(nil);
  if Owner.CtnMaster is TCustomCtnObject then
     begin
       Attr := Owner.CtnMaster.AttributeByName('idprotocole');
       if Attr <> nil then
          IdProtocole := Attr.AsInteger;
     end;
end;

function TCtnHECIOC50.GetTableName:String;
begin
  Result := 'HECIOC50';
end;

function TCtnHECIOC50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECIOC50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECIOC50;
end;

procedure TMasterCtnHECIOC50.AsStringlist (var Strings : TStringList);
var
  ST : String;
  i : integer;

  procedure Ajoute (Item : pointer); far;
  begin
    with TCustCtnHECIOC50 (Item),Dictionnaires do
       ST :=
           IdToLibelle ( IDDic[DiDicLocalisationMesure],clangage,0,IdLocalisation,Self.AliasDatabase)
           +'===>' +
           IdToLibelle (IDDic[DiDicTypeInformation],cLangage,0,IdInformation,Self.AliasDatabase);

    with Strings do
        Add (ST);
  end;

begin
  if Strings <> nil then
     Strings.Clear
   else
     exit;
  for i := 0 to CountElement -1 do
    Ajoute (ObjectItems [i]);
end;

function TMasterCtnHECIOC50.InformationExiste (Info,Localisation : longint) : boolean;
var
  i : integer;

  function Cherche (item : TCustCtnHECIOC50): boolean; far;
  begin
    with Item do
     if (IdInformation = Info) and (IdLocalisation = localisation) then
        Cherche := true
      else
        Cherche := false;
  end;

begin
  Result := false;
  for i := 0 to CountElement -1 do
  if Cherche(Objectitems [i] as TCustCtnHECIOC50) then
     begin
       Result := true;
       Break;
     end;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHecIoc50,TCtnHECIOC50]);
end;

Initialization
  try
    RegisterClasses([TMasterCtnHECIOC50,TCustCtnHECIOC50,TCtnHECIOC50]);
  except
  end;

end.
