{ 25/08/2015 17:56:31 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.198.144)  }
{ 21/09/2004 15:16:56 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecPai50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECPAI50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObj : string;
   FCleAnnee : word;
   FIdObj : word;
   FAnnee : TDate;
   FIdRecord : longint;
   FDateCheque : TDate;
   FNumCheque : string;
   FValeur : Double;
  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObj : string read FIdentObj write FIdentObj;
   Property CleAnnee : word read FCleAnnee write FCleAnnee;
   Property IdObj : word read FIdObj write FIdObj;
   Property Annee : TDate read FAnnee write FAnnee;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property DateCheque : TDate read FDateCheque write FDateCheque;
   Property NumCheque : string read FNumCheque write FNumCheque;
   Property Valeur : Double read FValeur write FValeur;
  published
    { Déclarations publiées }
   property Active;
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObj : string read FIdentObj write FIdentObj;
   Property _01_CleAnnee : word read FCleAnnee write FCleAnnee;
   Property _02_IdObj : word read FIdObj write FIdObj;
   Property _03_Annee : TDate read FAnnee write FAnnee;
   Property _04_IdRecord : longint read FIdRecord write FIdRecord;
   Property _05_DateCheque : TDate read FDateCheque write FDateCheque;
   Property _06_NumCheque : string read FNumCheque write FNumCheque;
   Property _07_Valeur : Double read FValeur write FValeur;
  end;


  (* Classe composant *)
type
  TCtnHECPAI50 = class(TCustCtnHECPAI50)
  private
    { Déclarations privées }
  protected
    { Déclarations protégées }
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
  CtnDBTools,CtnConsts,IDDictios;

constructor TCustCtnHECPAI50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := 'IdRecord';
  NameIdObject := 'Idobj';
end;

class procedure TCustCtnHECPAI50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObj') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('CleAnnee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObj') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Annee') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Année';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('IdRecord') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := '';
     EditMask := '';
     Visible := false;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('DateCheque') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Date chèque';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := 'dd/mm/yyyy';
   end;
   with FieldInfoByName ('NumCheque') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Num Chèque';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=30;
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
     Precision := 15;
     DisplayFormat := '';
     EditFormat := '';
   end;
end;

procedure TCustCtnHECPAI50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject(nil);
end;

function TCtnHECPAI50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECPAI50;
end;



procedure Register;
begin
  RegisterComponents('Heobject',[TCtnHECPAI50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECPAI50,TCtnHECPAI50]);
  except
  end;
  try
  except
  end;
end.
