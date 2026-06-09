{ 17/01/2011 23:07:44 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 20/09/2004 18:57:32 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.154)  }
unit CtnHecRac50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCustCtnHECRAC50 = class(TCustomCtnObject)
  private
    { Déclarations privées }
   FIdentObjEx : AnsiString;
   FIdObj : Longint;
   FIdentObjTra : AnsiString;
   FIdRecord : longint;
   FIdMarque : longint;
   FIdType : longint;
   FPuissance : word;
   FPoids : word;
   FMotricite : word;
   FRelevageAvant : Boolean;
   FRelevageArriere : Boolean;

  public
    { Déclarations publiques }
   constructor Create (AOwner : TComponent); override;
   class procedure SetupFieldsProperties; override;
   procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
   Property IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
   Property IdObj : Longint read FIdObj write FIdObj;
   Property IdentObjTra : AnsiString read FIdentObjTra write FIdentObjTra;
   Property IdRecord : longint read FIdRecord write FIdRecord;
   Property IdMarque : longint read FIdMarque write FIdMarque;
   Property IdType : longint read FIdType write FIdType;
   Property Puissance : word read FPuissance write FPuissance;
   Property Poids : word read FPoids write FPoids;
   Property Motricite : word read FMotricite write FMotricite;
   Property RelevageAvant : Boolean read FRelevageAvant write FRelevageAvant;
   Property RelevageArriere : Boolean read FRelevageArriere write FRelevageArriere;
  published
    { Déclarations publiées }
   
   property CtnDataSet;
   property CtnParentList;
   property CtnList;
   property ReadWrite;
   Property _00_IdentObjEx : AnsiString read FIdentObjEx write FIdentObjEx;
   Property _01_IdObj : Longint read FIdObj write FIdObj;
   Property _02_IdentObjTra : AnsiString read FIdentObjTra write FIdentObjTra;
   Property _03_IdRecord : longint read FIdRecord write FIdRecord;
   Property _04_IdMarque : longint read FIdMarque write FIdMarque;
   Property _05_IdType : longint read FIdType write FIdType;
   Property _06_Puissance : word read FPuissance write FPuissance;
   Property _07_Poids : word read FPoids write FPoids;
   Property _08_Motricite : word read FMotricite write FMotricite;
   Property _09_RelevageAvant : Boolean read FRelevageAvant write FRelevageAvant;
   Property _10_RelevageArriere : Boolean read FRelevageArriere write FRelevageArriere;
  end;


  (* Classe composant *)
type
  TCtnHECRAC50 = class(TCustCtnHECRAC50)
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
  CtnConsts,CtnDBTools,IDDictios;

constructor TCustCtnHECRAC50.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  KeyFieldCount:=3;
end;

class procedure TCustCtnHECRAC50.SetupFieldsProperties;
begin
   with FieldInfoByName ('IdentObjEx') do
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
   with FieldInfoByName (stIdObj) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdentObjTra') do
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
   with FieldInfoByName (stIdRecord) do
   begin
     Visible := false;
   end;
   with FieldInfoByName ('IdMarque') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Marque';
     EditMask := '';
     Visible := true;
     Dictionary := diDicMarquetracteur;
     ChildLinkDictionary := 'IdType';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdType') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Type Tracteur';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Puissance') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 10;
     DisplayLabel := 'Puissance';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Poids') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 5;
     DisplayLabel := 'Poids';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('Motricite') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Motricité';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('RelevageAvant') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Relevage Avant';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
   with FieldInfoByName ('RelevageArriere') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Relevage Arrière';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := '';
   end;
end;

procedure TCustCtnHECRAC50.SetupChildCtnObject (Owner : TCtnObjectList);
begin
  Idobj := Owner.CreateNewIdObject (nil);
end;

function TCtnHECRAC50.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECRAC50.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECRAC50;
end;



procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECRAC50]);
end;



function TCtnHECRAC50.GetTableName: String;
begin
  Result:='HECRAC50';
end;

Initialization
  try
    RegisterClasses([TCustCtnHECRAC50,TCtnHECRAC50]);
  except
  end;

end.
