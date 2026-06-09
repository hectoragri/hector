unit UMADTemp;
 //Module de DONNEES TEMPORAIRES
interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables, HeCtn, ObjetsBlocDefEssai;

type
  TMADTemp = class(TDataModule)
    BTOC2: TTable;
    SBTOC: TDataSource;
    BIBTemps: TTable;
    LCEss: TCtnDefEssai;
    SBIBTemp: TDataSource;
    BIBREG: TQuery;
    sBIBREG: TDataSource;
    BIBExist: TQuery;
    TOCExist: TQuery;
    REGexists: TQuery;
    BIBREGIDENTOBJ: TStringField;
    BIBREGIDRECORD: TIntegerField;
    BIBREGANNEE: TStringField;
    BIBREGCLEANNEE: TSmallintField;
    BIBREGCODEPROTOCOLE: TStringField;
    BIBREGIDPROTOCOLE: TIntegerField;
    BIBREGCODEIMPLANTATION: TStringField;
    BIBREGCODEREGION: TStringField;
    BIBREGRUBRIQUE: TStringField;
    BIBREGCLOTURE: TStringField;
    BIBREGDATECLOTURE: TDateTimeField;
    BIBREGTYPEEXPERIMENTATION: TStringField;
    BIBREGTYPEESSAI: TStringField;
    BIBREGLIEUESSAI: TStringField;
    BIBREGDATEIMPLANTATION: TDateTimeField;
    BIBREGDATESEMIS: TDateTimeField;
    BIBREGDATERECOLTE: TDateTimeField;
    BIBREGIDENTOBJEX: TStringField;
    BIBREGPARCELLE: TStringField;
    BIBREGIDENTOBJPARC: TStringField;
    BIBREGIDTYPEESSAI: TIntegerField;
    BIBREGVALIDE: TStringField;
    procedure BIBTempsFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BTOC2FilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure TempoDonCreate(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    FiltreAnneeProtocole : string;
    FiltreAnnee : string;
  end;

 
implementation

{$R *.DFM}

uses
  UMad,DbOutils;
  
procedure TMADTemp.BIBTempsFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  Accept:=true;
  IF Not Mad.param.isDelegation then EXIT;
  Accept := Mad.Param.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;

procedure TMADTemp.BTOC2FilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
VAR
   st:string;

begin
  st:=DataSet.fieldByName('Annee').Asstring;
  IF (Pos(st,FiltreAnnee)<>0) THEN
  Accept:=TRUE
  ELSE Accept:=False;
END;

procedure TMADTemp.TempoDonCreate(Sender: TObject);
begin
  BTOC2.Active := false;
  BIBTemps.Active := false;
  BIBTemps.TableName := CreateTableName (BIBTemps.DatabaseName,'HECBIB50');
  BTOC2.TableName := CreateTableName (BTOC2.DatabaseName,'HECTOC50');
  BIBREG.Active:=True;
end;

end.
