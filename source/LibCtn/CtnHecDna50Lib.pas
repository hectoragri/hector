{ 08/05/2018 22:33:11 (GMT+2:00) > [herve.escriou] checked in   }
{ 17/01/2011 23:06:25 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:54:19 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecDna50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECDNA50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdTypeAnalyse : longint;
    FValeur : Double;
    FIdUnite : longint;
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
    Property IdObj : word read FIdObj write FIdObj;
    Property IdRecord : longint read FIdRecord write FIdRecord;
    Property IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property IdTypeAnalyse : longint read FIdTypeAnalyse write FIdTypeAnalyse;
    Property Valeur : Double read FValeur write FValeur;
    Property IdUnite : longint read FIdUnite write FIdUnite;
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
    Property _00_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _01_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _02_IdObj : word read FIdObj write FIdObj;
    Property _03_IdRecord : longint read FIdRecord write FIdRecord;
    Property _04_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _05_IdTypeAnalyse : longint read FIdTypeAnalyse write FIdTypeAnalyse;
    Property _06_Valeur : Double read FValeur write FValeur;
    Property _07_IdUnite : longint read FIdUnite write FIdUnite;
  PUBLIC
    procedure DoReport (Report:TComponent); override;
    procedure AjouteAnalyseSolString (const value : AnsiString);
  end;


  (* Classe composant *)
type
  TCtnHECDNA50 = class(TCustCtnHECDNA50)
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
  CtnConsts,CtnDbTools,IDDictios,Dictios,Constantes,CtnSysTools;

procedure TCustCtnHECDNA50.AjouteAnalyseSolString(const Value: AnsiString);
var
  Obj : TCustCtnHecDna50;

begin
  inherited;
  if not Assigned (CtnParentList) then exit;
  Obj := CtnParentList.CreateAndAddCtnObject as TCustCtnHecDna50;  //CustomCtnObject
  with Dictionnaires do
  begin
    try
      Obj.IdTypeAnalyse := StrToInt(ExtractWord (2,Value,[';']));
    except
    end;
    try
      Obj.Valeur := StrToFloat(ExtractWord (3,Value,[';']));
    except
    end;
    try
      Obj.IdUnite := StrToInt (ExtractWord (4,Value,[';']));
    except
    end;
  end;
end;

constructor TCustCtnHECDNA50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stIdordre;
  SQLOrderByStatement := 'IDOrdre ASC';
  KeyFieldCount:=3;
end;

procedure TCustCtnHECDNA50.SetIdentObj(Value: AnsiString);
begin
  if not Modified then
     if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

class procedure TCustCtnHECDNA50.SetupFieldsProperties;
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName (stIdOrdre) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdTypeAnalyse') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Analyse';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeAnalyseSol;
     ChildLinkDictionary := 'IdUnite';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Valeur') do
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
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
     ChildLinkUnit := 'IdUnite';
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

procedure TCustCtnHECDNA50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  Idobj := Owner.CreateNewIdObject(nil);
end;



procedure TCustCtnHECDNA50.DoReport (Report:TComponent);
begin
  with Report AS TAfficheur,Dictionnaires do
  begin
    Ecrit (IDToLibelle (IDDic[DiDicTypeAnalyseSol],cLangage,0,IDTypeAnalyse,Self.AliasDatabase)+#9+ ValeurForm (2,Valeur)+
           #9+ IdToLibelle (IDDic[DiDicUniteMesure],cLangage,0,IdUnite,Self.AliasDatabase));
  end;
end;

class function TCustCtnHECDNA50.GetCtnClassID: string;
begin
  Result := '{9844A67A-2151-4960-830F-D07A860F5E92}';
end;

function TCtnHECDNA50.GetaliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDNA50.GetTableName: String;
begin
  Result:='HECDNA50';
end;

function TCtnHECDNA50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDNA50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDNA50]);
end;



Initialization
  try
    RegisterClasses([TCustCtnHECDNA50,TCtnHECDNA50]);
    RegisterInformationClass ([TCtnHECdna50]);
  except
  end;
// Objet détail ne pas enregistrer
//  RegisterInformationForm (IDInfoAnalyseSol,nil,tfPetit,'',TCtnHecdna50);
finalization
//  UnRegisterInformationForm (IDInfoAnalyseSol);
end.
