{Créé le 01.03.2012 RedMine #89 }

 {$INCLUDE Directives.pas}
unit CtnHecFiltre50Lib;

interface

uses
{$ifdef UseGnuGetText}
  JvGnuGetText,
{$endif}
 {$ifdef AppliHector}
{$ifndef HectorLib}
   uMessages,
   DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
{$endif}
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Informations,HeCtn,WPToolsInterface;

type

  TCustCtnHECFiltre50 = class(TCustomCtnInformation)
  private
    { Déclarations privées }
    FIdUtilisateur :Longint;
    FIdFiltre : longint;
    FIdObj : word;
    FIdRecord : longint;
    FNomFiltre : AnsiString;
    FSQl : AnsiString;
    Procedure SetIdentObj(Value:lonGint);
  protected
    { Déclarations protégées }
    function GetTableName:AnsiString; override;
    class function GetCtnClassID : ansistring; override;
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    class procedure SetupFieldsProperties; override;
  published
    { Déclarations publiées }
    property CtnDataSet;
    property CtnParentList;
    property CtnList;
    property ReadWrite;
    Property _00_IdUtilisateur : Longint read FIdutilisateur write setIdentObj;
    Property _01_IdFiltre : longint read FIdFiltre write FIdFiltre;
    Property _20_IdObj : word read FIdObj write FIdObj;
    Property _30_IdRecord : longint read FIdRecord write FIdRecord;
    property _40_NomFiltre : AnsiString read FNomFiltre write FNomFiltre;
    Property _50_Sql : AnsiString read FsQl write FsQl;
  end;


   TCtnHecFiltre50=class(TCustCtnHECFiltre50)
      protected
       function GetTableName:AnsiString; override;
       function GetAliasDatabase:AnsiString; override;
      public
        function GetChildCtnClass : TCtnClass; override;
      published
    { Déclarations publiées }
      property PrepareDictionary;
      property CtnMasterSource;
      property CtnMasterFields;
   end;


{$ifdef AppliHector}
{$ifndef HectorLib}
type
  TDBLookupComboBoxIdUtilisateur = class(TDBTableLookupComboBox)
  public
    constructor Create (AOwner : TComponent); override;
  end;

type
  TDBLookupIdUtilisateur = class(TDBTableLookup)
  protected
    procedure DropDown; override;
    function  KeyValue: variant;override;//Ajt 24.02.2012
  public
    function SQLSearch (const ATableName,AliasTable : AnsiString) : AnsiString; override;
    function AddItem: boolean; override;
  end;
{$endif}
{$endif}




procedure Register;

implementation
uses
  CtnConsts,CtnDBTools,IDDictios,Dictios,Constantes,CtnSysTools;



{ TCustCtnHECFiltre50 }

constructor TCustCtnHECFiltre50.Create(AOwner: TComponent);
begin
  inherited Create (AOwner);
  NameIdRecord := stIdRecord;
  NameIdObject := stIdobj;
  NameIdOrdre := stUtilisateur; //(?)
  SQLOrderByStatement := 'IDUtilisateur ASC';
  KeyFieldCount:=3;
end;

class function TCustCtnHECFiltre50.GetCtnClassID: ansistring;
begin
  Result := '{A3195B66-A9DF-424A-9E95-8102AB34404C}';//Alt-Ctrl-G
end;

function TCustCtnHECFiltre50.GetTableName: AnsiString;
begin
  Result:='HECFILTRE';
end;

//à vérifier : Il y a en fait 3 champs dans la clé
procedure TCustCtnHECFiltre50.SetIdentObj(Value: longint);
begin
  if FIdUtilisateur <> value then Modified := true;
  FIdUtilisateur := value;
end;


class procedure TCustCtnHECFiltre50.SetupFieldsProperties;
begin
  //inherited;
  with FieldInfoByName ('Idutilisateur') do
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
   with FieldInfoByName ('IdFiltre') do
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
   with FieldInfoByName (stIdObj) do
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
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName (stIdRecord) do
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

   with FieldInfoByName ('NomFiltre') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 20;
     DisplayLabel := 'Nom du Filtre';
     EditMask := '';
     Visible := true;
     Dictionary := diDicVide;
     ChildLinkDictionary := '';
     Precision := 6;
     DisplayFormat := '';
     EditFormat := '';
   end;
   with FieldInfoByName ('sql') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 30;
     DisplayLabel := 'Ordre SQL';
     EditMask := '';
     Visible := true;
     Dictionary := diDicvide;
     ChildLinkDictionary := '';
     DisplayFormat := '';
     EditFormat := '';
   end;
end;


{ TCtnHecFiltre50 }

function TCtnHecFiltre50.GetAliasDatabase: AnsiString;
begin
   Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHecFiltre50.GetChildCtnClass: TCtnClass;
begin
 Result := TCustCtnHecFiltre50;
end;

function TCtnHecFiltre50.GetTableName: AnsiString;
begin
   Result:='HECFILTRE';
end;

//------------------- Contrôles lookUps ----------------------------------------
{$ifdef AppliHector}
{$ifndef HectorLib}
constructor TDBLookupComboBoxIdUtilisateur.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
{$ifndef UseSoapOnly}
{$ifdef UseFIB}
(*
  CreateQuery (self,LkupDataset,stAliasHector_Local,nil);
  with LkupDataset do
  begin
    TransactionActive;
    if not Active then
       begin
       end;
  end;
*)
{$endif}
  LkupDataset.Open;
  ListSource := ListDataSource;
  KeyField := 'Idutilisateur';
//  Listfield := 'IdAdresse;LibelleAffichage;CPCommune';
  Listfield := 'Utilisateur';
  DropdownRows := 20;
  DropDownWidth := 650;
  DropdownAlign := daRight;
  Color := clYellow;
{$endif}
end;

//TODO : voir si vraiment nécessaire.
function TDBLookupIdAdresse.AddItem: boolean;
begin
  //SendMessage(Application.MainForm.Handle,WM_SHOWEXPERT,0,ExpertFILTRE);
  inherited AddItem;
end;

procedure TDBLookupIdAdresse.DropDown;
begin
  Keyfield := 'idUtilisateur';
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    Listfield := 'IdUtilisateur:8;Utilisateur:20;';
    DropdownRows := 20;
    EnableAddItem := true;
    EnableSearch := true;
    if ShowModal = mrOk then
       begin
(*
        self.Text := keyValue; //lkupDataset.fieldbyname(keyfield).AsString;
        self.SelectAll;
*)
       end;
  finally
    freeForm;
  end;
end;

//Ajt 24.02.2012
function TDBLookupIdAdresse.KeyValue: variant;
var
  aux:string;

  function ajt(ch2 :string):string;
  begin
    result:=trim(aux+ch2);
  end;

begin
     Result := '';
     aux:='';
     if (KeyField <> '') then exit;
     //Ajt 24.02.2012 : on ne veut pas d'adresse vide
     with LkupDataset do
     begin
        aux:=ajt(fieldByname('IDUtilisateur').AsString);
        if (length(aux)<4) then KeyField:='';
     end;
     Result := LkupDataset.fieldbyname(Keyfield).AsString;
end;
//Fin Ajt 24.02.2012


 function TDBLookupIdAdresse.SQLSearch(const ATableName, AliasTable: AnsiString): AnsiString;
begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by FILTRE.IDUTILISATEUR ';

(*
  ' select adr.* from TS$Select_OR(''HECADR50'', :cherche, 0) TS '+
  ' left join  hecadr50 adr  on adr.fts_id = ts.obj_id '+
  ' order by adr.nom ';
*)
end;
{$endif}
{$endif}



procedure Register;
begin
  RegisterComponents(stHeobject, [TCtnHECFiltre50]);
end;

Initialization
  try
    RegisterClasses([TCustCtnHECFiltre50,TCtnHECFiltre50]);
    RegisterInformationClass ([TCtnHECFiltre50]);
  except
  end;
  try
{$ifdef AppliHector}
{$ifndef HectorLib}
    RegisterCtnPropertyEditor('TCtnHECFILTRE50','IdUtilisateur',TDBLookupIdUtilisateur);
    RegisterCtnPropertyEditor('TCustCtnHECFILTRE50','IdUtilisateur',TDBLookupIdUtilisateur);
{$endif}
{$endif}
  except
  end;

// Objet détail  RegisterInformationForm (IDInfoStadeDeveloppement,nil,tfPetit,'',TCtnHecdta50);
finalization
//  UnRegisterInformationForm (IDInfoStadeDeveloppement);

end.
