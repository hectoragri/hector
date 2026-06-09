unit UtempoDon;

interface

uses
  Windows, Messages, SysUtils, Classes, Graphics, Controls, Forms, Dialogs,
  Db, DBTables;

type
  TTempoDon = class(TDataModule)
    BTOC: TTable;
    SBTOC: TDataSource;
    SBBIB: TDataSource;
    BBIB: TTable;
    BBIBIDENTOBJ: TStringField;
    BBIBIDRECORD: TIntegerField;
    BBIBANNEE: TStringField;
    BBIBCLEANNEE: TSmallintField;
    BBIBCODEPROTOCOLE: TStringField;
    BBIBIDPROTOCOLE: TIntegerField;
    BBIBCODEIMPLANTATION: TStringField;
    BBIBCODEREGION: TStringField;
    BBIBRUBRIQUE: TStringField;
    BBIBREQUETE: TStringField;
    BBIBCLOTURE: TStringField;
    BBIBDATECLOTURE: TDateTimeField;
    BBIBTYPEEXPERIMENTATION: TStringField;
    BBIBTYPEESSAI: TStringField;
    BBIBLIEUESSAI: TStringField;
    BBIBDATEIMPLANTATION: TDateTimeField;
    BBIBDATESEMIS: TDateTimeField;
    BBIBDATERECOLTE: TDateTimeField;
    BBIBIDENTOBJEX: TStringField;
    BBIBPARCELLE: TStringField;
    BBIBIDENTOBJPARC: TStringField;
    BBIBIDTYPEESSAI: TIntegerField;
    BBIBVALIDE: TStringField;
    Query1: TQuery;
    procedure BBIBFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure BTOCFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure TempoDonCreate(Sender: TObject);
  private
    { Déclarations privées}
  public
    { Déclarations publiques}
    Protocole:STRING;
    FiltreAnneeProtocole:STRING;
    FiltreAnnee:string;
  end;
 Var
   tempodon:ttempodon;
 
implementation

{$R *.DFM}

uses
  UMad,DbOutils;
  
procedure TTempoDon.BBIBFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
begin
  //  Filtrage données par paRAMetres CtnHecRAM50
(*
  if (Param.AnneeEnCours <> '') and (Param.AnneeEnCours <>'*') then
      Accept :=  (Dataset.FieldbyName ('Annee').AsString= Param.AnneeEnCours);
  if not Accept then exit;
*)
  Accept := Mad.Param.HaveRight (Dataset.FieldbyName ('CodeRegion').AsString);
end;

procedure TTempoDon.BTOCFilterRecord(DataSet: TDataSet;
  var Accept: Boolean);
VAR
   st:string;

begin
  st:=DataSet.fieldByName('Annee').Asstring;
  IF (Pos(st,FiltreAnnee)<>0) THEN
  Accept:=TRUE
  ELSE Accept:=False;
END;

procedure TTempoDon.TempoDonCreate(Sender: TObject);
begin
  BTOC.Active := false;
  BBIB.Active := false;
  BBIB.TableName := CreateTableName (BBIB.DatabaseName,'HECBIB50');
  BTOC.TableName := CreateTableName (BTOC.DatabaseName,'HECTOC50');
end;

end.
