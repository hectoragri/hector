{ 13/06/2018 17:53:27 (GMT+2:00) > [herve.escriou] checked in   }
{ 20/04/2018 15:36:26 (GMT+2:00) > [herve.escriou] checked in   }
{ 06/07/2015 23:43:29 (GMT+2:00) > [escriou2] checked in \\(Checked out to 10.62.63.46)  }
{ 18/07/2014 16:50:50 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.152)  }
{ 21/04/2014 17:02:57 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 19/07/2012 23:28:46 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 10/07/2012 00:05:34 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 17/01/2011 23:06:16 (GMT+1:00) > [escriou2] checked in \\(Checked out to 192.168.1.150)  }
{ 26/06/2006 17:47:25 (GMT+2:00) > [escriou] checked in \\(Checked out to 192.168.190.172)  }
{ 16/09/2005 14:10:22 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in \\(Checked out to 192.168.190.172)  }
{$include directives.pas}
unit CtnHecDic50Lib;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  DB,
{$ifdef AppliHector}
  DbCtrls,StdCtrls, CtnDBCtrls,
{$endif}
  HeCtn,Dictios;

  (* Classe composant *)
type
  TCustCtnHECDIC501 = class(TCustCtnHECDIC50)
  private
  protected
  public
    { Déclarations publiques }
    constructor Create (AOwner : TComponent); override;
    procedure InitChildCtnObject (Owner : TCtnObjectList);
    procedure SetupChildCtnObject (Owner : TCtnObjectList); override;
  published
   property OnAfterLoad;
   property OnAfterStore;
  end;

  TCtnHECDIC501 = class(TCustCtnHECDIC501)
  private
  protected
  public
    { Déclarations publiques }
    function GetChildCtnClass : TCtnClass; override;
    function GetTableName : String; override;
    function GetAliasDatabase : String; override;
    class procedure SetupFieldsProperties; override;
  published
    { Déclarations publiées }
    property PrepareDictionary;
    property CtnMasterSource;
    property CtnMasterFields;
  end;

{$ifdef AppliHector}
type
  TDBLookupComboBoxSousDictionnaire_ = class(TDBTableLookupComboBox)
  public
     constructor Create (AOwner : TComponent); override;
  end;

  TDBLookupComboBoxSousDictionnaire = class(TDBTableLookup)
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : String) : String; override;
  end;
{$endif}

procedure Register;

implementation

uses
  CtnConsts,IDDictios,CtnDbTools;

procedure TCustCtnHECDic501.InitChildCtnObject (Owner : TCtnObjectList);
begin
//  if IdRecord = 0 then

     begin
       IdRecord := CreateIdCtnObject(Owner.CtnDetail);
       IdOrdre := IdRecord;
     end;
    Visible := true;

//  if IdElement = 0 then
     begin
       if Owner.ctnMaster is TCustCtnHecDid50 then
          IdDictionnaire := TCustCtnHecDid50(owner.ctnMaster).IdObj;
       if (IDDictionnaire > 2000) and (IdDictionnaire < 10000) then
          IdElement := IDDictionnaire +IdRecord
        else
       if (IDDictionnaire > 10000) and (IdDictionnaire < 1000000) then
          IdElement := 10000*IDDictionnaire +IdRecord
        else
          IdElement := 100000*IDDictionnaire +IdRecord;
     end;
end;

constructor TCustCtnHecDic501.Create (AOwner : TComponent);
begin
  inherited Create(AOwner);
//  KeyFieldCount := 4;
end;

