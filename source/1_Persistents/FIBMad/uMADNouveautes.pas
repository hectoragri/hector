{ 08/04/2003 19:31:41 (GMT+2:00) > [escriou on DELL_PRECISION_] checked in   }
unit uMADNouveautes;

interface

uses
  SysUtils, Classes, DB,
  MemoryDataset, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TMadNouveautes = class(TDataModule)
    SBNouveautes: TDataSource;
    BNouveautes: TMemoryDataset;
    BNouveautesDate: TDateField;
    BNouveautesType: TStringField;
    BNouveautesRegion: TStringField;
    BNouveautesEssai: TStringField;
    procedure BNouveautesCalcFields(DataSet: TDataSet);
  private
    { Déclarations privées }
  public
    { Déclarations publiques }
    procedure Prepare;
    procedure Quitte;
  end;

var
  MadNouveautes: TMadNouveautes;

implementation

{$R *.dfm}

uses
  CtnConsts,CtnDbTools,IdDictios,Dictios;
  
procedure TMADNouveautes.Prepare;
begin
  CreateQuery (self,BNouveautes,stAliasHector_Base,nil);
  BNouveautes.Unidirectional := false;
end;

procedure TMADNouveautes.Quitte;
begin
  if BNouveautes.Active then
     BNouveautes.Close;
end;

procedure TMadNouveautes.BNouveautesCalcFields(DataSet: TDataSet);
var
  TableName : string;

begin
  with Dataset,Dictionnaires do
  begin
    FieldByName ('date').AsDateTime := FieldByName ('daterealisation').AsDatetime;
    tablename := FieldByName ('tablename').AsString;
    if AnsiComparetext(tablename,'hecbib50') = 0 then
       begin
         FieldByName ('type').AsString := 'Essai';
         FieldByName ('region').AsString := 'Essai';
         FieldByName ('essai').AsString := 'Essai';

       end
     else
    if AnsiComparetext(tablename,'hecadr50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hecloc50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hectyp50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hecdon50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hecexp50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hectoc50') = 0 then
       begin
       end
     else
    if AnsiComparetext(tablename,'hecipr50') = 0 then
       begin
       end;

(*
    FieldByName ('FABRICANT').AsString := IDToLibelle (idDic [diDicSocietePhyto],
                                                        FieldByName ('IdFabricant').AsInteger);
    FieldByName ('Distributeur').AsString := IDToLibelle (idDic [diDicSocietePhyto],
                                                        FieldByName ('IdDistributeur').AsInteger);
    FieldByName ('TYPEPRODUIT').AsString := IDToLibelle (idDic [diDicTypeTraitement],
                                                        FieldByName ('IdTypeProduit').AsInteger);
*)
  end;

end;

end.
