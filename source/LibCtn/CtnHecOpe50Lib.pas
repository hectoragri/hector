{ 08/05/2018 22:32:20 (GMT+2:00) > [herve.escriou] checked in   }
{ 14/05/2013 20:23:51 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.141)  }
{ 17/01/2011 23:07:36 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 04/10/2005 17:18:00 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{ 20/09/2004 18:49:35 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
{ 05/01/2004 15:22:02 (GMT+1:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecOpe50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
//  DB, StdCtrls,
  HeCtn,WPToolsInterface;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHecOpe50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
    FIdentObj : AnsiString;
    FIdObjLoc : longint;
    FIdObj : word;
    FIdRecord : longint;
    FIdOrdre : longint;
    FIdOperation : longint;
    FIdDepense : longint;
    FDescription : AnsiString;
    FQuantite : Double;
    FTarif : Double;
    FTotal : Double;
    FIdOperateur : longint;
    Procedure SetIdentObj(Value:AnsiString);
    procedure SetTotal(Value: double);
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
    Property IdOperation : longint read FIdOperation write FIdOperation;
    Property IdDepense : longint read FIdDepense write FIdDepense;
    Property Description : AnsiString read FDescription write FDescription;
    Property Quantite : Double read FQuantite write FQuantite;
    Property Tarif : Double read FTarif write FTarif;
    Property Total : Double read FTotal write SetTotal;
    Property IdOperateur : LongInt read FIdOperateur write FIdOperateur;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _01_IdentObj : AnsiString read FIdentObj write setIdentObj;
    Property _02_IdObjLoc : longint read FIdObjLoc write FIdObjLoc;
    Property _03_IdObj : word read FIdObj write FIdObj;
    Property _04_IdRecord : longint read FIdRecord write FIdRecord;
    Property _05_IdOrdre : longint read FIdOrdre write FIdOrdre;
    Property _06_IdOperation : longint read FIdOperation write FIdOperation;
    Property _07_IdDepense : longint read FIdDepense write FIdDepense;
    Property _08_Description : AnsiString read FDescription write FDescription;
    Property _09_Quantite : Double read FQuantite write FQuantite;
    Property _10_Tarif : Double read FTarif write FTarif;
    Property _11_Total : Double read FTotal write FTotal;
    Property _20_IdOperateur : LongInt read FIdOperateur write FIdOperateur;
  public
    procedure DoReport(Report:TComponent);Override;
    procedure CalculTotal;
  end;


  (* Classe composant *)
type
  TCtnHecOpe50 = class(TCustCtnHecOpe50)
  private
    { Déclarations privées }
  protected
    function GetTablename: String; override;
    function GetAliasDatabase: String; override;
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
  published
    { Déclarations publiées }
    property CtnMasterSource;
    property CtnMasterFields;
    property PrepareDictionary;
  end;


procedure Register;

implementation

uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools;


constructor TCustCtnHecOpe50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdObj;
  NameIdOrdre := stIdordre;
  KeyFieldCount := 3;
end;

procedure TCustCtnHecOpe50.SetIdentObj(Value: AnsiString);
begin
  if FIdentObj <> value then Modified := true;
  FIdentObj := value;
end;

procedure TCustCtnHecOpe50.SetTotal(Value: double);
begin
  if FTotal <> value then Modified := true;
  FTotal := value;
end;


procedure TCustCtnHecOpe50.CalculTotal;
begin
  Total := FTarif * FQuantite;
end;

class procedure TCustCtnHecOpe50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Visible := False;
     Size :=8;
   end;
   with FieldInfoByName ('IdObjLoc') do
   begin
     Visible := False;
   end;
   with FieldInfoByName ('IdObj') do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Visible := False;
   end;
   with FieldInfoByName ('IdOperation') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Opération';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeOperation;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdDepense') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Dépense';
     EditMask := '';
     Visible := true;
     Dictionary := diDicTypeDepense;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Description') do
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
     Size :=30;
   end;
   with FieldInfoByName ('Quantite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 6;
     DisplayLabel := 'Qté';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Tarif') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Total') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := '';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdOperateur') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Opérateur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicOrigineMateriel;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHecOpe50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
//  IdObj := Owner.CreateNewIdObject(nil);
end;

procedure TCustCtnHecOpe50.DoReport(Report:TComponent);
begin
  with Report as TAfficheur,Dictionnaires do
  begin
    Ecrit (IdToLibelle (IDDic[DiDicTypeOperation],cLangage,0,IdOperation,Self.AliasDatabase)+Tab+
          IdToLibelle (IDDic[DiDicTypeDepense],cLangage,0,IdDepense,Self.AliasDatabase)+Tab+
          Description+Tab+ValeurForm (2,Quantite)+Tab+ValeurForm (2,Tarif)+Tab+
          ValeurForm (2,Total));
  end;
end;

class function TCustCtnHecOpe50.GetCtnClassID: string;
begin
  Result := '{5EE4E1FF-8596-45F4-8CFA-CD8045207771}';
end;

function TCtnHECOpe50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecOpe50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHecOpe50;
end;

function TCtnHecOpe50.GetTablename: String;
begin
  Result:='HECOPE50';
end;

procedure Register;
begin
  RegisterComponents(stHeObject,[TCtnHecOpe50]);
end;


Initialization
  try
    RegisterClasses([TCustCtnHecOpe50,TCtnHEcOpe50]);
  except
  end;
end.
