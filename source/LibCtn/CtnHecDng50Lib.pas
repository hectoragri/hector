{ 17/01/2011 23:06:27 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:52:44 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDng50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDNG50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdAmendement : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdElement : longint;
    FValeur : Double;
    FIdUnite : longint;
    FIdElement_Ferti : longint;
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
    property IdentObj : AnsiString read FIdentObj write FIdentObj;
    property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    property IdAmendement : longint read FIdAmendement write FIdAmendement;
    property IdObj : longint read FIdObj write FIdObj;
    property IdRecord : longint read FIdRecord write FIdRecord;
    property IdOrdre : longint read FIdOrdre write FIdOrdre;
    property IdElement : longint read FIdElement write FIdElement;
    property Valeur : Double read FValeur write FValeur;
    property IdUnite : longint read FIdUnite write FIdUnite;
    property IdElement_Ferti : longint read FIdElement_Ferti write FIdElement_Ferti;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    property _00_IdentObj : AnsiString read FIdentObj write FIdentObj;
    property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    property _02_IdAmendement : longint read FIdAmendement write FIdAmendement;
    property _03_IdObj : longint read FIdObj write FIdObj;
    property _04_IdRecord : longint read FIdRecord write FIdRecord;
    property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    property _06_IdElement : longint read FIdElement write FIdElement;
    property _07_Valeur : Double read FValeur write FValeur;
    property _08_IdUnite : longint read FIdUnite write FIdUnite;
    property _09_IdElement_Ferti : longint read FIdElement_Ferti write FIdElement_Ferti;
  protected
    { Déclarations protégées }
    function getTableName: String; override;
    function getAliasDatabase: String; override;
  public
    procedure DoReport(report:TComponent); override;
  end;


  (* Classe composant *)
type
  TCtnHECDNG50 = class(TCustCtnHECDNG50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  CtnConsts,CtnSysTools,Constantes,CtnDbTools,
{$ifdef UseWpTools}
  WprteDefs,
{$endif}
  IDDictios,Dictios,WpToolsInterface;

constructor TCustCtnHECDNG50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  KeyFieldCount := 4;
end;

class procedure TCustCtnHECDNG50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdAmendement') do
   begin
     DisplayWidth := 30;
     DisplayLabel := 'Amendement';
     Visible := false;
     Dictionary := diDicTypeAmendement;
     ChildLinkDictionary := 'IdElement';
     DisplayFormat := '';
     EditFormat := '';
   end;
	 with FieldInfoByName ('IdElement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Elément fertilisant';
     EditMask := '';
     Visible := true;
     Dictionary := diDicElementFertilisant;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
	 with FieldInfoByName ('IdElement_Ferti') do
   begin
     Visible := false;
		 Dictionary := diDicElementFertilisant;
   end;
   with FieldInfoByName ('Valeur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdUnite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDNG50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject (nil);
end;

procedure TCustCtnHECDNG50.DoReport(report:TComponent);
begin
{$ifdef UseWpTools}
  with Report as TAfficheur do
  begin
    Ecrit (AttributeByName ('IdElement').AsDictioItem+tab+
                 ValeurForm (2,Valeur)+TAB+
                 AttributeByName ('IdUnite').AsDictioItem);
  end;
{$endif}
end;

function TCustCtnHECDNG50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TCustCtnHECDNG50.GetCtnClassID: string;
begin
  Result := '{DC491252-E698-49F6-B2AA-D83F4413CA69}';
end;

function TCustCtnHECDNG50.getTableName: String;
begin
   Result:='HECDNG50';
end;

function TCtnHECDNG50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDNG50;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDNG50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDNG50,TCtnHECDNG50]);
  except
  end;
end.