procedure TCustCtnHECDic501.SetupChildCtnObject (Owner : TCtnObjectList);
begin
(*
  IdRecord := CreateIdCtnObject(Owner.CtnDetail);
  IdOrdre := IdRecord;
  Visible := true;
  if ctnParentList <> nil then
     begin
       if CtnParentList.ctnMaster is TCustCtnHecDid50 then
          IdDictionnaire := TCustCtnHecDid50(CtnParentList.ctnMaster).IdObj;
       if (IDDictionnaire > 2000) and (IdDictionnaire < 10000) then
          IdElement := IDDictionnaire +IdRecord
        else
       if (IDDictionnaire > 10000) and (IdDictionnaire < 1000000) then
          IdElement := 10000*IDDictionnaire +IdRecord
        else
          IdElement := 100000*IDDictionnaire +IdRecord;
     end;
*)
end;

function TCtnHecDic501.GetTableName : String;
begin
  Result := 'HECDIC50';
end;

function TCtnHecDic501.GetAliasDatabase : String;
begin
  Result := inherited GetAliasDatabase;
  if Result = '' then
     Result := stAliasHector_Base;
end;

function TCtnHECDIC501.GetChildCtnClass : TCtnClass;
begin
  Result := TCustCtnHECDIC501;
end;

class procedure TCtnHECDIC501.SetupFieldsProperties;
begin
   Inherited;
   with FieldInfoByName ('IDSOCIETE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Société';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicSocietePhyto;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('IDUNITE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Unité de Mesure';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicUniteMesure;
     ChildLinkDictionary := '';
     Size :=8;
   end;
   with FieldInfoByName ('IDSOUSDICTIONNAIRE') do
   begin
     Alignment := taLeftJustify;
     ReadOnly := false;
     Required := false;
     DisplayWidth := 0;
     DisplayLabel := 'Sous Dictionnaire';
     EditMask := '';
     Visible := TRUE;
     Dictionary := diDicDictionnaireApplication;
     ChildLinkDictionary := '';
     Size :=8;
   end;
end;

{$ifdef AppliHector}

procedure TDBLookupComboBoxSousDictionnaire.DropDown;
begin
  inherited DropDown;
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'Idobj';
    Listfield := 'FAMILLE;SOUSFAMILLE;DESCRIPTION';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;

    if ShowModal = mrOk then
       begin
        self.Text := keyValue;
//        self.Text := lkupDataset.fieldbyname(keyField).AsString;
        self.SelectAll;
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupComboBoxSousDictionnaire.SQLSearch(const ATableName, AliasTable: String): String;
begin
  Result := inherited;

(*
  Result := 'select distinct exp.IdentObj,exp.Experimentateur '+
'from  '+
'TS$Select_or(''HECEXP50'', :cherche, 0) TS2 , '+
'TS$Select_or(''HECADR50'', :cherche, 0) TS '+
'left join hecexp50 exp on ts2.obj_id= exp.fts_id '+
'left join hecadr50 adr on adr.fts_id=ts.obj_id  '+
'left join hecexp50 exp2 on EXP2.idadresse = adr.idadresse '+
'   order by exp.Experimentateur ';
*)
end;



{ TDBCtnLookupSousDictionnaire }
constructor TDBLookupComboBoxSousDictionnaire_.Create (AOwner : TComponent);
begin
  inherited Create (AOwner);
//  CreateTable (self,LkupDataset,stAliasHector_base,'HECDID50');

  LkupDataset.Open;
  ListSource := ListDataSource;
  KeyField := 'IDOBJ';
  Listfield := 'FAMILLE;SOUSFAMILLE;DESCRIPTION';
  DropDownWidth := 350;
  DropdownRows := 10;
  DropDownAlign := daRight;
  Color := clYellow;
end;
{$endif}

procedure Register;
begin
  RegisterComponents(stHeobject,[TCtnHECDIC501,TCtnhecdicsyn,TMasterCtnhecdicsyn,TCtnhecdicagroedi,TMasterCtnhecdicAgroEdi]);
end;

Initialization
  try
    RegisterClasses([TCtnHECDIC501]);
{$ifdef AppliHector}
    RegisterCtnPropertyEditor('TCtnHECDIC501','IdSousDictionnaire',TDBLookupComboBoxSousDictionnaire);
{$endif}
  except
  end;
end.
