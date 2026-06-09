{ 17/01/2011 23:06:29 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:51:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDnr50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDNR50 = class(TCustomCtnObject)
  Protected

  private
    { Déclarations privées }
//    FIdentObj : AnsiString;
//    FIdObjLoc : longint;
    FIdAmendement : longint;
    FIdObj : longint;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdElement : longint;
    FValeur : Double;
    FIdUnite : longint;
    FIdElement_Ferti : longint;
    procedure setIdAmendement (value : longint);
  protected
    class function GetCtnClassID : string; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
//    Property IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property IdAmendement : longint read FIdAmendement write SetIdAmendement;
    Property IdObj : longint read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdElement : longint read FIdElement write FIdElement;
    Property Valeur : Double read FValeur write FValeur;
    Property IdUnite : longint read FIdUnite write FIdUnite;
    Property IdElement_Ferti : longint read FIdElement_Ferti write FIdElement_Ferti;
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
//    Property _00_IdentObj : AnsiString read FIdentObj write SetIdentObj;
//    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdAmendement : longint read FIdAmendement write SetIdAmendement;
    Property _03_IdObj : longint read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _06_IdElement : longint read FIdElement write FIdElement;
    Property _07_Valeur : Double read FValeur write FValeur;
    Property _08_IdUnite : longint read FIdUnite write FIdUnite;
    Property _09_IdElement_Ferti : longint read FIdElement_Ferti write FIdElement_Ferti;
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
  end;


  (* Classe composant *)
type
  TCtnHECDNR50 = class(TCustCtnHECDNR50)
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
  CtnConsts,CtnDbTools,IDDictios;

constructor TCustCtnHECDNR50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  KeyFieldCount:=2;
end;

class procedure TCustCtnHECDNR50.SetupFieldsProperties;
begin
	 with FieldInfoByName ('IdElement') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Elément';
     EditMask := '';
     Visible := true;
     Dictionary := diDicElementFertilisant;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
     ChildLinkUnit := 'idunite';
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
     DisplayWidth := 10;
     DisplayLabel := 'Valeur';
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
     DisplayWidth := 10;
     DisplayLabel := 'Unité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECDNR50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCustCtnHECDNR50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

class function TCustCtnHECDNR50.GetCtnClassID: string;
begin
  Result :='{1877FDAF-4682-4ED1-9629-80DCAF6E3607}';
end;

function TCustCtnHECDNR50.GetTableName: String;
begin
  result:='HECDNR50';
end;

function TCtnHECDNR50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDNR50;
end;


procedure TCustCtnHECDNR50.setIdAmendement (value : longint);
begin
  if FIdAmendement <> value then Modified := true;
  FIdAmendement := value;
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDNR50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECDNR50,TCtnHECDNR50]);
  except
  end;

end.
