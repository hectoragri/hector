{ 20/04/2018 15:36:32 (GMT+2:00) > [herve.escriou] checked in   }
{ 17/01/2011 23:06:18 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 31/01/2010 23:03:25 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 20/12/2009 23:04:34 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.1.101)  }
{ 18/03/2008 12:56:39 (GMT+1:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 11/04/2003 16:22:08 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.142)  }
unit CtnHecDid50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  HeCtn,Dictios;

   (* Classe ancêtre utilisée comme classe détail*)
type
  TCtnHECDID501 = class(TCustCtnHECDID50)
  private
  protected
    { Déclarations protégées }
    function GetTableName : String; override;
    function getAliasDatabase: String; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    function GetChildCtnClass : TCtnClass; override;
    procedure InternalCreateModel; override;
    class procedure SetupFieldsProperties; override;
  published
    { Déclarations publiées }
   property OnAfterLoad;
   property PrepareDictionary;
   property CtnMasterSource;
   property CtnMasterFields;
   Property _09_IdRecord;
   Property _04_Famille;
   Property _05_SousFamille;
   Property _06_Description;
  end;



procedure Register;

implementation

uses
  CtnConsts,IDDictios,CtnDbTools;

constructor TCtnHecDid501.Create (AOwner : TComponent);
begin
  inherited Create(AOwner);
//  KeyFieldCount := 3;
end;

function TCtnHecDid501.GetTableName : String;
begin
  Result := 'HECDID50';
end;

function TCtnHECDid501.getAliasDatabase: String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

procedure TCtnHECDid501.InternalCreateModel;
begin
  inherited;
end;

function TCtnHECDID501.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDID50;
end;

class procedure TCtnhecdid501.SetupFieldsProperties;
begin
   with FieldInfoByName (stIdObj) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Identifiant dictionnaire';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('lcid') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Langue';
     EditMask := '';
     Visible := true;
     Dictionary := diDicLangue;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('idculture') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 60;
     DisplayLabel := 'Culture / espèce';
     EditMask := '';
     Visible := true;
     Dictionary := diDicCulture;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('IdObjsource') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Identifiant dictionnaire source';
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdRecord) do
   begin
     Alignment := taLeftJustify;
     ReadOnly := true;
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
   with FieldInfoByName ('Famille') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Catégorie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('SousFamille') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'sous catégorie';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('Description') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Description';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Size :=200;
   end;
   with FieldInfoByName ('ordrealpha') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Affichage par ordre alphabétique';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayValues := 'Oui;Non';
   end;
   with FieldInfoByName ('filtresql') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Filtre SQL';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
   end;
   with FieldInfoByName ('saufdetail') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Exclu (oui) ou inclu (non) les items';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDID501,TMasterCtnHecDic_visible]);
end;

Initialization
  try
    RegisterClasses([TCtnHECDID501]);
  except
  end;
end.
