{ 17/01/2011 23:06:45 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
unit CtnHecELE50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  CtnHecDLE50Lib ,
  wpToolsInterface, Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECELE50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : AnsiString;
    FIDOBJLOC : longint;
    FIDRECORD : longint;
    FCAMPAGNE : longint;
    procedure SetIDENTOBJ (Value : AnsiString);
  protected
    procedure SetCreateCtnLink (value : boolean); override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property CAMPAGNE : longint read FCAMPAGNE write FCAMPAGNE;

  published
    { Déclarations publiées }
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IDENTOBJ : AnsiString read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IDOBJLOC : longint read FIDOBJLOC write FIDOBJLOC;
    Property _02_IDRECORD : longint read FIDRECORD write FIDRECORD;
    Property _03_CAMPAGNE : longint read FCAMPAGNE write FCAMPAGNE;

  public
    procedure DoReport (Report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECELE50 = class(TCustCtnHECELE50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetaliasDatabase : String; override;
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
  Ctnconsts,CtnDBTools,IDDictios,Dictios,
  Constantes,CtnSysTools;

constructor TCustCtnHECELE50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  KeyFieldCount := 2;
end;

procedure TCustCtnHECELE50.SetIDENTOBJ (Value : AnsiString);
begin
  if not Modified then
  If Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

class procedure TCustCtnHECELE50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IDENTOBJ') do
   begin
     Visible := false;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('IDOBJLOC') do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIDRECORD) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('CAMPAGNE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Campagne';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCampagnes;
     ChildLinkDictionary := '';
     DisplayFormat := '';
   end;
end;


procedure TCustCtnHECELE50.SetCreateCtnLink (value : boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHECDLE50.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TCustCtnHECELE50.DoReport (Report : TComponent);
begin
  if not LoadResult then exit;
  if Assigned (CtnMasterSource) then
     CtnMasterSource.DoReport(Report);

end;

function TCtnHECELE50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECELE50;
end;

function TCtnHECELE50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECELE50.GetTableName : String;
begin
  Result := 'HECELE50';
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECELE50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECELE50,TCtnHECELE50]);
  except
  end;
  RegisterInformationForm (IDInfoDescriptionElevage,nil,tfpetit,'',TCtnHECELE50);
finalization
  UnRegisterInformationForm (IDInfoDescriptionElevage);
end.
