unit mad_raveeng;
(* Module pour rave report ENR/DNR 03.06.2012*)

interface

uses
  System.SysUtils, System.Classes, FIBDatabase, pFIBDatabase, Data.DB,
  FIBDataSet, pFIBDataSet;

type
  TRaveENG = class(TDataModule)
    ENR: TpFIBDataSet;
    DNR: TpFIBDataSet;
    DIC: TpFIBDataSet;
    procedure ENRAfterScroll(DataSet: TDataSet);
  private
     { Déclarations privées }
  public
    { Déclarations publiques }
     procedure Prepare;//O3.06.2012
  end;

var
  RaveENG: TRaveENG;

implementation

{%CLASSGROUP 'System.Classes.TPersistent'}
uses
  ctnconsts,UMADLoginHector,ctnDBTools;

{$R *.dfm}

procedure TRaveENG.ENRAfterScroll(DataSet: TDataSet);
begin
    //DNR.Close;
    //DNR.SelectSQL.Text:='select LIBELLE,valeur,dic.idunite from hecDNR50 dnr,hecdic50 dic WHERE IDAmendement='+ENR.FieldByName('IDAMENDEMENT').AsString+' AND dnr.IDelement=dic.idelement';
    DNR.Open;
end;

procedure TRaveENG.Prepare;
begin
  //BENR
  CreateQuery (self,ENR,stAliasHector_Base,nil);
  CreateQuery (self,DNR,stAliasHector_Base,nil);
  CreateQuery (self,DIC,stAliasHector_Base,nil);
  ENR.Unidirectional := false;
  ENR.Transaction.Active := true;
  DNR.Unidirectional := false;
  DNR.Transaction.Active := true;
  DIC.Unidirectional := false;
  DIC.Transaction.Active := true;
end;

end.


(*select dic.LIBELLE,valeur,dic.idunite,dic2.libelle from
 hecDNR50 dnr,hecdic50 dic,hecdic50 dic2
 where dnr.IDelement=dic.idelement and dnr.idunite=dic2.idElement*)
