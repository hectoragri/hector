{ 19/09/2016 22:52:46 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 19/09/2016 22:50:49 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 01/12/2013 22:26:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 27/11/2013 23:53:41 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 20/12/2011 17:08:06 (GMT+1:00) > [escriou2] checked in \\(Checked out to 169.254.198.207)  }
{ 07/04/2011 22:48:12 (GMT+2:00) > [escriou2] checked in \\(Checked out to 169.254.2.2)  }
{ 06/04/2011 23:43:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.118)  }
{ 05/04/2011 23:16:03 (GMT+2:00) > [escriou2] checked in   }
{ 14/08/2010 23:41:48 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 03/08/2010 21:24:14 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 23/07/2010 19:16:27 (GMT+2:00) > [escriou2] checked in   }
{ 07/06/2010 00:03:19 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.101)  }
{ 06/06/2010 13:07:20 (GMT+2:00) > [escriou2] checked in   }
unit CtnHecCovariablesLib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
{$ifdef AppliHector}
{$endif}
  DB, Informations,HeCtn;


type
  TMasterCtnHECCovariables = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : Ansistring;
    FIdObjLoc : longint;
    Procedure SetIdentObj(Value:Ansistring);
  Protected
    procedure SetCreateCtnLink (value : boolean); override;
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    Property IdentObj : Ansistring read FIdentObj write SetIdentObj;
    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdentObj : Ansistring read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
  Public
{$ifdef AppliHector}
{$endif}
  end;

  TCtnHECCovariables = class;
  TCustCtnInfoHECCovariables = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIDENTOBJ : Ansistring;
    FIdObjLoc : longint;
    FIdObj : word;
    FIDRECORD : longint;
    fIdCovariable : integer;
    FInteger_value : integer;
    fBoolean_value : boolean;
    fDate_value : TDateTime;
    fFloat_value : double;
    fString_value : string;
    fDescription : TCtnMemoField;
    procedure SetIDENTOBJ (Value : Ansistring);
    procedure setIdObj(const Value: word);
    procedure setIdObjLoc(const Value: longint);
  protected
    { Déclarations protégées }
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    class procedure SetupFieldsProperties; override;
    Property IDENTOBJ : Ansistring read FIDENTOBJ write SetIDENTOBJ;
    Property IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property IdObj : word read FIdObj write setIdObj;
    Property IDRECORD : longint read FIDRECORD write FIDRECORD;
    property IdCovariables : integer read FIdCovariable write FIdCovariable;
    property Integer_Value : integer read FInteger_value write FInteger_value;
    property DATE_Value : TDATETime read FDATE_value write FDATE_value;
    property String_Value : String read FString_value write FString_value;
    property Float_Value : double read FFloat_value write FFloat_value;
    Property Description : TCtnMemoField read FDescription write FDescription;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property LoadResult;
    property ReadWrite;
    property OnAfterLoad;
    Property _00_IDENTOBJ : Ansistring read FIDENTOBJ write SetIDENTOBJ;
    Property _01_IdObjLoc : longint read FIdObjLoc write setIdObjLoc;
    Property _03_IdObj : word read FIdObj write setIdObj;
    Property _06_IDRECORD : longint read FIDRECORD write FIDRECORD;
    property _10_IdCovariables : integer read FIdCovariable write FIdCovariable;
    property _12_Integer_Value : integer read FInteger_value write FInteger_value;
    property _14_DATE_Value : TDATETime read FDATE_value write FDATE_value;
    property _16_String_Value : String read FString_value write FString_value;
    property _18_Float_Value : double read FFloat_value write FFloat_value;
    Property _20_Description : TCtnMemoField read FDescription write FDescription;
  public
  end;

  TCtnHECCovariables = class(TCustCtnInfoHECCovariables)
  protected
    { Déclarations protégées }
    function GetTableName : string; override;
    function GetAliasDatabase : string; override;
    function GetChildCtnClass : TCtnClass; override;
  public
  published
    { Déclarations publiées }
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
  end;


procedure Register;


implementation

uses
  CtnConsts,CtnDbTools,IDDictios,Dictios,
  Constantes,
{$ifdef usewptools}
  WPrteDefs,
{$endif}
  ShellApi,JclFileUtils,CtnSysTools;


constructor TMasterCtnHECCovariables.Create(AOwner: TComponent);
begin
  inherited;
  KeyFieldCount := 2;
end;

class function TMasterCtnHECCovariables.GetCtnClassID: string;
begin
  Result := '{DCE16923-DE82-4C8D-A701-4449A98C13E6}';
end;

class procedure TMasterCtnHECCovariables.SetupFieldsProperties;
begin
  inherited;

end;

procedure TMasterCtnHECCovariables.SetCreateCtnLink(value: boolean);
begin
  if Value = CreateCtnLink then exit;
  if Value then
     begin
       if not Assigned (CtnList) then
          CtnList := TCtnObjectlist.Create (self);
       CtnList.CtnMaster := self;
       CtnList.CtnDetail := TCtnHecCovariables.CreateWithDataset (self);
       CtnList.CtnDetail.LinkFieldbyName := False;
       CtnList.CtnDetail.CreateCtnLink := true;
     end;
  inherited SetCreateCtnLink (value);
end;

procedure TMasterCtnHECCovariables.SetIdentObj(Value: Ansistring);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;



constructor TCustCtnInfoHECCovariables.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := 'Idobj';
  KeyFieldCount := 3;
end;

class function TCustCtnInfoHECCovariables.GetCtnClassID : string;
begin
  Result := '{630261E0-3068-4A7A-AEB9-1C6B501E9B44}';
end;

procedure TCustCtnInfoHECCovariables.SetIDENTOBJ (Value : Ansistring);
begin
  if not Modified then
     if Value <> FIDENTOBJ then Modified:=True;
  FIDENTOBJ := Value;
end;

procedure TCustCtnInfoHECCovariables.setIdObj(const Value: word);
begin
  if not Modified then
     if Value <> FIdObj then Modified:=True;
  FIdObj := Value;
end;

procedure TCustCtnInfoHECCovariables.setIdObjLoc(const Value: longint);
begin
  if not Modified then
     if Value <> FIdObjLoc then Modified:=True;
  FIdObjLoc := Value;
end;

procedure TCustCtnInfoHECCovariables.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

class procedure TCustCtnInfoHECCovariables.SetupFieldsProperties;
begin
  inherited;
   with FieldInfoByName ('idcovariable') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Covariable';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCovariables;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('integer_value') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Valeur entier';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=40;
   end;
   with FieldInfoByName ('string_value') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Valeur texte';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('date_value') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Valeur date';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=0;
   end;
   with FieldInfoByName ('float_value') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Valeur numérique décimale';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=0;
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 40;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := True;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
end;


function TCtnHecCovariables.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnInfoHecCovariables;
end;

function TCtnHECCovariables.GetTableName : string;
begin
  Result := 'HECCOVARIABLES';
end;

function TCtnHECCovariables.GetAliasDatabase : string;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := StAliasHector_Base;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TMasterCtnHecCovariables,TCtnHECCovariables]);
end;


Initialization
  try
    RegisterClasses([TMasterCtnHecCovariables,TCtnHECCovariables]);
  except
  end;
  RegisterInformationForm (idInfoCovariables,nil,tfGrand,'',TMasterCtnHecCovariables);
finalization
  UnRegisterInformationForm (idInfoCovariables);
end.

