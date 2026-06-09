{ 20/09/2016 00:34:14 (GMT+2:00) > [escriou3] checked in \\(Checked out to 192.168.1.117)  }
{ 05/09/2013 20:56:00 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 01/09/2013 23:10:47 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.100.11)  }
{ 23/06/2013 22:57:59 (GMT+2:00) > [escriou2] checked in \\(Checked out to 192.168.1.28)  }
{ 26/04/2010 22:34:41 (GMT+2:00) > [escriou2] checked in   }
unit ctnCommuneCtrl;

interface

uses
  ctnDbCtrls,
  DB,
  StdCtrls, HeCtn;

type
  TDBLookupCommune = class(TDBTableLookup)
  private
    fCommune : string;
    fCodeInsee : Integer;
    fCodePostal : string;
    fInsee : string;
    fLatitude : double;
    flongitude : Double;
    faltitude : Double;
    fpra : ansistring;
    function GetDepartement: AnsiString;
  protected
    procedure DropDown; override;
  public
    function SQLSearch (const ATableName,AliasTable : string) : string; override;
    property Commune : string read fCommune write fCommune;
    property CodeInsee : Integer read fCodeInsee write fCodeInsee;
    property CodePostal : string read fCodePostal write fCodePostal;
    property Insee : string read fInsee write fInsee;
    property Departement : AnsiString read GetDepartement;
    property Latitude : Double read flatitude write fLatitude;
    property Longitude : Double read flongitude write fLongitude;
    property Altitude : Double read fAltitude write fAltitude;
    property Pra : Ansistring read fpra write fpra;
  published
    Property Text;
  end;

procedure Register;

implementation

uses
  CtnConsts,Constantes,classes,Controls,IDDictios,Dictios,SysUtils,StrUtils;

procedure TDBLookupCommune.DropDown;
begin
  try
    formClassName := 'TdlgComboChoixBase';
    KeyField := 'nom';
    Listfield := 'CodeInsee:8;codepostal:8;nom';
    DropdownRows := 20;
    EnableAddItem := false;
    EnableSearch := true;
    if ShowModal = mrOk then
       begin
        fCodePostal := LkupDataset.fieldbyname('codepostal').AsString;
        fCommune := LkupDataset.fieldbyname('nom').AsString;
        fInsee := LkupDataset.fieldbyname('insee').AsString;
        fpra := LkupDataset.fieldbyname('nompra').AsString;
        fCodeInsee := LkupDataset.fieldbyname('codeinsee').AsInteger;
        fLatitude := LkupDataset.fieldbyname('latitude').AsFloat;
        fLongitude := LkupDataset.fieldbyname('longitude').AsFloat;
        faltitude := LkupDataset.fieldbyname('altitudechl').AsFloat;
        if Self.DataSource <> nil then
           if Self.DataSource.DataSet <> nil then
              begin
                self.datasource.dataset.fieldByName('codepostal').AsString := LkupDataset.fieldbyname('codepostal').AsString;
                self.datasource.dataset.fieldByName('commune').AsString := LkupDataset.fieldbyname('nom').AsString;
                self.datasource.dataset.fieldByName('codeinsee').AsInteger := LkupDataset.fieldbyname('codeinsee').AsInteger;
              end;
       end;
  finally
    freeForm;
  end;
end;

function TDBLookupCommune.GetDepartement: AnsiString;
begin
  if fInsee <> '' then
     Result := dictios.Dictionnaires.LibelleReduitToLibelle(iddic[diDicListeDepartements] ,cLangage,0,leftstr(finsee,2),'')
end;

function TDBLookupCommune.SQLSearch(const ATableName, AliasTable: string): string;
begin
  Result := inherited sqlSearch(ATableName,AliasTable)+
  ' order by com.codepostal,com.nom ';
(*
  Result :=
  ' select com.* from TS$Select_OR(''COMMUNES'', :cherche, 0) TS '+
  ' left join  communes com  on COM.fts_id = ts.obj_id '+
  ' order by com.codepostal,com.nom ';
*)
end;

procedure Register;
begin
  RegisterComponents(stHeobject,[TDBLookupCommune]);
end;

end.
